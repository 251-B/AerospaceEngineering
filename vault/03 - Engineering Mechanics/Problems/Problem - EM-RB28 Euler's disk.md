---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-28
title: "Problem RB-28: Euler's disk"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-28: Euler's disk"
heading_solution: "Problem RB-28: Euler's disk"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-28: Euler's disk

## Statement

A heavy, homogeneous coin $b$ of mass $m$, radius $R$ and negligible thickness rolls on a horizontal plane at rest. The coin never takes off from the plane. We call $C$ the instantaneous contact point between the coin and the plane, and $G$ the center of mass of the coin. An inertial reference frame $S_0 = \{O; B_0\}$, with $O$ a point of the plane and $B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, is given. We define $r$ and $\psi$, which are the polar coordinates of $C$ in the $Ox_0y_0$ plane, and we call $S_1 = \{C; B_1\}$ the local reference frame associated to these polar coordinates. Lastly, we define $\beta$, $\theta$, $\delta$, which are a set of Euler angles of the coin with respect to $S_1$, positive in the direction shown in the figure (the coin is contained in the $Cy_2z_3$ plane).

![[attachments/EM/T8-RB28-figure.png]]
*Figure: Coin of radius $R$ rolling on the horizontal plane, with the inertial frame $O x_0 y_0 z_0$, the polar coordinates $r$ and $\psi$ of the contact point $C$, the local frame $S_1$ with axes $x_1$, $y_1$, $z_1$, the axes $x_2$, $y_2$, $z_3$, the Euler angles $\beta$, $\theta$, $\delta$, and gravity $\mathbf g$ Source: Problems.pdf, p. 58.*

* **(a)** How many degrees of freedom does the motion of the coin have, when the coin can roll and slip, and when the coin can roll but not slip?
* **(b)** Assuming that the coin can slip, obtain the general expression of $\boldsymbol\omega_{B0}$, $\boldsymbol\alpha_{B0}$, $\mathbf r_0^G$, $\mathbf v_0^G$, and $\mathbf a_0^G$ as a function of the coordinates of the problem and their time derivatives.

From this point on, consider that the friction coefficient between the coin and the plane is $\mu = \infty$, so the coin can roll but not slip:

* **(c)** Derive the scalar constraint equation(s) between the time derivatives of the coordinates of the problem that result from the no-slipping condition.
* **(d)** Identify and express all the external forces acting on the coin and the torque that they produce about $G$, introducing any necessary additional unknowns.
* **(e)** Write down the equations of motion of the coin in scalar form. Discuss whether any simple conservation law exists in the problem and justify your answer.
* **(f)** Finally, consider the particular case in which the coin moves with $\beta = 0$ and $\mathbf r_0^G = h\mathbf k_0$, where $h < R$ is constant. Give the value of $r$, $\theta$, and the reaction forces in this case. What is the relation between $h$ and $\dot\psi$? Comment on this result.

NOTE: The moment of inertia of a disk of mass $m$ and radius $R$ about its axis of rotational symmetry is $mR^2/2$.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous coin $b$ of mass $m$, radius $R$, centre $G$ and negligible thickness, always touching a fixed horizontal plane at the point $C$ of its rim. Gravity acts downwards.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$, with the basis $\{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $O$ on the plane and $\mathbf k_0$ vertical upwards. The plane is at rest, so this frame is inertial.
* **Polar frame of the contact point:** $S_1\{C; \mathbf i_1, \mathbf j_1, \mathbf k_1\}$, with $\mathbf i_1$ along $OC$ (radial), $\mathbf j_1$ horizontal and normal to it, $\mathbf k_1$ equal to $\mathbf k_0$; $(r, \psi)$ are the polar coordinates of $C$.
* **Euler angles with respect to $S_1$:** $\beta$ turns $\mathcal B_1$ about the vertical into $\mathcal B_2$, the basis $\{\mathbf x_2, \mathbf y_2, \mathbf k_1\}$; $\mathbf y_2$ is the horizontal tangent to the rim at $C$. $\theta$ tilts the coin about the line $\mathbf y_2$ into $\mathcal B_3$, the basis $\{\mathbf x_3, \mathbf y_2, \mathbf z_3\}$, with $\mathbf z_3$ along $CG$ and $\mathbf x_3$ normal to the coin (the coin lies in the plane $C y_2 z_3$). $\delta$ turns the coin about its normal $\mathbf x_3$ into the body basis $\mathcal B_b$, that is $\{\mathbf x_3, \mathbf y_4, \mathbf z_4\}$.
* **Signs, read from the figure:** $\beta$ is positive about $\mathbf k_1$. $\theta$ is positive when $\mathbf z_3$ leans from the vertical towards minus $\mathbf x_2$ (towards the side of $O$ when $\beta$ is zero, as in part (f), where $G$ is above $O$); this is a positive rotation about minus $\mathbf y_2$. $\delta$ is taken positive about $\mathbf x_3$ (the figure shows its magnitude only; the other choice changes the sign of $\delta$ in every formula).
* **Part (a), degrees of freedom:** a free rigid body has six coordinates. Contact with the plane (Notes.pdf, Eq. 13.1) fixes the height of $G$ in terms of $\theta$: five coordinates remain, $r$, $\psi$, $\beta$, $\theta$, $\delta$. If the coin can slip, it has **five degrees of freedom**. Rolling without slip adds two scalar conditions between the rates (part (c)) that cannot be integrated: the coin keeps five coordinates but has **three degrees of freedom** (independent velocities).

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the coin, homogeneous, thin | $m$ | kg |
| Radius | $R$ | m |
| Moment of inertia about the symmetry axis (statement) | $mR^2/2$ | kg m$^2$ |
| Polar coordinates of $C$ | $r$, $\psi$ | m, rad |
| Euler angles with respect to $S_1$ | $\beta$, $\theta$, $\delta$ | rad |
| Friction coefficient from part (c) on | $\mu$ infinite (no slip) | - |
| Part (f) | $\beta = 0$, $\mathbf r_0^G = h\,\mathbf k_0$ with $h$ constant, smaller than $R$ | m |
| Gravity | $g$, along $-\mathbf k_0$ | m/s$^2$ |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb28-rot-psi.svg]]

> [!derivation] Polar basis of the contact point: rotation by psi about k0
> **Law:** simple rotation about the third axis; right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View of the plane from above with $\mathbf k_0$ out of the paper (⊙), $\mathbf i_0$ to the right and $\mathbf j_0$ up; a positive $\psi$ turns counterclockwise. Triangle of $\mathbf i_1$: hypotenuse 1, adjacent leg along $\mathbf i_0$ (cosine of $\psi$), opposite leg along $\mathbf j_0$ (sine). Triangle of $\mathbf j_1$: adjacent leg along $\mathbf j_0$ (cosine), opposite leg along minus $\mathbf i_0$ (sine), because the counterclockwise turn carries the tip of $\mathbf j_0$ to the left.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0, \qquad \mathbf k_1 = \mathbf k_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi & 0 \cr \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{10} &= \dot\psi\,\mathbf k_0, \qquad \dot{\mathbf i}_1 = \dot\psi\,\mathbf k_0\times\mathbf i_1 = \dot\psi\,\mathbf j_1, \qquad \dot{\mathbf j}_1 = \dot\psi\,\mathbf k_0\times\mathbf j_1 = -\dot\psi\,\mathbf i_1 \quad &\text{(Poisson)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0, \qquad \boldsymbol\omega_{10} = \dot\psi\,\mathbf k_0, \qquad \mathbf r_0^C = r\,\mathbf i_1}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$; $[\mathrm L]$
> **Meaning:** the frame $S_1$ follows the contact point round $O$; $\beta$ is measured from its radial direction.

