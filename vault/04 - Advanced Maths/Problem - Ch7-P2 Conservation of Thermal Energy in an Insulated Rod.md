---
type: problem
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
sources: "probls_ch7_2627.pdf - Exercise 2"
difficulty: 1
id: "e2"
pill: "Energy conservation"
tags:
  - solved-problem
  - heat-equation
  - energy-conservation
  - neumann
---

# Problem 7.2: Conservation of Thermal Energy in an Insulated Rod

> Official exercise 2 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method and notation: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]].

## Statement

We consider a one-dimensional rod of length $L$ with constant mass density $\rho$ and constant specific heat $c$, whose temperature $u(x,t)$ is governed by the heat equation $u_t = u_{xx}$, with initial temperature $f(x) = u(x,0)$. If the rod is insulated, that is, $\dfrac{\partial u_E}{\partial x}(0) = \dfrac{\partial u_E}{\partial x}(L) = 0$, show from the PDE that the total thermal energy $e(t) = \int_0^L c\rho\,u(x,t)\,dx$ is constant.

> [!warning] Note on the statement
> The insulation condition is written with the subscript $E$ (equilibrium), but the proof needs it for the temperature $u(x,t)$ at every time $t > 0$: $u_x(0,t) = u_x(L,t) = 0$. An equilibrium profile alone does not say anything about $u(x,t)$. We use the condition in this form, which is the physical meaning of "the rod is insulated" (no heat flux, $-u_x = 0$, through the ends at any time).

## Classification and Method

Linear parabolic equation with Neumann boundary conditions. We differentiate the energy with respect to time, replace $u_t$ using the PDE, and integrate the resulting exact derivative with Barrow's rule.

Hypothesis: $u$ and $u_t$ are continuous on $[0,L]\times[0,\infty)$ and $u_{xx}$ is continuous there, so that we may differentiate under the integral sign (Leibniz rule, integration over a fixed finite interval).

## Derivation

$$\frac{de}{dt} = \frac{d}{dt}\int_0^L c\rho\,u(x,t)\,dx = c\rho\int_0^L u_t(x,t)\,dx \qquad(\text{Leibniz rule; } c, \rho \text{ constant}).$$

Substitute the PDE $u_t = u_{xx}$:
$$\frac{de}{dt} = c\rho\int_0^L u_{xx}(x,t)\,dx.$$

The integrand is the derivative with respect to $x$ of $u_x$, so Barrow's rule gives
$$\int_0^L u_{xx}\,dx = \Big[u_x(x,t)\Big]_{x=0}^{x=L} = u_x(L,t) - u_x(0,t) = 0 - 0 = 0.$$

> [!result] Conservation of energy
> $$\frac{de}{dt} = 0 \ \text{ for all } t > 0 \quad\Longrightarrow\quad e(t) = e(0) = c\rho\int_0^L f(x)\,dx.$$

## Physical Meaning and Checks

- $-u_x$ is the heat flux (Fourier's law up to the constant $\kappa$). The integral $\int_0^L u_{xx}\,dx$ is the net flux entering through the two ends, so zero flux at both ends means that no energy enters or leaves.
- With a source, $u_t = u_{xx} + Q$, the same steps give $de/dt = c\rho\int_0^L Q\,dx$, which is the total power of the source (see [[Problem - Ch7-P1 Equilibrium Temperature Distributions of a Rod]], Part 4).
- With Dirichlet ends $u = 0$ the integral $[u_x]_0^L$ does not vanish in general (heat leaves through the ends) and $e(t)$ decreases for positive temperatures, as expected.
- Dimensions: $c\rho\,u\,dx$ has units $[\text{J kg}^{-1}\text{K}^{-1}][\text{kg m}^{-3}][\text{K}][\text{m}] = [\text{J m}^{-2}]$, energy per unit cross-sectional area ✓.
- Consequence used in Exercise 1(4) and Exercise 6: the long-time limit of the insulated rod is the constant $\frac{1}{L}\int_0^L f\,dx$.
