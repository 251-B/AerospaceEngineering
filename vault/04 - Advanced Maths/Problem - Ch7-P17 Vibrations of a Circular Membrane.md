---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 17"
difficulty: 3
id: "e17"
pill: "Circular membrane (Bessel)"
tags:
  - solved-problem
  - wave-equation
  - bessel-functions
  - polar-coordinates
  - separation-of-variables
---

# Problem 7.17: Vibrations of a Circular Membrane

> Official exercise 17 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]] (singular Sturm-Liouville problem, Bessel functions); rectangular analogue: [[Problem - Ch7-P16 Vibrations of a Rectangular Membrane]].

## Statement

Solve the problem for the vibrations of a circular membrane of radius $R$ with clamped boundary,
$$\begin{cases}\partial_t^2u = c^2\Delta u, & 0 < r < R,\ -\pi < \theta < \pi,\ t > 0\\ u(R,\theta,t) = 0, & t > 0\\ u(r,\theta,0) = f(r,\theta), & 0 < r < R,\ -\pi < \theta < \pi\\ \partial_tu(r,\theta,0) = g(r,\theta), & 0 < r < R,\ -\pi < \theta < \pi.\end{cases}$$

## Separation of Variables

In polar coordinates $\Delta u = u_{rr} + \frac1ru_r + \frac1{r^2}u_{\theta\theta}$. Put $u = \rho(r)\Theta(\theta)T(t)$ (the letter $\rho$ avoids a clash with the radius $R$):
$$\frac{T''}{c^2T} = \frac{\rho'' + \rho'/r}{\rho} + \frac{\Theta''}{r^2\Theta} = -\lambda.$$

**Angular problem.** $\Theta$ must be $2\pi$-periodic in $\theta$ (the point $(r,\theta)$ and $(r,\theta + 2\pi)$ coincide), together with $\Theta'$: $\Theta'' + \kappa\Theta = 0$, $\Theta(-\pi) = \Theta(\pi)$, $\Theta'(-\pi) = \Theta'(\pi)$. As in Exercise 7, $\kappa_m = m^2$ with $\Theta = \cos m\theta,\ \sin m\theta$ ($m\ge1$), and $\kappa_0 = 0$ with $\Theta = 1$.

**Radial problem.** Multiplying by $r^2$ and using $\Theta''/\Theta = -m^2$: $r^2\rho'' + r\rho' + (\lambda r^2 - m^2)\rho = 0$. For $\lambda>0$, with $s = \sqrt\lambda\,r$ it becomes the Bessel equation of order $m$, whose only solution bounded at $r = 0$ is $J_m(\sqrt\lambda\,r)$ (the second solution $Y_m$ is unbounded, which is excluded because the membrane has finite displacement at the centre). The clamped boundary $\rho(R) = 0$ requires $J_m(\sqrt\lambda\,R) = 0$, i.e. $\sqrt\lambda R = j_{m,k}$, the $k$-th positive zero of $J_m$. (For $\lambda\le0$ the equation has no non-trivial bounded solution vanishing at $R$: the same energy argument as in the Dirichlet Laplacian shows $\lambda>0$.)
$$\lambda_{mk} = \Big(\frac{j_{m,k}}R\Big)^2,\qquad\rho_{mk}(r) = J_m\Big(\frac{j_{m,k}\,r}R\Big),\qquad\omega_{mk} = c\sqrt{\lambda_{mk}} = \frac{c\,j_{m,k}}R.$$
The time factor solves $T'' + \omega_{mk}^2T = 0$.

$$u(r,\theta,t) = \sum_{m=0}^\infty\sum_{k=1}^\infty J_m\Big(\frac{j_{m,k}r}R\Big)\Big[\big(a_{mk}\cos m\theta + b_{mk}\sin m\theta\big)\cos\omega_{mk}t + \big(\alpha_{mk}\cos m\theta + \beta_{mk}\sin m\theta\big)\sin\omega_{mk}t\Big],$$
with $b_{0k} = \beta_{0k} = 0$ since $\sin0\theta = 0$.

## Coefficients

The radial functions are orthogonal with weight $r$ (singular Sturm-Liouville): $\displaystyle\int_0^RJ_m\Big(\frac{j_{m,k}r}R\Big)J_m\Big(\frac{j_{m,k'}r}R\Big)r\,dr = \frac{R^2}2J_{m+1}(j_{m,k})^2\,\delta_{kk'}$. In the angle, $\int_{-\pi}^{\pi}\cos^2m\theta\,d\theta = \int_{-\pi}^\pi\sin^2m\theta\,d\theta = \pi$ for $m\ge1$ and $\int_{-\pi}^\pi1\,d\theta = 2\pi$ for $m = 0$. Setting $t = 0$ in $u$ and $u_t$, multiplying by $J_m\cos m\theta\,r$ (or $J_m\sin m\theta\,r$) and integrating over the disc:

> [!result] Solution
> $$u = \sum_{m,k}J_m\Big(\tfrac{j_{m,k}r}R\Big)\Big[\big(a_{mk}\cos m\theta + b_{mk}\sin m\theta\big)\cos\tfrac{c\,j_{m,k}t}R + \big(\alpha_{mk}\cos m\theta + \beta_{mk}\sin m\theta\big)\sin\tfrac{c\,j_{m,k}t}R\Big],$$
> with, for $m\ge1$ and $N_{mk} = \pi R^2J_{m+1}(j_{m,k})^2/2$ (and $2N_{0k}$ in place of $N_{mk}$ when $m = 0$),
> $$a_{mk} = \frac1{N_{mk}}\int_{-\pi}^\pi\!\!\int_0^RfJ_m\Big(\tfrac{j_{m,k}r}R\Big)\cos m\theta\,r\,dr\,d\theta,\qquad b_{mk} = \frac1{N_{mk}}\int\!\!\int fJ_m\sin m\theta\,r\,dr\,d\theta,$$
> and $\alpha_{mk}$, $\beta_{mk}$ the same integrals of $g$ divided by $\omega_{mk} = c\,j_{m,k}/R$. For $m = 0$: $a_{0k} = \dfrac{1}{\pi R^2J_1(j_{0,k})^2}\displaystyle\iint fJ_0\big(\tfrac{j_{0,k}r}R\big)r\,dr\,d\theta$.

## Checks

- $\Delta$ of one mode: $\big[\partial_{rr} + \frac1r\partial_r - \frac{m^2}{r^2}\big]J_m(\sqrt\lambda r) = -\lambda J_m(\sqrt\lambda r)$ by Bessel's equation, so $u_{tt} = -\omega^2u = c^2\Delta u$ with $\omega^2 = c^2\lambda$ ✓. Boundary: $J_m(j_{m,k}) = 0$ ✓.
- Radially symmetric data ($f, g$ independent of $\theta$): only $m = 0$ survives, with $\omega_{0k} = c\,j_{0,k}/R$, $j_{0,1}\approx2.4048$, $j_{0,2}\approx5.5201$, and the ratio $j_{0,2}/j_{0,1}\approx2.295$ shows why a drum is not harmonic (its overtones are not integer multiples of the fundamental, unlike a string).
- Dimensions: $[\omega] = [\mathrm L\mathrm T^{-1}]/[\mathrm L] = [\mathrm T^{-1}]$ ✓; the zeros $j_{m,k}$ are dimensionless.
