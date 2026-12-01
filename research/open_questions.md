# Open Questions

1. `OPEN`: What quantifier structure makes the inexact-oracle model nontrivial and implementable?
2. `PROVED_ON_PAPER` locally in Run 02: partial-contraction bounds control the
   true next gradient under the exact assumptions of `runs/run_02/proof.md`.
   `OPEN`: can an implementable oracle certify those bounds?
3. `OPEN`: Which inner accuracy, acceptance, and zero-step termination rules ensure the certificate is attainable?
4. `OPEN`: Which uniform assumptions imply global stationarity or objective convergence?
5. `PROVED_ON_PAPER` conditionally in Run 02: the `O(N^(-p/(p+1)))` rate holds
   for a pre-certified accepted-step sequence. `OPEN`: prove it for a specified
   implementable algorithm with oracle and inner-solver costs.
6. `OPEN`: What structure is needed for iterate convergence or objective optimality?
7. `OPEN`: How do assumptions and rates compare to Agafonov et al. and Bellavia et al. beyond the targeted review?

Reviewer boundary (Run 01): no critical error was found, but at the end of that
cycle the global objective, full analytic Lean theorem, counterexample
formalization, and candidate rate remained unproved. Run 02 subsequently proved
the local gradient transfer and the conditional accepted-sequence rate on paper;
the implementable global objective remains open.

## Run 02 boundary and next obligation

Run 02 Reviewer verdict: **APPROVE**. The local gradient-transfer and conditional
rate are accepted with their exact assumptions, while algorithmic realizability
is not. The next mandatory proof obligation is to define a certified
partial-contraction oracle plus acceptance/refinement mechanism that (i) stops
with `||gApprox||+delta_1 <= epsilon`, (ii) produces a nonzero certified step
when not stopped, (iii) has finite refinement under explicit lower-bound and
inner-solver assumptions, and (iv) admits an actual oracle/inner-work cost
bound. Full complexity remains `OPEN`.

Open questions and conjectures must not be recorded as proven results.
