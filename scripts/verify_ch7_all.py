#!/usr/bin/env python3
"""Symbolic and numerical verification of the Chapter 7 solutions (Advanced Maths).

    python scripts/verify_ch7_all.py    # exit 1 if any check fails
"""
import sys

import mpmath as mp
import sympy as sp

checks = 0
failures = []


def check(name, cond, detail=""):
    global checks
    checks += 1
    if not cond:
        failures.append((name, detail))
        print(f"FAIL [{name}]: {detail}")


def zero(expr):
    return sp.simplify(sp.expand(sp.sympify(expr))) == 0


x, y, t, L, H, k, c, a, b = sp.symbols("x y t L H k c a b", positive=True)
n = sp.symbols("n", positive=True, integer=True)
r, th = sp.symbols("r theta", positive=True)

# ---- Ex 5 / 6: Fourier coefficients of x(L-x) -----------------------------
bn = sp.simplify(2 / L * sp.integrate(x * (L - x) * sp.sin(n * sp.pi * x / L), (x, 0, L)))
check("E5 b_n", zero(bn - 4 * L**2 * (1 - (-1) ** n) / (n * sp.pi) ** 3), str(bn))
A0 = sp.integrate(x * (L - x), (x, 0, L)) / L
check("E6 A0", zero(A0 - L**2 / 6))
An = sp.simplify(2 / L * sp.integrate(x * (L - x) * sp.cos(n * sp.pi * x / L), (x, 0, L)))
check("E6 A_n", zero(An + 2 * L**2 * (1 + (-1) ** n) / (n * sp.pi) ** 2), str(An))
heat = lambda u, K: sp.diff(u, t) - K * sp.diff(u, x, 2)
for m in (1, 2, 5):
    u = sp.exp(-k * (m * sp.pi / L) ** 2 * t) * sp.sin(m * sp.pi * x / L)
    check(f"E5 mode {m} solves heat", zero(heat(u, k)))
    check(f"E6 cos mode {m}", zero(heat(sp.exp(-k * (m * sp.pi / L) ** 2 * t) * sp.cos(m * sp.pi * x / L), k)))
# series values at L/2
s5 = mp.nsum(lambda j: 8 / mp.pi**3 * (-1) ** j / (2 * j + 1) ** 3, [0, mp.inf])
check("E5 series at L/2", abs(s5 - 0.25) < 1e-12, str(s5))
s6 = mp.mpf(1) / 6 - mp.nsum(lambda m_: (-1) ** m_ / (mp.pi**2 * m_**2), [1, mp.inf])
check("E6 series at L/2", abs(s6 - 0.25) < 1e-12, str(s6))

# ---- Ex 7: ring ----------------------------------------------------------
u7 = sp.exp(-k * sp.pi**2 * t / L**2) * sp.sin(sp.pi * x / L) - sp.exp(-4 * k * sp.pi**2 * t / L**2) * sp.cos(2 * sp.pi * x / L)
check("E7 PDE", zero(heat(u7, k)))
check("E7 u periodic", zero((u7.subs(x, L) - u7.subs(x, -L))))
check("E7 ux periodic", zero((sp.diff(u7, x).subs(x, L) - sp.diff(u7, x).subs(x, -L))))

# ---- Ex 8: Robin counter-example -----------------------------------------
w = 1 - 2 * x / L
h = -2 / L
check("E8 Robin h<0 at L", zero(sp.diff(w, x).subs(x, L) + h * w.subs(x, L)))
check("E8 Robin h<0 at 0", zero(-sp.diff(w, x).subs(x, 0) + h * w.subs(x, 0)))

# ---- Ex 9: Laplace rectangle, Dirichlet ----------------------------------
for m in (1, 3):
    mu = m * sp.pi / H
    u9 = sp.sinh(mu * (L - x)) * sp.sin(mu * y)
    check(f"E9 harmonic {m}", zero(sp.diff(u9, x, 2) + sp.diff(u9, y, 2)))
    check(f"E9 BC x=L {m}", zero(u9.subs(x, L)))

# ---- Ex 10: Neumann rectangle -------------------------------------------
for m in (1, 2):
    mu = m * sp.pi / L
    u10 = sp.cos(mu * x) * sp.cosh(mu * y)
    check(f"E10 harmonic {m}", zero(sp.diff(u10, x, 2) + sp.diff(u10, y, 2)))
    check(f"E10 ux=0 at 0 {m}", zero(sp.diff(u10, x).subs(x, 0)))
    check(f"E10 ux=0 at L {m}", zero(sp.simplify(sp.diff(u10, x).subs(x, L))))
    check(f"E10 uy=0 at 0 {m}", zero(sp.diff(u10, y).subs(y, 0)))

# ---- Ex 11: unit square --------------------------------------------------
P = sp.pi
u11 = sp.sin(P * x) * sp.sinh(P * y) / sp.sinh(P) + sp.sinh(2 * P * x) * sp.sin(2 * P * y) / (2 * sp.sinh(2 * P))
check("E11 harmonic", zero(sp.diff(u11, x, 2) + sp.diff(u11, y, 2)))
check("E11 bottom", zero(u11.subs(y, 0)))
check("E11 left", zero(u11.subs(x, 0)))
check("E11 top", zero(sp.simplify(u11.subs(y, 1) - sp.sin(P * x))))
check("E11 right", zero(sp.simplify(u11.subs(x, 1) - sp.sin(P * y) * sp.cos(P * y))))

