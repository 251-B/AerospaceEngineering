---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-34
title: "Problem 34: Particle on a Circular Wire in an Oscillating Vertical Plane"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 34: Particle on a Circular Wire in an Oscillating Vertical Plane"
heading_solution: "Problem 34: Particle on a Circular Wire in an Oscillating Vertical Plane"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 34: Particle on a Circular Wire in an Oscillating Vertical Plane

## Statement

A heavy point particle $P$ of mass $m$ slides without friction on a circular wire of center $C$ and radius $R$. The wire is located on a vertical plane $Oxy$ that rotates about the vertical axis $Oy$ with a prescribed angular frequency $\boldsymbol{\Omega}(t) = A\omega\sin(\omega t)\,\mathbf{j}$, where $A$ and $\omega$ are known positive constants, as shown in the figure. The angle that the vector $\overrightarrow{CP}$ makes with the $Ox$ axis is denoted $\varphi$.

![[attachments/EM/T5-P34-figure.png]]
*Figure: Circular wire of centre C and radius R in the vertical plane Oxy, passing through O, with C on the Ox axis; P on the wire at angle φ from Ox; the plane rotates about the vertical axis Oy with Ω(t); gravity g downward Source: Problems.pdf, p. 22.*

Answer the following questions in a reasoned way:

