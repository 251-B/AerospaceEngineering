---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-42
title: "Problem RB-42: Gyro on inclined plane"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-42: Gyro on inclined plane"
heading_solution: "Problem RB-42: Gyro on inclined plane"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-42: Gyro on inclined plane

## Statement

A heavy, thin, homogeneous, hollow sphere $s$ of radius $R$ and mass $m$ contains a heavy, homogeneous disk $d$ of mass $2m$. The disk is supported by a massless axle that is rigidly connected to the sphere at two polar opposite points $A$ and $B$, so that the centers of mass of the sphere and disk coincide, $G_s \equiv G_d \equiv G$. The disk can spin freely about the axle. The sphere rolls without slipping over an inclined plane that forms a known, fixed angle $\gamma$ with the horizontal. We call $C$ the instantaneous contact point of the sphere with the plane, and we assume that the sphere cannot separate from the plane. We define the inertial reference frame $S_0$, the sphere-fixed reference frame $S_s$, and the disk-fixed reference frame $S_d$ (see figure). The attitude of $S_s$ with respect to $S_0$ is given by the 3-1-3 Euler angles $\psi$, $\theta$, $\phi$. The attitude of $S_d$ with respect to $S_s$ is given by angle $\beta$, knowing that when $\beta = 0$, $S_d$ coincides with $S_s$. The position of the contact point on the plane is described with coordinates $\xi$, $\eta$. The tensors of inertia of the sphere and the disk about $G$, expressed in the basis $B_s$ of $S_s$, are:

$$\overline{\overline{I}}{}^{\,s}_G = 2\,\dfrac{mR^2}{3}\begin{bmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 1 \end{bmatrix}_s ; \qquad \overline{\overline{I}}{}^{\,d}_G = \dfrac{mR^2}{6}\begin{bmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 2 \end{bmatrix}_s .$$

![[attachments/EM/T8-RB42-figure.png]]
*Figure: Hollow sphere s with the disk d on the axle AB, the inertial frame $S_0$ (O, $\mathbf{i}_0$, $\mathbf{j}_0$, $\mathbf{k}_0$), the frames $S_s$ and $S_d$ with $\mathbf{k}_s \equiv \mathbf{k}_d$, the contact point $C$ on the inclined plane with coordinates $\xi$ and $\eta$, the angle $\gamma$ and the gravity $\mathbf{g}$ Source: Problems.pdf, p. 71.*

* **(a)** Starting from the vector basis $B_0$ of $S_0$, write down the expressions for the change-of-basis associated to the Euler angles, which define the intermediate vector bases $(B_1, B_2)$ and the vector basis $B_s$ of $S_s$.
* **(b)** Give the general expressions for $\mathbf{r}_0^G$, $\boldsymbol{\omega}_{s0}$, and $\boldsymbol{\omega}_{ds}$ as a function of the coordinates of the problem and their derivatives.
* **(c)** Write down the equations of the rolling without slipping constraint between the sphere and the plane, in terms of the coordinates of the problem and their derivatives. Classify this constraint according to [integrable / non-integrable], [stationary / non-stationary].
* **(d)** Draw an exploded view diagram of the disk, the sphere (including the axle as part of it), and the plane, and correctly represent all reactions on each body.
* **(e)** Express all forces and torques on the sphere mathematically, using the unit vectors you have defined before and introducing new unknowns as needed. Reduce this system of forces and torques to a resultant force and a resultant torque at $G$.
* **(f)** Write down the total angular momentum about $G$ and the total kinetic energy of the system, as seen from $S_0$.
* **(g)** Find two first integrals of motion.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** two rigid bodies. The sphere $s$, thin, hollow and homogeneous, of mass $m$, radius $R$ and centre $G$, with a massless axle $AB$ fixed to it along a diameter; and the disk $d$, homogeneous, of mass $2m$, centred at $G$ on the axle, free to spin about it (ideal bearing). The sphere rolls without slipping on a fixed plane inclined by $\gamma$ and never leaves it; $C$ is the contact point.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$, with $O$ on the plane, $\mathbf i_0$ and $\mathbf j_0$ in the plane and $\mathbf k_0$ normal to it, away from it. The plane is at rest, so $S_0$ is inertial.
* **Slope, read from the figure:** the arc of $\gamma$ is drawn between the horizontal ground line and the edge of the plane through $O$ along $\mathbf i_0$, which descends from $O$ to the ground. So $\mathbf i_0$ points down the line of greatest slope and $\mathbf j_0$ is horizontal. With the other reading ($\mathbf j_0$ along the slope) the gravity term below would move from $\xi$ to $\eta$, and nothing else would change.
* **Sphere frame:** $S_s\{G; \mathcal B_s\}$, attached to the sphere, with $\mathbf k_s$ along the axle from $A$ to $B$. Its attitude is given by the 3-1-3 Euler angles: $\psi$ about $\mathbf k_0$ gives $\mathcal B_1$, $\theta$ about $\mathbf i_1$ (the line of nodes) gives $\mathcal B_2$, $\phi$ about $\mathbf k_2$ (equal to $\mathbf k_s$) gives $\mathcal B_s$.
* **Disk frame:** $S_d\{G; \mathcal B_d\}$, attached to the disk, turned by $\beta$ about $\mathbf k_s$ (equal to $\mathbf k_d$) from $\mathcal B_s$.
* **Contact point:** $\mathbf r_0^C$ is $\xi\,\mathbf i_0$ plus $\eta\,\mathbf j_0$ (the dashed lines of the figure, parallel to $\mathbf i_0$ and $\mathbf j_0$).
* **Coordinates and degrees of freedom:** the two bodies have twelve coordinates; the disk shares the centre of the sphere and turns only about the axle (five equations), and contact with the plane fixes the height of $G$ (one equation, Notes.pdf, Eq. 13.1). Six coordinates remain: $\xi$, $\eta$, $\psi$, $\theta$, $\phi$, $\beta$. Rolling without slip adds two conditions on the rates that cannot be integrated (part (c)), so the system keeps six coordinates and has four degrees of freedom (independent velocities), as in Notes.pdf, Sec. 14.1.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass and radius of the sphere | $m$, $R$ | kg, m |
| Mass of the disk | $2m$ | kg |
| Tensor of the sphere at $G$, in $\mathcal B_s$ | $\tfrac23 mR^2\,\mathrm{diag}(1, 1, 1)$ | kg m$^2$ |
| Tensor of the disk at $G$, in $\mathcal B_s$ | $\tfrac16 mR^2\,\mathrm{diag}(1, 1, 2)$ | kg m$^2$ |
| Slope angle | $\gamma$ | rad |
| Coordinates | $\xi$, $\eta$ (m); $\psi$, $\theta$, $\phi$, $\beta$ (rad) | m, rad |
| Gravity | $g$, vertical, downwards | m/s$^2$ |

![[attachments/EM-SOL/rb42-gravity.svg]]

> [!derivation] Gravity in the basis of the plane
> **Law:** components of a vector in a rotated basis; right triangle of the slope
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 12.34; Problems.pdf, p. 71
>
> Vertical section through the line of greatest slope, with $\mathbf j_0$ horizontal. Write $\mathbf e_h$ for the horizontal unit vector along the horizontal projection of $\mathbf i_0$ (drawn to the right) and $\mathbf e_v$ for the upward vertical (drawn up); the product of $\mathbf k_0$ and $\mathbf i_0$ is $\mathbf j_0$, and with $\mathbf i_0$ to the right and $\mathbf k_0$ up it points into the paper (⊗). $\mathbf i_0$ descends by $\gamma$: adjacent leg along $\mathbf e_h$ (cosine), opposite leg along minus $\mathbf e_v$ (sine). $\mathbf k_0$, normal to the plane, leans by $\gamma$ towards the downhill side: adjacent leg along $\mathbf e_v$ (cosine), opposite leg along $\mathbf e_h$ (sine).
>
> $$\begin{aligned}
> \mathbf i_0 &= \cos\gamma\,\mathbf e_h - \sin\gamma\,\mathbf e_v, \qquad \mathbf k_0 = \sin\gamma\,\mathbf e_h + \cos\gamma\,\mathbf e_v \quad &\text{(legs of the two triangles)} \\
> \mathbf i_0\cdot\mathbf k_0 &= \cos\gamma\sin\gamma - \sin\gamma\cos\gamma = 0 \quad &\text{(orthogonal, as they must be)} \\
> \mathbf e_v &= -\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf k_0 \quad &\text{(transpose of the rotation)} \\
> \mathbf g &= -g\,\mathbf e_v \quad &\text{(gravity points down)}
> \end{aligned}$$
>
> $$\boxed{\mathbf g = g\sin\gamma\,\mathbf i_0 - g\cos\gamma\,\mathbf k_0}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the component in the plane points down the slope, along plus $\mathbf i_0$, with the sine of $\gamma$; the horizontal $\mathbf j_0$ carries none; the normal component presses the sphere on the plane.

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb42-rot-psi.svg]]

