---
type: problem
subject: Engineering Mechanics
unit: 7
id: rb-38
title: "Problem RB-38: Disk on hanging axle"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-38: Disk on hanging axle"
heading_solution: "Problem RB-38: Disk on hanging axle"
tags: [engineering-mechanics, problem, topic-7]
---
# Problem RB-38: Disk on hanging axle

## Statement

We consider a heavy, homogeneous, axisymmetric rigid body b of mass $m$. The body point A hangs from a fixed point O on the ceiling with a massless, inextensible string of length $\ell$, as shown in the figure. We know that the string always remains tense. The center of mass G of b is located a distance $\ell$ from A, and is constrained to move along the vertical that passes through O. We define the inertial reference frame $S_0$ with center on O. We introduce the angle $\psi$ between the OAG plane and the $Oy_0z_0$ plane. We define the the [sic] auxiliary reference frame $S_1$ as shown in the figure, so that the segment AG is contained in the $Gy_1z_1$ plane. We introduce the angle $\theta$ between the string OA and the axis of the body AG, and we define the auxiliary reference frame $S_2$ so that $\boldsymbol{j}_2$ points in the AG direction. Finally, we define the body-fixed reference frame $S_b$ and the angle $\varphi$, which represents the spin of the rigid body about the $\boldsymbol{j}_2$ vector, such that when $\varphi = 0$, $S_b$ coincides with $S_2$. The tensor of inertia of the rigid body about G expressed in the basis of $S_b$ is:

$$ \overline{\overline{I}}_G = \begin{bmatrix} A & 0 & 0 \\ 0 & B & 0 \\ 0 & 0 & A \end{bmatrix}_b , $$

where $A = 3B = 6m\ell^2$.

* **(a)** How many configuration degrees of freedom does this system have? Justify your answer.
* **(b)** Give the expressions of the unit vectors of $S_1$ in terms of those of $S_0$, the unit vectors of $S_2$ in terms of those of $S_1$, and the unit vectors of $S_b$ in terms of those of $S_2$.
* **(c)** Find the general expression for the position, velocity, and acceleration of G, and the angular velocity and acceleration of b, with respect to $S_0$, in terms of $\psi$, $\theta$ and their derivatives.
* **(d)** Identify all the forces/torques acting on b and reduce them to a single resultant force and a single resultant torque at G.
* **(e)** Write down a system of (differential) equations that allows solving for the time evolution of all unknowns in the problem.
* **(f)** What is the condition that $\dot{\psi}$ and $\dot{\varphi}$ must satisfy for the nutation angle $\theta$ to be constant in time?
* **(g)** Find three first integrals of motion (i.e., equations that do not depend on second derivatives). Justify your procedure.

![[attachments/EM/T7-RB38-figure.png]]
*Figure: Axisymmetric body b hanging from $O$ by the string $OA$ of length $\ell$, with the centre of mass $G$ on the vertical through $O$, the frames $S_0$ ($\boldsymbol{i}_0$, $\boldsymbol{j}_0$, $\boldsymbol{k}_0$), $S_1$, $S_2$ and $S_b$, the gravity $\boldsymbol{g}$ and the angles $\psi$ and $\theta$ (the spin angle $\varphi$ is not drawn). Source: Problems.pdf, p. 67.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a heavy homogeneous axisymmetric body $b$ of mass $m$ (an axle with a disk at its lower end, read from the figure). Its point $A$ hangs from the fixed point $O$ of the ceiling by a massless inextensible string of length $\ell$, always taut. The centre of mass $G$ lies on the symmetry axis at the distance $\ell$ from $A$ and is constrained to the vertical through $O$. Gravity acts along $-\mathbf k_0$.
* **Guide of G:** the statement does not say how $G$ is kept on the vertical; it is modelled as a smooth guide acting at $G$ (for instance a ring sliding on a vertical rod), which applies a horizontal force and no torque.
* **Fixed frame:** $S_0\{O; \mathbf i_0, \mathbf j_0, \mathbf k_0\}$, with $\mathbf k_0$ vertical upwards. It is inertial.
* **Frame of the plane OAG:** $S_1\{G; \mathbf i_1, \mathbf j_1, \mathbf k_1\}$, obtained by turning $S_0$ by $\psi$ about $\mathbf k_0$, so that the segment $AG$ lies in the plane $Gy_1z_1$; $\mathbf k_1$ coincides with $\mathbf k_0$.
* **Axle frame:** $S_2\{G; \mathbf i_2, \mathbf j_2, \mathbf k_2\}$, with $\mathbf i_2$ equal to $\mathbf i_1$ and $\mathbf j_2$ along $AG$ (from $A$ to $G$).
* **Body frame:** $S_b\{G; \mathbf i_b, \mathbf j_b, \mathbf k_b\}$, obtained from $S_2$ by the spin $\varphi$ about $\mathbf j_2$; principal axes, with the symmetry axis along $\mathbf j_b$.
* **Coordinates:** the angle $\psi$ of the plane $OAG$, the angle $\theta$ at $A$ between the string $AO$ and the axis $AG$, and the spin $\varphi$.
* **Units:** lengths in m, angles in rad, forces in N.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass | $m$ | kg |
| String length; distance $AG$ | $\ell$; $\ell$ | m |
| Inertia tensor about $G$ | $\mathrm{diag}(A, B, A)$ in $\mathcal B_b$, with $A = 3B = 6m\ell^2$ | kg m$^2$ |
| Gravity | $g$, along $-\mathbf k_0$ | m/s$^2$ |

> [!derivation] Part (a): degrees of freedom
> **Law:** counting of coordinates and holonomic constraints of a rigid body
> **Source:** Notes.pdf, Sec. 9.3; [Lecture 7, Slide 13]; Problems.pdf, p. 67
>
> $$\begin{aligned}
> n_{\text{DOF}} &= 6 - 2 - 1 \quad &\text{(six for a free body; $G$ on a vertical line removes two horizontal coordinates; the taut string fixes the distance $OA$)} \\
> &= 3 \quad &\text{(subtract)} \\
> n_{\text{unknowns}} &= 3 + 1 + 2 = 6 \quad &\text{(the angles, the tension $T$, two horizontal guide components)}
> \end{aligned}$$
>
> $$\boxed{3 \text{ degrees of freedom: } \psi, \ \theta, \ \varphi}$$
>
> **Units:** pure numbers
> **Meaning:** once $\theta$ is known the height of $G$ follows from the string (next box), so the position of the body is given by the three angles; six unknowns need the six Newton-Euler equations.

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb38-triangle.svg]]

