#!/usr/bin/env python3
"""Create a one-commit GitHub PR from local UTF-8 files; all GitHub DNS uses DoH."""

import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile

DOH = "https://doh.pub/dns-query"
API = "https://api.github.com"


def api(token, method, path, payload=None):
    command = [
        "curl", "--doh-url", DOH, "-fsS", "-X", method,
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
            raise RuntimeError(result.stderr.strip() or result.stdout.strip())
        return json.loads(result.stdout)
    finally:
        if data_file is not None:
            Path(data_file.name).unlink(missing_ok=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("paths", nargs="+", help="repository-relative UTF-8 files to add or replace")
    parser.add_argument("--branch", required=True)
    parser.add_argument("--title", required=True)
    parser.add_argument("--body", default="Verified by the repository Lean workflow.")
    parser.add_argument("--repo", default="ihzgniqgnem/goldbach-lean")
    parser.add_argument("--base", default="main")
    args = parser.parse_args()

    token = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN")
    if not token:
        parser.error("set GITHUB_TOKEN (or GH_TOKEN); never put the token in this script")
    if any(Path(path).is_absolute() or ".." in Path(path).parts for path in args.paths):
        parser.error("paths must be repository-relative and may not contain '..'")

    prefix = f"/repos/{args.repo}"
    base_ref = api(token, "GET", f"{prefix}/git/ref/heads/{args.base}")
    base_sha = base_ref["object"]["sha"]
    base_commit = api(token, "GET", f"{prefix}/git/commits/{base_sha}")
    entries = []
    for name in args.paths:
        path = Path(name)
        if not path.is_file():
            parser.error(f"not a file: {name}")
        entries.append({
            "path": path.as_posix(), "mode": "100644", "type": "blob",
            "content": path.read_text(encoding="utf-8"),
        })

    tree = api(token, "POST", f"{prefix}/git/trees", {
        "base_tree": base_commit["tree"]["sha"], "tree": entries,
    })
    commit = api(token, "POST", f"{prefix}/git/commits", {
        "message": args.title, "tree": tree["sha"], "parents": [base_sha],
    })
    api(token, "POST", f"{prefix}/git/refs", {
        "ref": f"refs/heads/{args.branch}", "sha": commit["sha"],
    })
    pr = api(token, "POST", f"{prefix}/pulls", {
        "title": args.title, "head": args.branch, "base": args.base, "body": args.body,
    })
    print(pr["html_url"])


if __name__ == "__main__":
    main()
