# Run 02 — Primary-literature comparison

No novelty claim is made.  The local gradient-transfer lemma follows by a
standard specialization of known Taylor-gradient and partial-contraction
estimates.  The table records the strongest applicable baselines checked in
this cycle.

| Source and exact result | Class and assumptions | Oracle/model | Criterion and complexity | Applicability and limitation |
|---|---|---|---|---|
| Agafonov, Kamzolov, Dvurechensky, Gasnikov, Takáč, *Inexact Tensor Methods and Their Application to Stochastic Convex Optimization*, arXiv:2012.15636v4, Condition 1 (8), Taylor bounds (12)–(14), Lemmas 1–2 (15)–(17), Theorem 3 (18)–(19), Theorem 5 and Corollary 1 | Convex \(C^p\) objective on Euclidean space; globally Lipschitz \(D^pf\); induced tensor norms | Partial-contraction error scaled by target \(\varepsilon^{(p-i+1)/p}\|s\|^{i-1}\), not by the unknown accepted-step length. Their implementable model adds lower-order power regularizers; stochastic sections give sample-size rules. | Objective residual for convex minimization; nonaccelerated inexact tensor rates, including \(O(\varepsilon^{-1/p})\) iteration scaling in their normalization. | Lemma 2 (16) contains the same factorial-weighted gradient-error mechanism. Run 02 localizes it to one step with \(\delta_i=\kappa_i\|s\|^{p+1-i}\), adds model residual and the regularizer gradient. Their global theorem is not a direct substitution: convexity, target-based accuracy, model, and criterion differ. |
| Birgin, Gardenghi, Martínez, Santos, Toint, *Worst-case evaluation complexity for unconstrained nonlinear optimization using high-order regularized models*, Math. Programming 163 (2017), Algorithm 1, Lemma 2.3 (2.19), Theorem 2.5 | Lower-bounded nonconvex \(C^p\) objective with Lipschitz \(p\)th derivative; exact derivatives | Exact Taylor model plus \(\sigma\|s\|^{p+1}/(p+1)\); strict model decrease, model-gradient residual, and ratio acceptance | First-order stationarity \(\|\nabla f\|\le\varepsilon\); \(O(\varepsilon^{-(p+1)/p})\) objective/derivative evaluations; internal model cost excluded | Closest exact-oracle gradient-norm baseline. Under \(\sigma=M/p!\), Lemma 2.3 is the exact-oracle transfer analogue. Run 02 adds oracle errors but has not reproduced their complete acceptance algorithm or evaluation count. |
| Bellavia, Gurioli, Morini, Toint, *Adaptive Regularization Algorithms with Inexact Evaluations for Nonconvex Optimization*, SIAM J. Optim. 29 (2019), Lemma 2.1, condition (2.13), VERIFY Algorithm 3.1, modified step Algorithm 3.3, Lemmas 3.5 and 4.4, Theorems 4.5–4.6 and 5.1 | Lower-bounded possibly constrained nonconvex \(C^{p,\beta}\) class; Hölder highest derivative; absolute certified derivative-error bounds | Dynamic absolute accuracy, relative Taylor-decrement verification, acceptance/rejection, repeated derivative evaluation and model solution, explicit stopping alternatives | Taylor-based approximate \(q\)th-order necessity. \(O(\varepsilon^{-(p+\beta)/(p-q+\beta)})\) iterations; generally an extra \(|\log\varepsilon|\) factor for derivative evaluations; Theorem 5.1 gives an additive logarithm under a stricter strategy | Strongest inexact adaptive baseline. For \(q=1,\beta=1\), the exponent is \((p+1)/p\). It proves finite refinement using mechanisms absent from the source slide. Its criterion/model cannot be silently identified with the Run 02 accepted-step condition. |
| Cartis, Gould, Toint, *Sharp Worst-Case Evaluation Complexity Bounds for Arbitrary-Order Nonconvex Optimization with Inexpensive Constraints*, SIAM J. Optim. 30 (2020), Lemma 2.1 (2.5), Algorithm 2.1, Theorem 3.4 | Lower-bounded \(C^{p,\beta}\) objective, exact derivatives, inexpensive constraints | Exact high-order Taylor models with adaptive regularization and acceptance | Approximate \(q\)th-order necessary point; \(O(\varepsilon^{-(p+\beta)/(p-q+\beta)})\). For unconstrained \(q=1,\beta=1\), this is gradient norm and exponent \((p+1)/p\). | Supplies the sharp exact-oracle baseline and the derivative Taylor remainder. It does not realize the inexact partial-contraction oracle. |

## Standard-reduction check

The Run 02 gradient-transfer estimate is obtained by taking the known gradient
Taylor remainder \(L_p\|s\|^p/p!\), adding the factorial-weighted
partial-contraction error of Agafonov et al., and subtracting the gradient of
the regularizer and the approximate model residual.  Thus it should not be
presented as a new analytic phenomenon.

The conditional accepted-step exponent is likewise not novel: it matches the
exact regularization bound of Birgin et al. and the \(q=1,\beta=1\) case of
Bellavia et al. and Cartis et al.  What Run 02 establishes is only that the
same telescoping implication follows once its stronger per-step certificates
are assumed uniformly.

## Primary sources

- Agafonov et al.: https://arxiv.org/pdf/2012.15636v4
- Birgin et al.: https://users.ime.usp.br/~egbirgin/publications/bgmst1.pdf
- Bellavia et al.: https://arxiv.org/pdf/1811.03831
- Cartis et al.: https://doi.org/10.1137/17M1144854
