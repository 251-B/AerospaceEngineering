---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 18"
difficulty: 2
id: "e18"
pill: "Damped wave with potential"
tags:
  - solved-problem
  - wave-equation
  - damping
  - separation-of-variables
---

# Problem 7.18: Wave Equation with Damping and Potential Term

> Official exercise 18 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; compare [[Problem - Ch7-P15 Vibrating String with Fixed Ends]] and [[Problem - Ch7-P19 Damped Wave Equation Regimes]].

## Statement

Solve the PDE
$$\begin{cases}u_{tt} - u_{xx} + 2u_t + u = 0, & 0 < x < 1,\ t > 0\\ u(0,t) = u(1,t) = 0, & t > 0\\ u(x,0) = f(x), & 0 < x < 1\\ u_t(x,0) = 0, & 0 < x < 1.\end{cases}$$
Find the solution if $f(x) = x(1 - x)$.

## Separation of Variables

Look for $u = X(x)T(t)$: $XT'' - X''T + 2XT' + XT = 0$. Dividing by $XT$ and moving the spatial term,
$$\frac{T'' + 2T' + T}{T} = \frac{X''}{X} = -\lambda,$$
so $X'' + \lambda X = 0$ with $X(0) = X(1) = 0$, which gives (Exercise 5 with $L = 1$) $\lambda_n = n^2\pi^2$, $X_n = \sin n\pi x$, and
$$T'' + 2T' + (1 + n^2\pi^2)T = 0.$$
The characteristic equation is $r^2 + 2r + 1 + n^2\pi^2 = 0$, i.e. $(r + 1)^2 = -n^2\pi^2$, so $r = -1\pm in\pi$ (underdamped for every $n$):
$$T_n(t) = e^{-t}\big(A_n\cos n\pi t + B_n\sin n\pi t\big).$$

**Initial conditions.** $T_n(0) = A_n$ and, differentiating with the product rule, $T_n'(t) = e^{-t}\big[(-A_n + n\pi B_n)\cos n\pi t + (-B_n - n\pi A_n)\sin n\pi t\big]$, so $T_n'(0) = -A_n + n\pi B_n$. Hence
$$u(x,0) = \sum A_n\sin n\pi x = f\ \Rightarrow\ A_n = 2\int_0^1f(x)\sin n\pi x\,dx,\qquad u_t(x,0) = \sum(-A_n + n\pi B_n)\sin n\pi x = 0\ \Rightarrow\ B_n = \frac{A_n}{n\pi}.$$

**Coefficients for $f = x(1-x)$.** From Exercise 5 (Case 2 with $L = 1$), $A_n = \dfrac{4(1 - (-1)^n)}{(n\pi)^3}$, i.e. $A_n = \dfrac{8}{(n\pi)^3}$ for odd $n$ and $0$ for even $n$.

> [!result] Solution
> $$u(x,t) = \frac{8}{\pi^3}\,e^{-t}\sum_{\substack{n=1\\ n\ \text{odd}}}^\infty\frac{1}{n^3}\Big[\cos n\pi t + \frac{1}{n\pi}\sin n\pi t\Big]\sin n\pi x.$$

## Checks

- A shortcut that explains the structure: with $u = e^{-t}v$, $u_t = e^{-t}(v_t - v)$, $u_{tt} = e^{-t}(v_{tt} - 2v_t + v)$, so $u_{tt} + 2u_t + u = e^{-t}\big[v_{tt} - 2v_t + v + 2v_t - 2v + v\big] = e^{-t}v_{tt}$. The equation becomes the plain wave equation $v_{tt} = v_{xx}$ with $v(x,0) = f$ and $v_t(x,0) = u_t(x,0) + u(x,0) = f$, whose solution by Exercise 15 has $A_n$ as above and $B_n = \frac{2}{n\pi}\int f\sin n\pi x = A_n/(n\pi)$ ✓ (same result).
- $u_t(x,0)$: $\frac{d}{dt}\big[e^{-t}(\cos n\pi t + \frac{\sin n\pi t}{n\pi})\big]_{t=0} = -1 + 1 = 0$ ✓. $u(0,t) = u(1,t) = 0$ ✓.
- Amplitude decays like $e^{-t}$ (damping coefficient $2$ gives rate $2/2 = 1$): $\max|u|\le\frac{8}{\pi^3}\sum n^{-3}(1 + \frac{1}{n\pi})e^{-t}\to0$.
