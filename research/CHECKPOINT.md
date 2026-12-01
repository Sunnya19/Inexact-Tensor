# Research Checkpoint

## State

- Last completed cycle: **2**.
- Current research status: **OPEN** - global convergence and an implementable oracle have not been proved.
- Current mathematical goal: establish a realizable global stationarity theorem
  for an inexact regularized tensor method of order `p`.

## Run 02 proof obligation (closed)

**Status: PROVED_ON_PAPER; Lean status: LEAN_PARTIAL.** Run 02 proved the following one-step gradient-transfer lemma
before claiming a global stationarity rate.

Let `p >= 1`, let `f : R^n -> R` be `C^p`, and suppose `D^p f` is
`L_p`-Lipschitz on the segment `[x, x+s]`. Freeze symmetric approximate
derivative tensors while differentiating the model

\[
\widetilde m_x(u)=f(x)+\sum_{r=1}^p
  \frac{\widetilde D^r f(x)[u]^r}{r!}
  +\frac{M}{(p+1)!}\lVert u\rVert^{p+1}.
\]

Assume the accepted step satisfies

\[
\lVert\nabla\widetilde m_x(s)\rVert_*
  \le c_2\lVert s\rVert^p
\]

and, for every `r = 1,...,p`,

\[
\lVert(\widetilde D^r f(x)-D^r f(x))[s]^{r-1}\rVert_*
  \le\kappa_r\lVert s\rVert^p.
\]

The obligation is to derive, with all tensor norms and derivative identities
made explicit,

\[
\lVert\nabla f(x+s)\rVert_*
\le\left(c_2+\frac{L_p+M}{p!}
+\sum_{r=1}^p\frac{\kappa_r}{(r-1)!}\right)\lVert s\rVert^p.
\]

This statement appeared only as a candidate in `runs/run_01/research.md`; it was
not accepted as a proved theorem by the Run 01 Reviewer. Run 02 proof: `runs/run_02/proof.md`, Theorem 1. The proof requires Euclidean geometry, frozen symmetric tensors, and explicitly `M>=0`, `L_p>=0`, `c_2>=0`, `kappa_r>=0`; its exact constant is `B=c_2+(L_p+M)/p!+sum_r kappa_r/(r-1)!`. Lean checks only the decomposition/boundary declarations listed in `runs/run_02/lean_report.md`.

## Established results from Run 01

1. **Small-step degeneracy** - `PROVED_ON_PAPER`, `LEAN_PARTIAL`.
   A fixed symmetric `r`-linear error tensor satisfying the order `p+1`
   diagonal bound throughout a neighbourhood of zero must vanish. Paper proof:
   `runs/run_01/proof.md`, Theorem 1. Lean verifies only the scalar reciprocal-
   sequence analogue
   `InexactTensor.coefficient_eq_zero_of_power_bound_on_reciprocals`.
2. **Accepted-step one-step decrease** - `PROVED_ON_PAPER`, `LEAN_PARTIAL`.
   Under the exact assumptions of `runs/run_01/proof.md`, Theorem 2,
   \[
   f(x+s)\le f(x)-\left(c_1+\frac{M-L_p}{(p+1)!}
   -\sum_{r=1}^p\frac{\eta_r}{r!}\right)\lVert s\rVert^{p+1}.
   \]
   Lean verifies the scalar algebraic transfer, not Taylor's theorem or tensors.
3. **Factorial-weighted regularization shift** - `PROVED_ON_PAPER`,
   `LEAN_PARTIAL`. The shift
   `(p+1)! sum_r eta_r/r!` preserves the base decrease coefficient after a new
   step satisfies the shifted model certificate. The finite tensor sum and
   factorial specialization are not formalized.
4. **Insufficiency of scalar accepted-step accuracy for stationarity** -
   `PROVED_ON_PAPER`; Lean status `OPEN`. The `p=1` and `p=2` counterexamples are
   in `runs/run_01/counterexamples.md` and were accepted by the Reviewer.

No Run 01 result establishes global stationarity, objective optimality,
convergence of iterates, or existence of a computable admissible step.

## Run 02 established results

- **PROVED_ON_PAPER:** partial contraction implies Run 01's scalar condition and yields `A=c_1+(M-L_p)/(p+1)!-sum_r kappa_r/r!`; strict decrease requires `A>0`.
- **PROVED_ON_PAPER:** conditional accepted-step rate `O(epsilon^(-(p+1)/p))` for an already certified sequence with uniform `A>0`, `B`, and lower-bounded objective; this is not algorithmic complexity.
- **LEAN_PARTIAL:** seven declarations in `LeanProof/LeanProof/Basic.lean`: `gradientTransfer_of_exactDecomposition`, `covectorGradientTransfer`, `diagonalScalarBound_of_partialContractionBound`, `diagonalPowerBound_of_partialContractionBound`, `zeroStep_stationary_of_covectorDecomposition`, `pOne_gradientTransfer`, `pOne_zeroStep_stationary`. Axiom audit found only `propext`, `Classical.choice`, `Quot.sound`.

## Unresolved obstacles

- Realizability and nontriviality of the partial-contraction oracle bound.
- A zero-step termination rule that certifies true stationarity.
- Existence and computability of a step satisfying both model certificates.
- Uniform constants and lower boundedness needed for telescoping.
- A complete iteration and oracle-complexity theorem for a specified algorithm.
- Primary-source comparison beyond the targeted Run 01 review.
- Lean formalization of Taylor remainders, tensor contractions, and the full
  analytic statement.
- Implementable certified oracle/acceptance mechanism, finite refinement, and
  oracle complexity remain the next mandatory obligation.

## Rejected approaches

- `REJECTED`: interpret the source scalar error bound for one fixed error tensor
  and every sufficiently small step; this forces the tensor to be zero.
- `REJECTED`: use scalar accepted-step accuracy alone to infer stationarity;
  orthogonal error components survive, as shown by the `p=1` and `p=2`
  counterexamples.
- `REJECTED`: infer objective decrease from model decrease without requiring the
  corrected coefficient to be positive; exact-oracle counterexamples exist.

## Next concrete step

In the next authorized research cycle, specify and prove an implementable
certified oracle, acceptance rule, and finite positive-tolerance refinement
mechanism (including a nonterminal step lower bound), then combine it with the
Run 01 decrease lemma. Run 02 Reviewer verdict: **APPROVE**, with the stated
realizability and complexity boundary.

## Lean status

Run 01 recorded four counted builds: three failures and one success. The successful
build checks three scalar declarations in `LeanProof/LeanProof/Basic.lean`.
Run 02 recorded two further counted builds, both successful, plus one successful
separate axiom audit. Seven new declarations check the finite-sum/covector core,
the diagonal bridge, the conditional zero-step result, and the `p=1` algebra.
The complete analytic gradient-transfer theorem and every global algorithmic
theorem remain unformalized, so their Lean status is `LEAN_PARTIAL`/`OPEN` as
specified in `runs/run_02/lean_report.md`.
