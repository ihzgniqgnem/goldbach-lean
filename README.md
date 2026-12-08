# goldbach-lean

Lean 4 verification of Goldbach lemmas taken from the Goldbach research desk.

- Toolchain: Lean 4.36.0 (`lean/lean-toolchain`).
- Mathlib: pinned to commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` (the v4.36.0 release).
- Each lemma lives in `lean/Conjectures/Cuts/Task<id>.lean` and must carry the frozen statement
  of the corresponding desk task verbatim.
- External, peer-reviewed results (for example Büthe's explicit bound for `ψ`) are declared as
  axioms under `lean/External/` and are audited by the CI workflow.
- CI (`.github/workflows/verify.yml`) builds only changed Lean modules and their reverse
  dependencies and audits only affected frozen statements. Ordinary proof PRs merge after the
  incremental audit; verifier and toolchain changes require a reviewed manual merge.
  Documentation and helper-only changes skip Lean installation and compilation.

## Incremental CI

`scripts/incremental_verify.py` diffs the PR against its base and excludes the aggregate
`Check/Audit.lean` from the build graph. It compares complete base/head audit blocks rather than
relying on changed diff lines, then generates a temporary audit containing only selected tasks.
PRs execute the planner and axiom checker extracted from the trusted base commit; submitted
verifier changes receive only self-tests and cannot authorize their own merge. Toolchain changes
select all tasks, while verifier-only changes select one smoke task.

Automatic merges validate the current PR base and head and include the expected head SHA in the
merge request. An explicit workflow dispatch then runs the same selection at the merge SHA and
refreshes the trusted `lean/.lake/build` cache used by later PRs. Direct `main` pushes use the
same incremental path with the newly merged, now-trusted verifier.

## Full build locally (optional)

```sh
cd lean
lake exe cache get
lake build Conjectures Check
lake env lean Check/Audit.lean
```

## Reusable bootstrap and PR helpers

The local helpers use `https://doh.pub/dns-query` for GitHub DNS. GitHub Actions uses the
standard GitHub network directly and does not depend on a third-party DNS service. The helpers
never submit or write to Goldbach research desk services. The PR helper compares blob hashes
with `main`, uploads only changed files among those explicitly listed, normalizes UTF-8 text to
LF, and creates or updates one commit on the PR branch. Repository text files use the same LF
rule in `.gitattributes`.

```sh
python scripts/download_bootstrap.py --output goldbach-lean-main
# Run from the repository root; set GITHUB_TOKEN in the environment first.
# Ordinary proof: wait for CI and its automatic merge, then check main at the merge SHA.
python scripts/submit_pr.py --branch proof/my-lemma --title "Prove my lemma" \
  --wait --watch-main -- lean/Conjectures/Cuts/Taskmylemma.lean lean/Check/Audit.lean

# Workflow/verifier change: explicitly authorize merging after successful verification.
python scripts/submit_pr.py --branch chore/my-change --title "My verified change" \
  --wait --merge-after-success --watch-main -- .github/workflows/verify.yml scripts/submit_pr.py
```

With `--wait`, the helper follows only the workflow matching the submitted head SHA. On failure
it prints the failed steps and the last 120 lines of each failed job log. Add `--rerun-failed 1`
to retry transient failures once. A requested manual merge rechecks both base and head before
using a guarded squash merge; `--merge-after-success` is therefore an explicit review decision,
not a bypass of the verifier-change policy. `--watch-main` waits for the push or explicit
workflow dispatch at the exact merge SHA.

The bootstrap helper refuses to overwrite an existing directory and accepts `--sha256` for
supply-chain verification. The PR helper reads `GITHUB_TOKEN` or `GH_TOKEN`; no credential is
stored in the repository. Always pass the complete file set when updating an open PR.
