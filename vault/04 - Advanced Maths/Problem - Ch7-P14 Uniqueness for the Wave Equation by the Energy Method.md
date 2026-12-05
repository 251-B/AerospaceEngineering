---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 14"
difficulty: 2
id: "e14"
pill: "Wave uniqueness"
tags:
  - solved-problem
  - wave-equation
  - uniqueness
  - energy-method
---

# Problem 7.14: Uniqueness for the Wave Equation by the Energy Method

> Official exercise 14 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; heat-equation analogue: [[Problem - Ch7-P3 Uniqueness for the Dirichlet Heat Problem by the Energy Method]]. The solution it protects is built in [[Problem - Ch7-P15 Vibrating String with Fixed Ends]].

## Statement

Show that the 1D wave equation with zero boundary values
$$\begin{cases}u_{tt} = c^2u_{xx}, & 0 < x < L\\ u(0,t) = u(L,t) = 0, & t > 0\\ u(x,0) = f(x), & 0 < x < L\\ u_t(x,0) = g(x), & 0 < x < L\end{cases}$$
has a unique solution, following these steps: (1) take two solutions $u_1, u_2$ and show that the problem for $u = u_1 - u_2$ has boundary and initial conditions equal to $0$; (2) define $E(t) = \frac12\int_0^L\big(u_t^2 + c^2u_x^2\big)dx$, multiply the PDE $u_{tt} = c^2u_{xx}$ by $u_t$, integrate by parts and show $\frac{d}{dt}E = 0$; (3) show $E(0) = 0$ and deduce $u = 0$.

Hypothesis: classical solutions, $u\in C^2$ up to the boundary so that all derivatives below exist and are continuous (including the mixed derivative $u_{xt}$).

## Step 1: Problem for the Difference

Let $u_1, u_2$ be solutions and $u = u_1 - u_2$. The PDE is linear, so $u_{tt} = u_{1,tt} - u_{2,tt} = c^2(u_{1,xx} - u_{2,xx}) = c^2u_{xx}$. The data subtract to
$$u(0,t) = 0 - 0 = 0,\quad u(L,t) = 0,\quad u(x,0) = f - f = 0,\quad u_t(x,0) = g - g = 0.$$

## Step 2: Conservation of Energy

Multiply $u_{tt} = c^2u_{xx}$ by $u_t$ and integrate over $[0,L]$:
$$\int_0^Lu_tu_{tt}\,dx = c^2\int_0^Lu_tu_{xx}\,dx.$$
The left side is $\frac{d}{dt}\frac12\int_0^Lu_t^2dx$, because $\frac{\partial}{\partial t}\frac12u_t^2 = u_tu_{tt}$ (chain rule). For the right side integrate by parts, $U = u_t$, $dV = u_{xx}dx$, $dU = u_{xt}dx$, $V = u_x$, and apply Barrow's rule:
$$\int_0^Lu_tu_{xx}\,dx = \Big[u_tu_x\Big]_0^L - \int_0^Lu_{xt}u_x\,dx.$$
Since $u(0,t) = 0$ for every $t$, its time derivative $u_t(0,t) = 0$, and likewise $u_t(L,t) = 0$; the bracket is $u_t(L,t)u_x(L,t) - u_t(0,t)u_x(0,t) = 0$. Also $u_xu_{xt} = \frac12\frac{\partial}{\partial t}u_x^2$ (chain rule), so
$$\frac{d}{dt}\frac12\int_0^Lu_t^2\,dx = -c^2\int_0^L\frac12\frac{\partial}{\partial t}u_x^2\,dx = -\frac{d}{dt}\frac{c^2}2\int_0^Lu_x^2\,dx.$$
Moving the right side to the left,
$$\frac{d}{dt}E(t) = \frac{d}{dt}\,\frac12\int_0^L\big(u_t^2 + c^2u_x^2\big)dx = 0.$$

> [!result] Step 2
> $E(t)$ is constant in time: $E'(t) = 0$. (Physically: kinetic plus elastic energy of a string with fixed ends is conserved.)

## Step 3: Conclusion

At $t = 0$: $u(x,0) = 0$ for all $x$, so differentiating in $x$, $u_x(x,0) = 0$; and $u_t(x,0) = 0$ by Step 1. Hence $E(0) = \frac12\int_0^L(0 + 0)\,dx = 0$. Since $E$ is constant, $E(t) = 0$ for all $t\ge0$. The integrand $u_t^2 + c^2u_x^2$ is continuous and non-negative, so it vanishes identically: $u_t\equiv0$ and $u_x\equiv0$ (because $c\ne0$). A function with zero gradient in $(x,t)$ on the connected strip is constant, and $u(0,t) = 0$ fixes the constant to $0$.

> [!result] Uniqueness
> $u\equiv0$, i.e. $u_1\equiv u_2$: the wave problem with fixed ends has at most one classical solution.

## Checks

- Dimensions: $[u_t^2] = [u]^2[\mathrm T]^{-2}$ and $[c^2u_x^2] = [\mathrm L\,\mathrm T^{-1}]^2[u]^2[\mathrm L]^{-2} = [u]^2[\mathrm T]^{-2}$: both terms of $E$ have the same units ✓.
- Contrast with the heat equation ([[Problem - Ch7-P3 Uniqueness for the Dirichlet Heat Problem by the Energy Method]]): there $E'\le0$ (dissipation), here $E' = 0$ (conservation), but the conclusion is the same.
- Test with the standing wave $u = \sin\frac{\pi x}L\cos\frac{\pi ct}L$: $u_t = -\frac{\pi c}L\sin\frac{\pi x}L\sin\frac{\pi ct}L$, $u_x = \frac\pi L\cos\frac{\pi x}L\cos\frac{\pi ct}L$; $E = \frac12\cdot\frac{\pi^2c^2}{L^2}\cdot\frac L2\big(\sin^2\frac{\pi ct}L + \cos^2\frac{\pi ct}L\big) = \frac{\pi^2c^2}{4L}$, independent of $t$ ✓.