![[attachments/EM-SOL/rb28-rot-beta.svg]]

> [!derivation] Heading of the coin: rotation by beta about k1
> **Law:** simple rotation about the third axis; composition of angular velocities
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.21; Notes.pdf, Sec. 15.1
>
> Same view from above at $C$, $\mathbf k_1$ out of the paper (⊙). Triangle of $\mathbf x_2$: adjacent leg along $\mathbf i_1$ (cosine of $\beta$), opposite leg along $\mathbf j_1$ (sine). Triangle of $\mathbf y_2$: adjacent leg along $\mathbf j_1$ (cosine), opposite leg along minus $\mathbf i_1$ (sine).
>
> $$\begin{aligned}
> \mathbf x_2 &= \cos\beta\,\mathbf i_1 + \sin\beta\,\mathbf j_1, \qquad \mathbf y_2 = -\sin\beta\,\mathbf i_1 + \cos\beta\,\mathbf j_1 \quad &\text{(legs of the two triangles)} \\
> [{}_1R_2] &= \begin{bmatrix} \cos\beta & -\sin\beta & 0 \cr \sin\beta & \cos\beta & 0 \cr 0 & 0 & 1 \end{bmatrix}, \qquad \det[{}_1R_2] = \cos^2\beta + \sin^2\beta = 1 \quad &\text{(columns in $\mathcal B_1$; expand along the third row)} \\
> [{}_1R_2][{}_1R_2]^T &= \begin{bmatrix} \cos^2\beta + \sin^2\beta & \cos\beta\sin\beta - \sin\beta\cos\beta & 0 \cr \sin\beta\cos\beta - \cos\beta\sin\beta & \sin^2\beta + \cos^2\beta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf i_1 &= \cos\beta\,\mathbf x_2 - \sin\beta\,\mathbf y_2, \qquad \mathbf j_1 = \sin\beta\,\mathbf x_2 + \cos\beta\,\mathbf y_2 \quad &\text{(rows: the inverse is the transpose)} \\
> \boldsymbol\omega_{20} &= \boldsymbol\omega_{21} + \boldsymbol\omega_{10} = \left(\dot\psi + \dot\beta\right)\mathbf k_1 \equiv \Lambda\,\mathbf k_1 \quad &\text{(composition, Eq. 9.21; both about the vertical)} \\
> \dot{\mathbf x}_2 &= \Lambda\,\mathbf k_1\times\mathbf x_2 = \Lambda\,\mathbf y_2, \qquad \dot{\mathbf y}_2 = \Lambda\,\mathbf k_1\times\mathbf y_2 = -\Lambda\,\mathbf x_2 \quad &\text{(Poisson)}
> \end{aligned}$$
>
> $$\boxed{\mathbf x_2 = \cos\beta\,\mathbf i_1 + \sin\beta\,\mathbf j_1, \qquad \mathbf y_2 = -\sin\beta\,\mathbf i_1 + \cos\beta\,\mathbf j_1, \qquad \boldsymbol\omega_{20} = \Lambda\,\mathbf k_1, \qquad \Lambda = \dot\psi + \dot\beta}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** $\psi$ plus $\beta$ is the heading of the coin measured from $\mathbf i_0$; only its rate $\Lambda$ enters the rotation of the coin.

![[attachments/EM-SOL/rb28-rot-theta.svg]]

