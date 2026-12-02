# Open Questions

1. `PROVED_ON_PAPER` in Run 03 for a certified rational absolute-error oracle:
   the fixed-target quantifiers are nontrivial and implementable. `OPEN`: give a
   primitive bit/sample cost for producing each certificate.
2. `PROVED_ON_PAPER` in Runs 02–03: fixed absolute operator bounds imply the
   needed partial contractions on large steps and direct stationarity on small
   steps. Full analytic Lean formalization remains `OPEN`.
3. `PROVED_ON_PAPER` in Run 03: augmented-model strict feasibility plus rational
   density gives a finite admissible-step search. `OPEN`: replace it with a
   useful inner solver and an explicit arithmetic/iteration bound.
4. `PROVED_ON_PAPER` in Run 03: the stated uniform assumptions give global
   first-order epsilon-stationarity. `OPEN`: objective convergence under weaker
   assumptions, objective optimality, and iterate convergence.
5. `PROVED_ON_PAPER` in Run 03: the specified algorithm needs
   `O(epsilon^(-(p+1)/p))` certified derivative bundles. `OPEN`: combine a
   primitive oracle cost and inner-solver cost into total complexity.
6. `OPEN`: What additional structure yields objective optimality or convergence
   of the full iterate sequence?
7. `PROVED_ON_PAPER` as a primary-source comparison in Run 03: the exponent and
   target scaling match known baselines. `OPEN`: no novelty claim is supported;
   investigate only after effective-cost bounds are available.

Reviewer boundary (Run 01): no critical error was found, but at the end of that
cycle the global objective, full analytic Lean theorem, counterexample
formalization, and candidate rate remained unproved. Run 02 subsequently proved
the local gradient transfer and the conditional accepted-sequence rate on paper;
the implementable global objective remained open at that boundary; Run 03
subsequently closed first-order stationarity for its strengthened oracle class.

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

## Run 03 boundary and next obligation

Run 03 Reviewer final verdict: **APPROVE** after one targeted correction round.
The fixed-threshold theorem is `PROVED_ON_PAPER` and its seven algebraic/norm
cores are `LEAN_VERIFIED`, but the complete theorem is `LEAN_PARTIAL`. Open:
(i) a supplied cost function for producing each certified tensor at `delta_r`,
(ii) an explicit finite-cost inner solver/rational enumeration, and (iii) a
total oracle-plus-inner-work bound. Also open are objective optimality, iterate
convergence, full Taylor/coercivity formalization, and any novelty claim (the
exponent is standard in the reviewed literature). Exact next proof obligation:
add (i)--(ii), then derive (iii) without conflating it with the existing
certified-bundle bound.
