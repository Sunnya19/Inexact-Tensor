"""Compact deterministic checks for derivatives, solver, and inequalities."""

from __future__ import annotations

import csv
import json
from pathlib import Path

import numpy as np
from scipy.optimize import differential_evolution

from core import FUNCTIONS, SEED, model_grad, model_value, solve_cubic


ROOT = Path(__file__).resolve().parent


def check_derivatives() -> float:
    rng = np.random.default_rng(SEED)
    worst = 0.0
    for name in ("quad", "sqrt", "cos", "increase"):
        fun = FUNCTIONS[name]
        for _ in range(8):
            x = rng.uniform(-2, 2, fun.dim)
            if name == "increase" and abs(x[0]) < 0.2:
                x[0] += 0.4
            v = rng.normal(size=fun.dim); v /= np.linalg.norm(v)
            h = 2e-5
            fd_g = (fun.value(x + h * v) - fun.value(x - h * v)) / (2 * h)
            fd_h = (fun.grad(x + h * v) - fun.grad(x - h * v)) / (2 * h)
            worst = max(worst, abs(fd_g - fun.grad(x) @ v), np.linalg.norm(fd_h - fun.hess(x) @ v))
    assert worst < 2e-8, worst
    return worst


def check_solver() -> dict:
    rng = np.random.default_rng(SEED)
    max_residual = max_value_gap = 0.0
    for n in (1, 2):
        for _ in range(15):
            g = rng.normal(size=n)
            Q, _ = np.linalg.qr(rng.normal(size=(n, n)))
            H = Q @ np.diag(rng.uniform(-2, 3, n)) @ Q.T
            M = float(rng.uniform(0.3, 5.0))
            s, info = solve_cubic(g, H, M)
            assert info["global_ok"], info
            bound = max(8.0, 3 * np.linalg.norm(s) + 1)
            result = differential_evolution(lambda z: model_value(g, H, M, z), [(-bound, bound)] * n,
                                            seed=SEED, tol=1e-11, polish=True)
            gap = model_value(g, H, M, s) - float(result.fun)
            max_residual = max(max_residual, info["residual"])
            max_value_gap = max(max_value_gap, abs(gap))
            assert gap <= 2e-8, gap
    return {"max_solver_residual": max_residual, "max_independent_value_gap": max_value_gap}


def check_results() -> dict:
    summary = json.loads((ROOT / "results" / "summary.json").read_text(encoding="utf-8"))
    checks = summary["checks"]
    required_zero = ["e0_global_failures", "e1_theorem_violations", "e1_shifted_theorem_violations", "e2_gradient_violations",
                     "e2_decrease_violations", "e3_rate_violations", "e3_telescope_violations",
                     "counter_nontermination_accepts"]
    assert all(checks[key] == 0 for key in required_zero), checks
    with (ROOT / "results" / "data" / "e1_one_step.csv").open(encoding="utf-8") as handle:
        rows = list(csv.DictReader(handle))
    inc = next(r for r in rows if r["function"] == "increase")
    assert float(inc["actual_decrease"]) < 0 and float(inc["A"]) <= 0, inc
    figures = list((ROOT / "results" / "figures").glob("*.png"))
    assert len(figures) == 8, len(figures)
    return {"result_checks": checks, "png_figures": len(figures), "pdf_figures": len(list((ROOT / "results" / "figures").glob("*.pdf")))}


def main() -> None:
    report = {"max_derivative_error": check_derivatives(), **check_solver(), **check_results()}
    (ROOT / "results" / "validation.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