> [!derivation] Part (a): precession, rotation by psi about k0
> **Law:** simple rotation about the third axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View from above the plane with $\mathbf k_0$ out of the paper (⊙), $\mathbf i_0$ to the right and $\mathbf j_0$ up: a positive $\psi$ turns counterclockwise. Triangle of $\mathbf i_1$: hypotenuse 1, adjacent leg along $\mathbf i_0$ (cosine of $\psi$), opposite leg along $\mathbf j_0$ (sine). Triangle of $\mathbf j_1$: adjacent leg along $\mathbf j_0$ (cosine), opposite leg along minus $\mathbf i_0$ (sine), because the counterclockwise turn carries the tip of $\mathbf j_0$ to the left.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0, \qquad \mathbf k_1 = \mathbf k_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi & 0 \cr \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0, \qquad \mathbf k_1 = \mathbf k_0}$$
>
> **Units:** dimensionless
> **Meaning:** $\mathbf i_1$ is the line of nodes, the trace in the inclined plane (the intersection of the plane of $\mathbf i_0$, $\mathbf j_0$ with the plane normal to the axle) about which the axle is then tilted; only $\mathbf j_0$ is horizontal.

![[attachments/EM-SOL/rb42-rot-theta.svg]]

> [!derivation] Part (a): nutation, rotation by theta about i1
> **Law:** simple rotation about the first axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.17; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View along the line of nodes with $\mathbf i_1$ out of the paper (⊙), $\mathbf j_1$ to the right and $\mathbf k_1$ up; this is right-handed because the product of $\mathbf j_1$ and $\mathbf k_1$ is $\mathbf i_1$. A positive $\theta$ turns counterclockwise. Triangle of $\mathbf j_2$: adjacent leg along $\mathbf j_1$ (cosine of $\theta$), opposite leg along $\mathbf k_1$ (sine). Triangle of $\mathbf k_2$: adjacent leg along $\mathbf k_1$ (cosine), opposite leg along minus $\mathbf j_1$ (sine), because the counterclockwise turn carries the tip of $\mathbf k_1$ to the left.
>
> $$\begin{aligned}
> \mathbf i_2 &= \mathbf i_1, \qquad \mathbf j_2 = \cos\theta\,\mathbf j_1 + \sin\theta\,\mathbf k_1, \qquad \mathbf k_2 = -\sin\theta\,\mathbf j_1 + \cos\theta\,\mathbf k_1 \quad &\text{(legs of the two triangles)} \\
> [{}_1R_2] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\theta & -\sin\theta \cr 0 & \sin\theta & \cos\theta \end{bmatrix} \quad &\text{(columns: $\mathbf i_2$, $\mathbf j_2$, $\mathbf k_2$ in $\mathcal B_1$)} \\
> \det[{}_1R_2] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the first row)} \\
> [{}_1R_2][{}_1R_2]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta \cr 0 & \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf k_1 &= \sin\theta\,\mathbf j_2 + \cos\theta\,\mathbf k_2 \quad &\text{(third row: the inverse is the transpose)}
> \end{aligned}$$
>
> $$\boxed{\mathbf j_2 = \cos\theta\,\mathbf j_1 + \sin\theta\,\mathbf k_1, \qquad \mathbf k_2 = -\sin\theta\,\mathbf j_1 + \cos\theta\,\mathbf k_1, \qquad \mathbf k_0 = \mathbf k_1 = \sin\theta\,\mathbf j_2 + \cos\theta\,\mathbf k_2}$$
>
> **Units:** dimensionless
> **Meaning:** $\theta$ is the angle between the axle $\mathbf k_2$ and the normal $\mathbf k_0$ of the plane.

![[attachments/EM-SOL/rb42-rot-phi.svg]]

> [!derivation] Part (a): spin of the sphere, rotation by phi about k2, and the full matrix
> **Law:** simple rotation about the third axis; product of rotation matrices
> **Source:** Notes.pdf, Eq. 9.18; Notes.pdf, Eq. 9.19; [Lecture 7, Slide 12]
>
> View with $\mathbf k_2$ out of the paper (⊙), $\mathbf i_2$ to the right and $\mathbf j_2$ up; a positive $\phi$ turns counterclockwise. Triangle of $\mathbf i_s$: adjacent leg along $\mathbf i_2$ (cosine of $\phi$), opposite leg along $\mathbf j_2$ (sine). Triangle of $\mathbf j_s$: adjacent leg along $\mathbf j_2$ (cosine), opposite leg along minus $\mathbf i_2$ (sine): the counterclockwise turn carries the tip of $\mathbf j_2$ to the left, towards minus $\mathbf i_2$.
>
> $$\begin{aligned}
> \mathbf i_s &= \cos\phi\,\mathbf i_2 + \sin\phi\,\mathbf j_2, \qquad \mathbf j_s = -\sin\phi\,\mathbf i_2 + \cos\phi\,\mathbf j_2, \qquad \mathbf k_s = \mathbf k_2 \quad &\text{(legs of the two triangles)} \\
> [{}_2R_s] &= \begin{bmatrix} \cos\phi & -\sin\phi & 0 \cr \sin\phi & \cos\phi & 0 \cr 0 & 0 & 1 \end{bmatrix}, \qquad \det[{}_2R_s] = \cos^2\phi + \sin^2\phi = 1 \quad &\text{(columns in $\mathcal B_2$; expand along the third row)} \\
> [{}_2R_s][{}_2R_s]^T &= \begin{bmatrix} \cos^2\phi + \sin^2\phi & \cos\phi\sin\phi - \sin\phi\cos\phi & 0 \cr \sin\phi\cos\phi - \cos\phi\sin\phi & \sin^2\phi + \cos^2\phi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf i_2 &= \cos\phi\,\mathbf i_s - \sin\phi\,\mathbf j_s, \qquad \mathbf j_2 = \sin\phi\,\mathbf i_s + \cos\phi\,\mathbf j_s \quad &\text{(rows: the inverse is the transpose)} \\
> [{}_0R_1][{}_1R_2] &= \begin{bmatrix} \cos\psi & -\sin\psi\cos\theta & \sin\psi\sin\theta \cr \sin\psi & \cos\psi\cos\theta & -\cos\psi\sin\theta \cr 0 & \sin\theta & \cos\theta \end{bmatrix} \quad &\text{(row of the first times column of the second)} \\
> [{}_0R_s] &= [{}_0R_1][{}_1R_2][{}_2R_s] = \begin{bmatrix} c_\psi c_\phi - s_\psi c_\theta s_\phi & -c_\psi s_\phi - s_\psi c_\theta c_\phi & s_\psi s_\theta \cr s_\psi c_\phi + c_\psi c_\theta s_\phi & -s_\psi s_\phi + c_\psi c_\theta c_\phi & -c_\psi s_\theta \cr s_\theta s_\phi & s_\theta c_\phi & c_\theta \end{bmatrix} \quad &\text{(Eq. 9.19; $c$ and $s$ for cosine and sine)} \\
> \det[{}_0R_s] &= 1\cdot 1\cdot 1 = 1, \qquad [{}_0R_s][{}_0R_s]^T = [U] \quad &\text{(product of the three checked factors)}
> \end{aligned}$$
>
> $$\boxed{\mathbf k_s = \sin\psi\sin\theta\,\mathbf i_0 - \cos\psi\sin\theta\,\mathbf j_0 + \cos\theta\,\mathbf k_0, \qquad \mathbf k_0 = \sin\theta\sin\phi\,\mathbf i_s + \sin\theta\cos\phi\,\mathbf j_s + \cos\theta\,\mathbf k_s}$$
>
> **Units:** dimensionless
> **Meaning:** the third column of $[{}_0R_s]$ is the axle in $\mathcal B_0$; its third row is the normal of the plane in $\mathcal B_s$, both used below.

