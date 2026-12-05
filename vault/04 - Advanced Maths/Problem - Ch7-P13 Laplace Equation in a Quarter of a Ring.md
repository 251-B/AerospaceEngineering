---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 13"
difficulty: 2
id: "e13"
pill: "Laplace in a quarter ring"
tags:
  - solved-problem
  - laplace-equation
  - polar-coordinates
  - separation-of-variables
---

# Problem 7.13: Laplace Equation in a Quarter of a Ring

> Official exercise 13 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; same polar technique as [[Problem - Ch7-P12 Laplace Equation in a Half Disc]].

## Statement

Solve Laplace's equation in the quarter of a ring $\{a < r < b,\ 0 < \theta < \pi/2\}$ using the boundary conditions
$$u(r,0) = u(r,\pi/2) = 0,\qquad u(a,\theta) = 0,\qquad u(b,\theta) = f(\theta).$$

## Separation of Variables

With $u = R(r)\Theta(\theta)$ the equation $u_{rr} + \frac1ru_r + \frac1{r^2}u_{\theta\theta} = 0$ separates as in Exercise 12:
$$\Theta'' + \lambda\Theta = 0,\ \Theta(0) = \Theta(\pi/2) = 0;\qquad r^2R'' + rR' - \lambda R = 0,\ R(a) = 0.$$

**Angular problem.** As usual $\lambda\le0$ gives only $\Theta = 0$. For $\lambda = \mu^2>0$: $\Theta = B\sin\mu\theta$ and $\Theta(\pi/2) = B\sin(\mu\pi/2) = 0$ gives $\mu\pi/2 = n\pi$, so $\mu = 2n$:
$$\lambda_n = 4n^2,\qquad\Theta_n = \sin2n\theta,\quad n = 1, 2, \dots$$

**Radial problem.** $R = r^\alpha$ gives $\alpha^2 = 4n^2$, $R = c_1r^{2n} + c_2r^{-2n}$. Here the origin is excluded from the domain, so both are allowed; the condition $R(a) = 0$ fixes the combination: $R_n\propto(r/a)^{2n} - (a/r)^{2n} = 2\sinh\big(2n\ln(r/a)\big)$ (which vanishes at $r = a$).

$$u(r,\theta) = \sum_{n=1}^\infty c_n\,\sinh\!\Big(2n\ln\frac ra\Big)\,\sin2n\theta.$$
At $r = b$: $f(\theta) = \sum c_n\sinh\big(2n\ln\frac ba\big)\sin2n\theta$, a sine series in the functions $\sin2n\theta$ which are orthogonal on $[0,\pi/2]$ with $\int_0^{\pi/2}\sin^22n\theta\,d\theta = \pi/4$ (from $\sin^2 = \frac{1-\cos4n\theta}{2}$ and Barrow: $\frac\theta2 - \frac{\sin4n\theta}{8n}$ evaluated between $0$ and $\pi/2$ gives $\pi/4$). Hence
$$c_n\sinh\!\Big(2n\ln\frac ba\Big) = \frac4\pi\int_0^{\pi/2}f(\theta)\sin2n\theta\,d\theta.$$

> [!result] Solution
> $$u(r,\theta) = \sum_{n=1}^\infty\frac{4}{\pi}\,I_n\,\frac{\sinh\big(2n\ln(r/a)\big)}{\sinh\big(2n\ln(b/a)\big)}\,\sin2n\theta,\qquad I_n = \int_0^{\pi/2}f(\theta)\sin2n\theta\,d\theta.$$
> Equivalently $\dfrac{\sinh(2n\ln(r/a))}{\sinh(2n\ln(b/a))} = \dfrac{(r/a)^{2n} - (a/r)^{2n}}{(b/a)^{2n} - (a/b)^{2n}}$.

## Checks

- $r = a$: $\ln(r/a) = 0$, so $u(a,\theta) = 0$ ✓. $r = b$: the ratio is $1$ and $u = \sum\frac4\pi I_n\sin2n\theta = f$ ✓. $\theta = 0, \pi/2$: $\sin2n\theta = 0$ ✓.
- Each term is harmonic: $\sinh(2n\ln(r/a))$ is a combination of $r^{\pm2n}$, solutions of the Euler equation ✓.
- Example $f = \sin2\theta$: $I_1 = \pi/4$, $u = \dfrac{\sinh(2\ln(r/a))}{\sinh(2\ln(b/a))}\sin2\theta = \dfrac{(r/a)^2 - (a/r)^2}{(b/a)^2 - (a/b)^2}\sin2\theta$. Limit $a\to0$: $u\to r^2\sin2\theta/b^2$, the bounded solution of the sector, as in Exercise 12 ✓.
