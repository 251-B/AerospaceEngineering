---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-32
title: "Problem RB-32: Rate gyro on aircraft"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-32: Rate gyro on aircraft"
heading_solution: "Problem RB-32: Rate gyro on aircraft"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-32: Rate gyro on aircraft

## Statement

An aircraft $a$ is equipped with a rate gyroscope, which consists of a spinning disk $d$ mounted on a single gimbal $b$, which is in turn attached to the aircraft chassis as shown in the figure. Each of these elements can be considered to be a rigid body. The principal moments of inertia of the disk about its center of mass $G$ are $2I$ along its axis of spin, and $I$ along the perpendicular directions. The gimbal has negligible mass and moments of inertia. The figure defines the nutation angle $\theta$ and the spin angle $\phi$. Moreover, it defines the aircraft-fixed $S_a$, the gimbal-fixed $S_b$ (simple rotation of angle $\theta$ with respect to $S_a$), and the disk-fixed $S_d$ reference frames (simple rotation of angle $\phi$ with respect to $S_b$). We shall denote an arbitrary inertial reference frame as $S_0$ (not shown). There is a torsional spring which exerts a restoring torque on the gimbal proportional to angle $\theta$, with constant of proportionality $k$. Additionally, there is a a [sic] torsional damper which exerts a damping torque on the gimbal proportional to $\dot\theta$, with constant of proportionality $\lambda$. The aircraft performs a known yaw maneuver with angular velocity $\boldsymbol\omega_{a0} = \Omega(t)\mathbf k_a$.

![[attachments/EM/T8-RB32-figure.png]]
*Figure: Rate gyroscope: disk $d$ with centre $G$ mounted on the gimbal $b$, whose axis is the horizontal bar along $\mathbf i_b$ (the spin axle is drawn along $\mathbf j_b$), the nutation angle $\theta$, the spin angle $\phi$, the torsional spring and damper $k$, $\lambda$ at the gimbal axis, the aircraft basis $\mathbf i_a$, $\mathbf j_a$, $\mathbf k_a$ and the yaw rate $\Omega(t)$ Source: Problems.pdf, p. 62.*

* **(a)** Express the vectors of the bases of $S_b$ and $S_d$ as a function of the vectors of the basis of $S_a$ and the angles $\theta$, $\phi$.
* **(b)** Obtain the general expressions for the angular velocity and angular acceleration of $S_b$ and $S_d$ with respect to the inertial reference frame, $S_0$.
* **(c)** Identify all the torques acting on the rigid bodies of the problem and provide their general mathematical expression.
* **(d)** Derive the equations of motion for $\theta$ and $\phi$ as a function of the parameters of the problem. No other unknowns shall appear in the equations.
* **(e)** Prove that the component of the angular momentum of the disk about its spin axis is a constant of motion.

In the following, assume that $\Omega \ll \dot\phi$ and that $k, \lambda$ are chosen so that $\theta$ remains small ($\theta \ll 1$) during the maneuver.

* **(f)** Linearize the equation of motion of $\theta$ under these assumptions. What is the relation between $\Omega$ and $\theta$ when $\Omega$ is constant?
* **(g)** Using the linearized equation of motion, find out the value of $\lambda$ for the system to be critically damped, as a function of the rest of parameters of the problem.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** three rigid bodies. The aircraft $a$, whose motion is prescribed; the gimbal $b$, of negligible mass and moments of inertia, turning about an axis fixed in the aircraft; the disk $d$, of centre of mass $G$, spinning about an axle fixed in the gimbal, with principal moments $2I$ about the axle and $I$ about any perpendicular axis through $G$. A torsional spring (constant $k$) and a torsional damper (constant $\lambda$) act between the aircraft and the gimbal about the gimbal axis.
* **Inertial frame:** $S_0$, arbitrary, not shown in the figure.
* **Aircraft frame:** $S_a\{G; \mathcal B_a\}$, with $\mathcal B_a$ made of $\mathbf i_a$, $\mathbf j_a$, $\mathbf k_a$ as in the figure ($\mathbf k_a$ is the yaw axis). Its angular velocity relative to $S_0$ is the known yaw rate $\Omega$ along $\mathbf k_a$. Its origin is placed at $G$, which lies on the gimbal axis and on the spin axle, so $G$ is a point fixed in the aircraft.
* **Gimbal frame:** $S_b\{G; \mathcal B_b\}$, simple rotation $\theta$ about the gimbal axis.
* **Disk frame:** $S_d\{G; \mathcal B_d\}$, simple rotation $\phi$ about the spin axle.
* **Reading of the figure (axes):** the gimbal axis is the horizontal bar that carries the spring and the damper, drawn parallel to $\mathbf i_a$, so the first rotation is about $\mathbf i_a$, which equals $\mathbf i_b$. The angle $\theta$ is drawn at the bearing between a dashed line parallel to $\mathbf j_a$ and $\mathbf j_b$. The middle bar of the gimbal frame, parallel to $\mathbf j_b$, passes through $G$ and is drawn dashed behind the disk: it is read as the spin axle, so the spin axis is $\mathbf j_b$, which equals $\mathbf j_d$, and $\phi$ is the angle drawn in the plane of the disk between the dashed gimbal axis through $G$ (along $\mathbf i_b$) and $\mathbf i_d$. With the other possible reading (disk lying in the plane of the gimbal frame, spin about $\mathbf k_b$) the gyroscopic term of the gimbal equation would carry the sine of $\theta$ instead of its cosine, so it would vanish at small $\theta$ and the device would not measure the yaw rate; the reading used here is the one that makes it a rate gyroscope.
* **Reading of the figure (senses):** $\mathbf j_b$ is drawn above the dashed line, towards $\mathbf k_a$, which is the positive sense of a rotation about $\mathbf i_a$ by the right-hand rule. The figure marks the angle $\phi$ with no arrow, but it draws $\mathbf i_d$ turned from $\mathbf i_b$ towards $\mathbf k_b$, which is a positive rotation about minus $\mathbf j_b$. This solution takes $\phi$ positive about $\mathbf j_b$ (right-hand rule along the spin axle) instead, so the drawn angle is minus $\phi$ here: to read the results with the sense of the figure, replace $\phi$ by minus $\phi$ (and its rates by minus its rates) in every formula below. Nothing else changes, because $\phi$ enters the dynamics only through its rates.
* **Coordinates and degrees of freedom:** the motion of the aircraft is known (yaw rate $\Omega$, and a translation that does not enter the moment equations about $G$). The gimbal turns only about its axis (one coordinate, $\theta$) and the disk only about its axle relative to the gimbal (one coordinate, $\phi$): two degrees of freedom, $\theta$ and $\phi$.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Principal moments of the disk at $G$ | $2I$ about the spin axle, $I$ about perpendicular axes | kg m$^2$ |
| Mass and moments of the gimbal | negligible | |
| Spring constant (torque per angle) | $k$ | N m/rad |
| Damper constant (torque per angular rate) | $\lambda$ | N m s/rad |
| Yaw rate of the aircraft, known | $\Omega(t)$, along $\mathbf k_a$ | rad/s |
| Coordinates | $\theta$ (gimbal), $\phi$ (spin) | rad |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb32-rot-theta.svg]]

