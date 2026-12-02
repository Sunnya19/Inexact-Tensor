# Run 04 — Primary-source comparison

Status of the mathematical results is recorded in `research.md` and `proof.md`.
No novelty claim is made. Original PDFs were opened and the stated result
identifiers, hypotheses, and cost boundaries checked during this cycle.

## 1. Generic nonconvex inner descent

[Boumal, Absil, Cartis, *Global rates of convergence for nonconvex optimization
on manifolds*, arXiv:1605.08101v2](https://arxiv.org/pdf/1605.08101v2),
Theorem 5 and Corollary 6, pp. 8 (PDF numbering).

Class: lower-bounded differentiable functions on a Riemannian manifold;
assumption A3 supplies a quadratic pullback upper bound on allowed step balls.
The Euclidean specialization uses exact gradients and retraction `x+s`.
Theorem 5 takes a radius-capped step; Corollary 6 gives
`ceil(2 L_g(f(x0)-f_*)/eta^2)` iterations without radius restrictions to
achieve gradient norm at most `eta`. Costs are function/gradient/retraction
evaluations, not bit operations. The exact-gradient descent/telescoping part
of Run 04 is a direct standard reduction. Our explicit coercive sublevel and
2R-ball estimates establish the needed local bound rather than asserting
global Lipschitzness. The rational approximate-gradient stopping rule and
relative model-gradient conversion are additional bookkeeping, not a new
nonconvex convergence principle. Published journal numbering differs from
this arXiv version; this row deliberately uses the verified arXiv labels.

## 2. Stronger structured cubic inner baselines

[Carmon and Duchi, *Gradient Descent Finds the Cubic-Regularized Non-Convex
Newton Step*, arXiv:1612.00547v3](https://arxiv.org/pdf/1612.00547v3),
Assumptions A–B, Theorems 3.1–3.2, equation (12).

For `q(s)=g^Ts+s^THs/2+a||s||^3`, substitute their `A=H`, `b=g`,
`rho=3a`. Exact matrix-vector products implement gradient descent. Their
step satisfies `eta<=1/[4(beta+rho R)]`; initialization lies on the negative
gradient ray up to the Cauchy radius. Theorem 3.1 additionally requires a
nonzero gradient component in a minimum-eigenvalue direction. It bounds
global model objective gap, with inverse-accuracy/logarithmic regimes and
spectral conditioning constants. Theorem 3.2 perturbs the linear term for a
high-probability guarantee in the hard case. These are stronger p=2 model
optimization results, not the same deterministic original-model relative
residual test. Run 04 requests only negative model value and small gradient,
so it neither needs nor proves global model optimization. This comparison
precludes novelty claims for using GD on augmented cubic models. Matrix-vector
counts are not dense-tensor arithmetic or finite-precision costs.

[Carmon and Duchi, *First-Order Methods for Nonconvex Quadratic Minimization*,
arXiv:2003.04546v1](https://arxiv.org/pdf/2003.04546), Theorem 4.1,
Corollary 4.2 and Section 5.

Theorem 4.1 analyzes exact Krylov-subspace minimization of an indefinite
quadratic over a ball. Corollary 4.2 transfers it to cubic regularization.
Its model objective-gap bounds are exponential in iteration divided by the
square root of a shifted condition number, and proportional to `1/(t-1/2)^2`
times spectral width, squared minimizer norm, and an eigenvector-alignment
logarithm. Hard-case bounds may be vacuous; Section 5 supplies randomization.
The oracle is exact matrix-vector multiplication with exact reduced
subproblem solution. These rates are stronger than generic GD for cubic
models and must be retained as a stronger applicable structured baseline.
Applying them to original FRTM certificates requires an explicit
objective-gap-to-residual/decrease reduction and finite-precision treatment;
neither is claimed here. They do not cover general pth-order tensor models.

## 3. Outer evaluation complexity

[Birgin, Gardenghi, Martínez, Santos, Toint, *Worst-case evaluation complexity
for unconstrained nonlinear optimization using high-order regularized
models*, author manuscript, 21 April 2016](https://users.ime.usp.br/~egbirgin/publications/bgmst1.pdf),
Algorithm 1, (2.12)–(2.13), Lemma 2.3 and Theorem 2.5.

The class is lower-bounded nonconvex C^p with Lipschitz highest derivative;
derivatives are exact. Their normalization is
`||D^p f(x)-D^p f(y)||<=(p-1)! L||x-y||` and regularizer
`sigma||s||^(p+1)/(p+1)`. Thus `L=Lp/(p-1)!` and `sigma=M/p!`
match the corresponding conventions, although their Taylor estimates can be
looser. Model decrease and a relative gradient residual suffice; no global
model minimum is required. Theorem 2.5 gives first-order stationarity in
`O(epsilon^(-(p+1)/p))` evaluations. The text following (2.10) explicitly
excludes inner effort from evaluation complexity. Hence the Run 03 exponent
and non-global subproblem criterion are established baselines. Run 04 fills
a cost-accounting obligation for its particular fixed-threshold algorithm;
it does not improve the outer exponent or this baseline's assumptions.

[Gould and Toint, *An adaptive regularization algorithm for unconstrained
optimization with inexact function and derivatives values*,
arXiv:2111.14098v1](https://arxiv.org/pdf/2111.14098), Theorem 4.14,
Lemma 4.8, (4.55)–(4.56).

Assumptions f.Bb and f.D0pL require lower boundedness and global Lipschitzness
of derivatives of orders 0 through p; the algorithm also chooses radii as
Lemma 4.8 requires. It uses prescribed absolute errors, CHECK, adaptive
regularization and function evaluations. For q=1 the criterion is gradient
norm and the derivative/function evaluation order is
`epsilon^(-(p+1)/p)`, with an additive logarithmic accuracy-refinement term.
This remains a strong deterministic inexact outer baseline. It counts
evaluations at requested accuracy, not the primitive cost of delivering
certificates or all model arithmetic. Run 04's conditional sum of `C_r`
and inner work is the standard composition of call count and implementation
cost; it is not a new oracle-complexity exponent or proof that arbitrary
smooth functions admit a cheap certified oracle.

## 4. Derivative accuracy costs and certainty

[Agafonov et al., *Inexact Tensor Methods and Their Application to Stochastic
Convex Optimization*, arXiv:2012.15636v4](https://arxiv.org/pdf/2012.15636v4),
Condition 1, Lemma 2, Assumptions 1, 3–4, Theorems 4–5 and Lemmas 10–11.

The optimization setting is convex and uses different lower-order model
regularizers. Lemma 2 has factorially weighted absolute derivative-error
control. For the online oracle Lemma 10 assumes bounded random derivative
deviations and gives sample sizes of order
`tilde O((L_{i-1}+M_i)^2 delta_i^-2)` with a stated high probability;
Lemma 11 treats finite sampling without replacement. Theorem 4 is tensor
Hoeffding; Theorem 5 is the finite-population concentration result. Neither
sample guarantee is an always-valid deterministic certificate, and adaptive
multiple calls require additional probability accounting. The polynomial
oracle constructed in Run 04 instead computes exact rational coefficients
and adds a certified rank-one rational perturbation. Its logarithmic
tolerance cost is representation-specific and does not contradict sampling
lower bounds or follow from this stochastic theorem.

## 5. Per-claim reduction and limitations

| Run 04 substantial claim | Applicable reduction | Remaining limitation |
|---|---|---|
| Finite augmented-model solve with explicit local constants | Generic nonconvex descent lemma plus sufficient-decrease telescope; Boumal et al. Theorem 5 is a direct exact-gradient baseline | Conservative bounds; no PL, convexity, or global model optimization claim |
| Absolute residual implies original relative residual | Triangle inequality, local gradient Lipschitzness, `||g0||>=b`, and `tau<=b/2` | Must preserve the explicit `ell=b/(2L)` and slack `beta>0` |
| Rational all-p implementation | Rational tensor contractions and rational bisection of one square root | Unit-cost rational arithmetic; numerator/denominator growth is not bounded |
| Total cost | Run 03's proved bundle count multiplied by uniform derivative and inner operation bounds | Cost assumptions are explicit; no epsilon-independent coefficient bound follows automatically |
| Concrete certified polynomial derivatives | Exact symbolic differentiation and explicit rank-one perturbation | Restricted represented class; not a universal oracle or a stochastic sample bound |

The main advance is closure of the finite constructive inner-work obligation
for FRTM under its existing rational-oracle domain. The local smoothness
argument and standard reductions are enough; introducing convexity or a PL
inequality would unnecessarily narrow the theorem. No novelty or optimality
claim is supported by this targeted review.
