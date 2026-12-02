# Run 05 — Primary-source comparison and reductions

No scientific novelty or optimal bit complexity is claimed. The sources
below were opened and the indicated theorem statements/proofs checked in
this Researcher phase. Earlier tensor-method comparisons remain in the
immutable `runs/run_04/literature_comparison.md`; this cycle focuses on the
additional rational-growth and bit-cost issue.

## 1. Descent, rounding, and certificate preservation

[Boumal, Absil, Cartis, *Global rates of convergence for nonconvex
optimization on manifolds*, arXiv:1605.08101v2](https://arxiv.org/pdf/1605.08101v2),
Theorems 3 and 5, Corollary 6, PDF pp. 6–8.

Class/assumptions: lower-bounded differentiable objective on a manifold;
A3 is a quadratic pullback bound on permitted step balls. Theorem 5 uses
exact gradients and a radius-capped step. For target `eta<=rho_min L_g`
it gives `ceil(2(f(x0)-f_*)L_g/eta^2)` iterations; Corollary 6 removes
the radius restriction. Costs count evaluations/retractions, not bits.
Euclidean substitution gives the exact descent/telescoping baseline.
Run 05 Theorem 5.1 uses Run 04's local `2R` ball and absorbs state rounding
as an additional gradient error. Its `21/128` decrease and strict relative
certificate follow from the elementary descent identity and the inherited
`ell,beta` margins, not a new convergence principle. The source does not
bound rational storage or exact comparison cost. Our additional work is
implementation-specific error allocation and height accounting.

## 2. A finite-bit stationary-point baseline

[Hollender and Zampetakis, *The computational complexity of finding
stationary points in non-convex optimization*, Mathematical Programming
213 (2025), 281–341](https://link.springer.com/article/10.1007/s10107-024-02139-3),
Section 3.1, Lemma 1; Theorem 3.1.

Their represented problem uses bounded, Lipschitz, smooth functions and
polynomial-time Turing evaluators; promise violations are also allowed
outputs in the total-search formulation. Lemma 1 places Stationary in PLS
using a finite grid, valid-point potential, and neighboring-coordinate
descent. Its proof bounds grid encoding length by `d log(R/gamma)`.
This establishes a stronger general conceptual baseline than merely a
unit-real gradient count: finite representations and polynomial-cost local
moves are already standard. It is not a polynomial total-iteration bound.
Theorem 3.1 proves PLS completeness, even with valid smoothness/boundedness
promises. Those hardness instances are not the sparse degree-`p+1`
polynomial class here, so no hardness conclusion transfers silently.
Our fixed lattice, local coercive ball, frozen tensors, and strict FRTM
certificates require their own estimates; they are not direct substitutions
into this globally bounded-function theorem. No novelty is claimed for
using a finite grid to control representation size.

## 3. Variable accuracy is not a bit-cost theorem by itself

[Gratton and Toint, *A note on solving nonlinear optimization problems in
variable precision*, arXiv:1812.03467v3](https://arxiv.org/pdf/1812.03467v3),
Algorithm 2.1, equations (2.2), (2.6), (2.7), Appendix Theorem A.6.

AS.1–AS.3 assume `C^2`, globally bounded Hessian, uniformly bounded model
Hessians, and a lower bound. TR1DA requests absolute function accuracy and
relative gradient error `||gbar-grad f||<=omega_g||gbar||`. With
`Delta0>=theta epsilon`, Theorem A.6 bounds successful iterations by
`2(f(x0)-kappa_low)(1+kappa_g)/((eta1-2eta0)theta epsilon^2)`;
its total count adds the displayed trust-region logarithmic factor and
counts at most one gradient and two function evaluations per iteration.
The stopping rule certifies true gradient norm at most epsilon.
It neither counts arbitrary-precision integer operations nor supplies a
polynomial derivative-oracle implementation. Run 05 also budgets errors,
but it uses fixed absolute inner tolerances and floor rounding of states,
then explicitly charges symbolic evaluation and rational arithmetic.
This source is a stronger practical adaptive-accuracy baseline, not a
direct bit-complexity result for our tensor solver. No superiority is claimed.

## 4. Outer tensor evaluation order is inherited

[Birgin, Gardenghi, Martínez, Santos, Toint, *Worst-case evaluation
complexity for unconstrained nonlinear optimization using high-order
regularized models*, author manuscript, 21 April 2016](https://users.ime.usp.br/~egbirgin/publications/bgmst1.pdf),
Algorithm 1 and Theorem 2.5.

The class is lower-bounded `C^p` with Lipschitz highest derivative and exact
derivatives. Their normalization is `(p-1)!L` for the derivative Lipschitz
constant and `sigma/(p+1)` for regularization; substitute
`L=L_p/(p-1)!`, `sigma=M/p!`. Theorem 2.5 proves
`O(epsilon^(-(p+1)/p))` evaluations for gradient-norm accuracy. Its
`kappa_s=(p+1)(L+theta+sigma_max)^((p+1)/p)/(eta1 sigma_min)`
is explicit. The model solve requires decrease and a relative gradient
residual, not global optimality. Inner effort is excluded from evaluation
complexity. Run 05 retains the approved Run 03 bound `Q` and accounts for
its concrete implementation. This is not a new outer exponent or a direct
replacement of an evaluation by unit bit cost.

The stronger adaptive inexact baseline of Gould–Toint Theorem 4.14 and the
structured cubic baselines of Carmon–Duchi remain as verified in Run 04.
Their earlier comparison was not repeated: none of Run 05's new claims
asserts a sharper cubic-model solve or outer evaluation rate.

## 5. Per-claim accounting and applicability

| Run 05 claim | Reduction/baseline | Exact limitation |
|---|---|---|
| Theorem 5.1: grid-state solver and both strict certificates | Descent identity plus Run 04's local smoothness and certificate separation; Boumal et al. Theorem 5 supplies the standard exact-gradient baseline | State rounding spends `tau/8`, approximate gradient spends `tau/8`; the fixed grid is part of the algorithm |
| Proposition 5.2: denominator exponent `5*3^(j-1)-1` | Elementary 2-adic valuation of the explicit rational recurrence | A particular permitted exact oracle and model; not a universal lower bound or novelty claim |
| Proposition 5.3: bounded inner/outer representations | Rational numerator/denominator arithmetic, fixed dyadic denominator, and explicit formula degrees; compare finite-grid encoding in Hollender–Zampetakis Lemma 1 | This applies to reduced pairs or stated fixed-denominator storage, not arbitrary unreduced arithmetic |
| Square-root bisection and exact tests | Indexed dyadic endpoints and rational-square comparisons | The factor `R` remains rational; equality is handled exactly; no floating-point stability result is asserted |
| Polynomial derivative oracle bit cost | Exact symbolic differentiation/evaluation plus Run 04's rank-one perturbation | Sparse rational polynomial input; certified lower bound is promised; no stochastic samples or generic smooth-oracle cost |
| Theorem 5.4: total bit work | Standard composition of `Q`, inner operation count, polynomial-oracle work, and schoolbook integer cost | Dense tensors, fixed target, explicitly epsilon-dependent `X,H_r,R,h,tau`; no polynomial-time assertion in binary input length |

The arithmetic facts used in the last four rows are proved directly in
`proof.md` and are not attributed to an unverified external theorem.
Every substantive comparison distinguishes gradient accuracy, model
objective accuracy, and the precise unit of cost.

## 6. Limits of this targeted literature review

Real-algebraic sampling is a potentially stronger *alternative algorithm*
for the represented polynomial class: the open set
`sum_i (partial_i f)^2<epsilon^2` is semialgebraic, and it is nonempty
by applying the proved stationarity existence theorem at `epsilon/2`.
The Basu–Pollack–Roy book was located, but its exact sampling theorem and
bit-output conversion were not successfully obtained from a primary full
text in this phase. Therefore no theorem number, asymptotic comparison, or
optimality inference is asserted from secondary search snippets. A complete
comparison of algebraic sampling with rational-output FRTM remains `OPEN`.
The present result is only an explicit bound for this FRTM implementation.

The denominator example and representation analysis are useful auxiliary
results even without novelty. Fixed-grid error absorption is a standard
reduction. None of the reviewed sources establishes that this FRTM bit
bound is best possible, and this cycle does not claim that it is.