> [!derivation] Part (a): gimbal basis, rotation by theta about ia
> **Law:** simple rotation about the first axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.17; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View along the gimbal axis with $\mathbf i_a$ out of the paper (⊙), $\mathbf j_a$ to the right and $\mathbf k_a$ up; this is right-handed because the product of $\mathbf j_a$ and $\mathbf k_a$ is $\mathbf i_a$. A positive $\theta$ turns counterclockwise. Triangle of $\mathbf j_b$: hypotenuse 1, adjacent leg along $\mathbf j_a$ (cosine of $\theta$), opposite leg along $\mathbf k_a$ (sine). Triangle of $\mathbf k_b$: adjacent leg along $\mathbf k_a$ (cosine), opposite leg along minus $\mathbf j_a$ (sine), because the counterclockwise turn carries the tip of $\mathbf k_a$, which points up, to the left.
>
> $$\begin{aligned}
> \mathbf i_b &= \mathbf i_a, \qquad \mathbf j_b = \cos\theta\,\mathbf j_a + \sin\theta\,\mathbf k_a, \qquad \mathbf k_b = -\sin\theta\,\mathbf j_a + \cos\theta\,\mathbf k_a \quad &\text{(legs of the two triangles)} \\
> [{}_aR_b] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\theta & -\sin\theta \cr 0 & \sin\theta & \cos\theta \end{bmatrix} \quad &\text{(columns: $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_b$ in $\mathcal B_a$)} \\
> \det[{}_aR_b] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the first row)} \\
> [{}_aR_b][{}_aR_b]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta \cr 0 & \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf j_a &= \cos\theta\,\mathbf j_b - \sin\theta\,\mathbf k_b, \qquad \mathbf k_a = \sin\theta\,\mathbf j_b + \cos\theta\,\mathbf k_b \quad &\text{(rows: the inverse is the transpose)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_b = \mathbf i_a, \qquad \mathbf j_b = \cos\theta\,\mathbf j_a + \sin\theta\,\mathbf k_a, \qquad \mathbf k_b = -\sin\theta\,\mathbf j_a + \cos\theta\,\mathbf k_a, \qquad \mathbf k_a = \sin\theta\,\mathbf j_b + \cos\theta\,\mathbf k_b}$$
>
> **Units:** dimensionless
> **Meaning:** at zero $\theta$ the spin axle $\mathbf j_b$ is along $\mathbf j_a$, normal to the yaw axis; a positive $\theta$ lifts it towards $\mathbf k_a$. The last relation writes the yaw axis in the gimbal basis for part (b).

![[attachments/EM-SOL/rb32-rot-phi.svg]]

> [!derivation] Part (a): disk basis, rotation by phi about jb
> **Law:** simple rotation about the second axis; right-hand rule; product of rotation matrices
> **Source:** Notes.pdf, Sec. 9.2; Notes.pdf, Eq. 9.19; [Lecture 7, Slide 12]
>
> View along the spin axle with $\mathbf j_b$ out of the paper (⊙), $\mathbf k_b$ to the right and $\mathbf i_b$ up; this is right-handed because the product of $\mathbf k_b$ and $\mathbf i_b$ is $\mathbf j_b$. A positive $\phi$ turns counterclockwise. Triangle of $\mathbf k_d$: adjacent leg along $\mathbf k_b$ (cosine of $\phi$), opposite leg along $\mathbf i_b$ (sine), because the counterclockwise turn carries the tip of $\mathbf k_b$, which points right, upwards. Triangle of $\mathbf i_d$: adjacent leg along $\mathbf i_b$ (cosine), opposite leg along minus $\mathbf k_b$ (sine), because the same turn carries the tip of $\mathbf i_b$, which points up, to the left.
>
> $$\begin{aligned}
> \mathbf i_d &= \cos\phi\,\mathbf i_b - \sin\phi\,\mathbf k_b, \qquad \mathbf j_d = \mathbf j_b, \qquad \mathbf k_d = \sin\phi\,\mathbf i_b + \cos\phi\,\mathbf k_b \quad &\text{(legs of the two triangles)} \\
> [{}_bR_d] &= \begin{bmatrix} \cos\phi & 0 & \sin\phi \cr 0 & 1 & 0 \cr -\sin\phi & 0 & \cos\phi \end{bmatrix}, \qquad \det[{}_bR_d] = 1\cdot\left(\cos^2\phi + \sin^2\phi\right) = 1 \quad &\text{(columns in $\mathcal B_b$; expand along the second row)} \\
> [{}_bR_d][{}_bR_d]^T &= \begin{bmatrix} \cos^2\phi + \sin^2\phi & 0 & -\cos\phi\sin\phi + \sin\phi\cos\phi \cr 0 & 1 & 0 \cr -\sin\phi\cos\phi + \cos\phi\sin\phi & 0 & \sin^2\phi + \cos^2\phi \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> [{}_aR_d] &= [{}_aR_b][{}_bR_d] = \begin{bmatrix} \cos\phi & 0 & \sin\phi \cr \sin\theta\sin\phi & \cos\theta & -\sin\theta\cos\phi \cr -\cos\theta\sin\phi & \sin\theta & \cos\theta\cos\phi \end{bmatrix} \quad &\text{(row of the first times column of the second)} \\
> \det[{}_aR_d] &= 1\cdot 1 = 1, \qquad [{}_aR_d][{}_aR_d]^T = [{}_aR_b][{}_bR_d][{}_bR_d]^T[{}_aR_b]^T = [U] \quad &\text{(product of the two checked factors)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf i_d = \cos\phi\,\mathbf i_a + \sin\theta\sin\phi\,\mathbf j_a - \cos\theta\sin\phi\,\mathbf k_a, \qquad \mathbf j_d = \cos\theta\,\mathbf j_a + \sin\theta\,\mathbf k_a \\ \mathbf k_d = \sin\phi\,\mathbf i_a - \sin\theta\cos\phi\,\mathbf j_a + \cos\theta\cos\phi\,\mathbf k_a \end{gathered}}$$
>
> **Units:** dimensionless
> **Meaning:** the columns of $[{}_aR_d]$ are the disk vectors in $\mathcal B_a$; the second column is the axle, the same as $\mathbf j_b$, because the spin does not move it.

