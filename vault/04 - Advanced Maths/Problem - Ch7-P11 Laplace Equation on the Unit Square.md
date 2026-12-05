---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 11"
difficulty: 2
id: "e11"
pill: "Laplace on a square"
tags:
  - solved-problem
  - laplace-equation
  - superposition
  - separation-of-variables
---

# Problem 7.11: Laplace Equation on the Unit Square

> Official exercise 11 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; each half is the problem of [[Problem - Ch7-P9 Laplace Equation on a Rectangle with Dirichlet Data]].

## Statement

Solve the PDE
$$\begin{cases}u_{xx} + u_{yy} = 0, & 0 < x, y < 1\\ u(x,0) = 0, & 0 < x < 1\\ u(0,y) = 0, & 0 < y < 1\\ u(x,1) = f(x), & 0 < x < 1\\ u(1,y) = g(y), & 0 < y < 1.\end{cases}$$
Find the solution when $f(x) = \sin(\pi x)$ and $g(y) = \sin(\pi y)\cos(\pi y)$. Hint: show first that you can write $u = v + w$, where $v$ and $w$ solve the same PDE but with only one non-zero boundary term.

## Superposition

Laplace's equation and the boundary conditions are linear. Let $v$ and $w$ solve $\Delta v = \Delta w = 0$ with
$$v(x,0) = v(0,y) = v(1,y) = 0,\ v(x,1) = f(x);\qquad w(x,0) = w(0,y) = w(x,1) = 0,\ w(1,y) = g(y).$$
Then $u = v + w$ satisfies $\Delta u = 0$ and on each side the boundary values add up: bottom $0 + 0$, left $0 + 0$, top $f + 0$, right $0 + g$. The corner values are compatible: $f(0) = 0$, $f(1) = \sin\pi = 0$, $g(0) = g(1) = 0$.

## Problem for $v$ (data on the top)

$v = X(x)Y(y)$ with $X'' + \lambda X = 0$, $X(0) = X(1) = 0$ gives $\lambda_n = n^2\pi^2$, $X_n = \sin n\pi x$; then $Y'' = n^2\pi^2Y$ with $Y(0) = 0$ gives $Y_n = \sinh n\pi y$:
$$v = \sum_{n\ge1}a_n\sin n\pi x\,\sinh n\pi y,\qquad v(x,1) = f \Rightarrow a_n\sinh n\pi = 2\int_0^1f(x)\sin n\pi x\,dx.$$
For $f = \sin\pi x$, orthogonality gives $a_1\sinh\pi = 1$ and $a_n = 0$ for $n\ge2$:
$$v(x,y) = \frac{\sin\pi x\,\sinh\pi y}{\sinh\pi}.$$

## Problem for $w$ (data on the right)

Interchanging the roles of $x$ and $y$: $Y'' + \lambda Y = 0$, $Y(0) = Y(1) = 0$ gives $Y_n = \sin n\pi y$, $X_n = \sinh n\pi x$ (with $X(0) = 0$):
$$w = \sum_{n\ge1}b_n\sinh n\pi x\,\sin n\pi y,\qquad b_n\sinh n\pi = 2\int_0^1g(y)\sin n\pi y\,dy.$$
Here $g(y) = \sin\pi y\cos\pi y = \tfrac12\sin2\pi y$ (double-angle formula), so $b_2\sinh2\pi = \frac12$ and the rest vanish:
$$w(x,y) = \frac{\sinh2\pi x\,\sin2\pi y}{2\sinh2\pi}.$$

> [!result] Solution
> $$u(x,y) = \frac{\sin\pi x\,\sinh\pi y}{\sinh\pi} + \frac{\sinh2\pi x\,\sin2\pi y}{2\sinh2\pi}.$$

## Checks

- $\Delta$: $\partial_{xx}(\sin\pi x\sinh\pi y) = -\pi^2(\cdot)$ and $\partial_{yy} = +\pi^2(\cdot)$, sum $0$; similarly $-4\pi^2 + 4\pi^2$ for the second term ✓.
- $u(x,0) = 0$ (both terms contain $\sinh0$ or $\sin0$) ✓; $u(0,y) = 0$ ($\sin0$ and $\sinh0$) ✓.
- $u(x,1) = \sin\pi x + \frac{\sinh 2\pi x\sin2\pi}{2\sinh2\pi} = \sin\pi x$ ✓ since $\sin2\pi = 0$; $u(1,y) = \frac{\sin\pi\sinh\pi y}{\sinh\pi} + \frac12\sin2\pi y = \frac12\sin 2\pi y = g(y)$ ✓.
- Maximum principle: $|u|\le\max(\max|f|,\max|g|) = 1$ ✓ (e.g. at $(1/2,1)$: $u = 1$).