> [!derivation] Geometry of the isosceles triangle OAG
> **Law:** right triangles obtained by the altitude of an isosceles triangle
> **Source:** Notes.pdf, Sec. 7.4; Problems.pdf, p. 67
>
> The triangle $OAG$ has $OA$ and $AG$ both equal to $\ell$ and the angle $\theta$ at $A$. The altitude from $A$ meets $OG$ at its midpoint $M$ and splits it into two equal right triangles, each with hypotenuse $\ell$ and the angle $\theta/2$ at $A$; the leg $AM$ is horizontal (adjacent to $\theta/2$) and the leg $MG$ vertical (opposite to it). Write $c$ and $s$ for the cosine and sine of $\theta/2$.
>
> $$\begin{aligned}
> AM &= \ell\cos\tfrac{\theta}{2} = \ell\,c, \qquad MG = OM = \ell\sin\tfrac{\theta}{2} = \ell\,s \quad &\text{(adjacent and opposite legs, hypotenuse $\ell$)} \\
> OG &= OM + MG = 2\ell\sin\tfrac{\theta}{2} \quad &\text{(G below O on the vertical)} \\
> \widehat{(AG, \text{horizontal})} &= \frac{\theta}{2} \quad &\text{(the axis descends from $A$ to $G$ at the angle of the triangle at $A$, measured from the horizontal leg $AM$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = -2\ell\sin\tfrac{\theta}{2}\,\mathbf k_0, \qquad AG \text{ descends at } \tfrac{\theta}{2} \text{ below the horizontal}}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** the string fixes the depth of $G$ through $\theta$; for $\theta$ equal to $\pi$ the string and the axis are aligned on the vertical and $G$ is at its lowest point, $2\ell$ below $O$.

![[attachments/EM-SOL/rb38-psi.svg]]

> [!derivation] Part (b): S1 from S0, rotation psi about k0
> **Law:** simple rotation about the third axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 1.20; [Lecture 7, Slide 12]
>
> View from above with $\mathbf k_0$ out of the paper (⊙), $\mathbf i_0$ to the right and $\mathbf j_0$ up; positive $\psi$ is counterclockwise, from the plane $Oy_0z_0$ to the plane $OAG$.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0 \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf i_0$, opposite leg along $\mathbf j_0$)} \\
> \mathbf j_1 &= -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0 \quad &\text{($\mathbf j_0$ turned counterclockwise about $\mathbf k_0$ (⊙) leans to negative $\mathbf i_0$)} \\
> \mathbf k_1 &= \mathbf k_0 \quad &\text{(the rotation axis does not move)} \\
> \det[{}_0R_1] &= \cos^2\psi + \sin^2\psi = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi & 0 \cr \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0, \qquad \mathbf k_1 = \mathbf k_0}$$
>
> **Units:** dimensionless
> **Meaning:** $\mathbf j_1$ is the horizontal direction of the plane $OAG$, pointing from $A$'s side to $G$'s side; $\mathbf i_1$ is normal to that plane.

![[attachments/EM-SOL/rb38-tilt.svg]]

> [!derivation] Part (b): S2 from S1, rotation by minus theta/2 about i1
> **Law:** simple rotation about the first axis; the axis $\mathbf j_2$ along $AG$
> **Source:** Notes.pdf, Eq. 1.18; Notes.pdf, Eq. 1.15; [Lecture 7, Slide 12]
>
> View with $\mathbf i_1$ out of the paper (⊙), $\mathbf j_1$ to the right and $\mathbf k_1$ up (because $\mathbf j_1\times\mathbf k_1$ is $\mathbf i_1$). The axis $AG$ descends to the right at $\theta/2$ below $\mathbf j_1$ (triangle box), so $S_2$ is $S_1$ turned clockwise by $\theta/2$: a rotation by $-\theta/2$ about $\mathbf i_1$.
>
> $$\begin{aligned}
> \mathbf j_2 &= \cos\tfrac{\theta}{2}\,\mathbf j_1 - \sin\tfrac{\theta}{2}\,\mathbf k_1 \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf j_1$; opposite leg downwards, along $-\mathbf k_1$, because the turn is clockwise)} \\
> \mathbf k_2 &= \sin\tfrac{\theta}{2}\,\mathbf j_1 + \cos\tfrac{\theta}{2}\,\mathbf k_1 \quad &\text{($\mathbf k_1$ turned clockwise leans to positive $\mathbf j_1$)} \\
> \mathbf i_2 &= \mathbf i_1 \quad &\text{(the rotation axis does not move)} \\
> [{}_1R_2] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & c & s \cr 0 & -s & c \end{bmatrix} \quad &\text{(columns: $\mathbf i_2$, $\mathbf j_2$, $\mathbf k_2$ in $\mathcal B_1$)} \\
> \det[{}_1R_2] &= 1\cdot\left(c^2 + s^2\right) = 1 \quad &\text{(expand along the first row)} \\
> [{}_1R_2][{}_1R_2]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & c^2 + s^2 & -cs + sc \cr 0 & -sc + cs & s^2 + c^2 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf j_1 &= c\,\mathbf j_2 + s\,\mathbf k_2, \qquad \mathbf k_1 = -s\,\mathbf j_2 + c\,\mathbf k_2 \quad &\text{(inverse change: rows of $[{}_1R_2]$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_2 = \mathbf i_1, \qquad \mathbf j_2 = \cos\tfrac{\theta}{2}\,\mathbf j_1 - \sin\tfrac{\theta}{2}\,\mathbf k_1, \qquad \mathbf k_2 = \sin\tfrac{\theta}{2}\,\mathbf j_1 + \cos\tfrac{\theta}{2}\,\mathbf k_1}$$
>
> **Units:** dimensionless
> **Meaning:** the minus sign comes from the clockwise sense of the turn in a view with $\mathbf i_1$ out of the paper: the axis points down and to the right, as the figure draws $\mathbf j_2$, and $\mathbf k_2$ up and to the right.

![[attachments/EM-SOL/rb38-spin.svg]]

> [!derivation] Part (b): Sb from S2, rotation phi about j2
> **Law:** simple rotation about the second axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 1.19; Notes.pdf, Sec. 9.2.1; [Lecture 7, Slide 12]
>
> View with $\mathbf j_2$ out of the paper (⊙), $\mathbf k_2$ to the right and $\mathbf i_2$ up (because $\mathbf k_2\times\mathbf i_2$ is $\mathbf j_2$); positive $\varphi$ is counterclockwise.
>
> $$\begin{aligned}
> \mathbf k_b &= \cos\varphi\,\mathbf k_2 + \sin\varphi\,\mathbf i_2 \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf k_2$, opposite leg along $\mathbf i_2$)} \\
> \mathbf i_b &= \cos\varphi\,\mathbf i_2 - \sin\varphi\,\mathbf k_2 \quad &\text{($\mathbf i_2$, pointing up, turned counterclockwise about $\mathbf j_2$ (⊙) leans to negative $\mathbf k_2$)} \\
> \mathbf j_b &= \mathbf j_2 \quad &\text{(the rotation axis does not move)} \\
> \det[{}_2R_b] &= \det\begin{bmatrix} \cos\varphi & 0 & \sin\varphi \cr 0 & 1 & 0 \cr -\sin\varphi & 0 & \cos\varphi \end{bmatrix} = \cos^2\varphi + \sin^2\varphi = 1 \quad &\text{(columns $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_b$; expand along the second row)} \\
> \mathbf i_b\cdot\mathbf k_b &= \cos\varphi\sin\varphi - \sin\varphi\cos\varphi = 0 \quad &\text{(orthogonal columns of unit norm: the product by the transpose is the identity)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_b = \cos\varphi\,\mathbf i_2 - \sin\varphi\,\mathbf k_2, \qquad \mathbf j_b = \mathbf j_2, \qquad \mathbf k_b = \sin\varphi\,\mathbf i_2 + \cos\varphi\,\mathbf k_2}$$
>
> **Units:** dimensionless
> **Meaning:** for $\varphi$ equal to zero $S_b$ coincides with $S_2$, as the statement requires; the spin moves no point of the axis.

