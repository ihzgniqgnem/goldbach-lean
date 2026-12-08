#!/usr/bin/env python3
"""Create or update a one-commit PR with changed UTF-8 files; GitHub DNS uses DoH."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile
import time
from urllib.parse import urlencode

DOH = "https://doh.pub/dns-query"
API = "https://api.github.com"


def api(token, method, path, payload=None, missing_ok=False, raw=False):
    command = [
        "curl", "--doh-url", DOH, "-sS", "--fail-with-body", "-X", method,
        "-H", f"Authorization: Bearer {token}",
        "-H", "Accept: application/vnd.github+json",
        "-H", "X-GitHub-Api-Version: 2022-11-28",
    ]
    if raw:
        command.append("--location")
    data_file = None
    try:
        if payload is not None:
            data_file = tempfile.NamedTemporaryFile("w", encoding="utf-8", delete=False)
            json.dump(payload, data_file, ensure_ascii=False)
            data_file.close()
            command += ["-H", "Content-Type: application/json", "--data-binary", f"@{data_file.name}"]
        result = subprocess.run(
            command + [API + path], capture_output=True, text=True,
            encoding="utf-8", errors="replace",
        )
        if result.returncode:
            if missing_ok and "Not Found" in result.stdout:
                return None
            detail = result.stdout.strip() or result.stderr.strip()
            raise RuntimeError(detail)
        if raw:
            return result.stdout
        return json.loads(result.stdout) if result.stdout.strip() else {}
    finally:
        if data_file is not None:
            Path(data_file.name).unlink(missing_ok=True)


def blob_sha(content):
    return hashlib.sha1(f"blob {len(content)}\0".encode() + content).hexdigest()


def pause(deadline, interval, message):
    remaining = deadline - time.monotonic()
    if remaining <= 0:
        raise TimeoutError(message)
    time.sleep(min(interval, remaining))


def report_failed_jobs(token, repo, run_id):
    """Print failed steps and the tail of each failed job log."""
    prefix = f"/repos/{repo}"
    jobs = api(token, "GET", f"{prefix}/actions/runs/{run_id}/jobs?per_page=100")
    for job in jobs.get("jobs", []):
        if job.get("conclusion") == "success":
            continue
        failed_steps = [
            step["name"] for step in job.get("steps", [])
            if step.get("conclusion") not in {"success", "skipped"}
        ]
        print(f"Failed job {job['id']} ({job['name']}): {', '.join(failed_steps)}")
        try:
            log = api(token, "GET", f"{prefix}/actions/jobs/{job['id']}/logs", raw=True)
        except RuntimeError as error:
            print(f"Could not download the job log: {error}")
            continue
        print(f"--- Last 120 log lines for job {job['id']} ---")
        print("\n".join(log.splitlines()[-120:]))


def wait_for_pr_verification(token, repo, pr, reruns, interval, timeout):
    """Wait for the workflow at the submitted head, optionally retrying failed jobs."""
    prefix = f"/repos/{repo}"
    number = pr["number"]
    branch = pr["head"]["ref"]
    head_sha = pr["head"]["sha"]
    base_sha = pr["base"]["sha"]
    deadline = time.monotonic() + timeout
    rerun_requested = None
    previous_status = None
    remaining_reruns = reruns

    while True:
        current = api(token, "GET", f"{prefix}/pulls/{number}")
        if current["head"]["sha"] != head_sha or current["base"]["sha"] != base_sha:
            raise RuntimeError("PR base or head changed; submit and verify the new head separately")
        query = urlencode({"event": "pull_request", "branch": branch, "per_page": 100})
        payload = api(token, "GET", f"{prefix}/actions/runs?{query}")
        runs = [run for run in payload.get("workflow_runs", []) if run["head_sha"] == head_sha]
        if not runs:
            status = ("waiting", "for workflow creation")
            if status != previous_status:
                print(f"Waiting for the pull_request workflow at {head_sha}...")
                previous_status = status
            pause(deadline, interval, "Timed out waiting for the PR workflow to be created")
            continue

        run = max(runs, key=lambda item: (item["run_attempt"], item["id"]))
        status = (run["id"], run["run_attempt"], run["status"], run.get("conclusion"))
        if status != previous_status:
            print(
                f"Workflow {run['id']} attempt {run['run_attempt']}: "
                f"{run['status']} ({run.get('conclusion') or 'pending'})"
            )
            previous_status = status
        if run["status"] != "completed":
            pause(deadline, interval, f"Timed out waiting for workflow {run['id']}")
            continue
        if run.get("conclusion") == "success":
            print(f"PR verification succeeded: {run['html_url']}")
            return api(token, "GET", f"{prefix}/pulls/{number}")

        attempt_key = (run["id"], run["run_attempt"])
        if attempt_key == rerun_requested:
            pause(deadline, interval, f"Timed out restarting workflow {run['id']}")
            continue
        if remaining_reruns > 0:
            api(token, "POST", f"{prefix}/actions/runs/{run['id']}/rerun-failed-jobs")
            remaining_reruns -= 1
            rerun_requested = attempt_key
            print(f"Requested a failed-jobs rerun; {remaining_reruns} rerun(s) remain.")
            continue

        report_failed_jobs(token, repo, run["id"])
        raise RuntimeError(f"PR verification failed: {run['html_url']}")


def wait_for_main_verification(token, repo, merge_sha, interval, timeout):
    """Wait for the post-merge push or explicit dispatch at the merge SHA."""
    prefix = f"/repos/{repo}"
    deadline = time.monotonic() + timeout
    previous_status = None
    while True:
        query = urlencode({"branch": "main", "per_page": 100})
        payload = api(token, "GET", f"{prefix}/actions/runs?{query}")
        runs = [run for run in payload.get("workflow_runs", []) if run["head_sha"] == merge_sha]
        if not runs:
            if previous_status is None:
                print(f"Waiting for the main workflow at merge {merge_sha}...")
                previous_status = "waiting"
            pause(deadline, interval, "Timed out waiting for the main workflow to be created")
            continue

        run = max(runs, key=lambda item: (item["created_at"], item["id"]))
        status = (run["id"], run["status"], run.get("conclusion"))
        if status != previous_status:
            print(f"Main workflow {run['id']}: {run['status']} ({run.get('conclusion') or 'pending'})")
            previous_status = status
        if run["status"] != "completed":
            pause(deadline, interval, f"Timed out waiting for main workflow {run['id']}")
            continue
        if run.get("conclusion") == "success":
            print(f"Main verification succeeded: {run['html_url']}")
            return run
        report_failed_jobs(token, repo, run["id"])
        raise RuntimeError(f"Main verification failed: {run['html_url']}")


def merge_verified_pr(token, repo, pr):
    """Squash-merge an open, already verified PR with an expected-head guard."""
    prefix = f"/repos/{repo}"
    current = api(token, "GET", f"{prefix}/pulls/{pr['number']}")
    if current["state"] != "open":
        raise RuntimeError("PR is no longer open; refresh its status before merging")
    if current["head"]["sha"] != pr["head"]["sha"] or current["base"]["sha"] != pr["base"]["sha"]:
        raise RuntimeError("PR base or head changed after verification; refusing to merge")
    result = api(token, "PUT", f"{prefix}/pulls/{pr['number']}/merge", {
        "merge_method": "squash",
        "sha": current["head"]["sha"],
        "commit_title": f"{current['title']} (#{current['number']})",
    })
    if not result.get("merged"):
        raise RuntimeError(result.get("message", "GitHub refused the merge"))
    print(f"Merged PR #{current['number']} at {result['sha']}")
    return api(token, "GET", f"{prefix}/pulls/{current['number']}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("paths", nargs="+", help="repository-relative UTF-8 files to add or replace")
    parser.add_argument("--branch", required=True)
    parser.add_argument("--title", required=True)
    parser.add_argument("--body", default="Incremental CI verifies only changed and dependent Lean modules.")
    parser.add_argument("--repo", default="ihzgniqgnem/goldbach-lean")
    parser.add_argument("--base", default="main")
    parser.add_argument("--wait", action="store_true",
                        help="wait for PR verification and print failed-job diagnostics")
    parser.add_argument("--rerun-failed", type=int, default=0, metavar="N",
                        help="with --wait, rerun failed jobs at most N times")
    parser.add_argument("--merge-after-success", action="store_true",
                        help="explicitly authorize a guarded squash merge if CI leaves the PR open")
    parser.add_argument("--watch-main", action="store_true",
                        help="after a merge, wait for the main workflow at the merge SHA")
    parser.add_argument("--poll-interval", type=int, default=15, metavar="SECONDS")
    parser.add_argument("--timeout", type=int, default=2400, metavar="SECONDS",
                        help="timeout for each PR/main wait phase (default: 2400)")
    args = parser.parse_args()
    if args.rerun_failed < 0 or args.poll_interval < 1 or args.timeout < 1:
        parser.error("reruns must be nonnegative; poll interval and timeout must be positive")
    if (args.rerun_failed or args.merge_after_success or args.watch_main) and not args.wait:
        parser.error("--rerun-failed, --merge-after-success and --watch-main require --wait")
    if args.watch_main and args.base != "main":
        parser.error("--watch-main requires --base main")

    token = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN")
    if not token:
        parser.error("set GITHUB_TOKEN (or GH_TOKEN); never put the token in this script")
    if args.branch == args.base or args.branch.startswith("refs/"):
        parser.error("--branch must be a non-base branch name without a refs/ prefix")
    names = list(dict.fromkeys(Path(path).as_posix() for path in args.paths))
    if any(Path(path).is_absolute() or ".." in Path(path).parts for path in names):
        parser.error("paths must be repository-relative and may not contain '..'")

    prefix = f"/repos/{args.repo}"
    base_ref = api(token, "GET", f"{prefix}/git/ref/heads/{args.base}")
    base_sha = base_ref["object"]["sha"]
    base_commit = api(token, "GET", f"{prefix}/git/commits/{base_sha}")
    base_tree_sha = base_commit["tree"]["sha"]
    base_tree = api(token, "GET", f"{prefix}/git/trees/{base_tree_sha}?recursive=1")
    if base_tree.get("truncated"):
        parser.error("base tree is too large for incremental comparison")
    base_blobs = {
        entry["path"]: entry["sha"] for entry in base_tree["tree"] if entry["type"] == "blob"
    }

    entries = []
    skipped = 0
    for name in names:
        path = Path(name)
        if not path.is_file():
            parser.error(f"not a file: {name}")
        content = path.read_bytes().decode("utf-8").replace("\r\n", "\n")
        if base_blobs.get(name) == blob_sha(content.encode("utf-8")):
            skipped += 1
            continue
        entries.append({"path": name, "mode": "100644", "type": "blob", "content": content})

    owner = args.repo.split("/", 1)[0]
    query = urlencode({"state": "open", "head": f"{owner}:{args.branch}"})
    open_prs = api(token, "GET", f"{prefix}/pulls?{query}")
    open_prs = [pr for pr in open_prs if pr["base"]["ref"] == args.base]
    if not entries:
        if open_prs:
            parser.error(
                f"all files match {args.base}, but PR #{open_prs[0]['number']} is open; "
                "close/reset that PR or supply real changes"
            )
        print(f"All {skipped} file(s) already match {args.base}; no PR needed.")
        return

    branch_ref = api(
        token, "GET", f"{prefix}/git/refs/heads/{args.branch}", missing_ok=True
    )
    if branch_ref and not open_prs:
        existing = api(token, "GET", f"{prefix}/git/commits/{branch_ref['object']['sha']}")
        if existing["message"] != args.title:
            parser.error(f"branch {args.branch} already exists with unrelated work; use another branch")

    tree = api(token, "POST", f"{prefix}/git/trees", {
        "base_tree": base_tree_sha, "tree": entries,
    })
    commit = api(token, "POST", f"{prefix}/git/commits", {
        "message": args.title, "tree": tree["sha"], "parents": [base_sha],
    })
    if branch_ref:
        api(token, "PATCH", f"{prefix}/git/refs/heads/{args.branch}", {
            "sha": commit["sha"], "force": True,
        })
    else:
        api(token, "POST", f"{prefix}/git/refs", {
            "ref": f"refs/heads/{args.branch}", "sha": commit["sha"],
        })

    if open_prs:
        number = open_prs[0]["number"]
        pr = api(token, "PATCH", f"{prefix}/pulls/{number}", {
            "title": args.title, "body": args.body, "base": args.base,
        })
    else:
        pr = api(token, "POST", f"{prefix}/pulls", {
            "title": args.title, "head": args.branch, "base": args.base, "body": args.body,
        })
    print(f"Committed {len(entries)} changed file(s); skipped {skipped} unchanged file(s).")
    print(pr["html_url"])
    if not args.wait:
        return

    pr = wait_for_pr_verification(
        token, args.repo, pr, args.rerun_failed, args.poll_interval, args.timeout,
    )
    if pr.get("merged_at"):
        print(f"PR #{pr['number']} was merged at {pr['merge_commit_sha']}")
    elif args.merge_after_success:
        pr = merge_verified_pr(token, args.repo, pr)
    else:
        print("Verification passed; PR remains open for review (use --merge-after-success to authorize merging).")

    if args.watch_main:
        if not pr.get("merged_at"):
            raise RuntimeError("Cannot watch a main merge verification while the PR remains open")
        wait_for_main_verification(
            token, args.repo, pr["merge_commit_sha"], args.poll_interval, args.timeout,
        )


if __name__ == "__main__":
    main()
