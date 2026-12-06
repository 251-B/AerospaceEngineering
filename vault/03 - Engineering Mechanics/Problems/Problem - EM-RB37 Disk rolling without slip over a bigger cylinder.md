---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-37
title: "Problem RB-37: Disk rolling without slip over a bigger cylinder"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-37: Disk rolling without slip over a bigger cylinder"
heading_solution: "Problem RB-37: Disk rolling without slip over a bigger cylinder"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-37: Disk rolling without slip over a bigger cylinder

## Statement

A homogeneous, heavy disk b of mass $m$, radius $R$, and center $G$ rolls without slip on a stationary cylinder of radius $3R$ and center $O$. We call $C$ the instantaneous point of contact between the two. We assume that the friction coefficient $\mu$ between the disk and the cylinder is infinite. To study the motion of the disk, we define an inertial reference frame $S_0$ and a body-fixed reference frame $S_b$, and we introduce the angles $\psi$ and $\phi$, as shown in the figure. The body point $P$ on the disk, with position $\mathbf{r}_b^P = R\,\mathbf{i}_b$, feels a repulsive force from point $A$, located at $\mathbf{r}_0^A = -6R\,\mathbf{j}_0$, whose magnitude is equal to a known constant $k$ times the distance between $A$ and $P$. Initially, $\psi_0 = \phi_0 = 0$ and the disk is at rest.

**Data**: the moment of inertia of the disk about a line perpendicular to the drawing passing through $G$ is $I = mR^2/2$.

![[attachments/EM/T8-RB37-figure.png]]
*Figure: Disk b of radius $R$ rolling on the outside of a fixed cylinder of radius $3R$ centred at $O$ (as drawn), with the angles $\psi$ and $\phi$, the contact point $C$, the body point $P$, the force $\mathbf{F}_P$, the point $A$ and the frames $S_0$ and $S_b$ Source: Problems.pdf, p. 66.*

Assuming that the disk and the cylinder are always in contact:

* **(a)** How many effective degrees of freedom does the system have? Define $\mathbf{i}_b$, $\mathbf{j}_b$, and any other unit vectors that you want to use to solve the problem, in terms of $\{\mathbf{i}_0, \mathbf{j}_0, \mathbf{k}_0\}$.
* **(b)** Give the general expressions for the position, velocity, and acceleration of $G$ and the angular velocity and acceleration of b with respect to $S_0$, as a function of $\psi$, $\phi$ and their derivatives.
* **(c)** Find the mathematical relation that exists between $\phi$ and $\psi$. Rewrite the expressions of the last question in terms of $\psi$ and its derivatives only.
* **(d)** Identify and give the mathematical expression of all forces on the disk, stating clearly their points of application, and introducing new unknowns as necessary. Then, reduce the system of forces to a resultant force $\mathbf{F}$ and a resultant torque $\mathbf{M}_G$ about $G$.
* **(e)** Write down a first-order differential equation for $\psi$, free of any other unknowns in the problem, and give the initial conditions for its integration.

Assuming now that the disk may separate from the cylinder:

* **(f)** Find the condition for which the disk detaches from the cylinder in terms of $\psi$ only (i.e., no $\dot{\psi}$ can appear in the solution).

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous disk $b$ of mass $m$, radius $R$ and centre $G$, in contact with a fixed cylinder of radius $3R$ and centre $O$ at the point $C$, rolling on it without slip. Read from the figure: $C$ lies between $O$ and $G$, so the disk rolls on the outside of the cylinder, below it, and $OG$ is $4R$. The body point $P$ (on the rim, at $R\,\mathbf i_b$ from $G$) is pushed away from the fixed point $A$ by a force of magnitude $k$ times the distance $AP$. Gravity acts downwards. The motion is planar.
* **Fixed frame:** $S_0\{O; \mathbf i_0, \mathbf j_0, \mathbf k_0\}$, with $\mathbf i_0$ to the right, $\mathbf j_0$ up and $\mathbf k_0$ out of the paper (⊙). The cylinder is at rest, so this frame is inertial.
* **Rotating basis of the line of centres:** $\mathcal B_1$, the basis $\{\mathbf i_1, \mathbf j_1, \mathbf k_0\}$ turned by $\psi$ about $\mathbf k_0$, with $\mathbf j_1$ along $GC$ (from $G$ towards $O$) and $\mathbf i_1$ tangent to the cylinder at $C$. Read from the figure: $\psi$ is measured from the downward vertical to $OG$, counterclockwise.
* **Body frame:** $S_b\{G; \mathbf i_b, \mathbf j_b, \mathbf k_0\}$. Read from the figure: $\phi$ is the angle from the direction $GC$ to $\mathbf j_b$, drawn clockwise (in the figure $\mathbf j_b$ lies on the clockwise side of $GC$); the body is therefore turned by $\psi$ minus $\phi$ from $S_0$.
* **Part (a), degrees of freedom:** a plane body has three coordinates. Contact with the cylinder (Notes.pdf, Eq. 13.1) fixes the distance $OG$ to $4R$: two coordinates remain, $\psi$ and $\phi$. Rolling without slip adds one relation between their rates, which can be integrated (part (c)): **one effective degree of freedom**, $\psi$.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the disk, homogeneous | $m$ | kg |
| Radius of the disk | $R$ | m |
| Radius of the fixed cylinder | $3R$ | m |
| Moment of inertia about the normal axis through $G$ (statement) | $mR^2/2$ | kg m$^2$ |
| Fixed point of the repulsive force | $\mathbf r_0^A = -6R\,\mathbf j_0$ | m |
| Body point where it acts | $\mathbf r_b^P = R\,\mathbf i_b$ (from $G$) | m |
| Constant of the repulsive force | $k$ | N/m |
| Friction coefficient | $\mu$ infinite (no slip while in contact) | - |
| Initial state | $\psi_0 = \phi_0 = 0$, disk at rest | rad, rad/s |
| Gravity | $g$, along $-\mathbf j_0$ | m/s$^2$ |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb37-rot-psi.svg]]

