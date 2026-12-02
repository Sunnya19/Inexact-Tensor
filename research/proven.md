# Proven Results

## Run 01

1. **Small-step degeneracy — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.** Under Theorem 1 of `runs/run_01/proof.md`, a fixed symmetric r-linear error form with the O(||s||^(p+1)) diagonal bound on a zero neighbourhood is zero. Lean verifies only the scalar discrete analogue `coefficient_eq_zero_of_power_bound_on_reciprocals`, not polarization.
2. **Accepted-step one-step decrease — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.** Under the exact assumptions of Theorem 2 in `runs/run_01/proof.md`, the displayed value decrease inequality holds. Lean verifies only the abstract scalar lemmas `oneStep_decrease_of_inexact_model` and `oneStep_decrease_preserves_coefficient` in `LeanProof/LeanProof/Basic.lean`.
3. **Exact weighted regularization shift — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.** The shift (p+1)! sum eta_r/r! preserves the base coefficient after a new step satisfies the shifted certificate.

These are local results only. Global convergence, stationarity, admissible step existence, iterate convergence, and objective optimality are not proven. Future entries must retain exact assumptions and the narrow Lean boundary.

Every future entry must include:

- the exact mathematical statement and all assumptions;
- a reference to the complete proof;
- the research-cycle number;
- the precise Lean verification status and relevant Lean file, when applicable.

## Run 03

1. **Fixed-threshold FRTM stationarity — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.**
Under the exact assumptions, constants, oracle, stopping rule, and large/small
step split in `runs/run_03/proof.md`, termination yields epsilon-stationarity
and at most `floor((f(x0)-f_inf)/c1*(B/epsilon)^((p+1)/p))+1` certified bundles.
This proves first-order stationarity only.
2. **Finite geometric target refinement — `PROVED_ON_PAPER`.** For bounds
`d_r gamma^j`, `0<gamma<1`, the displayed `J` in `proof.md` suffices; bundle
bounds are `Q+J` (retained) or `(J+1)Q` (restarted).
3. **Lean boundary.** The seven declarations listed in
`runs/run_03/lean_report.md` are `LEAN_VERIFIED`; they establish only power,
weighted-sum, norm-transfer, and strict-witness compatibility lemmas. No full
analytic or algorithmic theorem is `LEAN_VERIFIED`.

## Run 02

1. **Gradient-transfer lemma — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.** Under the exact Euclidean, frozen-symmetric-tensor assumptions and nonnegative constants stated in `runs/run_02/proof.md`, `||Df(x+s)||_* <= B||s||^p`, with `B=c_2+(L_p+M)/p!+sum_r kappa_r/(r-1)!`. Proof: `runs/run_02/proof.md`, Theorem 1.
2. **Compatibility and conditional rate — `PROVED_ON_PAPER`.** Partial contraction gives the Run 01 decrease coefficient `A=c_1+(M-L_p)/(p+1)!-sum kappa_r/r!`; a pre-certified sequence with `A>0` and lower-bounded objective has the conditional `O(epsilon^(-(p+1)/p))` accepted-step rate. Proof: `runs/run_02/proof.md`, Corollary 2 and Theorem 3. Not an implemented complexity theorem.
3. **Lean boundary.** `LEAN_PARTIAL` in `runs/run_02/lean_report.md`; seven declarations are listed there, with no forbidden axioms/placeholders.

Successful Lean verification of an auxiliary lemma must never be reported as verification of the full theorem unless the full theorem itself has been formalized and checked.

## Run 05

1. **Fixed-grid rounded solver — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.** Theorem
   5.1 preserves strict certificates and the Run 04 test bound under
   `n2^(-t)<=h tau/8`.
2. **Rational-growth and bit theorem — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.**
   Propositions 5.2--5.3 and Theorem 5.4 establish exact denominator examples,
   explicit heights, and (5.19)--(5.20) for the stated polynomial contract.
3. **Four kernels — `LEAN_VERIFIED`.** Exact names are in
   `runs/run_05/lean_report.md`; the complete analytic/bit theorem is not.

## Run 04

1. **Constructive rounded-gradient inner solver — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.** Under the exact constants in `runs/run_04/proof.md`, termination is at most `floor(32D/(3h tau^2))+1` tests and both strict FRTM certificates hold.
2. **Conditional total unit-rational complexity — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.** Formula (7.5) combines Run 03's `Q,Z` with supplied derivative costs and explicit dense arithmetic bounds; (8.2) is narrow polynomial-oracle evidence.
3. **Six Lean kernels — `LEAN_VERIFIED`.** Exact names and boundary are in `runs/run_04/lean_report.md`; this does not verify the full theorem.
