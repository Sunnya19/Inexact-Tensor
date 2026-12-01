# Technical checks - 2026-12-01

Scope: pipeline modernization only. These checks are not part of `run_01` or a
new research cycle and do not change research metrics.

## Environment

- Branch at start: `research/inexact-tensor`.
- Starting commit: `9ba0fc6` (`research: complete run_01`).
- LongTails reference commit inspected: `9622bcf463551067448e8a6dea7cb8ea5729dc21`.
- Existing pinned Lean and Mathlib versions were retained.

## Lean checks

Final commands:

```text
./scripts/check_axioms.sh
cd LeanProof && lake build
```

Final results:

- Axiom audit: success for all three Run 01 Lean declarations.
- Reported foundational axioms: `propext`, `Classical.choice`, `Quot.sound`.
- `sorryAx`: absent.
- Unapproved user axioms: absent.
- Technical `lake build`: success, 9049 jobs completed.
- Existing nonfatal warning retained: `LeanProof/Basic.lean` imports `Mathlib`
  using the legacy rather than module form.

Two intermediate audit invocations failed before Lean verification: one used an
incorrect path from `LeanProof/`, and one used the unsupported option
`-Dpp.width=1000`. The final script uses the supported conditional option and a
multiline-safe parser. These were tooling invocation errors, not failed theorem
builds, and they are not counted in any research-cycle metrics.

## Repository checks

- `runs/run_01/` was not modified.
- No `runs/run_02/` directory was created.
- No Lean theorem statement or proof in `LeanProof/LeanProof/Basic.lean` changed.
- Comparator was not installed or executed.
- No Lean or Mathlib dependency was updated.
