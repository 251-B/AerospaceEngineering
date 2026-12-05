---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 5"
difficulty: 2
id: "e5"
pill: "Dirichlet heat series"
tags:
  - solved-problem
  - heat-equation
  - separation-of-variables
  - fourier-sine-series
---

# Problem 7.5: Heat Equation with Zero Temperature at the Ends

> Official exercise 5 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method and notation: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]] (Sections 1 to 3 and 5).

## Statement

Solve by separation of variables the 1D heat equation with zero temperature at finite ends:
$$\begin{cases} u_t = k\,u_{xx}, & 0 < x < L\\ u(0,t) = u(L,t) = 0, & t > 0\\ u(x,0) = f(x), & 0 < x < L.\end{cases}$$
Calculate the solution if the initial temperature is $u(x,0) = f(x) = \sin\left(\dfrac{\pi x}{L}\right) + \sin\left(\dfrac{2\pi x}{L}\right) - \sin\left(\dfrac{5\pi x}{L}\right)$, and then if $u(x,0) = f(x) = x(L - x)$.

## Classification and Method

Linear homogeneous parabolic problem with homogeneous Dirichlet conditions. Method: look for product solutions $u = X(x)T(t)$, solve the Sturm-Liouville problem for $X$, superpose, and fit the initial data with a Fourier sine series.

## Separation of Variables

Substitute $u = X(x)T(t)$ into $u_t = k u_{xx}$: $X T' = k X'' T$. Dividing by $kXT$ (where non-zero), $\dfrac{T'}{kT} = \dfrac{X''}{X} = -\lambda$, a constant, because the left side depends only on $t$ and the right side only on $x$. Hence
$$T' + k\lambda T = 0,\qquad X'' + \lambda X = 0,\qquad X(0) = X(L) = 0.$$
The boundary conditions $u(0,t) = X(0)T(t) = 0$ and $u(L,t) = X(L)T(t) = 0$ must hold for all $t$ with $T\not\equiv 0$, giving the conditions on $X$.

**Eigenvalue problem.**

- $\lambda < 0$, $\lambda = -\mu^2$: $X = A\cosh\mu x + B\sinh\mu x$; $X(0) = A = 0$; $X(L) = B\sinh\mu L = 0$ with $\sinh\mu L > 0$ gives $B = 0$. Only the trivial solution.
- $\lambda = 0$: $X = A + Bx$; $X(0) = A = 0$; $X(L) = BL = 0$ gives $B = 0$. Trivial.
- $\lambda = \mu^2 > 0$: $X = A\cos\mu x + B\sin\mu x$; $X(0) = A = 0$; $X(L) = B\sin\mu L = 0$ with $B \ne 0$ requires $\mu L = n\pi$.

> [!result] Eigenpairs and time factor
> $$\lambda_n = \left(\frac{n\pi}{L}\right)^2,\quad X_n(x) = \sin\frac{n\pi x}{L},\quad T_n(t) = e^{-k\lambda_n t} = e^{-k(n\pi/L)^2 t},\qquad n = 1, 2, 3, \dots$$

By linearity and superposition (each product solves the PDE and the boundary conditions, and so does any linear combination),
$$u(x,t) = \sum_{n=1}^{\infty} b_n\,\sin\frac{n\pi x}{L}\,e^{-k(n\pi/L)^2 t}.$$

