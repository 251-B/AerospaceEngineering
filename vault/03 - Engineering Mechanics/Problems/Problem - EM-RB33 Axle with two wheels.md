---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-33
title: "Problem RB-33: Axle with two wheels"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-33: Axle with two wheels"
heading_solution: "Problem RB-33: Axle with two wheels"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-33: Axle with two wheels

## Statement

Two thin, heavy, homogeneous wheels, of center $C_1$ and $C_2$ and radius $a$ and $2a$ respectively, are connected to each other with a massless, perpendicular axle of length $\sqrt{3}\,a$ forming a single rigid body $b$ as shown in the figure. The surface density of the wheel material is $\sigma$. We label the points of the rigid body that are in contact with the ground at each instant as $P$ and $Q$. The friction coefficient $\mu$ between the wheels and the ground is sufficiently large to ensure that the wheels always roll without slipping. We define the inertial reference frame $S_0$ and the auxiliary, rotating reference frame $S_1$ as shown. We also define other auxiliary vectors in the figure, $\mathbf i_2, \mathbf j_2, \mathbf i_3, \mathbf j_3$. The axis $Oy_1$ follows points $P$ and $Q$ as they move. The angle $\psi$ is measured between the axes $Ox_0$ and $Ox_1$. The angle $\phi$ is the angle that the wheels have rotated about the axle since the initial instant of time. Initially, $\psi = 0$, $\phi = 0$, and vector $\mathbf i_3$ points in the direction of $\mathbf{C_2Q}$.

Hint: Observe that the points $O$, $C_1$, and $C_2$ are always aligned. Remember to define all the vector bases that you use as a function of the vectors $\mathbf i_0$, $\mathbf j_0$, $\mathbf k_0$, or other, already defined vectors.

![[attachments/EM/T8-RB33-figure.png]]
*Figure: Two wheels of radii $a$ and $2a$ with centres $C_1$ and $C_2$ joined by the axle, with the inertial basis $\mathbf i_0$, $\mathbf j_0$, $\mathbf k_0 \equiv \mathbf k_1$, the auxiliary vectors $\mathbf i_2 \equiv \mathbf i_1$, $\mathbf j_2 \equiv \mathbf j_3$, $\mathbf i_3$, $\mathbf j_1$, the contact points $P$ and $Q$, the angles $\psi$ and $\phi$, and gravity $\mathbf g$ Source: Problems.pdf, p. 63.*

* **(a)** Compute the total mass $m$, the distance between point $C_1$ on the axle and the center of mass $G$, and the tensor of inertia about $G$ of the object.

    **Hint**: the tensor of inertia of a thin, homogeneous disk of mass $M$ and radius $L$ about its center $C$, expressed in a vector basis **with the second unit vector perpendicular to the disk**, is given by:

    $$\mathcal I_C = \frac{ML^2}{4}\begin{bmatrix} 1 & 0 & 0 \\ 0 & 2 & 0 \\ 0 & 0 & 1 \end{bmatrix}$$

    In the rest of the problem, you can name the resulting inertia tensor components with letters $A$, $B$, etc. and use them instead of their numerical expressions.

* **(b)** Write down the position, velocity, and acceleration of $G$, and the angular velocity and acceleration of the rigid body $b$, with respect to $S_0$.
* **(c)** Find out the kinematic relation between $\psi$ and $\phi$.
* **(d)** Identify and write down the general expression of all the forces acting on the rigid body, and reduce them to the resultant force and resultant moment of force about $G$.
* **(e)** Write down the equations of motion for the rigid body in the form of 6 scalar differential equations.
* **(f)** Find out the maximum value of $\dot\psi$ for which both wheels remain in contact with the ground.
* **(g)** Discuss whether the mechanical energy of the rigid body in $S_0$ is conserved in this problem. Note that you do not need to write down the equation of mechanical energy.
* **(h)** Is the system of equations of question (e) closed? Why, or why not?

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a rigid body $b$ made of two thin homogeneous wheels of surface density $\sigma$, of centres $C_1$ and $C_2$ and radii $a$ and $2a$, joined by a massless axle of length $\sqrt3\,a$ normal to both wheels. Both wheels touch the horizontal ground, at the body points $P$ and $Q$, and roll without slipping. Gravity acts downwards.
* **Fixed frame:** $S_0\{O; \mathbf i_0, \mathbf j_0, \mathbf k_0\}$, with $\mathbf k_0$ vertical upwards and $O$ the point of the ground where the line of the axle meets it (figure). The ground is at rest, so this frame is inertial.
* **Rotating frame:** $S_1\{O; \mathbf i_1, \mathbf j_1, \mathbf k_1\}$, turned by $\psi$ about $\mathbf k_0$, with $\mathbf j_1$ along $OPQ$ on the ground and $\mathbf k_1$ equal to $\mathbf k_0$.
* **Frame of the axle:** $\mathcal B_2$, the basis $\{\mathbf i_2, \mathbf j_2, \mathbf k_2\}$ with $\mathbf i_2$ equal to $\mathbf i_1$ and $\mathbf j_2$ along the axle from $O$ through $C_1$ to $C_2$; it is fixed in $S_1$ (the inclination of the axle is constant, see below).
* **Body basis:** $\mathcal B_3$, the basis $\{\mathbf i_3, \mathbf j_3, \mathbf k_3\}$ with $\mathbf j_3$ equal to $\mathbf j_2$, turned by $\phi$ about the axle; at the initial instant $\mathbf i_3$ points along $C_2Q$. Read from the figure of the statement: $\mathbf i_3$ is drawn turned from the line $C_2Q$ towards $\mathbf i_2$ (towards the viewer), so $\phi$ is positive about minus $\mathbf j_2$ (right-hand rule along the axle oriented from $C_2$ to $C_1$). With the opposite sense the rolling condition would only change its sign, and nothing else changes, because $\phi$ is eliminated before the dynamics.
* **Degrees of freedom:** a free body has six coordinates. Contact of both wheels with the ground gives two conditions (Notes.pdf, Eq. 13.1); they fix the height and the inclination of the axle. Of the four remaining coordinates, the two coordinates of $O$ on the ground stay constant in the motion, as the figure takes them (rolling at $P$ and $Q$ forbids any velocity of the apex of the cone that the wheels define); the angles $\psi$ and $\phi$ remain. Rolling adds one relation between them (part (c)): the body has **one degree of freedom**.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Surface density of the wheels | $\sigma$ | kg/m$^2$ |
| Radius of the small wheel (centre $C_1$) | $a$ | m |
| Radius of the large wheel (centre $C_2$) | $2a$ | m |
| Length of the axle, massless, normal to both wheels | $\sqrt3\,a$ | m |
| Angles | $\psi$ (about $\mathbf k_0$), $\phi$ (about the axle) | rad |
| Initial state | $\psi = 0$, $\phi = 0$, $\mathbf i_3$ along $C_2Q$ | rad |
| Gravity | $g$, along $-\mathbf k_0$ | m/s$^2$ |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb33-rot-psi.svg]]

