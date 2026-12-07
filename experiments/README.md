# Numerical experiments for Run 01--03

This directory contains a deliberately small implementation of E0--E4 for
the `p=2`, `n in {1,2}` results.  It is an experimental validation package,
not an optimization library and not a realizable dynamic-accuracy oracle.

## Reproduce everything

From the repository root, with Python 3 and NumPy, SciPy, and Matplotlib
installed:

```bash
cd experiments
MPLCONFIGDIR=/tmp/inexact-tensor-mpl python3 run_all.py
MPLCONFIGDIR=/tmp/inexact-tensor-mpl python3 plots.py
MPLCONFIGDIR=/tmp/inexact-tensor-mpl python3 validate.py
```

To regenerate only E4 while leaving the stored E0--E3 artifacts byte-for-byte
untouched, use `python3 run_all.py --e4-only` and
`python3 plots.py --e4-only` before validation.

`run_all.py` uses the fixed seed `20261206` and overwrites only generated
files under `experiments/results/`.  The second command constructs all plots
from the saved CSV files; it does not rerun an experiment.  The third command
checks analytic derivatives by finite differences, compares the cubic solver
against independent global differential evolution on random `n<=2` models,
and asserts all theorem checks recorded in the results.

## Files

- `core.py`: three test functions, the analytic 1D solver, the 2D secular
  solver, and Run 01--03 constants and certificates;
- `run_all.py`: the compact E0--E4 protocol and CSV/JSON output;
- `plots.py`: nine report-ready figures in both PNG and PDF;
- `validate.py`: deterministic implementation and result checks;
- `RESULTS.md`: mathematical setup, numerical findings, and limitations;
- `results/data/*.csv`: one row per step/case;
- `results/summary.json` and `results/validation.json`: aggregate checks and
  environment metadata.

The approximate derivative errors in E2 are scaled using a reference exact
step.  This is intentional offline certification for testing the proved
implications.  It must not be interpreted as an implementable inexact oracle.

E4 instead uses fixed absolute tolerances known before its step is computed.
Its deterministic gradient and Hessian perturbations have norms exactly 98%
of those tolerances. Exact derivatives are retained only to construct this
controlled simulated oracle and to validate the true output stationarity.