**Fitting the initial data.** At $t = 0$ we need $f(x) = \sum_{n\ge1} b_n\sin(n\pi x/L)$. Multiply by $\sin(m\pi x/L)$ and integrate over $[0,L]$. Orthogonality, $\int_0^L\sin\frac{n\pi x}{L}\sin\frac{m\pi x}{L}\,dx = \frac L2\delta_{nm}$ (from the product-to-sum identity $\sin a\sin b = \frac12[\cos(a-b) - \cos(a+b)]$ and Barrow's rule, each antiderivative vanishing at $0$ and $L$ for $n\neq m$), leaves $\frac L2 b_m = \int_0^L f\sin\frac{m\pi x}{L}\,dx$:
$$\boxed{b_n = \frac{2}{L}\int_0^L f(x)\sin\frac{n\pi x}{L}\,dx.}$$

## Case 1: $f = \sin\frac{\pi x}{L} + \sin\frac{2\pi x}{L} - \sin\frac{5\pi x}{L}$

$f$ is already a finite combination of the eigenfunctions. By orthogonality, $b_n = \frac2L\int_0^L f\sin\frac{n\pi x}{L}dx$ picks the coefficient of the matching sine: each term contributes $\frac2L\cdot\frac L2 = 1$ times its coefficient, and every other term contributes $0$. So $b_1 = 1$, $b_2 = 1$, $b_5 = -1$ and all other $b_n = 0$.

> [!result] Case 1
> $$u(x,t) = e^{-k\pi^2t/L^2}\sin\frac{\pi x}{L} + e^{-4k\pi^2t/L^2}\sin\frac{2\pi x}{L} - e^{-25k\pi^2t/L^2}\sin\frac{5\pi x}{L}.$$
> Check: $u(x,0) = f(x)$ ✓; $u(0,t) = u(L,t) = 0$ ✓; for the first term $u_t = -k(\pi/L)^2u$ and $u_{xx} = -(\pi/L)^2u$, so $u_t = ku_{xx}$ ✓ (the same for $n = 2, 5$). Higher modes decay faster ($e^{-kn^2\pi^2t/L^2}$): for large $t$ the temperature approaches the fundamental mode.

## Case 2: $f = x(L - x)$

$$b_n = \frac2L\int_0^L x(L-x)\sin\frac{n\pi x}{L}\,dx.$$
Substitute $x = L\xi$, $dx = L\,d\xi$, $\xi\in[0,1]$: $b_n = 2L^2\displaystyle\int_0^1\xi(1-\xi)\sin(n\pi\xi)\,d\xi$. Compute the two pieces by integration by parts, writing $a = n\pi$:

- $\displaystyle\int_0^1\xi\sin a\xi\,d\xi = \Big[-\frac{\xi\cos a\xi}{a}\Big]_0^1 + \frac1a\int_0^1\cos a\xi\,d\xi = -\frac{\cos n\pi}{n\pi} + \frac{1}{a^2}\Big[\sin a\xi\Big]_0^1 = \frac{(-1)^{n+1}}{n\pi}$.
- $\displaystyle\int_0^1\xi\cos a\xi\,d\xi = \Big[\frac{\xi\sin a\xi}{a}\Big]_0^1 - \frac1a\int_0^1\sin a\xi\,d\xi = 0 + \frac{1}{a^2}\Big[\cos a\xi\Big]_0^1 = \frac{(-1)^n - 1}{(n\pi)^2}$.
- $\displaystyle\int_0^1\xi^2\sin a\xi\,d\xi = \Big[-\frac{\xi^2\cos a\xi}{a}\Big]_0^1 + \frac2a\int_0^1\xi\cos a\xi\,d\xi = -\frac{(-1)^n}{n\pi} + \frac{2\big((-1)^n - 1\big)}{(n\pi)^3}$.

Subtracting,
$$\int_0^1\xi(1-\xi)\sin n\pi\xi\,d\xi = \frac{(-1)^{n+1}}{n\pi} + \frac{(-1)^n}{n\pi} - \frac{2\big((-1)^n - 1\big)}{(n\pi)^3} = \frac{2\big(1 - (-1)^n\big)}{(n\pi)^3}.$$
Hence $b_n = \dfrac{4L^2\big(1 - (-1)^n\big)}{(n\pi)^3}$: zero for even $n$ and $\dfrac{8L^2}{(n\pi)^3}$ for odd $n$.

> [!result] Case 2
> $$u(x,t) = \frac{8L^2}{\pi^3}\sum_{\substack{n=1\\ n\ \text{odd}}}^{\infty}\frac{1}{n^3}\,\sin\frac{n\pi x}{L}\,e^{-k(n\pi/L)^2t} = \frac{8L^2}{\pi^3}\sum_{m=0}^\infty\frac{\sin\frac{(2m+1)\pi x}{L}}{(2m+1)^3}\,e^{-k(2m+1)^2\pi^2t/L^2}.$$

## Checks

- Initial data at $x = L/2$: $f(L/2) = L^2/4$ and $\frac{8L^2}{\pi^3}\sum_{m\ge0}\frac{(-1)^m}{(2m+1)^3} = \frac{8L^2}{\pi^3}\cdot\frac{\pi^3}{32} = \frac{L^2}{4}$ ✓ (using $\sum_{m\ge0}(-1)^m/(2m+1)^3 = \pi^3/32$). The coefficients decay like $n^{-3}$ because the odd extension of $f$ is continuous with continuous derivative (it has a jump only in $f''$ at the nodes), so the series converges uniformly and quickly.
- Symmetry: $f(x) = f(L - x)$, so only the modes symmetric about $L/2$ (odd $n$) appear ✓.
- Limit $t\to\infty$: $u\to 0$, the Dirichlet equilibrium of [[Problem - Ch7-P1 Equilibrium Temperature Distributions of a Rod]], Part 1.
- Dimensions: $[L^2] = [\text{m}^2]$ is the unit of $f = x(L-x)$ (a temperature scale $\text{K}\,\text{m}^{-2}$ times it, understood), and $k(n\pi/L)^2t$ is dimensionless since $[k] = [\text{m}^2\text{s}^{-1}]$ ✓.
