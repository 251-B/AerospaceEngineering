---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 3"
difficulty: 2
id: "e3"
pill: "Uniqueness by energy"
tags:
  - solved-problem
  - heat-equation
  - uniqueness
  - energy-method
---

# Problem 7.3: Uniqueness for the Dirichlet Heat Problem by the Energy Method

> Official exercise 3 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method and notation: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]].

## Statement

Show that the 1D heat equation with zero temperature at finite ends:
$$\begin{cases} u_t = k\,u_{xx}, & 0 < x < L\\ u(0,t) = u(L,t) = T, & t > 0\\ u(x,0) = f(x), & 0 < x < L,\end{cases}$$
and $k > 0$ has a unique solution, following these steps:

1. Take two solutions $u_1(x,t)$ and $u_2(x,t)$ and show that the problem for the difference $u(x,t) := u_1(x,t) - u_2(x,t)$ has both boundary and initial conditions equal to $0$.
2. Define the energy $E(t) = \dfrac12\displaystyle\int_0^L u^2(x,t)\,dx$. Multiply the PDE $u_t = k\,u_{xx}$ by $u(x,t)$ and integrate by parts to show that $\dfrac{d}{dt}E(t) \le 0$.
3. Show that $E(0) = 0$, and since $E(t)$ is decreasing for $t > 0$, deduce that $u(x,t) = 0$, so $u_1(x,t) = u_2(x,t)$ and the problem has unique solution.

> [!info] Remark on the statement
> The title says "zero temperature" but the boundary value is a constant $T$. The proof below works for any constant $T$ (indeed for any boundary data given as functions of $t$), because the boundary data cancel in the difference $u_1 - u_2$.

## Classification and Method

Linear homogeneous-in-the-difference parabolic problem. Uniqueness is proved by the energy method: the difference of two solutions solves the same linear problem with zero data, and an energy that is non-negative, non-increasing and zero at $t = 0$ must vanish for all $t$.

Hypotheses: $u_1, u_2$ are classical solutions, that is $u_i$, $u_{i,x}$ and $u_{i,t}$ are continuous on $[0,L]\times[0,\infty)$ and $u_{i,xx}$ is continuous on $[0,L]\times(0,\infty)$, so that all integrals below exist and may be differentiated under the integral sign.

## Step 1: Problem for the Difference

The PDE is linear, so $u = u_1 - u_2$ satisfies
$$u_t = (u_1)_t - (u_2)_t = k(u_1)_{xx} - k(u_2)_{xx} = k\,u_{xx}.$$
Boundary conditions: $u(0,t) = u_1(0,t) - u_2(0,t) = T - T = 0$ and $u(L,t) = T - T = 0$. Initial condition: $u(x,0) = f(x) - f(x) = 0$. Hence
$$u_t = k u_{xx},\qquad u(0,t) = u(L,t) = 0,\qquad u(x,0) = 0.$$

## Step 2: The Energy Decreases

Differentiate under the integral sign, using the chain rule $\dfrac{\partial}{\partial t}\dfrac{u^2}{2} = u\,u_t$:
$$E'(t) = \int_0^L u\,u_t\,dx = k\int_0^L u\,u_{xx}\,dx,$$
where the PDE was multiplied by $u$ as the statement asks. Integrate by parts with $U = u$, $dV = u_{xx}\,dx$, so $dU = u_x\,dx$ and $V = u_x$:
$$\int_0^L u\,u_{xx}\,dx = \Big[u\,u_x\Big]_0^L - \int_0^L (u_x)^2\,dx.$$
By Barrow's rule the boundary term is $u(L,t)u_x(L,t) - u(0,t)u_x(0,t) = 0\cdot u_x(L,t) - 0\cdot u_x(0,t) = 0$ because $u(0,t) = u(L,t) = 0$. Therefore
$$\boxed{E'(t) = -k\int_0^L \big(u_x(x,t)\big)^2\,dx \le 0}$$
since $k > 0$ and the integrand is non-negative.

## Step 3: Conclusion

At $t = 0$: $E(0) = \dfrac12\int_0^L u(x,0)^2\,dx = \dfrac12\int_0^L 0\,dx = 0$. Also $E(t) \ge 0$ for all $t$, because $u^2 \ge 0$. A non-increasing function bounded below by $0$ with $E(0) = 0$ satisfies, for every $t \ge 0$,
$$0 \le E(t) \le E(0) = 0 \quad\Longrightarrow\quad E(t) = 0.$$
So $\int_0^L u(x,t)^2\,dx = 0$ with a continuous non-negative integrand $u^2$, which forces $u(x,t)^2 = 0$ for every $x\in[0,L]$ (if $u(x_0,t)\neq 0$ at some point, continuity gives $u^2 > \varepsilon$ on an interval around $x_0$ and the integral would be positive). Hence $u \equiv 0$.

> [!result] Uniqueness
> $u_1 \equiv u_2$: the Dirichlet problem for the heat equation has at most one classical solution (and the separation-of-variables series of [[Problem - Ch7-P5 Heat Equation with Zero Temperature at the Ends]] is that solution). The same proof works for any Dirichlet data $u(0,t) = a(t)$, $u(L,t) = b(t)$.

## Physical Meaning and Checks

- $E(t)$ measures the size of the temperature difference. Heat conduction dissipates differences: $E'(t) = -k\int u_x^2\,dx$ is the (negative) rate at which the gradients smooth the difference out.
- The sign of $k$ matters: with $k < 0$ the identity gives $E' \ge 0$ and the argument fails, consistent with backward heat flow being ill-posed.
- Dimensions: $[E] = [\text{K}^2\text{m}]$ and $[k\int u_x^2 dx] = [\text{m}^2\text{s}^{-1}][\text{K}^2\text{m}^{-2}][\text{m}] = [\text{K}^2\text{m}\,\text{s}^{-1}]$ ✓ matches $[dE/dt]$.
