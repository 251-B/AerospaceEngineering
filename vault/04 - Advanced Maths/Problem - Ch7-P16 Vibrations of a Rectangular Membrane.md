---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 16"
difficulty: 2
id: "e16"
pill: "Rectangular membrane"
tags:
  - solved-problem
  - wave-equation
  - separation-of-variables
  - double-fourier-series
---

# Problem 7.16: Vibrations of a Rectangular Membrane

> Official exercise 16 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; one-dimensional case: [[Problem - Ch7-P15 Vibrating String with Fixed Ends]].

## Statement

Solve the problem for the vibrations of a rectangular membrane with clamped sides,
$$\begin{cases}\partial_t^2u = c^2\Delta u, & 0 < x < L,\ 0 < y < H,\ t > 0\\ u(0,y,t) = u(L,y,t) = 0, & t > 0\\ u(x,0,t) = u(x,H,t) = 0, & t > 0\\ u(x,y,0) = f(x,y), & 0 < x < L,\ 0 < y < H\\ \partial_tu(x,y,0) = g(x,y), & 0 < x < L,\ 0 < y < H.\end{cases}$$

## Separation of Variables

Let $u = X(x)Y(y)T(t)$. Then $XYT'' = c^2(X''YT + XY''T)$ and dividing by $c^2XYT$,
$$\frac{T''}{c^2T} = \frac{X''}{X} + \frac{Y''}{Y} = -\lambda.$$
The left side depends on $t$ only and the right on $(x,y)$ only, so both equal a constant $-\lambda$. Repeating the argument on $\frac{X''}X + \frac{Y''}Y = -\lambda$, where the two terms depend on different variables, $\frac{X''}X = -\mu$ and $\frac{Y''}Y = -\nu$ with $\mu + \nu = \lambda$:
$$X'' + \mu X = 0,\ X(0) = X(L) = 0;\qquad Y'' + \nu Y = 0,\ Y(0) = Y(H) = 0;\qquad T'' + c^2(\mu + \nu)T = 0.$$

The two Sturm-Liouville problems are those of Exercise 5 (the clamping gives the homogeneous conditions):
$$\mu_m = \Big(\frac{m\pi}L\Big)^2,\ X_m = \sin\frac{m\pi x}L;\qquad\nu_n = \Big(\frac{n\pi}H\Big)^2,\ Y_n = \sin\frac{n\pi y}H,\qquad m, n\ge1.$$
Then $T'' + \omega_{mn}^2T = 0$ with
$$\omega_{mn} = c\pi\sqrt{\frac{m^2}{L^2} + \frac{n^2}{H^2}},\qquad T_{mn} = A_{mn}\cos\omega_{mn}t + B_{mn}\sin\omega_{mn}t.$$

$$u(x,y,t) = \sum_{m=1}^\infty\sum_{n=1}^\infty\big(A_{mn}\cos\omega_{mn}t + B_{mn}\sin\omega_{mn}t\big)\sin\frac{m\pi x}L\sin\frac{n\pi y}H.$$

## Initial Conditions

At $t = 0$: $f = \sum\sum A_{mn}\sin\frac{m\pi x}L\sin\frac{n\pi y}H$ and $g = \sum\sum\omega_{mn}B_{mn}\sin\frac{m\pi x}L\sin\frac{n\pi y}H$. The products $\sin\frac{m\pi x}L\sin\frac{n\pi y}H$ are orthogonal on the rectangle, since the integral factors into $\int_0^L\sin\frac{m\pi x}L\sin\frac{m'\pi x}Ldx\cdot\int_0^H\sin\frac{n\pi y}H\sin\frac{n'\pi y}Hdy = \frac L2\delta_{mm'}\cdot\frac H2\delta_{nn'}$. Multiplying by a product and integrating:

> [!result] Solution
> $$u = \sum_{m,n\ge1}\big(A_{mn}\cos\omega_{mn}t + B_{mn}\sin\omega_{mn}t\big)\sin\frac{m\pi x}L\sin\frac{n\pi y}H,\quad\omega_{mn} = c\pi\sqrt{\tfrac{m^2}{L^2} + \tfrac{n^2}{H^2}},$$
> $$A_{mn} = \frac{4}{LH}\int_0^H\!\!\int_0^Lf\,\sin\frac{m\pi x}L\sin\frac{n\pi y}H\,dx\,dy,\qquad B_{mn} = \frac{4}{LH\,\omega_{mn}}\int_0^H\!\!\int_0^Lg\,\sin\frac{m\pi x}L\sin\frac{n\pi y}H\,dx\,dy.$$

## Checks

- One mode satisfies the PDE: $u = \sin\frac{m\pi x}L\sin\frac{n\pi y}H\cos\omega t$ gives $u_{tt} = -\omega^2u$ and $c^2\Delta u = -c^2\pi^2\big(\frac{m^2}{L^2} + \frac{n^2}{H^2}\big)u = -\omega_{mn}^2u$ ✓.
- Boundary: every product vanishes on $x = 0, L$ and $y = 0, H$ ✓.
- Limit $H\to\infty$ (or $n$ fixed with $H$ large): $\omega_{m n}\to cm\pi/L$, the string frequencies of Exercise 15. For a **square** ($L = H$) the frequencies $\omega_{mn} = \omega_{nm}$ coincide for $m\ne n$: degenerate modes (two different nodal patterns with the same pitch), unlike the string.
- Dimensions: $[\omega_{mn}] = [\mathrm L\mathrm T^{-1}][\mathrm L^{-1}] = [\mathrm T^{-1}]$ ✓; $[B_{mn}] = [g]/[\omega] = [u]$ ✓.
