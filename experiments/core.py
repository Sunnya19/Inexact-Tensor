"""Small numerical core for the Run 01--02 experiments (p=2, n<=2)."""

from __future__ import annotations

from dataclasses import dataclass
import math
import time

import numpy as np
from scipy.optimize import brentq


SEED = 20261206
SQRT_L2 = 48.0 / (25.0 * math.sqrt(5.0))


@dataclass(frozen=True)
class TestFunction:
    name: str
    dim: int
    L2: float
    f_inf: float

    def value(self, x: np.ndarray) -> float:
        x = np.asarray(x, dtype=float)
        if self.name == "quad":
            d = x - np.array([0.0, 1.0])
            return 0.5 * float(d @ d)
        if self.name == "sqrt":
            return float(np.sum(np.sqrt(1.0 + x * x) - 1.0))
        if self.name == "cos":
            return float(1.0 - np.cos(x[0]))
        if self.name == "increase":
            t = float(x[0])
            return -0.5 * t + (2.0 / 3.0) * abs(t) ** 3
        raise KeyError(self.name)

    def grad(self, x: np.ndarray) -> np.ndarray:
        x = np.asarray(x, dtype=float)
        if self.name == "quad":
            return x - np.array([0.0, 1.0])
        if self.name == "sqrt":
            return x / np.sqrt(1.0 + x * x)
        if self.name == "cos":
            return np.array([np.sin(x[0])])
        if self.name == "increase":
            t = float(x[0])
            return np.array([-0.5 + 2.0 * t * abs(t)])
        raise KeyError(self.name)

    def hess(self, x: np.ndarray) -> np.ndarray:
        x = np.asarray(x, dtype=float)
        if self.name == "quad":
            return np.eye(2)
        if self.name == "sqrt":
            return np.diag((1.0 + x * x) ** -1.5)
        if self.name == "cos":
            return np.array([[np.cos(x[0])]])
        if self.name == "increase":
            return np.array([[4.0 * abs(float(x[0]))]])
        raise KeyError(self.name)


FUNCTIONS = {
    "quad": TestFunction("quad", 2, 0.0, 0.0),
    "sqrt": TestFunction("sqrt", 2, SQRT_L2, 0.0),
    "cos": TestFunction("cos", 1, 1.0, 0.0),
    "increase": TestFunction("increase", 1, 4.0, float("nan")),
}


def model_value(g: np.ndarray, H: np.ndarray, M: float, s: np.ndarray) -> float:
    r = np.linalg.norm(s)
    return float(g @ s + 0.5 * s @ H @ s + (M / 6.0) * r**3)


def model_grad(g: np.ndarray, H: np.ndarray, M: float, s: np.ndarray) -> np.ndarray:
    return g + H @ s + (M / 2.0) * np.linalg.norm(s) * s


def _solve_1d(g: float, h: float, M: float) -> tuple[np.ndarray, float]:
    """All stationary candidates of the one-dimensional cubic model."""
    candidates = [0.0]
    # On s>=0: (M/2)s^2 + h s + g = 0.
    for sign in (1.0, -1.0):
        # sign=1 is s>=0; sign=-1 is s<=0 with quadratic coefficient -M/2.
        roots = np.roots([sign * M / 2.0, h, g])
        for root in roots:
            if abs(root.imag) <= 1e-10:
                s = float(root.real)
                if sign * s >= -1e-12:
                    candidates.append(s)
    vals = [model_value(np.array([g]), np.array([[h]]), M, np.array([s])) for s in candidates]
    s = candidates[int(np.argmin(vals))]
    return np.array([s]), M * abs(s) / 2.0


def solve_cubic(g: np.ndarray, H: np.ndarray, M: float) -> tuple[np.ndarray, dict]:
    """Global minimizer using the cubic secular equation; supports n=1,2."""
    started = time.perf_counter()
    g = np.asarray(g, dtype=float)
    H = 0.5 * (np.asarray(H, dtype=float) + np.asarray(H, dtype=float).T)
    if M <= 0 or g.size not in (1, 2):
        raise ValueError("solve_cubic requires M>0 and n in {1,2}")
    if g.size == 1:
        s, lam = _solve_1d(float(g[0]), float(H[0, 0]), M)
    else:
        d, Q = np.linalg.eigh(H)
        b = Q.T @ g
        lower = max(0.0, -float(d[0]))
        target = 2.0 * lower / M
        tol = 1e-13 * max(1.0, np.linalg.norm(g), np.linalg.norm(H))
        if np.linalg.norm(g) <= tol and d[0] >= -tol:
            s, lam = np.zeros_like(g), 0.0
            residual = float(np.linalg.norm(model_grad(g, H, M, s)))
            info = {
                "lambda": 0.0, "residual": residual, "min_curvature": float(d[0]),
                "radius_relation": 0.0, "global_ok": bool(residual <= 2e-8),
                "inner_iterations": 1, "solve_seconds": time.perf_counter() - started,
            }
            return s, info
        min_mask = np.abs(d + lower) <= 1e-11 * max(1.0, np.linalg.norm(H))
        hard_possible = lower > 0 and np.linalg.norm(b[min_mask]) <= tol
        if hard_possible:
            y = np.zeros_like(b)
            y[~min_mask] = -b[~min_mask] / (d[~min_mask] + lower)
            if np.linalg.norm(y) <= target + 1e-12:
                z = math.sqrt(max(0.0, target**2 - float(y @ y)))
                y[np.flatnonzero(min_mask)[0]] = z
                s, lam = Q @ y, lower
            else:
                hard_possible = False
        if not hard_possible:
            lo = lower + max(1e-14, 1e-12 * max(1.0, lower))

            def secular(lam_: float) -> float:
                return float(np.linalg.norm(b / (d + lam_)) - 2.0 * lam_ / M)

            hi = max(1.0, lo * 2.0)
            while secular(hi) > 0:
                hi *= 2.0
            lam = brentq(secular, lo, hi, xtol=1e-14, rtol=1e-14)
            s = -Q @ (b / (d + lam))
    residual = float(np.linalg.norm(model_grad(g, H, M, s)))
    min_curvature = float(np.linalg.eigvalsh(H + lam * np.eye(g.size))[0])
    radius_relation = abs(lam - M * np.linalg.norm(s) / 2.0)
    info = {
        "lambda": float(lam),
        "residual": residual,
        "min_curvature": min_curvature,
        "radius_relation": float(radius_relation),
        "global_ok": bool(min_curvature >= -2e-9 and residual <= 2e-8 and radius_relation <= 2e-9),
        "inner_iterations": 1,
        "solve_seconds": time.perf_counter() - started,
    }
    return s, info