> [!derivation] Part (c): position, velocity and acceleration of G; the string constraint
> **Law:** time derivatives in $S_0$ with the chain and product rules; distance constraint of the string
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 9.3; [Lecture 7, Slide 6]
>
> $$\begin{aligned}
> \mathbf r_0^G &= -2\ell\sin\tfrac{\theta}{2}\,\mathbf k_0 \quad &\text{(triangle box)} \\
> \mathbf v_0^G &= -2\ell\cos\tfrac{\theta}{2}\cdot\frac{\dot\theta}{2}\,\mathbf k_0 = -\ell\cos\tfrac{\theta}{2}\,\dot\theta\,\mathbf k_0 \quad &\text{(chain rule: derivative of the sine times the derivative of $\theta/2$)} \\
> \mathbf a_0^G &= \left(-\ell\cos\tfrac{\theta}{2}\,\ddot\theta + \frac{\ell}{2}\sin\tfrac{\theta}{2}\,\dot\theta^2\right)\mathbf k_0 \quad &\text{(product rule and chain rule)} \\
> \mathbf r_0^A &= \mathbf r_0^G - \ell\,\mathbf j_2 = -2\ell s\,\mathbf k_1 - \ell\left(c\,\mathbf j_1 - s\,\mathbf k_1\right) = -\ell c\,\mathbf j_1 - \ell s\,\mathbf k_1 \quad &\text{(A is $\ell$ behind G along the axis)} \\
> \left|\mathbf r_0^A\right|^2 &= \ell^2\left(c^2 + s^2\right) = \ell^2 \quad &\text{(the string length is satisfied identically)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = -2\ell\sin\tfrac{\theta}{2}\,\mathbf k_0, \qquad \mathbf v_0^G = -\ell\cos\tfrac{\theta}{2}\,\dot\theta\,\mathbf k_0, \qquad \mathbf a_0^G = \ell\left(\tfrac12\sin\tfrac{\theta}{2}\,\dot\theta^2 - \cos\tfrac{\theta}{2}\,\ddot\theta\right)\mathbf k_0}$$
>
> **Units:** $[\mathrm L]$, $[\mathrm{L\,T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$
> **Meaning:** $G$ moves only vertically, as the guide requires; it goes down when $\theta$ opens. The choice of coordinates builds both constraints in, so no constraint equation is left over.

> [!derivation] Part (c): angular velocity and angular acceleration
> **Law:** additivity of angular velocities; derivative through the moving frame $S_2$
> **Source:** Notes.pdf, Eq. 3.14; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 9.21; [Lecture 7, Slide 12]
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \dot\psi\,\mathbf k_0, \qquad \boldsymbol\omega_{21} = -\frac{\dot\theta}{2}\,\mathbf i_1, \qquad \boldsymbol\omega_{b2} = \dot\varphi\,\mathbf j_2 \quad &\text{(each simple rotation: the rate of its angle along its axis; the tilt angle is $-\theta/2$)} \\
> \boldsymbol\omega_{20} &= -\frac{\dot\theta}{2}\,\mathbf i_2 + \dot\psi\left(-s\,\mathbf j_2 + c\,\mathbf k_2\right) \quad &\text{(Eq. 3.14; $\mathbf k_0 = \mathbf k_1$ from the inverse change)} \\
> \boldsymbol\omega_{b0} &= \boldsymbol\omega_{20} + \dot\varphi\,\mathbf j_2 = -\frac{\dot\theta}{2}\,\mathbf i_2 + \left(\dot\varphi - \dot\psi\,s\right)\mathbf j_2 + \dot\psi\,c\,\mathbf k_2 \quad &\text{(Eq. 3.14 again)} \\
> \boldsymbol\alpha_{b0} &= \left.\frac{d\boldsymbol\omega_{b0}}{dt}\right|_2 + \boldsymbol\omega_{20}\times\dot\varphi\,\mathbf j_2 \quad &\text{(Eq. 3.8; $\boldsymbol\omega_{20}\times\boldsymbol\omega_{20} = \mathbf 0$)} \\
> \left.\frac{d\boldsymbol\omega_{b0}}{dt}\right|_2 &= -\frac{\ddot\theta}{2}\,\mathbf i_2 + \left(\ddot\varphi - \ddot\psi\,s - \frac12\dot\psi\,\dot\theta\,c\right)\mathbf j_2 + \left(\ddot\psi\,c - \frac12\dot\psi\,\dot\theta\,s\right)\mathbf k_2 \quad &\text{(product rule; chain rule on $s$ and $c$, each brings $\dot\theta/2$)} \\
> \boldsymbol\omega_{20}\times\dot\varphi\,\mathbf j_2 &= \dot\varphi\left(-\frac{\dot\theta}{2}\,\mathbf i_2\times\mathbf j_2 + \dot\psi\,c\,\mathbf k_2\times\mathbf j_2\right) = -\dot\varphi\,\dot\psi\,c\,\mathbf i_2 - \frac12\dot\varphi\,\dot\theta\,\mathbf k_2 \quad &\text{($\mathbf i_2\times\mathbf j_2 = \mathbf k_2$, $\mathbf k_2\times\mathbf j_2 = -\mathbf i_2$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \boldsymbol\omega_{b0} = -\frac{\dot\theta}{2}\,\mathbf i_2 + \left(\dot\varphi - \dot\psi\sin\tfrac{\theta}{2}\right)\mathbf j_2 + \dot\psi\cos\tfrac{\theta}{2}\,\mathbf k_2 \\ \boldsymbol\alpha_{b0} = -\left(\frac{\ddot\theta}{2} + \dot\varphi\,\dot\psi\cos\tfrac{\theta}{2}\right)\mathbf i_2 + \left(\ddot\varphi - \ddot\psi\sin\tfrac{\theta}{2} - \frac12\dot\psi\,\dot\theta\cos\tfrac{\theta}{2}\right)\mathbf j_2 + \left(\ddot\psi\cos\tfrac{\theta}{2} - \frac12\dot\psi\,\dot\theta\sin\tfrac{\theta}{2} - \frac12\dot\varphi\,\dot\theta\right)\mathbf k_2 \end{gathered}}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ and $[\mathrm{T^{-2}}]$
> **Meaning:** the component along the axis, $\dot\varphi - \dot\psi\sin(\theta/2)$, is the total spin; the axis itself turns with the precession and with half the rate of $\theta$.

### Center of Mass and Inertia Tensor

> [!derivation] The inertia tensor in the axle basis (axisymmetry)
> **Law:** change of basis of the inertia tensor by the rotation about the symmetry axis
> **Source:** Notes.pdf, Eq. 10.41; Notes.pdf, Eq. 1.16; [Lecture 8, Slide 13]
>
> The tensor is given by the statement; $G$ is on the symmetry axis. With $c_\varphi$, $s_\varphi$ the cosine and sine of $\varphi$:
>
> $$\begin{aligned}
> [\bar{\bar I}_G]_{22} &= [{}_2R_b]\,\mathrm{diag}(A, B, A)\,[{}_2R_b]^T \quad &\text{(Eq. 10.41)} \\
> &= \begin{bmatrix} A\left(c_\varphi^2 + s_\varphi^2\right) & 0 & A\left(-c_\varphi s_\varphi + s_\varphi c_\varphi\right) \cr 0 & B & 0 \cr A\left(-s_\varphi c_\varphi + c_\varphi s_\varphi\right) & 0 & A\left(s_\varphi^2 + c_\varphi^2\right) \end{bmatrix} \quad &\text{(row by column twice)}
> \end{aligned}$$
>
> $$\boxed{[\bar{\bar I}_G]_{22} = \mathrm{diag}(A, B, A) = m\ell^2\,\mathrm{diag}(6, 2, 6), \text{ constant}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the two transverse moments are equal, so the tensor does not change with the spin and the dynamics can be written in the axle basis $\mathcal B_2$, which does not spin with the body.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum about $G$; kinetic energy decomposed at $G$
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]; [Lecture 9, Slide 9]
>
> Write $\omega_s$ for the total spin, the component of the angular velocity along $\mathbf j_2$.
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = -m\ell\cos\tfrac{\theta}{2}\,\dot\theta\,\mathbf k_0 \quad &\text{(Eq. 11.3)} \\
> [\mathbf H_{G,0}]_2 &= \begin{bmatrix} A & 0 & 0 \cr 0 & B & 0 \cr 0 & 0 & A \end{bmatrix}\begin{bmatrix} -\dot\theta/2 \cr \omega_s \cr \dot\psi\,c \end{bmatrix} = \begin{bmatrix} -A\,\dot\theta/2 \cr B\,\omega_s \cr A\,\dot\psi\,c \end{bmatrix} \quad &\text{(Eq. 11.12 in $\mathcal B_2$; row by column)} \\
> T_0 &= \frac12\,m\ell^2c^2\dot\theta^2 + \frac12\left[A\left(\frac{\dot\theta^2}{4} + \dot\psi^2c^2\right) + B\,\omega_s^2\right] \quad &\text{(Eq. 11.31)} \\
> &= \frac{m\ell^2}{2}\left[\left(c^2 + \frac32\right)\dot\theta^2 + 6\,\dot\psi^2c^2 + 2\,\omega_s^2\right] \quad &\text{($A = 6m\ell^2$, $B = 2m\ell^2$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G,0} = -\frac A2\,\dot\theta\,\mathbf i_2 + B\,\omega_s\,\mathbf j_2 + A\,\dot\psi\cos\tfrac{\theta}{2}\,\mathbf k_2, \qquad T_0 = \frac{m\ell^2}{2}\left[\left(\cos^2\tfrac{\theta}{2} + \frac32\right)\dot\theta^2 + 6\,\dot\psi^2\cos^2\tfrac{\theta}{2} + 2\,\omega_s^2\right], \qquad \omega_s = \dot\varphi - \dot\psi\sin\tfrac{\theta}{2}}$$
>
> **Units:** kg m/s, kg m$^2$/s, J
> **Meaning:** the vertical motion of $G$ adds the term in the squared cosine to the inertia of the nutation.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb38-fbd.svg]]

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf k_0$ | applied, conservative |
| String tension | $A$ | $T\,\mathbf e_{AO}$, $T \geq 0$ unknown, $\mathbf e_{AO}$ the unit vector from $A$ to $O$ | constraint |
| Guide reaction | $G$ | $N_1\,\mathbf i_1 + N_2\,\mathbf j_1$ (horizontal), unknown | constraint (smooth, no torque) |

> [!derivation] Part (d): direction of the string and reduction of the forces at G
> **Law:** a taut string pulls its end towards the fixed point; resultant and moment about $G$ by its determinant
> **Source:** Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 12.15; [Lecture 10, Slide 10]
>
> $$\begin{aligned}
> \mathbf e_{AO} &= \frac{\mathbf r_0^O - \mathbf r_0^A}{\ell} = c\,\mathbf j_1 + s\,\mathbf k_1 \quad &\text{(position of $A$ from the kinematics box)} \\
> &= c\left(c\,\mathbf j_2 + s\,\mathbf k_2\right) + s\left(-s\,\mathbf j_2 + c\,\mathbf k_2\right) = \left(c^2 - s^2\right)\mathbf j_2 + 2sc\,\mathbf k_2 \quad &\text{(inverse change of the tilt box)} \\
> &= \cos\theta\,\mathbf j_2 + \sin\theta\,\mathbf k_2 \quad &\text{(double-angle formulas: the string makes the angle $\theta$ with the axis)} \\
> \mathbf F &= -mg\,\mathbf k_1 + T\left(c\,\mathbf j_1 + s\,\mathbf k_1\right) + N_1\,\mathbf i_1 + N_2\,\mathbf j_1 \quad &\text{(sum of the forces of the table, in $\mathcal B_1$)} \\
> \mathbf M_G &= \mathbf r_G^A\times T\,\mathbf e_{AO} = \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr 0 & -\ell & 0 \cr 0 & T\cos\theta & T\sin\theta \end{vmatrix} = -\ell\,T\sin\theta\,\mathbf i_2 \quad &\text{(weight and guide act at $G$; expand along the first row)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = N_1\,\mathbf i_1 + \left(N_2 + T\cos\tfrac{\theta}{2}\right)\mathbf j_1 + \left(T\sin\tfrac{\theta}{2} - mg\right)\mathbf k_1, \qquad \mathbf M_G = -\ell\,T\sin\theta\,\mathbf i_2}$$
>
> **Units:** N and N m
> **Meaning:** the only torque about $G$ comes from the string, with the arm $\ell\sin\theta$ (the distance from $G$ to the line $AO$); it is horizontal, along $\mathbf i_2$, normal to the plane $OAG$.

> [!derivation] Part (e): force equation
> **Law:** Newton's second law for the centre of mass
> **Source:** Notes.pdf, Eq. 12.8; [Lecture 10, Slide 4]
>
> $$\begin{aligned}
> 0 &= N_1 \quad &\text{($\mathbf i_1$ component: $G$ has no horizontal acceleration)} \\
> 0 &= N_2 + T\cos\tfrac{\theta}{2} \quad &\text{($\mathbf j_1$ component)} \\
> m\ell\left(\tfrac12\sin\tfrac{\theta}{2}\,\dot\theta^2 - \cos\tfrac{\theta}{2}\,\ddot\theta\right) &= T\sin\tfrac{\theta}{2} - mg \quad &\text{($\mathbf k_1$ component, with the acceleration of $G$)}
> \end{aligned}$$
>
> $$\boxed{N_1 = 0, \qquad N_2 = -T\cos\tfrac{\theta}{2}, \qquad T = \frac{m}{\sin\tfrac{\theta}{2}}\left(g - \ell\cos\tfrac{\theta}{2}\,\ddot\theta + \frac{\ell}{2}\sin\tfrac{\theta}{2}\,\dot\theta^2\right)}$$
>
> **Units:** N
> **Meaning:** the guide only cancels the horizontal pull of the string; the vertical part of the tension carries the weight plus the force that accelerates $G$ vertically.

> [!derivation] Part (e): moment equation about G in the axle basis
> **Law:** moment equation about the centre of mass; derivative through the frame $S_2$
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 12.20; [Lecture 10, Slide 13]
>
> The pole is $G$ (the extra term of Eq. 12.13 vanishes for it); $G$ moves, so a fixed point would not do, and $G$ is where the weight and the guide act. The derivative goes through $S_2$, where the tensor is constant.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_2 &= -\frac A2\,\ddot\theta\,\mathbf i_2 + B\,\dot\omega_s\,\mathbf j_2 + A\left(\ddot\psi\,c - \frac12\dot\psi\,\dot\theta\,s\right)\mathbf k_2 \quad &\text{(product and chain rules)} \\
> \boldsymbol\omega_{20}\times\mathbf H_{G,0} &= \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr -\dot\theta/2 & -\dot\psi\,s & \dot\psi\,c \cr -A\,\dot\theta/2 & B\,\omega_s & A\,\dot\psi\,c \end{vmatrix} \quad &\text{(vector product)} \\
> &= \left(-A\,\dot\psi^2sc - B\,\omega_s\dot\psi\,c\right)\mathbf i_2 + \left(-\frac A2\,\dot\psi\,\dot\theta\,c + \frac A2\,\dot\psi\,\dot\theta\,c\right)\mathbf j_2 + \left(-\frac B2\,\omega_s\dot\theta - \frac A2\,\dot\psi\,\dot\theta\,s\right)\mathbf k_2 \quad &\text{(expand along the first row; the $\mathbf j_2$ bracket is zero)} \\
> -\frac A2\,\ddot\theta - A\,\dot\psi^2sc - B\,\omega_s\dot\psi\,c &= -\ell\,T\sin\theta \quad &\text{(Eq. 12.13, $\mathbf i_2$ component)} \\
> B\,\dot\omega_s &= 0 \quad &\text{($\mathbf j_2$ component)} \\
> A\left(\ddot\psi\,c - \dot\psi\,\dot\theta\,s\right) - \frac B2\,\omega_s\dot\theta &= 0 \quad &\text{($\mathbf k_2$ component)}
> \end{aligned}$$
>
> $$\boxed{-\frac A2\,\ddot\theta - A\,\dot\psi^2\sin\tfrac{\theta}{2}\cos\tfrac{\theta}{2} - B\,\omega_s\dot\psi\cos\tfrac{\theta}{2} = -\ell\,T\sin\theta, \qquad \dot\omega_s = 0, \qquad A\left(\ddot\psi\cos\tfrac{\theta}{2} - \dot\psi\,\dot\theta\sin\tfrac{\theta}{2}\right) = \frac B2\,\omega_s\dot\theta}$$
>
> **Units:** N m in every term
> **Meaning:** the string turns the body about the normal to the plane $OAG$; there is no torque along the axis (so the spin is constant) nor along $\mathbf k_2$.

> [!derivation] Part (e): the complete system, with the tension eliminated
> **Law:** substitution of the force equation into the moment equation
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 8]
>
> $$\begin{aligned}
> \ell\,T\sin\theta &= 2\ell\,s\,c\cdot\frac{m}{s}\left(g - \ell\,c\,\ddot\theta + \frac{\ell}{2}\,s\,\dot\theta^2\right) = 2m\ell\,c\left(g - \ell\,c\,\ddot\theta + \frac{\ell}{2}\,s\,\dot\theta^2\right) \quad &\text{($\sin\theta = 2sc$; tension from the force box)} \\
> -3m\ell^2\ddot\theta - 6m\ell^2\dot\psi^2sc - 2m\ell^2\omega_s\dot\psi\,c &= -2m\ell\,c\,g + 2m\ell^2c^2\ddot\theta - m\ell^2sc\,\dot\theta^2 \quad &\text{($\mathbf i_2$ equation with $A = 6m\ell^2$, $B = 2m\ell^2$)} \\
> \left(3 + 2c^2\right)\ddot\theta - sc\,\dot\theta^2 + 6\,\dot\psi^2sc + 2\,\omega_s\dot\psi\,c - \frac{2g}{\ell}\,c &= 0 \quad &\text{(divide by $-m\ell^2$; collect)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \left(3 + 2\cos^2\tfrac{\theta}{2}\right)\ddot\theta - \sin\tfrac{\theta}{2}\cos\tfrac{\theta}{2}\,\dot\theta^2 + 6\,\dot\psi^2\sin\tfrac{\theta}{2}\cos\tfrac{\theta}{2} + 2\,\omega_s\dot\psi\cos\tfrac{\theta}{2} = \frac{2g}{\ell}\cos\tfrac{\theta}{2} \\ \dot\omega_s = 0, \qquad \omega_s = \dot\varphi - \dot\psi\sin\tfrac{\theta}{2} \\ 3\left(\ddot\psi\cos\tfrac{\theta}{2} - \dot\psi\,\dot\theta\sin\tfrac{\theta}{2}\right) = \frac12\,\omega_s\dot\theta \\ T = \frac{m}{\sin\tfrac{\theta}{2}}\left(g - \ell\cos\tfrac{\theta}{2}\,\ddot\theta + \frac{\ell}{2}\sin\tfrac{\theta}{2}\,\dot\theta^2\right), \qquad N_1 = 0, \qquad N_2 = -T\cos\tfrac{\theta}{2} \end{gathered}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ in the three equations of motion; N for the reactions
> **Meaning:** three second-order equations for $\psi$, $\theta$, $\varphi$ and three algebraic ones for the reactions: six equations for the six unknowns. The model holds while the tension stays positive.

#### Part (f): constant nutation

> [!derivation] Part (f): condition for theta constant
> **Law:** the equations of motion with zero rate and acceleration of $\theta$
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.23; [Lecture 10, Slide 14]
>
> $$\begin{aligned}
> 3\,\ddot\psi\,c &= 0 \ \Rightarrow\ \dot\psi = \text{const.} \quad &\text{($\mathbf k_2$ equation with zero rate of $\theta$; $c \neq 0$ for $0 \lt \theta \lt \pi$, the range of the hanging body)} \\
> \dot\varphi &= \omega_s + \dot\psi\,s = \text{const.} \quad &\text{(constant spin and constant $\theta$)} \\
> 6\,\dot\psi^2sc + 2\left(\dot\varphi - \dot\psi\,s\right)\dot\psi\,c &= \frac{2g}{\ell}\,c \quad &\text{(nutation equation with zero rate and acceleration)} \\
> 2\,\dot\psi^2s + \dot\varphi\,\dot\psi &= \frac{g}{\ell} \quad &\text{(divide by $2c$; $6 - 2 = 4$ times $\dot\psi^2 s$, halved)}
> \end{aligned}$$
>
> $$\boxed{\dot\psi\left(\dot\varphi + 2\,\dot\psi\sin\tfrac{\theta}{2}\right) = \frac{g}{\ell}, \qquad \dot\psi, \ \dot\varphi \text{ constant}, \qquad T = \frac{mg}{\sin\tfrac{\theta}{2}}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ on both sides
> **Meaning:** a steady precession needs a precession rate of the same sign as the combination in brackets; without spin ($\dot\varphi$ zero) the precession rate is the square root of $g/(2\ell\sin(\theta/2))$. The tension is then positive, so the string stays taut.

#### Part (g): first integrals

> [!derivation] Part (g): spin and vertical angular momentum about G
> **Law:** moment equation about $G$ projected on the axis and on the fixed vertical
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 3.8; [Lecture 10, Slide 13]
>
> $$\begin{aligned}
> \omega_s &= \dot\varphi - \dot\psi\sin\tfrac{\theta}{2} = C_1 \quad &\text{($\mathbf j_2$ equation: no torque along the axis)} \\
> \frac{d}{dt}\left(\mathbf H_{G,0}\cdot\mathbf k_0\right) &= \mathbf M_G\cdot\mathbf k_0 = -\ell\,T\sin\theta\,\mathbf i_2\cdot\mathbf k_0 = 0 \quad &\text{(product rule, $\mathbf k_0$ fixed; $\mathbf i_2$ horizontal)} \\
> \mathbf H_{G,0}\cdot\mathbf k_0 &= \mathbf H_{G,0}\cdot\left(-s\,\mathbf j_2 + c\,\mathbf k_2\right) = -B\,\omega_s\,s + A\,\dot\psi\,c^2 \quad &\text{(components of $\mathbf k_0$ in $\mathcal B_2$)} \\
> \frac{d}{dt}\left(A\,\dot\psi\,c^2 - B\,\omega_s\,s\right) &= c\left[A\left(\ddot\psi\,c - \dot\psi\,\dot\theta\,s\right) - \frac B2\,\omega_s\dot\theta\right] - s\,B\,\dot\omega_s = 0 \quad &\text{(check: $c$ times the $\mathbf k_2$ equation minus $s$ times the $\mathbf j_2$ equation)}
> \end{aligned}$$
>
> $$\boxed{\dot\varphi - \dot\psi\sin\tfrac{\theta}{2} = C_1, \qquad 6\,\dot\psi\cos^2\tfrac{\theta}{2} - 2\,C_1\sin\tfrac{\theta}{2} = C_2}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ (the second divided by $m\ell^2$)
> **Meaning:** the axial spin is constant because no force has a moment about the axis through $G$; the vertical component of the angular momentum about $G$ is constant because the only torque about $G$ is horizontal. The pole $G$ is allowed because Eq. 12.13 holds about $G$ without extra term even though $G$ moves.

> [!derivation] Part (g): conservation of the mechanical energy
> **Law:** power of the constraint forces; work and energy theorem; potential of the weight
> **Source:** Notes.pdf, Eq. 12.27; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> T\,\mathbf e_{AO}\cdot\mathbf v_0^A &= -\frac{T}{\ell}\,\mathbf r_0^A\cdot\mathbf v_0^A = -\frac{T}{2\ell}\,\frac{d}{dt}\left|\mathbf r_0^A\right|^2 = 0 \quad &\text{(the string length is constant; $O$ fixed)} \\
> \left(N_1\,\mathbf i_1 + N_2\,\mathbf j_1\right)\cdot\mathbf v_0^G &= 0 \quad &\text{(horizontal force, vertical velocity)} \\
> V_0 &= mg\,z_G = -2mg\ell\sin\tfrac{\theta}{2} \quad &\text{(Eq. 12.34)} \\
> T_0 + V_0 &= E \quad &\text{(Eq. 12.33: only the weight does work)}
> \end{aligned}$$
>
> $$\boxed{\frac{m\ell^2}{2}\left[\left(\cos^2\tfrac{\theta}{2} + \frac32\right)\dot\theta^2 + 6\,\dot\psi^2\cos^2\tfrac{\theta}{2} + 2\,C_1^2\right] - 2mg\ell\sin\tfrac{\theta}{2} = E}$$
>
> **Units:** J in every term
> **Meaning:** three first integrals for three degrees of freedom: with $C_1$, $C_2$ and $E$ from the initial conditions, the precession rate follows from the second as a function of $\theta$, and then the energy gives the rate of $\theta$ as a function of $\theta$ alone. Differentiating this energy and substituting the equations of motion gives zero identically (checked symbolically).

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Degrees of freedom | 3 ($\psi$, $\theta$, $\varphi$): six, minus two for $G$ on the vertical, minus one for the taut string |
| (b) Unit vectors | $\mathbf i_1 = \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0$, $\mathbf j_1 = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0$, $\mathbf k_1 = \mathbf k_0$; $\mathbf i_2 = \mathbf i_1$, $\mathbf j_2 = \cos\tfrac{\theta}{2}\mathbf j_1 - \sin\tfrac{\theta}{2}\mathbf k_1$, $\mathbf k_2 = \sin\tfrac{\theta}{2}\mathbf j_1 + \cos\tfrac{\theta}{2}\mathbf k_1$; $\mathbf i_b = \cos\varphi\,\mathbf i_2 - \sin\varphi\,\mathbf k_2$, $\mathbf j_b = \mathbf j_2$, $\mathbf k_b = \sin\varphi\,\mathbf i_2 + \cos\varphi\,\mathbf k_2$ |
| (c) Kinematics of $G$ | $\mathbf r_0^G = -2\ell\sin\tfrac{\theta}{2}\mathbf k_0$, $\mathbf v_0^G = -\ell\cos\tfrac{\theta}{2}\dot\theta\,\mathbf k_0$, $\mathbf a_0^G = \ell(\tfrac12\sin\tfrac{\theta}{2}\dot\theta^2 - \cos\tfrac{\theta}{2}\ddot\theta)\mathbf k_0$ |
| (c) Angular velocity and acceleration | $\boldsymbol\omega_{b0} = -\tfrac{\dot\theta}{2}\mathbf i_2 + (\dot\varphi - \dot\psi\sin\tfrac{\theta}{2})\mathbf j_2 + \dot\psi\cos\tfrac{\theta}{2}\mathbf k_2$; $\boldsymbol\alpha_{b0}$ as boxed |
| (d) Forces at $G$ | $\mathbf F = N_1\mathbf i_1 + (N_2 + T\cos\tfrac{\theta}{2})\mathbf j_1 + (T\sin\tfrac{\theta}{2} - mg)\mathbf k_1$; $\mathbf M_G = -\ell T\sin\theta\,\mathbf i_2$ |
| (e) Equations | $(3 + 2\cos^2\tfrac{\theta}{2})\ddot\theta - \sin\tfrac{\theta}{2}\cos\tfrac{\theta}{2}\dot\theta^2 + 6\dot\psi^2\sin\tfrac{\theta}{2}\cos\tfrac{\theta}{2} + 2\omega_s\dot\psi\cos\tfrac{\theta}{2} = \tfrac{2g}{\ell}\cos\tfrac{\theta}{2}$; $\dot\omega_s = 0$; $3(\ddot\psi\cos\tfrac{\theta}{2} - \dot\psi\dot\theta\sin\tfrac{\theta}{2}) = \tfrac12\omega_s\dot\theta$; $T$, $N_1 = 0$, $N_2 = -T\cos\tfrac{\theta}{2}$ |
| (f) Constant $\theta$ | $\dot\psi(\dot\varphi + 2\dot\psi\sin\tfrac{\theta}{2}) = g/\ell$, with $\dot\psi$ and $\dot\varphi$ constant |
| (g) First integrals | $\dot\varphi - \dot\psi\sin\tfrac{\theta}{2} = C_1$; $6\dot\psi\cos^2\tfrac{\theta}{2} - 2C_1\sin\tfrac{\theta}{2} = C_2$; $\tfrac12 m\ell^2[(\cos^2\tfrac{\theta}{2} + \tfrac32)\dot\theta^2 + 6\dot\psi^2\cos^2\tfrac{\theta}{2} + 2C_1^2] - 2mg\ell\sin\tfrac{\theta}{2} = E$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked by consistency and limiting cases.

> [!derivation] Check: small swing about the vertical hanging position
> **Law:** energy integral expanded to second order about the equilibrium; harmonic oscillator
> **Source:** Notes.pdf, Sec. 14.4; Notes.pdf, Eq. 5.6; [Lecture 6, Slide 15]
>
> Plane motion without precession or spin ($\dot\psi$ and $C_1$ zero). The lowest position of $G$ is $\theta$ equal to $\pi$ (string and axis on the vertical); write $\theta$ as $\pi - 2\varepsilon$ with $\varepsilon$ small.
>
> $$\begin{aligned}
> \cos\tfrac{\theta}{2} &= \cos\left(\tfrac{\pi}{2} - \varepsilon\right) = \sin\varepsilon \approx \varepsilon, \qquad \sin\tfrac{\theta}{2} = \cos\varepsilon \approx 1 - \frac{\varepsilon^2}{2} \quad &\text{(complementary angles; Taylor to second order)} \\
> \dot\theta &= -2\,\dot\varepsilon \quad &\text{(chain rule)} \\
> E &\approx \frac{m\ell^2}{2}\cdot\frac32\cdot 4\,\dot\varepsilon^2 - 2mg\ell\left(1 - \frac{\varepsilon^2}{2}\right) = 3m\ell^2\dot\varepsilon^2 + mg\ell\,\varepsilon^2 - 2mg\ell \quad &\text{(keep the quadratic terms)} \\
> 6m\ell^2\dot\varepsilon\,\ddot\varepsilon + 2mg\ell\,\varepsilon\,\dot\varepsilon &= 0 \quad &\text{(time derivative of the constant energy, chain rule)} \\
> \ddot\varepsilon + \frac{g}{3\ell}\,\varepsilon &= 0 \quad &\text{(divide by $6m\ell^2\dot\varepsilon$)}
> \end{aligned}$$
>
> $$\boxed{\Omega = \sqrt{\frac{g}{3\ell}}}$$
>
> **Units:** $\sqrt{[\mathrm{L\,T^{-2}}]/[\mathrm L]} = [\mathrm{T^{-1}}]$
> **Meaning:** the hanging position is stable; the body tilts about $G$ (moment $A$ about a transverse axis) while $G$ hardly moves vertically, and the restoring moment comes from the string, so the frequency is lower than that of a simple pendulum of length $\ell$.

**Limiting cases and consistency:**

* **Released at rest.** With all rates zero the nutation equation gives a positive second derivative of $\theta$ for every $\theta$ below $\pi$: the triangle opens and $G$ goes down, as expected.
* **Constant nutation.** The tension at constant $\theta$, $mg$ over the sine of $\theta/2$, is the force whose vertical component carries the weight, because the string leans by $\pi/2 - \theta/2$ from the vertical (its vertical leg is $\ell\sin(\theta/2)$, the hypotenuse $\ell$).
* **Lagrangian cross-check.** The nutation equation, the two first integrals and the energy were verified symbolically; differentiating each first integral reproduces a combination of the boxed equations of motion.
* **Dimensions.** $A$ and $B$ are multiples of $m\ell^2$; equations of motion in s$^{-2}$, forces in N, energy in J.

> [!example] Interactive simulator
> sim: {"archetype": "rb-gyro-multibody", "title": "Disk on a hanging axle in steady precession (RB-38)", "intro": "Unit values: m = 1 kg, ℓ = 1 m, g = 9.81 m/s², so A = 6 kg m² and B = 2 kg m². Angles read from the figure: ψ = 20°, θ = 110°. The rates are a steady motion of part (f): θ̇ = 0, ψ̇ = 1 rad/s, and the spin rate φ̇ that the condition ψ̇(φ̇ + 2ψ̇ sin(θ/2)) = g/ℓ requires. The archetype puts its fixed point at the origin and labels it O: here it is the body point A, where the string is tied; the axle runs from A to G (the disk is drawn at G) along j2. Its 3-1-3 angles are not those of the statement: the axle direction j2 is reached with ψ_sim = ψ + 180° (shown as ψ − 180°) and θ_sim = 90° + θ/2, and the spin is the same, and the axle basis i2, j2, k2 of the simulator is −i2, k2, j2 of the statement. The blue arrows are the string from A to the ceiling point O and the vertical from G up to O; the view looks along i0, close to the normal of the plane OAG. The readouts are written in the angles of the statement.", "params": {"L": 1, "a": 0.3, "arm": 0, "floor": 0, "psidot": 1, "thetadot": 0, "phidot": 8.171696, "I3": 2, "I1": 6, "extent": 1.0, "m": 1, "ell": 1, "g": 9.81, "A": 6, "B": 2}, "defaults": {"psi": -160, "theta": 145, "phi": 0}, "view": "side", "sliders": {"psi": {"label": "ψ + 180° of the statement (as ψ)"}, "theta": {"label": "90° + θ/2 of the statement (as θ)"}, "phi": {"label": "Spin φ"}}, "readouts": [{"label": "Angle ψ of the statement", "expr": "deg(psi + pi)", "unit": "deg", "digits": 1}, {"label": "Angle θ of the statement, at A", "expr": "deg(2*(theta - pi/2))", "unit": "deg", "digits": 1}, {"label": "z_G = −2ℓ sin(θ/2)", "expr": "-2*ell*sin(theta - pi/2)", "unit": "m", "digits": 4}, {"label": "ω · i_2 = −θ̇/2 (θ̇ = 0)", "expr": "-thetadot", "unit": "rad/s", "digits": 4}, {"label": "Total spin ω_s = φ̇ − ψ̇ sin(θ/2)", "expr": "(phidot - psidot*sin(theta - pi/2))", "unit": "rad/s", "digits": 4}, {"label": "ω · k_2 = ψ̇ cos(θ/2)", "expr": "psidot*cos(theta - pi/2)", "unit": "rad/s", "digits": 4}, {"label": "Part (f): ψ̇ (φ̇ + 2ψ̇ sin(θ/2)), equal to g/ℓ", "expr": "psidot*(phidot + 2*psidot*sin(theta - pi/2))", "unit": "1/s²", "digits": 4}, {"label": "Tension T = m g / sin(θ/2)", "expr": "m*g/sin(theta - pi/2)", "unit": "N", "digits": 4}, {"label": "Guide reaction N_2 = −T cos(θ/2)", "expr": "-m*g/sin(theta - pi/2)*cos(theta - pi/2)", "unit": "N", "digits": 4}, {"label": "Moment M_G · i_2 = −ℓ T sin θ", "expr": "-ell*m*g/sin(theta - pi/2)*sin(2*(theta - pi/2))", "unit": "N m", "digits": 4}, {"label": "H_G · j_2 = B ω_s", "expr": "B*(phidot - psidot*sin(theta - pi/2))", "unit": "kg m²/s", "digits": 4}, {"label": "H_G · k_2 = A ψ̇ cos(θ/2)", "expr": "A*psidot*cos(theta - pi/2)", "unit": "kg m²/s", "digits": 4}, {"label": "T0 = (mℓ²/2)[(cos²(θ/2) + 3/2) θ̇² + 6 ψ̇² cos²(θ/2) + 2 ω_s²]", "expr": "m*ell^2/2*((cos(theta - pi/2)^2 + 1.5)*(2*thetadot)^2 + 6*psidot^2*cos(theta - pi/2)^2 + 2*(phidot - psidot*sin(theta - pi/2))^2)", "unit": "J", "digits": 4}, {"label": "Part (g): C2 = 6 ψ̇ cos²(θ/2) − 2 C1 sin(θ/2)", "expr": "6*psidot*cos(theta - pi/2)^2 - 2*(phidot - psidot*sin(theta - pi/2))*sin(theta - pi/2)", "unit": "rad/s", "digits": 4}, {"label": "Small swing about the hanging position, Ω = √(g / (3ℓ))", "expr": "sqrt(g/(3*ell))", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "string AO", "at": ["0", "0", "0"], "comp": ["ell*cos(theta - pi/2)*sin(psi)", "-ell*cos(theta - pi/2)*cos(psi)", "ell*sin(theta - pi/2)"], "scale": 1, "cls": "m3-b1"}, {"label": "vertical GO", "at": ["xG", "yG", "zG"], "comp": ["0", "0", "2*ell*sin(theta - pi/2)"], "scale": 1, "cls": "m3-b1"}]}