> [!derivation] Tilt of the coin: rotation by theta about minus y2
> **Law:** simple rotation about the second axis; right-hand rule with the axis out of the paper; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Sec. 9.2; Notes.pdf, Sec. 15.1
>
> Vertical section through $C$ normal to the tangent $\mathbf y_2$, with $\mathbf x_2$ to the right and $\mathbf k_1$ up. The product of $\mathbf x_2$ and $\mathbf k_1$ is minus $\mathbf y_2$, so in this right-handed view $\mathbf y_2$ points into the paper (⊗) and minus $\mathbf y_2$ out of it (⊙). The coin appears edge-on as the segment $CG$ extended; it leans to the left by $\theta$, a counterclockwise turn, which is a positive rotation about minus $\mathbf y_2$. Triangle of $\mathbf z_3$: hypotenuse 1 along $CG$, adjacent leg along $\mathbf k_1$ (cosine of $\theta$), opposite leg along minus $\mathbf x_2$ (sine). Triangle of $\mathbf x_3$: adjacent leg along $\mathbf x_2$ (cosine), opposite leg along $\mathbf k_1$ (sine).
>
> $$\begin{aligned}
> \mathbf x_3 &= \cos\theta\,\mathbf x_2 + \sin\theta\,\mathbf k_1, \qquad \mathbf z_3 = -\sin\theta\,\mathbf x_2 + \cos\theta\,\mathbf k_1 \quad &\text{(legs of the two triangles)} \\
> [{}_2R_3] &= \begin{bmatrix} \cos\theta & 0 & -\sin\theta \cr 0 & 1 & 0 \cr \sin\theta & 0 & \cos\theta \end{bmatrix} \quad &\text{(columns: $\mathbf x_3$, $\mathbf y_2$, $\mathbf z_3$ in $\mathcal B_2$)} \\
> \det[{}_2R_3] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the second row)} \\
> [{}_2R_3][{}_2R_3]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & 0 & \cos\theta\sin\theta - \sin\theta\cos\theta \cr 0 & 1 & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & 0 & \sin^2\theta + \cos^2\theta \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf x_3\times\mathbf y_2 &= \cos\theta\,\mathbf x_2\times\mathbf y_2 + \sin\theta\,\mathbf k_1\times\mathbf y_2 = \cos\theta\,\mathbf k_1 - \sin\theta\,\mathbf x_2 = \mathbf z_3 \quad &\text{(the triad is right-handed)} \\
> \mathbf x_2 &= \cos\theta\,\mathbf x_3 - \sin\theta\,\mathbf z_3, \qquad \mathbf k_1 = \sin\theta\,\mathbf x_3 + \cos\theta\,\mathbf z_3 \quad &\text{(rows: the inverse is the transpose)} \\
> \boldsymbol\omega_{30} &= \Lambda\,\mathbf k_1 - \dot\theta\,\mathbf y_2 = \Lambda\sin\theta\,\mathbf x_3 - \dot\theta\,\mathbf y_2 + \Lambda\cos\theta\,\mathbf z_3 \quad &\text{(composition, Eq. 9.21; rotation about minus $\mathbf y_2$)} \\
> \dot{\mathbf x}_3 &= \boldsymbol\omega_{30}\times\mathbf x_3 = \Lambda\cos\theta\,\mathbf y_2 + \dot\theta\,\mathbf z_3, \qquad \dot{\mathbf z}_3 = \boldsymbol\omega_{30}\times\mathbf z_3 = -\dot\theta\,\mathbf x_3 - \Lambda\sin\theta\,\mathbf y_2 \quad &\text{(Poisson; $\mathbf z_3\times\mathbf x_3 = \mathbf y_2$, $\mathbf y_2\times\mathbf z_3 = \mathbf x_3$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf x_3 = \cos\theta\,\mathbf x_2 + \sin\theta\,\mathbf k_1, \qquad \mathbf z_3 = -\sin\theta\,\mathbf x_2 + \cos\theta\,\mathbf k_1, \qquad \boldsymbol\omega_{30} = \Lambda\sin\theta\,\mathbf x_3 - \dot\theta\,\mathbf y_2 + \Lambda\cos\theta\,\mathbf z_3}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** $\mathbf x_3$ is the normal of the coin, lifted by $\theta$ above the horizontal; $\theta$ zero is the upright coin.

![[attachments/EM-SOL/rb28-rot-delta.svg]]

> [!derivation] Spin of the coin: rotation by delta about x3
> **Law:** simple rotation about the first axis; invariance of the tensor of an axisymmetric body
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Sec. 9.2; Notes.pdf, Eq. 10.41
>
> View of the face of the coin with its normal $\mathbf x_3$ out of the paper (⊙), $\mathbf y_2$ to the right and $\mathbf z_3$ up; this is right-handed because the product of $\mathbf y_2$ and $\mathbf z_3$ is $\mathbf x_3$. A positive $\delta$ turns counterclockwise. Triangle of $\mathbf y_4$: adjacent leg along $\mathbf y_2$ (cosine of $\delta$), opposite leg along $\mathbf z_3$ (sine). Triangle of $\mathbf z_4$: adjacent leg along $\mathbf z_3$ (cosine), opposite leg along minus $\mathbf y_2$ (sine).
>
> $$\begin{aligned}
> \mathbf y_4 &= \cos\delta\,\mathbf y_2 + \sin\delta\,\mathbf z_3, \qquad \mathbf z_4 = -\sin\delta\,\mathbf y_2 + \cos\delta\,\mathbf z_3 \quad &\text{(legs of the two triangles)} \\
> [{}_3R_b] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\delta & -\sin\delta \cr 0 & \sin\delta & \cos\delta \end{bmatrix}, \qquad \det[{}_3R_b] = \cos^2\delta + \sin^2\delta = 1 \quad &\text{(columns: $\mathbf x_3$, $\mathbf y_4$, $\mathbf z_4$ in $\mathcal B_3$; expand along the first row)} \\
> [{}_3R_b][{}_3R_b]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos^2\delta + \sin^2\delta & \cos\delta\sin\delta - \sin\delta\cos\delta \cr 0 & \sin\delta\cos\delta - \cos\delta\sin\delta & \sin^2\delta + \cos^2\delta \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{b3} &= \dot\delta\,\mathbf x_3 \quad &\text{(rotation about the normal of the coin)}
> \end{aligned}$$
>
> $$\boxed{\mathbf y_4 = \cos\delta\,\mathbf y_2 + \sin\delta\,\mathbf z_3, \qquad \mathbf z_4 = -\sin\delta\,\mathbf y_2 + \cos\delta\,\mathbf z_3, \qquad \boldsymbol\omega_{b3} = \dot\delta\,\mathbf x_3}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** the coin differs from $\mathcal B_3$ only by a turn about its own axis; the tensor of inertia will have the same matrix in both bases.

> [!derivation] Part (b): angular velocity and angular acceleration
> **Law:** composition of angular velocities; derivative of each term with Poisson's formula; product rule
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 3.8; Notes.pdf, Sec. 15.1
>
> $$\begin{aligned}
> \boldsymbol\omega_{B0} &= \boldsymbol\omega_{b3} + \boldsymbol\omega_{30} = \Lambda\,\mathbf k_1 - \dot\theta\,\mathbf y_2 + \dot\delta\,\mathbf x_3 \quad &\text{(composition, Eq. 9.21)} \\
> &= \left(\dot\delta + \Lambda\sin\theta\right)\mathbf x_3 - \dot\theta\,\mathbf y_2 + \Lambda\cos\theta\,\mathbf z_3 \quad &\text{($\mathbf k_1$ in $\mathcal B_3$)} \\
> \boldsymbol\alpha_{B0} &= \dot\Lambda\,\mathbf k_1 - \ddot\theta\,\mathbf y_2 - \dot\theta\,\dot{\mathbf y}_2 + \ddot\delta\,\mathbf x_3 + \dot\delta\,\dot{\mathbf x}_3 \quad &\text{(product rule on each term; $\mathbf k_1$ constant)} \\
> &= \dot\Lambda\,\mathbf k_1 - \ddot\theta\,\mathbf y_2 + \dot\theta\Lambda\,\mathbf x_2 + \ddot\delta\,\mathbf x_3 + \dot\delta\left(\Lambda\cos\theta\,\mathbf y_2 + \dot\theta\,\mathbf z_3\right) \quad &\text{(Poisson for $\mathbf y_2$ and $\mathbf x_3$)} \\
> \dot\Lambda\,\mathbf k_1 + \dot\theta\Lambda\,\mathbf x_2 &= \left(\dot\Lambda\sin\theta + \dot\theta\Lambda\cos\theta\right)\mathbf x_3 + \left(\dot\Lambda\cos\theta - \dot\theta\Lambda\sin\theta\right)\mathbf z_3 \quad &\text{($\mathbf k_1$ and $\mathbf x_2$ in $\mathcal B_3$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{B0} = \left(\dot\delta + \Lambda\sin\theta\right)\mathbf x_3 - \dot\theta\,\mathbf y_2 + \Lambda\cos\theta\,\mathbf z_3}$$
>
> $$\boxed{\boldsymbol\alpha_{B0} = \left(\ddot\delta + \dot\Lambda\sin\theta + \Lambda\dot\theta\cos\theta\right)\mathbf x_3 + \left(-\ddot\theta + \dot\delta\Lambda\cos\theta\right)\mathbf y_2 + \left(\dot\Lambda\cos\theta - \Lambda\dot\theta\sin\theta + \dot\delta\dot\theta\right)\mathbf z_3}$$
>
> **Units:** $[\mathrm{T^{-1}}]$; $[\mathrm{T^{-2}}]$
> **Meaning:** $\Lambda$ is the rate of $\psi$ plus the rate of $\beta$, and its derivative is the sum of the second rates. The component along the normal $\mathbf x_3$ is the spin of the coin; the other two describe the turning and the tilting of its plane.

> [!derivation] Part (b): position, velocity and acceleration of G
> **Law:** sum of segments; derivative of a vector written in moving bases; Poisson's formula; product rule
> **Source:** Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 2.6; [Lecture 7, Slide 6]
>
> $G$ is at the distance $R$ from the rim point $C$ along the diameter $\mathbf z_3$.
>
> $$\begin{aligned}
> \mathbf r_0^G &= \overrightarrow{OC} + \overrightarrow{CG} = r\,\mathbf i_1 + R\,\mathbf z_3 \quad &\text{(sum of segments)} \\
> &= \left(r - R\sin\theta\cos\beta\right)\mathbf i_1 - R\sin\theta\sin\beta\,\mathbf j_1 + R\cos\theta\,\mathbf k_0 \quad &\text{($\mathbf z_3$ and $\mathbf x_2$ in $\mathcal B_1$)} \\
> \mathbf v_0^G &= \dot r\,\mathbf i_1 + r\,\dot\psi\,\mathbf j_1 + R\,\dot{\mathbf z}_3 = \dot r\,\mathbf i_1 + r\,\dot\psi\,\mathbf j_1 - R\,\dot\theta\,\mathbf x_3 - R\,\Lambda\sin\theta\,\mathbf y_2 \quad &\text{(product rule; Poisson)} \\
> \mathbf v_0^G &= \left(\dot r\cos\beta + r\dot\psi\sin\beta - R\dot\theta\cos\theta\right)\mathbf x_2 + \left(-\dot r\sin\beta + r\dot\psi\cos\beta - R\Lambda\sin\theta\right)\mathbf y_2 - R\dot\theta\sin\theta\,\mathbf k_1 \quad &\text{($\mathbf i_1$, $\mathbf j_1$, $\mathbf x_3$ in $\mathcal B_2$)} \\
> \mathbf a_0^G &= \ddot r\,\mathbf i_1 + \dot r\dot\psi\,\mathbf j_1 + \left(\dot r\dot\psi + r\ddot\psi\right)\mathbf j_1 - r\dot\psi^2\,\mathbf i_1 - R\left(\ddot\theta\,\mathbf x_3 + \dot\theta\,\dot{\mathbf x}_3\right) - R\left(\dot\Lambda\sin\theta + \Lambda\dot\theta\cos\theta\right)\mathbf y_2 - R\Lambda\sin\theta\,\dot{\mathbf y}_2 \quad &\text{(product rule on each term)} \\
> &= \left(\ddot r - r\dot\psi^2\right)\mathbf i_1 + \left(r\ddot\psi + 2\dot r\dot\psi\right)\mathbf j_1 - R\ddot\theta\,\mathbf x_3 - R\dot\theta^2\,\mathbf z_3 - R\left(\dot\Lambda\sin\theta + 2\Lambda\dot\theta\cos\theta\right)\mathbf y_2 + R\Lambda^2\sin\theta\,\mathbf x_2 \quad &\text{(Poisson for $\mathbf x_3$ and $\mathbf y_2$; collect)}
> \end{aligned}$$
>
> Writing $\mathbf i_1$, $\mathbf j_1$ with the rows of $[{}_1R_2]$ and $\mathbf x_3$, $\mathbf z_3$ with the columns of $[{}_2R_3]$, the velocity and the components of the acceleration along $\mathbf x_2$, $\mathbf y_2$, $\mathbf k_1$ are
>
> $$\boxed{\mathbf v_0^G = \left(\dot r\cos\beta + r\dot\psi\sin\beta - R\dot\theta\cos\theta\right)\mathbf x_2 + \left(-\dot r\sin\beta + r\dot\psi\cos\beta - R\Lambda\sin\theta\right)\mathbf y_2 - R\dot\theta\sin\theta\,\mathbf k_1}$$
>
> $$\boxed{a_{x_2} = \left(\ddot r - r\dot\psi^2\right)\cos\beta + \left(r\ddot\psi + 2\dot r\dot\psi\right)\sin\beta + R\left(\Lambda^2\sin\theta + \dot\theta^2\sin\theta - \ddot\theta\cos\theta\right)}$$
>
> $$\boxed{a_{y_2} = -\left(\ddot r - r\dot\psi^2\right)\sin\beta + \left(r\ddot\psi + 2\dot r\dot\psi\right)\cos\beta - R\left(\dot\Lambda\sin\theta + 2\Lambda\dot\theta\cos\theta\right)}$$
>
> $$\boxed{a_{k_1} = -R\left(\ddot\theta\sin\theta + \dot\theta^2\cos\theta\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ for the velocity of $G$; $[\mathrm{L\,T^{-2}}]$ in every acceleration bracket (a length times a squared rate)
> **Meaning:** the vertical component is the second derivative of the height of $G$, which is $R$ times the cosine of $\theta$; the first two terms of the horizontal components are the polar acceleration of the contact point, the others the motion of $G$ relative to $C$.

> [!derivation] Part (c): rolling without slip at C
> **Law:** velocity field of the rigid body; rolling without slipping on a plane at rest; vector product by its determinant
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2
>
> Write the components of the angular velocity in $\mathcal B_3$ as $\omega_x$, $\omega_y$, $\omega_z$ (part (b)). The body point at $C$ is at minus $R\,\mathbf z_3$ from $G$.
>
> $$\begin{aligned}
> \boldsymbol\omega_{B0}\times\left(-R\,\mathbf z_3\right) &= \begin{vmatrix} \mathbf x_3 & \mathbf y_2 & \mathbf z_3 \cr \omega_x & \omega_y & \omega_z \cr 0 & 0 & -R \end{vmatrix} = -R\,\omega_y\,\mathbf x_3 + R\,\omega_x\,\mathbf y_2 \quad &\text{(expand along the first row)} \\
> &= R\,\dot\theta\,\mathbf x_3 + R\left(\dot\delta + \Lambda\sin\theta\right)\mathbf y_2 \quad &\text{(components of part (b))} \\
> \mathbf v_0^{C(B)} &= \mathbf v_0^G + \boldsymbol\omega_{B0}\times\left(-R\,\mathbf z_3\right) = \dot r\,\mathbf i_1 + r\dot\psi\,\mathbf j_1 + R\,\dot\delta\,\mathbf y_2 \quad &\text{(velocity field, Eq. 9.3; the terms in $\dot\theta$ and $\Lambda$ cancel)} \\
> &= \left(\dot r\cos\beta + r\dot\psi\sin\beta\right)\mathbf x_2 + \left(-\dot r\sin\beta + r\dot\psi\cos\beta + R\dot\delta\right)\mathbf y_2 \quad &\text{($\mathbf i_1$, $\mathbf j_1$ in $\mathcal B_2$)} \\
> \mathbf v_0^{C(B)} &= \mathbf 0 \quad &\text{(no slip on the plane at rest, Eq. 13.5)}
> \end{aligned}$$
>
> $$\boxed{\dot r\cos\beta + r\,\dot\psi\sin\beta = 0, \qquad -\dot r\sin\beta + r\,\dot\psi\cos\beta + R\,\dot\delta = 0 \quad\Longleftrightarrow\quad \dot r = R\,\dot\delta\sin\beta, \quad r\,\dot\psi = -R\,\dot\delta\cos\beta}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ in every term
> **Meaning:** the vertical component vanishes identically (contact is kept). The geometric contact point must travel along the tangent $\mathbf y_2$ of the coin, at the speed at which the rim unrolls, $R$ times the rate of $\delta$. Two conditions on the rates that cannot be integrated into relations among $r$, $\psi$, $\beta$, $\delta$: rolling with $\beta$ held at zero changes $\psi$ and $\delta$ at fixed $r$, rolling with $\beta$ held at a right angle changes $r$ and $\delta$ at fixed $\psi$, and turning $\beta$ costs nothing, so every combination of $r$, $\psi$ and $\delta$ can be reached and no finite relation among them exists (the formal proof that the form is not integrable is an extension). This is why the coin keeps five coordinates but only three degrees of freedom, as stated in part (a).

### Center of Mass and Inertia Tensor

> [!derivation] Inertia tensor of the thin coin about G
> **Law:** moments and products of inertia as area integrals in polar coordinates (jacobian $\rho$); symmetry of revolution
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.13; Notes.pdf, Eq. 10.15; Notes.pdf, Eq. 10.5; [Lecture 8, Slide 16]
>
> Polar coordinates $(\rho, \chi)$ in the plane of the coin about $G$, with $\rho$ from 0 to $R$ and $\chi$ from 0 to $2\pi$ measured from $\mathbf y_2$; area element $\rho\,d\rho\,d\chi$; surface density $\sigma$. A point of the coin is at $\rho\cos\chi$ along $\mathbf y_2$ and $\rho\sin\chi$ along $\mathbf z_3$, and at zero distance along the normal (negligible thickness). The centre of mass is the centre $G$ (symmetry).
>
> $$\begin{aligned}
> m &= \sigma\int_0^{2\pi}\int_0^R \rho\,d\rho\,d\chi = \sigma\left[\chi\right]_0^{2\pi}\left[\frac{\rho^2}{2}\right]_0^R = \sigma\pi R^2 \quad &\text{(antiderivatives; Barrow's rule)} \\
> I_1 &= \sigma\int_0^{2\pi}\int_0^R \rho^2\,\rho\,d\rho\,d\chi = \sigma\cdot 2\pi\left[\frac{\rho^4}{4}\right]_0^R = \frac{\sigma\pi R^4}{2} = \frac{mR^2}{2} \quad &\text{(axis $\mathbf x_3$: squared distance $\rho^2$; Barrow's rule)} \\
> \int_0^{2\pi}\sin^2\chi\,d\chi &= \left[\frac{\chi}{2} - \frac{\sin 2\chi}{4}\right]_0^{2\pi} = \pi - 0 = \pi \quad &\text{(antiderivative; Barrow's rule)} \\
> I_2 &= \sigma\int_0^{2\pi}\int_0^R \rho^2\sin^2\chi\,\rho\,d\rho\,d\chi = \sigma\,\pi\left[\frac{\rho^4}{4}\right]_0^R = \frac{mR^2}{4} \quad &\text{(axis $\mathbf y_2$: squared distance $(\rho\sin\chi)^2$)} \\
> \int_0^{2\pi}\cos^2\chi\,d\chi &= \left[\frac{\chi}{2} + \frac{\sin 2\chi}{4}\right]_0^{2\pi} = \pi \;\Rightarrow\; I_3 = \frac{mR^2}{4} \quad &\text{(axis $\mathbf z_3$: squared distance $(\rho\cos\chi)^2$)} \\
> \int_0^{2\pi}\sin\chi\cos\chi\,d\chi &= \left[\frac{\sin^2\chi}{2}\right]_0^{2\pi} = 0 \quad &\text{(product $y z$; the products with the normal coordinate vanish, Eq. 10.15)} \\
> [{}_3R_b]^T\,\mathrm{diag}\left(I_1, I_2, I_2\right)[{}_3R_b] &= \mathrm{diag}\left(I_1,\ I_2\cos^2\delta + I_2\sin^2\delta,\ I_2\sin^2\delta + I_2\cos^2\delta\right) \quad &\text{(change of basis; the off-diagonal terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G = \frac{mR^2}{4}\begin{bmatrix} 2 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{bmatrix} \ \text{in } \mathcal B_3 \text{ and in } \mathcal B_b}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the axial moment $I_1 = mR^2/2$ agrees with the datum of the statement. Every diameter is a principal axis with the moment $mR^2/4$, so $\mathcal B_3$, which does not spin with the coin, is a principal basis at all times.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and energies
> **Law:** linear momentum from $G$; angular momentum from the principal tensor; Koenig's decomposition; potential of the weight
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 12.34; [Lecture 9, Slide 5]
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G \quad &\text{(Eq. 11.3, with the velocity of part (b))} \\
> \mathbf H_{G} &= \frac{mR^2}{2}\left(\dot\delta + \Lambda\sin\theta\right)\mathbf x_3 - \frac{mR^2}{4}\,\dot\theta\,\mathbf y_2 + \frac{mR^2}{4}\,\Lambda\cos\theta\,\mathbf z_3 \quad &\text{(Eq. 11.12 in the principal basis $\mathcal B_3$)} \\
> T_0 &= \frac12\,m\left|\mathbf v_0^G\right|^2 + \frac{mR^2}{4}\left(\dot\delta + \Lambda\sin\theta\right)^2 + \frac{mR^2}{8}\left(\dot\theta^2 + \Lambda^2\cos^2\theta\right) \quad &\text{(Eq. 11.31)} \\
> V &= m\,g\,\mathbf r_0^G\cdot\mathbf k_0 = m\,g\,R\cos\theta \quad &\text{(Eq. 12.34, zero level on the plane)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_G = \frac{mR^2}{4}\left[2\left(\dot\delta + \Lambda\sin\theta\right)\mathbf x_3 - \dot\theta\,\mathbf y_2 + \Lambda\cos\theta\,\mathbf z_3\right], \qquad V = mgR\cos\theta}$$
>
> **Units:** kg m/s; kg m$^2$/s; J
> **Meaning:** the angular momentum is not parallel to the angular velocity: the spin component is weighted twice as much as the other two.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb28-fbd.svg]]

| Force on the coin | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf k_1$ | applied |
| Normal reaction of the plane | $C$ | $N\,\mathbf k_1$, $N \ge 0$ (new unknown) | constraint |
| Friction of the plane | $C$ | $F_x\,\mathbf x_2 + F_y\,\mathbf y_2$ (two new unknowns; no slip) | constraint |

> [!derivation] Part (d): resultant force and moment about G
> **Law:** sum of forces; moment about $G$ by a determinant in $\mathcal B_3$
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 2.6
>
> $$\begin{aligned}
> \mathbf F &= F_x\,\mathbf x_2 + F_y\,\mathbf y_2 + \left(N - mg\right)\mathbf k_1 \quad &\text{(sum of the three forces)} \\
> \mathbf F_C &= \left(F_x\cos\theta + N\sin\theta\right)\mathbf x_3 + F_y\,\mathbf y_2 + \left(N\cos\theta - F_x\sin\theta\right)\mathbf z_3 \quad &\text{(contact force in $\mathcal B_3$: $\mathbf x_2$ and $\mathbf k_1$ by the rows of $[{}_2R_3]$)} \\
> \mathbf M_G &= \begin{vmatrix} \mathbf x_3 & \mathbf y_2 & \mathbf z_3 \cr 0 & 0 & -R \cr F_x\cos\theta + N\sin\theta & F_y & N\cos\theta - F_x\sin\theta \end{vmatrix} \quad &\text{(arm $\overrightarrow{GC} = -R\,\mathbf z_3$; the weight has no arm)} \\
> &= R\,F_y\,\mathbf x_3 - R\left(F_x\cos\theta + N\sin\theta\right)\mathbf y_2 \quad &\text{(expand along the first row)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = F_x\,\mathbf x_2 + F_y\,\mathbf y_2 + \left(N - mg\right)\mathbf k_1, \qquad \mathbf M_G = R\,F_y\,\mathbf x_3 - R\left(F_x\cos\theta + N\sin\theta\right)\mathbf y_2}$$
>
> **Units:** N; N m
> **Meaning:** the contact force acts on the diameter through $G$, so it has no moment along $\mathbf z_3$; the friction along the tangent spins the coin, and the normal reaction together with the radial friction tries to tip it about the tangent $\mathbf y_2$.

> [!derivation] Part (e): Newton's equations
> **Law:** Newton's second law for the centre of mass, projected in $\mathcal B_2$
> **Source:** Notes.pdf, Eq. 12.8; [Lecture 10, Slide 4]
>
> $$\begin{aligned}
> m\left[\left(\ddot r - r\dot\psi^2\right)\cos\beta + \left(r\ddot\psi + 2\dot r\dot\psi\right)\sin\beta + R\left(\left(\Lambda^2 + \dot\theta^2\right)\sin\theta - \ddot\theta\cos\theta\right)\right] &= F_x \quad &\text{(component along $\mathbf x_2$)} \\
> m\left[-\left(\ddot r - r\dot\psi^2\right)\sin\beta + \left(r\ddot\psi + 2\dot r\dot\psi\right)\cos\beta - R\left(\dot\Lambda\sin\theta + 2\Lambda\dot\theta\cos\theta\right)\right] &= F_y \quad &\text{(component along $\mathbf y_2$)} \\
> -m\,R\left(\ddot\theta\sin\theta + \dot\theta^2\cos\theta\right) &= N - mg \quad &\text{(component along $\mathbf k_1$)}
> \end{aligned}$$
>
> $$\boxed{m\,a_{x_2} = F_x, \qquad m\,a_{y_2} = F_y, \qquad N = mg - mR\left(\ddot\theta\sin\theta + \dot\theta^2\cos\theta\right)}$$
>
> **Units:** N in every equation
> **Meaning:** the normal reaction differs from the weight only while the height of $G$ accelerates.

> [!derivation] Part (e): Euler's equations about G
> **Law:** moment equation about the centre of mass; derivative of the angular momentum in the rotating basis $\mathcal B_3$ (Coriolis theorem); vector product by its determinant
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 3.8; Notes.pdf, Sec. 15.1; [Lecture 10, Slide 5]
>
> Write $I_1$ for $mR^2/2$ and $I_2$ for $mR^2/4$. The basis $\mathcal B_3$ turns with the angular velocity $\boldsymbol\omega_{30}$ of the tilt box, whose components are $\omega_x$ minus the rate of $\delta$, $\omega_y$ and $\omega_z$. The pole $G$ is the centre of mass, so Eq. 12.13 has no term in the velocity of the pole.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_G}{dt}\right|_0 &= I_1\,\dot\omega_x\,\mathbf x_3 + I_2\,\dot\omega_y\,\mathbf y_2 + I_2\,\dot\omega_z\,\mathbf z_3 + \boldsymbol\omega_{30}\times\mathbf H_G \quad &\text{(Coriolis theorem with $\mathcal B_3$, Eq. 3.8)} \\
> \boldsymbol\omega_{30}\times\mathbf H_G &= \begin{vmatrix} \mathbf x_3 & \mathbf y_2 & \mathbf z_3 \cr \Lambda\sin\theta & \omega_y & \omega_z \cr I_1\omega_x & I_2\omega_y & I_2\omega_z \end{vmatrix} \quad &\text{(vector product)} \\
> &= \left(I_2\,\omega_y\omega_z - I_2\,\omega_z\omega_y\right)\mathbf x_3 + \omega_z\left(I_1\omega_x - I_2\Lambda\sin\theta\right)\mathbf y_2 + \omega_y\left(I_2\Lambda\sin\theta - I_1\omega_x\right)\mathbf z_3 \quad &\text{(expand along the first row)} \\
> I_1\,\frac{d}{dt}\left(\dot\delta + \Lambda\sin\theta\right) &= R\,F_y \quad &\text{(moment along $\mathbf x_3$)} \\
> -I_2\,\ddot\theta + \Lambda\cos\theta\left(I_1\left(\dot\delta + \Lambda\sin\theta\right) - I_2\Lambda\sin\theta\right) &= -R\left(F_x\cos\theta + N\sin\theta\right) \quad &\text{(moment along $\mathbf y_2$)} \\
> I_2\,\frac{d}{dt}\left(\Lambda\cos\theta\right) - \dot\theta\left(I_2\Lambda\sin\theta - I_1\left(\dot\delta + \Lambda\sin\theta\right)\right) &= 0 \quad &\text{(moment along $\mathbf z_3$)}
> \end{aligned}$$
>
> $$\boxed{\tfrac12 mR^2\left(\ddot\delta + \dot\Lambda\sin\theta + \Lambda\dot\theta\cos\theta\right) = R\,F_y}$$
>
> $$\boxed{-\tfrac14 mR^2\,\ddot\theta + \tfrac14 mR^2\Lambda\cos\theta\left(2\dot\delta + \Lambda\sin\theta\right) = -R\left(F_x\cos\theta + N\sin\theta\right)}$$
>
> $$\boxed{\tfrac14 mR^2\left(\dot\Lambda\cos\theta - \Lambda\dot\theta\sin\theta\right) + \tfrac14 mR^2\,\dot\theta\left(2\dot\delta + \Lambda\sin\theta\right) = 0}$$
>
> **Units:** N m in every equation ($[\mathrm M][\mathrm L^2][\mathrm{T^{-2}}]$)
> **Meaning:** in the boxed lines the bracket of $I_1$ times $\omega_x$ minus $I_2\Lambda\sin\theta$ is written as $\tfrac14 mR^2$ times twice the rate of $\delta$ plus $\Lambda\sin\theta$. With the three Newton equations and the two rolling conditions of part (c) these are eight scalar equations for the eight unknowns $r$, $\psi$, $\beta$, $\theta$, $\delta$, $N$, $F_x$, $F_y$.

> [!derivation] Part (e): conservation laws
> **Law:** power of a force on a body point; theorem of the mechanical energy; potential of the weight
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2
>
> The contact force acts on the body point $C(B)$, whose velocity is zero by the rolling condition; the weight derives from the potential of the momentum box.
>
> $$\begin{aligned}
> P_C &= \left(F_x\,\mathbf x_2 + F_y\,\mathbf y_2 + N\,\mathbf k_1\right)\cdot\mathbf v_0^{C(B)} = 0 \quad &\text{(rolling: zero velocity of the body point)} \\
> \frac{d}{dt}\left(T_0 + V\right) &= P_C = 0 \quad &\text{(Eq. 12.33: only non-potential forces change the energy)}
> \end{aligned}$$
>
> $$\boxed{T_0 + mgR\cos\theta = E_0 \ \text{(constant)}}$$
>
> **Units:** J
> **Meaning:** the mechanical energy is the only simple conserved quantity. The linear momentum is not conserved (the friction is in general nonzero); the angular momentum about $G$ is not (the contact force has a moment about $G$); and its component along the vertical through any fixed point is not either, because the horizontal friction has a moment about that vertical whenever the contact point is not on it. The spin $\omega_x$ is not constant: the first Euler equation shows that the tangential friction changes it. (The rolling disk has two further first integrals, found by Chaplygin and Appell, which are not simple: this remark is an **extension**.) The real Euler's disk does lose energy, through rolling resistance and the air, which is what the next part explains.

![[attachments/EM-SOL/rb28-steady.svg]]

> [!derivation] Part (f): steady motion with G at rest on the vertical through O
> **Law:** the position of part (b) with the data; rolling conditions; Newton and Euler equations with constant tilt
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.5
>
> With $\beta$ zero, $\mathbf x_2$ is $\mathbf i_1$ and $\mathbf y_2$ is $\mathbf j_1$; the rate of $\beta$ is zero, so $\Lambda$ is the rate of $\psi$. The right triangle $C$, $G$, foot of $G$ on the plane (which is $O$): hypotenuse $CG$ of length $R$, vertical leg $h$ (adjacent to $\theta$), horizontal leg $r$ (opposite to $\theta$).
>
> $$\begin{aligned}
> \left(r - R\sin\theta\right)\mathbf i_1 + R\cos\theta\,\mathbf k_0 &= h\,\mathbf k_0 \quad &\text{(position of part (b) with $\beta$ zero)} \\
> r &= R\sin\theta, \qquad h = R\cos\theta \quad &\text{(components; both constant, so $\theta$ and $r$ are constant)} \\
> \theta &= \arccos\frac hR, \qquad r = \sqrt{R^2 - h^2} \quad &\text{(invert; legs of the triangle)} \\
> \dot\delta &= -\frac{r\,\dot\psi}{R} = -\dot\psi\sin\theta \quad &\text{(second rolling condition; the first holds because $r$ is constant and $\beta$ is zero)} \\
> \omega_x &= \dot\delta + \dot\psi\sin\theta = 0, \qquad \omega_y = 0, \qquad \omega_z = \dot\psi\cos\theta \quad &\text{(part (b))} \\
> \mathbf a_0^G &= \mathbf 0 \;\Rightarrow\; F_x = F_y = 0, \quad N = mg \quad &\text{($G$ fixed; Newton's equations)} \\
> \tfrac14 mR^2\,\ddot\psi\cos\theta &= 0 \;\Rightarrow\; \dot\psi = \text{constant} \quad &\text{(moment along $\mathbf z_3$; $\theta$ constant)} \\
> \tfrac14 mR^2\,\dot\psi\cos\theta\left(-2\dot\psi\sin\theta + \dot\psi\sin\theta\right) &= -R\,mg\sin\theta \quad &\text{(moment along $\mathbf y_2$; the spin is minus the rate of $\psi$ times the sine)} \\
> \tfrac14 mR^2\,\dot\psi^2\cos\theta &= mgR \quad &\text{(divide by minus the sine of $\theta$, not zero since $h \lt R$)} \\
> h\,\dot\psi^2 &= 4g \quad &\text{(multiply by 4 over $mR$; $R\cos\theta = h$)}
> \end{aligned}$$
>
> $$\boxed{r = \sqrt{R^2 - h^2}, \qquad \theta = \arccos\frac hR, \qquad N = mg, \qquad F_x = F_y = 0, \qquad h\,\dot\psi^2 = 4g}$$
>
> **Units:** $[\mathrm L][\mathrm{T^{-2}}] = [\mathrm{L\,T^{-2}}]$, an acceleration on both sides
> **Meaning:** the angular velocity is along $CG$: the coin turns about the line joining the contact point and the fixed centre, so $G$ stays at rest and the contact point runs round $O$ on a circle of radius $r$ at the constant rate of $\psi$, while the angular velocity has no component along the normal of the coin (the spin of the coin about its own axis cancels against the part of the rate of $\psi$ along that axis), so in the fixed frame $S_0$ (seen from above) a mark on the face turns only at the small average rate of $\psi$ times one minus the sine of $\theta$, while relative to the line of contact it turns back at the rate of $\psi$ times the sine of $\theta$ (the vertical component of the angular velocity is the rate of $\psi$ times the square of the cosine of $\theta$). No friction is needed: the weight and the normal reaction form a couple, of arm $r$, that turns the angular momentum about the vertical. The lower $G$, the faster the motion: the rate of $\psi$ grows as one over the square root of $h$ and has no bound as the coin lies down. The energy of this motion is $mgh$ plus one eighth of $mh^2$ times the squared rate of $\psi$, that is $\tfrac32 mgh$: a real coin that loses energy slowly passes through these states with decreasing $h$, so its contact point circles faster and faster, the rising whirr of Euler's disk, until it stops abruptly.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Degrees of freedom | 5 with slip ($r$, $\psi$, $\beta$, $\theta$, $\delta$); 3 when rolling without slip (5 coordinates, 2 non-integrable conditions) |
| (b) Kinematics | $\boldsymbol\omega = (\dot\delta + \Lambda\sin\theta)\,\mathbf x_3 - \dot\theta\,\mathbf y_2 + \Lambda\cos\theta\,\mathbf z_3$, $\Lambda = \dot\psi + \dot\beta$; $\boldsymbol\alpha$, $\mathbf v^G$, $\mathbf a^G$ in the boxes of part (b); $\mathbf r^G = (r - R\sin\theta\cos\beta)\,\mathbf i_1 - R\sin\theta\sin\beta\,\mathbf j_1 + R\cos\theta\,\mathbf k_0$ |
| (c) Rolling | $\dot r\cos\beta + r\dot\psi\sin\beta = 0$, $-\dot r\sin\beta + r\dot\psi\cos\beta + R\dot\delta = 0$ |
| (d) Forces | weight $-mg\,\mathbf k_1$ at $G$; $N\,\mathbf k_1 + F_x\,\mathbf x_2 + F_y\,\mathbf y_2$ at $C$; $\mathbf M_G = RF_y\,\mathbf x_3 - R(F_x\cos\theta + N\sin\theta)\,\mathbf y_2$ |
| (e) Equations | three Newton equations, three Euler equations (boxes of part (e)) and two rolling conditions; only the mechanical energy $T_0 + mgR\cos\theta$ is conserved |
| (f) Steady motion | $r = \sqrt{R^2 - h^2}$, $\theta = \arccos(h/R)$, $N = mg$, no friction, $h\dot\psi^2 = 4g$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with an independent derivation and limiting cases.

> [!derivation] Check: the steady motion from the energy and the angular momentum
> **Law:** angular momentum of the steady motion; its rate of change as a vector turning about the vertical; moment of the weight and the normal reaction about $G$
> **Source:** Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 9.4
>
> In the steady motion $\mathbf H_G$ is $I_2$ times the rate of $\psi$ times the cosine of $\theta$ along $\mathbf z_3$, a vector of constant length turning about $\mathbf k_1$ at the rate of $\psi$.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_G}{dt}\right|_0 &= \dot\psi\,\mathbf k_1\times\left(I_2\,\dot\psi\cos\theta\,\mathbf z_3\right) = I_2\,\dot\psi^2\cos\theta\left(\mathbf k_1\times\mathbf z_3\right) \quad &\text{(Poisson for a vector fixed in $\mathcal B_3$, which turns about $\mathbf k_1$ only)} \\
> \mathbf k_1\times\mathbf z_3 &= \left(\sin\theta\,\mathbf x_3 + \cos\theta\,\mathbf z_3\right)\times\mathbf z_3 = -\sin\theta\,\mathbf y_2 \quad &\text{($\mathbf x_3\times\mathbf z_3 = -\mathbf y_2$)} \\
> \mathbf M_G &= -R\,mg\sin\theta\,\mathbf y_2 \quad &\text{(part (d) with $N = mg$ and no friction)} \\
> -\tfrac14 mR^2\,\dot\psi^2\cos\theta\sin\theta &= -mgR\sin\theta \quad &\text{(equate the components along $\mathbf y_2$)}
> \end{aligned}$$
>
> $$\boxed{\dot\psi^2 = \frac{4g}{R\cos\theta} = \frac{4g}{h}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$
> **Meaning:** the gyroscopic argument, with no Euler angle derivative to expand, gives the same relation as part (f).

**Limiting cases and consistency:**

* **Upright coin.** As $h$ tends to $R$, $\theta$ and $r$ tend to zero: the coin stands on its rim at $O$ and spins about its vertical diameter, with the rate of $\psi$ tending to $2\sqrt{g/R}$, the lowest rate allowed by the relation; for the upright coin itself the tipping moment vanishes and any rate is possible.
* **Flat coin.** As $h$ tends to zero the rate of $\psi$ grows without bound while the energy, three halves of $mgh$, tends to zero: in the ideal model the rate of $\psi$ grows without bound as the energy is drained (an **extension**: whether this happens in finite time depends on the dissipation law, which the course does not cover).
* **Numbers.** For $R$ equal to 0.04 m and $h$ equal to 0.01 m, the rate of $\psi$ is $\sqrt{4\cdot 9.81/0.01}$, about 62.6 rad/s (about 10 turns per second), with $\theta$ about 75.5 deg.
* **Dimensions.** Every Newton equation is in N, every Euler equation in N m; both rolling conditions are velocities.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Euler's disk in the steady motion of part (f) (RB-28)", "intro": "Sample values from the numbers of the limiting cases: R = 0.04 m and h = 0.01 m, with m = 1 kg and g = 9.81 m/s². The default is the steady motion of part (f): β = 0, G at rest on the vertical through O at the height h, so θ = arccos(h/R) ≈ 75.5°, with ψ = 0 (C on the axis x0), the rate of ψ equal to √(4g/h) and the spin δ̇ = −ψ̇ sin θ. The origin of the left view is G and the disk is the coin; the plane is not drawn. The archetype uses 3-1-3 angles with the axis k3 along the normal x3 of the coin: the coin is reached with precession ψ + 90°, nutation 90° − θ and spin δ, so the sliders show those values. Q is the contact point C: its velocity ω × GC is zero, because ω lies along CG. The rates drawn are those of the default tilt; the readouts of part (f) give the steady motion at the tilt of the slider.", "params": {"sequence": "313", "shape": "disk", "R": 0.04, "psidot": 62.64183905, "thetadot": 0, "phidot": -60.6527031848511, "px": 0, "py": -0.04, "pz": 0, "extent": 0.07, "m": 1.0, "g": 9.81}, "defaults": {"psi": 90, "theta": 14.4775, "phi": 0}, "sliders": {"psi": {"label": "ψ + 90° (as precession)"}, "theta": {"label": "90° − θ (as nutation)", "min": 0, "max": 89, "step": 0.01}, "phi": {"label": "Spin δ of the coin"}}, "readouts": [{"label": "Tilt θ of the statement, 90° − nutation", "expr": "deg(pi/2 - theta)", "unit": "deg", "digits": 2}, {"label": "(f) h = R cos θ", "expr": "R*sin(theta)", "unit": "m", "digits": 5}, {"label": "(f) r = √(R² − h²)", "expr": "R*cos(theta)", "unit": "m", "digits": 5}, {"label": "(f) Steady rate ψ̇ = √(4g/h)", "expr": "sqrt(4*g/(R*sin(theta)))", "unit": "rad/s", "digits": 3}, {"label": "(f) Spin δ̇ = −ψ̇ sin θ", "expr": "-sqrt(4*g/(R*sin(theta)))*cos(theta)", "unit": "rad/s", "digits": 3}, {"label": "(b) ω · x3 = δ̇ + ψ̇ sin θ (drawn rates)", "expr": "phidot + psidot*cos(theta)", "unit": "rad/s", "digits": 3}, {"label": "(b) ω · z3 = ψ̇ cos θ (drawn rates)", "expr": "psidot*sin(theta)", "unit": "rad/s", "digits": 3}, {"label": "(f) N = m g, F_x = F_y = 0", "expr": "m*g", "unit": "N", "digits": 3}, {"label": "T0 = ½ ω · H_G = (mR²/8) ψ̇² cos²θ (G at rest)", "expr": "m*R^2/8*psidot^2*sin(theta)^2", "unit": "J", "digits": 5}, {"label": "(e) E0 = T0 + m g R cos θ (= (3/2) m g h)", "expr": "m*R^2/8*psidot^2*sin(theta)^2 + m*g*R*sin(theta)", "unit": "J", "digits": 5}, {"label": "Upright limit of the rate, 2√(g/R)", "expr": "2*sqrt(g/R)", "unit": "rad/s", "digits": 3}]}

---

