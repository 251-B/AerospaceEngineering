---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 10"
difficulty: 3
id: "e10"
pill: "Laplace, Neumann rectangle"
tags:
  - solved-problem
  - laplace-equation
  - neumann
  - compatibility-condition
  - separation-of-variables
---

# Problem 7.10: Laplace Equation on a Rectangle with Neumann Data

> Official exercise 10 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; compatibility and the free constant were announced in [[Problem - Ch7-P8 Uniqueness for Laplace and Poisson Problems via the Divergence Theorem]] (iv); Dirichlet version: [[Problem - Ch7-P9 Laplace Equation on a Rectangle with Dirichlet Data]].

## Statement

Consider Laplace's equation on the rectangle $\{0 < x < L,\ 0 < y < H\}$ with boundary conditions
$$\partial_xu(0,y) = \partial_yu(x,0) = \partial_xu(L,y) = 0,\qquad \partial_yu(x,H) = f(x).$$
(i) Obtain a so-called compatibility condition so that the problem may have a solution.
(ii) Solve the problem by separation of variables. Prove that the method provides a solution only under the compatibility condition derived in part (i).
(iii) The solution obtained in (ii) depends on an arbitrary constant. Fix it by considering the relation of the problem with that of heat conduction on a rectangle with initial condition $u(x,y,0) = g(x,y)$.

## (i) Compatibility Condition

Integrate $\Delta u = 0$ over the rectangle $\Omega$ and use the divergence theorem with $\mathbf F = \nabla u$:
$$0 = \int_\Omega\Delta u\,dA = \oint_{\partial\Omega}\nabla u\cdot\mathbf n\,ds.$$
On the left side $x = 0$ the outward normal is $-\mathbf e_x$ and $\nabla u\cdot\mathbf n = -u_x = 0$; on $x = L$ it is $u_x = 0$; on the bottom $y = 0$ it is $-u_y = 0$; only the top $y = H$ contributes, with $\mathbf n = +\mathbf e_y$ and $\nabla u\cdot\mathbf n = u_y = f(x)$.

> [!result] (i)
> $$\int_0^Lf(x)\,dx = 0.$$
> Physically, in steady state the net heat flux through the boundary must vanish (a body cannot be in equilibrium while being heated on average).

## (ii) Separation of Variables

With $u = X(x)Y(y)$: $\dfrac{X''}{X} = -\dfrac{Y''}{Y} = -\lambda$, so
$$X'' + \lambda X = 0,\ X'(0) = X'(L) = 0;\qquad Y'' - \lambda Y = 0,\ Y'(0) = 0.$$
The three homogeneous conditions give $X'(0) = X'(L) = 0$ (the $x$-sides) and $Y'(0) = 0$ (the bottom); the top carries the data.

As in Exercise 6, the eigenpairs of the $X$-problem are $\lambda_0 = 0$ with $X_0 = 1$ and $\lambda_n = (n\pi/L)^2$ with $X_n = \cos\frac{n\pi x}{L}$, $n\ge1$.

- $n = 0$: $Y'' = 0$, $Y = A + By$, $Y'(0) = B = 0$, so $Y_0 = 1$.
- $n\ge1$: $Y'' = \mu_n^2Y$, $\mu_n = n\pi/L$, $Y = A\cosh\mu_ny + B\sinh\mu_ny$, $Y'(0) = \mu_nB = 0$, so $Y_n = \cosh\frac{n\pi y}{L}$.

$$u(x,y) = A_0 + \sum_{n=1}^\infty A_n\cos\frac{n\pi x}{L}\cosh\frac{n\pi y}{L}.$$
Impose $u_y(x,H) = f(x)$. Differentiating term by term, the constant $A_0$ disappears:
$$f(x) = \sum_{n=1}^\infty A_n\frac{n\pi}{L}\sinh\frac{n\pi H}{L}\cos\frac{n\pi x}{L}.$$
The right side is a cosine series **without constant term**. The cosine series of $f$ on $[0,L]$ is $f = \frac{c_0}{2}+\sum c_n\cos\frac{n\pi x}L$ with $c_0 = \frac2L\int_0^Lf\,dx$; matching requires $c_0 = 0$, that is, $\int_0^Lf\,dx = 0$: the method works if and only if the compatibility condition of (i) holds. Under it,
$$A_n\frac{n\pi}{L}\sinh\frac{n\pi H}{L} = \frac2L\int_0^Lf(x)\cos\frac{n\pi x}{L}\,dx.$$

> [!result] Solution (under $\int_0^Lf = 0$)
> $$u(x,y) = A_0 + \sum_{n=1}^{\infty}\frac{2}{n\pi\,\sinh(n\pi H/L)}\left[\int_0^Lf(s)\cos\frac{n\pi s}{L}\,ds\right]\cos\frac{n\pi x}{L}\,\cosh\frac{n\pi y}{L},\qquad A_0\ \text{arbitrary}.$$

## (iii) Fixing the Constant

Laplace's equation is the steady state of the heat equation $u_t = \Delta u$ in the rectangle with the same boundary conditions: insulated sides and bottom and a prescribed flux $f$ through the top. Integrate the heat equation over the rectangle:
$$\frac{d}{dt}\int_\Omega u\,dA = \int_\Omega\Delta u\,dA = \oint\partial_nu\,ds = \int_0^Lf\,dx = 0$$
by the compatibility condition: the total heat is conserved, so for every $t$, $\int_\Omega u\,dA = \int_\Omega g\,dA$. As $t\to\infty$ the temperature tends to the steady state (the Laplace solution), which must therefore have the same total heat $\int_\Omega u\,dA = \int_\Omega g\,dA$. In the series, every term with $n\ge1$ integrates to zero over $x\in[0,L]$ ($\int_0^L\cos\frac{n\pi x}L\,dx = 0$), so only $A_0$ contributes: $A_0LH = \int_\Omega g\,dA$.

> [!result] (iii)
> $$A_0 = \frac{1}{LH}\int_0^H\!\!\int_0^Lg(x,y)\,dx\,dy,$$
> the mean of the initial temperature. Without that extra information, $u$ is only determined up to an additive constant, as predicted by Exercise 8 (iv).

## Checks

- Boundary: $u_x = -\sum A_n\frac{n\pi}L\sin\frac{n\pi x}L\cosh(\cdot)$ vanishes at $x = 0, L$ ✓; $u_y = \sum A_n\frac{n\pi}L\cos\frac{n\pi x}L\sinh\frac{n\pi y}L$ vanishes at $y = 0$ ✓.
- Example $f(x) = \cos\frac{\pi x}{L}$ ($\int f = 0$ ✓): $A_1 = \dfrac{1}{\frac\pi L\sinh\frac{\pi H}{L}}$ and $u = A_0 + \dfrac{L}{\pi\sinh(\pi H/L)}\cos\frac{\pi x}L\cosh\frac{\pi y}L$.
- Counter-example: $f\equiv1$ (so $\int f = L\neq0$): any solution would need $\Delta u = 0$ with net flux $L\ne0$ entering, impossible by (i); the series fails because the constant term of $f$ cannot be matched.
