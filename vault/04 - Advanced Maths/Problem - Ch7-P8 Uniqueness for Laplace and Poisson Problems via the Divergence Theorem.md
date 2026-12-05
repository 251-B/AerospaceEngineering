---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 8"
difficulty: 2
id: "e8"
pill: "Uniqueness via divergence"
tags:
  - solved-problem
  - laplace-equation
  - uniqueness
  - divergence-theorem
  - robin-boundary-condition
---

# Problem 7.8: Uniqueness for Laplace and Poisson Problems via the Divergence Theorem

> Official exercise 8 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method and notation: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; the one-dimensional versions are [[Problem - Ch7-P3 Uniqueness for the Dirichlet Heat Problem by the Energy Method]] and [[Problem - Ch7-P4 Uniqueness for the Neumann Heat Problem]].

## Statement

Let $\Omega\subset\mathbb{R}^d$, $d\ge1$ be a regular bounded domain.

(i) Use the divergence theorem to rewrite $\displaystyle\int_\Omega u\,\Delta u$, where $u\in C^2(\Omega)$. Hint: from Calculus II, $\operatorname{div}(u\nabla u) = u\,\Delta u + \nabla u\cdot\nabla u$.

(ii) Using part (i), show that $u = 0$ is the unique solution of the homogeneous Dirichlet problem $\begin{cases}\Delta u = 0 & \text{in }\Omega\\ u = 0 & \text{in }\partial\Omega.\end{cases}$

(iii) Using linearity, show that there is uniqueness of solutions for the inhomogeneous Dirichlet problem $\begin{cases}\Delta u = f & \text{in }\Omega\\ u = g & \text{in }\partial\Omega.\end{cases}$

(iv) Adapt the previous parts to prove uniqueness, if possible, for the inhomogeneous Neumann problem $\begin{cases}\Delta u = f & \text{in }\Omega\\ \nabla u\cdot\mathbf n = g & \text{in }\partial\Omega.\end{cases}$

(v) Same question for the case of mixed or Robin boundary condition $\nabla u\cdot\mathbf n + hu = 0$ on $\partial\Omega$. Prove that uniqueness holds if $h > 0$, which corresponds to Newton's law of cooling.

## Hypotheses

$\Omega$ is bounded and has a piecewise $C^1$ boundary with outward unit normal $\mathbf n$ (so the divergence theorem applies), **connected** (a connected domain is needed for the statement "$\nabla w = 0\Rightarrow w$ constant"), and the solutions are classical: $u\in C^2(\Omega)\cap C^1(\overline\Omega)$.

## (i) Green's First Identity

Apply the divergence theorem $\int_\Omega\operatorname{div}\mathbf F\,dV = \int_{\partial\Omega}\mathbf F\cdot\mathbf n\,dS$ to $\mathbf F = u\nabla u$. By the product rule given in the hint, $\operatorname{div}(u\nabla u) = u\,\Delta u + |\nabla u|^2$. Therefore
$$\int_\Omega u\,\Delta u\,dV + \int_\Omega|\nabla u|^2\,dV = \int_{\partial\Omega}u\,\nabla u\cdot\mathbf n\,dS,$$

> [!result] (i)
> $$\int_\Omega u\,\Delta u\,dV = \int_{\partial\Omega}u\,\frac{\partial u}{\partial n}\,dS - \int_\Omega|\nabla u|^2\,dV.$$
> For $d = 1$, $\Omega = (a,b)$, this is the integration by parts $\int_a^bu\,u''\,dx = [u\,u']_a^b - \int_a^b(u')^2dx$ used in Exercises 3 and 4.

## (ii) Homogeneous Dirichlet Problem

If $\Delta u = 0$ in $\Omega$ and $u = 0$ on $\partial\Omega$, the left side of (i) is $0$ and the boundary integral is $\int_{\partial\Omega}0\cdot\partial_nu\,dS = 0$. Hence $\int_\Omega|\nabla u|^2\,dV = 0$. The integrand is continuous and non-negative, so $|\nabla u|^2\equiv0$, that is, $\nabla u\equiv0$ in $\Omega$. A function with zero gradient on a connected open set is constant; $u$ is continuous up to the boundary where it vanishes, so the constant is $0$.

> [!result] (ii)
> $u\equiv0$ is the only solution of the homogeneous Dirichlet problem.

## (iii) Inhomogeneous Dirichlet Problem