![[attachments/EM-SOL/rb42-rot-beta.svg]]

> [!derivation] Part (a): disk basis, rotation by beta about ks
> **Law:** simple rotation about the third axis
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Sec. 9.2
>
> Same view as the spin, with $\mathbf k_s$ out of the paper (⊙), $\mathbf i_s$ to the right and $\mathbf j_s$ up; a positive $\beta$ turns counterclockwise, with the same triangles; as for $\phi$, the counterclockwise turn carries the tip of $\mathbf j_s$ to the left, which is the minus sign of the opposite leg of $\mathbf j_d$.
>
> $$\begin{aligned}
> \mathbf i_d &= \cos\beta\,\mathbf i_s + \sin\beta\,\mathbf j_s, \qquad \mathbf j_d = -\sin\beta\,\mathbf i_s + \cos\beta\,\mathbf j_s, \qquad \mathbf k_d = \mathbf k_s \quad &\text{(legs of the two triangles)} \\
> [{}_sR_d] &= \begin{bmatrix} \cos\beta & -\sin\beta & 0 \cr \sin\beta & \cos\beta & 0 \cr 0 & 0 & 1 \end{bmatrix}, \qquad \det[{}_sR_d] = \cos^2\beta + \sin^2\beta = 1 \quad &\text{(columns in $\mathcal B_s$; expand along the third row)} \\
> [{}_sR_d][{}_sR_d]^T &= \begin{bmatrix} \cos^2\beta + \sin^2\beta & \cos\beta\sin\beta - \sin\beta\cos\beta & 0 \cr \sin\beta\cos\beta - \cos\beta\sin\beta & \sin^2\beta + \cos^2\beta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_d = \cos\beta\,\mathbf i_s + \sin\beta\,\mathbf j_s, \qquad \mathbf j_d = -\sin\beta\,\mathbf i_s + \cos\beta\,\mathbf j_s, \qquad \mathbf k_d = \mathbf k_s}$$
>
> **Units:** dimensionless
> **Meaning:** the disk differs from the sphere frame only by its turn about the axle.

> [!derivation] Part (b): position of G and angular velocities
> **Law:** sum of segments; composition of angular velocities, each rate along its own axis
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Eq. 3.14; Notes.pdf, Eq. 2.6
>
> The normal of the plane at $C$ is $\mathbf k_0$, so $G$ is at $R$ from $C$ along it. The rates of $\psi$, $\theta$ and $\phi$ act along $\mathbf k_0$, $\mathbf i_1$ and $\mathbf k_s$; $\mathbf i_1$ and $\mathbf k_0$ are written in $\mathcal B_s$ with the previous boxes, and $\mathbf i_1$ and $\mathbf k_s$ in $\mathcal B_0$.
>
> $$\begin{aligned}
> \mathbf r_0^G &= \mathbf r_0^C + \overrightarrow{CG} = \xi\,\mathbf i_0 + \eta\,\mathbf j_0 + R\,\mathbf k_0, \qquad \mathbf v_0^G = \dot\xi\,\mathbf i_0 + \dot\eta\,\mathbf j_0 \quad &\text{(sum of segments; $R$ and $\mathcal B_0$ constant)} \\
> \boldsymbol\omega_{s0} &= \boldsymbol\omega_{s2} + \boldsymbol\omega_{21} + \boldsymbol\omega_{10} = \dot\phi\,\mathbf k_s + \dot\theta\,\mathbf i_1 + \dot\psi\,\mathbf k_0 \quad &\text{(composition, Eq. 9.21)} \\
> &= \dot\phi\,\mathbf k_s + \dot\theta\left(\cos\phi\,\mathbf i_s - \sin\phi\,\mathbf j_s\right) + \dot\psi\left(\sin\theta\sin\phi\,\mathbf i_s + \sin\theta\cos\phi\,\mathbf j_s + \cos\theta\,\mathbf k_s\right) \quad &\text{($\mathbf i_1 = \mathbf i_2$ and $\mathbf k_0$ in $\mathcal B_s$)} \\
> &= \dot\phi\left(\sin\psi\sin\theta\,\mathbf i_0 - \cos\psi\sin\theta\,\mathbf j_0 + \cos\theta\,\mathbf k_0\right) + \dot\theta\left(\cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0\right) + \dot\psi\,\mathbf k_0 \quad &\text{($\mathbf k_s$ and $\mathbf i_1$ in $\mathcal B_0$)} \\
> \boldsymbol\omega_{ds} &= \dot\beta\,\mathbf k_s, \qquad \boldsymbol\omega_{d0} = \boldsymbol\omega_{ds} + \boldsymbol\omega_{s0} \quad &\text{(turn about the axle; Eq. 9.21)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_0^G = \xi\,\mathbf i_0 + \eta\,\mathbf j_0 + R\,\mathbf k_0, \qquad \boldsymbol\omega_{ds} = \dot\beta\,\mathbf k_s \\ \boldsymbol\omega_{s0} = p\,\mathbf i_s + q\,\mathbf j_s + r\,\mathbf k_s, \quad p = \dot\psi\sin\theta\sin\phi + \dot\theta\cos\phi, \quad q = \dot\psi\sin\theta\cos\phi - \dot\theta\sin\phi, \quad r = \dot\psi\cos\theta + \dot\phi \\ \boldsymbol\omega_{s0} = \left(\dot\theta\cos\psi + \dot\phi\sin\psi\sin\theta\right)\mathbf i_0 + \left(\dot\theta\sin\psi - \dot\phi\cos\psi\sin\theta\right)\mathbf j_0 + \left(\dot\psi + \dot\phi\cos\theta\right)\mathbf k_0 \end{gathered}}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm{T^{-1}}]$ in every component
> **Meaning:** $p$, $q$, $r$ are the components of the angular velocity of the sphere in its own basis; $r$ is the spin about the axle. The components in $\mathcal B_0$ enter the rolling condition; the components in $\mathcal B_s$ enter the momenta, because the tensors are known in $\mathcal B_s$.

#### Part (c): rolling without slip

