#!/usr/bin/env python3
"""Plan and run Lean verification only for changed modules and reverse dependencies."""

import argparse
import json
import os
from pathlib import Path, PurePosixPath
import re
import subprocess
import sys

TASK = re.compile(r"Task([0-9a-f]{24})")
IMPORT = re.compile(r"(?m)^import\s+([A-Za-z0-9_.]+)\s*$")
AUDIT = re.compile(
    r"(?ms)^theorem\s+audit_statement_(?P<id>[0-9a-f]{24})\s*:.*?"
    r"^\s*Conjectures\.Cuts\.Task(?P=id)\s*$"
)
VERIFIER_FILES = {
    ".github/workflows/verify.yml",
    "scripts/check_audit.py",
    "scripts/incremental_verify.py",
}
ENVIRONMENT_FILES = {"lean/lakefile.toml", "lean/lean-toolchain"}


def module_for(path):
    parts = PurePosixPath(path).parts
    if len(parts) < 3 or parts[0] != "lean" or not path.endswith(".lean"):
        return None
    if parts[1] not in {"Conjectures", "External"}:
        return None
    return ".".join(parts[1:])[:-5]


def task_id_for(path):
    match = TASK.search(PurePosixPath(path).name)
    return match.group(1) if match else None


def task_modules(root):
    result = {}
    for path in (root / "lean/Conjectures").rglob("Task*.lean"):
        task_id = task_id_for(path.as_posix())
        if task_id:
            module = ".".join(path.relative_to(root / "lean").with_suffix("").parts)
            if task_id in result:
                raise RuntimeError(f"duplicate Task{task_id}: {result[task_id]} and {module}")
            result[task_id] = module
    return result


def reverse_dependencies(root):
    reverse = {}
    for path in (root / "lean").rglob("*.lean"):
        module = module_for(path.relative_to(root).as_posix())
        if module is None:
            continue
        for imported in IMPORT.findall(path.read_text(encoding="utf-8")):
            reverse.setdefault(imported, set()).add(module)
    return reverse


def closure(seeds, reverse):
    affected = set(seeds)
    pending = list(seeds)
    while pending:
        current = pending.pop()
        for dependent in reverse.get(current, ()):
            if dependent not in affected:
                affected.add(dependent)
                pending.append(dependent)
    return affected


def parse_audit_blocks(text):
    blocks = {}
    for match in AUDIT.finditer(text):
        task_id = match.group("id")
        if task_id in blocks:
            raise RuntimeError(f"duplicate audit statement for Task{task_id}")
        blocks[task_id] = match.group(0)
    return blocks


def audit_blocks(root):
    return parse_audit_blocks((root / "lean/Check/Audit.lean").read_text(encoding="utf-8"))


def changed_block_ids(before, after):
    return {
        task_id for task_id in set(before) | set(after)
        if before.get(task_id) != after.get(task_id)
    }


def changed_audit_blocks(base, root):
    original = subprocess.run(
        ["git", "show", f"{base}:lean/Check/Audit.lean"],
        check=True, capture_output=True, text=True, encoding="utf-8",
    ).stdout
    return changed_block_ids(parse_audit_blocks(original), audit_blocks(root))


def make_plan(root, changes, changed_audit_ids=()):
    paths = [path for _, path in changes]
    for status, path in changes:
        if status == "D" and module_for(path):
            raise RuntimeError(f"deleting Lean modules is not supported by incremental CI: {path}")

    tasks = task_modules(root)
    changed_modules = {module for _, path in changes if (module := module_for(path))}
    affected = closure(changed_modules, reverse_dependencies(root))
    selected = {task_id for task_id, module in tasks.items() if module in affected}
    selected.update(changed_audit_ids)
    unknown = selected - set(tasks)
    if unknown:
        raise RuntimeError(f"audit changes reference unknown tasks: {sorted(unknown)}")
    reasons = []

    if set(paths) & ENVIRONMENT_FILES:
        selected.update(tasks)
        affected.update(tasks.values())
        reasons.append("toolchain change: all tasks are affected")
    if set(paths) & VERIFIER_FILES and tasks:
        smoke = sorted(tasks)[0]
        selected.add(smoke)
        reasons.append(f"verifier change: smoke-check Task{smoke}")

    affected.update(tasks[task_id] for task_id in selected)
    existing_modules = {
        module for module in affected
        if (root / "lean" / Path(*module.split("."))).with_suffix(".lean").is_file()
    }
    plan = {
        "lean": bool(existing_modules or selected),
        "modules": sorted(existing_modules),
        "tasks": sorted(selected),
        "changed_modules": sorted(changed_modules),
        "reasons": reasons,
    }
    return plan


def git_diff(base, head, three_dot, *options, paths=()):
    revision = f"{base}...{head}" if three_dot else f"{base}..{head}"
    command = ["git", "diff", "--no-renames", *options, revision]
    if paths:
        command += ["--", *paths]
    return subprocess.run(
        command, check=True, capture_output=True, text=True, encoding="utf-8",
    ).stdout


def parse_changes(text):
    changes = []
    for line in text.splitlines():
        status, path = line.split("\t", 1)
        changes.append((status[0], path))
    return changes


