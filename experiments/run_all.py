"""Run the compact E0--E3 suite and write raw CSV/JSON data."""

from __future__ import annotations

import csv
import json
import platform
from pathlib import Path
import subprocess
import time

import matplotlib
import numpy as np
import scipy

from core import FUNCTIONS, SEED, certificate, deterministic_errors, model_grad, model_value, solve_cubic


ROOT = Path(__file__).resolve().parent
OUT = ROOT / "results"
DATA = OUT / "data"
FIGURES = OUT / "figures"
ATOL = 1e-10
RTOL = 1e-8


def write_csv(name: str, rows: list[dict]) -> None:
    path = DATA / name
    keys = sorted({key for row in rows for key in row})
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=keys, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def trajectory(fun_name: str, x0: list[float], M: float, variant: str, max_steps: int = 80) -> list[dict]:
    fun = FUNCTIONS[fun_name]
    x = np.array(x0, dtype=float)
    rows: list[dict] = []
    noise = 0.0 if variant == "exact" else 0.01
    inner_scale = 0.82 if variant == "inexact_inner" else 1.0
    for k in range(max_steps):
        g, H = fun.grad(x), fun.hess(x)
        exact_reference, reference_info = solve_cubic(g, H, M)
        e1, E2 = deterministic_errors(x, exact_reference, noise)
        gt, Ht = g + e1, H + E2
        if variant == "exact":
            exact_model_step, info, solves_this_step = exact_reference, reference_info, 1
        else:
            exact_model_step, info = solve_cubic(gt, Ht, M)
            solves_this_step = 2  # includes the offline exact-reference solve
        s = inner_scale * exact_model_step
        cert = certificate(fun, x, s, gt, Ht, M)
        row = {
            "experiment": "E0" if variant == "exact" else "E2",
            "function": fun_name,
            "variant": variant,
            "iteration": k,
            "M": M,
            "f": fun.value(x),
            "grad_norm": float(np.linalg.norm(g)),
            "x": json.dumps(x.tolist()),
            "derivative_evaluations": k + 1,
            "inner_solves_cumulative": solves_this_step * (k + 1),
            "offline_reference_solves_cumulative": (k + 1) if variant != "exact" else 0,
            "solve_seconds": info["solve_seconds"],
            "global_subproblem": info["global_ok"] if inner_scale == 1.0 else False,
            **cert,
        }
        row["decrease_ok"] = cert.get("decrease_slack", -1.0) >= -ATOL - RTOL * abs(cert.get("actual_decrease", 0.0))
        row["gradient_ok"] = cert.get("gradient_slack", -1.0) >= -ATOL - RTOL * cert.get("gradient_bound", 0.0)
        row["predeclared_certified"] = bool(
            cert.get("A", -1.0) > 0
            and cert.get("kappa1", 1.0) <= 0.03
            and cert.get("kappa2", 1.0) <= 0.03
            and cert.get("c2", 1.0) <= (2.0 if variant == "inexact_inner" else 1e-6)
        )
        row["trajectory_accepted"] = True
        row["certificate_rejected"] = not row["predeclared_certified"]
        rows.append(row)
        x = x + s
        if np.linalg.norm(fun.grad(x)) <= 1e-8 or np.linalg.norm(s) <= 1e-13:
            break
    return rows


def run_e0() -> list[dict]:
    configs = [
        ("quad", [0.1, 1.1], 0.5), ("quad", [1.0, 0.0], 1.0), ("quad", [4.0, -2.0], 5.0),
        ("sqrt", [0.1, -0.1], FUNCTIONS["sqrt"].L2),
        ("sqrt", [1.0, -0.5], 2 * FUNCTIONS["sqrt"].L2),
        ("sqrt", [4.0, -3.0], 10 * FUNCTIONS["sqrt"].L2),
        ("cos", [0.1], 1.0), ("cos", [2.5], 2.0), ("cos", [4.0], 10.0),
    ]
    rows: list[dict] = []
    for name, x0, M in configs:
        run = trajectory(name, x0, M, "exact")
        run_id = f"{name}_x{'_'.join(map(str, x0))}_M{M:.5g}"
        for row in run:
            row["run_id"] = run_id
        rows.extend(run)
    return rows


def error_direction(kind: str, g: np.ndarray) -> np.ndarray:
    if g.size == 1:
        base = np.array([1.0])
    elif kind == "orthogonal":
        base = np.array([-g[1], g[0]])
    else:
        base = g.copy()
    if np.linalg.norm(base) < 1e-14:
        base = np.ones_like(g)
    base /= np.linalg.norm(base)
    return -base if kind == "antiparallel" else base


