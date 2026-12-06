# goldbach-lean

Lean 4 verification of Goldbach lemmas taken from the Goldbach research desk.

- Toolchain: Lean 4.36.0 (`lean/lean-toolchain`).
- Mathlib: pinned to commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` (the v4.36.0 release).
- Each lemma lives in `lean/Conjectures/Cuts/Task<id>.lean` and must carry the frozen statement
  of the corresponding desk task verbatim.
- External, peer-reviewed results (for example Büthe's explicit bound for `ψ`) are declared as
  axioms under `lean/External/` and are audited by the CI workflow.
- CI (`.github/workflows/verify.yml`) builds the lemma with the Mathlib build cache, checks that
  the theorem contains no `sorry` and depends only on the declared external axioms, and merges
  the pull request once the audit passes.

## Build locally

```sh
cd lean
lake exe cache get
lake build Conjectures Check
lake env lean Check/Audit.lean
```

## Reusable bootstrap and PR helpers

Both helpers use `https://doh.pub/dns-query` for GitHub DNS. They never submit or write to
Goldbach research desk services. The PR helper uploads only the explicitly listed UTF-8 files,
creates one commit based on the current `main`, and opens a PR for the Lean workflow.

```sh
python scripts/download_bootstrap.py --output goldbach-lean-main
# Run from the repository root; set GITHUB_TOKEN in the environment first.
python scripts/submit_pr.py --branch proof/my-lemma --title "Prove my lemma" -- lean/Conjectures/Cuts/Taskmylemma.lean
```

The bootstrap helper refuses to overwrite an existing directory and accepts `--sha256` for
supply-chain verification. The PR helper reads `GITHUB_TOKEN` or `GH_TOKEN`; no credential is
stored in the repository.