def self_test(root):
    tasks = task_modules(root)
    blocks = audit_blocks(root)
    assert tasks and set(tasks) == set(blocks), "every task must have exactly one audit statement"
    audit_text = (root / "lean/Check/Audit.lean").read_text(encoding="utf-8")
    assert set(tasks.values()) <= set(IMPORT.findall(audit_text)), "Audit.lean must import every task"
    sample = sorted(tasks)[0]
    plan = make_plan(root, [("M", f"lean/Conjectures/Cuts/Task{sample}.lean")])
    affected = closure({tasks[sample]}, reverse_dependencies(root))
    expected = {task_id for task_id, module in tasks.items() if module in affected}
    assert set(plan["tasks"]) == expected and set(plan["modules"]) == affected
    assert not make_plan(root, [("M", "README.md")])["lean"]
    verifier = make_plan(root, [("M", "scripts/check_audit.py")])
    assert verifier["tasks"] == [sample]
    altered = blocks[sample].replace("≤", "<", 1)
    changed = changed_block_ids({sample: blocks[sample]}, {sample: altered})
    audit_only = make_plan(root, [], changed)
    assert changed == {sample} and audit_only["tasks"] == [sample]
    assert audit_only["modules"] == [tasks[sample]]
    generated = generate_audit(root, [sample])
    assert f"import {tasks[sample]}" in generated
    assert generated.count("#print axioms") == 1
    print(f"Self-test OK: {len(tasks)} task audit statements; incremental selection is isolated")


def generate_audit(root, task_ids):
    tasks = task_modules(root)
    blocks = audit_blocks(root)
    pieces = [f"import {tasks[task_id]}" for task_id in task_ids]
    for task_id in task_ids:
        if task_id not in blocks:
            raise RuntimeError(f"missing frozen audit statement for Task{task_id}")
        pieces.extend(["", blocks[task_id], "", f"#print axioms {tasks[task_id]}"])
    return "\n".join(pieces) + "\n"


def command_plan(args):
    root = Path.cwd()
    self_test(root)
    changes = parse_changes(git_diff(args.base, args.head, args.three_dot, "--name-status"))
    changed_audit_ids = set()
    if any(path == "lean/Check/Audit.lean" for _, path in changes):
        changed_audit_ids = changed_audit_blocks(args.base, root)
    plan = make_plan(root, changes, changed_audit_ids)
    output = root / ".ci/plan.json"
    output.parent.mkdir(exist_ok=True)
    output.write_text(json.dumps(plan, indent=2), encoding="utf-8")
    if args.github_output:
        with open(args.github_output, "a", encoding="utf-8") as stream:
            stream.write(f"lean={str(plan['lean']).lower()}\n")
            stream.write(f"tasks={len(plan['tasks'])}\n")
    print(json.dumps(plan, indent=2))


def command_run(args):
    root = Path.cwd()
    plan = json.loads((root / ".ci/plan.json").read_text(encoding="utf-8"))
    if not plan["lean"]:
        print("No Lean changes or affected audits; Lean verification skipped.")
        return
    if plan["modules"]:
        subprocess.run([args.lake, "build", *plan["modules"]], cwd=root / "lean", check=True)
    if not plan["tasks"]:
        print("Changed support modules built; no task audit required.")
        return

    audit = root / ".ci/IncrementalAudit.lean"
    audit.write_text(generate_audit(root, plan["tasks"]), encoding="utf-8")
    result = subprocess.run(
        [args.lake, "env", "lean", str(audit)], cwd=root / "lean",
        capture_output=True, text=True, encoding="utf-8",
    )
    log = root / ".ci/audit.log"
    log.write_text(result.stdout + result.stderr, encoding="utf-8")
    print(result.stdout, end="")
    print(result.stderr, end="", file=sys.stderr)
    if result.returncode:
        raise RuntimeError("incremental Lean audit failed")
    lines = [
        line for line in result.stdout.splitlines()
        if "depends on axioms:" in line or "does not depend on any axioms" in line
    ]
    if len(lines) != len(plan["tasks"]):
        raise RuntimeError(f"expected {len(plan['tasks'])} axiom reports, found {len(lines)}")
    for task_id in plan["tasks"]:
        if f"Task{task_id}" not in result.stdout:
            raise RuntimeError(f"missing axiom report for Task{task_id}")
    subprocess.run([sys.executable, args.checker, str(log)], check=True)
    print(f"Incremental verification OK: {len(plan['modules'])} modules, {len(plan['tasks'])} audits")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("self-test")
    plan = commands.add_parser("plan")
    plan.add_argument("--base", required=True)
    plan.add_argument("--head", required=True)
    plan.add_argument("--three-dot", action="store_true")
    plan.add_argument("--github-output", default=os.environ.get("GITHUB_OUTPUT"))
    run = commands.add_parser("run")
    run.add_argument("--lake", required=True)
    run.add_argument("--checker", default="scripts/check_audit.py")
    args = parser.parse_args()
    if args.command == "self-test":
        self_test(Path.cwd())
    elif args.command == "plan":
        command_plan(args)
    else:
        command_run(args)


if __name__ == "__main__":
    main()