> [!derivation] Basis of the line of centres: rotation by psi about k0
> **Law:** simple rotation about the third axis; right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View of the plane of the figure with $\mathbf k_0$ out of the paper (⊙); a positive $\psi$ turns counterclockwise. The unit vector from $O$ to $G$ is the downward vertical turned by $\psi$: its triangle has the hypotenuse 1 along $OG$, the adjacent leg along minus $\mathbf j_0$ (cosine of $\psi$) and the opposite leg along $\mathbf i_0$ (sine). $\mathbf j_1$ is minus this vector, and $\mathbf i_1$ is $\mathbf i_0$ turned by $\psi$: adjacent leg along $\mathbf i_0$ (cosine), opposite leg along $\mathbf j_0$ (sine).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0 \quad &\text{(legs of the triangles; $\mathbf j_1$ points from $G$ towards $O$)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_0$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi & 0 \cr \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf j_0 &= \sin\psi\,\mathbf i_1 + \cos\psi\,\mathbf j_1 \quad &\text{(second row: the inverse is the transpose)} \\
> \dot{\mathbf i}_1 &= \dot\psi\,\mathbf k_0\times\mathbf i_1 = \dot\psi\,\mathbf j_1, \qquad \dot{\mathbf j}_1 = \dot\psi\,\mathbf k_0\times\mathbf j_1 = -\dot\psi\,\mathbf i_1 \quad &\text{(Poisson)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0, \qquad \boldsymbol\omega_{10} = \dot\psi\,\mathbf k_0}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** at $\psi$ zero, $G$ is straight below $O$ and $\mathcal B_1$ coincides with $\mathcal B_0$.

![[attachments/EM-SOL/rb37-rot-phi.svg]]

> [!derivation] Part (a): body basis, rotation by phi about minus k0
> **Law:** simple rotation about the third axis; right-hand rule; composition of angular velocities
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.21; Notes.pdf, Sec. 9.2
>
> View at $G$ with $\mathbf k_0$ out of the paper (⊙), $\mathbf i_1$ to the right and $\mathbf j_1$ (towards $C$) up. The figure turns $\mathbf j_b$ clockwise from $GC$ by $\phi$: a positive rotation about minus $\mathbf k_0$ (⊗). Triangle of $\mathbf j_b$: hypotenuse 1, adjacent leg along $\mathbf j_1$ (cosine of $\phi$), opposite leg along $\mathbf i_1$ (sine), because the clockwise turn carries the tip of $\mathbf j_1$ to the right. Triangle of $\mathbf i_b$: adjacent leg along $\mathbf i_1$ (cosine), opposite leg along minus $\mathbf j_1$ (sine).
>
> $$\begin{aligned}
> \mathbf i_b &= \cos\phi\,\mathbf i_1 - \sin\phi\,\mathbf j_1, \qquad \mathbf j_b = \sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1 \quad &\text{(legs of the two triangles)} \\
> [{}_1R_b] &= \begin{bmatrix} \cos\phi & \sin\phi & 0 \cr -\sin\phi & \cos\phi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_0$ in $\mathcal B_1$)} \\
> \det[{}_1R_b] &= 1\cdot\left(\cos^2\phi + \sin^2\phi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_1R_b][{}_1R_b]^T &= \begin{bmatrix} \cos^2\phi + \sin^2\phi & -\cos\phi\sin\phi + \sin\phi\cos\phi & 0 \cr -\sin\phi\cos\phi + \cos\phi\sin\phi & \sin^2\phi + \cos^2\phi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf i_b &= \cos\left(\psi - \phi\right)\mathbf i_0 + \sin\left(\psi - \phi\right)\mathbf j_0, \qquad \mathbf j_b = -\sin\left(\psi - \phi\right)\mathbf i_0 + \cos\left(\psi - \phi\right)\mathbf j_0 \quad &\text{(product $[{}_0R_1][{}_1R_b]$; angle subtraction formulas)} \\
> \boldsymbol\omega_{b0} &= \boldsymbol\omega_{b1} + \boldsymbol\omega_{10} = -\dot\phi\,\mathbf k_0 + \dot\psi\,\mathbf k_0 \quad &\text{(composition, Eq. 9.21)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_b = \cos(\psi - \phi)\,\mathbf i_0 + \sin(\psi - \phi)\,\mathbf j_0, \qquad \mathbf j_b = -\sin(\psi - \phi)\,\mathbf i_0 + \cos(\psi - \phi)\,\mathbf j_0, \qquad \boldsymbol\omega_{b0} = \left(\dot\psi - \dot\phi\right)\mathbf k_0}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** the angle $\psi$ minus $\phi$ is the angle that the disk has turned counterclockwise in $S_0$; with $\psi$ and $\phi$ zero, $\mathbf i_b$ is $\mathbf i_0$ and $P$ is level with $G$, on its right.