> [!derivation] Part (b): angular velocities of the gimbal and of the disk
> **Law:** composition of angular velocities, each rate along its own axis
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Eq. 3.14
>
> The aircraft turns about $\mathbf k_a$ at the rate $\Omega$, the gimbal turns relative to it about $\mathbf i_b$ at the rate of $\theta$, the disk relative to the gimbal about $\mathbf j_b$ at the rate of $\phi$. The yaw axis is written in $\mathcal B_b$ with the last relation of the first box.
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0} &= \boldsymbol\omega_{ba} + \boldsymbol\omega_{a0} = \dot\theta\,\mathbf i_b + \Omega\,\mathbf k_a \quad &\text{(composition, Eq. 9.21)} \\
> &= \dot\theta\,\mathbf i_b + \Omega\left(\sin\theta\,\mathbf j_b + \cos\theta\,\mathbf k_b\right) \quad &\text{($\mathbf k_a$ in $\mathcal B_b$)} \\
> \boldsymbol\omega_{d0} &= \boldsymbol\omega_{db} + \boldsymbol\omega_{b0} = \dot\phi\,\mathbf j_b + \dot\theta\,\mathbf i_b + \Omega\sin\theta\,\mathbf j_b + \Omega\cos\theta\,\mathbf k_b \quad &\text{(composition, Eq. 9.21)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0} = \dot\theta\,\mathbf i_b + \Omega\sin\theta\,\mathbf j_b + \Omega\cos\theta\,\mathbf k_b, \qquad \boldsymbol\omega_{d0} = \dot\theta\,\mathbf i_b + \left(\Omega\sin\theta + \dot\phi\right)\mathbf j_b + \Omega\cos\theta\,\mathbf k_b}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ in every component
> **Meaning:** the gimbal and the disk differ only by the spin about the axle. The disk vectors are not used for the components: the disk is symmetric about its axle, so its tensor is constant in $\mathcal B_b$ (inertia section), and $\mathcal B_b$ is the convenient basis.

> [!derivation] Part (b): angular accelerations of the gimbal and of the disk
> **Law:** derivative in $S_0$ of a vector known in $\mathcal B_b$ (Coriolis theorem); product rule and chain rule; vector product by its determinant
> **Source:** Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 3.9; Notes.pdf, Eq. 9.21
>
> The frame $S_b$ turns with $\boldsymbol\omega_{b0}$. Each component of the previous box is differentiated with the product rule and the chain rule; for instance the derivative of $\Omega\sin\theta$ is the rate of $\Omega$ times the sine of $\theta$ plus $\Omega$ times the derivative of the sine, which is its cosine times the rate of $\theta$.
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\Omega\sin\theta\right) &= \dot\Omega\sin\theta + \Omega\,\frac{d\sin\theta}{d\theta}\,\frac{d\theta}{dt} = \dot\Omega\sin\theta + \Omega\dot\theta\cos\theta \quad &\text{(product rule; chain rule)} \\
> \frac{d}{dt}\left(\Omega\cos\theta\right) &= \dot\Omega\cos\theta + \Omega\,\frac{d\cos\theta}{d\theta}\,\frac{d\theta}{dt} = \dot\Omega\cos\theta - \Omega\dot\theta\sin\theta \quad &\text{(product rule; chain rule)} \\
> \boldsymbol\alpha_{b0} &= \left.\frac{d\boldsymbol\omega_{b0}}{dt}\right|_b + \boldsymbol\omega_{b0}\times\boldsymbol\omega_{b0} = \ddot\theta\,\mathbf i_b + \left(\dot\Omega\sin\theta + \Omega\dot\theta\cos\theta\right)\mathbf j_b + \left(\dot\Omega\cos\theta - \Omega\dot\theta\sin\theta\right)\mathbf k_b \quad &\text{(Eq. 3.8; a vector times itself is zero)} \\
> \boldsymbol\omega_{b0}\times\dot\phi\,\mathbf j_b &= \dot\phi\begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_b \cr \dot\theta & \Omega\sin\theta & \Omega\cos\theta \cr 0 & 1 & 0 \end{vmatrix} = \dot\phi\left[\left(0 - \Omega\cos\theta\right)\mathbf i_b - \left(0 - 0\right)\mathbf j_b + \left(\dot\theta - 0\right)\mathbf k_b\right] \quad &\text{(expand along the first row)} \\
> \boldsymbol\alpha_{d0} &= \left.\frac{d\boldsymbol\omega_{d0}}{dt}\right|_b + \boldsymbol\omega_{b0}\times\boldsymbol\omega_{d0} = \boldsymbol\alpha_{b0} + \ddot\phi\,\mathbf j_b + \boldsymbol\omega_{b0}\times\dot\phi\,\mathbf j_b \quad &\text{(Eq. 3.8 with $S_b$; the disk vector is the gimbal one plus the spin)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \boldsymbol\alpha_{b0} = \ddot\theta\,\mathbf i_b + \left(\dot\Omega\sin\theta + \Omega\dot\theta\cos\theta\right)\mathbf j_b + \left(\dot\Omega\cos\theta - \Omega\dot\theta\sin\theta\right)\mathbf k_b \\ \boldsymbol\alpha_{d0} = \left(\ddot\theta - \Omega\dot\phi\cos\theta\right)\mathbf i_b + \left(\dot\Omega\sin\theta + \Omega\dot\theta\cos\theta + \ddot\phi\right)\mathbf j_b + \left(\dot\Omega\cos\theta - \Omega\dot\theta\sin\theta + \dot\phi\dot\theta\right)\mathbf k_b \end{gathered}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ in every term
> **Meaning:** the gimbal acceleration is the derivative of its components alone, because $\mathcal B_b$ turns with the gimbal itself. The disk gains two transport terms from the spin: the axle is carried round by the gimbal, which turns the spin vector.

### Center of Mass and Inertia Tensor

> [!derivation] Inertia tensor of the disk in the gimbal basis
> **Law:** change of basis of a tensor; moments of a thin disk as surface integrals (jacobian $\rho$)
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.15; Notes.pdf, Eq. 10.35; [Lecture 8, Slide 16]
>
> The statement gives the principal moments at $G$ in $\mathcal B_d$: $2I$ along $\mathbf j_d$, $I$ along $\mathbf i_d$ and $\mathbf k_d$. The integrals of the last rows only check the ratio 2 for a thin homogeneous disk, of surface density $\sigma$ and radius $a$ (neither is given; both cancel in the ratio), with polar coordinates $(\rho, \chi)$ in its plane, $\chi$ measured from $\mathbf i_d$; the squared distance to the axle is the square of $\rho$, to the diameter along $\mathbf i_d$ the square of $\rho\sin\chi$.
>
> $$\begin{aligned}
> [{}_bR_d]\,\mathrm{diag}\left(I, 2I, I\right)[{}_bR_d]^T &= \begin{bmatrix} I\cos^2\phi + I\sin^2\phi & 0 & -I\cos\phi\sin\phi + I\sin\phi\cos\phi \cr 0 & 2I & 0 \cr -I\sin\phi\cos\phi + I\cos\phi\sin\phi & 0 & I\sin^2\phi + I\cos^2\phi \end{bmatrix} \quad &\text{(row by column products)} \\
> &= \mathrm{diag}\left(I, 2I, I\right) \quad &\text{(equal transverse moments)} \\
> I_{\mathrm{axle}} &= \sigma\int_0^{2\pi}\!\!\int_0^{a}\rho^2\,\rho\,d\rho\,d\chi = \sigma\left[\chi\right]_0^{2\pi}\left[\frac{\rho^4}{4}\right]_0^{a} = \frac{\pi\sigma a^4}{2} \quad &\text{(antiderivatives; Barrow's rule)} \\
> I_{\mathrm{diam}} &= \sigma\int_0^{2\pi}\sin^2\chi\,d\chi\int_0^{a}\rho^3\,d\rho = \sigma\left[\frac{\chi}{2} - \frac{\sin 2\chi}{4}\right]_0^{2\pi}\left[\frac{\rho^4}{4}\right]_0^{a} = \sigma\,\pi\,\frac{a^4}{4} \quad &\text{(antiderivatives; Barrow's rule)} \\
> \frac{I_{\mathrm{axle}}}{I_{\mathrm{diam}}} &= \frac{\pi\sigma a^4/2}{\pi\sigma a^4/4} = 2 \quad &\text{(ratio)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}{}^{\,d}_G = \begin{bmatrix} I & 0 & 0 \cr 0 & 2I & 0 \cr 0 & 0 & I \end{bmatrix} \ \text{in } \mathcal B_b \text{ and in } \mathcal B_d}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the tensor does not depend on $\phi$, so it is constant in the gimbal basis, which does not spin with the disk; the ratio 2 of the statement is that of a thin disk. $G$ is the centre of mass of the disk and the gimbal carries no mass, so the moment equations below are written at $G$.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Angular momentum of the disk and of the gimbal about G
> **Law:** angular momentum of a rigid body about its centre of mass; a body with negligible mass and inertia
> **Source:** Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.21
>
> $$\begin{aligned}
> \mathbf H_G^d &= \bar{\bar I}{}^{\,d}_G\cdot\boldsymbol\omega_{d0} = I\dot\theta\,\mathbf i_b + 2I\left(\Omega\sin\theta + \dot\phi\right)\mathbf j_b + I\Omega\cos\theta\,\mathbf k_b \quad &\text{(Eq. 11.21; tensor in $\mathcal B_b$, part (b))} \\
> \mathbf H_G^b &= \mathbf 0, \qquad \mathbf p^b = \mathbf 0 \quad &\text{(negligible mass and moments of the gimbal)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_G^d = I\dot\theta\,\mathbf i_b + 2I\left(\Omega\sin\theta + \dot\phi\right)\mathbf j_b + I\Omega\cos\theta\,\mathbf k_b, \qquad \mathbf H_G^b = \mathbf 0}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-1}}]$
> **Meaning:** the axial part, twice $I$ times the spin measured in $S_0$, dominates when the disk spins fast; the transverse part comes from the nutation rate and from the yaw rate projected on $\mathbf k_b$. The kinetic energy is not needed: the problem is solved with the moment equations.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb32-exploded.svg]]

