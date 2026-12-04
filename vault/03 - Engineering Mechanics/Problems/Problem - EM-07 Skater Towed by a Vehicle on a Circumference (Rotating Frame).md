---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-07
title: "Problem 07: Skater Towed by a Vehicle on a Circumference (Rotating Frame)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 07: Skater Towed by a Vehicle on a Circumference (Rotating Frame)"
heading_solution: "Problem 07: Skater Towed by a Vehicle on a Circumference (Rotating Frame)"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 07: Skater Towed by a Vehicle on a Circumference (Rotating Frame)

## Statement

A skater $B$ is being towed by a vehicle $A$ on a perfectly smooth horizontal plane, where we define an inertial reference frame $Oxy$. The vehicle is moving along a circumference of radius $a$ and center at $O$ with constant angular velocity $\omega$. The skater is attached to the vehicle by a bar without mass and constant length $l = a$. Initially, the vehicle is located at $(a, 0)$ and the skater is at rest at $(2a, 0)$. Defining a rotating reference frame $Ox_1y_1$ with origin at $O$ and axis $Ox_1$ along $OA$, and calling $\psi$ the angle between the axis $Ox_1$ and the bar $AB$, determine:

![[attachments/EM/T5-P07-figure.png]]
*Figure: Inertial axes Oxy, rotating axes Ox1y1 turned by ωt, vehicle A on the circle of radius a, bar AB at angle ψ from Ox1, skater B Source: Problems.pdf, p. 8.*

* **(a)** The relative acceleration of the skater with respect to $Ox_1y_1$ as a function of $\psi$ and its time derivatives.
* **(b)** The centripetal and Coriolis acceleration terms also as a function of $\psi$ and its time derivatives.
* **(c)** Reduce the evolution of $\psi$ to integrals of the form $\int [\ldots]\,d\psi = \int [\ldots]\,dt$ (consider that $\dot{\psi}^2 = \int 2\dot{\psi}\ddot{\psi}\,dt$).
* **(d)** Determine the tension on the bar.
* **(e)** If the rigid bar is substituted by a string which cannot bear compression, determine if/when the string will become loose.

---


## Solution

### Reference Frames, Bases and Coordinates

A vehicle $A$ moves on the circumference of radius $a$ and centre $O$ with the constant angular velocity $\omega$, on a smooth horizontal plane; a skater $B$ of mass $m$ is joined to it by a massless rigid bar of length $a$. At the start the vehicle is at $(a, 0)$ and the skater at rest at $(2a, 0)$ (Problems.pdf, p. 8). The statement asks, in the rotating frame $Ox_1y_1$ that carries $OA$ on its first axis, for the relative acceleration, the centripetal and Coriolis terms, the reduction of the motion to quadratures, the tension of the bar and whether a string would go slack. The relative kinematics follows Notes.pdf, Sec. 3.1 and Sec. 3.2, and the dynamics in the non-inertial frame Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, the frame $Oxy$ of the statement, with $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$: $\mathbf i_0$ along $Ox$, $\mathbf j_0$ along $Oy$, $\mathbf k_0$ vertical, up (Notes.pdf, Eq. 2.1) |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$, the frame $Ox_1y_1$: $\mathbf i_1$ along $OA$, $\mathbf k_1 = \mathbf k_0$, $\mathbf j_1$ the cross product of $\mathbf k_1$ and $\mathbf i_1$; it turns by the angle $\omega t$ about $\mathbf k_0$ |
| Origin of $S_1$ | the fixed point $O$ (the generic origin, called $A$ in Notes.pdf, Sec. 3.2, is here $O$; the letter $A$ stays for the vehicle, as in the statement) |
| Bar basis | $\mathcal B_2 = \{\mathbf u_{AB}, \mathbf u_\perp, \mathbf k_1\}$: $\mathbf u_{AB}$ from $A$ to $B$, $\mathbf u_\perp$ normal to the bar in the plane, in the sense of growing $\psi$ |
| Coordinate | $\psi$, the angle from $\mathbf i_1$ to the bar $AB$, measured at $A$, positive about $\mathbf k_1$ (counterclockwise seen from above) |
| Constraints | $B$ on the horizontal plane; distance $AB$ equal to $a$; in $S_1$ the vehicle is at rest at $(a, 0)$, so $B$ moves on a circle of radius $a$ about $A$, fixed in $S_1$ |
| Degrees of freedom | 3 minus 2: 1, the angle $\psi(t)$; the angle $\omega t$ of $S_1$ is prescribed |
| Data | $m$ [kg], $a$ [m], $\omega$ [rad s$^{-1}$], constant |
| Unknowns | $\psi(t)$, the bar force $T$ [N] (positive when the bar pulls $B$ towards $A$), the normal reaction of the plane $N$ [N] |
| Initial state | $\psi(0) = 0$ (skater at $(2a, 0)$); skater at rest in $S_0$ |
| Applied forces | weight $-mg\,\mathbf k_1$; the force of the bar, along the bar |
| Constraint force | normal reaction of the smooth plane, $N\,\mathbf k_1$ |
| Inertia forces (in $S_1$) | of the origin, Euler, centrifugal and Coriolis (Notes.pdf, Eq. 4.62) |
| Hypotheses | the bar is massless and hinged at both ends, so the force it exerts on $B$ lies along the bar; the plane is smooth, so its reaction is vertical; $\omega$ constant; the skater is a point particle |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p07-attitude.svg]]

