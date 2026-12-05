---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 9"
difficulty: 2
id: "e9"
pill: "Laplace, Dirichlet rectangle"
tags:
  - solved-problem
  - laplace-equation
  - separation-of-variables
  - dirichlet
---

# Problem 7.9: Laplace Equation on a Rectangle with Dirichlet Data

> Official exercise 9 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; uniqueness from [[Problem - Ch7-P8 Uniqueness for Laplace and Poisson Problems via the Divergence Theorem]]; the Neumann counterpart (where the compatibility condition does appear) is [[Problem - Ch7-P10 Laplace Equation on a Rectangle with Neumann Data]].

## Statement

Consider Laplace's equation on the rectangle $\{0 < x < L,\ 0 < y < H\}$ with boundary conditions
$$u(x,0) = u(x,H) = u(L,y) = 0,\qquad u(0,y) = g(y).$$
(i) Obtain a so-called compatibility condition so that the problem may have a solution.
(ii) Solve the problem by separation of variables. Prove that the method provides a solution only under the compatibility condition derived in part (i).
(iii) The solution obtained in (ii) depends on an arbitrary constant. Fix it by considering the relation of the problem with that of heat conduction on a rectangle with initial condition $u(x,y,0) = g(x,y)$.

> [!warning] Reading of the statement
> Parts (i) to (iii) are the template of the Neumann problem (Exercise 10), but the boundary conditions printed here are all of **Dirichlet** type ($u$ itself is prescribed on the four sides). For Dirichlet data there is **no** solvability condition and **no** arbitrary constant, as the work below shows; the answers to (i) and (iii) are therefore "none" and "unique". The only compatibility that remains is continuity at the corners, $g(0) = g(H) = 0$, which is needed for a solution continuous up to the boundary. We keep the order (i), (ii), (iii) of the sheet.

## (i) Compatibility

For a Neumann problem the divergence theorem forces $\int_{\partial\Omega}\partial_nu\,dS = \int_\Omega\Delta u\,dV = 0$. Here the boundary data are values of $u$, not fluxes, so the divergence theorem imposes nothing on $g$. By [[Problem - Ch7-P8 Uniqueness for Laplace and Poisson Problems via the Divergence Theorem]] (ii) and (iii) the Dirichlet problem has at most one solution. The only requirement is continuity at the corners $(0,0)$ and $(0,H)$, where the side $x = 0$ meets sides on which $u = 0$: $g(0) = g(H) = 0$.

## (ii) Separation of Variables

Let $u = X(x)Y(y)$: $X''Y + XY'' = 0$, so $\dfrac{Y''}{Y} = -\dfrac{X''}{X} = -\lambda$, giving
$$Y'' + \lambda Y = 0,\ Y(0) = Y(H) = 0;\qquad X'' - \lambda X = 0,\ X(L) = 0.$$
The conditions on $Y$ come from the homogeneous sides $y = 0, H$; the homogeneous side $x = L$ gives the condition on $X$. The side $x = 0$ carries the data and is used last.

**Eigenvalue problem for $Y$** (it has two homogeneous conditions, so it is the Sturm-Liouville problem): as in Exercise 5, $\lambda\le0$ gives only $Y = 0$ and $\lambda>0$ gives
$$\lambda_n = \left(\frac{n\pi}{H}\right)^2,\qquad Y_n(y) = \sin\frac{n\pi y}{H},\quad n = 1, 2, \dots$$

**Equation for $X$:** $X'' = \lambda_nX$ with $X(L) = 0$. The general solution is $A\cosh\mu_nx + B\sinh\mu_nx$ with $\mu_n = n\pi/H$; imposing $X(L) = 0$ it is a multiple of $\sinh\big(\mu_n(L - x)\big)$ (check: $\frac{d^2}{dx^2}\sinh\mu(L - x) = \mu^2\sinh\mu(L-x)$ and it vanishes at $x = L$). Hence
$$u(x,y) = \sum_{n=1}^\infty a_n\,\sinh\frac{n\pi(L - x)}{H}\,\sin\frac{n\pi y}{H}.$$
At $x = 0$: $g(y) = \sum_n a_n\sinh\frac{n\pi L}{H}\sin\frac{n\pi y}{H}$, a Fourier sine series on $[0,H]$, so by orthogonality $a_n\sinh\frac{n\pi L}{H} = \frac2H\int_0^Hg(y)\sin\frac{n\pi y}{H}\,dy$.

> [!result] Solution
> $$u(x,y) = \sum_{n=1}^{\infty}\frac{b_n}{\sinh(n\pi L/H)}\,\sinh\frac{n\pi(L-x)}{H}\,\sin\frac{n\pi y}{H},\qquad b_n = \frac2H\int_0^Hg(y)\sin\frac{n\pi y}{H}\,dy.$$
> The method gives a solution for every admissible $g$ with no condition: the solvability condition of the sheet is empty for Dirichlet data. Each term is harmonic and satisfies the three homogeneous conditions, and $\sinh\frac{n\pi(L-x)}{H}/\sinh\frac{n\pi L}{H}\le e^{-n\pi x/H}$ decays with $n$ for $x>0$, so the series is smooth in the interior.

## (iii) The Arbitrary Constant

Searching for the term with $\lambda = 0$: $Y'' = 0$, $Y(0) = Y(H) = 0$ gives $Y\equiv0$, so there is no constant term $a_0$ in the Dirichlet problem (in the Neumann problem the zero eigenvalue survives and creates the free constant). Physically, $u$ is the steady state of $u_t = \Delta u$ with fixed boundary temperatures: the heat that enters or leaves through the boundary fixes the final temperature, and there is only one steady state, whatever the initial temperature $u(x,y,0)$. This agrees with the uniqueness theorem of Exercise 8.

> [!result] (iii)
> Nothing to fix: the solution above is **the** solution, with no free constant.

## Checks

- Boundary: $u(x,0) = u(x,H) = 0$ since $\sin(0) = \sin(n\pi) = 0$; $u(L,y) = 0$ since $\sinh0 = 0$; $u(0,y) = \sum b_n\sin\frac{n\pi y}H = g$ ✓.
- Harmonic: $\partial_{xx}\sinh\mu(L-x)\sin\mu y = \mu^2(\cdot)$ and $\partial_{yy} = -\mu^2(\cdot)$ ✓.
- Test with $g = \sin(\pi y/H)$: $b_1 = 1$, $u = \dfrac{\sinh\frac{\pi(L-x)}{H}}{\sinh\frac{\pi L}{H}}\sin\frac{\pi y}{H}$. Maximum principle: $|u|\le\max|g|$ ✓.
