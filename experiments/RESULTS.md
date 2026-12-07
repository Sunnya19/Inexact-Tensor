# Results of numerical experiments E0--E4 (Run 01--03)

## Scope and reproducibility

All experiments use cubic regularization (`p=2`) in dimensions one and two,
Euclidean norms, and seed `20261206`.  The test functions are

\[
 f_q(u,v)=\tfrac12u^2+\tfrac12(v-1)^2,\qquad L_2=0,
\]

\[
 f_s(x)=\sum_i(\sqrt{1+x_i^2}-1),\qquad
 L_2=\frac{48}{25\sqrt5},
\]

and `f_c(t)=1-cos(t)`, with `L_2=1`.  Their lower bound is zero.  The model is

\[
 m(s)-f(x)=\widetilde g^Ts+\tfrac12s^T\widetilde Hs
              +\frac M6\|s\|^3.
\]

The one-dimensional subproblem is solved by enumerating all real stationary
candidates.  In two dimensions the code solves the secular equation
`(H+lambda I)s=-g`, `lambda=M||s||/2`, and checks stationarity and
`H+lambda I` positive semidefinite.  The complete suite is reproduced by the
three commands in `README.md`; raw values are in `results/data/`.

## E0: exact cubic method

Nine trajectories cover three initial scales for each test function.  All 63
subproblems passed the global-optimality checks.  The largest model-gradient
residual was `2.52e-15`.  The final true gradient norms ranged from
`6.97e-16` to `1.77e-9`; the latter is the last stored pre-update row, whose
next iterate already satisfies the `1e-8` stop.  Depending on initial scale
and `M`, 3--16 accepted steps were needed.

Derivative finite-difference checks had maximum error `2.71e-10`.  On 30
random one- and two-dimensional indefinite cubic models, comparison with an
independent differential-evolution solve gave maximum objective discrepancy
`8.92e-13` and maximum stationarity residual `6.03e-15`.

## E1: Run 01 one-step decrease

For every candidate the experiment measures

\[
 \eta_1=\frac{|e_1^Ts|}{\|s\|^3},\quad
 \eta_2=\frac{|s^TE_2s|}{\|s\|^3},\quad
 c_1=\frac{m(0)-m(s)}{\|s\|^3},
\]

and checks

\[
 f(x)-f(x+s)\ge A\|s\|^3,
 \quad A=c_1+\frac{M-L_2}{6}-\eta_1-\frac{\eta_2}{2}.
\]

Across 169 cases, 154 had `A>0` and a globally solved model.  There were zero
violations of the Run 01 inequality (tolerance `1e-9`).  The remaining 15
cases had `A<=0`: 14 still decreased the objective, demonstrating that the
condition is sufficient rather than necessary, while one increased it.

The increase is the analytic Run 01 example
`f(t)=-t/2+(2/3)|t|^3`, `x=0`, `M=1<L_2=4`.  The global model minimizer is
`s=1`, `A=-1/6`, and `f(0)-f(1)=-1/6`; hence the objective increases by
`1/6`, exactly as predicted by the sign loss.

For every noisy row the code also applies
`Delta M=6 eta_1+3 eta_2`, resolves the changed model, and recomputes all
certificates.  This recheck is essential: with fixed absolute derivative
errors, the new shorter step can have larger measured `eta_r`, so a shift
computed from the old step need not certify the new one.  Whenever the
recomputed shifted coefficient was positive, the recomputed decrease bound
again had zero violations.  This does not claim termination of an iterative
shift/refinement procedure.

## E2: Run 02 gradient transfer and exact/inexact trajectories

The exact and inexact variants start at `(3,-2)` with `M=4` on `f_q` and
`f_s`.  Derivative error and inner-solver error are varied separately.  For
each nonzero step the code measures

\[
 \kappa_1=\frac{\|e_1\|}{\|s\|^2},\quad
 \kappa_2=\frac{\|E_2s\|}{\|s\|^2},\quad
 c_2=\frac{\|Dm(s)\|}{\|s\|^2},
\]

and checks

\[
 \|\nabla f(x+s)\|\le B\|s\|^2,
 \quad B=c_2+\frac{L_2+M}{2}+\kappa_1+\kappa_2.
\]

There were 53 steps satisfying the predeclared thresholds.  This includes
all exact and derivative-inexact steps and the early inner-inexact steps;
late inner-inexact steps are retained but rejected because `c_2` grows after
division by a very small `||s||^2`.  Among certified steps, both the gradient
transfer and the Run 01 decrease inequality had zero violations.

The CSV distinguishes trajectory acceptance from certificate rejection and
separately counts derivative evaluations, inner solves, and the extra exact
reference solves used only by the offline experiment.

Exact and derivative-inexact trajectories each reached true gradient norms
below `1.5e-13` in 10 steps.  The deliberately shortened inner steps reached
about `3.1e-9` (quadratic) and `3.6e-9` (square-root) in 18 steps.  Exact true
derivatives are used for offline validation only.  The derivative errors are
scaled from an exact reference step, so this experiment is explicitly not a
realizable dynamic-accuracy oracle.

## E3: conditional estimate and counterexamples