> [!derivation] Part (c): rolling condition at C
> **Law:** velocity field of the sphere; rolling without slipping on a plane at rest; vector product by its determinant
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2
>
> Write $\omega_1$, $\omega_2$, $\omega_3$ for the components of the angular velocity of the sphere in $\mathcal B_0$ (last line of part (b)). The sphere point at $C$ is at minus $R\,\mathbf k_0$ from $G$.
>
> $$\begin{aligned}
> \boldsymbol\omega_{s0}\times\overrightarrow{GC} &= \begin{vmatrix} \mathbf i_0 & \mathbf j_0 & \mathbf k_0 \cr \omega_1 & \omega_2 & \omega_3 \cr 0 & 0 & -R \end{vmatrix} = -R\omega_2\,\mathbf i_0 + R\omega_1\,\mathbf j_0 \quad &\text{(expand along the first row)} \\
> \mathbf v_0^{C(s)} &= \mathbf v_0^G + \boldsymbol\omega_{s0}\times\overrightarrow{GC} = \left(\dot\xi - R\omega_2\right)\mathbf i_0 + \left(\dot\eta + R\omega_1\right)\mathbf j_0 \quad &\text{(Eq. 9.3; the component along $\mathbf k_0$ is zero: contact kept)} \\
> \mathbf v_0^{C(s)} &= \mathbf 0 \quad &\text{(no slip on the plane at rest, Eq. 13.5)}
> \end{aligned}$$
>
> $$\boxed{\dot\xi = R\left(\dot\theta\sin\psi - \dot\phi\cos\psi\sin\theta\right), \qquad \dot\eta = -R\left(\dot\theta\cos\psi + \dot\phi\sin\psi\sin\theta\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ in every term
> **Meaning:** two scalar relations among the rates. The plane is at rest and the relations hold with no explicit time: the constraint is **stationary**. It is **non-integrable**, as shown in the next box.

> [!derivation] Part (c): why the rolling constraint is non-integrable
> **Law:** a constraint is integrable when it is the time derivative of relations among the coordinates; composition of finite rotations
> **Source:** Notes.pdf, Sec. 13.2; Notes.pdf, Sec. 14.1
>
> The formal test (the Frobenius condition, or the set of configurations reachable from one point) is an **extension**. A direct sign of non-integrability: roll the sphere round a square path of side $L$ with no turn about $\mathbf k_0$, and follow the material point that starts at the top, along $\mathbf k_0$ from $G$. Rolling by $L$ along plus $\mathbf i_0$ needs, by the box above, a rotation about plus $\mathbf j_0$ by $L/R$; along plus $\mathbf j_0$, about minus $\mathbf i_0$; then the opposite ones. Take $L$ equal to $\pi R/2$, so each turn is a right angle.
>
> $$\begin{aligned}
> \mathbf k_0 &\mapsto \mathbf i_0 \quad &\text{(quarter turn about $\mathbf j_0$; $\mathbf j_0\times\mathbf k_0 = \mathbf i_0$)} \\
> \mathbf i_0 &\mapsto \mathbf i_0 \quad &\text{(quarter turn about $-\mathbf i_0$: the point is on the axis)} \\
> \mathbf i_0 &\mapsto \mathbf k_0 \quad &\text{(quarter turn about $-\mathbf j_0$; $-\mathbf j_0\times\mathbf i_0 = \mathbf k_0$)} \\
> \mathbf k_0 &\mapsto -\mathbf j_0 \quad &\text{(quarter turn about $\mathbf i_0$; $\mathbf i_0\times\mathbf k_0 = -\mathbf j_0$)}
> \end{aligned}$$
>
> $$\boxed{\text{non-integrable: } C \text{ returns to its start, the top point ends along } -\mathbf j_0}$$
>
> **Units:** dimensionless (directions)
> **Meaning:** the attitude is not a function of $\xi$ and $\eta$ along the motion. That alone rules out three relations; to rule out two, pivot the sphere about the vertical $\mathbf k_0$ with the contact point at rest (this keeps the velocity of $C$ equal to zero) and note that the loop changes the vertical component of a material direction, which a pivot cannot. So the attitudes reachable with the contact point at a fixed place form a set of at least two dimensions, while two relations among $\xi$, $\eta$, $\psi$, $\theta$, $\phi$ would leave only one. That is why the six coordinates must be kept with four independent velocities.

### Center of Mass and Inertia Tensor

> [!derivation] Inertia tensors of the hollow sphere and of the disk
> **Law:** moments and products of inertia as surface integrals (sphere: jacobian $R^2\sin\vartheta$; disk: jacobian $\rho$); symmetry
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.13; Notes.pdf, Eq. 10.15; [Lecture 8, Slide 16]
>
> The statement gives both tensors; the integrals check them. Sphere: surface density $\sigma_s$, polar angle $\vartheta$ from $\mathbf k_s$, squared distance to the axle $R^2\sin^2\vartheta$. Disk: thin, of radius $a$ (not given), surface density $\sigma_d$, polar coordinates $(\rho, \chi)$ in its plane with $\chi$ from $\mathbf i_s$, squared distances $\rho^2$ to the axle and $\rho^2\sin^2\chi$ to the diameter along $\mathbf i_s$. Both centres of mass are at $G$ and the products of inertia vanish, by the symmetries of each body.
>
> $$\begin{aligned}
> m &= \sigma_s\int_0^{2\pi}\!\!\int_0^{\pi}R^2\sin\vartheta\,d\vartheta\,d\chi = \sigma_s R^2\left[\chi\right]_0^{2\pi}\left[-\cos\vartheta\right]_0^{\pi} = 4\pi\sigma_s R^2 \quad &\text{(antiderivatives; Barrow's rule)} \\
> I^s &= \sigma_s\int_0^{2\pi}\!\!\int_0^{\pi}R^2\sin^2\vartheta\,R^2\sin\vartheta\,d\vartheta\,d\chi = \sigma_s R^4\cdot 2\pi\left[-\cos\vartheta + \frac{\cos^3\vartheta}{3}\right]_0^{\pi} = \sigma_s R^4\cdot 2\pi\cdot\frac43 = \frac23 mR^2 \quad &\text{(Barrow's rule: $\tfrac23 + \tfrac23$)} \\
> 2m &= \sigma_d\int_0^{2\pi}\!\!\int_0^{a}\rho\,d\rho\,d\chi = \sigma_d\cdot 2\pi\left[\frac{\rho^2}{2}\right]_0^{a} = \pi\sigma_d a^2 \quad &\text{(Barrow's rule)} \\
> I_3^d &= \sigma_d\int_0^{2\pi}\!\!\int_0^{a}\rho^2\,\rho\,d\rho\,d\chi = \sigma_d\cdot 2\pi\left[\frac{\rho^4}{4}\right]_0^{a} = \frac{\pi\sigma_d a^4}{2} = m a^2 \quad &\text{(axle: squared distance $\rho^2$)} \\
> I_1^d &= \sigma_d\int_0^{2\pi}\sin^2\chi\,d\chi\int_0^{a}\rho^3\,d\rho = \sigma_d\left[\frac{\chi}{2} - \frac{\sin 2\chi}{4}\right]_0^{2\pi}\frac{a^4}{4} = \frac{\pi\sigma_d a^4}{4} = \frac{m a^2}{2} = I_2^d \quad &\text{(diameters; Barrow's rule)} \\
> m a^2 &= \frac{mR^2}{3} \;\Rightarrow\; a = \frac{R}{\sqrt3} \quad &\text{(compare with the statement)} \\
> [{}_sR_d]\,\mathrm{diag}\left(1, 1, 2\right)[{}_sR_d]^T &= \mathrm{diag}\left(\cos^2\beta + \sin^2\beta,\ \sin^2\beta + \cos^2\beta,\ 2\right) \quad &\text{(the off-diagonal terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}{}^{\,s}_G = \frac23 mR^2\,[U], \qquad \bar{\bar I}{}^{\,d}_G = \frac{mR^2}{6}\begin{bmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 2 \end{bmatrix} \ \text{in } \mathcal B_s \text{ and in } \mathcal B_d}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the tensors of the statement, with the ratio 2 between the axial and the transverse moment of a thin disk; they imply a disk of radius $R$ over the square root of 3. Since the disk tensor is the same in $\mathcal B_s$ and in $\mathcal B_d$, it is constant in $\mathcal B_s$, which does not spin with the disk.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Part (f): total angular momentum about G
> **Law:** angular momentum of each body about its centre of mass; sum over the bodies
> **Source:** Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 13.12; [Lecture 9, Slide 5]
>
> Both centres of mass are at $G$, so each body contributes its tensor at $G$ times its angular velocity, and the sum is the angular momentum of the system about its centre of mass. The angular velocity of the disk has the components $p$, $q$ and $r$ plus the rate of $\beta$ in $\mathcal B_s$.
>
> $$\begin{aligned}
> \mathbf H_{G}^s &= \frac23 mR^2\left(p\,\mathbf i_s + q\,\mathbf j_s + r\,\mathbf k_s\right) \quad &\text{(Eq. 11.12)} \\
> \mathbf H_{G}^d &= \frac{mR^2}{6}\left(p\,\mathbf i_s + q\,\mathbf j_s + 2\left(r + \dot\beta\right)\mathbf k_s\right) \quad &\text{(Eq. 11.12; tensor in $\mathcal B_s$)} \\
> \mathbf H_{G} &= \mathbf H_{G}^s + \mathbf H_{G}^d = mR^2\left(\frac23 + \frac16\right)\left(p\,\mathbf i_s + q\,\mathbf j_s\right) + mR^2\left(\frac23 r + \frac13 r + \frac13\dot\beta\right)\mathbf k_s \quad &\text{(sum, component by component)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G} = mR^2\left[\frac56\left(\dot\psi\sin\theta\sin\phi + \dot\theta\cos\phi\right)\mathbf i_s + \frac56\left(\dot\psi\sin\theta\cos\phi - \dot\theta\sin\phi\right)\mathbf j_s + \left(\dot\psi\cos\theta + \dot\phi + \frac13\dot\beta\right)\mathbf k_s\right]}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-1}}]$
> **Meaning:** the transverse part sees the sphere and the disk together (five sixths of $mR^2$); along the axle the disk adds its own spin. With the disk locked to the sphere the system would be a single body with axial moment $mR^2$.

> [!derivation] Part (f): total kinetic energy
> **Law:** Koenig's theorem for each body, both centred at $G$
> **Source:** Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 11.37; [Lecture 9, Slide 9]
>
> The translational part uses the velocity of $G$ of part (b), whose square is the sum of the squares of the rates of $\xi$ and $\eta$; with the rolling condition the cross terms cancel ($\cos^2\psi + \sin^2\psi = 1$).
>
> $$\begin{aligned}
> T &= \frac12\left(m + 2m\right)\left(\dot\xi^2 + \dot\eta^2\right) + \frac12\cdot\frac23 mR^2\left(p^2 + q^2 + r^2\right) + \frac12\cdot\frac{mR^2}{6}\left(p^2 + q^2 + 2\left(r + \dot\beta\right)^2\right) \quad &\text{(Eq. 11.31 for each body)} \\
> p^2 + q^2 &= \dot\psi^2\sin^2\theta\left(\sin^2\phi + \cos^2\phi\right) + \dot\theta^2\left(\cos^2\phi + \sin^2\phi\right) + 2\dot\psi\dot\theta\sin\theta\left(\sin\phi\cos\phi - \cos\phi\sin\phi\right) = \dot\psi^2\sin^2\theta + \dot\theta^2 \quad &\text{(squares of part (b))} \\
> \dot\xi^2 + \dot\eta^2 &= R^2\left(\dot\theta^2 + \dot\phi^2\sin^2\theta\right) \quad &\text{(squares of part (c); cross terms cancel)}
> \end{aligned}$$
>
> $$\boxed{T = \frac32 m\left(\dot\xi^2 + \dot\eta^2\right) + mR^2\left[\frac{5}{12}\left(\dot\psi^2\sin^2\theta + \dot\theta^2\right) + \frac13\left(\dot\psi\cos\theta + \dot\phi\right)^2 + \frac16\left(\dot\psi\cos\theta + \dot\phi + \dot\beta\right)^2\right], \qquad \dot\xi^2 + \dot\eta^2 = R^2\left(\dot\theta^2 + \dot\phi^2\sin^2\theta\right)}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-2}}]$, J in every term
> **Meaning:** five twelfths come from one third (sphere) plus one twelfth (disk) for the transverse rotation; the axial rotation of the sphere and the spin of the disk enter separately.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb42-exploded.svg]]

#### Part (d): exploded view and reactions

The exploded view separates the disk, the sphere with its axle, and the plane. The plane acts on the sphere at $C$ with a force of three unknown components (normal and friction; bilateral, since the sphere cannot leave the plane) and no torque (point contact). The axle acts on the disk through the ideal bearing at $G$: a force of three components (it keeps the centre of the disk at $G$) and a torque normal to the axle, with no component along $\mathbf k_s$ because the disk spins freely; the disk acts on the axle, and so on the sphere, with the opposite force and torque (third law of Newton). The plane is held by its supports, which are not needed.

| Load | Body | Point | Expression | Kind |
| :--- | :--- | :--- | :--- | :--- |
| Weight of the sphere | $s$ | $G$ | $m\,\mathbf g = mg(\sin\gamma\,\mathbf i_0 - \cos\gamma\,\mathbf k_0)$ | applied |
| Plane on the sphere | $s$ | $C$ | $\mathbf R_C = F_1\,\mathbf i_0 + F_2\,\mathbf j_0 + N\,\mathbf k_0$ | constraint (pair) |
| Sphere on the plane | plane | $C$ | $-\mathbf R_C$ | constraint (pair) |
| Axle on the disk | $d$ | $G$ | $\mathbf R_d = X_d\,\mathbf i_s + Y_d\,\mathbf j_s + Z_d\,\mathbf k_s$ and torque $\mathbf M_d = M_1\,\mathbf i_s + M_2\,\mathbf j_s$ | constraint (pair) |
| Disk on the axle (sphere) | $s$ | $G$ | $-\mathbf R_d$ and torque $-\mathbf M_d$ | constraint (pair) |
| Weight of the disk | $d$ | $G$ | $2m\,\mathbf g$ | applied |

> [!derivation] Part (e): forces and torques on the sphere reduced at G
> **Law:** sum of forces; moment of a force about a point; vector product by its determinant
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 13.9
>
> The weight and the bearing force $-\mathbf R_d$ act at $G$ and have no moment about it; the arm of the contact force is $\overrightarrow{GC}$, minus $R\,\mathbf k_0$; the bearing torque $-\mathbf M_d$ adds as it is.
>
> $$\begin{aligned}
> \mathbf F^s &= mg\left(\sin\gamma\,\mathbf i_0 - \cos\gamma\,\mathbf k_0\right) + F_1\,\mathbf i_0 + F_2\,\mathbf j_0 + N\,\mathbf k_0 - \mathbf R_d \quad &\text{(sum of the forces)} \\
> \overrightarrow{GC}\times\mathbf R_C &= \begin{vmatrix} \mathbf i_0 & \mathbf j_0 & \mathbf k_0 \cr 0 & 0 & -R \cr F_1 & F_2 & N \end{vmatrix} = \mathbf i_0\left(0 + R F_2\right) - \mathbf j_0\left(0 + R F_1\right) + \mathbf k_0\left(0 - 0\right) \quad &\text{(expand along the first row)} \\
> \mathbf M_G^s &= R F_2\,\mathbf i_0 - R F_1\,\mathbf j_0 - M_1\,\mathbf i_s - M_2\,\mathbf j_s \quad &\text{(Eq. 12.14 with the torque of the bearing)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F^s = \left(mg\sin\gamma + F_1\right)\mathbf i_0 + F_2\,\mathbf j_0 + \left(N - mg\cos\gamma\right)\mathbf k_0 - X_d\,\mathbf i_s - Y_d\,\mathbf j_s - Z_d\,\mathbf k_s, \qquad \mathbf M_G^s = R F_2\,\mathbf i_0 - R F_1\,\mathbf j_0 - M_1\,\mathbf i_s - M_2\,\mathbf j_s}$$
>
> **Units:** N; N m
> **Meaning:** eight unknowns ($F_1$, $F_2$, $N$, $X_d$, $Y_d$, $Z_d$, $M_1$, $M_2$) enter the equations of the sphere. Among the forces, only the friction at $C$ has a moment about $G$, and that moment has no component along $\mathbf k_0$ (the third entry of the determinant is zero); part (g) uses this.

#### Part (g): first integrals

> [!derivation] Part (g): moment equation of the disk and its spin integral
> **Law:** moment equation about the centre of mass; derivative in $S_0$ of a vector known in $\mathcal B_s$ (gyroscopic term)
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.20; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 13.10
>
> On the disk act its weight and $\mathbf R_d$, both at $G$, and the torque $\mathbf M_d$; the pole $G$ is its centre of mass, so the pole term vanishes. The components of $\mathbf H_G^d$ are taken in $\mathcal B_s$, where the tensor of the disk is constant, and the frame $S_s$ turns with $\boldsymbol\omega_{s0}$.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_G^d}{dt}\right|_0 &= \left.\frac{d\mathbf H_G^d}{dt}\right|_s + \boldsymbol\omega_{s0}\times\mathbf H_G^d \quad &\text{(Eq. 3.8 with the frame $S_s$)} \\
> \left.\frac{d\mathbf H_G^d}{dt}\right|_s &= \frac{mR^2}{6}\left(\dot p\,\mathbf i_s + \dot q\,\mathbf j_s + 2\left(\dot r + \ddot\beta\right)\mathbf k_s\right) \quad &\text{(derivatives of the components)} \\
> \boldsymbol\omega_{s0}\times\mathbf H_G^d &= \frac{mR^2}{6}\begin{vmatrix} \mathbf i_s & \mathbf j_s & \mathbf k_s \cr p & q & r \cr p & q & 2\left(r + \dot\beta\right) \end{vmatrix} = \frac{mR^2}{6}\left[q\left(2r + 2\dot\beta - r\right)\mathbf i_s - p\left(2r + 2\dot\beta - r\right)\mathbf j_s + \left(pq - qp\right)\mathbf k_s\right] \quad &\text{(expand along the first row)} \\
> \left.\frac{d\mathbf H_G^d}{dt}\right|_0 &= \mathbf M_d = M_1\,\mathbf i_s + M_2\,\mathbf j_s \quad &\text{(Eq. 12.13 for the disk at $G$)} \\
> \frac{mR^2}{3}\left(\dot r + \ddot\beta\right) + 0 &= 0 \quad &\text{(component along $\mathbf k_s$)} \\
> \left[r + \dot\beta\right]_0^t &= 0 \;\Rightarrow\; r + \dot\beta = \left(r + \dot\beta\right)\big|_{t = 0} \quad &\text{(integrate from 0 to $t$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\dot\psi\cos\theta + \dot\phi + \dot\beta = n_0 \ \ (\text{constant}), \qquad M_1 = \frac{mR^2}{6}\left(\dot p + q\left(r + 2\dot\beta\right)\right), \qquad M_2 = \frac{mR^2}{6}\left(\dot q - p\left(r + 2\dot\beta\right)\right)}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ for the integral; N m for the torques
> **Meaning:** the spin of the disk about the axle, measured in $S_0$ (the dot product of its angular velocity with $\mathbf k_s$), keeps its initial value although the axle turns, for two reasons: the moment about the axle is zero (free bearing, forces through $G$) and the gyroscopic term has no component along the axle, because the two transverse moments of the disk are equal. The transverse components give the torque that the axle must apply to turn the spinning disk.

> [!derivation] Part (g): power of the forces and the energy integral
> **Law:** power of the forces on each body; equal velocities at a rolling contact and at the bearing; potential of the weight; energy theorem
> **Source:** Notes.pdf, Eq. 12.29; Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34
>
> $$\begin{aligned}
> \dot W^{C} &= \mathbf R_C\cdot\mathbf v_0^{C(s)} = \mathbf R_C\cdot\mathbf 0 = 0 \quad &\text{(no slip on the plane at rest)} \\
> \dot W^{\mathrm{bearing}} &= \mathbf R_d\cdot\mathbf v_0^G + \mathbf M_d\cdot\boldsymbol\omega_{d0} - \mathbf R_d\cdot\mathbf v_0^G - \mathbf M_d\cdot\boldsymbol\omega_{s0} = \mathbf M_d\cdot\dot\beta\,\mathbf k_s = 0 \quad &\text{(Eq. 12.29 on both bodies at $G$; torque normal to $\mathbf k_s$)} \\
> \dot W^{g} &= 3m\,\mathbf g\cdot\mathbf v_0^G = 3mg\sin\gamma\,\dot\xi = -\frac{d}{dt}\left(-3mg\sin\gamma\,\xi\right) \quad &\text{(Eq. 12.34; both weights at $G$; chain rule)} \\
> \frac{d}{dt}\left(T + V\right) &= \dot W^{C} + \dot W^{\mathrm{bearing}} = 0, \qquad V = -3mg\sin\gamma\,\xi \quad &\text{(Eq. 12.30; constant term of $V$ dropped)} \\
> \left[T + V\right]_0^t &= 0 \;\Rightarrow\; T + V = \left(T + V\right)\big|_{t = 0} \equiv E \quad &\text{(integrate from 0 to $t$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\frac32 mR^2\left(\dot\theta^2 + \dot\phi^2\sin^2\theta\right) + mR^2\left[\frac{5}{12}\left(\dot\psi^2\sin^2\theta + \dot\theta^2\right) + \frac13\left(\dot\psi\cos\theta + \dot\phi\right)^2 + \frac16\left(\dot\psi\cos\theta + \dot\phi + \dot\beta\right)^2\right] - 3mg\sin\gamma\,\xi = E}$$
>
> **Units:** J in every term
> **Meaning:** no reaction does work: the contact point of the sphere is at rest, the bearing force acts on points with the same velocity, and the bearing torque is normal to the relative rotation. As $\xi$ grows (the sphere goes down the slope) the potential term falls and the kinetic energy grows.

> [!derivation] Part (g): a further first integral, the angular momentum about G along the normal of the plane
> **Law:** moment equation of the system about its centre of mass; internal pairs cancel; projection on a fixed direction
> **Source:** Notes.pdf, Eq. 13.12; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 11.12
>
> On the whole system the bearing force and torque are internal pairs and cancel; the weights act at $G$; only the contact force has a moment about $G$, given in part (e). The direction $\mathbf k_0$ is fixed in $S_0$, so no gyroscopic term appears when the equation is projected on it. The normal $\mathbf k_0$ in $\mathcal B_s$ is the third row of $[{}_0R_s]$.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_G}{dt}\right|_0 &= \overrightarrow{GC}\times\mathbf R_C = R F_2\,\mathbf i_0 - R F_1\,\mathbf j_0 \quad &\text{(Eq. 13.12 at $G$)} \\
> \frac{d}{dt}\left(\mathbf H_G\cdot\mathbf k_0\right) &= \left.\frac{d\mathbf H_G}{dt}\right|_0\cdot\mathbf k_0 + \mathbf H_G\cdot\mathbf 0 = 0 \quad &\text{(product rule; $\mathbf k_0$ fixed)} \\
> \mathbf H_G\cdot\mathbf k_0 &= mR^2\left[\frac56\sin\theta\left(p\sin\phi + q\cos\phi\right) + \left(r + \frac13\dot\beta\right)\cos\theta\right] \quad &\text{(part (f) dotted with the third row)} \\
> p\sin\phi + q\cos\phi &= \dot\psi\sin\theta\left(\sin^2\phi + \cos^2\phi\right) + \dot\theta\left(\cos\phi\sin\phi - \sin\phi\cos\phi\right) = \dot\psi\sin\theta \quad &\text{(part (b))}
> \end{aligned}$$
>
> $$\boxed{mR^2\left[\frac56\,\dot\psi\sin^2\theta + \left(\dot\psi\cos\theta + \dot\phi + \frac13\dot\beta\right)\cos\theta\right] = H_0 \ \ (\text{constant})}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-1}}]$
> **Meaning:** the contact force passes at the distance $R$ below $G$ along the normal, so its moment about $G$ is always parallel to the plane and cannot change the normal component of the angular momentum. The statement asks for two first integrals; this third one holds too.

