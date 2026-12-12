#!/usr/bin/env python3
"""Independent exact-rational CAS verification for P05 (radial-trace-obstruction.md).

Zero external dependencies (Python standard library only, using exact arithmetic
over Q via fractions.Fraction). This script is a computer-algebra check and is
explicitly distinct from Lean kernel certification (receipt 114).

Verifies:
  1. Metric-to-invariant reduction (§2): orthonormal Riemann/Ricci components on
     the meridian z = 0, R, I, J, Box R (Eqs. 2-4), G_00, axial mixed Einstein
     block (0, -2p; 2p, 0), and axial null contractions G(e_0 +- e_1, e_0 +- e_1).
  2. Quadratic cos^2(theta) obstruction (§3): [u^2](I, J, R^2, C^2, E_4, Box R),
     exact three-angle identity (5), (bp)' = A/8 + p^2/4, rational witness at
     s = 1, macroscopic one-scalar benchmark, Frobenius non-circularity 4-form,
     and Appendix A mode integral / Kuo-Ford phase map.
  3. Analytical extensions P05f-f.3 (outside receipt 114): exact symbolic
     identities for A^2, the weighted flux identity wK = G' + w(CT^2 + BP^2),
     m = 1/8 and C = 0 / B = 0 linear ODE matrix, r = -4/63 spot cases,
     P05f.2 bump counterexample at s_0 = 3/8, and P05f.3 m = 5/4 square form.
  4. Analytical extensions P05g-g.1 and P05b.1 (outside receipt 114): Chebyshev
     affine-error optimality, exact polynomial integration for y' = 630 x^4(1-x)^4,
     compact-wall lower bounds, P05g.1 first-hit inequalities, and P05b.1
     unbounded fourth-derivative wall asymptotics.
"""

from __future__ import annotations

import math
from fractions import Fraction as Q
from itertools import permutations, product


class Poly:
    """Exact multivariate polynomial over Q."""

    __slots__ = ("t",)

    def __init__(self, terms: dict[tuple[tuple[str, int], ...], Q] | None = None):
        self.t: dict[tuple[tuple[str, int], ...], Q] = {}
        if terms:
            for k, v in terms.items():
                v = Q(v)
                if v != 0:
                    nv = self.t.get(k, Q(0)) + v
                    if nv == 0:
                        self.t.pop(k, None)
                    else:
                        self.t[k] = nv

    @staticmethod
    def const(c: int | Q) -> Poly:
        return Poly({(): Q(c)})

    @staticmethod
    def var(name: str) -> Poly:
        return Poly({((name, 1),): Q(1)})

    def __add__(self, o: Poly | int | Q) -> Poly:
        if not isinstance(o, Poly):
            o = Poly.const(o)
        r = dict(self.t)
        for k, v in o.t.items():
            nv = r.get(k, Q(0)) + v
            if nv == 0:
                r.pop(k, None)
            else:
                r[k] = nv
        return Poly(r)

    __radd__ = __add__

    def __neg__(self) -> Poly:
        return Poly({k: -v for k, v in self.t.items()})

    def __sub__(self, o: Poly | int | Q) -> Poly:
        return self + (-o if isinstance(o, Poly) else Poly.const(-Q(o)))

    def __rsub__(self, o: Poly | int | Q) -> Poly:
        return (-self) + o

    def __mul__(self, o: Poly | int | Q) -> Poly:
        if not isinstance(o, Poly):
            o = Poly.const(o)
        r: dict[tuple[tuple[str, int], ...], Q] = {}
        for k1, v1 in self.t.items():
            for k2, v2 in o.t.items():
                d = dict(k1)
                for vn, exp in k2:
                    d[vn] = d.get(vn, 0) + exp
                key = tuple(sorted(d.items()))
                nv = r.get(key, Q(0)) + v1 * v2
                if nv == 0:
                    r.pop(key, None)
                else:
                    r[key] = nv
        return Poly(r)

    __rmul__ = __mul__

    def __pow__(self, n: int) -> Poly:
        if n < 0:
            raise ValueError("Negative exponent not supported")
        res = Poly.const(1)
        base = self
        e = n
        while e:
            if e & 1:
                res = res * base
            base = base * base
            e >>= 1
        return res

    def __eq__(self, o: object) -> bool:
        if isinstance(o, (int, Q)):
            o = Poly.const(o)
        if not isinstance(o, Poly):
            return NotImplemented
        return self.t == o.t

    def is_zero(self) -> bool:
        return len(self.t) == 0

    def subs(self, mapping: dict[str, Poly | int | Q]) -> Poly:
        res = Poly()
        for mon, coeff in self.t.items():
            term = Poly.const(coeff)
            for vn, exp in mon:
                if vn in mapping:
                    val = mapping[vn]
                    term = term * ((val if isinstance(val, Poly) else Poly.const(val)) ** exp)
                else:
                    term = term * Poly({((vn, exp),): Q(1)})
            res = res + term
        return res

    def subs_zero(self, varname: str) -> Poly:
        return Poly({k: v for k, v in self.t.items() if all(vn != varname for vn, _ in k)})

    def diff_var(self, varname: str) -> Poly:
        res = Poly()
        for mon, coeff in self.t.items():
            md = dict(mon)
            if varname not in md:
                continue
            exp = md[varname]
            if exp == 1:
                del md[varname]
            else:
                md[varname] = exp - 1
            res = res + Poly({tuple(sorted(md.items())): coeff * exp})
        return res

    def integrate_01(self, varname: str) -> Q:
        """Exact definite integral over varname in [0, 1] for a univariate polynomial."""
        total = Q(0)
        for mon, coeff in self.t.items():
            md = dict(mon)
            exp = md.pop(varname, 0)
            if md:
                raise ValueError(f"Unexpected extra variables in univariate integral: {md}")
            total += coeff / Q(exp + 1)
        return total