Four continuous certified trajectories (exact and derivative-inexact on the
two bounded-below functions) use common constants
`A=min A_k` and `B=max B_k`.  Their ranges were `A in [1.886,2.407]` and
`B in [2.000,2.449]`.  For every prefix, both

\[
 A\sum_{k<N}\|s_k\|^3\le f(x_0)-f_{inf}
\]

and

\[
 \min_{1\le j\le N}\|\nabla f(x_j)\|
 \le B\left(\frac{f(x_0)-f_{inf}}{AN}\right)^{2/3}
\]

held, with zero numerical violations.  The maximum ratio of the actual
running minimum to the conditional bound was `0.663`.  No rate is inferred
from an empirical log-log slope; this is only the proved implication for
already certified accepted steps.

All four negative controls were reproduced:

1. Orthogonal gradient error is directionally invisible while the true
   gradient converges to norm one on the strongly convex quadratic.
2. At `(0,0)`, an approximate zero gradient and `s=0` satisfy scalar/model
   certificates but the true gradient norm is one.
3. Fixed nonzero errors give ratios growing to `1e14` (`r=1`) and `1e7`
   (`r=2`) by `t=1e-7`, confirming the small-step degeneration.
4. For `f=0`, `M=4`, and `kappa_1=1`, all 12 refinements are rejected even
   though the absolute error decreases from `1` to `4.88e-4`.

## E4: Run 03 fixed-threshold FRTM

E4 uses only the Run 03 theorem at theory commit
`9760f408c4dd65b8a616264a6a535fa2a783c3cc`, specialized to `p=2`.
For `c1=0.1`, `c2=0.4`, and `kappa1=kappa2=0.05`, it computes

\[
 M=L_2+6(\kappa_1+\kappa_2/2),\quad
 B=c_2+(L_2+M)/2+\kappa_1+\kappa_2,
\]

then fixes `rho=sqrt(epsilon/B)`, `delta1=kappa1*rho^2`, and
`delta2=kappa2*rho` before solving a model. The step is the global minimizer
of the augmented cubic model with `M_aug=M+6*c1`; both strict certificates
are then checked in the original model.

The simulated certified oracle does not return exact derivatives. For both
fixed signs it adds a reproducible vector error and a symmetric Hessian error
whose Euclidean/operator norms equal `0.98*delta1` and `0.98*delta2`.
Thus all 34 queried bundles have nonzero errors close to, but inside, the
allowed boundaries. True derivatives are used only to construct this
controlled oracle and for offline checks.

On the six nonstationary trajectories from `(3,-2)`, all 26 large steps
satisfied the claimed objective decrease, and each trajectory terminated by
one small step. The final independently evaluated true gradient norms were:

| epsilon | bundles (both directions) | theorem Q bound | final true gradient range |
|---:|---:|---:|---:|
| `1e-1` | `5` | `2142` | `[1.09e-2, 1.66e-2]` |
| `3e-2` | `5` | `13034` | `[1.23e-2, 1.42e-2]` |
| `1e-2` | `6` | `67727` | `[2.44e-4, 4.91e-4]` |

The separate `f=0` control stopped at the base-point rule in one bundle for
both nonzero error directions, with independently checked true gradient zero.
There were no violations of the absolute-error, model, branch-transfer,
large-step decrease, terminal-stationarity, global-subproblem, or bundle-count
checks. The smallest positive model-decrease and model-gradient certificate
slacks were about `8.46e-5` and `1.67e-5`, respectively.

The scientifically useful observation is the scale gap, not an empirical
rate: only 5--6 bundles were observed while the worst-case theorem gives
2,142--67,727. Three epsilon values and two directions cannot identify an
asymptotic exponent, and the `O(epsilon^(-3/2))` statement is only an upper
bound. The plot therefore shows normalized true stationarity and bound
conservatism; it does not fit a slope. This experiment also does not measure
the primitive cost of certified derivatives or the general inner search.

## Figures

Each is provided in PNG and PDF under `results/figures/`:

1. `e0_exact_convergence` -- exact objective and gradient trajectories;
2. `e1_decrease_bound` -- actual versus guaranteed decrease;
3. `e1_A_heatmap` -- sign and magnitude of `A` over `(M,error)`;
4. `e2_objective` -- exact/inexact objective trajectories;
5. `e2_gradient` -- exact/inexact gradient trajectories;
6. `e2_gradient_transfer` -- both sides of the Run 02 inequality;
7. `e3_conditional_rate` -- running minimum and conditional bound;
8. `e3_counterexamples` -- the four negative controls;
9. `e4_fixed_threshold` -- branch-resolved true stationarity and actual bundle
   counts against the Run 03 upper bound.

## Limitations

The suite covers only `p=2` and `n<=2`; it does not establish asymptotic
complexity, oracle cost, finite refinement, iterate convergence, or novelty.
The common-constant E3 output is selected using exact gradients offline.
Wall-clock values at this scale mostly measure Python overhead.  The tests
validate the implementation and the proved local implications, not a fully
implementable inexact-oracle algorithm.

For E4 specifically, the oracle errors are deliberately synthetic and require
exact derivatives to construct and validate them. This demonstrates behavior
under certified near-boundary perturbations, not a practical procedure for
producing such certificates on an unknown function.
