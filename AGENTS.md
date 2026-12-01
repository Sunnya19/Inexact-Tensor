# Inexact Tensor Research Protocol

## Cycle boundary

- Execute exactly one complete research cycle per explicit user authorization.
- Never create or start the next `runs/run_NN/` without a new user message.
- Stop after the cycle report and wait for manual review.
- A technical maintenance request is not authorization for a research cycle.

## Required context

Before a cycle, read `task.md`, `research/CHECKPOINT.md`,
`research/theorem_spec.md`, the persistent memory files, and the previous run's
`summary.md` and `review.md`. Treat completed run directories as immutable.
Do not retry a rejected approach without recording a meaningful change.

## Result statuses

Use exactly these labels:

- `CONJECTURE`: plausible statement without a complete proof.
- `PROVED_ON_PAPER`: complete mathematical proof under explicit assumptions.
- `LEAN_PARTIAL`: Lean verifies only a stated part of the mathematical result.
- `LEAN_VERIFIED`: Lean verifies the complete, precisely identified statement.
- `REJECTED`: false statement or invalid approach, with a reason or counterexample.
- `OPEN`: unresolved question or proof obligation.

Formal verification does not imply novelty, applicability, or equivalence to the
source problem. A result may need both a mathematical status and a separate Lean
status; never collapse those judgments.

## Roles and workflow

Use the five configured roles without changing their models or reasoning effort:

1. **Researcher** derives a mathematical approach and checks primary literature.
2. **Skeptic** independently searches for counterexamples, invalid quantifiers,
   hidden assumptions, nontriviality failures, and inaccessible information.
3. **Prover** formalizes realistic key lemmas in Lean 4 and runs counted checks.
4. **Reviewer** independently reviews mathematics, formalization, implementability,
   and literature comparison, returning `APPROVE`, `REVISE`, or `REJECT`.
5. **Memory** consolidates exact statements, statuses, failures, open questions,
   reviewer findings, and the next proof obligation.

Researcher and Skeptic must start independently and may run in parallel. Do not
share their provisional conclusions until both finish. At most two subagents may
run concurrently. After orchestration and Prover work, Reviewer receives every
claim proposed as proved. The orchestrator may perform at most one targeted
correction round in the cycle; Reviewer then assesses the corrected result.

## Mathematical and literature standards

- State the function class, ambient space, derivative regularity, quantifiers,
  oracle model, algorithmically available information, subproblem conditions,
  termination rule, accuracy criterion, and all constants explicitly.
- Check that the task class and oracle are nonempty and nontrivial, that an
  admissible step exists, and that the algorithm can obtain every certificate it
  uses. Do not hide the desired conclusion in an assumption.
- Distinguish value decrease, stationarity, objective convergence, iterate
  convergence, and optimality.
- Derive the claimed bound from the stated algorithm and count all oracle calls.
- Do not claim novelty without a primary-source review. A correct auxiliary lemma
  need not be novel and must not be rejected merely for lacking novelty.
- For every substantial result, check whether it follows from a known theorem by
  direct substitution, rescaling, or a standard reduction.

Each future run must contain `literature_comparison.md`. For every substantial
claim, record the exact paper and theorem number, function class, assumptions,
oracle model, algorithm, accuracy criterion, iteration and oracle complexity,
applicability, possible novelty, and limitations of the comparison. Prefer the
strongest applicable baseline, not merely the closest named method.

## Reviewer requirements

Reviewer independently checks:

- mathematical correctness and proof completeness;
- exact quantifiers and absence of hidden assumptions;
- nontriviality of the admissible task class and realizability of the oracle;
- existence of an admissible step and availability of all algorithmic information;
- agreement between the Lean statement and the intended mathematics;
- comparison with the closest and strongest applicable literature.

Reviewer reports separate assessments for mathematical correctness, completeness
of formalization, algorithmic realizability, and scientific novelty. Findings are
classified as blocking or nonblocking, and the overall verdict is `APPROVE`,
`REVISE`, or `REJECT`. Compilation alone is never sufficient for approval.

## Lean verification

- Use the pinned `LeanProof/lean-toolchain` and `LeanProof/lake-manifest.json`.
- Never use `sorry`, `admit`, `sorryAx`, or unapproved user axioms, and never weaken
  a theorem merely to make it compile.
- Audit each claimed Lean-verified theorem with `#print axioms` or an equivalent
  supported mechanism. Only explicitly documented foundational axioms may remain.
- Check that the formal statement matches the mathematical claim and report the
  unformalized boundary precisely.

Counted builds must be invoked from the current run directory:

```bash
cd runs/run_NN
../../scripts/check_lean.sh
```

Every invocation creates immutable `lean_attempt_NNN.log` and
`lean_attempt_NNN.exit_code` files. Populate metrics only from actual commands and
record direct Lean invocations separately when reliable evidence exists. Axiom
audits are reported separately and do not increment the build counter. Technical
maintenance checks outside a research cycle must not be stored in a run directory.

## Deliverables

Every `runs/run_NN/` contains:

- `research.md`
- `counterexamples.md`
- `proof.md`
- `literature_comparison.md`
- `lean_report.md`
- `review.md`
- `summary.md`
- `metrics.json`

If a phase has no substantive result, record that fact. Never fabricate a result.
Do not overwrite or edit a completed run directory.

Maintain:

- `research/CHECKPOINT.md`
- `research/MEMORY.md`
- `research/proven.md`
- `research/failed.md`
- `research/open_questions.md`
- `research/theorem_spec.md`

Preserve exact assumptions, status labels, cycle numbers, proof locations, Lean
declaration names, and Reviewer qualifications.

## Summary and metrics

The Russian `summary.md` records the cycle number and goal, proved results and
their statuses, failures, unresolved questions, agent launches, actual Lean
attempts and outcomes, available token statistics, Reviewer findings, three next
directions, and one recommendation.

Create `metrics.json` from `runs/metrics.template.json`. Record only measured
values; use `null` when unavailable. Never estimate tokens from text length or
treat unavailable values as zero. Distinguish role launches from internal model
calls, record the provenance and completeness limits of every statistic, and count
only Lean commands that actually ran.

At cycle end, update persistent memory, commit the run when safe, present the
report, and stop. The next cycle always requires a new explicit user authorization.
