---
type: problem
subject: Engineering Mechanics
unit: 6
id: rb-11
title: "Problem RB-11: Rolling disk (3D pure rolling kinematics)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-11: Rolling disk (3D pure rolling kinematics)"
heading_solution: "Problem RB-11: Rolling disk (3D pure rolling kinematics)"
tags: [engineering-mechanics, problem, topic-6]
---
# Problem RB-11: Rolling disk (3D pure rolling kinematics)

## Statement

A disc with radius $R$ is rolling (without slipping) on the plane $Oxy$ of a reference frame $S_0$ : $\{O, B_0\}$ with $B_0 : \{\mathbf{i}, \mathbf{j}, \mathbf{k}\}$. The center of the disc describes a circumference with radius $R$, in the counterclockwise direction seen from $Oz$ and with constant velocity $\omega R$. This circumference is contained in the plane $z = R$, with the center being at $(0, 0, R)$. The disc always remains perpendicular to plane $Oxy$. The perpendicular axis of the disc always intersects $Oz$. Determine:

* **(a)** Angular velocity and acceleration of the disc with respect to $S_0$.
* **(b)** Acceleration of the point of the disc that is in contact with $Oxy$.
* **(c)** Instantaneous axis of rotation.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a disc $B$ of radius $R$ rolling without slipping on the fixed plane $Oxy$. Points used: the centre $G$ of the disc, the geometric contact point $C$ on the plane, and the point $O_1$, the centre $(0, 0, R)$ of the circle described by $G$.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$ with $\mathcal B_0\{\mathbf i, \mathbf j, \mathbf k\}$, as in the statement.
* **Intermediate frame:** $S_1\{O; \mathcal B_1\}$, the basis of the official key: $\mathbf k_1$ along $\mathbf k$; $\mathbf i_1$ horizontal, along the perpendicular axis of the disc, from $Oz$ towards the disc; $\mathbf j_1$ completing a right-handed basis, $\mathbf k_1$ times $\mathbf i_1$. It turns about $Oz$ by the angle $\varphi$ measured from $\mathbf i$ to $\mathbf i_1$.
* **Body frame:** $S_B\{G; \mathcal B_B\}$ attached to the disc, with $\mathbf i_B$ equal to $\mathbf i_1$ (the axis of the disc) and $\mathbf j_B$, $\mathbf k_B$ in the plane of the disc, turned by the spin angle $\psi$ about $\mathbf i_1$.
* **How the conditions are read:**
  1. *The disc remains perpendicular to the plane $Oxy$:* its plane is vertical, so its perpendicular axis is horizontal.
  2. *The perpendicular axis always intersects $Oz$:* the axis passes through $G$, at height $R$, and is horizontal, so it meets $Oz$ at the point at height $R$, which is $O_1$. The axis is the line $O_1G$, along $\mathbf i_1$, and $O_1G$ is the radius $R$ of the circle described by $G$.
  3. *Contact with $Oxy$:* the plane of the disc is vertical and contains $\mathbf k$, so the point of the rim nearest to the plane $Oxy$ is directly below $G$, at the distance $R$; it is at height zero, which is the contact point $C$.
* **Degrees of freedom:** a free rigid body has six (Notes.pdf, Sec. 9.3). The position of $G$ (three coordinates) is prescribed by the statement; conditions 1 and 2 fix the direction of the axis of the disc (two attitude angles). One coordinate is left, the spin angle $\psi$, and the no-slip condition fixes its rate.
* **Assumption for the fixed-basis components only:** at the initial instant $G$ is above the positive half of $Ox$, so $\varphi$ starts from zero.

| Datum | Value | SI unit |
| :--- | :--- | :--- |
| Radius of the disc | $R$ | m |
| Circle of the centre | radius $R$, centre $O_1(0, 0, R)$, in the plane $z = R$ | m |
| Speed of the centre | $\omega R$, constant, counterclockwise seen from $Oz$ | m/s |
| Coordinates | $\varphi(t)$ (prescribed), $\psi(t)$ (fixed by rolling) | rad |

* **Unknowns:** (a) the angular velocity and acceleration of the disc in $S_0$; (b) the acceleration of the point of the disc in contact with $Oxy$; (c) the instantaneous axis of rotation.

![[attachments/EM-SOL/rb11-overview.svg]]

