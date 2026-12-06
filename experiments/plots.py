"""Create report-ready PNG/PDF figures only from the saved CSV files."""

from __future__ import annotations

import csv
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np


ROOT = Path(__file__).resolve().parent
DATA = ROOT / "results" / "data"
FIGURES = ROOT / "results" / "figures"


def read(name: str) -> list[dict]:
    with (DATA / name).open(encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def f(row: dict, key: str) -> float:
    return float(row[key])


def save(fig: plt.Figure, name: str) -> None:
    fig.tight_layout()
    for suffix in ("png", "pdf"):
        fig.savefig(FIGURES / f"{name}.{suffix}", dpi=220, bbox_inches="tight")
    plt.close(fig)


def main() -> None:
    plt.rcParams.update({
        "font.size": 9, "axes.grid": True, "grid.alpha": 0.25,
        "figure.figsize": (6.4, 4.0), "lines.linewidth": 1.6,
        "savefig.transparent": False, "pdf.fonttype": 42,
    })
    e0, e1, e2 = read("e0_trajectories.csv"), read("e1_one_step.csv"), read("e2_trajectories.csv")
    rate, counter = read("e3_rate.csv"), read("e3_counterexamples.csv")

    fig, axes = plt.subplots(1, 2, figsize=(7.2, 3.2))
    for run_id in sorted({r["run_id"] for r in e0}):
        rows = [r for r in e0 if r["run_id"] == run_id]
        label = run_id.split("_x")[0] + ", " + run_id.split("_M")[-1]
        k = [int(r["iteration"]) for r in rows]
        axes[0].semilogy(k, [max(f(r, "f"), 1e-18) for r in rows], label=label)
        axes[1].semilogy(k, [max(f(r, "grad_norm"), 1e-18) for r in rows], label=label)
    axes[0].set(xlabel="accepted step", ylabel=r"$f(x_k)-f_{inf}$", title="Objective")
    axes[1].set(xlabel="accepted step", ylabel=r"$\|\nabla f(x_k)\|$", title="Gradient norm")
    axes[1].legend(fontsize=6, ncol=2)
    save(fig, "e0_exact_convergence")

    regular = [r for r in e1 if r["function"] != "increase" and r["direction"] == "parallel"]
    fig, ax = plt.subplots()
    for name in sorted({r["function"] for r in regular}):
        rows = [r for r in regular if r["function"] == name and f(r, "M") == min(f(q, "M") for q in regular if q["function"] == name)]
        ax.plot([f(r, "error_level") for r in rows], [f(r, "actual_decrease") for r in rows], "o-", label=f"actual, {name}")
        ax.plot([f(r, "error_level") for r in rows], [f(r, "decrease_bound") for r in rows], "x--", label=f"bound, {name}")
    ax.axhline(0, color="black", linewidth=0.8)
    ax.set_xscale("symlog", linthresh=1e-4)
    ax.set(xlabel="absolute error level", ylabel="decrease", title="E1: actual and guaranteed one-step decrease")
    ax.legend(fontsize=7, ncol=2)
    save(fig, "e1_decrease_bound")

    fig, ax = plt.subplots()
    quad = [r for r in e1 if r["function"] == "quad" and r["direction"] == "antiparallel"]
    Ms = sorted({f(r, "M") for r in quad})
    levels = sorted({f(r, "error_level") for r in quad})
    Z = np.array([[f(next(r for r in quad if f(r, "M") == M and f(r, "error_level") == level), "A") for level in levels] for M in Ms])
    im = ax.imshow(Z, aspect="auto", origin="lower", cmap="coolwarm", extent=[0, len(levels)-1, 0, len(Ms)-1])
    if float(np.min(Z)) <= 0 <= float(np.max(Z)):
        ax.contour(np.arange(len(levels)), np.arange(len(Ms)), Z, levels=[0], colors="black", linewidths=1)
    ax.set(xticks=np.arange(len(levels)), xticklabels=[f"{v:g}" for v in levels], yticks=np.arange(len(Ms)), yticklabels=[f"{v:g}" for v in Ms],
           xlabel="error level", ylabel="M", title="E1: coefficient A (quad, antiparallel error)")
    fig.colorbar(im, ax=ax, label="A")
    save(fig, "e1_A_heatmap")

    for metric, ylabel, name in [("f", r"$f(x_k)-f_{inf}$", "e2_objective"), ("grad_norm", r"$\|\nabla f(x_k)\|$", "e2_gradient")]:
        fig, ax = plt.subplots()
        for run_id in sorted({r["run_id"] for r in e2}):
            rows = [r for r in e2 if r["run_id"] == run_id]
            ax.semilogy([int(r["iteration"]) for r in rows], [max(f(r, metric), 1e-18) for r in rows], label=run_id)
        ax.set(xlabel="accepted step", ylabel=ylabel, title="E2: exact vs inexact trajectories")
        ax.legend(fontsize=7)
        save(fig, name)

    fig, ax = plt.subplots()
    certified = [r for r in e2 if r["predeclared_certified"] == "True"]
    colors = {"exact": "C0", "inexact_derivatives": "C1", "inexact_inner": "C2"}
    for variant in sorted({r["variant"] for r in certified}):
        rows = [r for r in certified if r["variant"] == variant]
        ax.loglog([f(r, "gradient_bound") for r in rows], [f(r, "next_grad_norm") for r in rows], "o", ms=3, label=variant, color=colors[variant])
    vals = [f(r, "gradient_bound") for r in certified]
    lo, hi = max(min(vals), 1e-18), max(vals)
    ax.plot([lo, hi], [lo, hi], "k--", label="equality")
    ax.set(xlabel=r"$B_k\|s_k\|^2$", ylabel=r"$\|\nabla f(x_k+s_k)\|$", title="E2: gradient-transfer bound")
    ax.legend(fontsize=7)
    save(fig, "e2_gradient_transfer")

    fig, ax = plt.subplots()
    for run_id in sorted({r["run_id"] for r in rate}):
        rows = [r for r in rate if r["run_id"] == run_id]
        N = [int(r["N"]) for r in rows]
        ax.loglog(N, [f(r, "running_min_grad") for r in rows], "o-", label=f"actual {run_id}")
        ax.loglog(N, [f(r, "rate_bound") for r in rows], "--", label=f"bound {run_id}")
    ax.set(xlabel="N accepted certified steps", ylabel="gradient norm", title="E3: conditional accepted-step estimate")
    ax.legend(fontsize=6, ncol=2)
    save(fig, "e3_conditional_rate")

    fig, axes = plt.subplots(2, 2, figsize=(7.2, 5.3))
    rows = [r for r in counter if r["counterexample"] == "orthogonal"]
    axes[0, 0].semilogy([int(r["index"]) for r in rows], [f(r, "true_grad_norm") for r in rows], "o-", label="true gradient")
    axes[0, 0].plot([int(r["index"]) for r in rows], [f(r, "directional_error") for r in rows], "x--", label="directional error")
    axes[0, 0].set(title="Orthogonal error", xlabel="step"); axes[0, 0].legend(fontsize=7)
    axes[0, 1].bar(["step", "true grad"], [0, 1]); axes[0, 1].set(title="Zero-step failure")
    for kind in ("fixed_tensor_r1", "fixed_tensor_r2"):
        rows = [r for r in counter if r["counterexample"] == kind]
        axes[1, 0].loglog([f(r, "t") for r in rows], [f(r, "ratio") for r in rows], "o-", label=kind[-2:])
    axes[1, 0].set(title="Fixed-tensor degeneration", xlabel="t", ylabel="ratio"); axes[1, 0].legend(fontsize=7)
    rows = [r for r in counter if r["counterexample"] == "nontermination"]
    axes[1, 1].semilogy([int(r["index"]) for r in rows], [f(r, "lhs") for r in rows], "o-", label="error")
    axes[1, 1].semilogy([int(r["index"]) for r in rows], [f(r, "rhs") for r in rows], "x--", label="threshold")
    axes[1, 1].set(title="Refine-and-resolve rejection", xlabel="refinement"); axes[1, 1].legend(fontsize=7)
    save(fig, "e3_counterexamples")


if __name__ == "__main__":
    main()
