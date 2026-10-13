# Run 01 — Independent review

## Verdict

The local Run 01 result is mathematically correct. No critical error was
found. It must not be represented as a proof of global convergence, and the
Lean formalization covers only the scalar algebraic core.

## Findings by severity

### Critical

None.

### Major

1. Lean verifies the abstract scalar implication behind one-step decrease,
   preservation of its coefficient under `R ≥ L + S`, and scalar degeneracy
   on the sequence `1/(n+1)`. It does not formalize Taylor's theorem,
   multilinear tensors and polarization, factorial aggregation from the
   individual oracle bounds, the full analytic theorems, the counterexamples,
   or an iterative convergence result.
2. The global objective remains open. The scalar accepted-step condition does
   not control the true gradient. The stronger vector condition in
   `research.md` is only a candidate for a future proof; its displayed rate
   was not reviewed as a complete implementable algorithmic theorem.

### Minor

1. The \(p=2\) nonstationarity counterexample needed \(M>0\), \(u_0>0\),
   the iterate recursion, and a proof that its radial minimizer is global.
2. The example \(f(z)=-z/2+(2/3)|z|^3\) is valid: \(f\in C^2\),
   \(f''(z)=4|z|\), and \(D^2f\) is 4-Lipschitz. Its exact cubic model with
   \(M=1\) is globally minimized at \(s=1\).
3. \(C=(p+1)!\) is the smallest universal constant for an unweighted shift
   \(C\sum_r\eta_r\); it is only coarser relative to the exact weighted shift.

The documentation corrections in points 1 and 3 were applied in the single
targeted correction round. No mathematical or Lean-source correction was
required.

## Claims accepted as rigorously proved

- A fixed symmetric oracle-error tensor satisfying the displayed higher-order
  bound throughout a neighbourhood of zero must vanish.
- The one-step inequality

  \[
  f(x+s)\le f(x)-\left(c_1+\frac{M-L_p}{(p+1)!}
  -\sum_{r=1}^p\frac{\eta_r}{r!}\right)\lVert s\rVert^{p+1}.
  \]
- The exact factorial-weighted regularization shift.
- The stated counterexamples and the insufficiency of scalar accepted-step
  accuracy for stationarity.

Global convergence, existence of an admissible step, convergence of iterates,
objective optimality, and the candidate stationarity-rate theorem are not
accepted as proved in this cycle.

## Literature and Lean audit

The targeted comparison with Agafonov et al. and Bellavia et al. is accurate
and supports no novelty claim. Four counted Lean builds were found: three
failed and the fourth succeeded. The checked source contains no `sorry`,
`admit`, or user-declared `axiom`.