### Change of Basis, Position Vectors and Constraint Kinematics

#### Elementary rotations

![[attachments/EM-SOL/rb11-rotation-phi.svg]]

> [!derivation] First rotation: about k by the angle phi
> **Law:** simple rotation about the third axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 1.15; [Lecture 7, Slide 12]
>
> View with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right and $\mathbf j$ up. Counterclockwise in this view is the sense of motion of $G$ seen from $Oz$, and the positive sense of $\varphi$.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\varphi\,\mathbf i + \sin\varphi\,\mathbf j \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf i$, opposite leg along $\mathbf j$)} \\
> \mathbf j_1 &= -\sin\varphi\,\mathbf i + \cos\varphi\,\mathbf j \quad &\text{($\mathbf j$ turned counterclockwise leans towards $-\mathbf i$: opposite leg along $-\mathbf i$)} \\
> \mathbf k_1 &= \mathbf k \quad &\text{(the rotation axis does not move)} \\
> \mathbf k_1\times\mathbf i_1 &= \cos\varphi\,(\mathbf k\times\mathbf i) + \sin\varphi\,(\mathbf k\times\mathbf j) = \cos\varphi\,\mathbf j - \sin\varphi\,\mathbf i = \mathbf j_1 \quad &\text{(the key's definition of $\mathbf j_1$ is met)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\varphi & -\sin\varphi & 0 \cr \sin\varphi & \cos\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot(\cos^2\varphi + \sin^2\varphi) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\varphi + \sin^2\varphi & \cos\varphi\sin\varphi - \sin\varphi\cos\varphi & 0 \cr \sin\varphi\cos\varphi - \cos\varphi\sin\varphi & \sin^2\varphi + \cos^2\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = [{}_0R_1(z, \varphi)] = \begin{bmatrix} \cos\varphi & -\sin\varphi & 0 \cr \sin\varphi & \cos\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix}, \qquad \boldsymbol\omega_{10} = \dot\varphi\,\mathbf k}$$
>
> **Units:** dimensionless; the angular velocity in $[\mathrm{T^{-1}}]$
> **Meaning:** $\mathbf i_1$ points from $Oz$ towards the disc, $\mathbf j_1$ is the horizontal tangent to the circle of $G$ in the sense of motion; the frame $S_1$ turns with the rate of $\varphi$ about the fixed vertical.

![[attachments/EM-SOL/rb11-rotation-psi.svg]]

> [!derivation] Second rotation: spin about i1 by the angle psi
> **Law:** simple rotation about the first axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 1.18; Notes.pdf, Eq. 1.15; [Lecture 7, Slide 12]
>
> View with $\mathbf i_1$ out of the paper (⊙): the observer is outside the circle of $G$, looking at the face of the disc towards $Oz$; $\mathbf j_1$ points to the right and $\mathbf k_1$ up, since $\mathbf j_1\times\mathbf k_1 = \mathbf i_1$. Positive $\psi$ is counterclockwise.
>
> $$\begin{aligned}
> \mathbf i_B &= \mathbf i_1 \quad &\text{(the axis of the disc does not move in this rotation)} \\
> \mathbf j_B &= \cos\psi\,\mathbf j_1 + \sin\psi\,\mathbf k_1 \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf j_1$, opposite leg along $\mathbf k_1$)} \\
> \mathbf k_B &= -\sin\psi\,\mathbf j_1 + \cos\psi\,\mathbf k_1 \quad &\text{($\mathbf k_1$ turned counterclockwise leans towards $-\mathbf j_1$)} \\
> [{}_1R_B] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\psi & -\sin\psi \cr 0 & \sin\psi & \cos\psi \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k_B$ in $\mathcal B_1$)} \\
> \det[{}_1R_B] &= 1\cdot(\cos^2\psi + \sin^2\psi) = 1 \quad &\text{(expand along the first row)} \\
> [{}_1R_B][{}_1R_B]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi \cr 0 & \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_B] = [{}_1R_B(x, \psi)] = \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\psi & -\sin\psi \cr 0 & \sin\psi & \cos\psi \end{bmatrix}, \qquad \boldsymbol\omega_{B1} = \dot\psi\,\mathbf i_1}$$
>
> **Units:** dimensionless; the angular velocity in $[\mathrm{T^{-1}}]$
> **Meaning:** the spin is the only rotation of the disc relative to $S_1$; its rate is still unknown and will be fixed by the no-slip condition.