def run_e1() -> list[dict]:
    cases = [("quad", np.array([1.5, -0.5])), ("sqrt", np.array([1.5, -1.0])), ("cos", np.array([2.5]))]
    levels = [0.0, 1e-4, 1e-3, 1e-2, 5e-2, 2e-1, 5e-1, 1.0]
    directions = ["parallel", "antiparallel", "orthogonal"]
    rows: list[dict] = []
    for fun_name, x in cases:
        fun = FUNCTIONS[fun_name]
        for M in [max(0.5, fun.L2), max(1.0, 2 * fun.L2), max(3.0, 6 * fun.L2)]:
            for level in levels:
                for direction in directions[:1] if fun.dim == 1 else directions:
                    g, H = fun.grad(x), fun.hess(x)
                    e1 = level * error_direction(direction, g)
                    shape = np.ones((1, 1)) if fun.dim == 1 else np.array([[0.8, 0.6], [0.6, -0.8]])
                    E2 = level * shape
                    gt, Ht = g + e1, H + E2
                    s, info = solve_cubic(gt, Ht, M)
                    cert = certificate(fun, x, s, gt, Ht, M)
                    shift = 6 * cert["eta1"] + 3 * cert["eta2"]
                    shifted_s, shifted_info = solve_cubic(gt, Ht, M + shift)
                    shifted = certificate(fun, x, shifted_s, gt, Ht, M + shift)
                    rows.append({
                        "experiment": "E1", "function": fun_name, "M": M, "error_level": level,
                        "direction": direction, "solver_global": info["global_ok"], "shift": shift,
                        "shifted_step_norm": shifted["step_norm"], "shifted_A": shifted["A"],
                        "shifted_slack": shifted["decrease_slack"], "shifted_global": shifted_info["global_ok"],
                        **cert,
                    })
    # Exact Run 01 increase counterexample: x=0, M=1, global minimizer s=1.
    fun = FUNCTIONS["increase"]
    x = np.array([0.0])
    s, info = solve_cubic(fun.grad(x), fun.hess(x), 1.0)
    rows.append({"experiment": "E1", "function": "increase", "M": 1.0, "error_level": 0.0,
                 "direction": "exact_counterexample", "solver_global": info["global_ok"], "shift": 0.0,
                 **certificate(fun, x, s, fun.grad(x), fun.hess(x), 1.0)})
    return rows


def run_e2() -> list[dict]:
    rows: list[dict] = []
    for name, x0, M in [("quad", [3.0, -2.0], 4.0), ("sqrt", [3.0, -2.0], 4.0)]:
        for variant in ["exact", "inexact_derivatives", "inexact_inner"]:
            run = trajectory(name, x0, M, variant)
            for row in run:
                row["run_id"] = f"{name}_{variant}"
            rows.extend(run)
    return rows


def run_e3(e2_rows: list[dict]) -> tuple[list[dict], list[dict]]:
    rate_rows: list[dict] = []
    for run_id in sorted({r["run_id"] for r in e2_rows if r["variant"] != "inexact_inner"}):
        seq = [r for r in e2_rows if r["run_id"] == run_id and r["predeclared_certified"]]
        if not seq:
            continue
        A = min(float(r["A"]) for r in seq)
        B = max(float(r["B"]) for r in seq)
        delta = float(seq[0]["f"])
        cumulative = 0.0
        running = float("inf")
        for j, row in enumerate(seq, 1):
            cumulative += float(row["step_norm"]) ** 3
            running = min(running, float(row["next_grad_norm"]))
            bound = B * (delta / (A * j)) ** (2.0 / 3.0)
            rate_rows.append({"experiment": "E3", "run_id": run_id, "N": j, "A_common": A, "B_common": B,
                              "running_min_grad": running, "rate_bound": bound,
                              "telescope_lhs": A * cumulative, "delta": delta,
                              "rate_slack": bound - running, "telescope_slack": delta - A * cumulative})

    counter: list[dict] = []
    # C1: orthogonal gradient error and exact cubic-model minimizers.
    fun = FUNCTIONS["quad"]
    x = np.array([2.0, 0.0])
    for k in range(10):
        gt = np.array([x[0], 0.0])
        s, _ = solve_cubic(gt, np.eye(2), 2.0)
        true_error = gt - fun.grad(x)
        counter.append({"counterexample": "orthogonal", "index": k, "step_norm": np.linalg.norm(s),
                        "directional_error": abs(true_error @ s), "full_error": np.linalg.norm(true_error),
                        "true_grad_norm": np.linalg.norm(fun.grad(x))})
        x += s
    # C2: zero step.
    x = np.array([0.0, 0.0])
    counter.append({"counterexample": "zero_step", "index": 0, "step_norm": 0.0, "directional_error": 0.0,
                    "full_error": 1.0, "true_grad_norm": np.linalg.norm(fun.grad(x))})
    # C3: fixed E_r ratios, r=1 and r=2, p=2.
    for r in (1, 2):
        for j, t in enumerate(np.logspace(-1, -7, 7)):
            ratio = t**r / t**3
            counter.append({"counterexample": f"fixed_tensor_r{r}", "index": j, "t": t, "ratio": ratio})
    # C4: refinement never accepted for M=4 > 2*kappa1=2.
    M, kappa = 4.0, 1.0
    for j in range(12):
        delta = 0.5**j
        h = np.sqrt(2.0 * delta / M)
        counter.append({"counterexample": "nontermination", "index": j, "delta": delta, "step_norm": h,
                        "lhs": delta, "rhs": kappa * h**2, "accepted": delta <= kappa * h**2})
    return rate_rows, counter