> [!derivation] Check: rolling straight down the slope with the axle horizontal
> **Law:** the two first integrals on a particular motion, compared with Newton's second law and the moment equation of the whole system
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.12
>
> Take $\psi$ zero and $\theta$ a right angle, both constant: the axle $\mathbf k_s$ is minus $\mathbf j_0$ (third column of $[{}_0R_s]$), horizontal; then $p$ and $q$ are zero and $r$ is the rate of $\phi$, part (c) gives the rate of $\xi$ equal to minus $R$ times the rate of $\phi$ and the rate of $\eta$ zero. The spin integral gives the second rate of $\beta$ equal to minus that of $\phi$. Write $\Phi$ for the rate of $\phi$.
>
> $$\begin{aligned}
> T + V &= \frac32 mR^2\Phi^2 + \frac13 mR^2\Phi^2 + \frac16 mR^2 n_0^2 - 3mg\sin\gamma\,\xi \quad &\text{(energy integral on this motion)} \\
> 0 &= \frac{11}{3} mR^2\Phi\dot\Phi + 3mg\sin\gamma\,R\,\Phi \;\Rightarrow\; \dot\Phi = -\frac{9\,g\sin\gamma}{11\,R} \quad &\text{(time derivative; chain rule, with the rate of $\xi$ equal to $-R\Phi$)} \\
> \mathbf H_G &= -mR^2\left(\Phi + \frac13\dot\beta\right)\mathbf j_0, \qquad \left.\frac{d\mathbf H_G}{dt}\right|_0 = -mR^2\left(\dot\Phi - \frac13\dot\Phi\right)\mathbf j_0 = -\frac23 mR^2\dot\Phi\,\mathbf j_0 \quad &\text{(part (f); $\mathbf j_0$ fixed; spin integral)} \\
> -\frac23 mR^2\dot\Phi\,\mathbf j_0 &= R F_2\,\mathbf i_0 - R F_1\,\mathbf j_0 \;\Rightarrow\; F_2 = 0,\ F_1 = \frac23 mR\dot\Phi \quad &\text{(system moment equation at $G$: the bearing pairs cancel)} \\
> 3m\ddot\xi &= 3mg\sin\gamma + F_1 \;\Rightarrow\; -3mR\dot\Phi = 3mg\sin\gamma + \frac23 mR\dot\Phi \;\Rightarrow\; \dot\Phi = -\frac{9\,g\sin\gamma}{11\,R} \quad &\text{(system force equation along $\mathbf i_0$)}
> \end{aligned}$$
>
> $$\boxed{\ddot\xi = -R\dot\Phi = \frac{9}{11}\,g\sin\gamma \ \text{by both routes}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the centre accelerates down the slope at nine elevenths of the sine of $\gamma$ times $g$: the mass $3m$ is pulled by $3mg\sin\gamma$, but only the sphere (moment two thirds of $mR^2$) has to be spun up, because the spin of the disk about the horizontal axle stays constant; 3 over 3 plus two thirds is nine elevenths. The friction $F_1$ is negative, up the slope, as it must be to spin the sphere forwards.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Changes of basis | $\mathbf i_1 = \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0$, $\mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0$, $\mathbf k_1 = \mathbf k_0$; $\mathbf i_2 = \mathbf i_1$, $\mathbf j_2 = \cos\theta\,\mathbf j_1 + \sin\theta\,\mathbf k_1$, $\mathbf k_2 = -\sin\theta\,\mathbf j_1 + \cos\theta\,\mathbf k_1$; $\mathbf i_s = \cos\phi\,\mathbf i_2 + \sin\phi\,\mathbf j_2$, $\mathbf j_s = -\sin\phi\,\mathbf i_2 + \cos\phi\,\mathbf j_2$, $\mathbf k_s = \mathbf k_2$; full matrix $[{}_0R_s]$ in the box of the spin |
| (b) Position and angular velocities | $\mathbf r_0^G = \xi\,\mathbf i_0 + \eta\,\mathbf j_0 + R\,\mathbf k_0$; $\boldsymbol\omega_{s0} = \dot\psi\,\mathbf k_0 + \dot\theta\,\mathbf i_1 + \dot\phi\,\mathbf k_s = (\dot\psi\sin\theta\sin\phi + \dot\theta\cos\phi)\mathbf i_s + (\dot\psi\sin\theta\cos\phi - \dot\theta\sin\phi)\mathbf j_s + (\dot\psi\cos\theta + \dot\phi)\mathbf k_s$; $\boldsymbol\omega_{ds} = \dot\beta\,\mathbf k_s$ |
| (c) Rolling constraint | $\dot\xi = R(\dot\theta\sin\psi - \dot\phi\cos\psi\sin\theta)$, $\dot\eta = -R(\dot\theta\cos\psi + \dot\phi\sin\psi\sin\theta)$; non-integrable, stationary |
| (d) Exploded view | Plane on sphere at $C$: $\mathbf R_C = F_1\mathbf i_0 + F_2\mathbf j_0 + N\mathbf k_0$ (no torque); axle on disk at $G$: $\mathbf R_d$ (three components) and $\mathbf M_d = M_1\mathbf i_s + M_2\mathbf j_s$ (none along the axle); opposite pairs on the sphere and on the plane; weights $m\mathbf g$ and $2m\mathbf g$ at $G$ |
| (e) Resultant on the sphere at $G$ | $\mathbf F^s = m\mathbf g + \mathbf R_C - \mathbf R_d$; $\mathbf M_G^s = RF_2\,\mathbf i_0 - RF_1\,\mathbf j_0 - M_1\mathbf i_s - M_2\mathbf j_s$; $\mathbf g = g\sin\gamma\,\mathbf i_0 - g\cos\gamma\,\mathbf k_0$ |
| (f) Angular momentum and kinetic energy | $\mathbf H_G = mR^2[\tfrac56 p\,\mathbf i_s + \tfrac56 q\,\mathbf j_s + (r + \tfrac13\dot\beta)\mathbf k_s]$; $T = \tfrac32 m(\dot\xi^2 + \dot\eta^2) + mR^2[\tfrac{5}{12}(\dot\psi^2\sin^2\theta + \dot\theta^2) + \tfrac13(\dot\psi\cos\theta + \dot\phi)^2 + \tfrac16(\dot\psi\cos\theta + \dot\phi + \dot\beta)^2]$ |
| (g) First integrals | Spin of the disk: $\dot\psi\cos\theta + \dot\phi + \dot\beta = n_0$; energy: $T - 3mg\sin\gamma\,\xi = E$; also $\mathbf H_G\cdot\mathbf k_0 = mR^2[\tfrac56\dot\psi\sin^2\theta + (\dot\psi\cos\theta + \dot\phi + \tfrac13\dot\beta)\cos\theta] = H_0$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked).

