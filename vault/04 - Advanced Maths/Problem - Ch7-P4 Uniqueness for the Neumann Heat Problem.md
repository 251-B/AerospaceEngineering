---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 4"
difficulty: 1
id: "e4"
pill: "Neumann uniqueness"
tags:
  - solved-problem
  - heat-equation
  - uniqueness
  - neumann
---

# Problem 7.4: Uniqueness for the Neumann Heat Problem

> Official exercise 4 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Problem - Ch7-P3 Uniqueness for the Dirichlet Heat Problem by the Energy Method]].

## Statement

Use the ideas from the previous exercise to show that the 1D heat equation with Neumann boundary conditions
$$\begin{cases} u_t = k\,u_{xx}, & 0 < x < L\\ u_x(0,t) = u_x(L,t) = 0, & t > 0\\ u(x,0) = f(x), & 0 < x < L,\end{cases}$$
and $k > 0$ has a unique solution.

## Classification and Method

Same energy method as Exercise 3. The only change is which boundary term vanishes in the integration by parts: now it is $u_x$ (not $u$) that is zero at both ends. The hypotheses on regularity are those of Exercise 3.

## Difference of Two Solutions

Let $u_1, u_2$ be two solutions and $u = u_1 - u_2$. By linearity,
$$u_t = k u_{xx},\qquad u_x(0,t) = (u_1)_x(0,t) - (u_2)_x(0,t) = 0 - 0 = 0,\qquad u_x(L,t) = 0,\qquad u(x,0) = f - f = 0.$$

## Energy Estimate

With $E(t) = \dfrac12\displaystyle\int_0^L u^2\,dx$, the chain rule gives $E'(t) = \displaystyle\int_0^L u\,u_t\,dx = k\int_0^L u\,u_{xx}\,dx$. Integrate by parts with $U = u$, $dV = u_{xx}\,dx$ ($dU = u_x\,dx$, $V = u_x$) and apply Barrow's rule:
$$\int_0^L u\,u_{xx}\,dx = \Big[u\,u_x\Big]_0^L - \int_0^L u_x^2\,dx = u(L,t)\cdot 0 - u(0,t)\cdot 0 - \int_0^L u_x^2\,dx = -\int_0^L u_x^2\,dx.$$
Thus
$$E'(t) = -k\int_0^L u_x(x,t)^2\,dx \le 0,\qquad E(0) = \tfrac12\int_0^L 0\,dx = 0,\qquad E(t)\ge 0.$$
Hence $0 \le E(t) \le E(0) = 0$, so $E \equiv 0$, and as in Exercise 3 the continuity of $u^2 \ge 0$ forces $u \equiv 0$.

> [!result] Uniqueness
> $u_1 \equiv u_2$: the Neumann problem for the heat equation has at most one classical solution.

## Remarks and Checks

- The Neumann problem for the heat equation is unique, while the Neumann problem for the Laplace equation is unique only up to an additive constant ([[Problem - Ch7-P8 Uniqueness for Laplace and Poisson Problems via the Divergence Theorem]]). The difference lies in the initial condition: here the constant would have to be zero at $t = 0$, and by energy conservation ([[Problem - Ch7-P2 Conservation of Thermal Energy in an Insulated Rod]]) the mean of the difference stays zero.
- Consistency check with the series of [[Problem - Ch7-P6 Heat Equation with Insulated Ends]]: the constant term $\frac1L\int f$ is determined by $f$, so there is no free constant.