ZERO = Poly()
ONE = Poly.const(1)


def verify_metric_and_obstruction() -> None:
    """Parts 1 & 2: Exact metric-to-invariant derivation and §3 obstruction."""
    x, y, z, b, p, q, j, k = [Poly.var(v) for v in ("x", "y", "z", "b", "p", "q", "j", "k")]
    jet_next = {"b": p, "p": q, "q": j, "j": k}
    coord_names = [None, "x", "y", "z"]
    coord_polys = [ZERO, x, y, z]

    def d_coord(idx: int, expr: Poly) -> Poly:
        if idx == 0:
            return ZERO
        cname = coord_names[idx]
        cpoly = coord_polys[idx]
        res = ZERO
        for mon, coeff in expr.t.items():
            md = dict(mon)
            for vn, exp in mon:
                d2 = dict(md)
                if exp == 1:
                    del d2[vn]
                else:
                    d2[vn] = exp - 1
                base = Poly({tuple(sorted(d2.items())): coeff * exp})
                if vn == cname:
                    res = res + base
                elif vn in jet_next:
                    res = res + base * (2 * cpoly * jet_next[vn])
                elif vn == "k":
                    raise ValueError("Attempted to differentiate k")
        return res

    # Metric g = -dt^2 + (dx - b(s) dt)^2 + dy^2 + dz^2
    g = [
        [b * b - ONE, -b, ZERO, ZERO],
        [-b, ONE, ZERO, ZERO],
        [ZERO, ZERO, ONE, ZERO],
        [ZERO, ZERO, ZERO, ONE],
    ]
    ginv = [
        [-ONE, -b, ZERO, ZERO],
        [-b, ONE - b * b, ZERO, ZERO],
        [ZERO, ZERO, ONE, ZERO],
        [ZERO, ZERO, ZERO, ONE],
    ]

    # Verify g * ginv = I and det(g) = -1
    for a in range(4):
        for d in range(4):
            val = sum((g[a][m] * ginv[m][d] for m in range(4)), ZERO)
            assert val == (ONE if a == d else ZERO)
    assert g[0][0] * g[1][1] - g[0][1] * g[1][0] == -ONE

    # Christoffel symbols Gamma^a_{cd}
    Gamma = [[[ZERO] * 4 for _ in range(4)] for _ in range(4)]
    for a, c, d in product(range(4), repeat=3):
        val = ZERO
        for m in range(4):
            if not ginv[a][m].is_zero():
                val = val + Q(1, 2) * ginv[a][m] * (
                    d_coord(c, g[m][d]) + d_coord(d, g[m][c]) - d_coord(m, g[c][d])
                )
        Gamma[a][c][d] = val

    # Coordinate Riemann R^a_{bcd} = d_c Gamma^a_{db} - d_d Gamma^a_{cb} + ...
    R_up = [[[[ZERO] * 4 for _ in range(4)] for _ in range(4)] for _ in range(4)]
    for a, bb, c, d in product(range(4), repeat=4):
        if c == d:
            continue
        val = d_coord(c, Gamma[a][d][bb]) - d_coord(d, Gamma[a][c][bb])
        for m in range(4):
            if not Gamma[a][c][m].is_zero() and not Gamma[m][d][bb].is_zero():
                val = val + Gamma[a][c][m] * Gamma[m][d][bb]
            if not Gamma[a][d][m].is_zero() and not Gamma[m][c][bb].is_zero():
                val = val - Gamma[a][d][m] * Gamma[m][c][bb]
        R_up[a][bb][c][d] = val

    # Lower first index R_{abcd} = g_{am} R^m_{bcd}
    R_co = [
        [
            [
                [sum((g[a][m] * R_up[m][bb][c][d] for m in range(4)), ZERO) for d in range(4)]
                for c in range(4)
            ]
            for bb in range(4)
        ]
        for a in range(4)
    ]

    # Transform to orthonormal frame e_0 = d_t + b d_x, e_i = d_i
    E = [
        [ONE, ZERO, ZERO, ZERO],
        [b, ONE, ZERO, ZERO],
        [ZERO, ZERO, ONE, ZERO],
        [ZERO, ZERO, ZERO, ONE],
    ]
    R_on = R_co
    for slot in range(4):
        nxt = [[[[ZERO] * 4 for _ in range(4)] for _ in range(4)] for _ in range(4)]
        for idx in product(range(4), repeat=4):
            val = ZERO
            for mu in range(4):
                ce = E[mu][idx[slot]]
                if ce.is_zero():
                    continue
                src = list(idx)
                src[slot] = mu
                val = val + ce * R_on[src[0]][src[1]][src[2]][src[3]]
            nxt[idx[0]][idx[1]][idx[2]][idx[3]] = val
        R_on = nxt

    u = x * x
    w_m = y * y
    s_m = u + w_m
    P = p * p
    T = b * q
    F = b * p + 2 * (T + P) * u

    # Check all 7 meridian (z = 0) Riemann entries and vanishing of all others
    expected_R = {
        (0, 1, 0, 1): -2 * F + P * w_m,
        (0, 2, 0, 2): -3 * P * w_m,
        (1, 2, 1, 2): -P * w_m,
        (0, 1, 0, 2): -2 * x * y * (T + 2 * P),
        (0, 1, 1, 2): 2 * q * x * y,
        (0, 2, 1, 2): p + 2 * q * w_m,
        (0, 3, 1, 3): p,
    }
    for idx, exp_v in expected_R.items():
        assert R_on[idx[0]][idx[1]][idx[2]][idx[3]].subs_zero("z") == exp_v
    for A in range(4):
        for B in range(A + 1, 4):
            for C in range(4):
                for D in range(C + 1, 4):
                    if (A, B) > (C, D):
                        continue
                    if (A, B, C, D) not in expected_R:
                        assert R_on[A][B][C][D].subs_zero("z").is_zero()

    # Check orthonormal Ricci components
    eta = [-1, 1, 1, 1]
    Ric_on = [
        [sum((eta[a] * R_on[a][bb][a][d] for a in range(4)), ZERO) for d in range(4)]
        for bb in range(4)
    ]
    exp_diag = [-2 * (F + P * w_m), 2 * (F - P * w_m), 2 * P * w_m, ZERO]
    for i in range(4):
        assert Ric_on[i][i].subs_zero("z") == exp_diag[i]
    assert Ric_on[0][1].subs_zero("z") == 2 * (p + q * w_m)
    assert Ric_on[0][2].subs_zero("z") == -2 * q * x * y
    assert Ric_on[1][2].subs_zero("z") == 2 * x * y * (T + 2 * P)
    for i, l in [(0, 3), (1, 3), (2, 3)]:
        assert Ric_on[i][l].subs_zero("z").is_zero()

    # Check R, I, J, Box R against Eqs. (2)-(4)
    R_sc = sum((eta[i] * Ric_on[i][i] for i in range(4)), ZERO)
    I_sc = sum(
        (
            eta[a] * eta[bb] * eta[c] * eta[d] * (R_on[a][bb][c][d] ** 2)
            for a, bb, c, d in product(range(4), repeat=4)
        ),
        ZERO,
    )
    J_sc = sum(
        (eta[a] * eta[bb] * (Ric_on[a][bb] ** 2) for a, bb in product(range(4), repeat=2)),
        ZERO,
    )
    B_sc = sum(
        (
            d_coord(i, ginv[i][l] * d_coord(l, R_sc))
            for i, l in product(range(4), repeat=2)
            if not ginv[i][l].is_zero()
        ),
        ZERO,
    )

    M_off = 4 * u * w_m * ((T + 2 * P) ** 2 - q * q)
    A_e = 8 * T + 6 * P
    Ap_e = 8 * b * j + 20 * p * q
    App_e = 8 * b * k + 28 * p * j + 20 * q * q
    Up_e = 6 * P + 4 * T + 4 * s_m * p * q
    Upp_e = 20 * p * q + 4 * b * j + 4 * s_m * (q * q + p * j)
    V_e = Up_e + A_e + u * Ap_e

    assert R_sc.subs_zero("z") == 4 * F + 2 * P * w_m
    assert I_sc.subs_zero("z") == 4 * (
        (-2 * F + P * w_m) ** 2 + 10 * P * P * w_m * w_m + 2 * (M_off - (p + 2 * q * w_m) ** 2 - P)
    )
    assert J_sc.subs_zero("z") == (
        4 * (F + P * w_m) ** 2
        + 4 * (F - P * w_m) ** 2
        + 4 * P * P * w_m * w_m
        + 2 * (M_off - 4 * (p + q * w_m) ** 2)
    )
    assert B_sc.subs_zero("z") == (
        4 * s_m * (Upp_e + u * App_e)
        + 6 * (Up_e + u * Ap_e)
        + 8 * u * Ap_e
        + 2 * A_e
        - 8 * b * p * u * V_e
        - b * b * (2 * V_e + 4 * u * (Upp_e + 2 * Ap_e + u * App_e))
    )

    # Check G_00, axial mixed Einstein block, and axial null contractions G(e_0 +- e_1, e_0 +- e_1)
    G_on = [
        [
            Ric_on[a][bb] - (Q(1, 2) * eta[a] * R_sc if a == bb else ZERO)
            for bb in range(4)
        ]
        for a in range(4)
    ]
    assert G_on[0][0].subs_zero("z") == -P * w_m
    for a, bb in product(range(4), repeat=2):
        g_mix_ax = (eta[a] * G_on[a][bb]).subs_zero("z").subs_zero("y")
        if (a, bb) == (0, 1):
            assert g_mix_ax == -2 * p
        elif (a, bb) == (1, 0):
            assert g_mix_ax == 2 * p
        elif a in (0, 1) or bb in (0, 1):
            assert g_mix_ax.is_zero()
    # Axial null contractions: G(e_0 +- e_1, e_0 +- e_1) = G_00 +- 2 G_01 + G_11 = +- 4p
    for sign in (+1, -1):
        g_null_ax = (
            G_on[0][0] + 2 * sign * G_on[0][1] + G_on[1][1]
        ).subs_zero("z").subs_zero("y")
        assert g_null_ax == 4 * sign * p

    # Extract [u^2] after setting z = 0, y^2 = s - u
    def coeff_u2(expr: Poly) -> Poly:
        e0 = expr.subs_zero("z")
        res = ZERO
        for mon, coeff in e0.t.items():
            md = dict(mon)
            ex = md.pop("x", 0)
            ey = md.pop("y", 0)
            assert ex % 2 == 0 and ey % 2 == 0 and ex + ey <= 4
            if ex + ey == 4:
                sign = -1 if (ey // 2) % 2 == 1 else 1
                res = res + Poly({tuple(sorted(md.items())): coeff * sign})
        return res

    assert coeff_u2(I_sc) == 32 * T * T + 32 * T * P + 12 * P * P
    assert coeff_u2(J_sc) == 24 * T * T + 32 * T * P + 12 * P * P
    assert coeff_u2(R_sc ** 2) == (8 * T + 6 * P) ** 2
    assert coeff_u2(I_sc - 2 * J_sc + Q(1, 3) * (R_sc ** 2)) == Q(16, 3) * T * T
    assert coeff_u2(I_sc - 4 * J_sc + (R_sc ** 2)).is_zero()
    assert coeff_u2(B_sc) == -4 * (2 * b * p * Ap_e + b * b * App_e)

    # Check exact three-angle identity (5) directly on D(s, 0) + D(s, s) - 2 D(s, s/2)
    c_v, e_v, h_v, m_v, n_v, s_v, u_v = [
        Poly.var(v) for v in ("c", "e", "h", "m", "n", "s", "u")
    ]
    w_su = s_v - u_v
    F_su = b * p + 2 * (T + P) * u_v
    M_su = 4 * u_v * w_su * ((T + 2 * P) ** 2 - q * q)
    R_su = 4 * F_su + 2 * P * w_su
    I_su = 4 * (
        (-2 * F_su + P * w_su) ** 2
        + 10 * P * P * w_su * w_su
        + 2 * (M_su - (p + 2 * q * w_su) ** 2 - P)
    )
    J_su = (
        4 * (F_su + P * w_su) ** 2
        + 4 * (F_su - P * w_su) ** 2
        + 4 * P * P * w_su * w_su
        + 2 * (M_su - 4 * (p + q * w_su) ** 2)
    )
    Up_su = 6 * P + 4 * T + 4 * s_v * p * q
    Upp_su = 20 * p * q + 4 * b * j + 4 * s_v * (q * q + p * j)
    V_su = Up_su + A_e + u_v * Ap_e
    B_su = (
        4 * s_v * (Upp_su + u_v * App_e)
        + 6 * (Up_su + u_v * Ap_e)
        + 8 * u_v * Ap_e
        + 2 * A_e
        - 8 * b * p * u_v * V_su
        - b * b * (2 * V_su + 4 * u_v * (Upp_su + 2 * Ap_e + u_v * App_e))
    )
    D_su = (
        R_su
        + c_v * (I_su - 2 * J_su + Q(1, 3) * (R_su ** 2))
        + e_v * (I_su - 4 * J_su + (R_su ** 2))
        + h_v * B_su
        + m_v
        + n_v * u_v
    )
    delta_D = D_su.subs({"u": 0}) + D_su.subs({"u": s_v}) - 2 * D_su.subs({"u": Q(1, 2) * s_v})
    Phi_prime = c_v * h_v * (2 * b * p * Ap_e + b * b * App_e)
    assert c_v * delta_D == 2 * (s_v ** 2) * (Q(4, 3) * (c_v ** 2) * (T ** 2) - Phi_prime)

    # Check (bp)' = p^2 + bq = A/8 + p^2/4
    assert P + T == Q(1, 8) * A_e + Q(1, 4) * P

    # Rational witness b(s) = s/(1+s) at s = 1
    s1 = Q(1)
    b1 = s1 / (1 + s1)
    p1 = (1 + s1) ** (-2)
    q1 = -2 * (1 + s1) ** (-3)
    j1 = 6 * (1 + s1) ** (-4)
    k1 = -24 * (1 + s1) ** (-5)
    A1 = 8 * b1 * q1 + 6 * p1 ** 2
    Fp1 = 2 * b1 * p1 * (8 * b1 * j1 + 20 * p1 * q1) + b1 ** 2 * (
        8 * b1 * k1 + 28 * p1 * j1 + 20 * q1 ** 2
    )
    assert A1 == Q(-5, 8) and Fp1 == Q(9, 32)
    for c_val, h_val, exp_d in [
        (Q(1), Q(1), Q(-25, 48)),
        (Q(-1), Q(1), Q(-29, 48)),
        (Q(27), Q(2), Q(0)),
        (Q(1), Q(0), Q(1, 24)),
    ]:
        got = 2 * (Q(4, 3) * c_val * (b1 * q1) ** 2 - h_val * Fp1)
        assert got == (2 * c_val - 27 * h_val) / 48 == exp_d
    # One-scalar macroscopic benchmark at l = 10^6 l_P: c = l_P^2 / (240 pi)
    delta_macro = 1.0 / (240.0 * math.pi * 24.0 * 1e24)
    assert abs(delta_macro - 5.5262e-29) < 1e-32

    # Symbolic Frobenius non-circularity 4-form K^flat ^ Z^flat ^ dK^flat
    # Cylindrical coordinates (t, x, rho, phi) = (0, 1, 2, 3), s = x^2 + rho^2
    rho = Poly.var("rho")
    K1 = [b * b - ONE, -b, ZERO, ZERO]
    Z1 = [ZERO, ZERO, ZERO, rho * rho]
    # d_i K_j: only i = 1 (x -> 2xp) and i = 2 (rho -> 2 rho p) act on b
    dK_raw = [[ZERO] * 4 for _ in range(4)]
    dK_raw[1][0] = 4 * b * p * x
    dK_raw[1][1] = -2 * p * x
    dK_raw[2][0] = 4 * b * p * rho
    dK_raw[2][1] = -2 * p * rho
    dK = [[dK_raw[i][l] - dK_raw[l][i] for l in range(4)] for i in range(4)]

    def lc_sign(perm: tuple[int, ...]) -> int:
        inv = sum(1 for i in range(4) for l in range(i + 1, 4) if perm[i] > perm[l])
        return -1 if inv % 2 else 1

    # Coefficient of dt ^ dx ^ drho ^ dphi, then swap (dx, dphi) -> coeff of dt ^ dphi ^ drho ^ dx
    frob_0123 = sum(
        (Q(1, 2) * lc_sign(pm) * K1[pm[0]] * Z1[pm[1]] * dK[pm[2]][pm[3]] for pm in permutations(range(4))),
        ZERO,
    )
    frob_0321 = -frob_0123
    assert frob_0321 == 2 * (rho ** 3) * (ONE + b * b) * p

    # Appendix A: Kuo-Ford phase substitution eps = a / sqrt(2)
    for a_val in [0.1, 0.5, 0.9]:
        eps = a_val / math.sqrt(2.0)
        for cos_v in [-1.0, 0.0, 0.4, 1.0]:
            kf = (2 * eps * eps - math.sqrt(2.0) * eps * cos_v) / (1 + eps * eps)
            mode = (a_val * a_val - a_val * cos_v) / (1 + a_val * a_val / 2.0)
            assert abs(kf - mode) < 1e-15

    print("PASS [1/4]: Metric-to-invariant reduction (§2), quadratic obstruction (§3), Frobenius 4-form, and Appendix A mode check.")


def verify_p05f_extensions() -> None:
    """Part 3: Exact symbolic verification of P05f, P05f.1, P05f.2, P05f.3."""
    b, p, q, j, k, r, t, m = [Poly.var(v) for v in ("b", "p", "q", "j", "k", "r", "t", "m")]
    jet_next = {"b": p, "p": q, "q": j, "j": k}

    def ds(expr: Poly) -> Poly:
        """Derivative d/ds on polynomials in (b, p, q, j, k, r, t, m)."""
        res = ZERO
        for mon, coeff in expr.t.items():
            md = dict(mon)
            for vn, exp in mon:
                if vn not in jet_next:
                    if vn == "k":
                        raise ValueError("Attempted to differentiate k")
                    continue
                d2 = dict(md)
                if exp == 1:
                    del d2[vn]
                else:
                    d2[vn] = exp - 1
                res = res + Poly({tuple(sorted(d2.items())): coeff * exp}) * jet_next[vn]
        return res

    P = p * p
    T = b * q
    A = 8 * T + 6 * P
    Ap = ds(A)
    F = b * b * Ap
    Fp = ds(F)
    assert Ap == 8 * b * j + 20 * p * q

    # Check the two exact A^2 decompositions
    bp3_p = ds(b * (p ** 3))
    assert bp3_p == P * P + 3 * T * P
    assert A * A == 64 * T * T + 4 * P * P + 32 * bp3_p
    assert A * A == 100 * T * T - 36 * ((T + Q(1, 3) * P) ** 2) + 40 * bp3_p

    # Check weighted identity P05f.1: w K = G' + w (C T^2 + B P^2)
    # Write G = w * G0; then G'/w = (m p / b) G0 + G0', so clear factor b:
    # b * K = m * p * G0 + b * G0' + b * (C T^2 + B P^2)
    n = m + ONE
    J_c = Q(1, 3) * (96 * r - 4 * t * m * (6 + 8 * n))
    G0 = -4 * t * F + 4 * t * m * b * p * A + J_c * b * (p ** 3)
    C_c = Q(16, 3) + 64 * r - 32 * t * m
    B_c = r * (36 - 32 * n) - 4 * t * m * n * (4 - Q(8, 3) * n)
    K_e = Q(16, 3) * T * T + r * A * A - 4 * t * Fp
    assert b * K_e == m * p * G0 + b * ds(G0) + b * (C_c * T * T + B_c * P * P)

    # Check m = 1/8 (t < 0 case)
    assert C_c.subs({"m": Q(1, 8)}) == Q(16, 3) + 64 * r - 4 * t
    assert B_c.subs({"m": Q(1, 8)}) == Q(-9, 16) * t

    # Check r = -4/63 spot cases with m = (16/3 + 64 r) / (32 t)
    r0 = Q(-4, 63)
    for t0, exp_sign in [(Q(1, 10), +1), (Q(25, 126), 0), (Q(1), -1)]:
        m0 = (Q(16, 3) + 64 * r0) / (32 * t0)
        C_val = C_c.subs({"r": r0, "t": t0, "m": m0}).t.get((), Q(0))
        B_val = B_c.subs({"r": r0, "t": t0, "m": m0}).t.get((), Q(0))
        assert C_val == 0
        if exp_sign > 0:
            assert B_val > 0
        elif exp_sign == 0:
            assert B_val == 0 and m0 == Q(1, 5)
        else:
            assert B_val < 0

    # Check equality ODE matrix (G = 0 => 4 t b A' = 4 t m p A + J p^3):
    # Express 4 t * (8 b T') using 8 b T' = 8 b (p q + b j) = 8 p T + b (A' - 20 p q)
    # = b A' - 12 p T, so 4 t * (8 b T') = (4 t m p (8 T + 6 P) + J p P) - 48 t p T
    # = 4 t p * ((8 m - 12) T + (6 m + J/(4t)) P) => b T' = p * ((m - 3/2) T + (6 m + J/(4t))/8 * P),
    # and b P' = 2 b p q = 2 p T.
    # Verify exact polynomial identity without dividing by 4t:
    # 32 t b T' - 4 t b A' + 48 t p T == 0
    assert 32 * t * b * ds(T) == 4 * t * b * Ap - 48 * t * p * T
    # Substituting 4 t b A' = 4 t m p A + J p^3 yields:
    rhs_32tbTp = 4 * t * m * p * A + J_c * (p ** 3) - 48 * t * p * T
    expected_32tbTp = 32 * t * p * ((m - Q(3, 2)) * T) + 4 * p * (6 * t * m + Q(1, 4) * J_c) * P
    assert rhs_32tbTp == expected_32tbTp
    assert b * ds(P) == 2 * p * T

    # Check P05f.2 bump counterexample at s_0 = 3/8, c = 1, h = -1 (t = -1), delta_k = -24
    s0 = Q(3, 8)
    b0 = s0 / (1 + s0)
    p0 = (1 + s0) ** (-2)
    q0 = -2 * (1 + s0) ** (-3)
    j0 = 6 * (1 + s0) ** (-4)
    k0 = -24 * (1 + s0) ** (-5) - 24
    A0 = 8 * b0 * q0 + 6 * p0 ** 2
    Fp0 = 2 * b0 * p0 * (8 * b0 * j0 + 20 * p0 * q0) + b0 ** 2 * (
        8 * b0 * k0 + 28 * p0 * j0 + 20 * q0 ** 2
    )
    K0_val = Q(16, 3) * (b0 * q0) ** 2 + 4 * Fp0
    assert A0 == 0 and K0_val == Q(-2735573760, 214358881) and K0_val < 0

    # Check P05f.3 (m = 5/4): B + 9 C / 16 = 3 and
    # w K = (G - C w b p^3 / 2)' + w [C (T + 3 P / 4)^2 + 3 P^2]
    C54 = C_c.subs({"m": Q(5, 4)})
    B54 = B_c.subs({"m": Q(5, 4)})
    G0_54 = G0.subs({"m": Q(5, 4)})
    assert C54 == Q(16, 3) + 64 * r - 40 * t
    assert B54 + Q(9, 16) * C54 == 3
    G0_shift = G0_54 - Q(1, 2) * C54 * b * (p ** 3)
    assert b * K_e == (
        Q(5, 4) * p * G0_shift
        + b * ds(G0_shift)
        + b * (C54 * ((T + Q(3, 4) * P) ** 2) + 3 * P * P)
    )

    print("PASS [2/4]: Analytical extensions P05f-f.3 (weighted flux identity, equality ODE matrix, bump witness, m = 5/4 identity).")


def verify_p05g_and_p05b1() -> None:
    """Part 4: Quantitative error bounds (P05g-g.1) and unbounded fourth jet (P05b.1)."""
    # Chebyshev polynomial on [0, 1]: P_cheb(z) = 8 z^2 - 8 z + 1
    z = Poly.var("z")
    P_cheb = 8 * z * z - 8 * z + ONE
    assert P_cheb.subs({"z": 0}) == ONE
    assert P_cheb.subs({"z": Q(1, 2)}) == -ONE
    assert P_cheb.subs({"z": 1}) == ONE
    assert P_cheb.subs({"z": 0}) + P_cheb.subs({"z": 1}) - 2 * P_cheb.subs({"z": Q(1, 2)}) == 4

    # Exact polynomial integration for compact C^4 transition y'(x) = 630 x^4 (1-x)^4, y(0) = 0
    x = Poly.var("x")
    yp = 630 * (x ** 4) * ((ONE - x) ** 4)
    # Integrate term-by-term to construct y(x) with y(0) = 0
    y_terms = {}
    for mon, coeff in yp.t.items():
        exp = dict(mon).get("x", 0)
        y_terms[(("x", exp + 1),)] = coeff / Q(exp + 1)
    y = Poly(y_terms)
    assert y.subs({"x": 0}) == 0 and y.subs({"x": 1}) == ONE
    ypp = yp.diff_var("x")
    y3 = ypp.diff_var("x")
    y4 = y3.diff_var("x")
    for deriv in (yp, ypp, y3):
        assert deriv.subs({"x": 0}) == 0 and deriv.subs({"x": 1}) == 0
    assert y4.subs({"x": 0}) == 0 and y4.subs({"x": 1}) == 0

    Tbar = y * ypp
    Pbar = yp * yp
    Abar = 8 * Tbar + 6 * Pbar
    Fbar = y * y * Abar.diff_var("x")
    Fbar_p = Fbar.diff_var("x")

    int_T = Tbar.integrate_01("x")
    int_P = Pbar.integrate_01("x")
    int_T2 = (Tbar ** 2).integrate_01("x")
    int_A2 = (Abar ** 2).integrate_01("x")
    int_Fp = Fbar_p.integrate_01("x")
    assert int_T == -int_P and int_P >= 1
    assert int_T2 == Q(1030323504, 73465381) and int_T2 >= 1
    assert int_A2 == Q(68274476256, 73465381)
    assert int_Fp == 0
    int_K_m475 = Q(16, 3) * int_T2 + Q(-4, 75) * int_A2
    assert int_K_m475 == Q(2726107776, 108037325)
    assert int_K_m475 >= Q(64, 75)

    # Check linear interpolation endpoint: 16/3 + 84*(-4/75) = 64/75
    assert Q(16, 3) + 84 * Q(-4, 75) == Q(64, 75)
    # Check compact-transition draft example: L = -2, a = 1, d = 2 (in units of l^2), W = 1
    assert Q(2, 3) * 1 * 2 * ((-2) ** 4) / (1 ** 4) == Q(64, 3)

    # Check P05g.1 arithmetic constants (delta <= 1/6)
    d = Q(1, 6)
    assert Q(16, 3) * (Q(3, 2) * d) ** 2 == 12 * d * d
    assert (8 * Q(3, 2) * d + 6 * d * d) == 13 * d
    assert (8 * Q(1, 2) * d - 6 * d * d) == 3 * d
    # t = 0 coefficient: 3 * (4/7)^4 / 8
    assert Q(3, 8) * (Q(4, 7) ** 4) == Q(768, 19208)

    # Check P05b.1: b(s) = s/(1+s) + (cos(pi s^2) - 1)/(1+s)^(7/2)
    # Exact 4th derivative of f(s) = (cos(pi s^2) - 1) * (1+s)^(-7/2) via finite-order
    # Leibniz expansion at even integers s = 2m (where sin(pi s^2) = 0, cos(pi s^2) = 1):
    # Derivatives of g(s) = cos(pi s^2) - 1 at even integers s:
    #   g = 0, g' = 0, g'' = -4 pi^2 s^2, g''' = -12 pi^2 s, g'''' = 16 pi^4 s^4 - 12 pi^2
    # Wait: verify g', g'', g''', g'''' by differentiating symbolically in (u = pi s^2):
    #   g'    = -2 pi s sin(u)
    #   g''   = -2 pi sin(u) - 4 pi^2 s^2 cos(u)
    #   g'''  = -12 pi^2 s cos(u) + 8 pi^3 s^3 sin(u)
    #   g'''' = (-12 pi^2 + 16 pi^4 s^4) cos(u) + 48 pi^3 s^2 sin(u)
    # At even integers s: sin(pi s^2) = 0, cos(pi s^2) = 1.
    # For h(s) = (1+s)^(-7/2): h^(r)(s) = (-1)^r (7/2)(9/2)...(7/2+r-1) (1+s)^(-7/2-r).
    for s_int in (100, 10000):
        s_f = float(s_int)
        # Check g and derivatives of f = g * h at s_int
        g_vals = [
            0.0,
            0.0,
            -4.0 * (math.pi ** 2) * (s_f ** 2),
            -12.0 * (math.pi ** 2) * s_f,
            16.0 * (math.pi ** 4) * (s_f ** 4) - 12.0 * (math.pi ** 2),
        ]
        h_vals = []
        coeff = 1.0
        for order in range(5):
            h_vals.append(coeff * ((1.0 + s_f) ** (-3.5 - order)))
            coeff *= -(3.5 + order)
        # Leibniz rule for f^(n)(s)
        f_derivs = []
        for n in range(5):
            val = sum(math.comb(n, r_i) * g_vals[r_i] * h_vals[n - r_i] for r_i in range(n + 1))
            f_derivs.append(val)
        # Add rational part s/(1+s)
        b_derivs = [
            s_f / (1.0 + s_f) + f_derivs[0],
            (1.0 + s_f) ** (-2) + f_derivs[1],
            -2.0 * (1.0 + s_f) ** (-3) + f_derivs[2],
            6.0 * (1.0 + s_f) ** (-4) + f_derivs[3],
            -24.0 * (1.0 + s_f) ** (-5) + f_derivs[4],
        ]
        # p, q, j decay to 0 while k ~ 16 pi^4 sqrt(s) diverges
        assert abs(b_derivs[1]) < 1e-3 and abs(b_derivs[2]) < 1e-1 and abs(b_derivs[3]) < 1e-1
        lead_k = 16.0 * (math.pi ** 4) * math.sqrt(s_f)
        rel_err = abs(b_derivs[4] - lead_k) / lead_k
        assert rel_err < 0.05 if s_int == 100 else rel_err < 0.001

    print("PASS [3/4]: Quantitative compact-wall bounds (P05g-g.1) and unbounded fourth-jet wall (P05b.1).")


def verify_lean_hashes_match_paper() -> None:
    """Part 4: Cross-check that the Lean Challenge/Main files exist with expected digests."""
    import hashlib
    from pathlib import Path

    root = Path(__file__).resolve().parents[1] / "proofs" / "alcubierre-mode-trace"
    expected = {
        "Challenge.lean": "58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd",
        "src/Main.lean": "33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab",
    }
    for rel, digest in expected.items():
        got = hashlib.sha256((root / rel).read_bytes()).hexdigest()
        assert got == digest, f"SHA-256 mismatch for {rel}: {got} != {digest}"
    print("PASS [4/4]: Archived Lean Challenge.lean and src/Main.lean SHA-256 hashes match receipt 114.")


def main() -> None:
    verify_metric_and_obstruction()
    verify_p05f_extensions()
    verify_p05g_and_p05b1()
    verify_lean_hashes_match_paper()
    print("ALL P05 EXACT CAS CHECKS PASSED.")


if __name__ == "__main__":
    main()
