---
type: problem
subject: Engineering Mechanics
unit: 2
id: prob-10
title: "Problem 10: Conservative Force and Potential I"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 10: Conservative Force and Potential I"
heading_solution: "Problem 10: Conservative Force and Potential I"
tags: [engineering-mechanics, problem, topic-2]
---
# Problem 10: Conservative Force and Potential I

## Statement

A particle of mass $m$ moves under a force $\mathbf{F} = -c x^3\mathbf{i}$, where $c$ is a positive constant. Find the potential energy function. If the particle starts from rest at $x = -a$, what is its velocity when it reaches $x = 0$? In the subsequent motion, where does it stop again?

---


## Solution

### Reference Frames, Bases and Coordinates

The particle $P$ moves along a fixed straight line, the axis $Ox$ of an inertial frame. The force of the statement depends only on the abscissa, so the problem is one-dimensional and conservative: the answers follow from the potential energy and from the conservation of mechanical energy (Notes.pdf, Sec. 4.5).

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the centre of force $x = 0$ (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ along the line of motion, $\mathbf j$ and $\mathbf k$ normal to it, right-handed |
| Moving frames | none: the only basis used is $\mathcal B_0$ |
| Coordinate | $x(t)$, abscissa of $P$ on $Ox$ |
| Applied force | $\mathbf F = -c\,x^3\,\mathbf i$ (statement) |
| Data | $m$ [kg] mass; $c \gt  0$ [kg m$^{-2}$ s$^{-2}$] force constant; $a \gt  0$ [m] release distance |
| Initial conditions | $x(0) = -a$, $\dot x(0) = 0$ (released from rest) |
| Hypotheses | the particle slides on a smooth straight guide along $Ox$ (or moves freely along it); every other force (the weight, when the axis $Ox$ is horizontal, and the reaction of the guide) is normal to $\mathbf i$, with resultant $\mathbf R_\perp = R_y\,\mathbf j + R_z\,\mathbf k$ |
| Constraints | $y = 0$, $z = 0$ (two holonomic, bilateral, smooth constraints) |
| Degrees of freedom | 3 Cartesian coordinates minus 2 constraints leave 1, the coordinate $x$ |

### Change of Basis and Position Vector

The view of the figure looks along $\mathbf k$, which points out of the paper (⊙): $\mathbf i$ to the right, $\mathbf j$ up. The particle is drawn at a point of negative abscissa, with the force that pulls it towards $O$.

![[attachments/EM-SOL/p10-axis-basis.svg]]

> [!derivation] The only basis and its change of basis matrix
> **Law:** change of basis matrix between two bases; orthonormality and unit determinant
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15
>
> The problem needs one basis only, $\mathcal B_0$, attached to the inertial frame. The matrix that writes $\mathcal B_0$ in itself has as columns the components of $\mathbf i$, $\mathbf j$, $\mathbf k$ in $\mathcal B_0$, so it is the identity; it is checked like any rotation matrix.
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
> **Meaning:** no rotation is involved; $\mathcal B_0$ is orthonormal and right-handed, and every vector of the problem is written in it.

> [!derivation] Derivatives of the unit vectors of the fixed basis
> **Law:** derivative of a vector of constant modulus that rotates with angular velocity $\boldsymbol\omega$
> **Source:** Notes.pdf, Eq. 1.62
>
> The basis $\mathcal B_0$ is attached to $S_0$, so its angular velocity relative to $S_0$ is the zero vector.
>
> $$\begin{aligned}
> \frac{d\mathbf i}{dt} &= \boldsymbol\omega_{B0} \times \mathbf i \quad &\text{(derivative of a unit vector)} \\
> &= \mathbf 0 \times \mathbf i \quad &\text{($\mathcal B_0$ does not rotate in $S_0$)} \\
> &= (0\cdot 0 - 0\cdot 0)\,\mathbf i + (0\cdot 1 - 0\cdot 0)\,\mathbf j + (0\cdot 0 - 0\cdot 1)\,\mathbf k = \mathbf 0 \quad &\text{(components of the vector product written out)} \\
> \frac{d\mathbf j}{dt} &= \mathbf 0 \times \mathbf j = \mathbf 0, \qquad \frac{d\mathbf k}{dt} = \mathbf 0 \times \mathbf k = \mathbf 0 \quad &\text{(same product with the other two vectors)}
> \end{aligned}$$
>
> $$\boxed{\frac{d\mathbf i}{dt} = \frac{d\mathbf j}{dt} = \frac{d\mathbf k}{dt} = \mathbf 0}$$
>
> **Units:** $[\mathrm{T^{-1}}]$, every component zero
> **Meaning:** the unit vectors of $\mathcal B_0$ are constant, so only the coordinate $x$ changes in time.

> [!derivation] Position vector of the particle
> **Law:** position vector of a point in Cartesian components
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} \quad &\text{(definition of the position vector)} \\
> &= x\,\mathbf i + y\,\mathbf j + z\,\mathbf k \quad &\text{(Cartesian components in $\mathcal B_0$)} \\
> &= x\,\mathbf i \quad &\text{(constraints $y = 0$, $z = 0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = x\,\mathbf i}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** $x$ is a signed distance: negative to the left of $O$, where the particle starts.

### Kinematics

> [!derivation] Velocity and acceleration of the particle
> **Law:** velocity and acceleration as time derivatives of the position vector in $S_0$
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(x\,\mathbf i\right) \quad &\text{(definition of velocity)} \\
> &= \dot x\,\mathbf i + x\,\frac{d\mathbf i}{dt} \quad &\text{(product rule)} \\
> &= \dot x\,\mathbf i \quad &\text{($\mathbf i$ is constant)} \\
> \mathbf a_0^P &= \frac{d}{dt}\left(\dot x\,\mathbf i\right) \quad &\text{(definition of acceleration)} \\
> &= \ddot x\,\mathbf i + \dot x\,\frac{d\mathbf i}{dt} = \ddot x\,\mathbf i \quad &\text{(product rule; $\mathbf i$ is constant)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot x\,\mathbf i, \qquad \mathbf a_0^P = \ddot x\,\mathbf i}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** velocity and acceleration lie along the line of motion; the sign of the rate of $x$ tells the sense of motion.

### Forces and Equations of Motion

The free-body diagram shows the applied force along $\mathbf i$ and the resultant $\mathbf R_\perp$ of the forces normal to the axis. No inertia forces appear because $S_0$ is inertial.

![[attachments/EM-SOL/p10-fbd.svg]]

> [!derivation] Newton's second law projected on the fixed basis
> **Law:** Newton's second law in an inertial frame, projected on $\mathcal B_0$
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.5
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= \mathbf F + \mathbf R_\perp \quad &\text{(sum of the forces on $P$)} \\
> m\,\ddot x\,\mathbf i &= -c\,x^3\,\mathbf i + R_y\,\mathbf j + R_z\,\mathbf k \quad &\text{(kinematics and forces in $\mathcal B_0$)} \\
> \mathbf i:\quad m\,\ddot x &= -c\,x^3 \quad &\text{(dot product with $\mathbf i$)} \\
> \mathbf j, \mathbf k:\quad 0 &= R_y, \qquad 0 = R_z \quad &\text{(dot products with $\mathbf j$ and $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{m\,\ddot x = -c\,x^3, \qquad \mathbf R_\perp = \mathbf 0}$$
>
> **Units:** $[\mathrm{M}][\mathrm{L\,T^{-2}}] = [\mathrm{M\,L^{-2}\,T^{-2}}][\mathrm{L^3}] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the force always points towards $O$ (positive for negative $x$, negative for positive $x$) and grows with the cube of the distance; the forces normal to the axis balance each other (the guide carries the weight, if there is one).

> [!derivation] The force is conservative: potential energy function
> **Law:** in one dimension a force that depends only on position derives from a potential, defined by its work
> **Source:** Notes.pdf, Eq. 4.15; Notes.pdf, Eq. 4.16; [Lecture 2, Slide 14]
>
> The component $F_x(x)$ depends only on $x$, so the elementary work is an exact differential and the potential exists. The reference is taken at the origin.
>
> $$\begin{aligned}
> V_0(x) &= -\int_0^x F_x(x')\,dx' \quad &\text{(definition of the potential, reference $V_0(0) = 0$)} \\
> &= -\int_0^x \left(-c\,x'^3\right)dx' = c\int_0^x x'^3\,dx' \quad &\text{(component of the force of the statement)} \\
> &= c\left[\frac{x'^4}{4}\right]_0^x \quad &\text{(antiderivative of $x'^3$)} \\
> &= c\left(\frac{x^4}{4} - \frac{0^4}{4}\right) = \frac{1}{4}\,c\,x^4 \quad &\text{(Barrow's rule)} \\
> -\frac{dV_0}{dx} &= -\frac{1}{4}\,c\cdot 4x^3 = -c\,x^3 = F_x \quad &\text{(check: the inversion of the definition returns the force)}
> \end{aligned}$$
>
> $$\boxed{V_0(x) = \frac{1}{4}\,c\,x^4}$$
>
> **Units:** $[\mathrm{M\,L^{-2}\,T^{-2}}][\mathrm{L^4}] = [\mathrm{M\,L^2\,T^{-2}}]$, an energy
> **Meaning:** an even, convex well with its minimum at $O$, flatter than a parabola near the origin and steeper far from it.

The potential well and the energy level of the release are drawn below; the turning points are where the level meets the curve.

![[attachments/EM-SOL/p10-potential.svg]]

> [!derivation] First integral: conservation of mechanical energy
> **Law:** the equation of motion multiplied by the velocity is an exact time derivative
> **Source:** Notes.pdf, Eq. 4.21; Notes.pdf, Eq. 4.22; Notes.pdf, Eq. 4.26
>
> $$\begin{aligned}
> m\,\ddot x + c\,x^3 &= 0 \quad &\text{(equation of motion along $\mathbf i$)} \\
> \dot x\left(m\,\ddot x + c\,x^3\right) &= 0 \quad &\text{(multiplication by $\dot x$)} \\
> \frac{d}{dt}\left(\frac{1}{2}m\,\dot x^2\right) &= m\,\dot x\,\ddot x \quad &\text{(chain rule: derivative of $\tfrac12 m u^2$ with $u = \dot x$)} \\
> \frac{d}{dt}V_0(x(t)) &= \frac{dV_0}{dx}\,\frac{dx}{dt} = c\,x^3\,\dot x \quad &\text{(chain rule)} \\
> \frac{d}{dt}\left(\frac{1}{2}m\,\dot x^2 + \frac{1}{4}\,c\,x^4\right) &= 0 \quad &\text{(sum of the two derivatives above)}
> \end{aligned}$$
>
> $$\boxed{E_0 = \frac{1}{2}m\,\dot x^2 + \frac{1}{4}\,c\,x^4 = \text{const}}$$
>
> **Units:** $[\mathrm{M}][\mathrm{L^2\,T^{-2}}] = [\mathrm{M\,L^2\,T^{-2}}]$ for both terms
> **Meaning:** kinetic plus potential energy stays constant; the speed at each position follows from the position alone.

> [!derivation] Mechanical energy of the release
> **Law:** the constant of the energy integral is fixed by the initial conditions
> **Source:** Notes.pdf, Eq. 4.26; Problems.pdf, p. 9
>
> $$\begin{aligned}
> E_0 &= \frac{1}{2}m\,\dot x(0)^2 + \frac{1}{4}\,c\,x(0)^4 \quad &\text{(energy integral at $t = 0$)} \\
> &= \frac{1}{2}m\cdot 0^2 + \frac{1}{4}\,c\,(-a)^4 \quad &\text{(released from rest at $x = -a$)} \\
> &= \frac{1}{4}\,c\,a^4 \quad &\text{($(-a)^4 = a^4$, even power)}
> \end{aligned}$$
>
> $$\boxed{E_0 = \frac{1}{4}\,c\,a^4}$$
>
> **Units:** $[\mathrm{M\,L^{-2}\,T^{-2}}][\mathrm{L^4}] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** all the energy is potential at the release; it turns into kinetic energy as the particle falls into the well.

### Answers and Checks

> [!derivation] Velocity on reaching the origin
> **Law:** conservation of mechanical energy between the release point and the origin
> **Source:** Notes.pdf, Eq. 4.27; [Lecture 2, Slide 20]
>
> $$\begin{aligned}
> \frac{1}{2}m\,\dot x^2 + \frac{1}{4}\,c\,x^4 &= \frac{1}{4}\,c\,a^4 \quad &\text{(energy integral with the energy of the release)} \\
> \frac{1}{2}m\,\dot x^2 + 0 &= \frac{1}{4}\,c\,a^4 \quad &\text{(at $x = 0$)} \\
> \dot x^2 &= \frac{c\,a^4}{2m} \quad &\text{(multiplication by $2/m$)} \\
> |\dot x| &= a^2\sqrt{\frac{c}{2m}} \quad &\text{(square root; $a^4 = (a^2)^2$ with $a^2 \gt  0$)} \\
> \dot x &\gt 0 \quad &\text{(sign: see the sentence below)}
> \end{aligned}$$
>
> Sign: at the release the velocity is zero and the force at $x = -a$ is $c\,a^3\,\mathbf i$, along $+\mathbf i$, so the particle starts moving towards positive $x$. The velocity can vanish again only where the kinetic energy vanishes, that is where the potential equals $E_0$, which happens only at $x = \pm a$; between $-a$ and $0$ it cannot change sign, so it is positive at the origin.
>
> $$\boxed{\mathbf v_0^P(x = 0) = a^2\sqrt{\frac{c}{2m}}\ \mathbf i}$$
>
> **Units:** $[\mathrm{L^2}]\left([\mathrm{M\,L^{-2}\,T^{-2}}]/[\mathrm{M}]\right)^{1/2} = [\mathrm{L^2}][\mathrm{L^{-1}\,T^{-1}}] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the origin is the bottom of the well, so the speed there is the largest speed of the motion.

> [!derivation] Point where the particle stops again
> **Law:** turning points: the kinetic energy vanishes where the potential equals the mechanical energy
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> \frac{1}{4}\,c\,x_s^4 &= \frac{1}{4}\,c\,a^4 \quad &\text{(zero kinetic energy at the stop $x_s$)} \\
> x_s^4 - a^4 &= 0 \quad &\text{(division by $c/4 \gt  0$)} \\
> \left(x_s^2 - a^2\right)\left(x_s^2 + a^2\right) &= 0 \quad &\text{(difference of squares)} \\
> \left(x_s - a\right)\left(x_s + a\right)\left(x_s^2 + a^2\right) &= 0 \quad &\text{(difference of squares again)} \\
> x_s &= \pm a \quad &\text{($x_s^2 + a^2 \gt  0$ has no real root)} \\
> x_s &= +a \quad &\text{(the particle crossed $O$ moving towards positive $x$)}
> \end{aligned}$$
>
> $$\boxed{x_s = +a}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** the motion is allowed only where the potential does not exceed $E_0$, the interval from $-a$ to $+a$; the particle stops at $+a$, is pushed back by the force $-c\,a^3\,\mathbf i$ and oscillates periodically between $-a$ and $+a$.

> [!derivation] Independent check: integration of the equation of motion in the variable x
> **Law:** chain rule on the acceleration, separation of variables and Barrow's rule
> **Source:** Notes.pdf, Eq. 4.22; Notes.pdf, Eq. 4.24
>
> $$\begin{aligned}
> \ddot x &= \frac{d\dot x}{dt} = \frac{d\dot x}{dx}\,\frac{dx}{dt} = v\,\frac{dv}{dx} \quad &\text{(chain rule, with $v = \dot x$ as a function of $x$)} \\
> m\,v\,dv &= -c\,x^3\,dx \quad &\text{(equation of motion times $dx$)} \\
> m\int_0^{v_1} v\,dv &= -c\int_{-a}^{0} x^3\,dx \quad &\text{(from the release, $v = 0$ at $x = -a$, to the origin, $v = v_1$)} \\
> m\left[\frac{v^2}{2}\right]_0^{v_1} &= -c\left[\frac{x^4}{4}\right]_{-a}^{0} \quad &\text{(antiderivatives)} \\
> \frac{1}{2}m\,v_1^2 &= -c\left(0 - \frac{a^4}{4}\right) = \frac{1}{4}\,c\,a^4 \quad &\text{(Barrow's rule)} \\
> v_1^2 &= \frac{c\,a^4}{2m} \quad &\text{(same value as with the energy integral)}
> \end{aligned}$$
>
> $$\boxed{v_1 = a^2\sqrt{\frac{c}{2m}}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the work of the force from $-a$ to $0$ is all converted into kinetic energy, which confirms the result without the potential.

> [!derivation] Limiting cases and symmetry
> **Law:** behaviour of the results for limiting data; parity of the potential
> **Source:** Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> a \to 0:\quad E_0 &= \frac{1}{4}\,c\,a^4 \to 0, \qquad v_1 = a^2\sqrt{\frac{c}{2m}} \to 0 \quad &\text{(released at the equilibrium, it stays at rest)} \\
> c \to 0:\quad v_1 &\to 0 \quad &\text{(no force, no motion from rest)} \\
> m \to \infty:\quad v_1 &\to 0 \quad &\text{(infinite inertia)} \\
> V_0(-x) &= \frac{1}{4}\,c\,(-x)^4 = V_0(x) \quad &\text{(even potential, so the stops are symmetric about $O$)}
> \end{aligned}$$
>
> $$\boxed{\text{the turning points are } \pm a \text{ and the speed at } O \text{ scales as } a^2}$$
>
> **Units:** $E_0$ in $[\mathrm{M\,L^2\,T^{-2}}]$, $v_1$ in $[\mathrm{L\,T^{-1}}]$; each limit keeps these dimensions
> **Meaning:** unlike a linear spring (speed proportional to $a$), the cubic force gives a speed at the origin proportional to $a^2$.

| Part of the statement | Answer |
| :--- | :--- |
| Potential energy function | $V_0(x) = \tfrac14 c\,x^4$ (plus an arbitrary constant; reference $V_0(0) = 0$) |
| Velocity on reaching $x = 0$ | $\mathbf v_0^P = a^2\sqrt{c/(2m)}\ \mathbf i$ |
| Where it stops again | at $x = +a$; afterwards it oscillates between $-a$ and $+a$ |

**Check against the official key:** the solution keys of the course (Problems.pdf, p. 72) print no answer for Problem 10: the entry is empty. The results above are checked independently by the integration in the variable $x$ (same speed at the origin), by the factorisation of the turning-point condition and by the limiting cases; a numerical integration of the equation of motion with unit data reproduces the speed 0.7071 m/s at the origin and the stop at plus 1 m.

> [!example] Interactive simulator
> sim: {"archetype": "oscillator-phase", "title": "Release from rest at x = −a in the well V = c x⁴/4 (Problem 10)", "intro": "Unit values m = 1 kg, c = 1 kg/(m² s²), a = 1 m (the values of the numerical check of the solution). The default is the release from rest at x = −a, at t = 0. The archetype draws a harmonic motion with the same turning points −a and +a and the same speed at the origin (ω_n = a √(c/2m)); the exact motion in the quartic well has those turning points but not that time law. The readouts are the exact results of the solution, evaluated at the drawn x. Keep the damping ratio at zero: the problem has no damping.", "params": {"mode": "free", "wn": 0.70710678, "zeta": 0, "x0": -1, "v0": 0, "tmax": 18, "extent": 2.2, "m": 1, "c": 1, "a": 1}, "defaults": {"t": 0, "zeta": 0}, "readouts": [{"label": "Potential V0 = c x⁴/4 at the drawn x", "expr": "c*x^4/4", "unit": "J", "digits": 4}, {"label": "Force F = −c x³ at the drawn x", "expr": "-c*x^3", "unit": "N", "digits": 4}, {"label": "Energy of the release E0 = c a⁴/4", "expr": "c*a^4/4", "unit": "J", "digits": 4}, {"label": "Speed at the drawn x, √(2(E0 − V0)/m)", "expr": "sqrt(max(2*(c*a^4/4 - c*x^4/4)/m, 0))", "unit": "m/s", "digits": 4}, {"label": "Speed on reaching x = 0, a² √(c/2m)", "expr": "a^2*sqrt(c/(2*m))", "unit": "m/s", "digits": 4}, {"label": "Next stop x_s = +a", "expr": "a", "unit": "m", "digits": 4}]}

---