**Limiting cases and consistency:**

* **Straight descent.** The last box of the previous section finds the acceleration of the centre down the slope, nine elevenths of $g\sin\gamma$, both from the two first integrals and from Newton's law with the moment equation: the integrals agree with the equations of motion on that motion.
* **Horizontal plane.** With $\gamma$ zero the potential term vanishes and the kinetic energy itself is constant.
* **No disk.** With the mass and the tensor of the disk set to zero, part (f) leaves the hollow sphere alone (moment two thirds of $mR^2$, isotropic), the spin integral disappears with the disk, and the normal component of the angular momentum about $G$ becomes two thirds of $mR^2$ times the component of the angular velocity along $\mathbf k_0$, which the moment equation keeps constant as before.
* **Dimensions.** Every term of the energy integral is a mass times a squared length times a squared rate, or a weight times a length; the spin integral is a rate.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Sphere with the inner disk rolling on the incline (RB-42)", "intro": "Sample values (the statement leaves them symbolic): m = 1 kg, R = 1 m, γ = 20°, g = 9.81 m/s²; sample 3-1-3 angles ψ = 30°, θ = 60°, φ = 0 (the axle AB tilted as in the figure) and sample rates ψ̇ = 0.5, θ̇ = 0.3, φ̇ = 2 and β̇ = 5 rad/s. The world axes are those of S0: i0 down the line of greatest slope, j0 horizontal, k0 normal to the plane. The origin of the left view is G; the circles are the sphere, k3 is k_s along the axle, and Q is the end B of the axle, with its velocity relative to G. The disk is not drawn. The blue arrow goes from G to the contact point C, the pink arrow is g (scaled by 0.06) and the orange arrow is H_G of part (f), sphere and disk (scaled by 0.2).", "params": {"sequence": "313", "shape": "sphere", "R": 1.0, "psidot": 0.5, "thetadot": 0.3, "phidot": 2.0, "px": 0, "py": 0, "pz": 1.0, "extent": 1.8, "m": 1.0, "g": 9.81, "gam": 20.0, "betad": 5.0}, "defaults": {"psi": 30, "theta": 60, "phi": 0}, "readouts": [{"label": "(b) p = ψ̇ sin θ sin φ + θ̇ cos φ", "expr": "(psidot*sin(theta)*sin(phi) + thetadot*cos(phi))", "unit": "rad/s", "digits": 4}, {"label": "(b) q = ψ̇ sin θ cos φ − θ̇ sin φ", "expr": "(psidot*sin(theta)*cos(phi) - thetadot*sin(phi))", "unit": "rad/s", "digits": 4}, {"label": "(b) r = ψ̇ cos θ + φ̇", "expr": "(psidot*cos(theta) + phidot)", "unit": "rad/s", "digits": 4}, {"label": "(b) ω · i0 = θ̇ cos ψ + φ̇ sin ψ sin θ", "expr": "thetadot*cos(psi) + phidot*sin(psi)*sin(theta)", "unit": "rad/s", "digits": 4}, {"label": "(b) ω · j0 = θ̇ sin ψ − φ̇ cos ψ sin θ", "expr": "thetadot*sin(psi) - phidot*cos(psi)*sin(theta)", "unit": "rad/s", "digits": 4}, {"label": "(b) ω · k0 = ψ̇ + φ̇ cos θ", "expr": "psidot + phidot*cos(theta)", "unit": "rad/s", "digits": 4}, {"label": "(c) ξ̇ = R (θ̇ sin ψ − φ̇ cos ψ sin θ)", "expr": "R*(thetadot*sin(psi) - phidot*cos(psi)*sin(theta))", "unit": "m/s", "digits": 4}, {"label": "(c) η̇ = −R (θ̇ cos ψ + φ̇ sin ψ sin θ)", "expr": "(-R*(thetadot*cos(psi) + phidot*sin(psi)*sin(theta)))", "unit": "m/s", "digits": 4}, {"label": "(f) H_G · i_s = (5/6) m R² p", "expr": "5/6*m*R^2*(psidot*sin(theta)*sin(phi) + thetadot*cos(phi))", "unit": "kg m²/s", "digits": 4}, {"label": "(f) H_G · j_s = (5/6) m R² q", "expr": "5/6*m*R^2*(psidot*sin(theta)*cos(phi) - thetadot*sin(phi))", "unit": "kg m²/s", "digits": 4}, {"label": "(f) H_G · k_s = m R² (r + β̇/3)", "expr": "m*R^2*((psidot*cos(theta) + phidot) + betad/3)", "unit": "kg m²/s", "digits": 4}, {"label": "(f) T", "expr": "1.5*m*((R*(thetadot*sin(psi) - phidot*cos(psi)*sin(theta)))^2 + (R*(thetadot*cos(psi) + phidot*sin(psi)*sin(theta)))^2) + m*R^2*(5/12*(psidot^2*sin(theta)^2 + thetadot^2) + (psidot*cos(theta) + phidot)^2/3 + ((psidot*cos(theta) + phidot) + betad)^2/6)", "unit": "J", "digits": 4}, {"label": "(g) n0 = ψ̇ cos θ + φ̇ + β̇", "expr": "(psidot*cos(theta) + phidot) + betad", "unit": "rad/s", "digits": 4}, {"label": "(g) H0 = m R² [(5/6) ψ̇ sin²θ + (r + β̇/3) cos θ]", "expr": "m*R^2*(5/6*psidot*sin(theta)^2 + ((psidot*cos(theta) + phidot) + betad/3)*cos(theta))", "unit": "kg m²/s", "digits": 4}, {"label": "Straight descent: ξ̈ = (9/11) g sin γ", "expr": "9/11*g*sin(rad(gam))", "unit": "m/s²", "digits": 4}], "vectors": [{"label": "C", "at": ["0", "0", "0"], "comp": ["0", "0", "-R"], "scale": 1, "cls": "m3-b1"}, {"label": "g", "at": ["0", "0", "0"], "comp": ["g*sin(rad(gam))", "0", "-g*cos(rad(gam))"], "scale": 0.06, "cls": "m3-w"}, {"label": "H_G", "at": ["0", "0", "0"], "comp": ["5/6*m*R^2*wx + m*R^2*(w3/6 + betad/3)*sin(psi)*sin(theta)", "5/6*m*R^2*wy - m*R^2*(w3/6 + betad/3)*cos(psi)*sin(theta)", "5/6*m*R^2*wz + m*R^2*(w3/6 + betad/3)*cos(theta)"], "scale": 0.2, "cls": "m3-acc"}]}

---

