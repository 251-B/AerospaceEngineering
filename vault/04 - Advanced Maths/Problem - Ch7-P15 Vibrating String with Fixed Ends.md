---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 15"
difficulty: 2
id: "e15"
pill: "Vibrating string"
tags:
  - solved-problem
  - wave-equation
  - separation-of-variables
  - fourier-sine-series
---

# Problem 7.15: Vibrating String with Fixed Ends

> Official exercise 15 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]; uniqueness: [[Problem - Ch7-P14 Uniqueness for the Wave Equation by the Energy Method]]; same spatial problem as [[Problem - Ch7-P5 Heat Equation with Zero Temperature at the Ends]].

## Statement

Solve the 1D wave equation
$$\begin{cases}u_{tt} = c^2u_{xx}, & 0 < x < L\\ u(0,t) = u(L,t) = 0, & t > 0\\ u(x,0) = f(x), & 0 < x < L\\ u_t(x,0) = g(x), & 0 < x < L\end{cases}$$
using separation of variables.

## Separation of Variables

With $u = X(x)T(t)$: $XT'' = c^2X''T$, so $\dfrac{T''}{c^2T} = \dfrac{X''}{X} = -\lambda$, and
$$X'' + \lambda X = 0,\ X(0) = X(L) = 0;\qquad T'' + c^2\lambda T = 0.$$
The spatial problem is that of Exercise 5: $\lambda_n = (n\pi/L)^2$, $X_n = \sin\frac{n\pi x}L$, $n\ge1$ ($\lambda\le0$ give only the trivial solution). With $\omega_n = \dfrac{n\pi c}{L}$ the time equation is $T'' + \omega_n^2T = 0$, whose general solution is $A_n\cos\omega_nt + B_n\sin\omega_nt$ (oscillation, not decay: the wave equation conserves energy, [[Problem - Ch7-P14 Uniqueness for the Wave Equation by the Energy Method]]).

$$u(x,t) = \sum_{n=1}^\infty\sin\frac{n\pi x}{L}\Big(A_n\cos\frac{n\pi ct}{L} + B_n\sin\frac{n\pi ct}{L}\Big).$$

**Initial conditions.**

- $u(x,0) = \sum A_n\sin\frac{n\pi x}L = f$, so $A_n = \dfrac2L\displaystyle\int_0^Lf(x)\sin\frac{n\pi x}Ldx$.
- $u_t(x,t) = \sum\sin\frac{n\pi x}L\,\omega_n\big(-A_n\sin\omega_nt + B_n\cos\omega_nt\big)$, hence $u_t(x,0) = \sum\omega_nB_n\sin\frac{n\pi x}L = g$ and $\omega_nB_n = \dfrac2L\displaystyle\int_0^Lg\sin\frac{n\pi x}L\,dx$, so $B_n = \dfrac{2}{n\pi c}\displaystyle\int_0^Lg(x)\sin\frac{n\pi x}{L}\,dx$.

> [!result] Solution
> $$u(x,t) = \sum_{n=1}^\infty\Big(A_n\cos\frac{n\pi ct}{L} + B_n\sin\frac{n\pi ct}{L}\Big)\sin\frac{n\pi x}{L},$$
> $$A_n = \frac2L\int_0^Lf(x)\sin\frac{n\pi x}Ldx,\qquad B_n = \frac{2}{n\pi c}\int_0^Lg(x)\sin\frac{n\pi x}Ldx.$$

## Checks

- Dimensions: $[B_n] = \dfrac{1}{[\mathrm L\,\mathrm T^{-1}]}\cdot[g\,L]$ with $[g] = [u]\,\mathrm T^{-1}$, so $[B_n] = [u]$, the same as $[A_n]$ ✓.
- Test $f = \sin\frac{\pi x}L$, $g = 0$: $u = \sin\frac{\pi x}L\cos\frac{\pi ct}L$; $u_{tt} = -\frac{\pi^2c^2}{L^2}u = c^2u_{xx}$ ✓. Period of mode $n$: $2L/(nc)$; fundamental frequency $c/(2L)$.
- d'Alembert consistency: $\sin\frac{n\pi x}L\cos\frac{n\pi ct}L = \frac12\big[\sin\frac{n\pi(x-ct)}L + \sin\frac{n\pi(x+ct)}L\big]$, a superposition of a left- and a right-travelling wave, so the series is the odd, $2L$-periodic extension of $f$ evolved by d'Alembert's formula.