#### Part (c): loads on each body

The exploded view separates the disk, the gimbal and the aircraft. The spin axle joins the disk to the gimbal along $\mathbf j_b$ through $G$; the gimbal bearings join the gimbal to the aircraft along $\mathbf i_b$ through $G$; the spring and the damper act between the aircraft and the gimbal about the same axis. Both bearings are ideal (no friction torque about their own axis) and there is no motor on the spin axle. Every reaction is reduced at $G$ to a force and a moment. Write $\mathbf F_{bd}$ and $\mathbf M_{bd}$ for the force and moment of the gimbal on the disk, $\mathbf F_{ab}$ and $\mathbf M_{ab}$ for those of the aircraft on the gimbal at its bearings, and $m_d$ for the mass of the disk (not given; it enters only the force equations).

| Load | Body | Point | Expression | Kind |
| :--- | :--- | :--- | :--- | :--- |
| Weight of the disk | $d$ | $G$ | $m_d\,\mathbf g$ | applied |
| Gimbal on the disk (spin axle) | $d$ | $G$ | $\mathbf F_{bd}$, three components; $\mathbf M_{bd} = M_1\,\mathbf i_b + M_3\,\mathbf k_b$, none along $\mathbf j_b$ | constraint (pair) |
| Disk on the gimbal (spin axle) | $b$ | $G$ | $-\mathbf F_{bd}$ and $-\mathbf M_{bd}$ | constraint (pair) |
| Aircraft on the gimbal (bearings) | $b$ | $G$ | $\mathbf F_{ab}$, three components; $\mathbf M_{ab} = N_2\,\mathbf j_b + N_3\,\mathbf k_b$, none along $\mathbf i_b$ | constraint (pair) |
| Spring on the gimbal | $b$ | axis | $-k\theta\,\mathbf i_b$ | applied (pair) |
| Damper on the gimbal | $b$ | axis | $-\lambda\dot\theta\,\mathbf i_b$ | applied (pair) |
| Gimbal on the aircraft | $a$ | $G$ and axis | $-\mathbf F_{ab}$, $-\mathbf M_{ab}$, $+k\theta\,\mathbf i_b$, $+\lambda\dot\theta\,\mathbf i_b$ | pairs |
| Loads that drive the aircraft | $a$ | | whatever produces the prescribed motion | not needed |