def certificate(
    fun: TestFunction,
    x: np.ndarray,
    s: np.ndarray,
    g_tilde: np.ndarray,
    H_tilde: np.ndarray,
    M: float,
) -> dict:
    """Measured p=2 Run 01--02 certificate quantities for one candidate."""
    g, H = fun.grad(x), fun.hess(x)
    e1, E2 = g_tilde - g, H_tilde - H
    r = float(np.linalg.norm(s))
    f0, f1 = fun.value(x), fun.value(x + s)
    mchange = model_value(g_tilde, H_tilde, M, s)
    if r <= 1e-14:
        return {"step_norm": r, "zero_step": True, "actual_decrease": f0 - f1}
    eta1 = abs(float(e1 @ s)) / r**3
    eta2 = abs(float(s @ E2 @ s)) / r**3
    kappa1 = float(np.linalg.norm(e1)) / r**2
    kappa2 = float(np.linalg.norm(E2 @ s)) / r**2
    c1 = -mchange / r**3
    residual = float(np.linalg.norm(model_grad(g_tilde, H_tilde, M, s)))
    c2 = residual / r**2
    A = c1 + (M - fun.L2) / 6.0 - eta1 - eta2 / 2.0
    B = c2 + (fun.L2 + M) / 2.0 + kappa1 + kappa2
    dec = f0 - f1
    next_grad = float(np.linalg.norm(fun.grad(x + s)))
    return {
        "step_norm": r,
        "zero_step": False,
        "model_change": mchange,
        "model_residual": residual,
        "c1": c1,
        "eta1": eta1,
        "eta2": eta2,
        "kappa1": kappa1,
        "kappa2": kappa2,
        "c2": c2,
        "A": A,
        "B": B,
        "actual_decrease": dec,
        "decrease_bound": A * r**3,
        "decrease_slack": dec - A * r**3,
        "next_grad_norm": next_grad,
        "gradient_bound": B * r**2,
        "gradient_slack": B * r**2 - next_grad,
        "taylor_remainder": f1 - fun.value(x) - float(g @ s) - 0.5 * float(s @ H @ s),
    }


def deterministic_errors(x: np.ndarray, reference_step: np.ndarray, level: float) -> tuple[np.ndarray, np.ndarray]:
    """Offline, deterministic errors scaled to the reference step (not an oracle)."""
    n = x.size
    r = float(np.linalg.norm(reference_step))
    if n == 1:
        direction = np.array([1.0 if math.cos(float(x[0])) >= 0 else -1.0])
        shape = np.ones((1, 1))
    else:
        raw = np.array([math.cos(float(np.sum(x))), math.sin(float(np.sum(x)))])
        direction = raw / np.linalg.norm(raw)
        shape = np.array([[0.8, 0.6], [0.6, -0.8]])  # spectral norm one
    return level * r**2 * direction, level * r * shape


def fixed_threshold_constants(
    L2: float,
    epsilon: float,
    c1: float,
    c2: float,
    kappa1: float,
    kappa2: float,
) -> dict:
    """Run 03 constants specialized to p=2."""
    if not (epsilon > 0 and c1 > 0 and c2 > 3.0 * c1 and kappa1 > 0 and kappa2 > 0 and L2 >= 0):
        raise ValueError("Run 03 requires epsilon,c1,kappa>0, L2>=0, and c2>3*c1")
    M = L2 + 6.0 * (kappa1 + kappa2 / 2.0)
    B = c2 + (L2 + M) / 2.0 + kappa1 + kappa2
    rho = math.sqrt(epsilon / B)
    return {
        "epsilon": epsilon,
        "c1": c1,
        "c2": c2,
        "kappa1": kappa1,
        "kappa2": kappa2,
        "M": M,
        "M_aug": M + 6.0 * c1,
        "B": B,
        "rho": rho,
        "delta1": kappa1 * rho**2,
        "delta2": kappa2 * rho,
    }


def fixed_absolute_errors(dim: int, delta1: float, delta2: float, direction: str) -> tuple[np.ndarray, np.ndarray]:
    """Nonzero reproducible p=2 oracle errors at 98% of their certificates."""
    if dim != 2 or direction not in ("plus", "minus"):
        raise ValueError("E4 uses dim=2 and direction in {'plus','minus'}")
    sign = 1.0 if direction == "plus" else -1.0
    vector = sign * np.array([1.0, -2.0]) / math.sqrt(5.0)
    # Symmetric orthogonal matrix: its spectral norm is exactly one.
    shape = sign * np.array([[0.8, 0.6], [0.6, -0.8]])
    return 0.98 * delta1 * vector, 0.98 * delta2 * shape