> [!derivation] Rotating basis: rotation by psi about k0
> **Law:** simple rotation about the third axis; right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View from above with $\mathbf k_0$ out of the paper (⊙). In the figure $\mathbf j_0$ is turned into $\mathbf j_1$ (and $\mathbf i_0$ into $\mathbf i_1$) by a counterclockwise turn seen from above, a positive rotation about $\mathbf k_0$. Triangle of $\mathbf i_1$: hypotenuse 1, adjacent leg along $\mathbf i_0$ (cosine of $\psi$), opposite leg along $\mathbf j_0$ (sine). Triangle of $\mathbf j_1$: adjacent leg along $\mathbf j_0$ (cosine), opposite leg along minus $\mathbf i_0$ (sine).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0, \qquad \mathbf k_1 = \mathbf k_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi & 0 \cr \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{10} &= \dot\psi\,\mathbf k_0, \qquad \dot{\mathbf i}_1 = \dot\psi\,\mathbf j_1, \qquad \dot{\mathbf j}_1 = -\dot\psi\,\mathbf i_1 \quad &\text{(Poisson: $\mathbf k_0\times\mathbf i_1 = \mathbf j_1$, $\mathbf k_0\times\mathbf j_1 = -\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0, \qquad \boldsymbol\omega_{10} = \dot\psi\,\mathbf k_0}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** $S_1$ carries the vertical plane that contains the axle and the two contact points.

![[attachments/EM-SOL/rb33-cone.svg]]

> [!derivation] Geometry of the axle and rotation by 30 deg about i1
> **Law:** lowest point of a wheel normal to its axle; similar right triangles; simple rotation about the first axis
> **Source:** Notes.pdf, Eq. 13.1; Notes.pdf, Eq. 9.17; Notes.pdf, Sec. 9.2
>
> The lowest point of a wheel lies in the vertical plane through its axis, so $C_1$, $C_2$, $P$, $Q$ lie in the vertical plane of $\mathbf j_1$ and $\mathbf k_1$; $C_1P$ and $C_2Q$ are radii, normal to the axle in that plane, hence parallel. The axle line meets the ground at $O$ (hint: $O$, $C_1$, $C_2$ aligned). View of that plane with $\mathbf j_1$ to the right and $\mathbf k_1$ up; the product of $\mathbf j_1$ and $\mathbf k_1$ is $\mathbf i_1$, so $\mathbf i_1$ points out of the paper (⊙) and a positive rotation about it looks counterclockwise. Right triangle $OC_1P$: right angle at $C_1$, adjacent leg $OC_1$ along the axle, opposite leg $C_1P$ of length $a$, hypotenuse $OP$ on the ground; $\gamma$ is the angle at $O$. Right triangle $OC_2Q$: the same angle, opposite leg $2a$.
>
> $$\begin{aligned}
> \frac{a}{OC_1} &= \frac{2a}{OC_1 + \sqrt3\,a} \;\Rightarrow\; OC_1 = \sqrt3\,a, \qquad OC_2 = 2\sqrt3\,a \quad &\text{(similar triangles; $OC_2$ is $OC_1$ plus the axle)} \\
> \tan\gamma &= \frac{a}{\sqrt3\,a} = \frac{1}{\sqrt3} \;\Rightarrow\; \gamma = \frac\pi6, \qquad OP = \sqrt{3a^2 + a^2} = 2a, \qquad OQ = 4a \quad &\text{(opposite over adjacent; Pythagoras)} \\
> \mathbf j_2 &= \cos\gamma\,\mathbf j_1 + \sin\gamma\,\mathbf k_1 = \frac{\sqrt3}{2}\,\mathbf j_1 + \frac12\,\mathbf k_1 \quad &\text{(triangle of $\mathbf j_2$: adjacent leg along $\mathbf j_1$, opposite leg along $\mathbf k_1$)} \\
> \mathbf k_2 &= -\sin\gamma\,\mathbf j_1 + \cos\gamma\,\mathbf k_1 = -\frac12\,\mathbf j_1 + \frac{\sqrt3}{2}\,\mathbf k_1 \quad &\text{(counterclockwise turn: the tip of $\mathbf k_1$ moves to minus $\mathbf j_1$)} \\
> [{}_1R_2] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \tfrac{\sqrt3}{2} & -\tfrac12 \cr 0 & \tfrac12 & \tfrac{\sqrt3}{2} \end{bmatrix}, \qquad \det[{}_1R_2] = \frac34 + \frac14 = 1 \quad &\text{(columns: $\mathbf i_2$, $\mathbf j_2$, $\mathbf k_2$ in $\mathcal B_1$; expand along the first row)} \\
> [{}_1R_2][{}_1R_2]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \tfrac34 + \tfrac14 & \tfrac{\sqrt3}{4} - \tfrac{\sqrt3}{4} \cr 0 & \tfrac{\sqrt3}{4} - \tfrac{\sqrt3}{4} & \tfrac14 + \tfrac34 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf j_1 &= \frac{\sqrt3}{2}\,\mathbf j_2 - \frac12\,\mathbf k_2, \qquad \mathbf k_1 = \frac12\,\mathbf j_2 + \frac{\sqrt3}{2}\,\mathbf k_2 \quad &\text{(rows: the inverse is the transpose)} \\
> \overrightarrow{C_1P} &= -a\,\mathbf k_2, \qquad \overrightarrow{C_2Q} = -2a\,\mathbf k_2 \quad &\text{(radii normal to the axle, pointing down in the plane)}
> \end{aligned}$$
>
> $$\boxed{OC_1 = \sqrt3\,a, \quad OC_2 = 2\sqrt3\,a, \quad OP = 2a, \quad OQ = 4a, \quad \gamma = \frac\pi6, \quad \mathbf j_2 = \frac{\sqrt3}{2}\,\mathbf j_1 + \frac12\,\mathbf k_1, \quad \mathbf k_2 = -\frac12\,\mathbf j_1 + \frac{\sqrt3}{2}\,\mathbf k_1}$$
>
> **Units:** lengths in $[\mathrm L]$; dimensionless basis
> **Meaning:** the wheels behave as two sections of a cone with its apex at $O$ and half-angle 30 deg; the axle stays 30 deg above the ground, so $\mathcal B_2$ is fixed in $S_1$. Check: $\sqrt3 a\,\mathbf j_2$ minus $a\,\mathbf k_2$ is $2a\,\mathbf j_1$, the point $P$ on the ground.

![[attachments/EM-SOL/rb33-rot-phi.svg]]

> [!derivation] Body basis: rotation by phi about the axle
> **Law:** simple rotation about the second axis, taken about minus $\mathbf j_2$ as in the figure of the statement; right-hand rule with that axis out of the paper
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Sec. 9.2
>
> View along the axle from $O$, with $\mathbf j_2$ pointing into the paper (⊗), so minus $\mathbf j_2$ points out of it (⊙), $\mathbf i_2$ to the right and $\mathbf k_2$ up; this is right-handed because the product of $\mathbf i_2$ and $\mathbf k_2$ is minus $\mathbf j_2$. In the figure of the statement $\mathbf i_3$ has turned from the line $C_2Q$ (minus $\mathbf k_2$, down) towards $\mathbf i_2$, a counterclockwise turn in this view, that is a positive rotation about minus $\mathbf j_2$. At $\phi$ zero the body basis is $\{-\mathbf k_2, \mathbf j_2, \mathbf i_2\}$ ($\mathbf i_3$ along $C_2Q$; the product of $-\mathbf k_2$ and $\mathbf j_2$ is $\mathbf i_2$). The counterclockwise turn by $\phi$ carries the tip of $-\mathbf k_2$ towards $\mathbf i_2$ and the tip of $\mathbf i_2$ towards $\mathbf k_2$. Triangle of $\mathbf i_3$: hypotenuse 1, adjacent leg along minus $\mathbf k_2$ (cosine of $\phi$), opposite leg along $\mathbf i_2$ (sine). Triangle of $\mathbf k_3$: adjacent leg along $\mathbf i_2$ (cosine), opposite leg along $\mathbf k_2$ (sine).
>
> $$\begin{aligned}
> \mathbf i_3 &= \sin\phi\,\mathbf i_2 - \cos\phi\,\mathbf k_2, \qquad \mathbf j_3 = \mathbf j_2, \qquad \mathbf k_3 = \cos\phi\,\mathbf i_2 + \sin\phi\,\mathbf k_2 \quad &\text{(legs of the two triangles)} \\
> [{}_2R_3] &= \begin{bmatrix} \sin\phi & 0 & \cos\phi \cr 0 & 1 & 0 \cr -\cos\phi & 0 & \sin\phi \end{bmatrix} \quad &\text{(columns: $\mathbf i_3$, $\mathbf j_3$, $\mathbf k_3$ in $\mathcal B_2$)} \\
> \det[{}_2R_3] &= 1\cdot\left(\sin\phi\,\sin\phi - \cos\phi\left(-\cos\phi\right)\right) = 1 \quad &\text{(expand along the second row)} \\
> [{}_2R_3][{}_2R_3]^T &= \begin{bmatrix} \sin^2\phi + \cos^2\phi & 0 & -\sin\phi\cos\phi + \cos\phi\sin\phi \cr 0 & 1 & 0 \cr -\cos\phi\sin\phi + \sin\phi\cos\phi & 0 & \cos^2\phi + \sin^2\phi \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{32} &= -\dot\phi\,\mathbf j_2, \qquad \boldsymbol\omega_{21} = \mathbf 0 \quad &\text{(rotation about minus $\mathbf j_2$; $\mathcal B_2$ fixed in $S_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_3 = \sin\phi\,\mathbf i_2 - \cos\phi\,\mathbf k_2, \qquad \mathbf k_3 = \cos\phi\,\mathbf i_2 + \sin\phi\,\mathbf k_2, \qquad \boldsymbol\omega_{32} = -\dot\phi\,\mathbf j_2}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** $\phi$ only marks the turn of the wheels about the axle; the wheels are bodies of revolution about $\mathbf j_2$, so the inertia tensor will not depend on it.

> [!derivation] Part (b): angular velocity and angular acceleration
> **Law:** composition of angular velocities; derivative of a vector with components in the rotating basis $\mathcal B_1$ (Coriolis theorem)
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Eq. 3.8; Notes.pdf, Sec. 15.1
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0} &= \boldsymbol\omega_{32} + \boldsymbol\omega_{21} + \boldsymbol\omega_{10} = -\dot\phi\,\mathbf j_2 + \dot\psi\,\mathbf k_1 \quad &\text{(composition, Eq. 9.21)} \\
> &= -\frac{\sqrt3}{2}\,\dot\phi\,\mathbf j_1 + \left(\dot\psi - \frac12\,\dot\phi\right)\mathbf k_1 \quad &\text{($\mathbf j_2$ in $\mathcal B_1$)} \\
> \boldsymbol\alpha_{b0} &= \left.\frac{d\boldsymbol\omega_{b0}}{dt}\right|_1 + \dot\psi\,\mathbf k_1\times\boldsymbol\omega_{b0} = -\frac{\sqrt3}{2}\,\ddot\phi\,\mathbf j_1 + \left(\ddot\psi - \frac12\,\ddot\phi\right)\mathbf k_1 - \dot\psi\,\frac{\sqrt3}{2}\,\dot\phi\,\mathbf k_1\times\mathbf j_1 \quad &\text{(Coriolis theorem with $S_1$, Eq. 3.8)} \\
> &= \frac{\sqrt3}{2}\,\dot\psi\dot\phi\,\mathbf i_1 - \frac{\sqrt3}{2}\,\ddot\phi\,\mathbf j_1 + \left(\ddot\psi - \frac12\,\ddot\phi\right)\mathbf k_1 \quad &\text{($\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0} = -\frac{\sqrt3}{2}\,\dot\phi\,\mathbf j_1 + \left(\dot\psi - \frac{\dot\phi}{2}\right)\mathbf k_1, \qquad \boldsymbol\alpha_{b0} = \frac{\sqrt3}{2}\,\dot\psi\dot\phi\,\mathbf i_1 - \frac{\sqrt3}{2}\,\ddot\phi\,\mathbf j_1 + \left(\ddot\psi - \frac{\ddot\phi}{2}\right)\mathbf k_1}$$
>
> **Units:** $[\mathrm{T^{-1}}]$; $[\mathrm{T^{-2}}]$
> **Meaning:** the term along $\mathbf i_1$ appears because the spin vector along the axle is carried round the vertical by the rate of $\psi$.

> [!derivation] Part (b): position, velocity and acceleration of G
> **Law:** position along the axle; derivative of a vector written in the rotating basis $\mathcal B_1$; Poisson's formula; product rule
> **Source:** Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 2.6; [Lecture 7, Slide 6]
>
> $G$ lies on the axle at $\tfrac45\sqrt3\,a$ from $C_1$ (centre of mass box below), so at $\sqrt3 a$ plus that distance from $O$.
>
> $$\begin{aligned}
> \mathbf r_0^G &= \left(\sqrt3\,a + \frac45\sqrt3\,a\right)\mathbf j_2 = \frac{9\sqrt3}{5}\,a\,\mathbf j_2 \quad &\text{(sum of segments along the axle)} \\
> &= \frac{9\sqrt3}{5}\,a\left(\frac{\sqrt3}{2}\,\mathbf j_1 + \frac12\,\mathbf k_1\right) = \frac{27}{10}\,a\,\mathbf j_1 + \frac{9\sqrt3}{10}\,a\,\mathbf k_1 \quad &\text{($\mathbf j_2$ in $\mathcal B_1$)} \\
> \mathbf v_0^G &= \frac{27}{10}\,a\,\dot{\mathbf j}_1 = -\frac{27}{10}\,a\,\dot\psi\,\mathbf i_1 \quad &\text{(constant components; Poisson)} \\
> \mathbf a_0^G &= -\frac{27}{10}\,a\left(\ddot\psi\,\mathbf i_1 + \dot\psi\,\dot{\mathbf i}_1\right) = -\frac{27}{10}\,a\left(\ddot\psi\,\mathbf i_1 + \dot\psi^2\,\mathbf j_1\right) \quad &\text{(product rule; Poisson)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = \frac{27}{10}\,a\,\mathbf j_1 + \frac{9\sqrt3}{10}\,a\,\mathbf k_1, \qquad \mathbf v_0^G = -\frac{27}{10}\,a\,\dot\psi\,\mathbf i_1, \qquad \mathbf a_0^G = -\frac{27}{10}\,a\left(\ddot\psi\,\mathbf i_1 + \dot\psi^2\,\mathbf j_1\right)}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm{L\,T^{-1}}]$; $[\mathrm{L\,T^{-2}}]$
> **Meaning:** $G$ moves on a horizontal circle of radius $\tfrac{27}{10}a$ about the vertical through $O$, at the constant height $\tfrac{9\sqrt3}{10}a$ (about 1.56 times $a$); the term along minus $\mathbf j_1$ is the centripetal acceleration, towards the axis.

