---
materia: "Advanced Maths"
tema: "Tema 7: Heat, Wave and Laplace Equations"
origen: "probls_ch7_2627.pdf - Exercise 1"
dificultad: baja
id: "e1"
pill: "Equilibrium profiles of a rod"
tags:
  - problema-resuelto
  - heat-equation
  - equilibrium
  - energy-conservation
---

# Problem 7.1: Equilibrium Temperature Distributions of a Rod

> Official exercise 1 of the sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Part of [[Problem Set - Chapter 7]]. Method and notation: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]].

## Statement

We consider a one-dimensional rod of length $L$ with constant mass density $\rho$ and constant specific heat $c$, whose temperature $u(x,t)$ is governed by the heat equation $u_t = u_{xx} + Q(x)$, with heat source $Q(x)$ and initial temperature $f(x) = u(x,0)$. Determine the equilibrium temperature distribution $u_E(x)$, independent of time $t$, for the following boundary conditions:

1. $Q(x) = 0$ and $u_E(0) = u_E(L) = 0$.
2. $Q(x) = 0$ and $u_E(0) = T_1$, $u_E(L) = T_2$.
3. $Q(x) = 1$ and $u_E(0) = T_1$, $u_E(L) = T_2$.
4. $\dfrac{\partial u_E}{\partial x}(0) = \dfrac{\partial u_E}{\partial x}(L) = 0$. Show first that $u_E(x)$ must be constant. Then, use that the total thermal energy $e = \int_0^L c\rho\,u(x,t)\,dx$ is conserved, to calculate this constant in terms of $f(x)$.

## Classification and Method

The equation is linear, second order, parabolic, with a source. An equilibrium is a solution that does not depend on time, $u_t = 0$. Setting $u(x,t) = u_E(x)$ in the PDE removes the time derivative and leaves the ordinary differential equation
$$u_E''(x) = -Q(x),\qquad 0 < x < L,$$
which is solved by integrating twice. The two integration constants are fixed by the two boundary conditions. (The heat equation is written with unit diffusivity, so $k = 1$ in these units; $\rho$ and $c$ only appear in the energy $e$.)

## Part 1: $Q = 0$, $u_E(0) = u_E(L) = 0$

$u_E'' = 0 \Rightarrow u_E' = A \Rightarrow u_E = Ax + B$. The condition at $x = 0$ gives $B = u_E(0) = 0$. The condition at $x = L$ gives $AL = 0$, so $A = 0$ because $L > 0$.

> [!result] Part 1
> $$u_E(x) \equiv 0.$$
> With both ends held at zero and no source, the rod cools down to zero everywhere.

## Part 2: $Q = 0$, $u_E(0) = T_1$, $u_E(L) = T_2$

Again $u_E = Ax + B$. At $x = 0$: $B = T_1$. At $x = L$: $AL + T_1 = T_2$, so $A = (T_2 - T_1)/L$.

> [!result] Part 2
> $$u_E(x) = T_1 + \frac{T_2 - T_1}{L}\,x.$$
> Check: $u_E(0) = T_1$, $u_E(L) = T_1 + T_2 - T_1 = T_2$, $u_E'' = 0$ ✓. The profile is the straight line joining the two end temperatures; the heat flux $-u_E' = (T_1 - T_2)/L$ is constant and goes from the hot end to the cold end.

## Part 3: $Q = 1$, $u_E(0) = T_1$, $u_E(L) = T_2$

Now $u_E'' = -1$. Integrate once: $u_E' = -x + A$. Integrate again, using $\int x\,dx = x^2/2$: $u_E = -\dfrac{x^2}{2} + Ax + B$.

- $x = 0$: $B = T_1$.
- $x = L$: $-\dfrac{L^2}{2} + AL + T_1 = T_2 \Rightarrow A = \dfrac{T_2 - T_1}{L} + \dfrac{L}{2}$.

Substituting,
$$u_E(x) = -\frac{x^2}{2} + \left(\frac{T_2 - T_1}{L} + \frac{L}{2}\right)x + T_1 = T_1 + \frac{T_2 - T_1}{L}\,x + \frac{x(L - x)}{2}.$$

> [!result] Part 3
> $$u_E(x) = T_1 + \frac{T_2 - T_1}{L}\,x + \frac{x(L - x)}{2}.$$
> Check: $u_E(0) = T_1$, $u_E(L) = T_1 + T_2 - T_1 + 0 = T_2$, and $u_E'' = 0 + \dfrac{d^2}{dx^2}\dfrac{Lx - x^2}{2} = -1 = -Q$ ✓. The term $x(L - x)/2 \ge 0$ is the extra heating produced by the source: a parabola, largest at $x = L/2$, where it equals $L^2/8$.

## Part 4: Insulated Ends

We take $Q = 0$ (the statement gives no source; see the note below). The equilibrium solves $u_E'' = 0$, so $u_E = Ax + B$ and $u_E' = A$ is constant. The condition $u_E'(0) = 0$ gives $A = 0$. Hence $u_E(x) = B$ is constant, and the second condition $u_E'(L) = A = 0$ holds automatically.

The constant is fixed by energy conservation. The energy of the rod at time $t$ is $e(t) = c\rho\int_0^L u(x,t)\,dx$. For the equation $u_t = u_{xx}$ with insulated ends, Exercise 2 proves $\dfrac{de}{dt} = 0$, so $e(t) = e(0) = c\rho\int_0^L f(x)\,dx$ for all $t$. Letting $t \to \infty$, the temperature tends to the constant $u_E = B$, whose energy is $c\rho\int_0^L B\,dx = c\rho BL$. Equating the two,
$$c\rho\,B\,L = c\rho\int_0^L f(x)\,dx.$$

> [!result] Part 4
> $$u_E(x) \equiv \frac{1}{L}\int_0^L f(x)\,dx,$$
> the mean of the initial temperature. Check: for $f \equiv f_0$ constant this returns $f_0$ ✓; $\rho c$ cancels, so the result does not depend on the material.

> [!warning] Note on the statement (Part 4)
> The statement of Part 4 does not say what $Q$ is. With a source, $\dfrac{de}{dt} = c\rho\int_0^L Q\,dx + c\rho\,[u_x]_0^L = c\rho\int_0^L Q\,dx$, so energy is conserved only if $\int_0^L Q\,dx = 0$; moreover integrating $u_E'' = -Q$ from $0$ to $L$ gives $u_E'(L) - u_E'(0) = -\int_0^L Q\,dx$, so an insulated equilibrium exists only if $\int_0^L Q\,dx = 0$. We therefore take $Q = 0$, as in Parts 1 and 2. For $Q = 0$ the constant is the mean value above.

## Checks

- Each profile satisfies the ODE and both boundary conditions (verified term by term above, and symbolically in `scripts/verify_ch7_all.py`).
- Limiting case $T_1 = T_2 = T$: Part 2 gives $u_E \equiv T$ and Part 3 gives $T + x(L-x)/2$.
- Dimensions: with $k = 1$, $Q$ has units of temperature per unit time; $u_E'' = -Q$ then has $[\text{K}]/[\text{L}^2] = [\text{K}\,\text{T}^{-1}]$ once the unit diffusivity $[\text{L}^2\text{T}^{-1}]$ is restored.
