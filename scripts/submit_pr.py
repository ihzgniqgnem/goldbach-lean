#!/usr/bin/env python3
"""Create or update a one-commit PR with changed UTF-8 files; GitHub DNS uses DoH."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile
from urllib.parse import urlencode

DOH = "https://doh.pub/dns-query"
API = "https://api.github.com"


def api(token, method, path, payload=None, missing_ok=False):
    command = [
        "curl", "--doh-url", DOH, "-sS", "--fail-with-body", "-X", method,
        "-H", f"Authorization: Bearer {token}",
        "-H", "Accept: application/vnd.github+json",
        "-H", "X-GitHub-Api-Version: 2022-11-28",
    ]
    data_file = None
    try:
        if payload is not None:
            data_file = tempfile.NamedTemporaryFile("w", encoding="utf-8", delete=False)
            json.dump(payload, data_file, ensure_ascii=False)
            data_file.close()
            command += ["-H", "Content-Type: application/json", "--data-binary", f"@{data_file.name}"]
        result = subprocess.run(
            command + [API + path], capture_output=True, text=True, encoding="utf-8"
        )
        if result.returncode:
            if missing_ok and "Not Found" in result.stdout:
                return None
            detail = result.stdout.strip() or result.stderr.strip()
            raise RuntimeError(detail)
        return json.loads(result.stdout)
    finally:
        if data_file is not None:
            Path(data_file.name).unlink(missing_ok=True)


def blob_sha(content):
    return hashlib.sha1(f"blob {len(content)}\0".encode() + content).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("paths", nargs="+", help="repository-relative UTF-8 files to add or replace")
    parser.add_argument("--branch", required=True)
    parser.add_argument("--title", required=True)
    parser.add_argument("--body", default="Incremental CI verifies only changed and dependent Lean modules.")
    parser.add_argument("--repo", default="ihzgniqgnem/goldbach-lean")
    parser.add_argument("--base", default="main")
    args = parser.parse_args()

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


if __name__ == "__main__":
    main()
