# Run 01 — Independent skeptic report

## Verdict

The Project 6 assumptions, as written, do not imply global convergence.
Their universal interpretation makes the oracle exact; their accepted-step
interpretation is nontrivial but controls only model values in the chosen
direction.

## Zero-step failure

For \(p=1\), let

\[
 f(u,v)=\tfrac12u^2+\tfrac12(v-1)^2,
 \quad x=(0,0),\quad \widetilde g=0,\quad s=0.
\]

Both model certificates and the scalar oracle bound hold trivially for any
η, but ∇f(x)=(0,−1).  Hence a nonzero-step condition or an independent,
reliable termination test is indispensable.

## Nonzero exact-subproblem failure for p = 1

Use the same strongly convex function and set, for \(M>1\),

\[
 x_k=(u_k,0),\quad \widetilde g_k=(u_k,0),\quad
 m_k(s)=f(x_k)+\langle\widetilde g_k,s\rangle+\tfrac M2\lVert s\rVert^2,
\]
\[
 s_k=(-u_k/M,0),\qquad u_{k+1}=(1-1/M)u_k.
\]

The step is the exact global minimizer of the model,
\(\nabla m_k(s_k)=0\), and

\[
 m_k(s_k)-m_k(0)=-\tfrac M2\lVert s_k\rVert^2.
\]

The oracle error is \((0,1)\), orthogonal to \(s_k\), so the accepted-step
error is zero (η₁=0).  Nevertheless (x_k\to(0,0)),
\(\nabla f(x_k)\to(0,-1)\), and \(f(x_k)\to1/2>f^*=0\).  Thus strong
convexity, nonzero steps, exact subproblem solutions, and scalar directional
accuracy still do not imply stationarity.

## Analogous failure for p = 2

Fix \(M>0\) and \(u_0>0\).  Let the iterate be \(x_k=(u_k,0)\), let the approximate gradient be
\(\widetilde g_k=(u_k,0)\), and use the exact Hessian
\(\widetilde H_k=I\) in

\[
 m_k(s)=f(x_k)+u_ks_1+\tfrac12\lVert s\rVert^2
        +\tfrac M6\lVert s\rVert^3.
\]

Choose \(t_k>0\) from \(u_k=t_k+(M/2)t_k^2\), put
\(s_k=(-t_k,0)\), and set \(u_{k+1}=u_k-t_k=(M/2)t_k^2\).
For fixed \(\rho=\lVert s\rVert\), the linear term is minimized at
\(s=(-\rho,0)\); the remaining one-variable function is strictly convex and
has its unique critical point at \(\rho=t_k\).  Thus \(s_k\) is a global
minimizer, \(\nabla m_k(s_k)=0\), and

\[
 m_k(s_k)-m_k(0)=-\tfrac12t_k^2-\tfrac M3t_k^3
 \le-\tfrac M3\lVert s_k\rVert^3.
\]

Both scalar oracle errors along \(s_k\) are zero, while the true gradient
again tends to \((0,-1)\).  This rules out an explanation specific to first
order.

## One-step increase when regularization is too small

Even with an exact oracle, a quantitative condition on \(M\) is needed.

- For \(p=1\), take \(f(z)=3z^2/2\), \(x=1\), \(M=1\), and the exact model
  minimizer \(s=-3\).  The model decreases by \(9/2\), but
  \(f(-2)-f(1)=9/2>0\).
- For \(p=2\), take \(f(z)=-z/2+(2/3)|z|^3\), \(x=0\), \(M=1\), and
  \(s=1\).  Here \(D^2f\) is Lipschitz with \(L_2=4\), the cubic model has
  a stationary global minimizer at \(s=1\) and decreases by \(1/3\), yet
  \(f(1)-f(0)=1/6>0\).

These examples agree with the corrected coefficient

\[
 A=c_1+\frac{M-L_p}{(p+1)!}
   -\sum_{r=1}^p\frac{\eta_r}{r!},
\]

which must be positive.

## Hidden assumptions exposed

A future global theorem must state: the ambient finite-dimensional normed or
Hilbert space and dual norm; symmetry of derivative tensors; segmentwise
Lipschitz regularity; exactness/accuracy of the constant model term; uniform
control of (c_1,c_2,M,η_r) or stronger vector bounds; lower boundedness
of \(f\); the acceptance and zero-step termination rules; subproblem
well-posedness; and whether “global convergence” means stationarity,
objective convergence, or convergence of iterates.  Objective optimality
also needs convexity, while convergence of iterates generally needs still
stronger structure.

The literature comparison in `research.md` supports the same boundary:
published methods use partial-contraction/operator accuracy, lower-order
regularizers, adaptive accuracy, or acceptance mechanisms absent from the
slide.
