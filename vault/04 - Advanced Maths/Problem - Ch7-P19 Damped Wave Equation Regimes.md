---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 19"
difficulty: 2
id: "e19"
pill: "Damping regimes"
tags:
  - solved-problem
  - wave-equation
  - damping
  - separation-of-variables
---

# Problem 7.19: Damped Wave Equation Regimes

> Official exercise 19 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; compare [[Problem - Ch7-P18 Wave Equation with Damping and Potential Term]].

## Statement

Solve the following problem for the wave equation with damping:
$$\begin{cases}\partial_t^2u = c^2\partial_x^2u - \alpha\partial_tu, & 0 < x < \pi,\ t > 0\\ u(0,t) = u(\pi,t) = 0, & t > 0\\ u(x,0) = \sin2x, & 0 < x < \pi\\ \partial_tu(x,0) = 0, & 0 < x < \pi,\end{cases}$$
where $\alpha$ is a positive constant.

## Separation of Variables

With $u = X(x)T(t)$: $XT'' = c^2X''T - \alpha XT'$, so $\dfrac{T'' + \alpha T'}{c^2T} = \dfrac{X''}{X} = -\lambda$:
$$X'' + \lambda X = 0,\ X(0) = X(\pi) = 0;\qquad T'' + \alpha T' + c^2\lambda T = 0.$$
On $(0,\pi)$ the eigenpairs are $\lambda_n = n^2$, $X_n = \sin nx$ (Exercise 5 with $L = \pi$). The initial profile is a single eigenfunction, $u(x,0) = \sin2x = X_2$; by orthogonality of $\{\sin nx\}$ the coefficients of every other mode vanish at $t = 0$ (and $u_t(x,0) = 0$), so only $n = 2$ is excited:
$$u(x,t) = T(t)\sin2x,\qquad T'' + \alpha T' + 4c^2T = 0,\quad T(0) = 1,\ T'(0) = 0.$$

## Time Equation: Three Regimes

The characteristic equation $r^2 + \alpha r + 4c^2 = 0$ has roots $r = \dfrac{-\alpha\pm\sqrt{\alpha^2 - 16c^2}}{2}$ and the discriminant $\alpha^2 - 16c^2$ decides the regime (critical damping at $\alpha = 4c$).

**Underdamped, $0<\alpha<4c$.** Put $\omega_d = \frac12\sqrt{16c^2 - \alpha^2}$, so $r = -\frac\alpha2\pm i\omega_d$ and $T = e^{-\alpha t/2}(A\cos\omega_dt + B\sin\omega_dt)$. $T(0) = A = 1$; $T'(0) = -\frac\alpha2A + \omega_dB = 0$ gives $B = \frac{\alpha}{2\omega_d}$.

**Critical, $\alpha = 4c$.** Double root $r = -\alpha/2 = -2c$: $T = (A + Bt)e^{-2ct}$, $T(0) = A = 1$, $T'(0) = -2cA + B = 0$, so $B = 2c$.

**Overdamped, $\alpha>4c$.** Put $s = \frac12\sqrt{\alpha^2 - 16c^2}$ (so $0<s<\alpha/2$), $r = -\frac\alpha2\pm s$, $T = e^{-\alpha t/2}(A\cosh st + B\sinh st)$, $A = 1$, $-\frac\alpha2 + sB = 0$, $B = \frac{\alpha}{2s}$.

> [!result] Solution
> $$u(x,t) = T(t)\sin2x,\qquad T(t) = \begin{cases}e^{-\alpha t/2}\Big[\cos\omega_dt + \dfrac{\alpha}{2\omega_d}\sin\omega_dt\Big], & 0<\alpha<4c,\ \ \omega_d = \tfrac12\sqrt{16c^2-\alpha^2},\\[8pt] e^{-2ct}\,(1 + 2ct), & \alpha = 4c,\\[4pt] e^{-\alpha t/2}\Big[\cosh st + \dfrac{\alpha}{2s}\sinh st\Big], & \alpha>4c,\ \ s = \tfrac12\sqrt{\alpha^2-16c^2}.\end{cases}$$

## Checks and Meaning

- $u(0,t) = u(\pi,t) = 0$ since $\sin0 = \sin2\pi = 0$ ✓; $u(x,0) = T(0)\sin2x = \sin2x$ ✓; $T'(0) = 0$ in the three cases (shown above) ✓.
- Continuity in $\alpha$: as $\alpha\to4c$ from below, $\omega_d\to0$, $\cos\omega_dt\to1$ and $\frac{\sin\omega_dt}{\omega_d}\to t$, so $T\to e^{-2ct}(1 + 2ct)$, the critical case; from above $\cosh st\to1$, $\frac{\sinh st}{s}\to t$, the same limit ✓.
- Limit $\alpha\to0$: $\omega_d\to2c$, $T\to\cos2ct$, the undamped standing wave $\sin2x\cos2ct$ (mode $n = 2$ of Exercise 15 with $L = \pi$) ✓.
- All three regimes decay to $0$: the real part of the roots is negative ($-\alpha/2$ in the first two cases, and in the overdamped case the slower root is $-\frac\alpha2 + s<0$). In the overdamped case the decay is slower than $e^{-\alpha t/2}$: it is dominated by $e^{(-\alpha/2 + s)t}$. Energy decreases ($E' = -\alpha\int u_t^2\,dx\le0$), in agreement with the uniqueness argument of Exercise 14 adapted to damping.
