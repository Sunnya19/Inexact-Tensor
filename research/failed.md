# Failed Approaches

## Run 01

- `REJECTED`: a universal small-step oracle bound forces each fixed symmetric error tensor to vanish, making the model exact; accepted-step or dynamic operator bounds are needed. See `runs/run_01/proof.md`, Theorem 1.
- `REJECTED`: scalar accepted-step accuracy does not control orthogonal gradient components. Explicit p=1 and p=2 strongly-convex counterexamples converge to nonstationary points despite exact model minimization and zero directional error (`runs/run_01/counterexamples.md`).
- `REJECTED`: exact-oracle p=1 and p=2 examples show objective increase when c_1+(M-L_p)/(p+1)!-sum eta_r/r! is nonpositive; model decrease alone is insufficient.
- `OPEN`: the candidate vector-error stationarity-rate argument was not formalized or independently reviewed as an implementable theorem; it remains unresolved.

Do not repeat these approaches without changing quantifiers or adding vector accuracy and termination assumptions.

Every future entry must preserve:

- the exact formulation of the attempted approach;
- the reason it failed;
- a counterexample, when one is available;
- the research-cycle number.