> [!derivation] Part (b): kinematics of G and of the disk
> **Law:** position along the line of centres; derivative of a vector written in a moving basis; Poisson's formula; product rule
> **Source:** Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 2.6; [Lecture 7, Slide 6]
>
> $$\begin{aligned}
> \mathbf r_0^G &= \overrightarrow{OC} + \overrightarrow{CG} = -3R\,\mathbf j_1 - R\,\mathbf j_1 = -4R\,\mathbf j_1 = 4R\left(\sin\psi\,\mathbf i_0 - \cos\psi\,\mathbf j_0\right) \quad &\text{(sum of segments along the line of centres)} \\
> \mathbf v_0^G &= -4R\,\dot{\mathbf j}_1 = 4R\,\dot\psi\,\mathbf i_1 \quad &\text{(Poisson)} \\
> \mathbf a_0^G &= 4R\left(\ddot\psi\,\mathbf i_1 + \dot\psi\,\dot{\mathbf i}_1\right) = 4R\left(\ddot\psi\,\mathbf i_1 + \dot\psi^2\,\mathbf j_1\right) \quad &\text{(product rule; Poisson)} \\
> \boldsymbol\alpha_{b0} &= \frac{d}{dt}\left[\left(\dot\psi - \dot\phi\right)\mathbf k_0\right] = \left(\ddot\psi - \ddot\phi\right)\mathbf k_0 \quad &\text{($\mathbf k_0$ constant)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = -4R\,\mathbf j_1, \quad \mathbf v_0^G = 4R\dot\psi\,\mathbf i_1, \quad \mathbf a_0^G = 4R\left(\ddot\psi\,\mathbf i_1 + \dot\psi^2\,\mathbf j_1\right), \quad \boldsymbol\omega_{b0} = \left(\dot\psi - \dot\phi\right)\mathbf k_0, \quad \boldsymbol\alpha_{b0} = \left(\ddot\psi - \ddot\phi\right)\mathbf k_0}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm{L\,T^{-1}}]$; $[\mathrm{L\,T^{-2}}]$; $[\mathrm{T^{-1}}]$; $[\mathrm{T^{-2}}]$
> **Meaning:** $G$ moves on the circle of radius $4R$ about $O$; the term along $\mathbf j_1$ is the centripetal acceleration, towards $O$.

