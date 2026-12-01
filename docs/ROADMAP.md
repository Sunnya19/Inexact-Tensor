# Research Architecture Roadmap

This roadmap adapts useful separation and audit ideas from LongTails without
changing the current Run 01 mathematics. It is a future architecture plan, not an
instruction to create placeholder Lean modules now.

## Principles adopted now

- Separate the mathematical setup from algorithms, proof internals, public
  theorems, and verification evidence.
- Make oracle access, output criteria, and cost accounting explicit.
- Keep public theorem statements readable and trace every assumption to the setup.
- Audit theorem axioms independently of ordinary compilation.
- Compare full guarantees under matching assumptions, oracle models, accuracy
  criteria, and costs; check standard reductions before suggesting novelty.

## Proposed Lean layout

### Setups

Own the ambient space, objective class, derivative regularity, valid parameters,
stationarity criterion, and nonemptiness conditions. Setups must not depend on
algorithm or proof implementation modules.

### Oracles

Define exact and inexact derivative interfaces, tensor norms, quantifiers,
partial-contraction accuracy, available certificates, and any adaptive accuracy
mechanism. Realizability and information access belong here, not only in prose.

### Algorithms

Define regularized tensor models, trial and accepted steps, inner stopping rules,
zero-step termination, output selection, and all counted oracle calls. Algorithms
must not use exact derivatives or constants unless the setup explicitly exposes
them.

### Proofs

Contain reusable Taylor, tensor-contraction, model-decrease, stationarity-transfer,
telescoping, and complexity lemmas. Supporting algebra stays out of the public
theorem statement when that improves readability without hiding assumptions.

### Theorems

Expose the main result with an explicit setup, algorithm, output criterion, and
iteration/oracle budget. Separate local decrease, global stationarity, objective
optimality, and iterate convergence rather than wrapping them in one ambiguous
claim.

### Verification

Maintain theorem-to-proof mappings, `#print axioms` audits, forbidden-axiom checks,
statement-alignment reviews, reproducible build records, and literature-comparison
evidence. Compilation and axiom cleanliness are necessary but do not establish
novelty or fidelity to the source problem.

## Migration sequence

1. Stabilize `research/theorem_spec.md` and prove the next gradient-transfer
   obligation on paper.
2. Formalize only reusable definitions demanded by an accepted proof; do not add
   empty scaffolding.
3. Introduce the directories above incrementally when the first module in each has
   substantive checked content.
4. Keep `LeanProof/LeanProof/Basic.lean` and Run 01 history intact; move or re-export
   existing declarations only in a dedicated, reviewed refactor.
5. Add theorem-level metadata and cost accounting after a concrete iterative
   algorithm exists.
6. Require independent Reviewer approval of mathematical correctness,
   formalization completeness, algorithmic realizability, and novelty claims.

## Comparator experiment

LongTails' Comparator checks that a submitted theorem really solves a generated
challenge with a restricted axiom set and preserves a stated budget. This is
valuable, but its current tooling and templates are specific to LongTails.

Test Comparator later in a separate branch after this project has explicit Setup,
Algorithm, Theorem, and budget interfaces. The experiment must pin dependencies,
avoid changing Lean or Mathlib versions, use a small representative theorem, and
compare its findings with the existing `#print axioms` audit. Do not install
Comparator or alter the present proof environment during this modernization.

## Deferred choices

- Exact module names and namespaces: defer until substantive formal content exists.
- Generic oracle execution framework: defer until the algorithm and cost model are
  fixed.
- Public budget schema: defer until iteration and oracle costs are both proved.
- Automated novelty scoring: do not adopt; novelty remains an evidence-based
  literature judgment.
