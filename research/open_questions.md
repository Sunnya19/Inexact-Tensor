# Open Questions

1. `PROVED_ON_PAPER` in Run 04: rational polynomials admit the concrete
   certified cost (8.2). `OPEN`: give bit/sample costs for a broader explicit
   function representation; smoothness alone does not supply such an oracle.
2. `PROVED_ON_PAPER` in Runs 02–03: fixed absolute operator bounds imply the
   needed partial contractions on large steps and direct stationarity on small
   steps. Full analytic Lean formalization remains `OPEN`.
3. `PROVED_ON_PAPER` in Run 04: rounded rational GD replaces density search and
   has an explicit test/unit-rational operation bound. `OPEN`: practical sharp
   rates, bit growth, and a full Lean verification of the loop.
4. `PROVED_ON_PAPER` in Run 03: the stated uniform assumptions give global
   first-order epsilon-stationarity. `OPEN`: objective convergence under weaker
   assumptions, objective optimality, and iterate convergence.
5. `PROVED_ON_PAPER` in Run 04: formula (7.5) combines the Run 03 bundle count,
   supplied `C_r`, and uniform inner work in the unit-rational model. `OPEN`:
   total bit, floating-point, or stochastic sample complexity.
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

## Run 04 boundary and next obligation

Reviewer verdict: **APPROVE**, no correction round. The full theorem is
`LEAN_PARTIAL`; bit/sample/universal-oracle complexity is `OPEN`. Also open are
rational growth, sharp practical rates, full Lean analytic/loop formalization,
objective optimality, and iterate convergence. Exact next obligation: establish
a certified bit-cost/oracle model, or prove that none follows from the present
smooth assumptions, without promoting the unit-rational hand-count.

## Run 05 open questions

- Full Lean formalization of the fixed-grid invariant, valuation argument,
  height calculus, polynomial oracle, and bit-work theorem.
- Sharper bit rates and certified coefficient rounding; comparison with exact
  real-algebraic sampling remains unresolved.
- Universal smooth-oracle, stochastic/sample, floating-point, objective
  optimality, and iterate-convergence results remain `OPEN`.

Exact next proof obligation: formalize the fixed-grid invariant and
valuation/height lemmas without upgrading the four verified kernels to the
full theorem.