> [!derivation] Part (c): why each bearing moment has no component along its own axis
> **Law:** moment of a force about a point; vector product by its determinant; ideal bearing
> **Source:** Notes.pdf, Eq. 12.14; Notes.pdf, Sec. 13.2
>
> Take a bearing force $\mathbf F$ with components $F_1$, $F_2$, $F_3$ in $\mathcal B_b$, applied at a point of the spin axle at the distance $s$ from $G$, that is at $s\,\mathbf j_b$; an ideal bearing transmits only such forces (no friction torque about the axle).
>
> $$\begin{aligned}
> s\,\mathbf j_b\times\mathbf F &= \begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_b \cr 0 & s & 0 \cr F_1 & F_2 & F_3 \end{vmatrix} = s F_3\,\mathbf i_b - \left(0 - 0\right)\mathbf j_b - s F_1\,\mathbf k_b \quad &\text{(expand along the first row)} \\
> \left(s\,\mathbf j_b\times\mathbf F\right)\cdot\mathbf j_b &= 0 \quad &\text{(second component)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_{bd}\cdot\mathbf j_b = 0, \qquad \mathbf M_{ab}\cdot\mathbf i_b = 0 \ \ \text{(the same argument with the points on the gimbal axis, at } s\,\mathbf i_b\text{)}}$$
>
> **Units:** N m
> **Meaning:** summed over all the points of a bearing, the moment about $G$ of its forces is normal to the bearing axis. The only torques about the gimbal axis are the spring and the damper; about the spin axle there is none.

> [!derivation] Part (c): equations of the massless gimbal and the torque on the disk
> **Law:** force and moment equations of a body with zero momentum and zero angular momentum
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13
>
> The gimbal has zero linear momentum and zero angular momentum about $G$ at every instant, so their derivatives vanish, and so does the pole term at $G$. The resultant moment about $G$ on the gimbal is the sum of the moments of the table, projected on $\mathcal B_b$.
>
> $$\begin{aligned}
> \mathbf 0 &= -\mathbf F_{bd} + \mathbf F_{ab} \quad &\text{(Eq. 12.8 with zero momentum)} \\
> \mathbf 0 &= -\left(M_1\,\mathbf i_b + M_3\,\mathbf k_b\right) + N_2\,\mathbf j_b + N_3\,\mathbf k_b - k\theta\,\mathbf i_b - \lambda\dot\theta\,\mathbf i_b \quad &\text{(Eq. 12.13 at $G$ with zero angular momentum)} \\
> 0 &= -M_1 - k\theta - \lambda\dot\theta, \qquad 0 = N_2, \qquad 0 = -M_3 + N_3 \quad &\text{(components along $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_b$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_{bd} = -\left(k\theta + \lambda\dot\theta\right)\mathbf i_b + M_3\,\mathbf k_b, \qquad \mathbf M_{ab} = M_3\,\mathbf k_b, \qquad \mathbf F_{ab} = \mathbf F_{bd}}$$
>
> **Units:** N m; N
> **Meaning:** the massless gimbal passes the spring and damper torque straight to the disk; the moment along $\mathbf k_b$ is a bearing reaction $M_3$, found in part (d). The total torque about $G$ on the disk is $\mathbf M_{bd}$, since its weight acts at $G$.

#### Part (d): equations of motion

> [!derivation] Part (d): moment equation of the disk about G
> **Law:** moment equation about the centre of mass; derivative in $S_0$ of a vector known in $\mathcal B_b$ (gyroscopic term)
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.20; Notes.pdf, Eq. 3.8
>
> The pole is $G$, the centre of mass of the disk: the pole term, the velocity of $G$ times the momentum of the disk (its mass times the same velocity), is zero even though $G$ is carried by the aircraft. Write $n$ for the spin of the disk measured in $S_0$, the second component of its angular velocity, $\Omega\sin\theta$ plus the rate of $\phi$.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_G^d}{dt}\right|_0 &= \left.\frac{d\mathbf H_G^d}{dt}\right|_b + \boldsymbol\omega_{b0}\times\mathbf H_G^d \quad &\text{(Eq. 3.8 with the frame $S_b$)} \\
> \left.\frac{d\mathbf H_G^d}{dt}\right|_b &= I\ddot\theta\,\mathbf i_b + 2I\dot n\,\mathbf j_b + I\left(\dot\Omega\cos\theta - \Omega\dot\theta\sin\theta\right)\mathbf k_b \quad &\text{(derivatives of the components; chain rule of part (b))} \\
> \boldsymbol\omega_{b0}\times\mathbf H_G^d &= \begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_b \cr \dot\theta & \Omega\sin\theta & \Omega\cos\theta \cr I\dot\theta & 2In & I\Omega\cos\theta \end{vmatrix} \quad &\text{(vector product by its determinant)} \\
> &= \left(I\Omega^2\sin\theta\cos\theta - 2In\Omega\cos\theta\right)\mathbf i_b - \left(I\dot\theta\Omega\cos\theta - I\dot\theta\Omega\cos\theta\right)\mathbf j_b + \left(2In\dot\theta - I\Omega\dot\theta\sin\theta\right)\mathbf k_b \quad &\text{(expand along the first row)} \\
> \left.\frac{d\mathbf H_G^d}{dt}\right|_0 &= \mathbf M_{bd} = -\left(k\theta + \lambda\dot\theta\right)\mathbf i_b + M_3\,\mathbf k_b \quad &\text{(Eq. 12.13 at $G$; previous box)} \\
> I\ddot\theta + I\Omega^2\sin\theta\cos\theta - 2In\Omega\cos\theta &= -k\theta - \lambda\dot\theta \quad &\text{(component along $\mathbf i_b$)} \\
> 2I\dot n + 0 &= 0 \quad &\text{(component along $\mathbf j_b$)} \\
> I\dot\Omega\cos\theta - I\Omega\dot\theta\sin\theta + 2In\dot\theta - I\Omega\dot\theta\sin\theta &= M_3 \quad &\text{(component along $\mathbf k_b$)} \\
> \dot n &= \dot\Omega\sin\theta + \Omega\dot\theta\cos\theta + \ddot\phi \quad &\text{(chain rule of part (b))} \\
> -2I\Omega\cos\theta\left(\Omega\sin\theta + \dot\phi\right) + I\Omega^2\sin\theta\cos\theta &= -I\Omega^2\sin\theta\cos\theta - 2I\Omega\dot\phi\cos\theta \quad &\text{($n$ substituted in the first equation)} \\
> M_3 &= I\dot\Omega\cos\theta - 2I\Omega\dot\theta\sin\theta + 2I\dot\theta\left(\Omega\sin\theta + \dot\phi\right) = I\dot\Omega\cos\theta + 2I\dot\phi\dot\theta \quad &\text{($n$ substituted in the third equation; the terms in $\Omega\dot\theta\sin\theta$ cancel)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} I\ddot\theta + \lambda\dot\theta + k\theta - I\Omega^2\sin\theta\cos\theta - 2I\Omega\dot\phi\cos\theta = 0 \\ \ddot\phi + \dot\Omega\sin\theta + \Omega\dot\theta\cos\theta = 0 \\ M_3 = I\dot\Omega\cos\theta + 2I\dot\phi\dot\theta \end{gathered}}$$
>
> **Units:** N m in the first and third equations; $[\mathrm{T^{-2}}]$ in the second
> **Meaning:** three scalar equations for $\theta$, $\phi$ and the bearing moment $M_3$: the first two are the equations of motion, with only $\theta$, $\phi$, the known $\Omega$ and the data $I$, $k$, $\lambda$; the third gives the reaction (the $\mathbf k_b$ equation simplifies because the two terms in the sine of $\theta$ cancel against part of the $n$ term). The term in the product of $\Omega$, the spin rate and the cosine of $\theta$ is the gyroscopic torque that the turning aircraft imposes on the spinning disk about the gimbal axis. The force equation of the disk gives the axle force, which needs the translation of the aircraft and is not asked.