Let $u_1, u_2$ solve $\Delta u = f$ in $\Omega$, $u = g$ on $\partial\Omega$. The difference $w = u_1 - u_2$ satisfies, by linearity of $\Delta$, $\Delta w = f - f = 0$ in $\Omega$ and $w = g - g = 0$ on $\partial\Omega$. By (ii), $w\equiv0$.

> [!result] (iii)
> $u_1\equiv u_2$: the Dirichlet problem for Poisson's equation has at most one solution.

## (iv) Neumann Problem: Uniqueness Up to a Constant, plus a Compatibility Condition

Let $u_1, u_2$ solve $\Delta u = f$, $\partial_nu = g$. The difference $w = u_1 - u_2$ solves $\Delta w = 0$ in $\Omega$, $\partial_nw = 0$ on $\partial\Omega$. Now (i) gives $\int_\Omega|\nabla w|^2dV = \int_{\partial\Omega}w\,\partial_nw\,dS - \int_\Omega w\Delta w\,dV = 0 - 0 = 0$, so $\nabla w\equiv0$ and $w\equiv C$ is constant. The constant is **not** forced to be zero: any constant has zero gradient and zero Laplacian.

> [!result] (iv)
> Uniqueness holds **only up to an additive constant**: if $u$ is a solution, so is $u + C$ for every $C\in\mathbb{R}$. Uniqueness is recovered by prescribing one more piece of information, for instance $u(\mathbf x_0) = 0$ at a point or $\int_\Omega u\,dV = 0$.
> Moreover, a solution can exist only if the data satisfy the **compatibility condition** $\int_\Omega f\,dV = \int_{\partial\Omega}g\,dS$ (divergence theorem with $\mathbf F = \nabla u$: $\int_\Omega\Delta u\,dV = \int_{\partial\Omega}\partial_nu\,dS$).

This is why the Neumann problem for the heat equation (Exercise 4) is unique, while the steady-state Neumann problem is not: see Exercises 9 and 10.

## (v) Robin Condition

Let $u_1, u_2$ solve $\Delta u = f$ with $\partial_nu + hu = g$ (the statement writes $g = 0$; the same works for any $g$). The difference $w$ satisfies $\Delta w = 0$ in $\Omega$ and $\partial_nw + hw = 0$, i.e. $\partial_nw = -hw$, on $\partial\Omega$. By (i),
$$0 = \int_\Omega w\,\Delta w\,dV = \int_{\partial\Omega}w\,\partial_nw\,dS - \int_\Omega|\nabla w|^2dV = -h\int_{\partial\Omega}w^2\,dS - \int_\Omega|\nabla w|^2dV,$$
so that
$$\int_\Omega|\nabla w|^2\,dV + h\int_{\partial\Omega}w^2\,dS = 0.$$
If $h > 0$ both terms are non-negative, hence both vanish: $\nabla w\equiv0$ gives $w\equiv C$, and $h\int_{\partial\Omega}C^2\,dS = hC^2|\partial\Omega| = 0$ gives $C = 0$.

> [!result] (v)
> For $h > 0$ the Robin problem has a unique solution: $w\equiv0$. Physically $\partial_nu = -hu$ says that the outward heat flux is proportional to the temperature excess over the environment (Newton's law of cooling), which removes the free constant of the Neumann problem.

> [!warning] The sign of $h$ matters
> For $h < 0$ uniqueness can fail. Take $d = 1$, $\Omega = (0,L)$, $h = -2/L$ and $w(x) = 1 - 2x/L$. Then $w'' = 0$; at $x = L$ (outward normal $+$) $w' + hw = -\frac2L - \frac2L(1 - 2) = -\frac2L + \frac2L = 0$; at $x = 0$ (outward normal $-$) $-w' + hw = \frac2L - \frac2L = 0$. So $w\not\equiv0$ solves the homogeneous problem: the identity above only shows $\int|\nabla w|^2 = |h|\int_{\partial\Omega}w^2$, which has non-trivial solutions. For $h = 0$ it reduces to the Neumann case (iv).

## Checks

- The three cases are summarised by $\int_\Omega|\nabla w|^2dV = \int_{\partial\Omega}w\,\partial_nw\,dS$ with $w\Delta w = 0$: the boundary term vanishes (Dirichlet, Neumann) or has a sign (Robin, $h>0$).
- One-dimensional check of (v) with $h > 0$: $w'' = 0$ gives $w = A + Bx$; $\partial_nw + hw = 0$ at both ends gives $-B + hA = 0$ and $B + h(A + BL) = 0$; adding, $2hA + hBL = 0$, with $B = hA$: $hA(2 + hL) = 0$. For $h > 0$ the bracket is positive, so $A = B = 0$ ✓.