> [!derivation] Part (c): rolling without slip at C
> **Law:** velocity field of the rigid body; rolling without slipping on a body at rest; integration with Barrow's rule
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.5; Notes.pdf, Eq. 13.4; Notes.pdf, Sec. 13.2
>
> $$\begin{aligned}
> \mathbf v_0^{C(b)} &= \mathbf v_0^G + \boldsymbol\omega_{b0}\times\overrightarrow{GC} = 4R\dot\psi\,\mathbf i_1 + \left(\dot\psi - \dot\phi\right)\mathbf k_0\times R\,\mathbf j_1 \quad &\text{(velocity field from $G$, Eq. 9.3; $\overrightarrow{GC} = R\,\mathbf j_1$)} \\
> &= 4R\dot\psi\,\mathbf i_1 - R\left(\dot\psi - \dot\phi\right)\mathbf i_1 = R\left(3\dot\psi + \dot\phi\right)\mathbf i_1 \quad &\text{($\mathbf k_0\times\mathbf j_1 = -\mathbf i_1$; collect)} \\
> 3\dot\psi + \dot\phi &= 0 \quad &\text{(no slip on the fixed cylinder, Eq. 13.5)} \\
> \int_0^{\phi}d\phi' &= -3\int_0^{\psi}d\psi' \;\Rightarrow\; \left[\phi'\right]_0^{\phi} = -3\left[\psi'\right]_0^{\psi} \;\Rightarrow\; \phi = -3\psi \quad &\text{(separate; antiderivatives; Barrow's rule with $\psi_0 = \phi_0 = 0$)} \\
> \psi - \phi &= 4\psi, \qquad \boldsymbol\omega_{b0} = 4\dot\psi\,\mathbf k_0, \qquad \boldsymbol\alpha_{b0} = 4\ddot\psi\,\mathbf k_0 \quad &\text{(substitute in part (b))} \\
> \mathbf i_b &= \cos 4\psi\,\mathbf i_0 + \sin 4\psi\,\mathbf j_0 = \cos 3\psi\,\mathbf i_1 + \sin 3\psi\,\mathbf j_1 \quad &\text{(angle $4\psi$ in $\mathcal B_0$; $\cos\phi = \cos 3\psi$, $-\sin\phi = \sin 3\psi$ in $\mathcal B_1$)}
> \end{aligned}$$
>
> $$\boxed{\phi = -3\psi, \qquad \boldsymbol\omega_{b0} = 4\dot\psi\,\mathbf k_0, \qquad \boldsymbol\alpha_{b0} = 4\ddot\psi\,\mathbf k_0, \qquad \mathbf v_0^G = 4R\dot\psi\,\mathbf i_1, \qquad \mathbf a_0^G = 4R\left(\ddot\psi\,\mathbf i_1 + \dot\psi^2\,\mathbf j_1\right)}$$
>
> **Units:** $[\mathrm{T^{-1}}]$; $[\mathrm{T^{-2}}]$
> **Meaning:** the arcs rolled on the disk and on the cylinder are equal ($R$ times the magnitude of $\phi$ equals $3R$ times $\psi$), and the disk turns four times faster than the line of centres: going once round the cylinder, it makes four turns, not three, because its centre also goes round $O$. With the opposite (counterclockwise) reading of $\phi$ the relation would read $\phi$ equal to $3\psi$; nothing else changes.

### Center of Mass and Inertia Tensor

> [!derivation] Centre of mass and moment of inertia of the disk
> **Law:** symmetry of the homogeneous disk; moment of inertia as an area integral in polar coordinates (jacobian $\rho$)
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.5; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 16]
>
> Polar coordinates $(\rho, \chi)$ about $G$, area element $\rho\,d\rho\,d\chi$, surface density $\sigma$ equal to $m$ over $\pi R^2$. $G$ is the centre of the disk by symmetry.
>
> $$\begin{aligned}
> I &= \sigma\int_0^{2\pi}\int_0^R\rho^2\,\rho\,d\rho\,d\chi = \sigma\left[\chi\right]_0^{2\pi}\left[\frac{\rho^4}{4}\right]_0^R \quad &\text{(Eq. 10.11; separable integral; antiderivatives)} \\
> &= \sigma\cdot 2\pi\cdot\frac{R^4}{4} = \frac{m}{\pi R^2}\cdot\frac{\pi R^4}{2} = \frac{mR^2}{2} \quad &\text{(Barrow's rule; value of $\sigma$)}
> \end{aligned}$$
>
> $$\boxed{I = \frac{mR^2}{2}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the datum of the statement; the plane motion needs only this component, and the products of inertia with $\mathbf k_0$ vanish by the symmetry of the disk about its plane.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and energies
> **Law:** linear momentum from $G$; angular momentum of a plane body; Koenig's decomposition; potentials of the weight and of the linear repulsive force
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 5.2
>
> With rolling (part (c)). The repulsive force is $k$ times the vector $\overrightarrow{AP}$: it derives from minus one half of $k$ times the square of $AP$, because the gradient of that square with respect to the position of $P$ is twice $\overrightarrow{AP}$ (a spring of zero natural length with the sign reversed).
>
> $$\begin{aligned}
> \mathbf p_0 &= 4mR\dot\psi\,\mathbf i_1, \qquad \mathbf H_G = \frac{mR^2}{2}\cdot 4\dot\psi\,\mathbf k_0 = 2mR^2\dot\psi\,\mathbf k_0 \quad &\text{(Eq. 11.3; Eq. 11.12)} \\
> T_0 &= \frac12\,m\left(4R\dot\psi\right)^2 + \frac12\cdot\frac{mR^2}{2}\left(4\dot\psi\right)^2 = 8mR^2\dot\psi^2 + 4mR^2\dot\psi^2 = 12\,mR^2\dot\psi^2 \quad &\text{(Eq. 11.31)} \\
> V_g &= m\,g\,\mathbf r_0^G\cdot\mathbf j_0 = -4mgR\cos\psi, \qquad V_k = -\frac k2\left|\overrightarrow{AP}\right|^2 \quad &\text{(Eq. 12.34; potential of the repulsive force)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_G = 2mR^2\dot\psi\,\mathbf k_0, \qquad T_0 = 12\,mR^2\dot\psi^2, \qquad V = -4mgR\cos\psi - \frac k2\left|\overrightarrow{AP}\right|^2}$$
>
> **Units:** kg m$^2$/s; J
> **Meaning:** two thirds of the kinetic energy is in the motion of $G$ and one third in the rotation of the disk about $G$.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb37-fbd.svg]]

| Force on the disk | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf j_0 = -mg(\sin\psi\,\mathbf i_1 + \cos\psi\,\mathbf j_1)$ | applied |
| Repulsion from $A$ | $P$ | $\mathbf F_P = k\,\overrightarrow{AP}$ | applied |
| Normal reaction of the cylinder | $C$ | $-N\,\mathbf j_1$, with $N \ge 0$ (pushes the disk away from $O$) | constraint |
| Friction of the cylinder | $C$ | $T\,\mathbf i_1$ (unknown: no slip) | constraint |

> [!derivation] Part (d): the repulsive force at P
> **Law:** position of a body point from the body basis; head minus tail
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 2.6; Problems.pdf, p. 66
>
> $$\begin{aligned}
> \overrightarrow{AP} &= \mathbf r_0^G + R\,\mathbf i_b - \mathbf r_0^A = -4R\,\mathbf j_1 + R\,\mathbf i_b + 6R\,\mathbf j_0 \quad &\text{(head minus tail)} \\
> &= -4R\,\mathbf j_1 + R\left(\cos 3\psi\,\mathbf i_1 + \sin 3\psi\,\mathbf j_1\right) + 6R\left(\sin\psi\,\mathbf i_1 + \cos\psi\,\mathbf j_1\right) \quad &\text{($\mathbf i_b$ and $\mathbf j_0$ in $\mathcal B_1$)} \\
> \mathbf F_P &= k\,R\left(6\sin\psi + \cos 3\psi\right)\mathbf i_1 + k\,R\left(6\cos\psi - 4 + \sin 3\psi\right)\mathbf j_1 \quad &\text{(collect; times $k$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_P = kR\left[\left(6\sin\psi + \cos 3\psi\right)\mathbf i_1 + \left(6\cos\psi - 4 + \sin 3\psi\right)\mathbf j_1\right]}$$
>
> **Units:** N/m times m, N
> **Meaning:** at the start, with $\psi$ zero, the force is $kR$ times $\mathbf i_1$ plus $2\,\mathbf j_1$: it pushes the disk up against the cylinder and to the right.

> [!derivation] Part (d): resultant force and moment about G
> **Law:** sum of forces; moments about $G$ by determinants
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 2.6
>
> The weight acts at $G$; the arm of the contact force is $R\,\mathbf j_1$; the arm of the repulsion is $R\,\mathbf i_b$, and its moment is $R$ times $\mathbf i_b$ crossed with $\mathbf F_P$.
>
> $$\begin{aligned}
> \mathbf F &= \left(T - mg\sin\psi + kR\left(6\sin\psi + \cos 3\psi\right)\right)\mathbf i_1 + \left(-N - mg\cos\psi + kR\left(6\cos\psi - 4 + \sin 3\psi\right)\right)\mathbf j_1 \quad &\text{(sum by components)} \\
> R\,\mathbf j_1\times\left(T\,\mathbf i_1 - N\,\mathbf j_1\right) &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_0 \cr 0 & R & 0 \cr T & -N & 0 \end{vmatrix} = -R\,T\,\mathbf k_0 \quad &\text{(expand along the first row)} \\
> R\,\mathbf i_b\times\mathbf F_P &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_0 \cr R\cos 3\psi & R\sin 3\psi & 0 \cr kR\left(6\sin\psi + \cos 3\psi\right) & kR\left(6\cos\psi - 4 + \sin 3\psi\right) & 0 \end{vmatrix} \quad &\text{(arm in $\mathcal B_1$)} \\
> &= kR^2\left[\cos 3\psi\left(6\cos\psi - 4 + \sin 3\psi\right) - \sin 3\psi\left(6\sin\psi + \cos 3\psi\right)\right]\mathbf k_0 \quad &\text{(expand along the first row)} \\
> &= kR^2\left[6\left(\cos 3\psi\cos\psi - \sin 3\psi\sin\psi\right) - 4\cos 3\psi\right]\mathbf k_0 = kR^2\left(6\cos 4\psi - 4\cos 3\psi\right)\mathbf k_0 \quad &\text{(the products of $\sin 3\psi$ and $\cos 3\psi$ cancel; cosine of a sum)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_G = \left[-R\,T + kR^2\left(6\cos 4\psi - 4\cos 3\psi\right)\right]\mathbf k_0}$$
>
> **Units:** N; N m
> **Meaning:** the contact adds only two unknowns, $N$ and $T$, to the coordinate $\psi$; the repulsion and the weight are known functions of $\psi$.

> [!derivation] Equations of motion and the equation for psi
> **Law:** Newton's second law for the centre of mass; moment equation about $G$; elimination of the reactions
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 4]; [Lecture 10, Slide 5]
>
> The pole $G$ is the centre of mass, so Eq. 12.13 has no term in the velocity of the pole.
>
> $$\begin{aligned}
> 4mR\,\ddot\psi &= T - mg\sin\psi + kR\left(6\sin\psi + \cos 3\psi\right) \quad &\text{(force along $\mathbf i_1$)} \\
> 4mR\,\dot\psi^2 &= -N - mg\cos\psi + kR\left(6\cos\psi - 4 + \sin 3\psi\right) \quad &\text{(force along $\mathbf j_1$)} \\
> 2mR^2\,\ddot\psi &= -R\,T + kR^2\left(6\cos 4\psi - 4\cos 3\psi\right) \quad &\text{(moment along $\mathbf k_0$; $I$ times $4\ddot\psi$)} \\
> T &= -2mR\,\ddot\psi + kR\left(6\cos 4\psi - 4\cos 3\psi\right) \quad &\text{(moment equation divided by $R$)} \\
> 6mR\,\ddot\psi &= -mg\sin\psi + kR\left(6\sin\psi - 3\cos 3\psi + 6\cos 4\psi\right) \quad &\text{(substitute in the force along $\mathbf i_1$; collect)}
> \end{aligned}$$
>
> $$\boxed{\ddot\psi = -\frac{g}{6R}\sin\psi + \frac km\left(\sin\psi - \frac12\cos 3\psi + \cos 4\psi\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]/[\mathrm L]$ and $[\mathrm{M\,T^{-2}}]/[\mathrm M]$, both $[\mathrm{T^{-2}}]$
> **Meaning:** gravity pulls the disk back to the bottom ($\psi$ zero) and the repulsion pushes it; at the start the second rate of $\psi$ is $k/(2m)$, positive: the disk starts to roll counterclockwise round the cylinder, $G$ moving to the right.

> [!derivation] Part (e): first-order equation and initial conditions
> **Law:** first integral of the equation of motion: multiply by the rate of $\psi$ and integrate; Barrow's rule
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 2.6; Problems.pdf, p. 66
>
> The rate of $\psi$ times its second rate is the derivative of one half of its square (chain rule); integrate from the initial instant, where $\psi$ and its rate are zero.
>
> $$\begin{aligned}
> \int_0^{t}\ddot\psi\,\dot\psi\,dt' &= \left[\frac{\dot\psi^2}{2}\right]_0^{t} = \frac{\dot\psi^2}{2} - 0 \quad &\text{(antiderivative; Barrow's rule; initial rest)} \\
> \int_0^{t} f\left(\psi\right)\dot\psi\,dt' &= \int_0^{\psi} f\left(\psi'\right)d\psi' \quad &\text{(substitution $d\psi' = \dot\psi\,dt'$)} \\
> \int_0^{\psi}\sin\psi'\,d\psi' &= \left[-\cos\psi'\right]_0^{\psi} = 1 - \cos\psi \quad &\text{(antiderivative; Barrow's rule)} \\
> \int_0^{\psi}\cos 3\psi'\,d\psi' &= \left[\frac{\sin 3\psi'}{3}\right]_0^{\psi} = \frac{\sin 3\psi}{3}, \qquad \int_0^{\psi}\cos 4\psi'\,d\psi' = \left[\frac{\sin 4\psi'}{4}\right]_0^{\psi} = \frac{\sin 4\psi}{4} \quad &\text{(antiderivatives with $d(3\psi') = 3\,d\psi'$, $d(4\psi') = 4\,d\psi'$; Barrow's rule)} \\
> \frac{\dot\psi^2}{2} &= -\frac{g}{6R}\left(1 - \cos\psi\right) + \frac km\left(1 - \cos\psi - \frac{\sin 3\psi}{6} + \frac{\sin 4\psi}{4}\right) \quad &\text{(term by term)}
> \end{aligned}$$
>
> $$\boxed{\dot\psi^2 = \frac km\left(2 - 2\cos\psi - \frac{\sin 3\psi}{3} + \frac{\sin 4\psi}{2}\right) - \frac{g}{3R}\left(1 - \cos\psi\right), \qquad \psi(0) = 0, \quad \dot\psi(0) = 0}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ in every term
> **Meaning:** this is the conservation of the mechanical energy (checked below). The first-order equation is the positive square root, since the motion starts towards positive $\psi$ (previous box). At $\psi$ zero the right-hand side vanishes, so the first-order equation alone also admits the solution at rest; the second-order equation, with its positive initial value $k/(2m)$, selects the motion. The motion is possible while the right-hand side stays positive and the disk stays in contact.

> [!derivation] Part (f): detachment from the cylinder
> **Law:** unilateral contact: the normal reaction must stay non-negative; elimination of the rate with the first integral
> **Source:** Notes.pdf, Eq. 13.1; Notes.pdf, Sec. 13.1; Notes.pdf, Eq. 12.8
>
> $$\begin{aligned}
> N &= kR\left(6\cos\psi - 4 + \sin 3\psi\right) - mg\cos\psi - 4mR\,\dot\psi^2 \quad &\text{(force along $\mathbf j_1$)} \\
> 4mR\,\dot\psi^2 &= kR\left(8 - 8\cos\psi - \frac43\sin 3\psi + 2\sin 4\psi\right) - \frac43\,mg\left(1 - \cos\psi\right) \quad &\text{(part (e) times $4mR$)} \\
> N &= kR\left(14\cos\psi - 12 + \frac73\sin 3\psi - 2\sin 4\psi\right) + mg\left(\frac43 - \frac73\cos\psi\right) \quad &\text{(substitute; collect)} \\
> N(0) &= 2kR - mg \quad &\text{(initial value: contact at the start needs $2kR \ge mg$)}
> \end{aligned}$$
>
> $$\boxed{\text{detachment at the first } \psi \gt 0 \text{ with } \ kR\left(42\cos\psi - 36 + 7\sin 3\psi - 6\sin 4\psi\right) + mg\left(4 - 7\cos\psi\right) = 0}$$
>
> **Units:** N in each term (before the factor 3)
> **Meaning:** the boxed condition is three times the normal reaction set to zero; it contains $\psi$ only. Beyond it the expression would be negative, which the cylinder cannot provide: the disk leaves the cylinder there. If $2kR$ is smaller than $mg$ the disk is not even held against the cylinder at the start.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Degrees of freedom; bases | one ($\psi$); $\mathbf i_1 = \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0$, $\mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0$; $\mathbf i_b = \cos(\psi - \phi)\,\mathbf i_0 + \sin(\psi - \phi)\,\mathbf j_0$, $\mathbf j_b = -\sin(\psi - \phi)\,\mathbf i_0 + \cos(\psi - \phi)\,\mathbf j_0$ |
| (b) Kinematics | $\mathbf r^G = 4R(\sin\psi\,\mathbf i_0 - \cos\psi\,\mathbf j_0)$, $\mathbf v^G = 4R\dot\psi\,\mathbf i_1$, $\mathbf a^G = 4R(\ddot\psi\,\mathbf i_1 + \dot\psi^2\,\mathbf j_1)$, $\boldsymbol\omega = (\dot\psi - \dot\phi)\,\mathbf k_0$, $\boldsymbol\alpha = (\ddot\psi - \ddot\phi)\,\mathbf k_0$ |
| (c) Rolling | $\phi = -3\psi$ ($\phi$ read clockwise); $\boldsymbol\omega = 4\dot\psi\,\mathbf k_0$, $\boldsymbol\alpha = 4\ddot\psi\,\mathbf k_0$ |
| (d) Forces | $-mg\,\mathbf j_0$ at $G$; $k\,\overrightarrow{AP}$ at $P$; $-N\,\mathbf j_1 + T\,\mathbf i_1$ at $C$; $\mathbf F$ and $\mathbf M_G = [-RT + kR^2(6\cos 4\psi - 4\cos 3\psi)]\,\mathbf k_0$ |
| (e) First-order equation | $\dot\psi^2 = \tfrac km(2 - 2\cos\psi - \tfrac13\sin 3\psi + \tfrac12\sin 4\psi) - \tfrac{g}{3R}(1 - \cos\psi)$, $\psi(0) = 0$ |
| (f) Detachment | $kR(42\cos\psi - 36 + 7\sin 3\psi - 6\sin 4\psi) + mg(4 - 7\cos\psi) = 0$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with an independent derivation and limiting cases.

> [!derivation] Check: the first integral from the mechanical energy
> **Law:** conservation of the mechanical energy (the contact force acts on a body point at rest; weight and repulsion are conservative)
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 13.5
>
> In $\mathcal B_0$, $P$ is at $R$ times $(4\sin\psi + \cos 4\psi)$ along $\mathbf i_0$ and $R$ times $(-4\cos\psi + \sin 4\psi)$ along $\mathbf j_0$ (part (c)).
>
> $$\begin{aligned}
> \frac{\left|\overrightarrow{AP}\right|^2}{R^2} &= \left(4\sin\psi + \cos 4\psi\right)^2 + \left(6 - 4\cos\psi + \sin 4\psi\right)^2 \quad &\text{(components of $\overrightarrow{AP}$ in $\mathcal B_0$)} \\
> &= 16 + 1 + 36 - 48\cos\psi + 12\sin 4\psi + 8\left(\sin\psi\cos 4\psi - \cos\psi\sin 4\psi\right) \quad &\text{(expand; $\sin^2 + \cos^2 = 1$ twice)} \\
> &= 53 - 48\cos\psi + 12\sin 4\psi - 8\sin 3\psi \quad &\text{(sine of a difference)} \\
> 12mR^2\dot\psi^2 - 4mgR\cos\psi - \frac{kR^2}{2}\left(53 - 48\cos\psi + 12\sin 4\psi - 8\sin 3\psi\right) &= -4mgR - \frac{5kR^2}{2} \quad &\text{(Eq. 12.33 from the initial rest at $\psi$ zero)} \\
> \dot\psi^2 &= \frac{g}{3R}\left(\cos\psi - 1\right) + \frac{k}{24m}\left(48 - 48\cos\psi + 12\sin 4\psi - 8\sin 3\psi\right) \quad &\text{(divide by $12mR^2$)}
> \end{aligned}$$
>
> $$\boxed{\dot\psi^2 = \frac km\left(2 - 2\cos\psi - \frac{\sin 3\psi}{3} + \frac{\sin 4\psi}{2}\right) - \frac{g}{3R}\left(1 - \cos\psi\right)}$$
>
> **Units:** J before the division; $[\mathrm{T^{-2}}]$ after
> **Meaning:** the energy gives exactly the first integral of part (e), without any reaction: the friction does no work because the disk rolls, and the normal reaction acts on a point at rest.

**Limiting cases and consistency:**

* **No repulsion.** With $k$ zero the disk below the cylinder has nothing pressing it against the cylinder: the initial normal reaction would be minus $mg$, so contact is impossible, in agreement with the condition $2kR \ge mg$. Formally (with a guide keeping the contact), the equation of motion would reduce to the pendulum of the centre about $O$, with the factor $g/(6R)$: $4R$ for the radius of the circle of $G$ times three halves for the rotational inertia of the rolling disk.
* **Start.** At $\psi$ zero the repulsion is $kR$ along $\mathbf i_0$ plus $2kR$ along $\mathbf j_0$; its horizontal part and its moment about $G$, $2kR^2$, both start the rolling: the initial second rate of $\psi$, $k/(2m)$, follows from the equation of motion with $\psi$ zero.
* **Sign check.** The first integral grows like $k/m$ times $\psi$ for small positive $\psi$ (its slope at zero is $k/m$), so the square of the rate of $\psi$ is positive just after the start, as it must be.
* **Dimensions.** $k/m$ and $g/R$ are both squared rates; every force term is a multiple of $kR$ or $mg$.

> [!example] Interactive simulator
> sim: {"archetype": "rb-rolling-contact", "title": "Disk rolling below the fixed cylinder, pushed away from A (RB-37)", "intro": "Sample values: m = 1 kg, R = 1 m, k = 10 N/m (so 2kR is larger than mg and the disk is held against the cylinder), g = 9.81 m/s². The default is the initial state of the statement: ψ0 = φ0 = 0, at rest, the disk right below the cylinder of radius 3R. The point labelled C is the centre G of the disk and K the contact point C; the blue mark is i_b, and P is its tip. The archetype measures the position angle from the upward vertical, so the slider shows ψ + 180°; the rolling relation of the archetype, r φ = (R + r) θ, turns the disk by 4ψ, which is ψ − φ with φ = −3ψ. The pink arrow is the repulsion F_P = k AP (scaled by 0.04), from P away from the fixed point A, which lies at 6R below O, outside the view. The readouts of part (e) and (f) follow the first integral from the initial state.", "params": {"surface": "outer", "shape": "disk", "R": 3.0, "r": 1.0, "e": 0, "sdot": 0, "extent": 4.7, "Rd": 1.0, "m": 1.0, "k": 10.0, "g": 9.81}, "defaults": {"s": 180}, "sliders": {"s": {"label": "ψ + 180° (as position angle θ)", "min": 90, "max": 270}}, "readouts": [{"label": "Angle ψ of OG from the downward vertical", "expr": "deg(theta - pi)", "unit": "deg", "digits": 2}, {"label": "(c) φ = −3ψ", "expr": "deg(-3*(theta - pi))", "unit": "deg", "digits": 2}, {"label": "(b) x_G = 4R sin ψ", "expr": "4*Rd*sin(theta - pi)", "unit": "m", "digits": 4}, {"label": "(b) y_G = −4R cos ψ", "expr": "-4*Rd*cos(theta - pi)", "unit": "m", "digits": 4}, {"label": "I = m R² / 2", "expr": "m*Rd^2/2", "unit": "kg m²", "digits": 4}, {"label": "(e) ψ̇ = √((k/m)(2 − 2cos ψ − sin 3ψ/3 + sin 4ψ/2) − (g/(3R))(1 − cos ψ))", "expr": "sqrt((k/m*(2 - 2*cos(theta - pi) - sin(3*(theta - pi))/3 + sin(4*(theta - pi))/2) - g/(3*Rd)*(1 - cos(theta - pi))))", "unit": "rad/s", "digits": 4}, {"label": "(e) ψ̈ = −(g/(6R)) sin ψ + (k/m)(sin ψ − ½ cos 3ψ + cos 4ψ)", "expr": "-g/(6*Rd)*sin(theta - pi) + k/m*(sin(theta - pi) - 0.5*cos(3*(theta - pi)) + cos(4*(theta - pi)))", "unit": "rad/s²", "digits": 4}, {"label": "T0 = 12 m R² ψ̇²", "expr": "12*m*Rd^2*(k/m*(2 - 2*cos(theta - pi) - sin(3*(theta - pi))/3 + sin(4*(theta - pi))/2) - g/(3*Rd)*(1 - cos(theta - pi)))", "unit": "J", "digits": 4}, {"label": "(d) F_P · i1 = kR (6 sin ψ + cos 3ψ)", "expr": "k*Rd*(6*sin(theta - pi) + cos(3*(theta - pi)))", "unit": "N", "digits": 4}, {"label": "(d) F_P · j1 = kR (6 cos ψ − 4 + sin 3ψ)", "expr": "k*Rd*(6*cos(theta - pi) - 4 + sin(3*(theta - pi)))", "unit": "N", "digits": 4}, {"label": "(f) N = [kR(42 cos ψ − 36 + 7 sin 3ψ − 6 sin 4ψ) + mg(4 − 7 cos ψ)] / 3", "expr": "(k*Rd*(42*cos(theta - pi) - 36 + 7*sin(3*(theta - pi)) - 6*sin(4*(theta - pi))) + m*g*(4 - 7*cos(theta - pi)))/3", "unit": "N", "digits": 4}, {"label": "V = −4 m g R cos ψ − (k/2)|AP|²", "expr": "-4*m*g*Rd*cos(theta - pi) - k/2*((4*Rd*sin(theta - pi) + Rd*cos(4*(theta - pi)))^2 + (-4*Rd*cos(theta - pi) + Rd*sin(4*(theta - pi)) + 6*Rd)^2)", "unit": "J", "digits": 4}], "vectors": [{"label": "F_P", "at": ["xC + Rd*cos(phi)", "yC + Rd*sin(phi)", "0"], "comp": ["k*(xC + Rd*cos(phi))", "k*(yC + Rd*sin(phi) + 6*Rd)", "0"], "scale": 0.04, "cls": "m3-w"}]}

---

