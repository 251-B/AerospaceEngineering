---
type: problem
subject: Engineering Mechanics
unit: 2
id: prob-15
title: "Problem 15: Stokes Drag and Terminal Velocity"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 15: Stokes Drag and Terminal Velocity"
heading_solution: "Problem 15: Stokes Drag and Terminal Velocity"
tags: [engineering-mechanics, problem, topic-2]
---
# Problem 15: Stokes Drag and Terminal Velocity

## Statement

The Stokes' law states that the magnitude of the drag force acting on a sphere of radius $r$ and velocity $v$ moving on a fluid at rest of dynamic viscosity $\mu$ is: $F(v) = 6\pi\mu rv$. Assuming the density of a vertically-falling sphere is twice the density of the fluid ($\rho_0$), and considering drag, the weight, and the buoyancy of the sphere, compute:

* **(a)** The terminal velocity of the sphere.
* **(b)** The evolution of the position as a function of time, if the sphere starts from rest.

Remember that the kinematic viscosity is defined as $\nu = \mu / \rho_0$.

---


## Solution

### Reference Frames, Bases and Coordinates

The sphere is modelled as a point particle $P$ of mass $m$ that falls along a vertical line through a fluid at rest in an inertial frame. Three forces act on it, as the statement imposes: its weight, the buoyancy of the fluid and the Stokes drag. The statement asks for the terminal velocity and for the position as a function of time when the sphere starts from rest (Problems.pdf, p. 9). The axis of the fall points downward, the convention of the official key, so that the velocity component stays positive.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ attached to the fluid at rest, origin $O$ at the release point (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ vertical **downward**, $\mathbf j$ and $\mathbf k$ horizontal, right-handed ($\mathbf i \times \mathbf j = \mathbf k$) |
| Moving frames | none: the only basis used is $\mathcal B_0$ |
| Coordinate | $x(t)$, distance fallen, measured along $\mathbf i$ from $O$; $v = \dot x$ its rate |
| Data | $r$ [m] radius; $\rho_0$ [kg m$^{-3}$] density of the fluid; $\rho_s = 2\rho_0$ density of the sphere; $\mu$ [kg m$^{-1}$ s$^{-1}$] dynamic viscosity; $\nu = \mu/\rho_0$ [m$^2$ s$^{-1}$] kinematic viscosity; $g$ [m s$^{-2}$] gravity |
| Derived data | volume $V = \tfrac43\pi r^3$; mass $m = \rho_s V = \tfrac83\pi\rho_0 r^3$ |
| Applied forces | weight $m g\,\mathbf i$; buoyancy, the weight of the displaced fluid, $-\rho_0 V g\,\mathbf i$; Stokes drag of magnitude $6\pi\mu r v$, opposite to the velocity (statement) |
| Initial conditions | $\mathbf r_0^P(0) = \mathbf 0$, $\mathbf v_0^P(0) = \mathbf 0$ (released from rest at $O$): $x$, $y$, $z$ and their rates are zero at $t = 0$ |
| Hypotheses | the fluid is unbounded and at rest, so the speed in the drag law is the speed of $P$ in $S_0$; the sphere does not rotate or drift sideways; the buoyancy is the hydrostatic one (Archimedes' principle, imposed by the statement, not derived in Notes.pdf); unsteady fluid forces (added mass, history force) are not considered, as the statement gives only the three forces |
| Constraints | none: the sphere is free; the horizontal coordinates stay zero because every force is vertical (proved in the box of Newton's law) |
| Degrees of freedom | 3 (free particle, no constraint); with these forces and the release from rest only $x$ varies, so the motion is rectilinear |

![[attachments/EM-SOL/p15-fall-axis.svg]]

### Change of Basis and Position Vector

The only basis is $\mathcal B_0$. In the view of the figure $\mathbf i$ points down the page and $\mathbf j$ to the right, so $\mathbf k$, the cross product of $\mathbf i$ and $\mathbf j$ (right-hand rule), points out of the paper (⊙).

> [!derivation] The only basis and its change of basis matrix
> **Law:** change of basis matrix between two bases; orthonormality and unit determinant
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15
>
> The matrix that writes $\mathcal B_0$ in itself has as columns the components of $\mathbf i$, $\mathbf j$, $\mathbf k$ in $\mathcal B_0$, so it is the identity; it is checked like any rotation matrix.
>
> $$\begin{aligned}
> \mathbf i &= 1\,\mathbf i + 0\,\mathbf j + 0\,\mathbf k \quad &\text{(first column: components of $\mathbf i$ in $\mathcal B_0$)} \\
> \mathbf j &= 0\,\mathbf i + 1\,\mathbf j + 0\,\mathbf k \quad &\text{(second column)} \\
> \mathbf k &= 0\,\mathbf i + 0\,\mathbf j + 1\,\mathbf k \quad &\text{(third column)} \\
> \det[{}_0R_0] &= 1\cdot(1\cdot 1 - 0\cdot 0) - 0 + 0 = 1 \quad &\text{(expansion along the first row)} \\
> [{}_0R_0][{}_0R_0]^T &= I\,I = I \quad &\text{(the identity is symmetric and equal to its square)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_0] = \begin{pmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_0] = 1, \quad [{}_0R_0][{}_0R_0]^T = I}$$
>
> **Units:** every entry is a direction cosine, dimensionless: $[1]$
> **Meaning:** no rotation is involved; $\mathcal B_0$ is orthonormal and right-handed even though its first axis points down, and every vector of the problem is written in it.

> [!derivation] Position vector of the sphere
> **Law:** position vector of a point in Cartesian components
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} \quad &\text{(definition of the position vector; $O$ is the release point)} \\
> &= x\,\mathbf i + y\,\mathbf j + z\,\mathbf k \quad &\text{(Cartesian components in $\mathcal B_0$)} \\
> &= x\,\mathbf i \quad &\text{(vertical fall: $y = z = 0$, see the box of Newton's law)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = x(t)\,\mathbf i, \qquad x(0) = 0}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** a single function of time, the distance fallen, describes the whole motion.

### Kinematics

> [!derivation] Velocity and acceleration of the sphere
> **Law:** velocity and acceleration as time derivatives of the position vector in $S_0$; derivative of a unit vector of a basis that does not rotate
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \frac{d\mathbf i}{dt} &= \boldsymbol\omega_{B0}\times\mathbf i = \mathbf 0\times\mathbf i = \mathbf 0 \quad &\text{($\mathcal B_0$ is attached to $S_0$, its angular velocity is zero)} \\
> \mathbf v_0^P &= \frac{d}{dt}\left(x\,\mathbf i\right) = \dot x\,\mathbf i + x\,\frac{d\mathbf i}{dt} \quad &\text{(definition of velocity; product rule)} \\
> &= \dot x\,\mathbf i \quad &\text{($\mathbf i$ is constant)} \\
> \mathbf a_0^P &= \frac{d}{dt}\left(\dot x\,\mathbf i\right) = \ddot x\,\mathbf i + \dot x\,\frac{d\mathbf i}{dt} = \ddot x\,\mathbf i \quad &\text{(definition of acceleration; product rule; $\mathbf i$ constant)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot x\,\mathbf i, \qquad \mathbf a_0^P = \ddot x\,\mathbf i}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ for the derivative of the unit vector (zero); $[\mathrm{L\,T^{-1}}]$ for the velocity; $[\mathrm{L\,T^{-2}}]$ for the acceleration
> **Meaning:** velocity and acceleration are vertical; a positive rate of the coordinate means the sphere moves down.

### Forces and Equations of Motion

The free-body diagram shows the weight, the buoyancy and the drag, drawn for a sphere that moves down. The sphere is free, so no reaction acts, and $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p15-fbd.svg]]

> [!derivation] Forces on the sphere
> **Law:** weight in a uniform gravity field; hydrostatic buoyancy; Stokes drag opposite to the velocity relative to the fluid
> **Source:** Problems.pdf, p. 9; Notes.pdf, Eq. 4.4
>
> The drag points along minus the unit vector of the velocity. The box of the sign of the velocity, below, proves that the velocity component is positive for every positive time, so that unit vector is $\mathbf i$.
>
> $$\begin{aligned}
> \mathbf F_g &= m\,g\,\mathbf i = \tfrac83\pi\rho_0 r^3 g\,\mathbf i \quad &\text{(weight; mass $\rho_s V$ with $\rho_s = 2\rho_0$)} \\
> \mathbf F_B &= -\rho_0 V g\,\mathbf i = -\tfrac43\pi\rho_0 r^3 g\,\mathbf i \quad &\text{(buoyancy: weight of the displaced fluid, upward)} \\
> \mathbf F_D &= -6\pi\mu r\,|\dot x|\,\frac{\dot x\,\mathbf i}{|\dot x|} = -6\pi\mu r\,\dot x\,\mathbf i \quad &\text{(magnitude of the statement times minus the unit vector of the velocity)} \\
> &= -6\pi\rho_0\nu r\,\dot x\,\mathbf i \quad &\text{(dynamic viscosity written as $\rho_0\nu$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_g = \tfrac83\pi\rho_0 r^3 g\,\mathbf i, \qquad \mathbf F_B = -\tfrac43\pi\rho_0 r^3 g\,\mathbf i, \qquad \mathbf F_D = -6\pi\rho_0\nu r\,\dot x\,\mathbf i}$$
>
> **Units:** $\mathbf F_g$ and $\mathbf F_B$: $[\mathrm{M\,L^{-3}}][\mathrm{L^3}][\mathrm{L\,T^{-2}}] = [\mathrm{M\,L\,T^{-2}}]$; $\mathbf F_D$: $[\mathrm{M\,L^{-3}}][\mathrm{L^2\,T^{-1}}][\mathrm{L}][\mathrm{L\,T^{-1}}] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the buoyancy cancels half of the weight, because the sphere is twice as dense as the fluid; the drag grows linearly with the speed and opposes the fall.

> [!derivation] Newton's second law projected on the fixed basis
> **Law:** Newton's second law in an inertial frame; projection on $\mathcal B_0$
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.5
>
> The sphere is free: the constraint reaction is the zero vector. The general position has horizontal components, which are carried here to show that they stay zero.
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= \mathbf F_g + \mathbf F_B + \mathbf F_D + \mathbf R, \quad \mathbf R = \mathbf 0 \quad &\text{(second law in $S_0$; no constraint)} \\
> m\left(\ddot x\,\mathbf i + \ddot y\,\mathbf j + \ddot z\,\mathbf k\right) &= \left(\tfrac83 - \tfrac43\right)\pi\rho_0 r^3 g\,\mathbf i - 6\pi\rho_0\nu r\left(\dot x\,\mathbf i + \dot y\,\mathbf j + \dot z\,\mathbf k\right) \quad &\text{(general motion; the drag is minus the velocity times $6\pi\mu r$)} \\
> \mathbf j, \mathbf k:\quad m\,\ddot y &= -6\pi\rho_0\nu r\,\dot y, \qquad m\,\ddot z = -6\pi\rho_0\nu r\,\dot z \quad &\text{(dot products with $\mathbf j$ and $\mathbf k$)} \\
> y(t) &= z(t) = 0 \quad &\text{(zero initial data solve these linear equations; uniqueness)} \\
> \mathbf i:\quad \tfrac83\pi\rho_0 r^3\,\ddot x &= \tfrac43\pi\rho_0 r^3 g - 6\pi\rho_0\nu r\,\dot x \quad &\text{(dot product with $\mathbf i$; mass written out)} \\
> \ddot x &= \frac{4/3}{8/3}\,g - \frac{6\pi\rho_0\nu r}{\tfrac83\pi\rho_0 r^3}\,\dot x \quad &\text{(division by the mass)} \\
> &= \frac{g}{2} - \frac{9\nu}{4r^2}\,\dot x \quad &\text{($\tfrac{4/3}{8/3} = \tfrac12$; $6\cdot\tfrac38 = \tfrac94$; $\rho_0$, $\pi$ and one $r$ cancel)} \\
> 4r^2\,\ddot x + 9\nu\,\dot x &= 2r^2 g \quad &\text{(multiplication by $4r^2$)}
> \end{aligned}$$
>
> $$\boxed{4r^2\,\ddot x + 9\nu\,\dot x = 2r^2 g, \qquad x(0) = 0, \quad \dot x(0) = 0}$$
>
> **Units:** $[\mathrm{L^2}][\mathrm{L\,T^{-2}}] = [\mathrm{L^2\,T^{-1}}][\mathrm{L\,T^{-1}}] = [\mathrm{L^2}][\mathrm{L\,T^{-2}}]$, all $[\mathrm{L^3\,T^{-2}}]$; the reaction $\mathbf R$ would be $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** one linear equation with constant coefficients for the one unknown; the mass and the fluid density have dropped out, only the radius, the kinematic viscosity and gravity remain, and the effective gravity is half of the real one.

> [!derivation] Rate constant and terminal velocity
> **Law:** the terminal state is the motion with zero acceleration, where the net force vanishes
> **Source:** Notes.pdf, Eq. 4.4; Problems.pdf, p. 9
>
> $$\begin{aligned}
> \gamma &\equiv \frac{9\nu}{4r^2} \quad &\text{(coefficient of the rate in the equation divided by $4r^2$)} \\
> 0 &= \frac{g}{2} - \gamma\,v_t \quad &\text{(zero acceleration at the constant speed $v_t$)} \\
> v_t &= \frac{g}{2\gamma} = \frac{g}{2}\cdot\frac{4r^2}{9\nu} = \frac{2r^2 g}{9\nu} \quad &\text{(solution for $v_t$; $\gamma$ substituted)} \\
> \ddot x &= \gamma\left(v_t - \dot x\right) \quad &\text{(equation of motion written with $\gamma$ and $v_t$, since $g/2 = \gamma v_t$)}
> \end{aligned}$$
>
> $$\boxed{\gamma = \frac{9\nu}{4r^2}, \qquad v_t = \frac{2r^2 g}{9\nu}, \qquad \frac{dv}{dt} = \gamma\left(v_t - v\right)}$$
>
> **Units:** $[\gamma] = [\mathrm{L^2\,T^{-1}}]/[\mathrm{L^2}] = [\mathrm{T^{-1}}]$; $[v_t] = [\mathrm{L^2}][\mathrm{L\,T^{-2}}]/[\mathrm{L^2\,T^{-1}}] = [\mathrm{L\,T^{-1}}]$; the rate equation $[\mathrm{T^{-1}}][\mathrm{L\,T^{-1}}] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the terminal velocity grows with the square of the radius and falls with the viscosity; the rate constant is the inverse of the time scale on which the speed approaches it.

> [!derivation] Sign of the velocity during the fall
> **Law:** Newton's second law with the drag written for either sign of the velocity; uniqueness for a smooth right-hand side (extension, not in Notes.pdf)
> **Source:** Notes.pdf, Eq. 4.6; Problems.pdf, p. 9
>
> The drag of the statement is minus its magnitude times the unit vector of the velocity, so for a velocity $v\,\mathbf i$ of either sign it is minus the factor $\tfrac12\rho S C_D$ times $|v|$ times $v$ along $\mathbf i$. The law below uses no assumption on the sign of $v$.
>
> $$\begin{aligned}
> m\,\frac{dv}{dt} &= m g - \tfrac12\rho S C_D\,|v|\,v \quad &\text{($\mathbf i$ component of the second law; $\mathbf F_D = -\tfrac12\rho v^2 S C_D\,v\,\mathbf i/|v|$)} \\
> \frac{dv}{dt} &= g - \frac{\rho S C_D}{2m}\,|v|\,v \quad &\text{(division by $m$)} \\
> v \le 0 \ \Rightarrow\ \frac{dv}{dt} &= g + \frac{\rho S C_D}{2m}\,v^2 \ge g \gt 0 \quad &\text{($|v|\,v = -v^2$; the velocity cannot become or stay non-positive)} \\
> v(0) = 0,\ \ \frac{dv}{dt}\Big|_{t = 0} &= g \gt 0 \ \Rightarrow\ v(t) \gt 0 \ \text{for small}\ t \gt 0 \quad &\text{(initial condition; positive initial rate)} \\
> v(t_1) = 0,\ t_1 \gt 0 \ \Rightarrow\ \frac{dv}{dt}\Big|_{t_1} &\le 0 \quad &\text{(a first return to zero from positive values; contradicts the third line)} \\
> v(t) \gt 0 \ \Rightarrow\ |v|\,v &= v^2, \quad \frac{dv}{dt} = g - \frac{\rho S C_D}{2m}\,v^2 = \frac{g}{v_t^2}\left(v_t^2 - v^2\right) \quad &\text{(only now the $v^2$ form; terminal speed box)} \\
> v(t) &\equiv v_t \ \text{solves this equation} \quad &\text{(zero right-hand side)} \\
> v(0) = 0 \lt v_t \ \Rightarrow\ v(t) &\lt v_t \ \text{for every}\ t \quad &\text{(two solutions of the same equation cannot cross: uniqueness, extension)} \\
> \frac{dv}{dt} &= \frac{g}{v_t^2}\left(v_t^2 - v^2\right) \gt 0 \quad &\text{(positive right-hand side for $0 \lt v \lt v_t$: the speed grows)}
> \end{aligned}$$
>
> $$\boxed{0 \lt v(t) \lt v_t \quad \text{for every } t \gt 0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ for $v$ and $v_t$; $[\mathrm{L\,T^{-2}}]$ for $g$ and every rate $dv/dt$
> **Meaning:** the ball always falls, so the drag always points up as written in the box of the forces, and the ratio of $v$ to $v_t$ stays inside the interval where the inverse hyperbolic tangent is defined.

### Answers and Checks

#### (a) Terminal velocity

The terminal velocity is the boxed $v_t$ above: the asymptotic state in which drag balances the weight minus the buoyancy.

#### (b) Position as a function of time

> [!derivation] Integration of the velocity
> **Law:** separation of variables, change of variable and Barrow's rule
> **Source:** Notes.pdf, Eq. 4.6; [Lecture 6, Slide 3]
>
> $$\begin{aligned}
> \frac{dv}{v_t - v} &= \gamma\,dt \quad &\text{(separation of variables; $v_t - v \gt 0$ by the sign box)} \\
> \int_0^{v}\frac{dv'}{v_t - v'} &= \gamma\int_0^{t}dt' \quad &\text{(from the release, $t' = 0$ and $v' = 0$, to the current state)} \\
> w &= v_t - v', \quad dw = -dv'; \quad v' = 0 \Rightarrow w = v_t, \quad v' = v \Rightarrow w = v_t - v \quad &\text{(change of variable, its differential and its limits)} \\
> -\int_{v_t}^{v_t - v}\frac{dw}{w} &= \gamma\Big[t'\Big]_0^{t} \quad &\text{(substitution)} \\
> -\Big[\ln w\Big]_{v_t}^{v_t - v} &= \gamma\left(t - 0\right) \quad &\text{(antiderivative $\ln w$, valid for $w \gt 0$; Barrow's rule on the right)} \\
> -\ln\left(v_t - v\right) + \ln v_t &= \gamma t \quad &\text{(Barrow's rule on the left: upper limit minus lower limit)} \\
> \ln\frac{v_t - v}{v_t} &= -\gamma t \quad &\text{(difference of logarithms; sign changed)} \\
> v &= v_t\left(1 - e^{-\gamma t}\right) \quad &\text{(exponential of both sides; solution for $v$)}
> \end{aligned}$$
>
> $$\boxed{v(t) = v_t\left(1 - e^{-\gamma t}\right)}$$
>
> **Units:** $[\gamma t] = [\mathrm{T^{-1}}][\mathrm{T}] = [1]$; $[v] = [v_t] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the speed starts at zero and approaches the terminal velocity exponentially; after one time $1/\gamma$ it has reached about 63 % of it.

> [!derivation] Integration of the position
> **Law:** definition of velocity; change of variable and Barrow's rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 4.6
>
> $$\begin{aligned}
> x(t) - x(0) &= \int_0^t v_t\left(1 - e^{-\gamma t'}\right)dt' \quad &\text{(the velocity is the rate of the position)} \\
> &= v_t\Big[t'\Big]_0^t - v_t\int_0^t e^{-\gamma t'}\,dt' \quad &\text{(linearity of the integral)} \\
> u &= -\gamma t', \quad du = -\gamma\,dt'; \quad t' = 0 \Rightarrow u = 0, \quad t' = t \Rightarrow u = -\gamma t \quad &\text{(change of variable, its differential and its limits)} \\
> \int_0^t e^{-\gamma t'}\,dt' &= -\frac{1}{\gamma}\int_0^{-\gamma t}e^{u}\,du = -\frac{1}{\gamma}\Big[e^{u}\Big]_0^{-\gamma t} \quad &\text{(substitution; antiderivative $e^u$)} \\
> &= -\frac{1}{\gamma}\left(e^{-\gamma t} - 1\right) = \frac{1 - e^{-\gamma t}}{\gamma} \quad &\text{(Barrow's rule)} \\
> x(t) &= v_t\,t - \frac{v_t}{\gamma}\left(1 - e^{-\gamma t}\right) \quad &\text{($x(0) = 0$; both integrals substituted)} \\
> &= \frac{v_t}{\gamma}\left(\gamma t - 1 + e^{-\gamma t}\right) \quad &\text{(common factor $v_t/\gamma$)}
> \end{aligned}$$
>
> $$\boxed{x(t) = \frac{v_t}{\gamma}\left(\gamma t - 1 + e^{-\gamma t}\right), \qquad \gamma = \frac{9\nu}{4r^2}, \quad v_t = \frac{2r^2 g}{9\nu}}$$
>
> **Units:** $[v_t/\gamma] = [\mathrm{L\,T^{-1}}]/[\mathrm{T^{-1}}] = [\mathrm{L}]$; the bracket and $\gamma t$ are dimensionless; $[x] = [\mathrm{L}]$
> **Meaning:** the distance fallen grows first as in a free fall and then linearly at the terminal velocity, with a constant lag of $v_t/\gamma$.

> [!derivation] The position in the form of the official key
> **Law:** algebraic substitution of the rate constant and of the terminal velocity
> **Source:** Problems.pdf, p. 73
>
> $$\begin{aligned}
> \frac{v_t}{\gamma} &= \frac{2r^2 g}{9\nu}\cdot\frac{4r^2}{9\nu} = \frac{2r^2 g}{81\nu^2}\cdot 4r^2 \quad &\text{(product of the two data; $4r^2$ kept apart)} \\
> 4r^2\left(\gamma t - 1 + e^{-\gamma t}\right) &= 9\nu t - 4r^2 + 4r^2 e^{-\gamma t} \quad &\text{($4r^2\gamma = 9\nu$)} \\
> x(t) &= \frac{2r^2 g}{81\nu^2}\left[-4r^2 + 4r^2\exp\left(-\frac{9\nu}{4r^2}t\right) + 9\nu t\right] \quad &\text{(the two lines combined)}
> \end{aligned}$$
>
> $$\boxed{x(t) = \frac{2r^2 g}{81\nu^2}\left[-4r^2 + 4r^2\exp\left(-\frac{9\nu}{4r^2}\,t\right) + 9\nu t\right]}$$
>
> **Units:** $[\mathrm{L^2}][\mathrm{L\,T^{-2}}]/[\mathrm{L^4\,T^{-2}}] = [\mathrm{L^{-1}}]$ for the prefactor, $[\mathrm{L^2}]$ for each term of the bracket, $[\mathrm{L}]$ for $x$; the exponent is dimensionless
> **Meaning:** the same law as above, written term by term as the key prints it.

> [!derivation] Limiting cases: short and long times
> **Law:** Taylor expansion of the exponential; asymptotic behaviour for a large argument
> **Source:** Notes.pdf, Eq. 4.5
>
> $$\begin{aligned}
> e^{-\gamma t} &= 1 - \gamma t + \tfrac12\gamma^2 t^2 + O\!\left(\gamma^3 t^3\right) \quad &\text{(Taylor series for $\gamma t \ll 1$)} \\
> x &\approx \frac{v_t}{\gamma}\cdot\tfrac12\gamma^2 t^2 = \tfrac12\gamma v_t\,t^2 = \tfrac14 g\,t^2 \quad &\text{(the constant and linear terms cancel; $\gamma v_t = g/2$)} \\
> e^{-\gamma t} &\to 0 \quad &\text{($\gamma t \gg 1$)} \\
> x &\approx v_t\,t - \frac{v_t}{\gamma} \quad &\text{(uniform descent with a constant lag)}
> \end{aligned}$$
>
> $$\boxed{\gamma t \ll 1:\ x \approx \tfrac14 g t^2; \qquad \gamma t \gg 1:\ x \approx v_t t - \frac{v_t}{\gamma}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}][\mathrm{T^2}] = [\mathrm{L}]$ and $[\mathrm{L\,T^{-1}}][\mathrm{T}] = [\mathrm{L}]$
> **Meaning:** at first the drag is negligible and the sphere falls freely under the effective gravity $g/2$ (weight minus buoyancy, over the mass); at long times it falls at the terminal velocity.

| Part of the statement | Answer |
| :--- | :--- |
| Equation of motion ($x$ positive downward) | $4r^2\ddot x + 9\nu\dot x = 2r^2 g$ |
| (a) Terminal velocity | $v_t = \dfrac{2r^2 g}{9\nu}$, downward |
| (b) Velocity | $v(t) = v_t\left(1 - e^{-9\nu t/(4r^2)}\right)$ |
| (b) Position, from rest at $O$ | $x(t) = \dfrac{2r^2 g}{81\nu^2}\left[-4r^2 + 4r^2 e^{-9\nu t/(4r^2)} + 9\nu t\right]$ |

**Check against the official key:** Problems.pdf, p. 73, item 15, takes the axis positive downward and the release from rest at the origin, and prints the equation of motion and the trajectory written in the last two rows of the table, term by term: **match**. The terminal velocity, not printed in the key, is the slope of that trajectory at long times. A Runge-Kutta integration of the equation of motion with unit values of the radius, the kinematic viscosity and gravity gives a distance of 0.34678 m at the time 2 s, equal to the closed form.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Sphere falling from rest with Stokes drag (Problem 15)", "intro": "Unit values r = 1 m, ν = 1 m²/s, g = 1 m/s² (the values of the numerical check of the solution, which gives x = 0.34678 m at t = 2 s). The axis of the fall, i of the solution, points down the vertical axis of the view, from the release point O. The slider is the time t, and the default t = 0 is the release from rest. The archetype moves its point P uniformly at the terminal velocity; the sphere itself is at the height of the tip of the orange arrow x(t), drawn beside the axis: the position law of the solution, with its velocity v(t) in pink. The readouts are parts (a) and (b) and the two limits.", "params": {"curve": "line", "x0": 0, "y0": 0, "z0": 0, "vx": 0, "vy": 0, "vz": -0.22222222, "rate": 1, "accel": 0, "umin": 0, "umax": 4, "extent": 0.9, "r": 1.0, "nu": 1.0, "g": 1.0}, "defaults": {"u": 0}, "view": "front", "sliders": {"u": {"label": "Time t (s)", "step": 0.01}}, "readouts": [{"label": "(a) Terminal velocity v_t = 2 r² g/(9ν)", "expr": "(2*r^2*g/(9*nu))", "unit": "m/s", "digits": 4}, {"label": "Rate constant γ = 9ν/(4r²)", "expr": "(9*nu/(4*r^2))", "unit": "1/s", "digits": 4}, {"label": "(b) v(t) = v_t (1 − e^(−γt))", "expr": "(2*r^2*g/(9*nu))*(1 - exp(-(9*nu/(4*r^2))*u))", "unit": "m/s", "digits": 4}, {"label": "(b) x(t) = (v_t/γ)(γt − 1 + e^(−γt))", "expr": "((2*r^2*g/(9*nu))/(9*nu/(4*r^2)))*((9*nu/(4*r^2))*u - 1 + exp(-(9*nu/(4*r^2))*u))", "unit": "m", "digits": 4}, {"label": "x(t) as in the key, (2r²g/(81ν²))[−4r² + 4r² e^(−9νt/(4r²)) + 9νt]", "expr": "(2*r^2*g/(81*nu^2))*(-4*r^2 + 4*r^2*exp(-9*nu*u/(4*r^2)) + 9*nu*u)", "unit": "m", "digits": 4}, {"label": "Short times: x ≈ g t²/4", "expr": "g*u^2/4", "unit": "m", "digits": 4}, {"label": "Long times: x ≈ v_t t − v_t/γ", "expr": "(2*r^2*g/(9*nu))*u - (2*r^2*g/(9*nu))/(9*nu/(4*r^2))", "unit": "m", "digits": 4}], "vectors": [{"label": "x(t)", "at": ["-0.17", "0", "0"], "comp": ["0", "0", "-((2*r^2*g/(9*nu))/(9*nu/(4*r^2)))*((9*nu/(4*r^2))*u - 1 + exp(-(9*nu/(4*r^2))*u))"], "scale": 1, "cls": "m3-acc"}, {"label": "v", "at": ["-0.17", "0", "-((2*r^2*g/(9*nu))/(9*nu/(4*r^2)))*((9*nu/(4*r^2))*u - 1 + exp(-(9*nu/(4*r^2))*u))"], "comp": ["0", "0", "-(2*r^2*g/(9*nu))*(1 - exp(-(9*nu/(4*r^2))*u))"], "scale": 1, "cls": "m3-w"}]}

---