> [!derivation] Part (c): rolling without slip at P and Q
> **Law:** velocity field of the rigid body; rolling without slipping on the ground at rest; integration with Barrow's rule
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2
>
> The velocity of $C_1$ follows from its position $\sqrt3 a\,\mathbf j_2$, that is $\tfrac32 a\,\mathbf j_1$ plus $\tfrac{\sqrt3}{2}a\,\mathbf k_1$, exactly as for $G$. Products needed: $\mathbf j_1\times\mathbf k_2$ is $\tfrac{\sqrt3}{2}\mathbf i_1$ and $\mathbf k_1\times\mathbf k_2$ is $\tfrac12\mathbf i_1$ (from $\mathbf k_2$ in $\mathcal B_1$).
>
> $$\begin{aligned}
> \mathbf v_0^{C_1} &= -\frac32\,a\,\dot\psi\,\mathbf i_1 \quad &\text{(Poisson on $\mathbf j_1$)} \\
> \boldsymbol\omega_{b0}\times\overrightarrow{C_1P} &= -a\left[-\frac{\sqrt3}{2}\,\dot\phi\,\mathbf j_1\times\mathbf k_2 + \left(\dot\psi - \frac{\dot\phi}{2}\right)\mathbf k_1\times\mathbf k_2\right] = -a\left(-\frac34\,\dot\phi + \frac12\,\dot\psi - \frac14\,\dot\phi\right)\mathbf i_1 \quad &\text{($\overrightarrow{C_1P} = -a\,\mathbf k_2$; distribute)} \\
> \mathbf v_0^{P(b)} &= \mathbf v_0^{C_1} + \boldsymbol\omega_{b0}\times\overrightarrow{C_1P} = -a\left(2\,\dot\psi - \dot\phi\right)\mathbf i_1 \quad &\text{(velocity field, Eq. 9.3; collect)} \\
> \mathbf v_0^{Q(b)} &= -3a\,\dot\psi\,\mathbf i_1 - 2a\left(\frac12\,\dot\psi - \dot\phi\right)\mathbf i_1 = -2a\left(2\,\dot\psi - \dot\phi\right)\mathbf i_1 \quad &\text{(same steps from $C_2$, with $2\sqrt3 a\,\mathbf j_2$ and $-2a\,\mathbf k_2$)} \\
> 2\,\dot\psi - \dot\phi &= 0 \quad &\text{(no slip at $P$ and at $Q$, Eq. 13.5: the same condition)} \\
> \int_0^{\phi} d\phi' &= 2\int_0^{\psi} d\psi' \;\Rightarrow\; \left[\phi'\right]_0^{\phi} = 2\left[\psi'\right]_0^{\psi} \;\Rightarrow\; \phi = 2\,\psi \quad &\text{(separate; antiderivatives; Barrow's rule with both initial values zero)} \\
> \boldsymbol\omega_{b0} &= -\sqrt3\,\dot\psi\,\mathbf j_1, \qquad \boldsymbol\alpha_{b0} = \sqrt3\,\dot\psi^2\,\mathbf i_1 - \sqrt3\,\ddot\psi\,\mathbf j_1 \quad &\text{(part (b) with the rate of $\phi$ equal to twice the rate of $\psi$)}
> \end{aligned}$$
>
> $$\boxed{\dot\phi = 2\,\dot\psi, \qquad \phi = 2\,\psi, \qquad \boldsymbol\omega_{b0} = -\sqrt3\,\dot\psi\,\mathbf j_1, \qquad \boldsymbol\alpha_{b0} = \sqrt3\left(\dot\psi^2\,\mathbf i_1 - \ddot\psi\,\mathbf j_1\right)}$$
>
> **Units:** $[\mathrm{T^{-1}}]$; $[\mathrm{T^{-2}}]$
> **Meaning:** the two contact conditions coincide because both contact points lie on the generatrix $OPQ$ of the same cone: once the vertical component of the angular velocity cancels, the angular velocity lies along $OPQ$, the instantaneous axis, and every point of that line (also $O$) is at rest. The wheels turn twice as fast as the axle goes round, in the sense of minus $\mathbf j_2$, the positive sense of $\phi$ in the figure (with the opposite convention for $\phi$, the relation would read $\phi$ equal to $-2\psi$).

### Center of Mass and Inertia Tensor

> [!derivation] Part (a): mass and centre of mass
> **Law:** homogeneous plates: mass equal to density times area; centre of mass of a system as the mass-weighted mean
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.8; Notes.pdf, Eq. 13.11; [Lecture 8, Slide 17]
>
> Each wheel is symmetric about its centre; the axle is massless.
>
> $$\begin{aligned}
> m_1 &= \sigma\pi a^2, \qquad m_2 = \sigma\pi\left(2a\right)^2 = 4\sigma\pi a^2 \quad &\text{(areas of the wheels)} \\
> m &= m_1 + m_2 = 5\sigma\pi a^2, \qquad m_1 = \frac m5, \quad m_2 = \frac{4m}{5} \quad &\text{(sum)} \\
> m\,\overrightarrow{C_1G} &= m_1\,\mathbf 0 + m_2\,\sqrt3\,a\,\mathbf j_2 \quad &\text{(first moments about $C_1$, Eq. 13.11)} \\
> \overrightarrow{C_1G} &= \frac45\sqrt3\,a\,\mathbf j_2, \qquad \overrightarrow{GC_2} = \frac15\sqrt3\,a\,\mathbf j_2 \quad &\text{(divide by $m$; the rest of the axle)}
> \end{aligned}$$
>
> $$\boxed{m = 5\pi\sigma a^2, \qquad \left|C_1G\right| = \frac{4\sqrt3}{5}\,a \approx 1.386\,a}$$
>
> **Units:** kg; m
> **Meaning:** the large wheel has four times the mass of the small one, so $G$ is four fifths of the way from $C_1$ to $C_2$.

> [!derivation] Part (a): inertia tensor of one thin wheel about its centre
> **Law:** moments and products of inertia as area integrals in polar coordinates (jacobian $\rho$)
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.15; Notes.pdf, Eq. 10.5; [Lecture 8, Slide 16]
>
> A wheel of mass $M$, radius $L$, centre $C$, in the plane of $\mathbf i_2$ and $\mathbf k_2$, normal $\mathbf j_2$. Polar coordinates $(\rho, \chi)$ with $\rho\cos\chi$ along $\mathbf i_2$ and $\rho\sin\chi$ along $\mathbf k_2$; area element $\rho\,d\rho\,d\chi$; $M$ is $\sigma\pi L^2$.
>
> $$\begin{aligned}
> I_{yy} &= \sigma\int_0^{2\pi}\int_0^{L}\rho^2\,\rho\,d\rho\,d\chi = \sigma\left[\chi\right]_0^{2\pi}\left[\frac{\rho^4}{4}\right]_0^{L} = \frac{\sigma\pi L^4}{2} = \frac{ML^2}{2} \quad &\text{(normal axis: squared distance $\rho^2$; Barrow's rule)} \\
> I_{xx} &= \sigma\int_0^{2\pi}\sin^2\chi\,d\chi\int_0^{L}\rho^3\,d\rho = \sigma\left[\frac\chi2 - \frac{\sin 2\chi}{4}\right]_0^{2\pi}\frac{L^4}{4} = \sigma\pi\,\frac{L^4}{4} = \frac{ML^2}{4} \quad &\text{(axis $\mathbf i_2$: squared distance $\rho^2\sin^2\chi$; Barrow's rule)} \\
> I_{zz} &= \sigma\left[\frac\chi2 + \frac{\sin 2\chi}{4}\right]_0^{2\pi}\frac{L^4}{4} = \frac{ML^2}{4} \quad &\text{(axis $\mathbf k_2$: squared distance $\rho^2\cos^2\chi$)} \\
> I_{xz} &= \sigma\int_0^{2\pi}\sin\chi\cos\chi\,d\chi\int_0^{L}\rho^3\,d\rho = \sigma\left[\frac{\sin^2\chi}{2}\right]_0^{2\pi}\frac{L^4}{4} = 0 \quad &\text{(product; the products with the normal coordinate are zero, Eq. 10.15)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_C = \frac{ML^2}{4}\begin{bmatrix} 1 & 0 & 0 \cr 0 & 2 & 0 \cr 0 & 0 & 1 \end{bmatrix} \ \text{in } \mathcal B_2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** this is the tensor of the hint of the statement, recovered from its integrals.

> [!derivation] Part (a): inertia tensor of the body about G
> **Law:** Steiner's theorem for each wheel; additivity
> **Source:** Notes.pdf, Eq. 10.48; Notes.pdf, Sec. 10.8.1; [Lecture 8, Slide 18]
>
> Each centre is displaced from $G$ along $\mathbf j_2$ only, by $d_1$ for $C_1$ and $d_2$ for $C_2$. Steiner's theorem adds to the central tensor of each wheel its mass times the square of the displacement on the diagonal terms of the two axes normal to the displacement ($\mathbf i_2$ and $\mathbf k_2$), nothing on the axis of the displacement, and no products (the displacement has one component only).
>
> $$\begin{aligned}
> d_1^2 &= \left(\frac{4\sqrt3}{5}\,a\right)^2 = \frac{48}{25}\,a^2, \qquad d_2^2 = \left(\frac{\sqrt3}{5}\,a\right)^2 = \frac{3}{25}\,a^2 \quad &\text{(distances from $G$)} \\
> A &= \frac{m_1 a^2}{4} + m_1 d_1^2 + \frac{m_2\left(2a\right)^2}{4} + m_2 d_2^2 \quad &\text{(Eq. 10.48 for the axes $\mathbf i_2$ and $\mathbf k_2$)} \\
> &= m a^2\left(\frac{1}{20} + \frac{48}{125} + \frac45 + \frac{12}{125}\right) = m a^2\,\frac{25 + 192 + 400 + 48}{500} = \frac{133}{100}\,m a^2 \quad &\text{(masses $m/5$ and $4m/5$; common denominator)} \\
> B &= \frac{m_1 a^2}{2} + \frac{m_2\left(2a\right)^2}{2} = m a^2\left(\frac{1}{10} + \frac85\right) = \frac{17}{10}\,m a^2 \quad &\text{(axis of the displacement: no Steiner term)} \\
> [{}_2R_3]^T\,\mathrm{diag}\left(A, B, A\right)[{}_2R_3] &= \mathrm{diag}\left(A\sin^2\phi + A\cos^2\phi,\ B,\ A\cos^2\phi + A\sin^2\phi\right) \quad &\text{(same matrix in $\mathcal B_3$: the off-diagonal terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G = \begin{bmatrix} A & 0 & 0 \cr 0 & B & 0 \cr 0 & 0 & A \end{bmatrix} \text{ in } \mathcal B_2 \text{ and } \mathcal B_3, \qquad A = \frac{133}{100}\,ma^2, \qquad B = \frac{17}{10}\,ma^2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the body is a body of revolution about the axle, so the tensor has the same matrix in the basis $\mathcal B_2$, which does not spin; $A$ is smaller than $B$ here, although the wheels sit apart along the axle.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and its derivative, kinetic energy
> **Law:** linear momentum from $G$; angular momentum from the tensor; derivative in the rotating basis $\mathcal B_2$ (Coriolis theorem); Koenig's decomposition
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 3.8; [Lecture 9, Slide 5]
>
> With rolling, the angular velocity is minus $\sqrt3$ times the rate of $\psi$ along $\mathbf j_1$, and $\mathbf j_1$ is $\tfrac{\sqrt3}{2}\mathbf j_2$ minus $\tfrac12\mathbf k_2$. The basis $\mathcal B_2$ turns at $\dot\psi\,\mathbf k_1$, with $\mathbf k_1$ equal to $\tfrac12\mathbf j_2$ plus $\tfrac{\sqrt3}{2}\mathbf k_2$.
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = -\frac{27}{10}\,m\,a\,\dot\psi\,\mathbf i_1 \quad &\text{(Eq. 11.3)} \\
> \boldsymbol\omega_{b0} &= -\frac32\,\dot\psi\,\mathbf j_2 + \frac{\sqrt3}{2}\,\dot\psi\,\mathbf k_2 \quad &\text{($\mathbf j_1$ in $\mathcal B_2$)} \\
> \mathbf H_G &= -\frac32\,B\,\dot\psi\,\mathbf j_2 + \frac{\sqrt3}{2}\,A\,\dot\psi\,\mathbf k_2 \quad &\text{(Eq. 11.12 with the diagonal tensor)} \\
> \dot\psi\,\mathbf k_1\times\mathbf H_G &= \dot\psi\begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr 0 & \tfrac12 & \tfrac{\sqrt3}{2} \cr 0 & -\tfrac32 B\dot\psi & \tfrac{\sqrt3}{2} A\dot\psi \end{vmatrix} = \dot\psi^2\left(\frac{\sqrt3}{4}\,A + \frac{3\sqrt3}{4}\,B\right)\mathbf i_2 \quad &\text{(expand along the first row)} \\
> \left.\frac{d\mathbf H_G}{dt}\right|_0 &= -\frac32\,B\,\ddot\psi\,\mathbf j_2 + \frac{\sqrt3}{2}\,A\,\ddot\psi\,\mathbf k_2 + \frac{\sqrt3}{4}\left(A + 3B\right)\dot\psi^2\,\mathbf i_2 \quad &\text{(Coriolis theorem with $\mathcal B_2$, Eq. 3.8)} \\
> -\frac32\,B\,\ddot\psi\,\mathbf j_2 + \frac{\sqrt3}{2}\,A\,\ddot\psi\,\mathbf k_2 &= -\frac{\sqrt3}{4}\left(A + 3B\right)\ddot\psi\,\mathbf j_1 + \frac34\left(A - B\right)\ddot\psi\,\mathbf k_1 \quad &\text{($\mathbf j_2$ and $\mathbf k_2$ in $\mathcal B_1$; collect)} \\
> T_0 &= \frac12\,m\left(\frac{27}{10}\,a\,\dot\psi\right)^2 + \frac12\left(\frac94\,B + \frac34\,A\right)\dot\psi^2 = \frac{969}{160}\,m\,a^2\,\dot\psi^2 \quad &\text{(Eq. 11.31; values of $A$ and $B$)}
> \end{aligned}$$
>
> $$\boxed{\left.\frac{d\mathbf H_G}{dt}\right|_0 = \frac{\sqrt3}{4}\left(A + 3B\right)\dot\psi^2\,\mathbf i_1 - \frac{\sqrt3}{4}\left(A + 3B\right)\ddot\psi\,\mathbf j_1 + \frac34\left(A - B\right)\ddot\psi\,\mathbf k_1, \qquad T_0 = \frac{969}{160}\,ma^2\dot\psi^2}$$
>
> **Units:** N m; J
> **Meaning:** even at a constant rate of $\psi$ the angular momentum changes: its horizontal part is carried round the vertical, which needs a moment along $\mathbf i_1$ (the gyroscopic term). With the numbers, $A + 3B$ is $\tfrac{643}{100}ma^2$.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb33-fbd.svg]]

| Force on the body | Point of application | Expression in $\mathcal B_1$ | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf k_1$ | applied |
| Contact force of the ground on the small wheel | $P$ | $X_P\,\mathbf i_1 + Y_P\,\mathbf j_1 + N_P\,\mathbf k_1$, $N_P \ge 0$ | constraint |
| Contact force of the ground on the large wheel | $Q$ | $X_Q\,\mathbf i_1 + Y_Q\,\mathbf j_1 + N_Q\,\mathbf k_1$, $N_Q \ge 0$ | constraint |

> [!derivation] Part (d): resultant force and moment about G
> **Law:** sum of forces; moment about $G$ of each contact force by a determinant
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 2.6
>
> $$\begin{aligned}
> \overrightarrow{GP} &= 2a\,\mathbf j_1 - \frac{27}{10}\,a\,\mathbf j_1 - \frac{9\sqrt3}{10}\,a\,\mathbf k_1 = -\frac{7}{10}\,a\,\mathbf j_1 - \frac{9\sqrt3}{10}\,a\,\mathbf k_1, \qquad \overrightarrow{GQ} = \frac{13}{10}\,a\,\mathbf j_1 - \frac{9\sqrt3}{10}\,a\,\mathbf k_1 \quad &\text{(head minus tail)} \\
> \overrightarrow{GP}\times\mathbf F_P &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr 0 & -\tfrac{7}{10}a & -\tfrac{9\sqrt3}{10}a \cr X_P & Y_P & N_P \end{vmatrix} = \frac{a}{10}\left[\left(-7N_P + 9\sqrt3\,Y_P\right)\mathbf i_1 - 9\sqrt3\,X_P\,\mathbf j_1 + 7X_P\,\mathbf k_1\right] \quad &\text{(expand along the first row)} \\
> \overrightarrow{GQ}\times\mathbf F_Q &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr 0 & \tfrac{13}{10}a & -\tfrac{9\sqrt3}{10}a \cr X_Q & Y_Q & N_Q \end{vmatrix} = \frac{a}{10}\left[\left(13N_Q + 9\sqrt3\,Y_Q\right)\mathbf i_1 - 9\sqrt3\,X_Q\,\mathbf j_1 - 13X_Q\,\mathbf k_1\right] \quad &\text{(expand along the first row)} \\
> \mathbf F &= \left(X_P + X_Q\right)\mathbf i_1 + \left(Y_P + Y_Q\right)\mathbf j_1 + \left(N_P + N_Q - mg\right)\mathbf k_1 \quad &\text{(sum; the weight acts at $G$ and has no moment)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_G = \frac{a}{10}\left[\left(13N_Q - 7N_P + 9\sqrt3\left(Y_P + Y_Q\right)\right)\mathbf i_1 - 9\sqrt3\left(X_P + X_Q\right)\mathbf j_1 + \left(7X_P - 13X_Q\right)\mathbf k_1\right]}$$
>
> **Units:** N; N m
> **Meaning:** the radial friction forces $Y_P$ and $Y_Q$ act on the same line $OPQ$, so they enter the resultant and the moment only through their sum.

> [!derivation] Part (e): the six equations of motion
> **Law:** Newton's second law for the centre of mass; moment equation about $G$
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 4]; [Lecture 10, Slide 5]
>
> The pole $G$ is the centre of mass, so Eq. 12.13 has no term in the velocity of the pole.
>
> $$\begin{aligned}
> -\frac{27}{10}\,m\,a\,\ddot\psi &= X_P + X_Q \quad &\text{(force along $\mathbf i_1$)} \\
> -\frac{27}{10}\,m\,a\,\dot\psi^2 &= Y_P + Y_Q \quad &\text{(force along $\mathbf j_1$)} \\
> 0 &= N_P + N_Q - mg \quad &\text{(force along $\mathbf k_1$)} \\
> \frac{\sqrt3}{4}\left(A + 3B\right)\dot\psi^2 &= \frac{a}{10}\left(13N_Q - 7N_P + 9\sqrt3\left(Y_P + Y_Q\right)\right) \quad &\text{(moment along $\mathbf i_1$)} \\
> -\frac{\sqrt3}{4}\left(A + 3B\right)\ddot\psi &= -\frac{9\sqrt3}{10}\,a\left(X_P + X_Q\right) \quad &\text{(moment along $\mathbf j_1$)} \\
> \frac34\left(A - B\right)\ddot\psi &= \frac{a}{10}\left(7X_P - 13X_Q\right) \quad &\text{(moment along $\mathbf k_1$)}
> \end{aligned}$$
>
> $$\boxed{\text{the six scalar equations above, with } A = \frac{133}{100}\,ma^2, \ B = \frac{17}{10}\,ma^2 \text{ and } \phi = 2\psi}$$
>
> **Units:** N for the forces; N m for the moments
> **Meaning:** the only coordinate left is $\psi$; the other unknowns are the contact components.

> [!derivation] Reduction: uniform rotation and the contact forces
> **Law:** elimination between the six equations
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13
>
> $$\begin{aligned}
> -\frac{\sqrt3}{4}\left(A + 3B\right)\ddot\psi &= \frac{9\sqrt3}{10}\cdot\frac{27}{10}\,m\,a^2\,\ddot\psi \quad &\text{(moment along $\mathbf j_1$ with the force along $\mathbf i_1$)} \\
> \sqrt3\,\ddot\psi\left(\frac{A + 3B}{4} + \frac{243}{100}\,ma^2\right) &= 0 \;\Rightarrow\; \ddot\psi = 0 \quad &\text{(the bracket is positive)} \\
> X_P + X_Q &= 0, \qquad 7X_P - 13X_Q = 0 \;\Rightarrow\; X_P = X_Q = 0 \quad &\text{(force along $\mathbf i_1$; moment along $\mathbf k_1$)} \\
> 13\left(mg - N_P\right) - 7N_P &= \frac{10}{a}\left[\frac{\sqrt3}{4}\left(A + 3B\right)\dot\psi^2 + \frac{9\sqrt3}{10}\cdot\frac{27}{10}\,m\,a^2\dot\psi^2\right] \quad &\text{(moment along $\mathbf i_1$ with $N_Q = mg - N_P$ and the sum of $Y$)} \\
> 20\,N_P &= 13\,mg - \sqrt3\,a\,\dot\psi^2\,m\left(\frac{10}{4}\cdot\frac{643}{100} + \frac{243}{10}\right) = 13\,mg - \frac{323\sqrt3}{8}\,m\,a\,\dot\psi^2 \quad &\text{(value of $A + 3B$; $16.075 + 24.3 = 40.375$)} \\
> N_P &= \frac{m}{160}\left(104\,g - 323\sqrt3\,a\,\dot\psi^2\right), \qquad N_Q = \frac{m}{160}\left(56\,g + 323\sqrt3\,a\,\dot\psi^2\right) \quad &\text{(divide by 20; vertical force)}
> \end{aligned}$$
>
> $$\boxed{\ddot\psi = 0, \quad X_P = X_Q = 0, \quad Y_P + Y_Q = -\frac{27}{10}\,ma\dot\psi^2, \quad N_P = \frac{m}{160}\left(104g - 323\sqrt3\,a\dot\psi^2\right), \quad N_Q = mg - N_P}$$
>
> **Units:** N for every force ($m$ times $a$ times a squared rate is a force)
> **Meaning:** the body goes round at a constant rate fixed by the initial condition. At rest the ground carries thirteen twentieths of the weight on the small wheel, because $G$ is horizontally closer to $P$ (0.7 times $a$) than to $Q$ (1.3 times $a$). As the rate grows, the gyroscopic moment and the moment of the centripetal force about $G$ both transfer load to the outer, large wheel.

> [!derivation] Part (f): maximum rate with both wheels on the ground
> **Law:** unilateral contact: the normal reaction cannot be negative
> **Source:** Notes.pdf, Eq. 13.1; Notes.pdf, Sec. 13.1; Problems.pdf, p. 81
>
> $N_Q$ is always positive, so the small wheel is the one that can leave the ground.
>
> $$\begin{aligned}
> N_P &\ge 0 \iff 104\,g - 323\sqrt3\,a\,\dot\psi^2 \ge 0 \quad &\text{(reduction box)} \\
> \dot\psi^2 &\le \frac{104\,g}{323\sqrt3\,a} = \frac{104\sqrt3}{969}\,\frac ga \approx 0.1859\,\frac ga \quad &\text{(solve; rationalise)}
> \end{aligned}$$
>
> $$\boxed{\dot\psi_{\max}^2 = \frac{104\,g}{323\sqrt3\,a}, \qquad \left|\dot\psi\right|_{\max} \approx 0.431\sqrt{\frac ga}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]/[\mathrm L] = [\mathrm{T^{-2}}]$
> **Meaning:** for $a$ equal to 0.1 m the limit is about 4.27 rad/s, about 0.68 turns of the axle round $O$ per second.

> [!derivation] Part (g): mechanical energy
> **Law:** power of the forces on the body; contact forces on body points at rest; weight acting at a point that moves horizontally
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 13.5
>
> $$\begin{aligned}
> P_P &= \mathbf F_P\cdot\mathbf v_0^{P(b)} = 0, \qquad P_Q = \mathbf F_Q\cdot\mathbf v_0^{Q(b)} = 0 \quad &\text{(rolling: zero velocity of the contact body points)} \\
> P_W &= -mg\,\mathbf k_1\cdot\mathbf v_0^G = -mg\,\mathbf k_1\cdot\left(-\frac{27}{10}\,a\,\dot\psi\,\mathbf i_1\right) = 0 \quad &\text{(the velocity of $G$ is horizontal)} \\
> \frac{dT_0}{dt} &= \frac{969}{80}\,ma^2\,\dot\psi\,\ddot\psi = P_P + P_Q + P_W = 0 \quad &\text{(theorem of the kinetic energy; chain rule)}
> \end{aligned}$$
>
> $$\boxed{T_0 + V = \frac{969}{160}\,ma^2\dot\psi^2 + \frac{9\sqrt3}{10}\,mga = \text{constant}}$$
>
> **Units:** J
> **Meaning:** the mechanical energy is conserved: the contact forces do no work because the body points where they act are at rest, and the weight does no work because $G$ stays at the same height. Its conservation is equivalent to the uniform rotation found in the reduction box.

> [!derivation] Part (h): closure of the system of equations
> **Law:** count of unknowns and independent equations
> **Source:** Notes.pdf, Sec. 13.4; Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13
>
> $$\begin{aligned}
> \text{unknowns} &: \ \psi,\ N_P,\ N_Q,\ X_P,\ X_Q,\ Y_P,\ Y_Q \quad &\text{(seven, with $\phi$ eliminated by rolling)} \\
> \text{equations} &: \ 6 \quad &\text{(three forces, three moments)} \\
> 7 - 6 &= 1 \quad &\text{(one unknown too many)}
> \end{aligned}$$
>
> $$\boxed{\text{not closed: } Y_P \text{ and } Y_Q \text{ appear only through their sum}}$$
>
> **Units:** dimensionless count
> **Meaning:** the two radial friction forces lie on the same line $OPQ$, so no equation of the rigid body can separate them: the motion, the normal reactions, the transverse frictions and the sum of the radial frictions are determined, but the split of that sum between the two wheels is statically indeterminate. It would need a model of the deformation of the wheels or of the contact.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Mass, $G$, tensor | $m = 5\pi\sigma a^2$; $\lvert C_1G\rvert = 4\sqrt3 a/5$; $\bar{\bar I}_G = \mathrm{diag}(A, B, A)$ in $\{\mathbf i_2, \mathbf j_2, \mathbf k_2\}$, $A = \tfrac{133}{100}ma^2$, $B = \tfrac{17}{10}ma^2$ |
| (b) Kinematics | $\mathbf r^G = \tfrac{27}{10}a\,\mathbf j_1 + \tfrac{9\sqrt3}{10}a\,\mathbf k_1$, $\mathbf v^G = -\tfrac{27}{10}a\dot\psi\,\mathbf i_1$, $\mathbf a^G = -\tfrac{27}{10}a(\ddot\psi\,\mathbf i_1 + \dot\psi^2\,\mathbf j_1)$; $\boldsymbol\omega = -\tfrac{\sqrt3}{2}\dot\phi\,\mathbf j_1 + (\dot\psi - \tfrac12\dot\phi)\,\mathbf k_1$, $\boldsymbol\alpha = \tfrac{\sqrt3}{2}\dot\psi\dot\phi\,\mathbf i_1 - \tfrac{\sqrt3}{2}\ddot\phi\,\mathbf j_1 + (\ddot\psi - \tfrac12\ddot\phi)\,\mathbf k_1$ |
| (c) Rolling | $\dot\phi = 2\dot\psi$, $\phi = 2\psi$ ($\phi$ positive about $-\mathbf j_2$, as drawn) |
| (d) Forces | weight at $G$; $(X_P, Y_P, N_P)$ at $P$, $(X_Q, Y_Q, N_Q)$ at $Q$; $\mathbf F$ and $\mathbf M_G$ of the part (d) box |
| (e) Equations | six equations of the part (e) box; they give $\ddot\psi = 0$ |
| (f) Maximum rate | $\dot\psi^2_{\max} = 104g/(323\sqrt3\,a)$ |
| (g) Energy | conserved |
| (h) Closure | not closed: 7 unknowns, 6 equations; only $Y_P + Y_Q$ is determined |

**Check against the official key:** `Problems.pdf`, p. 81, sets $N_P$ to zero in the first rotational equation (the moment along $\mathbf i_1$), writes it with the gyroscopic term in $A + 3B$ and the term $9\sqrt3$ times $27/10$, and gives the maximum squared rate of $\psi$ as $104g$ divided by $323\sqrt3\,a$. The reduction box above, multiplied by ten over $ma^2$, is the same equation, and part (f) gives the same maximum: **match**.

> [!derivation] Check: the key's equation and its number
> **Law:** the moment along $\mathbf i_1$ with $N_P$ set to zero; arithmetic of $A + 3B$
> **Source:** Problems.pdf, p. 81; Notes.pdf, Eq. 12.13
>
> $$\begin{aligned}
> \frac{10}{ma^2}\cdot\frac{\sqrt3}{4}\left(A + 3B\right)\dot\psi^2 + 9\sqrt3\cdot\frac{27}{10}\,\dot\psi^2 &= \frac{10}{ma^2}\cdot\frac{a}{10}\cdot 13\,mg = 13\,\frac ga \quad &\text{(moment along $\mathbf i_1$ with $N_P = 0$, $N_Q = mg$, times $10/(ma^2)$)} \\
> \frac{10\left(A + 3B\right)}{4\,ma^2} &= \frac{10}{4}\left(\frac{133}{100} + \frac{51}{10}\right) = \frac{6430}{400} = 16.075 \quad &\text{(values of $A$ and $B$)} \\
> \sqrt3\,\dot\psi^2\left(16.075 + 24.3\right) &= \sqrt3\,\dot\psi^2\,\frac{323}{8} = 13\,\frac ga \;\Rightarrow\; \dot\psi^2 = \frac{104\,g}{323\sqrt3\,a} \quad &\text{(collect; $13\cdot 8 = 104$)}
> \end{aligned}$$
>
> $$\boxed{\dot\psi_{\max}^2 = \frac{104\,g}{323\sqrt3\,a}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$
> **Meaning:** the key's equation is the moment equation of this solution; its numbers follow from the tensor of part (a).

**Limiting cases and consistency:**

* **Rest.** With the rate of $\psi$ zero, the normal reactions are thirteen twentieths and seven twentieths of $mg$: the static split of the weight between $P$ and $Q$ by the lever rule about the vertical through $G$.
* **No gyroscopic term.** Without the term in $A + 3B$ the limit would come from the centripetal force alone, with the squared rate equal to $13g/(24.3\sqrt3\,a)$, about $0.309\,g/a$: the gyroscopic term lowers the limiting squared rate by about 40 percent (the limiting rate by about 22 percent).
* **Sign of the rate.** Only the square of the rate of $\psi$ enters $N_P$: turning either way gives the same limit.
* **Dimensions.** $A$ and $B$ are a mass times a squared length; every term of the key's equation is in $[\mathrm{T^{-2}}]$.

> [!example] Interactive simulator
> sim: {"archetype": "rb-gyro-multibody", "title": "Two wheels on a common axle rolling round O (RB-33)", "intro": "Unit values: m = 1 kg, a = 1 m, g = 9.81 m/s², and the sample rate ψ̇ = 1 rad/s (below the limit of part (f)). The default is the initial instant: ψ = 0, φ = 0. O is the apex on the ground where the line of the axle meets it; the axle rises at 30° along j2, and the disk drawn at the end of the axle is the large wheel, of radius 2a, centred at C2 (labelled G) and touching the ground at Q. The small wheel is not drawn, nor is the true centre of mass G, on the axle between C1 and C2 (its height is a readout). The archetype uses 3-1-3 angles: the axle direction is reached with precession ψ + 180°, nutation 60° and spin −90° − φ (the archetype spins about +j2, while φ of the statement is positive about −j2), so the sliders show those values. The rates are ψ̇ and the archetype spin rate −φ̇ = −2ψ̇ (rolling: φ̇ = 2ψ̇), so ω = −√3 ψ̇ j1 lies along the ground line OPQ, the instantaneous axis. H is the angular momentum about G, with the moments A and B.", "params": {"L": 3.46410162, "a": 2.0, "arm": 0, "floor": 0, "psidot": 1.0, "thetadot": 0, "phidot": -2.0, "I3": 1.7, "I1": 1.33, "extent": 4.0, "aw": 1.0, "m": 1.0, "g": 9.81}, "defaults": {"psi": 180, "theta": 60, "phi": -90}, "sliders": {"psi": {"label": "ψ + 180° (as precession)"}, "theta": {"label": "Inclination of the axle, fixed at 60° (as nutation)"}, "phi": {"label": "−90° − φ (as spin)"}}, "readouts": [{"label": "Angle ψ of the statement", "expr": "deg(psi - pi)", "unit": "deg", "digits": 1}, {"label": "Angle φ of the statement (rolling: φ = 2ψ)", "expr": "deg(-phi - pi/2)", "unit": "deg", "digits": 1}, {"label": "(a) σ = m / (5π a²)", "expr": "m/(5*pi*aw^2)", "unit": "kg/m²", "digits": 5}, {"label": "(a) |C1G| = (4√3/5) a", "expr": "4*sqrt(3)/5*aw", "unit": "m", "digits": 4}, {"label": "(a) A = (133/100) m a²", "expr": "1.33*m*aw^2", "unit": "kg m²", "digits": 4}, {"label": "(a) B = (17/10) m a²", "expr": "1.7*m*aw^2", "unit": "kg m²", "digits": 4}, {"label": "(b) Height of G, (9√3/10) a", "expr": "9*sqrt(3)/10*aw", "unit": "m", "digits": 4}, {"label": "(b) |v_G| = (27/10) a ψ̇", "expr": "2.7*aw*abs(psidot)", "unit": "m/s", "digits": 4}, {"label": "(c) |ω| = √3 |ψ̇|", "expr": "sqrt(3)*abs(psidot)", "unit": "rad/s", "digits": 4}, {"label": "dH_G/dt · i1 = (√3/4)(A + 3B) ψ̇²", "expr": "sqrt(3)/4*(I1 + 3*I3)*psidot^2", "unit": "N m", "digits": 4}, {"label": "T0 = (969/160) m a² ψ̇²", "expr": "969/160*m*aw^2*psidot^2", "unit": "J", "digits": 4}, {"label": "(e) N_P = (m/160)(104 g − 323√3 a ψ̇²)", "expr": "m/160*(104*g - 323*sqrt(3)*aw*psidot^2)", "unit": "N", "digits": 4}, {"label": "(e) N_Q = m g − N_P", "expr": "m*g - m/160*(104*g - 323*sqrt(3)*aw*psidot^2)", "unit": "N", "digits": 4}, {"label": "(e) Y_P + Y_Q = −(27/10) m a ψ̇²", "expr": "-2.7*m*aw*psidot^2", "unit": "N", "digits": 4}, {"label": "(f) ψ̇_max = √(104 g / (323√3 a))", "expr": "sqrt(104*g/(323*sqrt(3)*aw))", "unit": "rad/s", "digits": 4}, {"label": "(g) E = T0 + (9√3/10) m g a", "expr": "969/160*m*aw^2*psidot^2 + 9*sqrt(3)/10*m*g*aw", "unit": "J", "digits": 4}]}

---