# ---- Ex 12: half disc ----------------------------------------------------
lap_polar = lambda u: sp.diff(u, r, 2) + sp.diff(u, r) / r + sp.diff(u, th, 2) / r**2
u12 = r * sp.sin(th) + 2 * r**2 * sp.sin(2 * th)
check("E12 harmonic", zero(lap_polar(u12)))
check("E12 Cartesian y+4xy", zero(u12 - (r * sp.sin(th) + 4 * (r * sp.cos(th)) * (r * sp.sin(th)))))
check("E12 BC r=1", zero(u12.subs(r, 1) - (sp.sin(th) + 2 * sp.sin(2 * th))))

# ---- Ex 13: quarter ring -------------------------------------------------
for m in (1, 2, 3):
    u13 = sp.sinh(2 * m * sp.log(r / a)) * sp.sin(2 * m * th)
    check(f"E13 harmonic {m}", zero(sp.simplify(lap_polar(u13).rewrite(sp.exp))))
    check(f"E13 BC r=a {m}", zero(u13.subs(r, a)))
    check(f"E13 BC th=pi/2 {m}", zero(u13.subs(th, sp.pi / 2)))
nrm = sp.integrate(sp.sin(2 * n * th) ** 2, (th, 0, sp.pi / 2))
check("E13 norm pi/4", zero(sp.simplify(nrm - sp.pi / 4)), str(nrm))

# ---- Ex 14: energy of standing wave --------------------------------------
u14 = sp.sin(sp.pi * x / L) * sp.cos(sp.pi * c * t / L)
E = sp.simplify(sp.integrate((sp.diff(u14, t) ** 2 + c**2 * sp.diff(u14, x) ** 2) / 2, (x, 0, L)))
check("E14 energy const", zero(E - sp.pi**2 * c**2 / (4 * L)), str(E))

# ---- Ex 15 / 16: wave modes ----------------------------------------------
u15 = sp.sin(sp.pi * x / L) * sp.cos(sp.pi * c * t / L)
check("E15 PDE", zero(sp.diff(u15, t, 2) - c**2 * sp.diff(u15, x, 2)))
mm, nn = 2, 3
om = c * sp.pi * sp.sqrt(sp.Rational(mm**2) / L**2 + sp.Rational(nn**2) / H**2)
u16 = sp.sin(mm * sp.pi * x / L) * sp.sin(nn * sp.pi * y / H) * sp.cos(om * t)
check("E16 PDE", zero(sp.diff(u16, t, 2) - c**2 * (sp.diff(u16, x, 2) + sp.diff(u16, y, 2))))

# ---- Ex 17: Bessel -------------------------------------------------------
for order in (0, 1, 2):
    z = mp.besseljzero(order, 1)
    f = lambda rr: mp.besselj(order, z * rr)
    # Bessel equation residual for J_m(j r) at several points (R = 1)
    for rr in (0.3, 0.7):
        res = mp.diff(f, rr, 2) + mp.diff(f, rr) / rr + (z**2 - order**2 / rr**2) * f(rr)
        check(f"E17 Bessel eq m={order}", abs(res) < 1e-8, str(res))
    check(f"E17 zero m={order}", abs(f(1)) < 1e-12)
    N = mp.quad(lambda rr: f(rr) ** 2 * rr, [0, 1])
    check(f"E17 norm m={order}", abs(N - mp.besselj(order + 1, z) ** 2 / 2) < 1e-10, str(N))
check("E17 j01", abs(mp.besseljzero(0, 1) - 2.4048255577) < 1e-9)
check("E17 j02/j01", abs(mp.besseljzero(0, 2) / mp.besseljzero(0, 1) - 2.2954) < 1e-3)

# ---- Ex 18: damped wave with potential -----------------------------------
for m in (1, 3):
    T = sp.exp(-t) * (sp.cos(m * sp.pi * t) + sp.sin(m * sp.pi * t) / (m * sp.pi))
    u18 = T * sp.sin(m * sp.pi * x)
    check(f"E18 PDE {m}", zero(sp.diff(u18, t, 2) - sp.diff(u18, x, 2) + 2 * sp.diff(u18, t) + u18))
    check(f"E18 ut(0) {m}", zero(sp.diff(u18, t).subs(t, 0)))
a18 = sp.simplify(2 * sp.integrate(x * (1 - x) * sp.sin(n * sp.pi * x), (x, 0, 1)))
check("E18 A_n", zero(a18 - 4 * (1 - (-1) ** n) / (n * sp.pi) ** 3), str(a18))

# ---- Ex 19: three damping regimes ----------------------------------------
al = sp.symbols("alpha", positive=True)
wd = sp.sqrt(16 * c**2 - al**2) / 2
Tu = sp.exp(-al * t / 2) * (sp.cos(wd * t) + al / (2 * wd) * sp.sin(wd * t))
ode = lambda T: sp.diff(T, t, 2) + al * sp.diff(T, t) + 4 * c**2 * T
check("E19 under ODE", zero(sp.simplify(ode(Tu))))
check("E19 under T'(0)", zero(sp.simplify(sp.diff(Tu, t).subs(t, 0))))
Tc = sp.exp(-2 * c * t) * (1 + 2 * c * t)
check("E19 critical ODE", zero(sp.simplify(ode(Tc).subs(al, 4 * c))))
check("E19 critical T'(0)", zero(sp.diff(Tc, t).subs(t, 0)))
s_ = sp.sqrt(al**2 - 16 * c**2) / 2
To = sp.exp(-al * t / 2) * (sp.cosh(s_ * t) + al / (2 * s_) * sp.sinh(s_ * t))
check("E19 over ODE", zero(sp.simplify(ode(To).rewrite(sp.exp))))
check("E19 over T'(0)", zero(sp.simplify(sp.diff(To, t).subs(t, 0))))

print(f"{checks} checks, {len(failures)} failures")
sys.exit(1 if failures else 0)
