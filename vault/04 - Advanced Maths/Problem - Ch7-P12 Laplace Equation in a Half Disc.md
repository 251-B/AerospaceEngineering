---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 12"
difficulty: 2
id: "e12"
pill: "Laplace in a half disc"
tags:
  - solved-problem
  - laplace-equation
  - polar-coordinates
  - separation-of-variables
---

# Problem 7.12: Laplace Equation in a Half Disc

> Official exercise 12 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]. Next: [[Problem - Ch7-P13 Laplace Equation in a Quarter of a Ring]].

## Statement

We consider Laplace's equation in a half disc, in polar coordinates $(r,\theta)$:
$$\begin{cases}\Delta u = u_{rr} + \dfrac1ru_r + \dfrac1{r^2}u_{\theta\theta} = 0, & 0 < r < 1,\ 0 < \theta < \pi,\\ u(r,0) = u(r,\pi) = 0,\\ u(1,\theta) = f(\theta).\end{cases}$$
(i) Solve the problem by separation of variables, assuming that $u(r,\theta)$ is bounded as $r\to0$. Hint: for the radial part look for solutions of the form $R(r) = r^\alpha$.
(ii) Calculate the solution if $f(\theta) = \sin\theta + 2\sin2\theta$.

## (i) Separation of Variables

Put $u = R(r)\Theta(\theta)$: $R''\Theta + \frac1rR'\Theta + \frac1{r^2}R\Theta'' = 0$. Multiplying by $r^2/(R\Theta)$,
$$\frac{r^2R'' + rR'}{R} = -\frac{\Theta''}{\Theta} = \lambda\qquad(\lambda\ \text{constant}),$$
because the left side depends only on $r$ and the right side only on $\theta$. Hence
$$\Theta'' + \lambda\Theta = 0,\ \Theta(0) = \Theta(\pi) = 0;\qquad r^2R'' + rR' - \lambda R = 0.$$

**Angular problem.** $\lambda<0$ gives $\Theta = A\cosh\mu\theta + B\sinh\mu\theta$ and the two zeros force $A = B = 0$; $\lambda = 0$ gives $\Theta = A + B\theta$, again trivial. For $\lambda = \mu^2>0$, $\Theta = A\cos\mu\theta + B\sin\mu\theta$, $\Theta(0) = A = 0$, $\Theta(\pi) = B\sin\mu\pi = 0$, so $\mu = n$:
$$\lambda_n = n^2,\qquad\Theta_n = \sin n\theta,\ n = 1, 2, \dots$$

**Radial problem (Euler equation).** With $R = r^\alpha$: $R' = \alpha r^{\alpha-1}$, $R'' = \alpha(\alpha-1)r^{\alpha-2}$, so $r^2R'' + rR' - n^2R = [\alpha(\alpha-1) + \alpha - n^2]r^\alpha = (\alpha^2 - n^2)r^\alpha = 0$, i.e. $\alpha = \pm n$ and $R = c_1r^n + c_2r^{-n}$. Boundedness as $r\to0$ discards $r^{-n}$ ($n\ge1$ blows up), so $R_n = r^n$.

$$u(r,\theta) = \sum_{n=1}^\infty b_n\,r^n\sin n\theta.$$
At $r = 1$: $f(\theta) = \sum b_n\sin n\theta$, so by orthogonality of $\sin n\theta$ on $[0,\pi]$ ($\int_0^\pi\sin^2n\theta\,d\theta = \pi/2$):

> [!result] (i)
> $$u(r,\theta) = \sum_{n=1}^\infty b_n\,r^n\sin n\theta,\qquad b_n = \frac2\pi\int_0^\pi f(\theta)\sin n\theta\,d\theta.$$

## (ii) $f = \sin\theta + 2\sin2\theta$

Already a finite sine combination, so $b_1 = 1$, $b_2 = 2$ and $b_n = 0$ otherwise:

> [!result] (ii)
> $$u(r,\theta) = r\sin\theta + 2r^2\sin2\theta.$$
> In Cartesian coordinates $r\sin\theta = y$ and $r^2\sin2\theta = 2r^2\sin\theta\cos\theta = 2xy$, so $u = y + 4xy$.

## Checks

- $u = y + 4xy$ is harmonic: $u_{xx} = 0$, $u_{yy} = 0$ ✓.
- On $\theta = 0$ and $\theta = \pi$ (the segment $y = 0$) $u = 0$ ✓; at $r = 1$, $u = \sin\theta + 2\sin2\theta$ ✓; bounded at $r\to0$ ✓ ($u\to0$).
- The $r^{-n}$ solutions are harmonic away from the origin but singular there, which is why the boundedness hypothesis is needed for uniqueness.
