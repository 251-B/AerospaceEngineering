---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-26
title: "Problem 26: Heavy Particle on a Rotating Half-Circumference (Moving-Frame Method)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 26: Heavy Particle on a Rotating Half-Circumference (Moving-Frame Method)"
heading_solution: "Problem 26: Heavy Particle on a Rotating Half-Circumference (Moving-Frame Method)"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 26: Heavy Particle on a Rotating Half-Circumference (Moving-Frame Method)

## Statement

A heavy point particle $P$ of mass $m$ is constrained to move without friction along the half-circumference wire of radius $a$ shown in the figure. The wire containing the point particle rotates around the $OY$ axis with constant angular velocity $\boldsymbol{\omega} = \Omega\mathbf{j}$. Initially, the particle is located at $x = 0$ with velocity $v_0$ along the positive $x$ axis.

![[attachments/EM/T5-P26-figure.png]]
*Figure: Half-circumference wire of radius a with lowest point O, ends at x = ±a, rotating about the vertical axis OY; particle of mass m on the wire Source: Problems.pdf, p. 14.*

* **(a)** Determine the number of degrees of freedom of the problem.
* **(b)** Define a convenient moving reference frame with origin in $O$, $OX_1Y_1Z_1$. Express the inertia force that acts on the particle in this moving reference frame.
* **(c)** Express also the components of the weight of the particle with respect to $OX_1Y_1Z_1$.
* **(d)** Determine if there are any equilibrium points.
* **(e)** Reduce the problem to integrals (i.e. quadratures) and determine the value of the reaction force.
* **(f)** Is it possible to use the energy equation? If $\Omega$ were a function of time, would it be possible to use the energy equation? Justify your answer.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ slides without friction on a half-circumference wire of radius $a$ whose lowest point is $O$ and whose ends are at the height $a$, at plus and minus $a$ from the axis (figure of the statement); the wire turns about the vertical axis $OY$ with the constant rate $\Omega$, and the particle starts at $O$ with the speed $v_0$ along the positive $x$ axis (Problems.pdf, p. 14). The statement asks for the degrees of freedom, a moving frame with the inertia force, the weight in that frame, the equilibrium points, the quadrature and the reaction, and the use of the energy equation. The wire is at rest in the frame that turns with it, so the solution works there, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$: $\mathbf i_0$ along $OX$, $\mathbf j_0$ along $OY$ (vertical, up; the $\mathbf j$ of the statement), $\mathbf k_0 = \mathbf i_0\times\mathbf j_0$ (Notes.pdf, Eq. 2.1) |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$, the frame $OX_1Y_1Z_1$ attached to the wire: $\mathbf i_1$ along $OX_1$ in the plane of the wire, $\mathbf j_1 = \mathbf j_0$ the axis of rotation, $\mathbf k_1 = \mathbf i_1\times\mathbf j_1$ normal to the plane of the wire; it coincides with $S_0$ at $t = 0$ and turns by $\Omega t$ about $\mathbf j_0$ |
| Wire basis | $\mathcal B_2 = \{\mathbf e_t, \mathbf e_n, \mathbf k_1\}$: unit tangent in the sense of growing $\theta$, principal normal (from $P$ towards the centre $C$) and the normal to the plane |
| Coordinate | $\theta$, the angle at the centre $C$ (at the height $a$ above $O$) from the downward vertical $CO$ to $CP$, positive towards $+\mathbf i_1$; $-\pi/2 \le \theta \le \pi/2$ on the wire |
| Constraints | $P$ in the plane of the wire and at the distance $a$ from $C$: two holonomic, smooth, bilateral constraints, fixed in $S_1$ (rheonomic in $S_0$) |
| Data | $m$ [kg], $a$ [m], $g$ [m s$^{-2}$], $v_0$ [m s$^{-1}$], $\Omega$ [rad s$^{-1}$] |
| Initial state | $\theta(0) = 0$ (the particle at $O$), absolute velocity $v_0\,\mathbf i_0$ |
| Unknowns | $\theta(t)$; the reaction $\mathbf N = N_n\,\mathbf e_n + N_b\,\mathbf k_1$ (normal subspace of a curve, Notes.pdf, Eq. 6.16) |
| Applied force | weight $-mg\,\mathbf j_0$ |
| Inertia forces (in $S_1$) | of the origin, Euler, centrifugal and Coriolis (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial, uniform gravity, smooth wire (no tangential reaction), the rotation of the wire imposed from outside |

#### (a) Degrees of freedom

> [!derivation] Number of degrees of freedom
> **Law:** coordinates of a free particle minus independent holonomic constraints
> **Source:** Notes.pdf, Sec. 2.7; Notes.pdf, Sec. 6.5; Problems.pdf, p. 14
>
> In $S_1$ the two constraints are the plane of the wire and the circle of centre $C$; written with the components $x_1$, $y_1$, $z_1$ of the position in $\mathcal B_1$ they are independent, because one fixes $z_1$ and the other involves $x_1$ and $y_1$ only.
>
> $$\begin{aligned}
> z_1 &= 0 \quad &\text{(plane of the wire)} \\
> x_1^2 + \left(y_1 - a\right)^2 - a^2 &= 0 \quad &\text{(circle of centre $C$ and radius $a$)} \\
> 3 - 2 &= 1 \quad &\text{(coordinates minus constraints)}
> \end{aligned}$$
>
> $$\boxed{\text{one degree of freedom, the angle } \theta(t)}$$
>
> **Units:** $[x_1^2] = [a^2] = [\mathrm{L^2}]$
> **Meaning:** the angle $\Omega t$ of the wire is prescribed, a known function of time, so it adds no degree of freedom.

### Change of Basis and Position Vector

![[attachments/EM-SOL/p26-top-view.svg]]

> [!derivation] Basis of the turning wire: rotation by Omega t about j0
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf j_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf k_0$, the cross product of $\mathbf i_0$ and $\mathbf j_0$, points down the page (right-hand rule: fingers from $\mathbf i_0$, to the right, towards $\mathbf j_0$, towards the reader; the thumb goes down the page), so minus $\mathbf k_0$ points up the page. A positive $\Omega$ turns the wire counterclockwise in this view. $\mathbf i_1$ is $\mathbf i_0$ turned by $\Omega t$: hypotenuse 1, adjacent leg $\cos\Omega t$ along $\mathbf i_0$, opposite leg $\sin\Omega t$ up the page, that is along minus $\mathbf k_0$ (the minus sign). $\mathbf k_1$ is $\mathbf k_0$ (down the page) turned by the same angle: adjacent leg $\cos\Omega t$ along $\mathbf k_0$, opposite leg $\sin\Omega t$ along plus $\mathbf i_0$.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\Omega t\,\mathbf i_0 - \sin\Omega t\,\mathbf k_0 \quad &\text{(right triangle of $\mathbf i_1$: opposite leg on $-\mathbf k_0$)} \\
> \mathbf j_1 &= \mathbf j_0, \quad \mathbf k_1 = \sin\Omega t\,\mathbf i_0 + \cos\Omega t\,\mathbf k_0 \quad &\text{(axis of the rotation; right triangle of $\mathbf k_1$)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\Omega t\cos\Omega t - \sin\Omega t\left(-\sin\Omega t\right)\right) = 1 \quad &\text{(expansion along the second row, cofactor sign $(-1)^{2+2}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\Omega t + \sin^2\Omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{13} = -\cos\Omega t\sin\Omega t + \sin\Omega t\cos\Omega t = 0 \quad &\text{(rows times rows; row 2 is the unit row of $\mathbf j_0$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\Omega t & 0 & \sin\Omega t \cr 0 & 1 & 0 \cr -\sin\Omega t & 0 & \cos\Omega t \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[\Omega t] = [1]$
> **Meaning:** it is the matrix of Eq. 1.19 with the angle $\Omega t$; $\mathbf k_1$ stays horizontal and normal to the plane of the wire.

![[attachments/EM-SOL/p26-wire-plane.svg]]

> [!derivation] Position vector and wire basis in the plane of the wire
> **Law:** position as a sum of segments; right triangle of the radius $CP$; relation with the standard polar angle; rotation in the plane and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 2.9; Notes.pdf, Eq. 3.16; Problems.pdf, p. 14
>
> The plane of the wire, fixed in $S_1$, is drawn with $\mathbf i_1$ to the right and $\mathbf j_1$ up, so $\mathbf k_1$ points out of the paper (⊙). From $O$ to $P$ we pass through the centre $C$, because the distance from $C$ is the one that stays constant. Let $F$ be the point of the axis at the height of $P$: in the shaded right triangle $CFP$ the hypotenuse is $a$, the leg opposite to $\theta$ is $FP$, of length $a\sin\theta$, along $\mathbf i_1$, and the leg adjacent to $\theta$ is $CF$, of length $a\cos\theta$, pointing down, along minus $\mathbf j_1$ (the minus sign: $\theta$ is measured from the downward vertical). The standard polar angle about $C$, measured from $\mathbf i_1$ counterclockwise, is $\theta - \pi/2$.
>
> $$\begin{aligned}
> \mathbf r_0^O &= \mathbf 0, \quad \mathbf r_0^P = \mathbf r_1^P = \overrightarrow{OC} + \overrightarrow{CP} \quad &\text{(origin of $S_1$ at the fixed $O$; Eq. 3.16)} \\
> \overrightarrow{OC} &= a\,\mathbf j_1, \quad \overrightarrow{CP} = a\sin\theta\,\mathbf i_1 - a\cos\theta\,\mathbf j_1 \quad &\text{(centre on the axis; legs of $CFP$)} \\
> \cos\left(\theta - \tfrac{\pi}{2}\right) &= \cos\theta\cos\tfrac{\pi}{2} + \sin\theta\sin\tfrac{\pi}{2} = \sin\theta, \quad \sin\left(\theta - \tfrac{\pi}{2}\right) = \sin\theta\cos\tfrac{\pi}{2} - \cos\theta\sin\tfrac{\pi}{2} = -\cos\theta \quad &\text{(difference formulas: the standard form gives the same $\overrightarrow{CP}$)} \\
> \mathbf r_1^P &= a\sin\theta\,\mathbf i_1 + a\left(1 - \cos\theta\right)\mathbf j_1 \quad &\text{(sum, grouped by unit vector)} \\
> \frac{d\mathbf r_1^P}{d\theta} &= a\cos\theta\,\mathbf i_1 + a\sin\theta\,\mathbf j_1, \quad \left|\frac{d\mathbf r_1^P}{d\theta}\right| = a \quad &\text{($\tfrac{d}{d\theta}\sin\theta = \cos\theta$, $\tfrac{d}{d\theta}(1 - \cos\theta) = \sin\theta$)} \\
> \mathbf e_t &= \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1, \quad \mathbf e_n = \frac{d\mathbf e_t}{d\theta} = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1 \quad &\text{(Eq. 2.9; $\mathbf e_n$ is minus $\overrightarrow{CP}/a$: towards $C$)} \\
> \det[{}_1R_2] &= (+1)\cdot 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1, \quad \mathbf e_t\cdot\mathbf e_n = -\cos\theta\sin\theta + \sin\theta\cos\theta = 0 \quad &\text{(third row; columns orthogonal)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = a\sin\theta\,\mathbf i_1 + a\left(1 - \cos\theta\right)\mathbf j_1, \quad [{}_1R_2] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_1R_2] = 1}$$
>
> **Units:** $[a] = [\mathrm{L}]$; direction cosines dimensionless
> **Meaning:** $\theta$ zero is the lowest point $O$ and $\theta$ equal to $\pi/2$ the end of the wire at the height $a$; the distance of $P$ to the axis is the horizontal leg $a\sin\theta$.

### Kinematics

> [!derivation] Motion of the turning frame and derivatives of the unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector of a turning basis; chain rule
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9; [Lecture 5, Slide 16]
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \Omega\,\mathbf j_1, \quad \boldsymbol\alpha_{10} = \dot\Omega\,\mathbf j_1 = \mathbf 0, \quad \mathbf a_0^O = \mathbf 0 \quad &\text{(simple rotation about the fixed vertical; $\Omega$ constant; $O$ fixed)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \Omega\,\mathbf j_1\times\mathbf i_1 = -\Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \mathbf 0, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \Omega\,\mathbf j_1\times\mathbf k_1 = \Omega\,\mathbf i_1 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(\cos\Omega t\,\mathbf i_0 - \sin\Omega t\,\mathbf k_0\right) &= -\Omega\sin\Omega t\,\mathbf i_0 - \Omega\cos\Omega t\,\mathbf k_0 = -\Omega\,\mathbf k_1 \quad &\text{(check: chain rule on the components of $\mathbf i_1$)} \\
> \left.\frac{d\mathbf e_t}{dt}\right|_1 &= \frac{d\mathbf e_t}{d\theta}\,\dot\theta = \dot\theta\,\mathbf e_n \quad &\text{(chain rule; $\mathbf i_1$, $\mathbf j_1$ constant in $S_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = -\Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \Omega\,\mathbf i_1, \quad \left.\frac{d\mathbf e_t}{dt}\right|_1 = \dot\theta\,\mathbf e_n}$$
>
> **Units:** $[\Omega] = [\dot\theta] = [\mathrm{T^{-1}}]$
> **Meaning:** in $S_1$ only the wire basis turns, with the particle; in $S_0$ the whole plane of the wire turns about the vertical as well.

> [!derivation] Relative velocity and relative acceleration
> **Law:** time derivatives in $S_1$; chain rule and product rule
> **Source:** Notes.pdf, Eq. 3.7; Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24
>
> $$\begin{aligned}
> \mathbf v_1^P &= a\cos\theta\,\dot\theta\,\mathbf i_1 + a\sin\theta\,\dot\theta\,\mathbf j_1 = a\dot\theta\,\mathbf e_t \quad &\text{(chain rule on the components)} \\
> \mathbf a_1^P &= a\ddot\theta\,\mathbf e_t + a\dot\theta\left.\frac{d\mathbf e_t}{dt}\right|_1 = a\ddot\theta\,\mathbf e_t + a\dot\theta^2\,\mathbf e_n \quad &\text{(product rule)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_1^P = a\dot\theta\,\mathbf e_t, \qquad \mathbf a_1^P = a\ddot\theta\,\mathbf e_t + a\dot\theta^2\,\mathbf e_n}$$
>
> **Units:** $[a\dot\theta] = [\mathrm{L\,T^{-1}}]$; $[a\ddot\theta] = [a\dot\theta^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** in $S_1$ the particle moves on a fixed circle: a tangential acceleration and a centripetal one towards $C$.

> [!derivation] Absolute velocity and acceleration: transport, Coriolis and centripetal terms
> **Law:** time derivative in $S_0$ of the position written in the turning basis; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.20; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> $$\begin{aligned}
> \mathbf v_0^P &= \left.\frac{d}{dt}\right|_0\left(a\sin\theta\,\mathbf i_1 + a(1 - \cos\theta)\,\mathbf j_1\right) = a\dot\theta\cos\theta\,\mathbf i_1 + a\dot\theta\sin\theta\,\mathbf j_1 + a\sin\theta\left(-\Omega\,\mathbf k_1\right) \quad &\text{(product rule; chain rule; derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> &= \underbrace{a\dot\theta\,\mathbf e_t}_{\mathbf v_1^P} + \underbrace{\left(-\Omega a\sin\theta\,\mathbf k_1\right)}_{\boldsymbol\omega_{10}\times\mathbf r_1^P} \quad &\text{(grouped; $\Omega\,\mathbf j_1\times a\sin\theta\,\mathbf i_1 = -\Omega a\sin\theta\,\mathbf k_1$)} \\
> \left.\frac{d\mathbf v_1^P}{dt}\right|_0 &= \frac{d}{dt}\left(a\dot\theta\cos\theta\right)\mathbf i_1 + \frac{d}{dt}\left(a\dot\theta\sin\theta\right)\mathbf j_1 + a\dot\theta\cos\theta\left(-\Omega\,\mathbf k_1\right) = \mathbf a_1^P - \Omega a\dot\theta\cos\theta\,\mathbf k_1 \quad &\text{(components in $S_1$ plus the turning of $\mathbf i_1$)} \\
> \left.\frac{d}{dt}\right|_0\left(-\Omega a\sin\theta\,\mathbf k_1\right) &= -\Omega a\dot\theta\cos\theta\,\mathbf k_1 - \Omega^2a\sin\theta\,\mathbf i_1 \quad &\text{(chain rule; derivative of $\mathbf k_1$)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P &= 2\Omega a\dot\theta\,\mathbf j_1\times\left(\cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1\right) = -2\Omega a\dot\theta\cos\theta\,\mathbf k_1 \quad &\text{(the two $\mathbf k_1$ terms above)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \Omega\,\mathbf j_1\times\left(-\Omega a\sin\theta\,\mathbf k_1\right) = -\Omega^2a\sin\theta\,\mathbf i_1 \quad &\text{(the $\mathbf i_1$ term above; $\mathbf j_1\times\mathbf k_1 = \mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = a\dot\theta\,\mathbf e_t - \Omega a\sin\theta\,\mathbf k_1, \qquad \mathbf a_0^P = a\ddot\theta\,\mathbf e_t + a\dot\theta^2\,\mathbf e_n - 2\Omega a\dot\theta\cos\theta\,\mathbf k_1 - \Omega^2a\sin\theta\,\mathbf i_1}$$
>
> **Units:** every acceleration term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the Coriolis acceleration is normal to the plane of the wire and appears because the distance to the axis changes while the plane turns; the centripetal one points horizontally to the axis.

### Forces and Equations of Motion

The free-body diagram of the particle in $S_1$ shows, in the plane of the wire, the weight, the reaction along $\mathbf e_n$ and the centrifugal force (horizontal, away from the axis); normal to the plane, the reaction along $\mathbf k_1$ and the Coriolis force. The inertia force of the origin and the Euler force vanish ($O$ fixed, $\Omega$ constant).

![[attachments/EM-SOL/p26-fbd.svg]]

#### (b) Inertia force in the moving frame

> [!derivation] Inertia forces on the particle in the turning frame
> **Law:** inertia forces of a non-inertial frame, each vector product expanded
> **Source:** Notes.pdf, Eq. 4.62; [Lecture 5, Slide 28]; Problems.pdf, p. 14
>
> $$\begin{aligned}
> \mathbf F_A &= -m\,\mathbf a_0^O = \mathbf 0, \quad \mathbf F_E = -m\,\boldsymbol\alpha_{10}\times\mathbf r_1^P = \mathbf 0 \quad &\text{($O$ fixed; $\boldsymbol\alpha_{10}$ zero)} \\
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = m\Omega^2a\sin\theta\,\mathbf i_1 \quad &\text{(centripetal term of the composition box times $-m$)} \\
> \mathbf F_{COR} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = 2m\Omega a\dot\theta\cos\theta\,\mathbf k_1 \quad &\text{(Coriolis term times $-m$)} \\
> \mathbf i_1\cdot\mathbf e_t &= \cos\theta, \quad \mathbf i_1\cdot\mathbf e_n = -\sin\theta \quad &\text{(components of the wire basis)} \\
> \mathbf F_C &= m\Omega^2a\sin\theta\cos\theta\,\mathbf e_t - m\Omega^2a\sin^2\theta\,\mathbf e_n \quad &\text{(projected on the wire basis)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_i = \mathbf F_C + \mathbf F_{COR} = m\Omega^2a\sin\theta\,\mathbf i_1 + 2m\Omega a\dot\theta\cos\theta\,\mathbf k_1}$$
>
> **Units:** $[m\Omega^2a] = [m\Omega a\dot\theta] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the centrifugal force is horizontal, away from the axis, and proportional to the distance $a\sin\theta$; the Coriolis force is normal to the plane of the wire, along plus $\mathbf k_1$ while $\theta$ grows (the factor $\cos\theta$ is positive on the whole wire).

#### (c) Weight in the moving frame

> [!derivation] Components of the weight
> **Law:** the axis of rotation is the vertical, so $\mathbf j_1$ is the vertical at every instant
> **Source:** Notes.pdf, Eq. 1.19; Problems.pdf, p. 14
>
> $$\begin{aligned}
> \mathbf W &= -mg\,\mathbf j_0 = -mg\,\mathbf j_1 \quad &\text{(second column of $[{}_0R_1]$: $\mathbf j_1 = \mathbf j_0$)} \\
> \mathbf W\cdot\mathbf e_t &= -mg\sin\theta, \quad \mathbf W\cdot\mathbf e_n = -mg\cos\theta, \quad \mathbf W\cdot\mathbf k_1 = 0 \quad &\text{($\mathbf j_1\cdot\mathbf e_t = \sin\theta$, $\mathbf j_1\cdot\mathbf e_n = \cos\theta$)}
> \end{aligned}$$
>
> $$\boxed{W_{X_1} = 0, \quad W_{Y_1} = -mg, \quad W_{Z_1} = 0}$$
>
> **Units:** $[mg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the weight keeps the same components in the turning frame, because it lies along the axis of the rotation.

#### Equation of motion

> [!derivation] Newton's second law in the turning frame, projected on the wire basis
> **Law:** Newton's second law in a non-inertial frame with the inertia forces; reaction of a smooth curve
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.16; Notes.pdf, Eq. 6.17; Notes.pdf, Eq. 6.18; Notes.pdf, Eq. 6.19; [Lecture 5, Slide 28]
>
> $$\begin{aligned}
> m\,\mathbf a_1^P &= \mathbf W + N_n\,\mathbf e_n + N_b\,\mathbf k_1 + \mathbf F_C + \mathbf F_{COR} \quad &\text{(Eq. 4.63)} \\
> \mathbf e_t:\ ma\ddot\theta &= -mg\sin\theta + m\Omega^2a\sin\theta\cos\theta \quad &\text{(tangent: no reaction, no Coriolis force)} \\
> \mathbf e_n:\ ma\dot\theta^2 &= -mg\cos\theta + N_n - m\Omega^2a\sin^2\theta \quad &\text{(in the plane, towards $C$)} \\
> \mathbf k_1:\ 0 &= N_b + 2m\Omega a\dot\theta\cos\theta \quad &\text{(normal to the plane: no relative motion there)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta = \sin\theta\left(\Omega^2\cos\theta - \frac{g}{a}\right), \qquad N_n = ma\dot\theta^2 + mg\cos\theta + m\Omega^2a\sin^2\theta, \qquad N_b = -2m\Omega a\dot\theta\cos\theta}$$
>
> **Units:** $[g/a] = [\Omega^2] = [\mathrm{T^{-2}}]$; $[N_n] = [N_b] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** three scalar equations for the three unknowns $\theta$, $N_n$ and $N_b$: the tangent equation is the equation of motion, the other two give the reaction afterwards.

### Answers and Checks

#### (d) Equilibrium points

> [!derivation] Relative equilibria on the wire
> **Law:** relative rest in the tangent equation
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> \dot\theta = 0,\ \ddot\theta = 0:\quad \sin\theta\left(\Omega^2\cos\theta - \frac{g}{a}\right) &= 0 \quad &\text{(tangent equation at rest)} \\
> \sin\theta = 0 &\Rightarrow \theta = 0 \quad &\text{(the only zero of the sine between $-\pi/2$ and $\pi/2$)} \\
> \cos\theta_e &= \frac{g}{a\Omega^2} \quad &\text{(second factor)} \\
> 0 \lt \frac{g}{a\Omega^2} \lt 1 &\iff \Omega^2 \gt \frac{g}{a} \quad &\text{(a solution with $0 \lt |\theta_e| \lt \pi/2$ exists)} \\
> \theta = \pm\frac{\pi}{2}:\quad \ddot\theta &= \pm 1\cdot\left(0 - \frac{g}{a}\right) \ne 0 \quad &\text{(the ends of the wire are not equilibria)}
> \end{aligned}$$
>
> $$\boxed{\theta = 0 \ \text{for every } \Omega; \qquad \theta = \pm\arccos\frac{g}{a\Omega^2} \ \text{only if } \Omega^2 \gt \frac{g}{a}}$$
>
> **Units:** $[g/(a\Omega^2)] = [1]$
> **Meaning:** yes, there are equilibria: the bottom always, and two symmetric points off the axis above the critical rate, where the tangential pull of the weight towards the bottom balances the tangential push of the centrifugal force.

#### (e) Quadrature and reaction force

> [!derivation] Initial relative rate
> **Law:** composition of velocities at the initial instant
> **Source:** Notes.pdf, Eq. 3.20; Problems.pdf, p. 14
>
> $$\begin{aligned}
> \mathbf v_0^P(0) &= a\dot\theta(0)\,\mathbf e_t(0) - \Omega a\sin 0\,\mathbf k_1 = a\dot\theta(0)\left(\cos 0\,\mathbf i_1 + \sin 0\,\mathbf j_1\right) \quad &\text{(velocity box; $\theta(0) = 0$)} \\
> &= a\dot\theta(0)\,\mathbf i_0 = v_0\,\mathbf i_0 \quad &\text{($\mathbf i_1 = \mathbf i_0$ at $t = 0$; initial condition)}
> \end{aligned}$$
>
> $$\boxed{\theta(0) = 0, \qquad \dot\theta(0) = \frac{v_0}{a}}$$
>
> **Units:** $[v_0/a] = [\mathrm{T^{-1}}]$
> **Meaning:** at $O$ the particle is on the axis, so the transport velocity is zero and the given velocity is the relative one.

> [!derivation] First integral and quadrature
> **Law:** the tangent equation multiplied by the rate is an exact derivative (chain rule); Barrow's rule; separation of variables
> **Source:** Notes.pdf, Eq. 4.22; Notes.pdf, Eq. 4.44; [Lecture 5, Slide 29]
>
> $$\begin{aligned}
> ma^2\dot\theta\ddot\theta + mga\sin\theta\,\dot\theta - m\Omega^2a^2\sin\theta\cos\theta\,\dot\theta &= 0 \quad &\text{(tangent equation times $ma\dot\theta$)} \\
> \frac{d}{dt}\left(\tfrac12 ma^2\dot\theta^2\right) &= ma^2\dot\theta\ddot\theta, \quad \frac{d}{dt}\left(-mga\cos\theta\right) = mga\sin\theta\,\dot\theta \quad &\text{(chain rule)} \\
> \frac{d}{dt}\left(-\tfrac12 m\Omega^2a^2\sin^2\theta\right) &= -m\Omega^2a^2\sin\theta\cos\theta\,\dot\theta \quad &\text{(chain rule on $\sin^2\theta$)} \\
> \left[\tfrac12 ma^2\dot\theta^2 - mga\cos\theta - \tfrac12 m\Omega^2a^2\sin^2\theta\right]_0^t &= 0 \quad &\text{(the sum is constant; Barrow's rule)} \\
> \tfrac12 ma^2\dot\theta^2 - mga\cos\theta - \tfrac12 m\Omega^2a^2\sin^2\theta &= \tfrac12 mv_0^2 - mga \quad &\text{(value at $t = 0$: $\theta = 0$, $a\dot\theta = v_0$)} \\
> \dot\theta^2 &= \frac{v_0^2}{a^2} - \frac{2g}{a}\left(1 - \cos\theta\right) + \Omega^2\sin^2\theta \quad &\text{(multiplied by $2/(ma^2)$)} \\
> dt &= \frac{d\theta}{\sqrt{v_0^2/a^2 - (2g/a)(1 - \cos\theta) + \Omega^2\sin^2\theta}} \quad &\text{(positive root, $\dot\theta(0) \gt 0$; variables separated)}
> \end{aligned}$$
>
> $$\boxed{t = \int_0^{\theta}\frac{d\theta'}{\sqrt{\dfrac{v_0^2}{a^2} - \dfrac{2g}{a}\left(1 - \cos\theta'\right) + \Omega^2\sin^2\theta'}} \quad \text{(until the first turning point or the end of the wire)}}$$
>
> **Units:** every term of the radicand $[\mathrm{T^{-2}}]$; the integral is a time
> **Meaning:** the motion is reduced to one integral; the particle turns back where the radicand vanishes, or reaches the end of the wire if it stays positive up to $\theta$ equal to $\pi/2$.

> [!derivation] Reaction force as a function of the angle
> **Law:** normal equations of the turning frame with the squared rate eliminated through the first integral
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.18; Notes.pdf, Eq. 6.19
>
> $$\begin{aligned}
> N_n &= ma\dot\theta^2 + mg\cos\theta + m\Omega^2a\sin^2\theta \quad &\text{(equation along $\mathbf e_n$)} \\
> &= \frac{mv_0^2}{a} - 2mg\left(1 - \cos\theta\right) + m\Omega^2a\sin^2\theta + mg\cos\theta + m\Omega^2a\sin^2\theta \quad &\text{(squared rate of the first integral times $ma$)} \\
> &= \frac{mv_0^2}{a} + mg\left(3\cos\theta - 2\right) + 2m\Omega^2a\sin^2\theta \quad &\text{(terms collected)} \\
> N_b &= -2m\Omega a\dot\theta\cos\theta = \mp 2m\Omega a\cos\theta\sqrt{\frac{v_0^2}{a^2} - \frac{2g}{a}\left(1 - \cos\theta\right) + \Omega^2\sin^2\theta} \quad &\text{(equation along $\mathbf k_1$; upper sign while $\theta$ grows)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N = \left[\frac{mv_0^2}{a} + mg\left(3\cos\theta - 2\right) + 2m\Omega^2a\sin^2\theta\right]\mathbf e_n - 2m\Omega a\dot\theta\cos\theta\,\mathbf k_1, \quad \mathbf e_n = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1}$$
>
> **Units:** $[mv_0^2/a] = [mg] = [m\Omega^2a] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the in-plane part carries the weight, the centrifugal push and the centripetal need of the circle; the part normal to the plane points along minus $\mathbf k_1$ while $\theta$ grows, against the Coriolis force.

#### (f) Energy equation

> [!derivation] Energy in the turning frame with constant and with variable Omega
> **Law:** power of each force on the relative velocity; potentials as minus the work along the wire, with Barrow's rule; product rule
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Eq. 4.14; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> With constant $\Omega$ the energy in $S_1$ is conserved for two reasons. First, the forces that do no work in $S_1$: the reaction, because the wire is smooth and at rest in $S_1$, so the reaction is normal to the relative velocity; the Coriolis force, always normal to the relative velocity; the force of the origin and the Euler force, which vanish. Second, the forces that do work have potentials that depend on the position only: the weight, and the centrifugal force because $\Omega$ is constant. Along the wire the displacement is $a\,\mathbf e_t\,d\theta'$. With $\Omega(t)$ the Euler force appears; it is normal to the plane, so it still does no work, but the centrifugal potential now depends on time.
>
> $$\begin{aligned}
> \mathbf N\cdot\mathbf v_1^P &= a\dot\theta\left(N_n\,\mathbf e_n + N_b\,\mathbf k_1\right)\cdot\mathbf e_t = 0, \quad \mathbf F_{COR}\cdot\mathbf v_1^P = 2m\Omega a^2\dot\theta^2\cos\theta\,\mathbf k_1\cdot\mathbf e_t = 0 \quad &\text{(no power in $S_1$)} \\
> V_C(\theta) - V_C(0) &= -\int_0^{\theta}m\Omega^2a\sin\theta'\,\mathbf i_1\cdot\mathbf e_t\,a\,d\theta' = -m\Omega^2a^2\left[\tfrac12\sin^2\theta'\right]_0^{\theta} = -\tfrac12 m\Omega^2a^2\sin^2\theta \quad &\text{(Eq. 4.14; antiderivative $\tfrac12\sin^2\theta'$; Barrow's rule)} \\
> V_g(\theta) - V_g(0) &= -\int_0^{\theta}\left(-mg\,\mathbf j_1\right)\cdot\mathbf e_t\,a\,d\theta' = mga\left[-\cos\theta'\right]_0^{\theta} = mga\left(1 - \cos\theta\right) \quad &\text{(Eq. 4.14; antiderivative $-\cos\theta'$; Barrow's rule)} \\
> E_1^P &= \tfrac12 ma^2\dot\theta^2 + mga\left(1 - \cos\theta\right) - \tfrac12 m\Omega^2a^2\sin^2\theta = \tfrac12 mv_0^2 \quad &\text{(constant $\Omega$: the first integral of part (e), with its initial value)} \\
> \mathbf F_E &= -m\dot\Omega\,\mathbf j_1\times\mathbf r_1^P = -m\dot\Omega a\sin\theta\,\mathbf j_1\times\mathbf i_1 = m\dot\Omega a\sin\theta\,\mathbf k_1, \quad \mathbf F_E\cdot\mathbf v_1^P = 0 \quad &\text{(variable $\Omega$: Eq. 4.62; normal to the plane)} \\
> \frac{dE_1^P}{dt} &= \dot\theta\left(ma^2\ddot\theta + mga\sin\theta - m\Omega^2a^2\sin\theta\cos\theta\right) - m\Omega\dot\Omega a^2\sin^2\theta = -m\Omega\dot\Omega a^2\sin^2\theta \quad &\text{(product and chain rules; the bracket is the tangent equation, zero)}
> \end{aligned}$$
>
> $$\boxed{\Omega \text{ constant: } E_1^P = \tfrac12 ma^2\dot\theta^2 + mga\left(1 - \cos\theta\right) - \tfrac12 m\Omega^2a^2\sin^2\theta = \tfrac12 mv_0^2; \qquad \Omega(t): \ \frac{dE_1^P}{dt} = -m\Omega\dot\Omega a^2\sin^2\theta \ne 0}$$
>
> **Units:** $[E_1^P] = [ma^2\dot\theta^2] = [\mathrm{M\,L^2\,T^{-2}}]$; $[m\Omega\dot\Omega a^2] = [\mathrm{M\,L^2\,T^{-3}}]$, a power
> **Meaning:** yes with constant $\Omega$, in the turning frame: it is the first integral of part (e). No with $\Omega(t)$: the balance still holds but its right-hand side depends on the unknown position, so it is not a first integral.

> [!derivation] The energy in the inertial frame is not conserved
> **Law:** power of the reaction on the absolute velocity
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Eq. 4.31
>
> Write $E_0^P$ for the energy in $S_0$: the kinetic energy computed with the absolute velocity plus the potential of the weight. Of the forces in $S_0$ only the weight has a potential, so the rate of $E_0^P$ is the power of the reaction (Eq. 4.11).
>
> $$\begin{aligned}
> E_0^P &= \tfrac12 m\,\mathbf v_0^P\cdot\mathbf v_0^P + mga\left(1 - \cos\theta\right) = \tfrac12 m\left(a^2\dot\theta^2 + \Omega^2a^2\sin^2\theta\right) + mga\left(1 - \cos\theta\right) \quad &\text{(absolute velocity box: $\mathbf e_t$ and $\mathbf k_1$ orthogonal)} \\
> \mathbf N\cdot\mathbf v_0^P &= \left(N_n\,\mathbf e_n + N_b\,\mathbf k_1\right)\cdot\left(a\dot\theta\,\mathbf e_t - \Omega a\sin\theta\,\mathbf k_1\right) = -N_b\,\Omega a\sin\theta \quad &\text{(absolute velocity box)} \\
> &= 2m\Omega^2a^2\dot\theta\sin\theta\cos\theta \quad &\text{($N_b$ of the equations of motion)}
> \end{aligned}$$
>
> $$\boxed{\frac{dE_0^P}{dt} = \mathbf N\cdot\mathbf v_0^P = 2m\Omega^2a^2\dot\theta\sin\theta\cos\theta \ne 0}$$
>
> **Units:** $[m\Omega^2a^2\dot\theta] = [\mathrm{M\,L^2\,T^{-3}}]$, a power
> **Meaning:** in $S_0$ the wire moves and its reaction does work, supplied by whatever keeps the rotation uniform; the energy equation can only be used in $S_1$.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Degrees of freedom | one, the angle $\theta$ (two holonomic constraints; $\Omega t$ prescribed) |
| (b) Moving frame and inertia force | $S_1$: $\mathbf i_1$ in the plane of the wire, $\mathbf j_1 = \mathbf j_0$ the axis, $\mathbf k_1$ normal to the plane; $\mathbf F_i = m\Omega^2a\sin\theta\,\mathbf i_1 + 2m\Omega a\dot\theta\cos\theta\,\mathbf k_1$ |
| (c) Weight | $\mathbf W = -mg\,\mathbf j_1$: components $(0, -mg, 0)$ in $\mathcal B_1$ |
| (d) Equilibria | $\theta = 0$ always; $\theta = \pm\arccos(g/(a\Omega^2))$ if $\Omega^2 \gt g/a$ |
| (e) Quadrature | $t = \int_0^{\theta}d\theta'/\sqrt{v_0^2/a^2 - (2g/a)(1 - \cos\theta') + \Omega^2\sin^2\theta'}$ |
| (e) Reaction | $\mathbf N = [mv_0^2/a + mg(3\cos\theta - 2) + 2m\Omega^2a\sin^2\theta]\,\mathbf e_n - 2m\Omega a\dot\theta\cos\theta\,\mathbf k_1$ |
| (f) Energy equation | yes in $S_1$ with constant $\Omega$: $\frac12 ma^2\dot\theta^2 + mga(1 - \cos\theta) - \frac12 m\Omega^2a^2\sin^2\theta = \frac12 mv_0^2$; no with $\Omega(t)$: $dE_1^P/dt = -m\Omega\dot\Omega a^2\sin^2\theta$ |

**Check against the official key:** Problems.pdf, p. 74 lists item 26 with no answer, so there is no key to compare with. Independent checks: the reaction normal to the plane follows again from the angular momentum about the vertical axis in $S_0$ (box below), and the limiting cases close the results.

> [!derivation] Independent check: angular momentum about the vertical axis
> **Law:** angular momentum about the fixed point $O$ and its rate, equal to the moment of the forces
> **Source:** Notes.pdf, Eq. 4.48; Notes.pdf, Eq. 4.53
>
> In $\mathcal B_1$ the position has the components $(a\sin\theta, a(1 - \cos\theta), 0)$ and the absolute velocity $(a\dot\theta\cos\theta, a\dot\theta\sin\theta, -\Omega a\sin\theta)$. The component along $\mathbf j_1$ of a vector product is the third component of the first factor times the first of the second, minus the first of the first times the third of the second.
>
> $$\begin{aligned}
> \mathbf H_{O,0}\cdot\mathbf j_1 &= m\left(0\cdot a\dot\theta\cos\theta - a\sin\theta\left(-\Omega a\sin\theta\right)\right) = m\Omega a^2\sin^2\theta \quad &\text{(Eq. 4.48)} \\
> \mathbf M_O\cdot\mathbf j_1 &= 0\cdot 0 - a\sin\theta\,N_b = -a\sin\theta\,N_b \quad &\text{(weight along $\mathbf j_1$, $N_n\,\mathbf e_n$ in the plane: no axial moment)} \\
> \frac{d}{dt}\left(m\Omega a^2\sin^2\theta\right) &= 2m\Omega a^2\sin\theta\cos\theta\,\dot\theta \quad &\text{(chain rule; $\mathbf j_1$ fixed)} \\
> -a\sin\theta\,N_b &= 2m\Omega a^2\sin\theta\cos\theta\,\dot\theta \quad &\text{(Eq. 4.53, axial component)}
> \end{aligned}$$
>
> $$\boxed{N_b = -2m\Omega a\dot\theta\cos\theta \quad (\sin\theta \ne 0)}$$
>
> **Units:** $[H] = [\mathrm{M\,L^2\,T^{-1}}]$; $[a\,N_b] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** to keep turning at the rate $\Omega$ while its distance to the axis changes, the particle needs an axial moment that only the normal reaction can give: the same result as the Coriolis balance in $S_1$.

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.38; Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> \Omega \to 0:\quad \ddot\theta &= -\frac{g}{a}\sin\theta, \quad N_b \to 0, \quad N_n \to \frac{mv_0^2}{a} + mg\left(3\cos\theta - 2\right) \quad &\text{(simple pendulum of length $a$, Eq. 4.38)} \\
> \Omega^2 \to \infty:\quad \cos\theta_e &= \frac{g}{a\Omega^2} \to 0, \quad \theta_e \to \pm\frac{\pi}{2} \quad &\text{(the off-axis equilibria move to the ends)} \\
> v_0 = 0:\quad \dot\theta^2 &= -\frac{2g}{a}\left(1 - \cos\theta\right) + \Omega^2\sin^2\theta \quad &\text{(zero at $\theta = 0$: the particle stays at the bottom)}
> \end{aligned}$$
>
> $$\boxed{\Omega \to 0: \text{ pendulum of length } a,\ N_b \to 0; \qquad \Omega \to \infty: \ \theta_e \to \pm\frac{\pi}{2}}$$
>
> **Units:** $[g/a] = [\mathrm{T^{-2}}]$
> **Meaning:** without rotation the wire is a pendulum and pushes nothing sideways; a very fast spin pushes the off-axis equilibria up to the ends of the wire.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Heavy particle on the half-circumference turning about OY (Problem 26)", "intro": "The statement gives no numbers: sample values m = 1 kg, a = 1 m, g = 9.81 m/s², Ω = 4 rad/s (above √(g/a), so the off-axis equilibria of part (d) exist) and v0 = 2 m/s. The vertical k0 of the view is the axis OY of the statement. The hoop is the wire, of centre C at the height a above O, in the plane of i1 and k1, turning with the frame slider Ωt; the archetype draws the whole circle, of which the wire is the lower half (θ between −90° and 90°). The slider θ is the angle at C from the lowest point O; the default is the start, θ = 0, where the green arrow is the relative velocity v0 and the drag velocity is zero (O is on the axis). The readouts are evaluated at the drawn θ with θ̇ from the quadrature of part (e), taken positive.", "params": {"wire": "hoop", "R": 1.0, "e": 0, "hgt": 1.0, "Omega": 4.0, "qdot": 2.0, "extent": 1.6, "g": 9.81, "m": 1.0, "a": 1.0, "v0": 2.0}, "defaults": {"psi": 0, "q": 0}, "sliders": {"psi": {"label": "Angle of the wire Ωt"}, "q": {"label": "Angle θ at C from the lowest point O", "min": -90, "max": 90}}, "readouts": [{"label": "(e) θ̇² = v0²/a² − (2g/a)(1 − cos θ) + Ω² sin²θ", "expr": "(v0^2/a^2 - 2*g*(1 - cos(q))/a + Omega^2*sin(q)^2)", "unit": "rad²/s²", "digits": 4}, {"label": "(e) N_n = mv0²/a + mg(3 cos θ − 2) + 2mΩ²a sin²θ", "expr": "m*v0^2/a + m*g*(3*cos(q) - 2) + 2*m*Omega^2*a*sin(q)^2", "unit": "N", "digits": 4}, {"label": "(e) N_b = −2mΩaθ̇ cos θ along k1 (θ̇ positive)", "expr": "-2*m*Omega*a*sqrt((v0^2/a^2 - 2*g*(1 - cos(q))/a + Omega^2*sin(q)^2))*cos(q)", "unit": "N", "digits": 4}, {"label": "(d) Off-axis equilibrium θ = arccos(g/(aΩ²))", "expr": "deg(acos(g/(a*Omega^2)))", "unit": "deg", "digits": 2}, {"label": "(f) E1 = ½ma²θ̇² + mga(1 − cos θ) − ½mΩ²a² sin²θ (equal to ½mv0²)", "expr": "0.5*m*a^2*(v0^2/a^2 - 2*g*(1 - cos(q))/a + Omega^2*sin(q)^2) + m*g*a*(1 - cos(q)) - 0.5*m*Omega^2*a^2*sin(q)^2", "unit": "J", "digits": 4}, {"label": "(f) dE0/dt = 2mΩ²a²θ̇ sin θ cos θ", "expr": "2*m*Omega^2*a^2*sqrt((v0^2/a^2 - 2*g*(1 - cos(q))/a + Omega^2*sin(q)^2))*sin(q)*cos(q)", "unit": "W", "digits": 4}, {"label": "Distance to the axis a|sin θ|, read from the drawing", "expr": "rho", "unit": "m", "digits": 4}]}

---