* **(a)** Write down the position, velocity and acceleration vectors of $P$ relative to the reference frame $Oxyz$, as a function of $\varphi$ and its derivatives.
* **(b)** Identify the forces that act on $P$, and write down their mathematical expression for a generic instant of time $t$.
* **(c)** Is the mechanical energy of $P$ conserved as seen from the $Oxy$ reference frame? Why?
* **(d)** Write down a single second order differential equation to calculate $\varphi$ as a function of time. Note that you do not need to solve this equation.
* **(e)** Compute the reaction of the wire on the particle $P$ as a function of $\varphi$, $\dot\varphi$ and $t$.
* **(f)** Assume now that $A^2 \ll g/(R\omega^2)$ and that the motion of $P$ is such that $\varphi = \delta - \pi/2$ with $\delta \ll 1$. Around what value of $\delta$ does the particle oscillate? Are there any values of $\omega$ for which the approximation $\delta \ll 1$ will not hold?

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ slides without friction on a circular wire of centre $C$ and radius $R$, in a vertical plane $Oxy$ that swings about the vertical axis $Oy$ with the prescribed angular velocity $A\omega\sin(\omega t)$ along $\mathbf j$ (Problems.pdf, p. 22). The statement asks for the relative position, velocity and acceleration, the forces, whether the mechanical energy seen from $Oxy$ is conserved, the equation of motion, the reaction, and the small oscillations about the lowest point. The wire is at rest in $Oxyz$, so the solution works there, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $O$ on the rotation axis (fixed), $\mathbf j_0$ vertical, up, $\mathbf k_0 = \mathbf i_0\times\mathbf j_0$ |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$, the frame $Oxyz$ of the statement, attached to the plane of the wire: $\mathbf i_1$ along $Ox$, $\mathbf j_1 = \mathbf j_0$ along the axis, $\mathbf k_1 = \mathbf i_1\times\mathbf j_1$ normal to the plane; it coincides with $S_0$ at $t = 0$ |
| Wire | circle of centre $C$ on $Ox$ at distance $R$ from $O$ and radius $R$: it passes through $O$ (read from the figure) |
| Polar basis at $P$ | $\{\mathbf e_r, \mathbf e_\varphi, \mathbf k_1\}$: $\mathbf e_r$ from $C$ to $P$, $\mathbf e_\varphi$ tangent in the sense of growing $\varphi$ |
| Coordinate | $\varphi$, angle at $C$ from $Ox$ to $\overrightarrow{CP}$, counterclockwise towards $\mathbf j_1$ |
| Angle of the plane | $\psi(t)$, rotation of $S_1$ about $\mathbf j_0$, with rate $\Omega(t) = A\omega\sin\omega t$ and $\psi(0) = 0$ |
| Constraints | $z_1 = 0$ and the circle: two holonomic, smooth, bilateral constraints, fixed in $S_1$ |
| Degrees of freedom | 3 minus 2: 1, the coordinate $\varphi(t)$ (the motion of the plane is prescribed) |
| Data | $m$ [kg], $R$ [m], $g$ [m s$^{-2}$], $A$ [1], $\omega$ [rad s$^{-1}$] |
| Unknowns | $\varphi(t)$; the reaction $\mathbf N = N_1\,\mathbf e_r + N_2\,\mathbf k_1$ (no tangential component: smooth wire) |
| Applied forces | weight $-mg\,\mathbf j_1$ |
| Inertia forces (in $S_1$) | Euler, centrifugal and Coriolis; no origin term ($O$ fixed) (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial; uniform gravity; smooth wire acting as a bead guide; the swing of the plane is imposed whatever the particle does |

### Change of Basis and Position Vector

> [!derivation] Angle turned by the plane
> **Law:** angle as the time integral of the angular rate; substitution in the integral; Barrow's rule
> **Source:** Notes.pdf, Eq. 1.62; Problems.pdf, p. 22
>
> The substitution $u$ equal to $\omega\tau$ has the differential $\omega\,d\tau$, and the limits 0 and $t$ become 0 and $\omega t$.
>
> $$\begin{aligned}
> \psi(t) &= \psi(0) + \int_0^t A\omega\sin\left(\omega\tau\right)d\tau = 0 + A\int_0^{\omega t}\sin u\,du \quad &\text{(rate integrated; $u = \omega\tau$, $du = \omega\,d\tau$)} \\
> &= A\left[-\cos u\right]_0^{\omega t} = A\left(-\cos\omega t + \cos 0\right) = A\left(1 - \cos\omega t\right) \quad &\text{(antiderivative; Barrow's rule)} \\
> \dot\psi &= A\omega\sin\omega t = \Omega(t) \quad &\text{(check: chain rule)}
> \end{aligned}$$
>
> $$\boxed{\psi(t) = A\left(1 - \cos\omega t\right), \qquad 0 \le \psi \le 2A}$$
>
> **Units:** $[A] = [\psi] = [1]$; $[A\omega] = [\mathrm{T^{-1}}]$
> **Meaning:** the plane swings back and forth between the angles 0 and $2A$; it does not spin.

![[attachments/EM-SOL/p34-top-view.svg]]

> [!derivation] Basis of the swinging plane: rotation by psi about j0
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf j_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf k_0$, the cross product of $\mathbf i_0$ and $\mathbf j_0$, points down the page (fingers from $\mathbf i_0$, to the right, towards $\mathbf j_0$, towards the reader; the thumb goes down the page), so minus $\mathbf k_0$ points up the page. A positive $\psi$ is counterclockwise in this view. $\mathbf i_1$ is $\mathbf i_0$ turned by $\psi$: hypotenuse 1, adjacent leg $\cos\psi$ along $\mathbf i_0$, opposite leg $\sin\psi$ up the page, along minus $\mathbf k_0$ (the minus sign). $\mathbf k_1$ is $\mathbf k_0$ turned by the same angle: adjacent leg $\cos\psi$ along $\mathbf k_0$, opposite leg $\sin\psi$ along plus $\mathbf i_0$.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\psi\,\mathbf i_0 - \sin\psi\,\mathbf k_0, \quad \mathbf j_1 = \mathbf j_0, \quad \mathbf k_1 = \sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf k_0 \quad &\text{(the two right triangles; axis)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\psi\cos\psi - \sin\psi\left(-\sin\psi\right)\right) = 1 \quad &\text{(expansion along the second row, cofactor sign $(-1)^{2+2}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\psi + \sin^2\psi = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{13} = -\cos\psi\sin\psi + \sin\psi\cos\psi = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\psi & 0 & \sin\psi \cr 0 & 1 & 0 \cr -\sin\psi & 0 & \cos\psi \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[\psi] = [1]$
> **Meaning:** the matrix of Eq. 1.19 with the angle $\psi$; the vertical, and with it the weight, is the same in both frames.

![[attachments/EM-SOL/p34-wire-plane.svg]]

> [!derivation] Position vector and polar basis in the plane of the wire
> **Law:** position through the centre of the circle; right triangle; polar basis and its derivatives
> **Source:** Notes.pdf, Eq. 2.24; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26; Notes.pdf, Eq. 3.16; Problems.pdf, p. 22
>
> The plane $Oxy$, fixed in $S_1$, is drawn with $\mathbf i_1$ to the right and $\mathbf j_1$ up, so $\mathbf k_1$ points out of the paper (⊙). From $O$ to $P$ the path goes through $C$, because the distance from $C$ is the constant one. Let $F$ be the foot of the perpendicular from $P$ to the $x$ axis: in the shaded right triangle $CFP$ (right angle at $F$) the hypotenuse is $CP$, of length $R$, the leg adjacent to $\varphi$ is $CF$, of length $R\cos\varphi$, along $\mathbf i_1$, and the opposite leg $FP$, of length $R\sin\varphi$, is along $\mathbf j_1$. The angle is measured from $\mathbf i_1$ counterclockwise towards $\mathbf j_1$: it is already the standard polar angle about $C$.
>
> $$\begin{aligned}
> \mathbf r_1^P &= \overrightarrow{OC} + \overrightarrow{CP} = R\,\mathbf i_1 + R\cos\varphi\,\mathbf i_1 + R\sin\varphi\,\mathbf j_1 = R\left(1 + \cos\varphi\right)\mathbf i_1 + R\sin\varphi\,\mathbf j_1 \quad &\text{(the two legs)} \\
> \mathbf e_r &= \frac{\overrightarrow{CP}}{R} = \cos\varphi\,\mathbf i_1 + \sin\varphi\,\mathbf j_1, \quad \mathbf e_\varphi = \frac{d\mathbf e_r}{d\varphi} = -\sin\varphi\,\mathbf i_1 + \cos\varphi\,\mathbf j_1 \quad &\text{(Eq. 2.24)} \\
> \frac{d\mathbf e_\varphi}{d\varphi} &= -\cos\varphi\,\mathbf i_1 - \sin\varphi\,\mathbf j_1 = -\mathbf e_r \quad &\text{(derivative of each component)} \\
> \mathbf e_r\times\mathbf e_\varphi &= \cos^2\varphi\,\mathbf i_1\times\mathbf j_1 - \sin^2\varphi\,\mathbf j_1\times\mathbf i_1 = \left(\cos^2\varphi + \sin^2\varphi\right)\mathbf k_1 = \mathbf k_1 \quad &\text{($\mathbf i_1\times\mathbf j_1 = \mathbf k_1$, $\mathbf j_1\times\mathbf i_1 = -\mathbf k_1$)} \\
> x_1^P &= R\left(1 + \cos\varphi\right) \ge 0 \quad &\text{(distance from $P$ to the axis $Oy$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = R\left(1 + \cos\varphi\right)\mathbf i_1 + R\sin\varphi\,\mathbf j_1, \quad \mathbf e_r = \cos\varphi\,\mathbf i_1 + \sin\varphi\,\mathbf j_1, \quad \mathbf e_\varphi = -\sin\varphi\,\mathbf i_1 + \cos\varphi\,\mathbf j_1}$$
>
> **Units:** $[R(1 + \cos\varphi)] = [R\sin\varphi] = [\mathrm{L}]$
> **Meaning:** at an angle of $\pi$ the particle is at $O$, on the axis; at minus a quarter turn it is at the lowest point of the wire. The abscissa is the lever arm of the centrifugal and Euler forces.

### Kinematics

> [!derivation] Motion of the swinging frame and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; angular acceleration; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \dot\psi\,\mathbf j_1 = \Omega\,\mathbf j_1 = A\omega\sin\omega t\,\mathbf j_1, \quad \mathbf v_0^O = \mathbf a_0^O = \mathbf 0 \quad &\text{(simple rotation about the fixed vertical; $O$ on the axis)} \\
> \boldsymbol\alpha_{10} &= \left.\frac{d\boldsymbol\omega_{10}}{dt}\right|_0 = \dot\Omega\,\mathbf j_1 = A\omega^2\cos\omega t\,\mathbf j_1 \quad &\text{(Eq. 3.9; $\mathbf j_1$ fixed; chain rule)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \Omega\,\mathbf j_1\times\mathbf i_1 = -\Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \mathbf 0, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \Omega\,\mathbf j_1\times\mathbf k_1 = \Omega\,\mathbf i_1 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(\cos\psi\,\mathbf i_0 - \sin\psi\,\mathbf k_0\right) &= -\dot\psi\sin\psi\,\mathbf i_0 - \dot\psi\cos\psi\,\mathbf k_0 = -\Omega\,\mathbf k_1 \quad &\text{(check: chain rule on the components of $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = A\omega\sin\omega t\,\mathbf j_1, \quad \boldsymbol\alpha_{10} = A\omega^2\cos\omega t\,\mathbf j_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = -\Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \Omega\,\mathbf i_1}$$
>
> **Units:** $[A\omega] = [\mathrm{T^{-1}}]$; $[A\omega^2] = [\mathrm{T^{-2}}]$
> **Meaning:** the rate of the plane changes in time, so an Euler term appears; the angular acceleration is parallel to the angular velocity, both along the fixed axis.

#### (a) Relative position, velocity and acceleration

> [!derivation] Relative velocity and relative acceleration
> **Law:** time derivatives in $S_1$, where $\mathbf i_1$, $\mathbf j_1$ are constant; chain rule and product rule
> **Source:** Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26; Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Problems.pdf, p. 22
>
> $$\begin{aligned}
> \frac{d}{dt}\cos\varphi &= -\sin\varphi\,\dot\varphi, \quad \frac{d}{dt}\sin\varphi = \cos\varphi\,\dot\varphi \quad &\text{(chain rule)} \\
> \mathbf v_1^P &= -R\sin\varphi\,\dot\varphi\,\mathbf i_1 + R\cos\varphi\,\dot\varphi\,\mathbf j_1 = R\dot\varphi\,\mathbf e_\varphi \quad &\text{(components differentiated; Eq. 3.19)} \\
> \left.\frac{d\mathbf e_\varphi}{dt}\right|_1 &= \frac{d\mathbf e_\varphi}{d\varphi}\,\dot\varphi = -\dot\varphi\,\mathbf e_r \quad &\text{(chain rule)} \\
> \mathbf a_1^P &= \left.\frac{d}{dt}\left(R\dot\varphi\,\mathbf e_\varphi\right)\right|_1 = R\ddot\varphi\,\mathbf e_\varphi + R\dot\varphi\left(-\dot\varphi\,\mathbf e_r\right) \quad &\text{(product rule; Eq. 3.24)} \\
> &= -R\left(\ddot\varphi\sin\varphi + \dot\varphi^2\cos\varphi\right)\mathbf i_1 + R\left(\ddot\varphi\cos\varphi - \dot\varphi^2\sin\varphi\right)\mathbf j_1 \quad &\text{(in $\mathcal B_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = R\left(1 + \cos\varphi\right)\mathbf i_1 + R\sin\varphi\,\mathbf j_1, \quad \mathbf v_1^P = R\dot\varphi\,\mathbf e_\varphi, \quad \mathbf a_1^P = R\ddot\varphi\,\mathbf e_\varphi - R\dot\varphi^2\,\mathbf e_r}$$
>
> **Units:** $[R\dot\varphi] = [\mathrm{L\,T^{-1}}]$; $[R\ddot\varphi] = [R\dot\varphi^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** circular motion about $C$ seen in the plane: tangential acceleration and centripetal acceleration towards $C$.

> [!derivation] Absolute acceleration: Euler, centripetal and Coriolis terms
> **Law:** time derivative in $S_0$ of the position written in the swinging basis; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> Write the position as $x\,\mathbf i_1 + y\,\mathbf j_1$, with $x$ and $y$ the two components of the boxed position; the time derivatives of $x$ and $y$ are the components of the relative velocity.
>
> $$\begin{aligned}
> \mathbf v_0^P &= \dot x\,\mathbf i_1 + \dot y\,\mathbf j_1 + x\left(-\Omega\,\mathbf k_1\right) = \mathbf v_1^P - \Omega x\,\mathbf k_1 \quad &\text{(product rule; derivative of $\mathbf i_1$; $\mathbf j_1$ constant)} \\
> \left.\frac{d\mathbf v_1^P}{dt}\right|_0 &= \mathbf a_1^P + \dot x\left(-\Omega\,\mathbf k_1\right) \quad &\text{(product rule; the turning of $\mathbf i_1$ inside $\mathbf v_1^P$)} \\
> \left.\frac{d}{dt}\right|_0\left(-\Omega x\,\mathbf k_1\right) &= -\dot\Omega x\,\mathbf k_1 - \Omega\dot x\,\mathbf k_1 - \Omega x\,\Omega\,\mathbf i_1 \quad &\text{(product rule on three factors; derivative of $\mathbf k_1$)} \\
> \boldsymbol\alpha_{10}\times\mathbf r_1^P &= \dot\Omega\,\mathbf j_1\times\left(x\,\mathbf i_1 + y\,\mathbf j_1\right) = -\dot\Omega x\,\mathbf k_1 \quad &\text{(the $\dot\Omega$ term: Euler)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P &= 2\Omega\,\mathbf j_1\times\left(\dot x\,\mathbf i_1 + \dot y\,\mathbf j_1\right) = -2\Omega\dot x\,\mathbf k_1 = 2\Omega R\sin\varphi\,\dot\varphi\,\mathbf k_1 \quad &\text{(the two $\Omega\dot x$ terms: Coriolis; $\dot x = -R\sin\varphi\,\dot\varphi$)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \Omega\,\mathbf j_1\times\left(-\Omega x\,\mathbf k_1\right) = -\Omega^2x\,\mathbf i_1 \quad &\text{(the $\mathbf i_1$ term: centripetal)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = \mathbf a_1^P - \dot\Omega R\left(1 + \cos\varphi\right)\mathbf k_1 - \Omega^2R\left(1 + \cos\varphi\right)\mathbf i_1 + 2\Omega R\sin\varphi\,\dot\varphi\,\mathbf k_1}$$
>
> **Units:** $[\dot\Omega R] = [\Omega^2R] = [\Omega R\dot\varphi] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the Euler and Coriolis terms are normal to the plane of the wire; the centripetal term points horizontally to the axis.

### Forces and Equations of Motion

![[attachments/EM-SOL/p34-fbd.svg]]

#### (b) Forces acting on P

> [!derivation] Actual and inertia forces on the particle
> **Law:** weight; smooth reaction normal to the tangent; inertia forces of a non-inertial frame
> **Source:** Notes.pdf, Eq. 4.62; Notes.pdf, Eq. 6.16; [Lecture 5, Slide 28]; Problems.pdf, p. 22
>
> $$\begin{aligned}
> \mathbf W &= -mg\,\mathbf j_1 \quad &\text{(weight; $\mathbf j_1$ is the vertical)} \\
> \mathbf N &= N_1\,\mathbf e_r + N_2\,\mathbf k_1 = N_1\cos\varphi\,\mathbf i_1 + N_1\sin\varphi\,\mathbf j_1 + N_2\,\mathbf k_1 \quad &\text{(smooth wire: no component along $\mathbf e_\varphi$)} \\
> \mathbf F_A &= -m\,\mathbf a_0^O = \mathbf 0 \quad &\text{($O$ fixed)} \\
> \mathbf F_E &= -m\,\boldsymbol\alpha_{10}\times\mathbf r_1^P = mA\omega^2R\cos\omega t\left(1 + \cos\varphi\right)\mathbf k_1 \quad &\text{(Euler: composition box times $-m$)} \\
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = mA^2\omega^2R\sin^2\omega t\left(1 + \cos\varphi\right)\mathbf i_1 \quad &\text{(centrifugal; $\Omega^2 = A^2\omega^2\sin^2\omega t$)} \\
> \mathbf F_{COR} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = -2mA\omega R\sin\omega t\sin\varphi\,\dot\varphi\,\mathbf k_1 \quad &\text{(Coriolis: composition box times $-m$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf W = -mg\,\mathbf j_1, \quad \mathbf N = N_1\,\mathbf e_r + N_2\,\mathbf k_1, \quad \mathbf F_C = mA^2\omega^2R\sin^2\omega t\left(1 + \cos\varphi\right)\mathbf i_1, \cr \mathbf F_E = mA\omega^2R\cos\omega t\left(1 + \cos\varphi\right)\mathbf k_1, \quad \mathbf F_{COR} = -2mA\omega R\sin\omega t\sin\varphi\,\dot\varphi\,\mathbf k_1 \end{gathered}}$$
>
> **Units:** $[mg] = [mA^2\omega^2R] = [mA\omega^2R] = [mA\omega R\dot\varphi] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** two actual forces (weight and reaction) and three inertia forces: the centrifugal force lies in the plane and pushes away from the axis; the Euler and Coriolis forces are normal to the plane.

> [!derivation] Projections of Newton's second law on the polar basis
> **Law:** Newton's second law in a non-inertial frame, projected on $\{\mathbf e_r, \mathbf e_\varphi, \mathbf k_1\}$
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.17; [Lecture 5, Slide 28]
>
> The projections of $\mathbf i_1$ on $\mathbf e_r$ and $\mathbf e_\varphi$ are the cosine and minus the sine; those of $\mathbf j_1$ are the sine and the cosine.
>
> $$\begin{aligned}
> \mathbf e_\varphi:\ mR\ddot\varphi &= -mg\cos\varphi - mA^2\omega^2R\sin^2\omega t\left(1 + \cos\varphi\right)\sin\varphi \quad &\text{(weight and centrifugal; the reaction and the $\mathbf k_1$ forces drop out)} \\
> \mathbf e_r:\ -mR\dot\varphi^2 &= N_1 - mg\sin\varphi + mA^2\omega^2R\sin^2\omega t\left(1 + \cos\varphi\right)\cos\varphi \quad &\text{(radial)} \\
> \mathbf k_1:\ 0 &= N_2 + mA\omega^2R\cos\omega t\left(1 + \cos\varphi\right) - 2mA\omega R\sin\omega t\sin\varphi\,\dot\varphi \quad &\text{(normal to the plane)}
> \end{aligned}$$
>
> $$\boxed{\text{three scalar equations for the three unknowns } \varphi,\ N_1,\ N_2}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** only the tangential equation is free of the reaction; it is the equation of motion of part (d). The other two give the reaction of part (e).

#### (d) Equation of motion

> [!derivation] Single second-order equation for phi
> **Law:** tangential component of Newton's second law in $S_1$
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 22
>
> $$\begin{aligned}
> mR\ddot\varphi + mg\cos\varphi + mA^2\omega^2R\sin^2\omega t\left(1 + \cos\varphi\right)\sin\varphi &= 0 \quad &\text{(tangential equation, all terms on the left)} \\
> \ddot\varphi + \frac{g}{R}\cos\varphi + A^2\omega^2\sin^2\omega t\left(1 + \cos\varphi\right)\sin\varphi &= 0 \quad &\text{(divided by $mR$)}
> \end{aligned}$$
>
> $$\boxed{\ddot\varphi + \frac{g}{R}\cos\varphi + A^2\omega^2\left(1 + \cos\varphi\right)\sin^2\left(\omega t\right)\sin\varphi = 0}$$
>
> **Units:** $[\ddot\varphi] = [g/R] = [A^2\omega^2] = [\mathrm{T^{-2}}]$
> **Meaning:** a nonlinear pendulum about the lowest point whose coefficient changes periodically in time: the swing of the plane enters only through the centrifugal force.

#### (e) Reaction of the wire

> [!derivation] Components of the reaction
> **Law:** radial and normal components of Newton's second law in $S_1$
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.18; Notes.pdf, Eq. 6.19; Problems.pdf, p. 22
>
> $$\begin{aligned}
> N_1 &= mg\sin\varphi - mA^2\omega^2R\sin^2\omega t\left(1 + \cos\varphi\right)\cos\varphi - mR\dot\varphi^2 \quad &\text{(radial equation solved for $N_1$; Eq. 6.18)} \\
> N_2 &= 2mA\omega R\sin\omega t\sin\varphi\,\dot\varphi - mA\omega^2R\cos\omega t\left(1 + \cos\varphi\right) \quad &\text{(normal equation solved for $N_2$; Eq. 6.19)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf N = N_1\cos\varphi\,\mathbf i_1 + N_1\sin\varphi\,\mathbf j_1 + N_2\,\mathbf k_1, \cr N_1 = mg\sin\varphi - mA^2R\omega^2\left(1 + \cos\varphi\right)\sin^2\left(\omega t\right)\cos\varphi - mR\dot\varphi^2, \cr N_2 = 2mAR\omega\,\dot\varphi\sin\varphi\sin\left(\omega t\right) - mAR\omega^2\left(1 + \cos\varphi\right)\cos\left(\omega t\right) \end{gathered}}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the normal component is the push the wire must give to carry the particle with the swinging plane: it balances the Euler and Coriolis forces. It depends on time even at rest in the plane, through the Euler term.

### Answers and Checks

#### (c) Is the mechanical energy conserved in Oxy?

> [!derivation] Power of each force in the swinging frame
> **Law:** power of each force on the relative velocity; potential of the centrifugal force; time derivative of the energy along the motion
> **Source:** Notes.pdf, Eq. 4.14; Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> The reaction, the Euler force and the Coriolis force do no work in $S_1$ (the wire is at rest there; the last two are normal to the plane that holds the relative velocity). The weight has the potential $mgR\sin\varphi$. The centrifugal force has, at each instant, the potential minus one half of $m\Omega^2$ times the squared distance to the axis, but this potential depends explicitly on time because $\Omega$ does. Write $E_1^P$ for the kinetic energy in $S_1$ plus these two potentials.
>
> $$\begin{aligned}
> \left(\mathbf N + \mathbf F_E + \mathbf F_{COR}\right)\cdot\mathbf v_1^P &= \left(N_1\,\mathbf e_r + \left(N_2 + F_{E} + F_{COR}\right)\mathbf k_1\right)\cdot R\dot\varphi\,\mathbf e_\varphi = 0 \quad &\text{(no power)} \\
> E_1^P &= \tfrac12 mR^2\dot\varphi^2 + mgR\sin\varphi - \tfrac12 m\Omega^2R^2\left(1 + \cos\varphi\right)^2 \quad &\text{(kinetic plus the two potentials)} \\
> \frac{dE_1^P}{dt} &= mR^2\dot\varphi\ddot\varphi + mgR\cos\varphi\,\dot\varphi + m\Omega^2R^2\left(1 + \cos\varphi\right)\sin\varphi\,\dot\varphi - m\Omega\dot\Omega R^2\left(1 + \cos\varphi\right)^2 \quad &\text{(product rule; chain rule on each factor)} \\
> &= mR^2\dot\varphi\left[\ddot\varphi + \frac{g}{R}\cos\varphi + \Omega^2\left(1 + \cos\varphi\right)\sin\varphi\right] - m\Omega\dot\Omega R^2\left(1 + \cos\varphi\right)^2 \quad &\text{(first three terms grouped)} \\
> &= -m\Omega\dot\Omega R^2\left(1 + \cos\varphi\right)^2 = -mA^2\omega^3R^2\sin\omega t\cos\omega t\left(1 + \cos\varphi\right)^2 \quad &\text{(bracket zero by part (d); $\Omega\dot\Omega$ substituted)}
> \end{aligned}$$
>
> $$\boxed{\frac{dE_1^P}{dt} = -mA^2\omega^3R^2\sin\left(\omega t\right)\cos\left(\omega t\right)\left(1 + \cos\varphi\right)^2 \ne 0: \ \text{not conserved}}$$
>
> **Units:** $[mA^2\omega^3R^2] = [\mathrm{M\,L^2\,T^{-3}}]$, a power
> **Meaning:** no. The rate of the plane is not constant, so the centrifugal force has no potential independent of time, and the energy changes at the rate of the explicit time derivative of that potential. With a constant rate the energy would be conserved: the Euler force would vanish and the Coriolis force does no work. The energy in $S_0$ is not conserved either: there the wire moves and its normal reaction works.

#### (f) Small oscillations about the lowest point

> [!derivation] Linearised equation about the lowest point
> **Law:** Taylor expansion to first order about the equilibrium; neglect of the small parametric term
> **Source:** Notes.pdf, Eq. 4.46; Notes.pdf, Eq. 5.32; Problems.pdf, p. 22
>
> With $\varphi$ equal to $\delta$ minus a quarter turn, the difference formulas give the cosine and the sine of $\varphi$; then the first-order Taylor expansions in $\delta$ are kept. The hypothesis on $A$ makes the product of $A^2\omega^2$ and $\delta$ small against $g/R$ times $\delta$.
>
> $$\begin{aligned}
> \cos\varphi &= \cos\delta\cos\tfrac{\pi}{2} + \sin\delta\sin\tfrac{\pi}{2} = \sin\delta \simeq \delta \quad &\text{(difference formula; Taylor)} \\
> \sin\varphi &= \sin\delta\cos\tfrac{\pi}{2} - \cos\delta\sin\tfrac{\pi}{2} = -\cos\delta \simeq -1 \quad &\text{(difference formula; Taylor, error of order $\delta^2$)} \\
> \ddot\varphi &= \ddot\delta \quad &\text{(the quarter turn is constant)} \\
> \ddot\delta + \frac{g}{R}\delta - A^2\omega^2\sin^2\omega t\left(1 + \delta\right) &= 0 \quad &\text{(part (d), first order in $\delta$)} \\
> A^2\omega^2\sin^2\omega t\,\delta &\ll \frac{g}{R}\delta \quad &\text{(hypothesis $A^2 \ll g/(R\omega^2)$: term dropped)} \\
> \sin^2\omega t &= \tfrac12\left(1 - \cos 2\omega t\right) \quad &\text{(double-angle identity)}
> \end{aligned}$$
>
> $$\boxed{\ddot\delta + \frac{g}{R}\delta = \frac{A^2\omega^2}{2}\left[1 - \cos\left(2\omega t\right)\right]}$$
>
> **Units:** $[g\delta/R] = [A^2\omega^2] = [\mathrm{T^{-2}}]$
> **Meaning:** a harmonic oscillator of natural frequency the square root of $g/R$, driven by a constant push and a push at twice the frequency of the swing; both come from the mean and the oscillating part of the centrifugal force.

> [!derivation] Solution: mean position and the frequency of breakdown
> **Law:** general solution of the forced undamped oscillator as homogeneous plus particular solution; resonance
> **Source:** Notes.pdf, Eq. 5.6; Notes.pdf, Eq. 5.7; Notes.pdf, Eq. 5.32; Notes.pdf, Eq. 5.41; Notes.pdf, Sec. 5.4
>
> Write $\omega_n$ for the square root of $g/R$. A particular solution is a constant $\delta_0$ plus a term $D_1\cos 2\omega t$; the second derivative of that term is written before it is substituted.
>
> $$\begin{aligned}
> \omega_n^2\delta_0 &= \frac{A^2\omega^2}{2} \;\Rightarrow\; \delta_0 = \frac{A^2\omega^2}{2\omega_n^2} = \frac{A^2R\omega^2}{2g} \quad &\text{(constant part)} \\
> \frac{d}{dt}\left(D_1\cos 2\omega t\right) &= -2\omega D_1\sin 2\omega t, \quad \frac{d^2}{dt^2}\left(D_1\cos 2\omega t\right) = -4\omega^2D_1\cos 2\omega t \quad &\text{(chain rule, twice)} \\
> \left(\omega_n^2 - 4\omega^2\right)D_1 &= -\frac{A^2\omega^2}{2} \;\Rightarrow\; D_1 = -\frac{A^2\omega^2}{2\left(\omega_n^2 - 4\omega^2\right)} \quad &\text{(oscillating part, $2\omega \ne \omega_n$)} \\
> \delta(t) &= \delta_0 + D_1\cos 2\omega t + a\cos\omega_nt + b\sin\omega_nt \quad &\text{(Eq. 5.7 for the homogeneous part; $a$, $b$ from the initial conditions)} \\
> 2\omega = \omega_n:\quad \delta_p &= K\,t\sin\omega_nt, \quad \ddot\delta_p = 2K\omega_n\cos\omega_nt - K\omega_n^2t\sin\omega_nt \quad &\text{(trial at exact resonance; product rule)} \\
> \ddot\delta_p + \omega_n^2\delta_p &= 2K\omega_n\cos\omega_nt = -\frac{A^2\omega^2}{2}\cos\omega_nt \;\Rightarrow\; K = -\frac{A^2\omega^2}{4\omega_n} \quad &\text{(amplitude growing linearly in time)}
> \end{aligned}$$
>
> $$\boxed{\delta \text{ oscillates about } \delta_0 = \frac{A^2R\omega^2}{2g} \text{ with } \omega_n = \sqrt{\frac{g}{R}}; \qquad \delta \ll 1 \text{ fails near } 2\omega = \sqrt{\frac{g}{R}}}$$
>
> **Units:** $[\delta_0] = [A^2R\omega^2/g] = [1]$; $[\omega_n] = [\mathrm{T^{-1}}]$
> **Meaning:** the mean position is shifted outward, away from the axis, by the mean centrifugal force, and the shift is small precisely because of the hypothesis on $A$. When twice the swing frequency approaches the natural frequency the forced amplitude grows without bound (no damping), so the small-angle hypothesis breaks down.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Position, velocity, acceleration | $\mathbf r_1^P = R(1 + \cos\varphi)\,\mathbf i_1 + R\sin\varphi\,\mathbf j_1$, $\mathbf v_1^P = R\dot\varphi\,\mathbf e_\varphi$, $\mathbf a_1^P = R\ddot\varphi\,\mathbf e_\varphi - R\dot\varphi^2\,\mathbf e_r$, with $\mathbf e_r = \cos\varphi\,\mathbf i_1 + \sin\varphi\,\mathbf j_1$, $\mathbf e_\varphi = -\sin\varphi\,\mathbf i_1 + \cos\varphi\,\mathbf j_1$ |
| (b) Forces | weight $-mg\,\mathbf j_1$; reaction $N_1\mathbf e_r + N_2\mathbf k_1$; $\mathbf F_A = \mathbf 0$; Euler $mA\omega^2R\cos\omega t(1 + \cos\varphi)\,\mathbf k_1$; centrifugal $mA^2\omega^2R\sin^2\omega t(1 + \cos\varphi)\,\mathbf i_1$; Coriolis $-2mA\omega R\sin\omega t\sin\varphi\,\dot\varphi\,\mathbf k_1$ |
| (c) Energy in $Oxy$ | not conserved: the centrifugal potential depends explicitly on time; $dE_1^P/dt = -mA^2\omega^3R^2\sin\omega t\cos\omega t(1 + \cos\varphi)^2$ |
| (d) Equation of motion | $\ddot\varphi + (g/R)\cos\varphi + A^2\omega^2(1 + \cos\varphi)\sin^2(\omega t)\sin\varphi = 0$ |
| (e) Reaction | $\mathbf N = N_1\cos\varphi\,\mathbf i_1 + N_1\sin\varphi\,\mathbf j_1 + N_2\mathbf k_1$, $N_1 = mg\sin\varphi - mA^2R\omega^2(1 + \cos\varphi)\sin^2(\omega t)\cos\varphi - mR\dot\varphi^2$, $N_2 = 2mAR\omega\dot\varphi\sin\varphi\sin(\omega t) - mAR\omega^2(1 + \cos\varphi)\cos(\omega t)$ |
| (f) Oscillation | $\ddot\delta + (g/R)\delta = \frac{A^2\omega^2}{2}[1 - \cos 2\omega t]$; oscillation about $\delta_0 = A^2R\omega^2/(2g)$ with $\omega_n = \sqrt{g/R}$; the approximation fails near $\omega = \frac12\sqrt{g/R}$ (resonance) |

**Check against the official key:** Problems.pdf, p. 75 prints the equation of motion, the reaction with the components $N_1$ and $N_2$, the linearised equation, the centre of oscillation, the natural frequency and the resonance condition. All coincide with parts (d), (e) and (f), term by term (box below).

> [!derivation] Comparison with the official key
> **Law:** term-by-term comparison
> **Source:** Problems.pdf, p. 75
>
> $$\begin{aligned}
> \text{key: } \ddot\varphi + \frac{g\cos\varphi}{R} + A^2\omega^2\left(1 + \cos\varphi\right)\sin^2\left(\omega t\right)\sin\varphi &= 0 \quad &\text{(part (d))} \\
> \text{key: } \mathbf N = N_1\cos\varphi\,\mathbf i + N_1\sin\varphi\,\mathbf j + N_2\,\mathbf k&, \text{ with the same } N_1,\ N_2 \quad &\text{(part (e); the key's $\mathbf i, \mathbf j, \mathbf k$ are $\mathcal B_1$)} \\
> \text{key: } \ddot\delta + \frac{g}{R}\delta = \frac{A^2\omega^2}{2}\left[1 - \cos\left(2\omega t\right)\right]&, \quad \delta_0 = \frac{A^2R\omega^2}{2g}, \quad \omega_n = \sqrt{\frac{g}{R}}, \quad 2\omega \simeq \omega_n \quad &\text{(part (f))}
> \end{aligned}$$
>
> $$\boxed{\text{equation of motion, reaction and small oscillations coincide with the key}}$$
>
> **Units:** as in parts (d) to (f)
> **Meaning:** no discrepancy.

> [!derivation] Independent check: angular momentum about the vertical axis
> **Law:** angular momentum about the fixed point $O$ and its rate, equal to the moment of the actual forces
> **Source:** Notes.pdf, Eq. 4.48; Notes.pdf, Eq. 4.53
>
> In $\mathcal B_1$ the position has the components $(x, y, 0)$ and the absolute velocity $(\dot x, \dot y, -\Omega x)$ (composition box). The component along $\mathbf j_1$ of a vector product is the third component of the first factor times the first of the second minus the first of the first times the third of the second. The weight and the in-plane reaction lie in the plane, which contains the axis: no axial moment.
>
> $$\begin{aligned}
> \mathbf H_{O,0}\cdot\mathbf j_1 &= m\left(0\cdot\dot x - x\left(-\Omega x\right)\right) = m\Omega x^2 \quad &\text{(Eq. 4.48)} \\
> \mathbf M_O\cdot\mathbf j_1 &= 0\cdot N_x - x\,N_2 = -xN_2 \quad &\text{(only $N_2\,\mathbf k_1$ at the lever arm $x$)} \\
> m\dot\Omega x^2 + 2m\Omega x\dot x &= -xN_2 \quad &\text{(Eq. 4.53; product rule and chain rule)} \\
> N_2 &= -m\dot\Omega x - 2m\Omega\dot x = -mA\omega^2\cos\omega t\,R\left(1 + \cos\varphi\right) + 2mA\omega\sin\omega t\,R\sin\varphi\,\dot\varphi \quad &\text{(divided by $-x$; $\dot x = -R\sin\varphi\,\dot\varphi$)}
> \end{aligned}$$
>
> $$\boxed{N_2 = 2mAR\omega\,\dot\varphi\sin\varphi\sin\omega t - mAR\omega^2\left(1 + \cos\varphi\right)\cos\omega t \quad (x \ne 0)}$$
>
> **Units:** $[xN_2] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the same normal reaction as part (e), found without inertia forces.

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.38; Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> A \to 0:\quad \ddot\varphi + \frac{g}{R}\cos\varphi &= 0, \quad N_2 = 0 \quad &\text{(pendulum in a fixed plane, about the lowest point)} \\
> A \to 0:\quad \delta_0 &\to 0 \quad &\text{(no outward shift without swing)} \\
> \omega \to 0,\ A \text{ fixed}:\quad \Omega &\to 0, \quad \dot\Omega \to 0 \quad &\text{(the same pendulum)}
> \end{aligned}$$
>
> $$\boxed{A \to 0 \text{ or } \omega \to 0: \text{ simple pendulum in a fixed vertical plane, } N_2 \to 0}$$
>
> **Units:** dimensionless
> **Meaning:** without the swing of the plane the inertia forces vanish and the particle is a pendulum on a fixed circle.

> [!example] Interactive simulator
> sim: {"archetype": "oscillator-phase", "title": "Small oscillation about the lowest point under the swing of the plane, part (f) (Problem 34)", "intro": "The statement gives no numbers: sample values R = 1 m, g = 9.81 m/s², m = 1 kg, A = 0.2 and ω = 1.2 rad/s, so A² is far below g/(Rω²) as part (f) assumes, and a sample start at the lowest point at rest, δ(0) = 0 and δ̇(0) = 0. The circular wire and the swinging plane are not drawn: the archetype draws the linearised equation of part (f). Its mass is the coordinate δ − δ0, in radians, measured from the centre δ0 of the oscillation, and it is forced at 2ω, the frequency of the swing squared; the default ratio r is 2ω/ω_n. Moving r towards 1 shows the resonance 2ω = √(g/R) of part (f), with the forcing amplitude kept at its default (the true amplitude grows with ω²). The damping ratio must stay at zero. The readouts give δ, φ, the swing of the plane and the full equation of motion of part (d) at the drawn instant.", "params": {"mode": "forced", "wn": 3.132091953, "zeta": 0, "r": 0.766261028, "x0": -0.002935779817, "v0": 0, "delta": -0.002935779817, "tmax": 10, "extent": 0.012, "Rw": 1.0, "g": 9.81, "Asw": 0.2, "w": 1.2, "m": 1, "d0": 0.002935779817}, "defaults": {"t": 0, "zeta": 0, "r": 0.766261028}, "sliders": {"zeta": {"label": "Damping ratio ζ (keep at 0)"}}, "readouts": [{"label": "δ = δ0 + x, the angle above the lowest point", "expr": "d0 + x", "unit": "rad", "digits": 6}, {"label": "Angle φ = δ − 90° of the statement", "expr": "deg((d0 + x - pi/2))", "unit": "deg", "digits": 4}, {"label": "(f) Centre of the oscillation δ0 = A²Rω²/(2g)", "expr": "Asw^2*Rw*w^2/(2*g)", "unit": "rad", "digits": 6}, {"label": "(f) Natural frequency ω_n = √(g/R)", "expr": "sqrt(g/Rw)", "unit": "rad/s", "digits": 4}, {"label": "(f) δ ≪ 1 fails near the swing rate ω = √(g/R)/2", "expr": "sqrt(g/Rw)/2", "unit": "rad/s", "digits": 4}, {"label": "Swing rate set by the slider r, rω_n/2", "expr": "r*sqrt(g/Rw)/2", "unit": "rad/s", "digits": 4}, {"label": "Swing angle of the plane ψ = A(1 − cos ωt)", "expr": "deg(Asw*(1 - cos(w*t)))", "unit": "deg", "digits": 3}, {"label": "Rate of the plane Ω = Aω sin ωt", "expr": "Asw*w*sin(w*t)", "unit": "rad/s", "digits": 4}, {"label": "(d) φ̈ = −(g/R) cos φ − A²ω²(1 + cos φ) sin²(ωt) sin φ", "expr": "-(g/Rw)*cos((d0 + x - pi/2)) - Asw^2*w^2*(1 + cos((d0 + x - pi/2)))*sin(w*t)^2*sin((d0 + x - pi/2))", "unit": "rad/s²", "digits": 5}, {"label": "(c) dE1/dt = −mA²ω³R² sin ωt cos ωt (1 + cos φ)²", "expr": "-m*Asw^2*w^3*Rw^2*sin(w*t)*cos(w*t)*(1 + cos((d0 + x - pi/2)))^2", "unit": "W", "digits": 6}]}

---

