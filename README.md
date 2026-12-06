# goldbach-lean

Lean 4 verification of Goldbach lemmas taken from the Goldbach research desk.

- Toolchain: Lean 4.36.0 (`lean/lean-toolchain`).
- Mathlib: pinned to commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` (the v4.36.0 release).
- Each lemma lives in `lean/Conjectures/Cuts/Task<id>.lean` and must carry the frozen statement
  of the corresponding desk task verbatim.
- External, peer-reviewed results (for example Büthe's explicit bound for `ψ`) are declared as
  axioms under `lean/External/` and are audited by the CI workflow.
- CI (`.github/workflows/verify.yml`) builds only changed Lean modules and their reverse
  dependencies, audits only affected frozen statements, and merges the pull request once the
  incremental audit passes. Documentation and helper-only changes skip Lean installation and
  compilation; verifier changes run one smoke task.

## Incremental CI

`scripts/incremental_verify.py` diffs the PR against its base and excludes the aggregate
`Check/Audit.lean` from the build graph. It generates a temporary audit containing only the
selected tasks, so importing that audit cannot pull every proof into compilation. Toolchain
changes select all tasks; verifier-only changes select one smoke task. After a merge, the same
selection runs on `main` and refreshes the trusted `lean/.lake/build` cache used by later PRs.

## Full build locally (optional)

```sh
cd lean
lake exe cache get
lake build Conjectures Check
lake env lean Check/Audit.lean
```

## Reusable bootstrap and PR helpers

Both helpers use `https://doh.pub/dns-query` for GitHub DNS. They never submit or write to
Goldbach research desk services. The PR helper compares blob hashes with `main`, uploads only
changed files among those explicitly listed, and creates or updates one commit on the PR branch.

```sh
python scripts/download_bootstrap.py --output goldbach-lean-main
# Run from the repository root; set GITHUB_TOKEN in the environment first.
python scripts/submit_pr.py --branch proof/my-lemma --title "Prove my lemma" -- lean/Conjectures/Cuts/Taskmylemma.lean lean/Check/Audit.lean
```

The bootstrap helper refuses to overwrite an existing directory and accepts `--sha256` for
supply-chain verification. The PR helper reads `GITHUB_TOKEN` or `GH_TOKEN`; no credential is
stored in the repository. Always pass the complete file set when updating an open PR.
