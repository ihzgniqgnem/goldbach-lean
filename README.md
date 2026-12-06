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
lake build Conjectures.Cuts.Taskb0825e6604efcdfa590e1f2c
lake env lean Check/Audit.lean
```
