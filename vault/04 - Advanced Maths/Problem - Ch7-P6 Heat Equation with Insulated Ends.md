---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 6"
difficulty: 2
id: "e6"
pill: "Neumann heat series"
tags:
  - solved-problem
  - heat-equation
  - separation-of-variables
  - fourier-cosine-series
---

# Problem 7.6: Heat Equation with Insulated Ends

> Official exercise 6 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method and notation: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; compare [[Problem - Ch7-P5 Heat Equation with Zero Temperature at the Ends]].

## Statement

Solve by separation of variables the 1D heat equation with homogeneous open boundary conditions:
$$\begin{cases} u_t = k\,u_{xx}, & 0 < x < L\\ u_x(0,t) = u_x(L,t) = 0, & t > 0\\ u(x,0) = f(x), & 0 < x < L.\end{cases}$$
Calculate the solution if the initial temperature is $u(x,0) = f(x) = x(L - x)$.

## Classification and Method

Linear parabolic problem with homogeneous Neumann conditions (insulated ends). Separation of variables gives a cosine eigenbasis that includes the constant function ($\lambda = 0$).

## Separation of Variables

With $u = X(x)T(t)$: $T' + k\lambda T = 0$ and $X'' + \lambda X = 0$, $X'(0) = X'(L) = 0$ (the conditions $u_x(0,t) = X'(0)T(t) = 0$ and $u_x(L,t) = X'(L)T(t) = 0$).

- $\lambda < 0$, $\lambda = -\mu^2$: $X = A\cosh\mu x + B\sinh\mu x$, $X' = \mu(A\sinh\mu x + B\cosh\mu x)$; $X'(0) = \mu B = 0$ gives $B = 0$; $X'(L) = \mu A\sinh\mu L = 0$ with $\sinh\mu L > 0$ gives $A = 0$. Trivial.
- $\lambda = 0$: $X = A + Bx$, $X' = B$; both conditions give $B = 0$, and $A$ is free. So $X_0 = 1$ **is** an eigenfunction (unlike the Dirichlet case).
- $\lambda = \mu^2 > 0$: $X = A\cos\mu x + B\sin\mu x$, $X' = \mu(-A\sin\mu x + B\cos\mu x)$; $X'(0) = \mu B = 0$ gives $B = 0$; $X'(L) = -\mu A\sin\mu L = 0$ with $A\ne0$ requires $\mu L = n\pi$.

> [!result] Eigenpairs
> $$\lambda_0 = 0,\ X_0 = 1;\qquad \lambda_n = \left(\frac{n\pi}{L}\right)^2,\ X_n = \cos\frac{n\pi x}{L},\ n = 1, 2, 3, \dots;\qquad T_n = e^{-k\lambda_nt}.$$

Superposition: $u(x,t) = A_0 + \displaystyle\sum_{n=1}^\infty A_n\cos\frac{n\pi x}{L}\,e^{-k(n\pi/L)^2t}$. At $t = 0$ this is the cosine series of $f$. Orthogonality on $[0,L]$: $\int_0^L\cos\frac{n\pi x}{L}\cos\frac{m\pi x}{L}dx = \frac L2\delta_{nm}$ for $n,m\ge1$, $\int_0^L\cos\frac{n\pi x}{L}dx = 0$ for $n\ge1$, and $\int_0^L1\,dx = L$. Therefore
$$A_0 = \frac1L\int_0^Lf\,dx,\qquad A_n = \frac2L\int_0^Lf(x)\cos\frac{n\pi x}{L}\,dx\quad(n\ge1).$$

## Coefficients for $f = x(L - x)$

**Mean value.** $A_0 = \dfrac1L\displaystyle\int_0^L(Lx - x^2)\,dx = \dfrac1L\left[\dfrac{Lx^2}{2} - \dfrac{x^3}{3}\right]_0^L = \dfrac1L\left(\dfrac{L^3}{2} - \dfrac{L^3}{3}\right) = \dfrac{L^2}{6}$.

**Cosine coefficients.** With $x = L\xi$, $A_n = 2L^2\displaystyle\int_0^1\xi(1-\xi)\cos n\pi\xi\,d\xi$. By parts (here $a = n\pi$):

- $\displaystyle\int_0^1\xi\cos a\xi\,d\xi = \Big[\frac{\xi\sin a\xi}{a}\Big]_0^1 - \frac1a\int_0^1\sin a\xi\,d\xi = 0 + \frac{1}{a^2}\Big[\cos a\xi\Big]_0^1 = \frac{(-1)^n - 1}{(n\pi)^2}$.
- $\displaystyle\int_0^1\xi^2\cos a\xi\,d\xi = \Big[\frac{\xi^2\sin a\xi}{a}\Big]_0^1 - \frac2a\int_0^1\xi\sin a\xi\,d\xi = -\frac{2}{n\pi}\cdot\frac{(-1)^{n+1}}{n\pi} = \frac{2(-1)^n}{(n\pi)^2}$.

Hence $\displaystyle\int_0^1\xi(1-\xi)\cos n\pi\xi\,d\xi = \frac{(-1)^n - 1 - 2(-1)^n}{(n\pi)^2} = -\frac{1 + (-1)^n}{(n\pi)^2}$, and
$$A_n = -\frac{2L^2\big(1 + (-1)^n\big)}{(n\pi)^2} = \begin{cases}0, & n\ \text{odd},\\[2pt] -\dfrac{4L^2}{(n\pi)^2}, & n\ \text{even}.\end{cases}$$
Writing $n = 2m$: $A_{2m} = -\dfrac{4L^2}{4m^2\pi^2} = -\dfrac{L^2}{m^2\pi^2}$.

> [!result] Solution
> $$u(x,t) = \frac{L^2}{6} - \frac{L^2}{\pi^2}\sum_{m=1}^{\infty}\frac{1}{m^2}\cos\frac{2m\pi x}{L}\,e^{-4k m^2\pi^2t/L^2}.$$

## Checks and Physical Meaning

- $t = 0$, $x = 0$: $\frac{L^2}{6} - \frac{L^2}{\pi^2}\sum_{m\ge1}\frac1{m^2} = \frac{L^2}{6} - \frac{L^2}{\pi^2}\cdot\frac{\pi^2}{6} = 0 = f(0)$ ✓. At $x = L/2$: $\frac{L^2}{6} - \frac{L^2}{\pi^2}\sum\frac{(-1)^m}{m^2} = \frac{L^2}{6} + \frac{L^2}{\pi^2}\cdot\frac{\pi^2}{12} = \frac{L^2}{4} = f(L/2)$ ✓ (using $\sum(-1)^m/m^2 = -\pi^2/12$).
- Limit $t\to\infty$: $u\to L^2/6$, which is the mean $\frac1L\int_0^Lf\,dx$, as predicted by energy conservation ([[Problem - Ch7-P2 Conservation of Thermal Energy in an Insulated Rod]]) and by the equilibrium of [[Problem - Ch7-P1 Equilibrium Temperature Distributions of a Rod]], Part 4. Consistency: $\int_0^Lu\,dx = L^3/6$ for every $t$, since each cosine integrates to zero.
- Only even $n$ appear because $f(x) = f(L - x)$ is symmetric about $L/2$, and $\cos(n\pi x/L)$ with odd $n$ is antisymmetric about $L/2$.
- Boundary conditions: $u_x = \sum\ldots\sin(\cdot)$ vanishes at $x = 0, L$ ✓.