> [!derivation] Part (e): the axial component of the angular momentum is constant
> **Law:** derivative of the projection on a moving unit vector (product rule); moment equation at $G$; derivative of a unit vector of $\mathcal B_b$
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 13.10
>
> The axle $\mathbf j_b$ turns with the gimbal, so its derivative in $S_0$ is the angular velocity of the gimbal times $\mathbf j_b$ (vector product computed in part (b), divided by the rate of $\phi$).
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\mathbf H_G^d\cdot\mathbf j_b\right) &= \left.\frac{d\mathbf H_G^d}{dt}\right|_0\cdot\mathbf j_b + \mathbf H_G^d\cdot\left.\frac{d\mathbf j_b}{dt}\right|_0 \quad &\text{(product rule)} \\
> \left.\frac{d\mathbf H_G^d}{dt}\right|_0\cdot\mathbf j_b &= \mathbf M_{bd}\cdot\mathbf j_b = 0 \quad &\text{(first reason: no moment along the axle)} \\
> \mathbf H_G^d\cdot\left(\boldsymbol\omega_{b0}\times\mathbf j_b\right) &= \left(I\dot\theta, 2In, I\Omega\cos\theta\right)\cdot\left(-\Omega\cos\theta, 0, \dot\theta\right) = -I\dot\theta\,\Omega\cos\theta + I\Omega\cos\theta\,\dot\theta = 0 \quad &\text{(second reason: the gyroscopic term vanishes)} \\
> \left[\mathbf H_G^d\cdot\mathbf j_b\right]_0^t &= 0 \;\Rightarrow\; 2I\left(\Omega\sin\theta + \dot\phi\right) = 2I\left(\Omega\sin\theta + \dot\phi\right)\big|_{t = 0} \quad &\text{(integrate from 0 to $t$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{H_s \equiv \mathbf H_G^d\cdot\mathbf j_b = 2I\left(\Omega\sin\theta + \dot\phi\right) = 2I\,n_0 \ \ (\text{constant}), \qquad n_0 = \left(\Omega\sin\theta + \dot\phi\right)\big|_{t = 0}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-1}}]$
> **Meaning:** the spin angular momentum is a constant of motion although the axle turns, for two reasons: the moment about the axle is zero (ideal bearing, weight through $G$), and the gyroscopic part vanishes because the two transverse moments of the disk are equal, so the transverse angular momentum stays in the plane of the transverse angular velocity. This is the second equation of part (d) integrated once. With it the equation of $\theta$ can also be written with the constant $n_0$ in place of the rate of $\phi$: the rate of $\phi$ is $n_0$ minus $\Omega$ times the sine of $\theta$.

> [!derivation] Part (e): the equation of theta with the spin integral
> **Law:** elimination of the rate of $\phi$ with the first integral
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.10
>
> $$\begin{aligned}
> -I\Omega^2\sin\theta\cos\theta - 2I\Omega\cos\theta\left(n_0 - \Omega\sin\theta\right) &= I\Omega^2\sin\theta\cos\theta - 2In_0\Omega\cos\theta \quad &\text{(rate of $\phi$ replaced; terms collected)}
> \end{aligned}$$
>
> $$\boxed{I\ddot\theta + \lambda\dot\theta + k\theta + I\Omega^2\sin\theta\cos\theta = 2In_0\,\Omega\cos\theta}$$
>
> **Units:** N m in every term
> **Meaning:** one equation for $\theta$ alone, forced by the yaw rate through the constant spin angular momentum $2In_0$.

#### Parts (f) and (g): linearized equation, steady reading and critical damping

> [!derivation] Part (f): linearization for small theta and slow yaw
> **Law:** first-order Taylor expansion; comparison of the orders of the terms
> **Source:** Notes.pdf, Sec. 14.4; Notes.pdf, Eq. 13.10
>
> With $\theta$ small, the sine of $\theta$ is $\theta$ and its cosine is 1 to first order. With $\Omega$ small compared with the spin, $n_0$ and the rate of $\phi$ differ by $\Omega$ times the sine of $\theta$, a small fraction of either. The term in the square of $\Omega$ is compared with the forcing term.
>
> $$\begin{aligned}
> \sin\theta &= \theta + O(\theta^3), \qquad \cos\theta = 1 + O(\theta^2) \quad &\text{(Taylor series at zero)} \\
> \frac{I\Omega^2\sin\theta\cos\theta}{2In_0\Omega\cos\theta} &= \frac{\Omega\sin\theta}{2n_0} \approx \frac{\Omega\,\theta}{2\dot\phi} \ll 1 \quad &\text{(ratio of the two terms: product of two small numbers)} \\
> n_0 &= \dot\phi + \Omega\sin\theta \approx \dot\phi \quad &\text{(spin integral; the correction is of the order of $\Omega\theta$)} \\
> I\ddot\theta + \lambda\dot\theta + k\theta &= 2In_0\,\Omega(t) \quad &\text{(previous box, linearized)}
> \end{aligned}$$
>
> $$\boxed{I\ddot\theta + \lambda\dot\theta + k\theta = 2I\dot\phi\,\Omega(t), \qquad \dot\phi \approx n_0 \ \text{constant}}$$
>
> **Units:** N m in every term
> **Meaning:** a damped linear oscillator about the gimbal axis, forced by the yaw rate times the spin angular momentum. The dropped term is also small compared with the spring term when $\theta$ follows the forcing (next box: there the spring term equals the forcing, so the same ratio applies).

