---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 7"
difficulty: 2
id: "e7"
pill: "Heat in a ring"
tags:
  - solved-problem
  - heat-equation
  - periodic-boundary-conditions
  - separation-of-variables
---

# Problem 7.7: Heat Equation in a Thin Circular Ring

> Official exercise 7 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method and notation: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]] (periodic eigenvalue problem and Fourier series on $[-L, L]$).

## Statement

Solve by separation of variables the 1D heat equation in a thin circular ring of length $2L$:
$$\begin{cases} u_t = k\,u_{xx}, & 0 < x < L\\ u(-L,t) = u(L,t), & t > 0\\ u_x(-L,t) = u_x(L,t), & t > 0\\ u(x,0) = f(x), & 0 < x < L.\end{cases}$$
Calculate the solution if the initial temperature is $u(x,0) = f(x) = \sin\left(\dfrac{\pi x}{L}\right) - \cos\left(\dfrac{2\pi x}{L}\right)$.

> [!warning] Note on the statement
> The ring has length $2L$ and the boundary conditions are written at $x = \pm L$, so the heat equation and the initial datum live on $-L < x < L$. The printed range $0 < x < L$ is a slip (it would make the two conditions at $x = -L$ meaningless). We solve on $-L < x < L$; for the given $f$ the formula is valid on the whole ring, hence in particular on $0 < x < L$.

## Classification and Method

Linear parabolic problem with **periodic** boundary conditions: the temperature and its derivative are continuous around the ring (the points $x = -L$ and $x = L$ are the same point). Separation of variables gives a periodic eigenvalue problem whose eigenfunctions are the full trigonometric system.

## Separation of Variables

With $u = X(x)T(t)$: $T' + k\lambda T = 0$, $X'' + \lambda X = 0$, $X(-L) = X(L)$, $X'(-L) = X'(L)$.

- $\lambda = 0$: $X = A + Bx$; $X(-L) = X(L)$ gives $A - BL = A + BL$, so $B = 0$; then $X' = 0$ satisfies the derivative condition. $X_0 = 1$ is an eigenfunction.
- $\lambda = -\mu^2 < 0$: $X = Ae^{\mu x} + Be^{-\mu x}$. $X(L) - X(-L) = A(e^{\mu L} - e^{-\mu L}) + B(e^{-\mu L} - e^{\mu L}) = 2(A - B)\sinh\mu L = 0$, so $A = B$. $X'(L) - X'(-L) = \mu A(e^{\mu L} - e^{-\mu L}) - \mu B(e^{-\mu L} - e^{\mu L}) = 2\mu(A + B)\sinh\mu L = 0$, so $A = -B$. Both give $A = B = 0$ since $\sinh\mu L\neq0$. Trivial.
- $\lambda = \mu^2 > 0$: $X = A\cos\mu x + B\sin\mu x$, $X' = \mu(-A\sin\mu x + B\cos\mu x)$. Using parity ($\cos$ even, $\sin$ odd): $X(L) - X(-L) = 2B\sin\mu L = 0$ and $X'(L) - X'(-L) = -2\mu A\sin\mu L = 0$. Non-trivial solutions require $\sin\mu L = 0$, i.e. $\mu = n\pi/L$, and then **both** $A$ and $B$ are free.

> [!result] Eigenpairs
> $$\lambda_0 = 0:\ 1;\qquad \lambda_n = \left(\frac{n\pi}{L}\right)^2:\ \cos\frac{n\pi x}{L},\ \sin\frac{n\pi x}{L}\ (n\ge1),\qquad T_n = e^{-k\lambda_nt}.$$
> Each positive eigenvalue has multiplicity two, in contrast to the Dirichlet and Neumann problems where it is simple.

Superposition and Fourier coefficients on $[-L,L]$ (orthogonality of the trigonometric system there):
$$u(x,t) = a_0 + \sum_{n=1}^\infty\Big(a_n\cos\frac{n\pi x}{L} + b_n\sin\frac{n\pi x}{L}\Big)e^{-k(n\pi/L)^2t},\quad a_0 = \frac1{2L}\int_{-L}^Lf,\ a_n = \frac1L\int_{-L}^Lf\cos\frac{n\pi x}{L},\ b_n = \frac1L\int_{-L}^Lf\sin\frac{n\pi x}{L}.$$

## The Given Initial Temperature

$f(x) = \sin\frac{\pi x}{L} - \cos\frac{2\pi x}{L}$ is already a combination of the basis functions: $\sin(\pi x/L)$ is the $n = 1$ sine and $\cos(2\pi x/L)$ the $n = 2$ cosine. By orthogonality of the trigonometric system, $b_1 = 1$, $a_2 = -1$ and every other coefficient (including $a_0$) is zero. For instance $a_0 = \frac1{2L}\int_{-L}^L\big(\sin\frac{\pi x}L - \cos\frac{2\pi x}L\big)dx = \frac1{2L}\big[-\frac L\pi\cos\frac{\pi x}{L} - \frac{L}{2\pi}\sin\frac{2\pi x}{L}\big]_{-L}^{L} = 0$ (Barrow: $\cos\pi = \cos(-\pi)$, $\sin 2\pi = \sin(-2\pi) = 0$).

> [!result] Solution
> $$u(x,t) = e^{-k\pi^2t/L^2}\sin\frac{\pi x}{L} - e^{-4k\pi^2t/L^2}\cos\frac{2\pi x}{L}.$$

## Checks

- Initial data: $u(x,0) = f(x)$ ✓. Periodicity: $\sin$ and $\cos$ of $n\pi x/L$ take equal values and equal derivatives at $x = \pm L$ ✓ (for $n = 1$: $\sin(\pm\pi) = 0$ and $\frac{d}{dx}\sin\frac{\pi x}{L} = \frac\pi L\cos\frac{\pi x}{L}$ equals $-\frac\pi L$ at both ends).
- PDE: for the first term $u_t = -k\frac{\pi^2}{L^2}u$ and $u_{xx} = -\frac{\pi^2}{L^2}u$, so $u_t = ku_{xx}$ ✓; for the second, $u_t = -k\frac{4\pi^2}{L^2}(\cdot)$ and $u_{xx} = -\frac{4\pi^2}{L^2}(\cdot)$ ✓.
- Limit $t\to\infty$: $u\to a_0 = 0$, the mean temperature of the initial datum around the ring. A ring has no boundary, so there is no heat exchange and the mean temperature $a_0$ is conserved: $\frac{d}{dt}\int_{-L}^Lu\,dx = k[u_x]_{-L}^{L} = 0$ by the second periodic condition.
