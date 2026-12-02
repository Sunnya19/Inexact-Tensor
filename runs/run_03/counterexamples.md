# Run 03 — Independent skeptic findings

## Verdict

The fixed-\(\rho\) dichotomy survives independent attack. It avoids the Run 02
stationary-point obstruction only because every short step terminates with a
direct stationarity certificate. The following limitations remain essential.

## Counterexample 1: a plain global minimizer still gives no uniform
positive \(c_1\) — `REJECTED`

The Run 02 phenomenon persists even when the model gradient at zero has a
fixed nonzero magnitude. For \(p=3\), fixed \(M,G>0\), and \(a>0\), let

\[
 m_{a,S}(t)-m_{a,S}(0)=R\left[
 \left(\frac tS-1\right)^2
 \left(\left(\frac tS\right)^2+a\right)-a\right],
\]

where

\[
 R=\frac{MS^4}{24},\qquad S^3=\frac{12G}{Ma}.
\]

This is a cubic Taylor polynomial plus \(Mt^4/24\). Its unique global
minimizer is \(t=S\), and

\[
 |m'_{a,S}(0)|=G,
 \qquad
 \frac{m_{a,S}(0)-m_{a,S}(S)}{|S|^4}=\frac{Ma}{24}\longrightarrow0.
\]

Thus neither exact global minimization nor a fixed positive lower bound on the
base gradient implies a universal positive \(c_1\). Run 03 does not make that
inference: it obtains strict feasibility by minimizing the augmented function
\(m+c_1\|s\|^{p+1}\) and searches for a point satisfying the original model's
two tests.

## Counterexample 2: short-step refine-and-resolve still fails — `REJECTED`

If a scheme receives \(\|s\|<\rho\) and again asks for the step-dependent
condition \(\delta_1\le\kappa_1\|s\|^p\), rather than terminating, the
stationary example from Run 02 remains fatal. For \(f\equiv0\), gradient
error \(\delta_j>0\), and exact regularized-model minimization,

\[
 \|s_j\|^p=\frac{p!\delta_j}{M}.
\]

When \(M>p!\kappa_1\), the test fails at every positive accuracy. Therefore
fixed target accuracy is sufficient only together with the direct short-step
bound in `proof.md`, Lemma 4.

With Run 03's target \(\delta_1=\kappa_1\rho^p\) and compatible
\(M\ge L_p+(p+1)!\sum_r\kappa_r/r!\), this example instead produces
\(\|s\|<\rho\) and correctly terminates.

## Exact solution of arbitrary smooth subproblems — `OPEN`

Coercivity proves that a global minimizer exists; it does not prove that an
exact global optimizer terminates on arbitrary real input. Run 03 therefore
states a narrower computable class: rational returned coefficients and
certified decidable real-algebraic comparisons. Strict feasibility creates an
open set, so fair rational enumeration terminates. This gives no practical
arithmetic bound. Any claim of polynomial or even explicit inner complexity
without an additional solver theorem is `REJECTED`.

## Primitive oracle cost — `OPEN`

One certified tensor request is an oracle call, independently of the work
needed to produce it. Without supplied cost functions \(C_r(\delta)\), the
outer \(O(\varepsilon^{-(p+1)/p})\) bundle count is not bit or sample
complexity. Calling it total computational complexity is `REJECTED`.

## Boundary cases

- The theorem requires \(\varepsilon>0\). Finite exact stationarity at
  \(\varepsilon=0\) does not follow.
- If \(f(x_0)=f_{\inf}\), the first iteration must terminate: a large step
  would contradict the lower bound.
- The exact-oracle specialization is obtained as a limiting separate case;
  the stated computable theorem uses \(\kappa_r>0\) to request positive
  tolerances.
- For \(p=1\), the exponent is \(2\); for \(p=2\), it is \(3/2\).
- First-order stationarity implies neither objective optimality without
  convexity nor convergence of the iterate sequence.

## Nontriviality

The oracle class is not exact-only. For rational \(a>1\),
\(f(x)=x^2/2+a\cos x\) is lower bounded and nonconvex; interval evaluation of
trigonometric derivatives yields rational approximations with certified
positive absolute errors. Thus the assumptions describe genuine inexactness,
although they remain stronger than an ordinary floating-point oracle.