> [!derivation] Part (f): steady deflection for a constant yaw rate
> **Law:** constant particular solution of a linear equation; decay of the homogeneous solution
> **Source:** Notes.pdf, Sec. 14.4
>
> With $\Omega$ constant, try a constant $\theta_s$: its first and second derivatives are zero. The homogeneous equation has solutions with the exponential of $st$, with $s$ a root of the characteristic polynomial; with $I$, $k$, $\lambda$ positive both roots have a negative real part (their sum is minus $\lambda$ over $I$, their product $k$ over $I$), so the homogeneous part dies out and $\theta$ tends to $\theta_s$.
>
> $$\begin{aligned}
> I\cdot 0 + \lambda\cdot 0 + k\,\theta_s &= 2I\dot\phi\,\Omega \quad &\text{(constant trial solution)} \\
> \theta_s &= \frac{2I\dot\phi\,\Omega}{k} \quad &\text{(division by $k$)} \\
> I s^2 + \lambda s + k &= 0 \;\Rightarrow\; s_{1,2} = \frac{-\lambda \pm \sqrt{\lambda^2 - 4Ik}}{2I} \quad &\text{(characteristic polynomial)}
> \end{aligned}$$
>
> $$\boxed{\theta_s = \frac{2I\dot\phi}{k}\,\Omega \quad\Longleftrightarrow\quad \Omega = \frac{k}{2I\dot\phi}\,\theta_s}$$
>
> **Units:** $[\mathrm M\,\mathrm L^2][\mathrm{T^{-1}}][\mathrm{T^{-1}}]/[\mathrm{M\,L^2\,T^{-2}}] = 1$ (rad)
> **Meaning:** the steady gimbal angle is proportional to the yaw rate: reading $\theta$ measures $\Omega$, which is what a rate gyro does. The sensitivity grows with the spin angular momentum and falls with the stiffness. With positive $\Omega$ and positive spin, $\theta_s$ is positive: the axle tilts towards $\mathbf k_a$; the check below confirms this sign with the angular momentum.

> [!derivation] Part (g): critical damping
> **Law:** roots of the characteristic polynomial of the linearized equation; a double real root
> **Source:** Notes.pdf, Sec. 14.4
>
> The system is critically damped when the two roots of the previous box coincide, that is when the discriminant is zero; below that value of $\lambda$ the roots are complex (damped oscillation), above it they are real and distinct (overdamped).
>
> $$\begin{aligned}
> \lambda^2 - 4Ik &= 0 \quad &\text{(zero discriminant)} \\
> \lambda_c &= \sqrt{4Ik} = 2\sqrt{Ik} \quad &\text{(positive root, $\lambda$ positive)} \\
> s_{1} &= s_{2} = -\frac{\lambda_c}{2I} = -\sqrt{\frac{k}{I}} \quad &\text{(double root)}
> \end{aligned}$$
>
> $$\boxed{\lambda_c = 2\sqrt{kI}}$$
>
> **Units:** $\sqrt{[\mathrm{M\,L^2\,T^{-2}}][\mathrm{M\,L^2}]} = [\mathrm{M\,L^2\,T^{-1}}]$, the units of a torque per angular rate (N m s)
> **Meaning:** with this damping (the double root) the gimbal reaches the steady reading without overshoot and, by a standard result of the course on the damped oscillator, faster than with any other damping that avoids overshoot, with the time scale of the square root of $I$ over $k$; it does not depend on the spin or on the yaw rate, because in the linearized equation they appear only in the forcing.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Bases of $S_b$ and $S_d$ in $\mathcal B_a$ | $\mathbf i_b = \mathbf i_a$, $\mathbf j_b = \cos\theta\,\mathbf j_a + \sin\theta\,\mathbf k_a$, $\mathbf k_b = -\sin\theta\,\mathbf j_a + \cos\theta\,\mathbf k_a$; $\mathbf i_d = \cos\phi\,\mathbf i_a + \sin\theta\sin\phi\,\mathbf j_a - \cos\theta\sin\phi\,\mathbf k_a$, $\mathbf j_d = \mathbf j_b$, $\mathbf k_d = \sin\phi\,\mathbf i_a - \sin\theta\cos\phi\,\mathbf j_a + \cos\theta\cos\phi\,\mathbf k_a$ |
| (b) Angular velocities and accelerations | $\boldsymbol\omega_{b0} = \dot\theta\,\mathbf i_b + \Omega\sin\theta\,\mathbf j_b + \Omega\cos\theta\,\mathbf k_b$, $\boldsymbol\omega_{d0} = \boldsymbol\omega_{b0} + \dot\phi\,\mathbf j_b$; $\boldsymbol\alpha_{b0} = \ddot\theta\,\mathbf i_b + (\dot\Omega\sin\theta + \Omega\dot\theta\cos\theta)\mathbf j_b + (\dot\Omega\cos\theta - \Omega\dot\theta\sin\theta)\mathbf k_b$, $\boldsymbol\alpha_{d0} = (\ddot\theta - \Omega\dot\phi\cos\theta)\mathbf i_b + (\dot\Omega\sin\theta + \Omega\dot\theta\cos\theta + \ddot\phi)\mathbf j_b + (\dot\Omega\cos\theta - \Omega\dot\theta\sin\theta + \dot\phi\dot\theta)\mathbf k_b$ |
| (c) Torques | On the gimbal: spring $-k\theta\,\mathbf i_b$, damper $-\lambda\dot\theta\,\mathbf i_b$, bearing moment of the aircraft $\mathbf M_{ab}$ normal to $\mathbf i_b$ (found $M_3\,\mathbf k_b$), spin-axle moment of the disk $-\mathbf M_{bd}$; on the disk: $\mathbf M_{bd} = -(k\theta + \lambda\dot\theta)\mathbf i_b + M_3\,\mathbf k_b$ (none along the axle), weight and axle force through $G$ (no moment); on the aircraft: the opposite pairs |
| (d) Equations of motion | $I\ddot\theta + \lambda\dot\theta + k\theta - I\Omega^2\sin\theta\cos\theta - 2I\Omega\dot\phi\cos\theta = 0$; $\ddot\phi + \dot\Omega\sin\theta + \Omega\dot\theta\cos\theta = 0$; reaction $M_3 = I\dot\Omega\cos\theta + 2I\dot\phi\dot\theta$ |
| (e) Constant of motion | $\mathbf H_G^d\cdot\mathbf j_b = 2I(\Omega\sin\theta + \dot\phi) = 2In_0$ |
| (f) Linearized equation and steady relation | $I\ddot\theta + \lambda\dot\theta + k\theta = 2I\dot\phi\,\Omega(t)$; for constant $\Omega$, $\theta \to \theta_s = 2I\dot\phi\,\Omega/k$, i.e. $\Omega = k\theta_s/(2I\dot\phi)$ |
| (g) Critical damping | $\lambda_c = 2\sqrt{kI}$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked).

