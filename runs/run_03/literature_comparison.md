# Run 03 — Primary-literature comparison

No novelty claim is made. The fixed-target theorem combines standard Taylor
remainder estimates with certified absolute derivative accuracy and a new
proof organization tailored to the presentation's model certificates.

| Source and exact result | Class and assumptions | Oracle/model | Criterion and complexity | Applicability and limitation |
|---|---|---|---|---|
| Agafonov, Kamzolov, Dvurechensky, Gasnikov, Takáč, *Inexact Tensor Methods and Their Application to Stochastic Convex Optimization*, arXiv:2012.15636v4, Condition 1 (6), Lemmas 1–2 (12)–(14), Theorem 2 (24), Corollary 1 (36)–(37); stochastic realization in Lemmas 10–11 and Corollary 3 | Convex \(C^p\) objectives; globally Lipschitz \(D^pf\); Euclidean tensor norms | Certified absolute operator levels \(\delta_i\); model adds lower-order power regularizers | Theorem 2 and Corollary 1 give deterministic convex objective rates; Lemmas 10–11 and Corollary 3 instantiate stochastic derivative accuracy and rates | Lemma 2 supplies the same factorial absolute-error gradient mechanism. Their convex objective criterion and model are not a substitution for Run 03's nonconvex gradient theorem. Theorem 5 is a concentration inequality and is not cited as a method-rate theorem. |
| Agafonov et al., WIAS Preprint 2818, Condition 1 (8), Lemma 3.1 (15), Lemma 3.2 (16)–(17), Theorem 3.3 (18)–(20), Theorem 4.2 and Corollary 4.3 | Earlier version of the same convex program | Condition 1 uses target-scaled derivative accuracy; Lemmas 3.1–3.2 give value/gradient/Hessian model-error bounds | Theorem 3.3 supplies the model inequalities; Theorem 4.2 and Corollary 4.3 give convex objective-rate and target-accuracy results | Corrects a version mismatch in immutable Run 02: its equation numbers (8), (16), etc. refer to this preprint, not arXiv v4. |
| Birgin, Gardenghi, Martínez, Santos, Toint, *Worst-case evaluation complexity for unconstrained nonlinear optimization using high-order regularized models*, Math. Programming 163 (2017), Algorithm 1, Lemma 2.3, Theorem 2.5 | Lower-bounded nonconvex \(C^p\); Lipschitz highest derivative | Exact derivatives; regularized Taylor model and ratio acceptance | \(\|\nabla f\|\le\varepsilon\); \(O(\varepsilon^{-(p+1)/p})\) evaluations; inner work excluded | Strong exact-oracle baseline. With \(\sigma=M/p!\), its gradient-transfer normalization matches the exact part of Runs 02–03. The exponent is not novel. |
| Bellavia, Gurioli, Morini, Toint, *Adaptive Regularization Algorithms with Inexact Evaluations for Nonconvex Optimization*, SIAM J. Optim. 29 (2019), VERIFY Algorithm 3.1, modified Algorithm 3.3, Lemmas 3.1, 3.5, Theorems 4.5–4.6 and 5.1 | Lower-bounded nonconvex \(C^{p,\beta}\); possibly constrained; inexact function and derivatives | Dynamic absolute accuracy; VERIFY has relative and absolute alternatives; adaptive regularization, rejection, and repeated evaluations | Approximate \(q\)-th order necessity. For \(q=1,\beta=1\), exponent \((p+1)/p\); Theorem 4.5 has multiplicative refinement count, Theorem 5.1 an additive refinement count under monotone accuracy | Strong adaptive baseline. Their termination may use either gradient condition (2.10) or Taylor-decrement condition (3.21); these must not be identified. Run 03 requests its positive target immediately and uses no function ratio, but hides target cost in its oracle. |
| Gould and Toint, *An adaptive regularization algorithm for unconstrained optimization with inexact function and derivatives values*, arXiv:2111.14098v1, CHECK Algorithm 2.1, AR\(qp\)EDA2 Algorithm 3.1, Lemma 4.8, Theorem 4.14, (4.55)–(4.56) | Globally lower-bounded objective; every derivative of orders \(0,\ldots,p\) globally Lipschitz; radius conditions | Absolute errors requested before computation; adaptive checks and function values | Strong \(q\)-th order criterion; for \(q=1\), exactly gradient norm. \(O(\varepsilon^{-(p+1)/p})\) function and derivative bundles plus an additive logarithmic derivative term | Strongest direct deterministic inexact gradient baseline found. Its regularity and algorithm are substantially stronger/different; it already establishes the same order. |

## Dynamic accuracy versus fixed \(\rho\)

VERIFY adapts derivative accuracy to a computed Taylor decrement and contains
explicit relative/absolute branches, rejected steps, and function accuracy.
Its finite refinement proof is robust and algorithmically useful. FRTM instead
sets

\[
 \delta_r=\kappa_r(\varepsilon/B)^{(p-r+1)/p}
\]

before the first model solve. A large step automatically meets the Run 02
partial-contraction test; a small step is an immediate stationarity
certificate. This is simpler at the outer level, but only because the oracle
is assumed able to deliver the final certified target and the inner solver is
a theoretical enumerator.

## Standard-reduction and novelty check

The small-step estimate is the absolute-error Taylor-gradient estimate of
Agafonov et al. plus the model residual and regularizer gradient. The
large-step estimate is exactly Runs 01–02 after the elementary power bridge.
The telescoping exponent equals Birgin et al., Bellavia et al., and Gould–Toint.
Thus neither the analytic order nor the certified-accuracy principle is new.
The useful contribution of Run 03 is a precise sufficient mechanism for the
specific source certificates, including admissible-step existence and an
explicit separation of outer oracle calls from unresolved primitive and inner
costs.

## Primary sources

- Agafonov et al. arXiv v4: https://arxiv.org/pdf/2012.15636v4
- Agafonov et al. WIAS 2818: https://www.wias-berlin.de/preprint/2818/wias_preprints_2818.pdf
- Birgin et al.: https://users.ime.usp.br/~egbirgin/publications/bgmst1.pdf
- Bellavia et al.: https://arxiv.org/pdf/1811.03831v3
- Gould–Toint: https://arxiv.org/pdf/2111.14098v1
