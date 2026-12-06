#!/usr/bin/env python3
"""Download and safely unpack a GitHub source bootstrap archive through DoH."""

import argparse
import hashlib
from pathlib import Path
import shutil
import subprocess
import tarfile
import tempfile
from urllib.parse import quote

DOH = "https://doh.pub/dns-query"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", default="ihzgniqgnem/goldbach-lean")
    parser.add_argument("--ref", default="main")
    parser.add_argument("--output", type=Path, default=Path("goldbach-lean-main"))
    parser.add_argument("--sha256", help="optional expected archive digest")
    args = parser.parse_args()
    if len(args.repo.split("/")) != 2:
        parser.error("--repo must have the form owner/name")
    if args.output.exists():
        parser.error(f"refusing to overwrite existing path: {args.output}")

    url = f"https://codeload.github.com/{args.repo}/tar.gz/{quote(args.ref, safe='')}"
    with tempfile.TemporaryDirectory(prefix="goldbach-bootstrap-") as temporary:
        temporary = Path(temporary)
        archive = temporary / "source.tar.gz"
        subprocess.run([
            "curl", "--doh-url", DOH, "-fLsS", "--retry", "3",
            "--output", str(archive), url,
        ], check=True)
        digest = hashlib.sha256(archive.read_bytes()).hexdigest()
        if args.sha256 and digest.lower() != args.sha256.lower():
            raise SystemExit(f"SHA256 mismatch: expected {args.sha256}, got {digest}")

        unpacked = temporary / "unpacked"
        unpacked.mkdir()
        with tarfile.open(archive, "r:gz") as source:
            source.extractall(unpacked, filter="data")
        roots = list(unpacked.iterdir())
        if len(roots) != 1 or not roots[0].is_dir():
            raise SystemExit("unexpected GitHub archive layout")
        shutil.move(str(roots[0]), args.output)
    print(f"Downloaded {args.repo}@{args.ref} to {args.output}")
    print(f"SHA256 {digest}")


if __name__ == "__main__":
    main()