**Limiting cases and consistency:**

> [!derivation] Check: sign of the steady deflection from the turning angular momentum
> **Law:** moment equation at $G$ in steady state; derivative of a vector carried by the aircraft
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 3.8
>
> In the steady state with small $\theta$ the angular momentum of the disk is, to leading order, $2I$ times the spin along $\mathbf j_b$, close to $\mathbf j_a$, a vector fixed in the aircraft; it is carried round by the yaw rate.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_G^d}{dt}\right|_0 &\approx \Omega\,\mathbf k_a\times 2I\dot\phi\,\mathbf j_a = 2I\dot\phi\,\Omega\left(\mathbf k_a\times\mathbf j_a\right) = -2I\dot\phi\,\Omega\,\mathbf i_a \quad &\text{(Eq. 3.8: the components are constant in $S_a$; $\mathbf k_a\times\mathbf j_a = -\mathbf i_a$)} \\
> -k\theta_s\,\mathbf i_b &= -2I\dot\phi\,\Omega\,\mathbf i_a \;\Rightarrow\; \theta_s = \frac{2I\dot\phi\,\Omega}{k} \quad &\text{(the only torque about $\mathbf i_b$ at rest is the spring)}
> \end{aligned}$$
>
> $$\boxed{\theta_s = \frac{2I\dot\phi\,\Omega}{k}\ \text{by both routes}}$$
>
> **Units:** rad
> **Meaning:** to turn the spin angular momentum with the aircraft, the disk needs a torque along minus $\mathbf i_a$; the spring gives it only when $\theta$ is positive (for positive spin and yaw rate), so the axle tilts towards $\mathbf k_a$, as found from the linearized equation.

* **No yaw rate.** With $\Omega$ zero the equation of $\theta$ is a free damped oscillator and $\theta$ returns to zero; the second equation leaves the rate of $\phi$ constant.
* **No spin.** With the spin integral $n_0$ zero, the forcing of the linearized equation vanishes: a disk that does not spin gives no reading, the instrument works through the gyroscopic term only.
* **Exact equation.** Before linearizing, the equation of $\theta$ also carries the term in the square of $\Omega$; by the ratio of part (f) it is smaller than the forcing by the product of $\theta$ and the ratio of $\Omega$ to the spin.
* **Dimensions.** Every term of the equation of $\theta$ is a torque (N m); the steady angle is dimensionless; the critical damping is a torque per angular rate.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Rate gyro in the steady state of part (f) (RB-32)", "intro": "Sample values: I = 1 kg m² (2I about the spin axle), k = 2000 N m/rad, spin φ̇ = 100 rad/s and a constant yaw rate Ω = 0.5 rad/s. The default is the steady state of part (f), θ = θ_s = 2Iφ̇Ω/k, with θ̇ = 0. The view is the aircraft frame, k_a up: the archetype uses 3-1-3 angles, with the precession about k_a (the yaw, rate Ω), the nutation about the line of nodes, which is the gimbal axis i_a = i_b (dashed, labelled i_1), and the spin about k3, which is the spin axle j_b of the statement. The axle j_b is reached with nutation θ − 90°, so that slider shows θ − 90°. The disk is drawn at G; Q is a point of its rim. The orange arrow is H_G of the disk (scaled by 0.003).", "params": {"sequence": "313", "shape": "disk", "R": 0.4, "psidot": 0.5, "thetadot": 0, "phidot": 100.0, "px": 0.4, "py": 0, "pz": 0, "extent": 1.0, "Id": 1.0, "kt": 2000.0, "Om": 0.5}, "defaults": {"psi": 0, "theta": -87.1352, "phi": 0}, "sliders": {"psi": {"label": "Yaw of the aircraft (as precession)"}, "theta": {"label": "θ − 90° (as nutation)", "step": 0.01}, "phi": {"label": "Spin φ of the disk"}}, "readouts": [{"label": "Gimbal angle θ = nutation + 90°", "expr": "deg(theta + pi/2)", "unit": "deg", "digits": 3}, {"label": "(b) ω_d0 · i_b = θ̇", "expr": "thetadot", "unit": "rad/s", "digits": 4}, {"label": "(b) ω_d0 · j_b = Ω sin θ + φ̇", "expr": "Om*sin(theta + pi/2) + phidot", "unit": "rad/s", "digits": 4}, {"label": "(b) ω_d0 · k_b = Ω cos θ", "expr": "Om*cos(theta + pi/2)", "unit": "rad/s", "digits": 4}, {"label": "H_G^d · i_b = I θ̇", "expr": "Id*thetadot", "unit": "kg m²/s", "digits": 4}, {"label": "(e) H_s = 2I (Ω sin θ + φ̇) = 2I n0", "expr": "2*Id*(Om*sin(theta + pi/2) + phidot)", "unit": "kg m²/s", "digits": 4}, {"label": "H_G^d · k_b = I Ω cos θ", "expr": "Id*Om*cos(theta + pi/2)", "unit": "kg m²/s", "digits": 4}, {"label": "(f) θ_s = 2I φ̇ Ω / k", "expr": "deg(2*Id*phidot*Om/kt)", "unit": "deg", "digits": 3}, {"label": "(f) Ω read from the angle, k θ / (2I φ̇)", "expr": "kt*(theta + pi/2)/(2*Id*phidot)", "unit": "rad/s", "digits": 4}, {"label": "(d) Exact θ̈ at rest at this θ, (2IΩφ̇ cos θ + IΩ² sin θ cos θ − kθ)/I", "expr": "(2*Id*Om*phidot*cos(theta + pi/2) + Id*Om^2*sin(theta + pi/2)*cos(theta + pi/2) - kt*(theta + pi/2))/Id", "unit": "rad/s²", "digits": 4}, {"label": "(g) λ_c = 2√(k I)", "expr": "2*sqrt(kt*Id)", "unit": "N m s", "digits": 4}, {"label": "(g) Double root −√(k/I)", "expr": "-sqrt(kt/Id)", "unit": "1/s", "digits": 4}], "vectors": [{"label": "H", "at": ["0", "0", "0"], "comp": ["Id*(wx + w3*sin(psi)*sin(theta))", "Id*(wy - w3*cos(psi)*sin(theta))", "Id*(wz + w3*cos(theta))"], "scale": 0.003, "cls": "m3-acc"}]}