> [!derivation] Angular velocity of the disc with the spin rate unknown
> **Law:** additivity of angular velocities
> **Source:** Notes.pdf, Eq. 3.14; [Lecture 7, Slide 12]
>
> $$\begin{aligned}
> \boldsymbol\omega_{B0} &= \boldsymbol\omega_{B1} + \boldsymbol\omega_{10} \quad &\text{(Eq. 3.14 with the intermediate frame $S_1$)} \\
> &= \dot\psi\,\mathbf i_1 + \dot\varphi\,\mathbf k_1 \quad &\text{(the two previous boxes; $\mathbf k = \mathbf k_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{B0} = \dot\psi\,\mathbf i_1 + \dot\varphi\,\mathbf k_1}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ in both terms
> **Meaning:** the disc turns about its own axis and, with the frame $S_1$, about the vertical.

#### Position and velocity of the centre

![[attachments/EM-SOL/rb11-meridian.svg]]

> [!derivation] Position and velocity of G; the rate of phi
> **Law:** position vector built point to point; time derivative in $S_0$ with the Poisson formula
> **Source:** Notes.pdf, Eq. 3.3; Problems.pdf, p. 44
>
> In the vertical plane of $\mathbf i_1$ and $\mathbf k_1$ (the meridian plane through $G$), $O_1$ is at the height $R$ on $Oz$, $G$ is at the horizontal distance $R$ from $O_1$, and $C$ is at the vertical distance $R$ below $G$.
>
> $$\begin{aligned}
> \mathbf r_0^G &= \overrightarrow{OO_1} + \overrightarrow{O_1G} = R\,\mathbf k_1 + R\,\mathbf i_1 \quad &\text{(up $Oz$ to $O_1$, then along the axis of the disc to $G$)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \frac{d}{dt}(\cos\varphi\,\mathbf i + \sin\varphi\,\mathbf j) = \dot\varphi\,(-\sin\varphi\,\mathbf i + \cos\varphi\,\mathbf j) = \dot\varphi\,\mathbf j_1 \quad &\text{(chain rule; $\mathbf i$, $\mathbf j$ fixed)} \\
> \mathbf v_0^G &= R\left.\frac{d\mathbf i_1}{dt}\right|_0 + R\left.\frac{d\mathbf k_1}{dt}\right|_0 = R\dot\varphi\,\mathbf j_1 + \mathbf 0 \quad &\text{(derivative of the position; $R$ constant and $\mathbf k_1$ fixed)} \\
> \lvert\mathbf v_0^G\rvert &= R\dot\varphi = \omega R \quad &\text{(the speed of $G$ is given; counterclockwise from $Oz$ means a positive rate)} \\
> \dot\varphi &= \omega, \qquad \varphi = \omega t \quad &\text{(constant rate; initial angle zero by the assumption above)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = R\,(\mathbf i_1 + \mathbf k_1), \qquad \mathbf v_0^G = \omega R\,\mathbf j_1, \qquad \dot\varphi = \omega, \qquad \overrightarrow{GC} = -R\,\mathbf k_1}$$
>
> **Units:** positions in $[\mathrm L]$, velocity in $[\mathrm{T^{-1}}][\mathrm L] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the frame $S_1$ turns about $Oz$ at the constant rate $\omega$; in it, $G$, $C$ and $O_1$ are fixed points of the meridian plane.

#### No-slip condition at the contact point

> [!derivation] Spin rate from the no-slip condition
> **Law:** rolling without slipping: the body point of the disc at the contact has the velocity of the body point of the plane at the contact, which is zero because the plane is fixed; velocity field of the disc from $G$ to the body point $C(B)$
> **Source:** Notes.pdf, Eq. 13.2; Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.14; Notes.pdf, Eq. 9.15
>
> The geometric point $C$ moves along the circle of radius $R$ on the plane, but the body point $C(B)$ of the disc that is at $C$ at this instant must have zero velocity. Its velocity follows from the velocity field (Eq. 9.3), not from the derivative of the position of $C$.
>
> $$\begin{aligned}
> \mathbf v_0^{C(B)} &= \mathbf v_0^G + \boldsymbol\omega_{B0}\times\overrightarrow{GC} \quad &\text{(Eq. 9.3 between two body points)} \\
> \boldsymbol\omega_{B0}\times\overrightarrow{GC} &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr \dot\psi & 0 & \omega \cr 0 & 0 & -R \end{vmatrix} \quad &\text{(determinant form in $\mathcal B_1$, with the rate of $\varphi$ equal to $\omega$)} \\
> &= \mathbf i_1\,(0\cdot(-R) - \omega\cdot 0) - \mathbf j_1\,(\dot\psi\,(-R) - \omega\cdot 0) + \mathbf k_1\,(\dot\psi\cdot 0 - 0\cdot 0) \quad &\text{(expand along the first row)} \\
> &= R\dot\psi\,\mathbf j_1 \quad &\text{(carry out the products)} \\
> \mathbf v_0^{C(B)} &= (\omega R + R\dot\psi)\,\mathbf j_1 \quad &\text{(add the velocity of $G$)} \\
> \mathbf 0 &= (\omega R + R\dot\psi)\,\mathbf j_1 \quad &\text{(no slip on the fixed plane, Eq. 13.2)} \\
> \dot\psi &= -\omega, \qquad \psi = \psi_0 - \omega t \quad &\text{(solve; integrate with the initial spin angle)}
> \end{aligned}$$
>
> $$\boxed{\dot\psi = -\omega, \qquad \mathbf v_0^{C(B)} = \mathbf 0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ in the velocity condition; the spin rate in $[\mathrm{T^{-1}}]$
> **Meaning:** seen from outside the circle (axis of the disc out of the paper), the disc moves to the right and turns clockwise, the negative sense, like a wheel rolling forward. Only the component along $\mathbf j_1$ gave a condition: the other two components of the contact velocity vanish for any spin rate.

#### Part (a): angular velocity and angular acceleration

> [!derivation] Angular velocity of the disc
> **Law:** additivity of angular velocities with the rates found
> **Source:** Notes.pdf, Eq. 3.14; Notes.pdf, Eq. 1.20
>
> $$\begin{aligned}
> \boldsymbol\omega_{B0} &= \dot\psi\,\mathbf i_1 + \dot\varphi\,\mathbf k_1 = -\omega\,\mathbf i_1 + \omega\,\mathbf k_1 \quad &\text{(substitute both rates)} \\
> &= -\omega\,(\cos\omega t\,\mathbf i + \sin\omega t\,\mathbf j) + \omega\,\mathbf k \quad &\text{(substitute $\mathbf i_1$ in $\mathcal B_0$ with the angle $\omega t$)} \\
> \lvert\boldsymbol\omega_{B0}\rvert &= \sqrt{\omega^2 + \omega^2} = \sqrt2\,\omega \quad &\text{(two perpendicular legs of length $\omega$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{B0} = \omega\,(-\mathbf i_1 + \mathbf k_1) = -\omega\cos\omega t\,\mathbf i - \omega\sin\omega t\,\mathbf j + \omega\,\mathbf k}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** the angular velocity has constant modulus and makes 45 degrees with the horizontal, pointing inwards and upwards; it turns about $Oz$ with the frame $S_1$.

> [!derivation] Angular acceleration of the disc
> **Law:** derivative in $S_0$ with the Poisson formula; checked with the composition of angular accelerations
> **Source:** Notes.pdf, Eq. 3.9; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.15
>
> $$\begin{aligned}
> \boldsymbol\alpha_{B0} &= \left.\frac{d\boldsymbol\omega_{B0}}{dt}\right|_0 = -\omega\left.\frac{d\mathbf i_1}{dt}\right|_0 + \omega\left.\frac{d\mathbf k_1}{dt}\right|_0 \quad &\text{(product rule with the constant $\omega$)} \\
> &= -\omega\,(\omega\,\mathbf j_1) + \omega\,\mathbf 0 \quad &\text{(derivative of $\mathbf i_1$ found above; $\mathbf k_1$ is fixed)} \\
> &= -\omega^2\,\mathbf j_1 \quad &\text{(multiply)} \\
> \boldsymbol\alpha_{B0} &= \boldsymbol\alpha_{B1} + \boldsymbol\omega_{10}\times\boldsymbol\omega_{B1} + \boldsymbol\alpha_{10} \quad &\text{(check with Eq. 3.15)} \\
> &= \mathbf 0 + \omega\,\mathbf k_1\times(-\omega\,\mathbf i_1) + \mathbf 0 \quad &\text{(constant spin rate about the axis $\mathbf i_1$ fixed in $S_1$; constant $\omega$ about the fixed $\mathbf k$)} \\
> &= -\omega^2\,\mathbf j_1 \quad &\text{($\mathbf k_1\times\mathbf i_1 = \mathbf j_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\alpha_{B0} = -\omega^2\,\mathbf j_1 = \omega^2\sin\omega t\,\mathbf i - \omega^2\cos\omega t\,\mathbf j}$$
>
> **Units:** $[\mathrm{T^{-2}}]$
> **Meaning:** both rates are constant, yet the angular acceleration is not zero: the spin axis is carried round the vertical, so the angular velocity vector turns; its tip moves horizontally, backwards with respect to the motion of $G$.

#### Part (b): acceleration of the contact point of the disc

> [!derivation] Acceleration of G
> **Law:** derivative in $S_0$ of the velocity of $G$, with the Poisson formula
> **Source:** Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 1.20
>
> $$\begin{aligned}
> \left.\frac{d\mathbf j_1}{dt}\right|_0 &= \boldsymbol\omega_{10}\times\mathbf j_1 = \omega\,\mathbf k_1\times\mathbf j_1 = -\omega\,\mathbf i_1 \quad &\text{(Poisson formula in $S_1$; $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)} \\
> \mathbf a_0^G &= \left.\frac{d}{dt}(\omega R\,\mathbf j_1)\right|_0 = \omega R\left.\frac{d\mathbf j_1}{dt}\right|_0 \quad &\text{(constant speed $\omega R$)} \\
> &= -\omega^2 R\,\mathbf i_1 \quad &\text{(substitute)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^G = -\omega^2 R\,\mathbf i_1}$$
>
> **Units:** $[\mathrm{T^{-2}}][\mathrm L] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** $G$ moves uniformly on its circle, so its acceleration points towards $O_1$, the centre of that circle.

> [!derivation] Acceleration of the body point C(B)
> **Law:** acceleration field of a rigid body from $G$ to $C(B)$, each vector product by its determinant
> **Source:** Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 9.15; Notes.pdf, Eq. 1.42
>
> $$\begin{aligned}
> \mathbf a_0^{C(B)} &= \mathbf a_0^G + \boldsymbol\alpha_{B0}\times\overrightarrow{GC} + \boldsymbol\omega_{B0}\times(\boldsymbol\omega_{B0}\times\overrightarrow{GC}) \quad &\text{(Eq. 9.4 between two body points)} \\
> \boldsymbol\alpha_{B0}\times\overrightarrow{GC} &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr 0 & -\omega^2 & 0 \cr 0 & 0 & -R \end{vmatrix} = \mathbf i_1\,((-\omega^2)(-R) - 0\cdot 0) - \mathbf j_1\,(0\cdot(-R) - 0\cdot 0) + \mathbf k_1\,(0\cdot 0 - (-\omega^2)\cdot 0) \quad &\text{(expand along the first row)} \\
> &= \omega^2 R\,\mathbf i_1 \quad &\text{(carry out the products)} \\
> \boldsymbol\omega_{B0}\times\overrightarrow{GC} &= R\dot\psi\,\mathbf j_1 = -\omega R\,\mathbf j_1 \quad &\text{(determinant of the no-slip box with the spin rate found)} \\
> \boldsymbol\omega_{B0}\times(\boldsymbol\omega_{B0}\times\overrightarrow{GC}) &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr -\omega & 0 & \omega \cr 0 & -\omega R & 0 \end{vmatrix} \quad &\text{(determinant form)} \\
> &= \mathbf i_1\,(0\cdot 0 - \omega\,(-\omega R)) - \mathbf j_1\,((-\omega)\cdot 0 - \omega\cdot 0) + \mathbf k_1\,((-\omega)(-\omega R) - 0\cdot 0) \quad &\text{(expand along the first row)} \\
> &= \omega^2 R\,\mathbf i_1 + \omega^2 R\,\mathbf k_1 \quad &\text{(carry out the products)} \\
> \mathbf a_0^{C(B)} &= -\omega^2 R\,\mathbf i_1 + \omega^2 R\,\mathbf i_1 + \omega^2 R\,(\mathbf i_1 + \mathbf k_1) \quad &\text{(add the three terms)} \\
> &= \omega^2 R\,(\mathbf i_1 + \mathbf k_1) \quad &\text{(the first two cancel)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^{C(B)} = \omega^2 R\,(\mathbf i_1 + \mathbf k_1), \qquad \lvert\mathbf a_0^{C(B)}\rvert = \sqrt2\,\omega^2 R}$$
>
> **Units:** $[\mathrm{T^{-2}}][\mathrm L] = [\mathrm{L\,T^{-2}}]$ in every term
> **Meaning:** the body point at the contact is at rest but not unaccelerated: it leaves the plane upwards, with the acceleration $\omega^2 R$ that any rolling wheel point has at the contact, and it is also pushed outwards, away from $Oz$, by the turning of the plane of the disc.

#### Part (c): instantaneous axis of rotation

> [!derivation] Instantaneous axis through the contact point
> **Law:** the axis is the set of points with the minimum velocity, parallel to the angular velocity; the slip velocity is common to all body points
> **Source:** Notes.pdf, Eq. 9.5; Notes.pdf, Eq. 9.8; Notes.pdf, Eq. 9.11; [Lecture 7, Slide 9]
>
> $$\begin{aligned}
> v_{0\parallel} &= \mathbf v_0^{C(B)}\cdot\frac{\boldsymbol\omega_{B0}}{\lvert\boldsymbol\omega_{B0}\rvert} = 0 \quad &\text{(Eq. 9.5 evaluated at the body point with zero velocity)} \\
> \mathbf r_0^I &= \mathbf r_0^C + \lambda\,\boldsymbol\omega_{B0} \quad &\text{(Eq. 9.8: the axis is the line through a point of zero velocity, parallel to the angular velocity)} \\
> \mathbf r_0^C &= \mathbf r_0^G + \overrightarrow{GC} = R\,\mathbf i_1 \quad &\text{(the contact point is below $G$, at the foot of the meridian triangle)} \\
> \mathbf r_0^I &= R\,\mathbf i_1 + \lambda\omega\,(-\mathbf i_1 + \mathbf k_1) \quad &\text{(substitute)} \\
> \mathbf r_0^I &= R\,\mathbf k_1 = \overrightarrow{OO_1} \quad &\text{(for the value $\lambda\omega = R$ the line reaches $O_1$ on $Oz$)} \\
> \mathbf v_0^{O_1(B)} &= \mathbf v_0^G + \boldsymbol\omega_{B0}\times\overrightarrow{GO_1} = \omega R\,\mathbf j_1 + \omega\,(-\mathbf i_1 + \mathbf k_1)\times(-R\,\mathbf i_1) \quad &\text{(check with Eq. 9.3; $\overrightarrow{GO_1} = -R\,\mathbf i_1$)} \\
> &= \omega R\,\mathbf j_1 - \omega R\,(\mathbf k_1\times\mathbf i_1) = \omega R\,\mathbf j_1 - \omega R\,\mathbf j_1 = \mathbf 0 \quad &\text{($\mathbf i_1\times\mathbf i_1 = \mathbf 0$, $\mathbf k_1\times\mathbf i_1 = \mathbf j_1$)}
> \end{aligned}$$
>
> $$\boxed{\text{axis: } \mathbf r = R\,\mathbf i_1 + \mu\,(-\mathbf i_1 + \mathbf k_1), \text{ the line through } C \text{ and } O_1(0, 0, R)}$$
>
> **Units:** $\mu$ is a length, $[\mathrm L]$, so every term of the line is a length
> **Meaning:** the motion is a pure rotation (zero slip velocity) about the line joining the contact point to $O_1$; in the meridian triangle $O_1GC$, with legs $R$ and $R$ and hypotenuse $R\sqrt2$, the axis is the hypotenuse, inclined 45 degrees to the plane. Since $O_1$ has zero velocity at every instant, the disc in fact moves about the fixed point $O_1$, and the axis sweeps a cone of vertex $O_1$ as the disc goes round.

### Center of Mass and Inertia Tensor

This section does not apply: the problem is purely kinematic, and the mass distribution of the disc does not enter.

### Linear Momentum, Angular Momentum and Kinetic Energy

This section does not apply: no momentum or energy is asked for.

### Free-Body Diagram and Equations of Motion

This section does not apply: the motion of the centre is prescribed and no force is asked for.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Angular velocity | $\boldsymbol\omega_{B0} = \omega(-\mathbf i_1 + \mathbf k_1) = -\omega\cos\omega t\,\mathbf i - \omega\sin\omega t\,\mathbf j + \omega\,\mathbf k$ |
| (a) Angular acceleration | $\boldsymbol\alpha_{B0} = -\omega^2\,\mathbf j_1 = \omega^2\sin\omega t\,\mathbf i - \omega^2\cos\omega t\,\mathbf j$ |
| (b) Acceleration of the contact point of the disc | $\mathbf a_0^{C(B)} = \omega^2 R(\mathbf i_1 + \mathbf k_1)$ |
| (c) Instantaneous axis | Axis of pure rotation through the contact point and $O_1(0, 0, R)$, direction $-\mathbf i_1 + \mathbf k_1$ |

**Check against the official key:** the key (Problems.pdf, p. 79) defines the same basis (third vector along $\mathbf k$, first vector along the axis of the disc from $Oz$ towards the disc, second the vector product of the third and the first) and prints the angular velocity $\omega$ times the difference of $\mathbf k_1$ and $\mathbf i_1$, the angular acceleration minus the squared rate along $\mathbf j_1$, and the acceleration of the contact point of the disc $\omega^2 R$ times the sum of $\mathbf i_1$ and $\mathbf k_1$. All three coincide with the results above. The key prints nothing for part (c).

**Limiting cases and consistency:**

* **Rolling on a straight line.** Generalising the path radius of the centre from $R$ to $\rho$ at fixed speed (see the check box below) shows that as $\rho$ grows without bound the turning of the disc plane vanishes, the angular velocity reduces to the spin, and the contact point acceleration reduces to the upward acceleration of a wheel rolling on a straight line; the outward component along $\mathbf i_1$ is the effect of the finite path radius.

> [!derivation] Check: generalisation to path radius rho and the straight-line limit
> **Law:** position and no-slip kinematics for a centre circle of arbitrary radius $\rho$ at constant speed $\omega R$, then the limit as $\rho$ grows without bound
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 13.5
>
> $$\begin{aligned}
> \mathbf r_0^G &= \rho\,\mathbf i_1 + R\,\mathbf k_1, \qquad \mathbf v_0^G = \rho\dot\varphi\,\mathbf j_1 \quad &\text{(circle of radius $\rho$)} \\
> \lvert\mathbf v_0^G\rvert &= \rho\dot\varphi = \omega R \;\Rightarrow\; \dot\varphi = \frac{\omega R}{\rho} \quad &\text{(keep the same speed of $G$)} \\
> \mathbf v_0^{C(B)} &= \left(\omega R + R\dot\psi\right)\mathbf j_1 = \mathbf 0 \;\Rightarrow\; \dot\psi = -\omega \quad &\text{(no slip at $C$)} \\
> \boldsymbol\omega_{B0} &= -\omega\,\mathbf i_1 + \frac{\omega R}{\rho}\,\mathbf k_1, \qquad \boldsymbol\alpha_{B0} = -\omega\dot\varphi\,\mathbf j_1 = -\frac{\omega^2 R}{\rho}\,\mathbf j_1 \quad &\text{(additivity and Poisson)} \\
> \mathbf a_0^G &= -\rho\dot\varphi^2\,\mathbf i_1 = -\frac{\omega^2 R^2}{\rho}\,\mathbf i_1 \quad &\text{(centripetal acceleration of $G$)} \\
> \mathbf a_0^{C(B)} &= -\frac{\omega^2 R^2}{\rho}\,\mathbf i_1 + \left(-\frac{\omega^2 R}{\rho}\,\mathbf j_1\right)\times\left(-R\,\mathbf k_1\right) + \left(-\omega\,\mathbf i_1 + \frac{\omega R}{\rho}\,\mathbf k_1\right)\times\left(-\omega R\,\mathbf j_1\right) \quad &\text{(Eq. 9.4 from $G$ to $C(B)$)} \\
> &= \frac{\omega^2 R^2}{\rho}\,\mathbf i_1 + \omega^2 R\,\mathbf k_1 \quad &\text{(the $-\omega^2 R^2/\rho\,\mathbf i_1$ terms cancel)} \\
> \rho \to \infty:\quad \dot\varphi &\to 0, \qquad \boldsymbol\omega_{B0} \to -\omega\,\mathbf i_1, \qquad \boldsymbol\alpha_{B0} \to \mathbf 0, \qquad \mathbf a_0^{C(B)} \to \omega^2 R\,\mathbf k_1 \quad &\text{(straight-line rolling limit)}
> \end{aligned}$$
>
> $$\boxed{\rho \to \infty:\quad \boldsymbol\omega_{B0} \to -\omega\,\mathbf i_1, \qquad \boldsymbol\alpha_{B0} \to \mathbf 0, \qquad \mathbf a_0^{C(B)} \to \omega^2 R\,\mathbf k_1}$$
>
> **Units:** $[\mathrm{T^{-1}}]$, $[\mathrm{T^{-2}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** at $\rho$ equal to $R$ the general formulas recover the results of the problem; as $\rho$ tends to infinity, the disc rolls along a straight line at constant spin with purely vertical contact acceleration.
* **Speeds against distances to the axis.** $G$ is at the distance $R/\sqrt2$ from the axis (half the diagonal of the square of side $R$ built on the meridian triangle), and its speed $\omega R$ equals the modulus $\sqrt2\,\omega$ of the angular velocity times that distance.
* **Contact velocity versus the geometric point.** The geometric contact point moves on the plane with speed $\omega R$ along $\mathbf j_1$, while the body point that occupies it is at rest: the two velocities differ, as Eq. 9.15 warns.
* **Dimensions.** Angular velocity in rad/s, angular acceleration in rad/s², accelerations in m/s².

> [!example] Interactive simulator
> sim: {"archetype": "rb-gyro-multibody", "title": "Disc rolling on a circle (RB-11)", "intro": "Unit values: R = 1 m, ω = 1 rad/s, shown at t = 0. The disc turns about Oz (precession ψ = ωt + 90°, so that its axis i1 points along i at t = 0), its axis stays horizontal (θ = 90°) and it spins about i1 at −ω, as the rolling condition requires; the point O of the left view is O1(0, 0, R), and G is the centre of the disc. The orange arrow a_C is the acceleration of the contact point of the disc (scaled by 0.4) and the blue arrow α the angular acceleration; H is not asked in this problem (it uses the thin disc values I3 = mR²/2, I1 = mR²/4 with m = 1 kg). The spin slider moves only the mark of the disc.", "params": {"L": 1, "a": 1, "arm": 0, "floor": 1, "psidot": 1, "thetadot": 0, "phidot": -1, "I3": 0.5, "I1": 0.25, "extent": 2.0, "omega": 1, "R": 1}, "defaults": {"psi": 90, "theta": 90, "phi": 0}, "readouts": [{"label": "ω_x = −ω cos ωt (ωt = ψ − 90°)", "expr": "-omega*cos(psi - pi/2)", "unit": "rad/s", "digits": 3}, {"label": "ω_y = −ω sin ωt", "expr": "-omega*sin(psi - pi/2)", "unit": "rad/s", "digits": 3}, {"label": "|ω_B0| = √2 ω", "expr": "sqrt(2)*omega", "unit": "rad/s", "digits": 3}, {"label": "|α_B0| = ω²", "expr": "omega^2", "unit": "rad/s²", "digits": 3}, {"label": "|a_C(B)| = √2 ω² R", "expr": "sqrt(2)*omega^2*R", "unit": "m/s²", "digits": 3}, {"label": "Speed of G, ω R", "expr": "omega*R", "unit": "m/s", "digits": 3}], "vectors": [{"label": "a_C", "at": ["R*cos(psi - pi/2)", "R*sin(psi - pi/2)", "0"], "comp": ["omega^2*R*cos(psi - pi/2)", "omega^2*R*sin(psi - pi/2)", "omega^2*R"], "scale": 0.4, "cls": "m3-acc"}, {"label": "α", "at": ["R*cos(psi - pi/2)", "R*sin(psi - pi/2)", "R"], "comp": ["omega^2*sin(psi - pi/2)", "-omega^2*cos(psi - pi/2)", "0"], "scale": 0.5, "cls": "m3-b1"}]}

---