> [!derivation] Basis of the rotating frame: rotation by omega t about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf k_0$, which points out of the paper (⊙) because it is the cross product of $\mathbf i_0$ (to the right) and $\mathbf j_0$ (up): a positive rotation about $\mathbf k_0$ is counterclockwise, the sense in which the vehicle turns. $\mathbf i_1$ is $\mathbf i_0$ turned by $\omega t$: hypotenuse 1, adjacent leg $\cos\omega t$ along $\mathbf i_0$, opposite leg $\sin\omega t$ along $\mathbf j_0$. $\mathbf j_1$ is $\mathbf j_0$ turned by the same angle: adjacent leg $\cos\omega t$ along $\mathbf j_0$, opposite leg $\sin\omega t$ along minus $\mathbf i_0$ (the upward vector turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0 \quad &\text{(right triangle of $\mathbf i_1$)} \\
> \mathbf j_1 &= -\sin\omega t\,\mathbf i_0 + \cos\omega t\,\mathbf j_0 \quad &\text{(right triangle of $\mathbf j_1$: opposite leg on $-\mathbf i_0$)} \\
> \mathbf k_1 &= \mathbf k_0 \quad &\text{(axis of the rotation)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos\omega t\cos\omega t - \left(-\sin\omega t\right)\sin\omega t\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\omega t + \sin^2\omega t = 1 \quad &\text{(row 1 times row 1)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{12} &= \cos\omega t\sin\omega t - \sin\omega t\cos\omega t = 0 \quad &\text{(row 1 times row 2; row 3 is the unit row of $\mathbf k_0$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\omega t & -\sin\omega t & 0 \cr \sin\omega t & \cos\omega t & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$; $[\omega t] = [\mathrm{T^{-1}}][\mathrm{T}] = [1]$
> **Meaning:** at the start ($t$ zero) the two frames coincide; afterwards $\mathbf i_1$ always points from $O$ to the vehicle.

![[attachments/EM-SOL/p07-bar-plane.svg]]

> [!derivation] Position vector of the skater in the rotating frame
> **Law:** position vector as a sum of segments; right triangle of the bar
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 3.16; Problems.pdf, p. 8
>
> In $S_1$ the vehicle is at rest on the axis $Ox_1$ at the distance $a$ from $O$. From $O$ to $B$ we pass through $A$, because the bar fixes the distance from $A$. Let $F$ be the foot of the perpendicular from $B$ to the line $Ox_1$: in the right triangle $AFB$ the hypotenuse is the bar, of length $a$; the leg adjacent to $\psi$ is $a\cos\psi$ along $\mathbf i_1$ and the leg opposite to $\psi$ is $a\sin\psi$ along $\mathbf j_1$. $\psi$ is measured from $\mathbf i_1$ counterclockwise, so it is already the standard polar angle about $A$ and needs no shift. For a negative $\psi$ (the case of the motion, part (c)) the opposite leg points along minus $\mathbf j_1$ and the same formula holds.
>
> $$\begin{aligned}
> \mathbf r_0^O &= \mathbf 0 \quad &\text{(the origin of $S_1$ is the fixed point $O$)} \\
> \mathbf r_0^B &= \mathbf r_0^O + \mathbf r_1^B = \mathbf r_1^B \quad &\text{(Eq. 3.16)} \\
> \mathbf r_1^B &= \overrightarrow{OA} + \overrightarrow{AB} \quad &\text{(through the hinge $A$)} \\
> \overrightarrow{OA} &= a\,\mathbf i_1 \quad &\text{(vehicle at rest in $S_1$)} \\
> \overrightarrow{AB} &= a\cos\psi\,\mathbf i_1 + a\sin\psi\,\mathbf j_1 \quad &\text{(adjacent and opposite legs of $AFB$)} \\
> \mathbf r_1^B &= a\left(1 + \cos\psi\right)\mathbf i_1 + a\sin\psi\,\mathbf j_1 \quad &\text{(sum, grouped by unit vector)} \\
> x_1 &= a\left(1 + \cos\psi\right), \quad y_1 = a\sin\psi \quad &\text{(components in $\mathcal B_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^B = \mathbf r_1^B = a\left(1 + \cos\psi\right)\mathbf i_1 + a\sin\psi\,\mathbf j_1}$$
>
> **Units:** $[a] = [\mathrm{L}]$; $\psi$ dimensionless
> **Meaning:** $\psi$ zero gives the initial point at twice $a$ on $Ox_1$; $\psi$ equal to minus $\pi$ gives the point $O$ itself.

![[attachments/EM-SOL/p07-rotation-psi.svg]]

> [!derivation] Bar basis: rotation by psi about k1
> **Law:** elementary rotation about the third axis; change of basis matrix, its checks and its inverse
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20
>
> View from above along $\mathbf k_1$, out of the paper (⊙); $\mathbf i_1$ to the right and $\mathbf j_1$ up. $\mathbf u_{AB}$ is $\mathbf i_1$ turned by $\psi$: hypotenuse 1, adjacent leg $\cos\psi$ along $\mathbf i_1$, opposite leg $\sin\psi$ along $\mathbf j_1$. $\mathbf u_\perp$ is $\mathbf j_1$ turned by $\psi$: adjacent leg $\cos\psi$ along $\mathbf j_1$, opposite leg $\sin\psi$ along minus $\mathbf i_1$ (the upward vector turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf u_{AB} &= \frac{\overrightarrow{AB}}{a} = \cos\psi\,\mathbf i_1 + \sin\psi\,\mathbf j_1 \quad &\text{(right triangle of $\mathbf u_{AB}$)} \\
> \mathbf u_\perp &= -\sin\psi\,\mathbf i_1 + \cos\psi\,\mathbf j_1 \quad &\text{(right triangle of $\mathbf u_\perp$: opposite leg on $-\mathbf i_1$)} \\
> \det[{}_1R_2] &= 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_1R_2][{}_1R_2]^T\right)_{11} &= \cos^2\psi + \sin^2\psi = 1, \quad \left([{}_1R_2][{}_1R_2]^T\right)_{12} = \cos\psi\sin\psi - \sin\psi\cos\psi = 0 \quad &\text{(rows times rows)} \\
> \mathbf i_1 &= \cos\psi\,\mathbf u_{AB} - \sin\psi\,\mathbf u_\perp, \quad \mathbf j_1 = \sin\psi\,\mathbf u_{AB} + \cos\psi\,\mathbf u_\perp \quad &\text{(inverse: the rows of the matrix)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_2] = \begin{pmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_1R_2] = 1, \quad [{}_1R_2][{}_1R_2]^T = I}$$
>
> **Units:** dimensionless: $[1]$
> **Meaning:** the bar force acts along $\mathbf u_{AB}$ only, so projecting on $\mathbf u_\perp$ will give an equation free of the unknown tension.

### Kinematics

> [!derivation] Motion of the rotating frame and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector fixed in a rotating basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9; [Lecture 5, Slide 16]
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \omega\,\mathbf k_1 \quad &\text{($\mathcal B_1$ turns about the fixed $\mathbf k_0 = \mathbf k_1$ with the angle $\omega t$)} \\
> \boldsymbol\alpha_{10} &= \dot\omega\,\mathbf k_1 = \mathbf 0 \quad &\text{(Eq. 3.9; $\omega$ constant, $\mathbf k_1$ fixed)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \boldsymbol\omega_{10}\times\mathbf i_1 = \omega\,\mathbf k_1\times\mathbf i_1 = \omega\,\mathbf j_1 \quad &\text{(Eq. 3.3; $\mathbf k_1\times\mathbf i_1 = \mathbf j_1$)} \\
> \left.\frac{d\mathbf j_1}{dt}\right|_0 &= \omega\,\mathbf k_1\times\mathbf j_1 = -\omega\,\mathbf i_1 \quad &\text{(Eq. 3.4; $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)} \\
> \left.\frac{d\mathbf k_1}{dt}\right|_0 &= \omega\,\mathbf k_1\times\mathbf k_1 = \mathbf 0 \quad &\text{(Eq. 3.5)} \\
> \frac{d}{dt}\left(\cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0\right) &= -\omega\sin\omega t\,\mathbf i_0 + \omega\cos\omega t\,\mathbf j_0 = \omega\,\mathbf j_1 \quad &\text{(check: chain rule on the components of $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \mathbf 0, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\omega\,\mathbf i_1}$$
>
> **Units:** $[\omega] = [\mathrm{T^{-1}}]$
> **Meaning:** seen from $S_0$ the unit vectors of $S_1$ turn with the vehicle; seen from $S_1$ they are constant.

> [!derivation] Absolute velocity of the skater: relative and transport terms
> **Law:** time derivative in $S_0$ of the position vector written in the moving basis; product rule
> **Source:** Notes.pdf, Eq. 3.2; Notes.pdf, Eq. 3.6; Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.19; [Lecture 5, Slide 24]
>
> $$\begin{aligned}
> \mathbf v_0^B &= \left.\frac{d}{dt}\right|_0\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) \quad &\text{(definition; $\mathbf r_0^B = \mathbf r_1^B$)} \\
> &= \dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + x_1\left.\frac{d\mathbf i_1}{dt}\right|_0 + y_1\left.\frac{d\mathbf j_1}{dt}\right|_0 \quad &\text{(product rule on each term)} \\
> &= \underbrace{\dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1}_{\mathbf v_1^B} + \underbrace{\omega x_1\,\mathbf j_1 - \omega y_1\,\mathbf i_1}_{\boldsymbol\omega_{10}\times\mathbf r_1^B} \quad &\text{(derivatives of the unit vectors substituted)} \\
> \dot x_1 &= \frac{d}{dt}\left[a\left(1 + \cos\psi\right)\right] = -a\sin\psi\,\dot\psi \quad &\text{(chain rule: $\tfrac{d}{d\psi}\cos\psi = -\sin\psi$)} \\
> \dot y_1 &= \frac{d}{dt}\left(a\sin\psi\right) = a\cos\psi\,\dot\psi \quad &\text{(chain rule: $\tfrac{d}{d\psi}\sin\psi = \cos\psi$)} \\
> \mathbf v_1^B &= -a\dot\psi\sin\psi\,\mathbf i_1 + a\dot\psi\cos\psi\,\mathbf j_1 = a\dot\psi\,\mathbf u_\perp \quad &\text{(components; $\mathbf u_\perp$ of the bar basis)} \\
> \boldsymbol\omega_{10}\times\mathbf r_1^B &= -a\omega\sin\psi\,\mathbf i_1 + a\omega\left(1 + \cos\psi\right)\mathbf j_1 \quad &\text{($x_1$ and $y_1$ substituted)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^B = \mathbf v_1^B + \boldsymbol\omega_{10}\times\mathbf r_1^B = -a\left(\dot\psi + \omega\right)\sin\psi\,\mathbf i_1 + a\left[\left(\dot\psi + \omega\right)\cos\psi + \omega\right]\mathbf j_1}$$
>
> **Units:** $[a\dot\psi] = [a\omega] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the relative term comes from differentiating the components, the transport term from differentiating the turning unit vectors; it is the form of Eq. 3.20 with the origin at rest.

> [!derivation] Absolute acceleration of the skater: relative, Coriolis and centripetal terms
> **Law:** time derivative in $S_0$ of the two terms of the velocity; product rule and derivatives of the unit vectors
> **Source:** Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.24; [Lecture 5, Slide 25]
>
> $$\begin{aligned}
> \left.\frac{d\mathbf v_1^B}{dt}\right|_0 &= \ddot x_1\,\mathbf i_1 + \ddot y_1\,\mathbf j_1 + \dot x_1\,\omega\,\mathbf j_1 - \dot y_1\,\omega\,\mathbf i_1 \quad &\text{(product rule; derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> &= \mathbf a_1^B + \boldsymbol\omega_{10}\times\mathbf v_1^B \quad &\text{(first pair: the relative acceleration; second pair: a rotation term)} \\
> \left.\frac{d}{dt}\right|_0\left(\omega\,\mathbf k_1\times\mathbf r_1^B\right) &= \dot\omega\,\mathbf k_1\times\mathbf r_1^B + \omega\left.\frac{d\mathbf k_1}{dt}\right|_0\times\mathbf r_1^B + \omega\,\mathbf k_1\times\left.\frac{d\mathbf r_1^B}{dt}\right|_0 \quad &\text{(product rule on the three factors)} \\
> &= \boldsymbol\omega_{10}\times\left(\mathbf v_1^B + \boldsymbol\omega_{10}\times\mathbf r_1^B\right) \quad &\text{($\dot\omega$ zero; $\mathbf k_1$ fixed; velocity box)} \\
> \mathbf a_0^B &= \mathbf a_1^B + \boldsymbol\omega_{10}\times\mathbf v_1^B + \boldsymbol\omega_{10}\times\mathbf v_1^B + \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^B\right) \quad &\text{(sum of the two derivatives)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^B = \mathbf a_1^B + 2\,\boldsymbol\omega_{10}\times\mathbf v_1^B + \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^B\right)}$$
>
> **Units:** every term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** one Coriolis half comes from the turning of $\mathbf i_1$, $\mathbf j_1$ inside the relative velocity, the other from the change of the relative position inside the transport term; with the origin at rest and constant $\omega$ the origin and Euler terms of Eq. 3.27 are absent.

#### (a) Relative acceleration

> [!derivation] Relative acceleration of the skater
> **Law:** second time derivative in $S_1$, where $\mathbf i_1$ and $\mathbf j_1$ are constant; product rule and chain rule
> **Source:** Notes.pdf, Eq. 3.7; Notes.pdf, Eq. 3.24; Problems.pdf, p. 8
>
> $$\begin{aligned}
> \ddot x_1 &= \frac{d}{dt}\left(-a\dot\psi\sin\psi\right) = -a\ddot\psi\sin\psi - a\dot\psi^2\cos\psi \quad &\text{(product rule; chain rule on $\sin\psi$)} \\
> \ddot y_1 &= \frac{d}{dt}\left(a\dot\psi\cos\psi\right) = a\ddot\psi\cos\psi - a\dot\psi^2\sin\psi \quad &\text{(product rule; chain rule on $\cos\psi$)} \\
> \mathbf a_1^B &= \ddot x_1\,\mathbf i_1 + \ddot y_1\,\mathbf j_1 \quad &\text{(Eq. 3.24 with constant $\mathbf i_1$, $\mathbf j_1$ in $S_1$)} \\
> &= a\ddot\psi\left(-\sin\psi\,\mathbf i_1 + \cos\psi\,\mathbf j_1\right) - a\dot\psi^2\left(\cos\psi\,\mathbf i_1 + \sin\psi\,\mathbf j_1\right) \quad &\text{(grouped by $\ddot\psi$ and $\dot\psi^2$)} \\
> &= a\ddot\psi\,\mathbf u_\perp - a\dot\psi^2\,\mathbf u_{AB} \quad &\text{(bar basis)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_1^B = -a\left(\ddot\psi\sin\psi + \dot\psi^2\cos\psi\right)\mathbf i_1 + a\left(\ddot\psi\cos\psi - \dot\psi^2\sin\psi\right)\mathbf j_1 = a\ddot\psi\,\mathbf u_\perp - a\dot\psi^2\,\mathbf u_{AB}}$$
>
> **Units:** $[a\ddot\psi] = [a\dot\psi^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** in $S_1$ the skater moves on a circle of radius $a$ about $A$: a tangential part along the normal of the bar and a centripetal part pointing from $B$ towards $A$.

#### (b) Centripetal and Coriolis terms

> [!derivation] Centripetal and Coriolis accelerations
> **Law:** vector products with the angular velocity of $S_1$, expanded term by term
> **Source:** Notes.pdf, Eq. 3.25; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 25]
>
> $$\begin{aligned}
> \boldsymbol\omega_{10}\times\mathbf r_1^B &= \omega\,\mathbf k_1\times\left[a\left(1 + \cos\psi\right)\mathbf i_1 + a\sin\psi\,\mathbf j_1\right] = -a\omega\sin\psi\,\mathbf i_1 + a\omega\left(1 + \cos\psi\right)\mathbf j_1 \quad &\text{($\mathbf k_1\times\mathbf i_1 = \mathbf j_1$, $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^B\right) &= \omega\,\mathbf k_1\times\left[-a\omega\sin\psi\,\mathbf i_1 + a\omega\left(1 + \cos\psi\right)\mathbf j_1\right] \quad &\text{(previous row)} \\
> &= -a\omega^2\sin\psi\,\mathbf j_1 - a\omega^2\left(1 + \cos\psi\right)\mathbf i_1 \quad &\text{(same products)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^B &= 2\omega\,\mathbf k_1\times\left(-a\dot\psi\sin\psi\,\mathbf i_1 + a\dot\psi\cos\psi\,\mathbf j_1\right) \quad &\text{(relative velocity of the velocity box)} \\
> &= -2a\omega\dot\psi\sin\psi\,\mathbf j_1 - 2a\omega\dot\psi\cos\psi\,\mathbf i_1 \quad &\text{(same products)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^B\right) = -a\omega^2\left[\left(1 + \cos\psi\right)\mathbf i_1 + \sin\psi\,\mathbf j_1\right], \qquad 2\,\boldsymbol\omega_{10}\times\mathbf v_1^B = -2a\omega\dot\psi\left(\cos\psi\,\mathbf i_1 + \sin\psi\,\mathbf j_1\right) = -2a\omega\dot\psi\,\mathbf u_{AB}}$$
>
> **Units:** $[a\omega^2] = [a\omega\dot\psi] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the centripetal term is $\omega^2$ times the position vector, reversed: it points from $B$ towards the axis through $O$, because the whole of $\mathbf r_1^B$ lies in the plane normal to $\boldsymbol\omega_{10}$. The Coriolis term lies along the bar.

### Forces and Equations of Motion

The free-body diagram of the skater in $S_1$ shows the weight and the normal reaction of the plane (both vertical), the bar force along the bar, and the two inertia forces that do not vanish: the centrifugal force, away from $O$, and the Coriolis force, along the bar. The inertia force of the origin and the Euler force vanish because $O$ is fixed and $\omega$ is constant.

![[attachments/EM-SOL/p07-fbd.svg]]

> [!derivation] Actual and inertia forces on the skater in the rotating frame
> **Law:** inertia forces of a non-inertial frame; force of a massless two-hinged bar along the bar
> **Source:** Notes.pdf, Eq. 4.62; [Lecture 5, Slide 28]; [Lecture 5, Slide 30]
>
> $$\begin{aligned}
> \mathbf F &= -T\,\mathbf u_{AB} - mg\,\mathbf k_1 + N\,\mathbf k_1 \quad &\text{(bar, weight, plane)} \\
> \mathbf F_A &= -m\,\mathbf a_0^O = \mathbf 0, \quad \mathbf F_E = -m\,\boldsymbol\alpha_{10}\times\mathbf r_1^B = \mathbf 0 \quad &\text{($O$ fixed; $\boldsymbol\alpha_{10}$ zero)} \\
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^B\right) = ma\omega^2\left[\left(1 + \cos\psi\right)\mathbf i_1 + \sin\psi\,\mathbf j_1\right] \quad &\text{(centripetal term of part (b) times $-m$)} \\
> \mathbf F_{COR} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^B = 2ma\omega\dot\psi\,\mathbf u_{AB} \quad &\text{(Coriolis term of part (b) times $-m$)} \\
> \mathbf F_C\cdot\mathbf u_{AB} &= ma\omega^2\left[\left(1 + \cos\psi\right)\cos\psi + \sin^2\psi\right] = ma\omega^2\left(1 + \cos\psi\right) \quad &\text{(components of $\mathbf u_{AB}$; $\cos^2\psi + \sin^2\psi = 1$)} \\
> \mathbf F_C\cdot\mathbf u_\perp &= ma\omega^2\left[-\left(1 + \cos\psi\right)\sin\psi + \sin\psi\cos\psi\right] = -ma\omega^2\sin\psi \quad &\text{(components of $\mathbf u_\perp$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_C = ma\omega^2\left(1 + \cos\psi\right)\mathbf u_{AB} - ma\omega^2\sin\psi\,\mathbf u_\perp, \qquad \mathbf F_{COR} = 2ma\omega\dot\psi\,\mathbf u_{AB}}$$
>
> **Units:** $[ma\omega^2] = [ma\omega\dot\psi] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the centrifugal force pushes $B$ away from $O$; its part normal to the bar turns the bar back towards the axis $Ox_1$, like the weight of a pendulum hung from $A$.

> [!derivation] Newton's second law in the rotating frame, projected on the bar basis
> **Law:** Newton's second law in a non-inertial frame with the inertia forces
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Sec. 7.6; [Lecture 5, Slide 28]
>
> $$\begin{aligned}
> m\,\mathbf a_1^B &= \mathbf F + \mathbf F_C + \mathbf F_{COR} \quad &\text{(Eq. 4.63; $\mathbf F_A$ and $\mathbf F_E$ zero)} \\
> \mathbf u_\perp:\ ma\ddot\psi &= -ma\omega^2\sin\psi \quad &\text{(bar force and Coriolis force have no $\mathbf u_\perp$ part)} \\
> \mathbf u_{AB}:\ -ma\dot\psi^2 &= -T + ma\omega^2\left(1 + \cos\psi\right) + 2ma\omega\dot\psi \quad &\text{(all forces along the bar)} \\
> \mathbf k_1:\ 0 &= N - mg \quad &\text{(the skater stays on the plane)}
> \end{aligned}$$
>
> $$\boxed{\ddot\psi + \omega^2\sin\psi = 0, \qquad T = ma\left[\dot\psi^2 + 2\omega\dot\psi + \omega^2\left(1 + \cos\psi\right)\right], \qquad N = mg}$$
>
> **Units:** $[\ddot\psi] = [\omega^2] = [\mathrm{T^{-2}}]$; $[T] = [ma\dot\psi^2] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** three scalar equations for the three unknowns $\psi$, $T$ and $N$. In $S_1$ the skater swings like a pendulum of length $a$ hung from $A$, with the effective field $a\omega^2$ pointing along plus $\mathbf i_1$, away from $O$; $\psi$ zero is its stable bottom. The analogy is exact for the motion (the component along $\mathbf u_\perp$) but not for the tension: along the bar the centrifugal force is $ma\omega^2(1 + \cos\psi)$, not the $ma\omega^2\cos\psi$ of a uniform field, and the Coriolis force adds to it.

### Answers and Checks

#### (c) Reduction to quadratures

> [!derivation] First integral of the equation of motion
> **Law:** the equation of motion multiplied by twice the rate is an exact derivative (the hint of the statement); Barrow's rule
> **Source:** Notes.pdf, Eq. 4.22; Notes.pdf, Sec. 7.7; Problems.pdf, p. 8
>
> $$\begin{aligned}
> 2\dot\psi\ddot\psi + 2\omega^2\sin\psi\,\dot\psi &= 0 \quad &\text{(equation of motion times $2\dot\psi$)} \\
> \frac{d}{dt}\left(\dot\psi^2\right) &= 2\dot\psi\ddot\psi \quad &\text{(chain rule: $\tfrac{d}{d\dot\psi}\dot\psi^2 = 2\dot\psi$)} \\
> \frac{d}{dt}\left(-2\omega^2\cos\psi\right) &= 2\omega^2\sin\psi\,\dot\psi \quad &\text{(chain rule: $\tfrac{d}{d\psi}\cos\psi = -\sin\psi$)} \\
> \frac{d}{dt}\left(\dot\psi^2 - 2\omega^2\cos\psi\right) &= 0 \quad &\text{(the first row is this sum)} \\
> \left[\dot\psi^2 - 2\omega^2\cos\psi\right]_0^t &= 0 \quad &\text{(Barrow's rule between 0 and $t$)} \\
> \dot\psi^2 - \dot\psi^2(0) &= 2\omega^2\left(\cos\psi - \cos\psi(0)\right) = 2\omega^2\left(\cos\psi - 1\right) \quad &\text{($\psi(0) = 0$)}
> \end{aligned}$$
>
> $$\boxed{\dot\psi^2 = \dot\psi^2(0) + 2\omega^2\left(\cos\psi - 1\right)}$$
>
> **Units:** $[\dot\psi^2] = [\omega^2] = [\mathrm{T^{-2}}]$
> **Meaning:** the rate squared depends on the position only; the initial rate is still to be found from the condition that the skater starts at rest in $S_0$.

> [!derivation] Initial rate from the skater at rest in the inertial frame
> **Law:** absolute velocity of the velocity box evaluated at the initial instant
> **Source:** Notes.pdf, Eq. 3.20; Notes.pdf, Eq. 3.26; Problems.pdf, p. 8
>
> $$\begin{aligned}
> \mathbf v_0^B &= -a\left(\dot\psi + \omega\right)\sin\psi\,\mathbf i_1 + a\left[\left(\dot\psi + \omega\right)\cos\psi + \omega\right]\mathbf j_1 \quad &\text{(velocity box)} \\
> \mathbf v_0^B(0) &= -a\left(\dot\psi(0) + \omega\right)\cdot 0\,\mathbf i_1 + a\left[\left(\dot\psi(0) + \omega\right)\cdot 1 + \omega\right]\mathbf j_1 \quad &\text{($\psi(0) = 0$: $\sin 0 = 0$, $\cos 0 = 1$)} \\
> &= a\left[\dot\psi(0) + 2\omega\right]\mathbf j_1 = \mathbf 0 \quad &\text{(skater at rest in $S_0$)} \\
> \dot\psi(0) &= -2\omega \quad &\text{(solved)} \\
> \dot\psi^2 &= 4\omega^2 + 2\omega^2\left(\cos\psi - 1\right) = 2\omega^2\left(1 + \cos\psi\right) \quad &\text{(first integral)} \\
> &= 4\omega^2\cos^2\frac{\psi}{2} \quad &\text{($1 + \cos\psi = 2\cos^2(\psi/2)$)}
> \end{aligned}$$
>
> $$\boxed{\dot\psi(0) = -2\omega, \qquad \dot\psi^2 = 4\omega^2\cos^2\frac{\psi}{2}}$$
>
> **Units:** $[\dot\psi] = [\omega] = [\mathrm{T^{-1}}]$
> **Meaning:** seen from $S_1$, which turns counterclockwise, a skater at rest in $S_0$ moves clockwise: her relative velocity must cancel the transport velocity of the point at twice $a$ from the axis, of magnitude $2a\omega$.

> [!derivation] Sign of the rate and quadrature
> **Law:** continuity of the rate; separation of variables
> **Source:** Notes.pdf, Eq. 4.44; Notes.pdf, Sec. 7.7; Problems.pdf, p. 8
>
> The rate is a continuous function of time. Between minus $\pi$ and $\pi$ the factor $\cos(\psi/2)$ is positive, so the rate cannot vanish there and keeps the sign it has at the start, negative: $\psi$ decreases from 0 and stays between minus $\pi$ and 0.
>
> $$\begin{aligned}
> \dot\psi &= -2\omega\cos\frac{\psi}{2}, \quad -\pi \lt \psi \le 0 \quad &\text{(negative root, fixed by $\dot\psi(0) = -2\omega$)} \\
> \frac{d\psi}{2\cos(\psi/2)} &= -\omega\,dt \quad &\text{(variables separated)} \\
> \int_0^{\psi}\frac{d\psi'}{2\cos(\psi'/2)} &= -\int_0^t\omega\,dt' \quad &\text{(integrated from the initial state $\psi(0) = 0$)}
> \end{aligned}$$
>
> $$\boxed{\int_0^{\psi}\frac{d\psi'}{2\cos(\psi'/2)} = -\int_0^t\omega\,dt', \qquad \dot\psi = -2\omega\cos\frac{\psi}{2} \ \ \left(-\pi \lt \psi \le 0\right)}$$
>
> **Units:** both integrals dimensionless; $[\omega\,dt] = [1]$
> **Meaning:** this is the form asked for in the statement; the next box evaluates it.

> [!derivation] Evaluation of the quadrature: the angle as a function of time
> **Law:** substitution, antiderivative of the secant, Barrow's rule; half-angle identities
> **Source:** Notes.pdf, Eq. 4.44; Problems.pdf, p. 8
>
> With the substitution $w = \psi'/2$ the differential is $d\psi' = 2\,dw$ and the limits 0 and $\psi$ become 0 and $\psi/2$. The antiderivative of $1/\cos w$ is $\ln|\sec w + \tan w|$; its derivative is $(\sec w\tan w + \sec^2 w)/(\sec w + \tan w) = \sec w$.
>
> $$\begin{aligned}
> \int_0^{\psi}\frac{d\psi'}{2\cos(\psi'/2)} &= \int_0^{\psi/2}\frac{2\,dw}{2\cos w} = \int_0^{\psi/2}\frac{dw}{\cos w} \quad &\text{(substitution $\psi' = 2w$)} \\
> &= \left[\ln\left|\sec w + \tan w\right|\right]_0^{\psi/2} = \ln\left(\sec\frac{\psi}{2} + \tan\frac{\psi}{2}\right) - \ln 1 \quad &\text{(Barrow's rule; the argument is positive for $|\psi/2| \lt \pi/2$)} \\
> -\int_0^t\omega\,dt' &= -\omega\left[t'\right]_0^t = -\omega t \quad &\text{(antiderivative $t'$; Barrow's rule)} \\
> \sec x + \tan x &= \frac{1 + \sin x}{\cos x} = \frac{\left(\cos\tfrac{x}{2} + \sin\tfrac{x}{2}\right)^2}{\cos^2\tfrac{x}{2} - \sin^2\tfrac{x}{2}} \quad &\text{(half-angle forms: $1 + \sin x = (\cos\tfrac{x}{2} + \sin\tfrac{x}{2})^2$, $\cos x = \cos^2\tfrac{x}{2} - \sin^2\tfrac{x}{2}$)} \\
> &= \frac{\left(\cos\tfrac{x}{2} + \sin\tfrac{x}{2}\right)^2}{\left(\cos\tfrac{x}{2} - \sin\tfrac{x}{2}\right)\left(\cos\tfrac{x}{2} + \sin\tfrac{x}{2}\right)} = \frac{\cos\tfrac{x}{2} + \sin\tfrac{x}{2}}{\cos\tfrac{x}{2} - \sin\tfrac{x}{2}} \quad &\text{(difference of squares; common factor cancelled)} \\
> &= \frac{1 + \tan\tfrac{x}{2}}{1 - \tan\tfrac{x}{2}} = \tan\left(\frac{\pi}{4} + \frac{x}{2}\right) \quad &\text{(numerator and denominator divided by $\cos\tfrac{x}{2}$; tangent of a sum with $\tan\tfrac{\pi}{4} = 1$)} \\
> \tan\left(\frac{\pi}{4} + \frac{\psi}{4}\right) &= e^{-\omega t} \quad &\text{(exponential of both sides, $x = \psi/2$)} \\
> \psi &= 4\arctan\left(e^{-\omega t}\right) - \pi \quad &\text{(solved; $\pi/4 + \psi/4$ lies between 0 and $\pi/4$)} \\
> \cos\frac{\psi}{2} &= \cos\left(2\arctan e^{-\omega t} - \frac{\pi}{2}\right) = \sin\left(2\arctan e^{-\omega t}\right) = \frac{2e^{-\omega t}}{1 + e^{-2\omega t}} = \frac{1}{\cosh\omega t} \quad &\text{($\sin 2\beta = 2\tan\beta/(1 + \tan^2\beta)$)}
> \end{aligned}$$
>
> $$\boxed{\psi(t) = 4\arctan\left(e^{-\omega t}\right) - \pi, \qquad \cos\frac{\psi}{2} = \frac{1}{\cosh\omega t}, \qquad \dot\psi = -\frac{2\omega}{\cosh\omega t}}$$
>
> **Units:** $[\omega t] = [1]$
> **Meaning:** $\psi$ starts at 0 and tends to minus $\pi$ as $t$ grows, without reaching it in a finite time: with a rigid bar the skater creeps towards the centre $O$. The rate written with the hyperbolic cosine has the value $-2\omega$ at the start, as the initial-rate box requires.

#### (d) Tension on the bar

> [!derivation] Tension as a function of the angle and of time
> **Law:** tangent equation of the bar basis with the first integral substituted
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 8
>
> Write $c$ for $\cos(\psi/2)$, positive during the motion.
>
> $$\begin{aligned}
> T &= ma\left[\dot\psi^2 + 2\omega\dot\psi + \omega^2\left(1 + \cos\psi\right)\right] \quad &\text{(equation along the bar)} \\
> \dot\psi^2 &= 4\omega^2c^2, \quad \dot\psi = -2\omega c, \quad 1 + \cos\psi = 2c^2 \quad &\text{(sign box and half-angle identity)} \\
> T &= ma\omega^2\left(4c^2 - 4c + 2c^2\right) = ma\omega^2\left(6c^2 - 4c\right) \quad &\text{(substituted and collected)} \\
> &= 2ma\omega^2\,c\left(3c - 2\right) \quad &\text{(common factor $2c$)} \\
> T(t) &= \frac{2ma\omega^2}{\cosh\omega t}\left(\frac{3}{\cosh\omega t} - 2\right) \quad &\text{($c = 1/\cosh\omega t$)}
> \end{aligned}$$
>
> $$\boxed{T = 2ma\omega^2\cos\frac{\psi}{2}\left(3\cos\frac{\psi}{2} - 2\right)}$$
>
> **Units:** $[ma\omega^2] = [\mathrm{M}][\mathrm{L}][\mathrm{T^{-2}}] = [\mathrm{M\,L\,T^{-2}}]$, a force
> **Meaning:** at the start ($c$ equal to 1) the bar pulls with $2ma\omega^2$; the pull decreases as the skater swings in and turns into a push later on.

#### (e) String instead of the bar

> [!derivation] Instant at which a string goes slack
> **Law:** a string can only pull: it stays taut while the tension of the bar solution is not negative
> **Source:** Notes.pdf, Sec. 6.4; Problems.pdf, p. 8
>
> While the string is taut it behaves as the bar, so the motion and the tension are those found above. $c$ is the reciprocal of $\cosh\omega t$, so it decreases monotonically from 1 towards 0; the factor $c$ stays positive and the factor $3c - 2$ changes sign once.
>
> $$\begin{aligned}
> T &= 0 \iff 3c - 2 = 0 \iff \cos\frac{\psi}{2} = \frac23 \quad &\text{(first zero of the tension)} \\
> \psi_\ell &= -2\arccos\frac23 = -1.6821\ \text{rad} = -96.38^\circ \quad &\text{(negative branch of the motion)} \\
> \cosh\omega t_\ell &= \frac32 \quad &\text{($c = 1/\cosh\omega t$)} \\
> e^{\omega t_\ell} &= \frac32 + \sqrt{\frac94 - 1} = \frac{3 + \sqrt5}{2} \quad &\text{(roots of $e^{2x} - 3e^x + 1 = 0$ are $(3\pm\sqrt5)/2$, both positive; $t_\ell \gt 0$ needs $e^{\omega t_\ell} \gt 1$, so the larger one; the other is the mirror time $-t_\ell$)} \\
> \omega t_\ell &= \ln\frac{3 + \sqrt5}{2} = 0.9624 \quad &\text{(logarithm)} \\
> \left|\mathbf r_1^B\right| &= a\sqrt{2\left(1 + \cos\psi_\ell\right)} = 2a\cos\frac{\psi_\ell}{2} = \frac43\,a \quad &\text{(distance from $O$ at that instant)}
> \end{aligned}$$
>
> $$\boxed{\text{the string goes slack at } \psi_\ell = -2\arccos\frac23 \simeq -96.38^\circ, \quad t_\ell = \frac{1}{\omega}\ln\frac{3 + \sqrt5}{2} \simeq \frac{0.9624}{\omega}}$$
>
> **Units:** $[t_\ell] = [\omega^{-1}] = [\mathrm{T}]$; angles dimensionless
> **Meaning:** yes, it goes slack, once, after the string has turned 96.38 degrees clockwise from $Ox_1$ (it lags behind the vehicle), when the skater is at four thirds of $a$ from the centre. From then on, until the string becomes taut again (not studied here), no force acts in the plane and the skater moves in a straight line in $S_0$.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Relative acceleration | $\mathbf a_1^B = -a\left(\ddot\psi\sin\psi + \dot\psi^2\cos\psi\right)\mathbf i_1 + a\left(\ddot\psi\cos\psi - \dot\psi^2\sin\psi\right)\mathbf j_1 = a\ddot\psi\,\mathbf u_\perp - a\dot\psi^2\,\mathbf u_{AB}$ |
| (b) Centripetal term | $\boldsymbol\omega_{10}\times(\boldsymbol\omega_{10}\times\mathbf r_1^B) = -a\omega^2\left[(1 + \cos\psi)\mathbf i_1 + \sin\psi\,\mathbf j_1\right]$ |
| (b) Coriolis term | $2\boldsymbol\omega_{10}\times\mathbf v_1^B = -2a\omega\dot\psi\left(\cos\psi\,\mathbf i_1 + \sin\psi\,\mathbf j_1\right)$ |
| (c) Equation of motion and quadrature | $\ddot\psi + \omega^2\sin\psi = 0$; $\dot\psi = -2\omega\cos(\psi/2)$ for $-\pi \lt \psi \le 0$; $\int_0^{\psi}d\psi'/(2\cos(\psi'/2)) = -\int_0^t\omega\,dt'$, giving $\psi = 4\arctan(e^{-\omega t}) - \pi$ |
| (d) Tension | $T = 2ma\omega^2\cos(\psi/2)\left(3\cos(\psi/2) - 2\right)$ |
| (e) String | goes slack at $\psi = -2\arccos(2/3) \simeq -96.38^\circ$, at $t = \ln\frac{3 + \sqrt5}{2}/\omega \simeq 0.9624/\omega$ |
| Normal reaction of the plane | $N = mg$ |

**Check against the official key:** Problems.pdf, p. 72 prints the Coriolis acceleration, the "centrifugal acceleration" (the term called centripetal here, as in Notes.pdf, Eq. 3.25), the first-order equation of motion with its range, the tension and the angle at which the string goes slack. The box below sets them side by side with the results above: every one coincides, so there is no discrepancy.

> [!derivation] Comparison with the official key
> **Law:** term-by-term comparison of the results with the key
> **Source:** Problems.pdf, p. 72; Notes.pdf, Eq. 3.25
>
> $$\begin{aligned}
> \text{key: } \mathbf a_{cor} &= -2a\omega\dot\psi\left(\cos\psi\,\mathbf i_1 + \sin\psi\,\mathbf j_1\right) \quad &\text{(same as $2\boldsymbol\omega_{10}\times\mathbf v_1^B$, part (b))} \\
> \text{key: } \mathbf a_{cf} &= -a\omega^2\left[\left(1 + \cos\psi\right)\mathbf i_1 + \sin\psi\,\mathbf j_1\right] \quad &\text{(same as the centripetal term, part (b))} \\
> \text{key: } \dot\psi &= -2\omega\cos\left(\psi/2\right), \ -\pi \lt \psi \le 0 \quad &\text{(same as the sign box, part (c))} \\
> \text{key: } T &= 2ma\omega^2\cos\frac{\psi}{2}\left(3\cos\frac{\psi}{2} - 2\right) \quad &\text{(same as part (d))} \\
> \text{key: } \psi &= -2\arccos\left(2/3\right) \quad &\text{(same as part (e))}
> \end{aligned}$$
>
> $$\boxed{\text{all five results of the key coincide with this solution}}$$
>
> **Units:** accelerations $[\mathrm{L\,T^{-2}}]$, rate $[\mathrm{T^{-1}}]$, tension $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the key calls centrifugal acceleration the term that Notes.pdf calls centripetal; it is the same vector, pointing towards the axis.

> [!derivation] Independent check: mechanical energy in the rotating frame
> **Law:** in $S_1$ the mechanical energy is conserved when every force that does work there has a potential
> **Source:** [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]; Notes.pdf, Eq. 4.31
>
> Two reasons make the energy in $S_1$ a constant. First, the forces that do work in $S_1$ have a potential: $\boldsymbol\omega_{10}$ is constant, so the centrifugal force derives from $-\tfrac12 m\omega^2 r_\perp^2$, where $r_\perp$ is the distance to the axis through $O$ (here the whole of $|\mathbf r_1^B|$), while the force of the origin and the Euler force vanish. Second, the other forces do no work in $S_1$: the bar force lies along $\mathbf u_{AB}$, normal to the relative velocity along $\mathbf u_\perp$; the Coriolis force is normal to the relative velocity; the weight and the normal reaction are vertical.
>
> $$\begin{aligned}
> r_\perp^2 &= a^2\left(1 + \cos\psi\right)^2 + a^2\sin^2\psi = 2a^2\left(1 + \cos\psi\right) \quad &\text{(components of $\mathbf r_1^B$; Pythagorean identity)} \\
> E_1^B &= \tfrac12 m\,\mathbf v_1^B\cdot\mathbf v_1^B - \tfrac12 m\omega^2 r_\perp^2 = \tfrac12 ma^2\dot\psi^2 - ma^2\omega^2\left(1 + \cos\psi\right) \quad &\text{(kinetic energy in $S_1$ plus the centrifugal potential)} \\
> E_1^B(0) &= \tfrac12 ma^2\left(4\omega^2\right) - ma^2\omega^2\cdot 2 = 0 \quad &\text{($\dot\psi(0) = -2\omega$, $\psi(0) = 0$)} \\
> \dot\psi^2 &= 2\omega^2\left(1 + \cos\psi\right) \quad &\text{(constant energy equal to zero)}
> \end{aligned}$$
>
> $$\boxed{E_1^B = \tfrac12 ma^2\dot\psi^2 - ma^2\omega^2\left(1 + \cos\psi\right) = 0 \ \Rightarrow\ \dot\psi^2 = 2\omega^2\left(1 + \cos\psi\right)}$$
>
> **Units:** $[ma^2\omega^2] = [\mathrm{M\,L^2\,T^{-2}}]$, an energy
> **Meaning:** the energy route, which never uses the equation of motion, gives the same first integral; the energy is exactly that of the separatrix of the effective pendulum, which is why the skater only creeps towards the top position at $\psi$ equal to minus $\pi$.

> [!derivation] Check at the initial instant, in the inertial frame
> **Law:** composition of accelerations at the start; Newton's second law in $S_0$ along $\mathbf i_1$
> **Source:** Notes.pdf, Eq. 3.27; Notes.pdf, Eq. 4.59
>
> $$\begin{aligned}
> \ddot\psi(0) &= -\omega^2\sin 0 = 0, \quad \dot\psi(0) = -2\omega \quad &\text{(equation of motion; initial rate)} \\
> \mathbf a_1^B(0) &= -a\left(4\omega^2\right)\mathbf i_1 = -4a\omega^2\,\mathbf i_1 \quad &\text{(part (a) with $\mathbf u_{AB}(0) = \mathbf i_1$)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^B(0) &= -2a\omega\left(-2\omega\right)\mathbf i_1 = 4a\omega^2\,\mathbf i_1 \quad &\text{(part (b))} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^B(0)\right) &= -2a\omega^2\,\mathbf i_1 \quad &\text{(part (b) with $\psi = 0$)} \\
> \mathbf a_0^B(0) &= -4a\omega^2\,\mathbf i_1 + 4a\omega^2\,\mathbf i_1 - 2a\omega^2\,\mathbf i_1 = -2a\omega^2\,\mathbf i_1 \quad &\text{(sum)} \\
> -T(0)\,\mathbf i_1 &= m\,\mathbf a_0^B(0) \ \Rightarrow\ T(0) = 2ma\omega^2 \quad &\text{(Eq. 4.59 along $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{T(0) = 2ma\omega^2 = \left. 2ma\omega^2\,c\left(3c - 2\right)\right|_{c = 1}}$$
>
> **Units:** $[a\omega^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** at rest in $S_0$, the skater is set in motion by the bar alone, which pulls her towards the vehicle; the inertial frame gives the same tension as the rotating one.

> [!derivation] Limiting cases
> **Law:** the results evaluated at extreme values of the data and of time
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 8
>
> $$\begin{aligned}
> \omega \to 0:\quad \dot\psi &= -2\omega\cos\frac{\psi}{2} \to 0, \quad T \to 0 \quad &\text{(a vehicle at rest pulls nothing)} \\
> t \to \infty:\quad \psi &\to 4\arctan 0 - \pi = -\pi, \quad \mathbf r_1^B \to a\left(1 - 1\right)\mathbf i_1 = \mathbf 0 \quad &\text{(rigid bar: $B$ approaches $O$)} \\
> t \to \infty:\quad T &\to 2ma\omega^2\cdot 0\cdot\left(0 - 2\right) = 0 \quad &\text{(the bar unloads at the end)} \\
> t_\ell \lt t:\quad T &\lt 0 \quad &\text{(rigid bar in compression; $3c - 2 \lt 0$)}
> \end{aligned}$$
>
> $$\boxed{\omega \to 0:\ T \to 0; \qquad t \to \infty:\ \psi \to -\pi,\ B \to O,\ T \to 0^-}$$
>
> **Units:** $[T] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** a rigid bar pushes the skater after the instant at which a string would go slack, and the push dies out as she approaches the centre.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Skater on the circle of radius a about the vehicle, seen in S1 (Problem 07)", "intro": "The statement gives no numbers: unit values a = 1 m, ω = 1 rad/s, m = 1 kg. No archetype draws a horizontal circle centred off the axis, so the hoop wire stands for it and the view is set to Front XZ: there the hoop plane is the plane of S1 seen from above, with i1 to the right and the vertical of the view in the part of j1. The hoop is the relative path of the skater B, the circle of radius a about the vehicle A, which is the dot C at the distance a from O. The slider q is the bar angle plus 90°, so the default q = 90° is the start, ψ = 0 with B at (2a, 0); the green arrow is the relative velocity, along minus u⊥ because ψ̇(0) = −2ω. The frame of the archetype would turn about the vertical of the view, not about k1, so its frame slider must stay at zero and its rate is set to zero (no drag or Coriolis arrows): ω enters the readouts only. Move q down towards −90° to follow the motion, ψ from 0 towards −180°.", "params": {"wire": "hoop", "R": 1, "e": 1, "hgt": 0, "Omega": 0, "qdot": -2, "extent": 2.2, "a": 1, "w": 1, "m": 1}, "defaults": {"psi": 0, "q": 90}, "view": "front", "sliders": {"psi": {"label": "Frame angle (keep at 0: the view is the plane of S1)"}, "q": {"label": "Hoop angle q = ψ + 90°", "min": -89, "max": 90}}, "readouts": [{"label": "Bar angle ψ = q − 90°", "expr": "deg((q - pi/2))", "unit": "deg", "digits": 2}, {"label": "(c) ψ̇ = −2ω cos(ψ/2)", "expr": "-2*w*cos((q - pi/2)/2)", "unit": "rad/s", "digits": 4}, {"label": "(c) First integral ψ̇² = ψ̇(0)² + 2ω²(cos ψ − 1), ψ̇(0) = −2ω", "expr": "4*w^2 + 2*w^2*(cos((q - pi/2)) - 1)", "unit": "rad²/s²", "digits": 4}, {"label": "(c) Time from cos(ψ/2) = 1/cosh ωt", "expr": "log(1/cos((q - pi/2)/2) + sqrt(1/cos((q - pi/2)/2)^2 - 1))/w", "unit": "s", "digits": 4}, {"label": "(d) Tension T = 2maω² cos(ψ/2)(3 cos(ψ/2) − 2)", "expr": "2*m*a*w^2*cos((q - pi/2)/2)*(3*cos((q - pi/2)/2) - 2)", "unit": "N", "digits": 4}, {"label": "Distance OB = 2a cos(ψ/2)", "expr": "2*a*cos((q - pi/2)/2)", "unit": "m", "digits": 4}, {"label": "Distance OB read from the drawing", "expr": "sqrt(x1^2 + z1^2)", "unit": "m", "digits": 4}, {"label": "(e) A string goes slack at ψ_ℓ = −2 arccos(2/3)", "expr": "deg(-2*acos(2/3))", "unit": "deg", "digits": 2}, {"label": "(e) ... at t_ℓ = ln((3 + √5)/2)/ω", "expr": "log((3 + sqrt(5))/2)/w", "unit": "s", "digits": 4}, {"label": "Energy in S1, ½ma²ψ̇² − ma²ω²(1 + cos ψ) (zero)", "expr": "0.5*m*a^2*(2*w*cos((q - pi/2)/2))^2 - m*a^2*w^2*(1 + cos((q - pi/2)))", "unit": "J", "digits": 4}]}

---