def main() -> None:
    started = time.perf_counter()
    np.random.seed(SEED)
    DATA.mkdir(parents=True, exist_ok=True)
    FIGURES.mkdir(parents=True, exist_ok=True)
    e0 = run_e0()
    e1 = run_e1()
    e2 = run_e2()
    e3_rate, e3_counter = run_e3(e2)
    write_csv("e0_trajectories.csv", e0)
    write_csv("e1_one_step.csv", e1)
    write_csv("e2_trajectories.csv", e2)
    write_csv("e3_rate.csv", e3_rate)
    write_csv("e3_counterexamples.csv", e3_counter)
    elapsed = time.perf_counter() - started
    try:
        git_sha = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip()
    except Exception:
        git_sha = "unavailable"
    certified = [r for r in e2 if r["predeclared_certified"]]
    summary = {
        "seed": SEED,
        "elapsed_seconds_data": elapsed,
        "environment": {"python": platform.python_version(), "numpy": np.__version__, "scipy": scipy.__version__,
                        "matplotlib": matplotlib.__version__, "git_input_sha": git_sha},
        "rows": {"E0": len(e0), "E1": len(e1), "E2": len(e2), "E3_rate": len(e3_rate), "E3_counter": len(e3_counter)},
        "checks": {
            "e0_global_failures": sum(not bool(r["global_subproblem"]) for r in e0),
            "e0_max_model_residual": max(float(r.get("model_residual", 0.0)) for r in e0),
            "e1_assumption_rows": sum(float(r.get("A", -1)) > 0 and bool(r.get("solver_global")) for r in e1),
            "e1_theorem_violations": sum(float(r.get("A", -1)) > 0 and bool(r.get("solver_global")) and float(r.get("decrease_slack", -1)) < -1e-9 for r in e1),
            "e1_nonpositive_A_rows": sum(float(r.get("A", 1)) <= 0 for r in e1),
            "e1_growth_with_nonpositive_A": sum(float(r.get("A", 1)) <= 0 and float(r.get("actual_decrease", 0)) < 0 for r in e1),
            "e1_shifted_positive_rows": sum(r.get("shifted_A") is not None and float(r["shifted_A"]) > 0 for r in e1),
            "e1_shifted_theorem_violations": sum(r.get("shifted_A") is not None and float(r["shifted_A"]) > 0 and float(r["shifted_slack"]) < -1e-9 for r in e1),
            "e2_certified_steps": len(certified),
            "e2_gradient_violations": sum(float(r["gradient_slack"]) < -1e-9 for r in certified),
            "e2_decrease_violations": sum(float(r["decrease_slack"]) < -1e-9 for r in certified),
            "e3_rate_violations": sum(float(r["rate_slack"]) < -1e-9 for r in e3_rate),
            "e3_telescope_violations": sum(float(r["telescope_slack"]) < -1e-9 for r in e3_rate),
            "counter_nontermination_accepts": sum(bool(r.get("accepted")) for r in e3_counter if r["counterexample"] == "nontermination"),
        },
    }
    (OUT / "summary.json").write_text(json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(json.dumps(summary, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
