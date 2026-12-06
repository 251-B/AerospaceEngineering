---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-30
title: "Problem RB-30: Free spinning asteroid (Poinsot's construction)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-30: Free spinning asteroid (Poinsot's construction)"
heading_solution: "Problem RB-30: Free spinning asteroid (Poinsot's construction)"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-30: Free spinning asteroid (Poinsot's construction)

## Statement

An irregularly-shaped, rigid asteroid $b$ with center of mass $G$ is floating freely in space. We define an inertial reference frame $S_0 : \{G; B_0\}$, and a body-fixed reference frame $S_b : \{G; B_b\}$ as shown in the figure, where $B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$ and $B_b = \{\mathbf i_b, \mathbf j_b, \mathbf k_b\}$. One can reach $B_b$ from $B_0$ by a sequence of Euler rotations 1-2-3, with angles that we shall call $\psi$, $\theta$, and $\phi$ (in that order). The asteroid has mass $m$ and a tensor of inertia at $G$ that expressed in the vector basis $B_b$ is

$$\overline{\overline{\mathcal I}}_G = m\ell^2 \begin{bmatrix} 2 & 0 & 0 \\ 0 & 4 & 0 \\ 0 & 0 & 8 \end{bmatrix}_b ,$$

where $\ell$ is a characteristic length of the asteroid. Initially, $(\psi_0, \theta_0, \phi_0) = (\pi/3, 0, \pi/2)$ and $(\dot\psi_0, \dot\theta_0, \dot\phi_0) = (-2, 0, 1)/\tau$, where $\tau$ is a characteristic time.

![[attachments/EM/T8-RB30-figure.png]]
*Figure: Asteroid $b$ with centre $G$, the inertial basis $\mathbf i_0$, $\mathbf j_0$, $\mathbf k_0$ (blue) and the body-fixed basis $\mathbf e_1$, $\mathbf e_2$, $\mathbf e_3 \equiv \mathbf k_2$ (red) Source: Problems.pdf, p. 60.*

* **(a)** Express the vectors $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_b$ in the vector basis $B_0$ as a function of $\psi$, $\theta$, and $\phi$.
* **(b)** Write down the angular velocity vector of the asteroid, $\boldsymbol\omega_{b0}$, in basis $B_b$ as a function of $\psi$, $\theta$, $\phi$ and their derivatives.

In the following, we shall denote the components of $\boldsymbol\omega_{b0}$ in $B_b$ as $\omega_{xb}$, $\omega_{yb}$, $\omega_{zb}$, and define a point $P$ with position vector $\mathbf r_b^P = x_b\mathbf i_b + y_b\mathbf j_b + z_b\mathbf k_b = \tau\ell(\omega_{xb}\mathbf i_b + \omega_{yb}\mathbf j_b + \omega_{zb}\mathbf k_b)$.

* **(c)** Compute the kinetic energy $T_0^b$ of the asteroid. Demonstrate that $P$ must remain on the surface of a body-fixed ellipsoid at all times. What are the sizes of the semi-axes of this ellipsoid?
* **(d)** Compute the angular momentum vector $\mathbf H^b_{G0}$ of the asteroid. Demonstrate that the component of $\boldsymbol\omega_{b0}$ in the direction of $\mathbf H^b_{G0}$ is constant. Show that $P$ must remain on an invariant plane of $S_0$ at all times, and compute the distance to this plane from $G$.

Since the ellipsoid is body-fixed, it rotates with the same angular velocity vector as the asteroid, and we can study the motion of the asteroid with the ellipsoid only.

* **(e)** Show that the ellipsoid and the plane are tangent at $P$ at all times.
* **(f)** Using the results of previous questions, describe qualitatively the motion of the ellipsoid with respect to the plane.

HINT: An ellipsoid can be expressed as $x^2/a + y^2/b + z^2/c = d$ with $a, b, c, d > 0$.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** one rigid body, the asteroid $b$, of mass $m$ and centre of mass $G$, floating in space with no force and no torque acting on it.
* **Inertial frame:** $S_0\{G; \mathcal B_0\}$, with $\mathcal B_0$ made of $\mathbf i_0$, $\mathbf j_0$, $\mathbf k_0$, given as inertial by the statement. With no force the centre of mass moves with constant velocity (first box of the equations of motion), so a frame with origin $G$ and fixed directions is inertial.
* **Body frame:** $S_b\{G; \mathcal B_b\}$, with $\mathcal B_b$ made of $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_b$ attached to the asteroid. The figure of the statement labels these vectors $\mathbf e_1$, $\mathbf e_2$, $\mathbf e_3$ (read from the figure: $\mathbf e_1$ is $\mathbf i_b$, $\mathbf e_2$ is $\mathbf j_b$, $\mathbf e_3$ is $\mathbf k_b$, and the label of $\mathbf e_3$ says it is also $\mathbf k_2$, the axis of the last rotation).
* **Euler angles 1-2-3:** $\psi$ about $\mathbf i_0$ gives $\mathcal B_1$; $\theta$ about $\mathbf j_1$ gives $\mathcal B_2$; $\phi$ about $\mathbf k_2$ gives $\mathcal B_b$.
* **Degrees of freedom:** the three coordinates of $G$ and the three Euler angles. The motion of $G$ is trivial (constant velocity) and $G$ is the origin of $S_0$, so only the three angles remain to be studied.
* **Point $P$:** the point with position vector from $G$ equal to $\tau\ell$ times the angular velocity, components $x_b$, $y_b$, $z_b$ in $\mathcal B_b$. It moves both in $S_b$ and in $S_0$; since both frames have their origin at $G$, its position vector is the same arrow in both.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the asteroid | $m$ | kg |
| Characteristic length and time | $\ell$, $\tau$ | m, s |
| Tensor of inertia at $G$, in $\mathcal B_b$ | $m\ell^2\,\mathrm{diag}(2, 4, 8)$, so $I_x = 2m\ell^2$, $I_y = 4m\ell^2$, $I_z = 8m\ell^2$ | kg m$^2$ |
| Initial angles | $(\psi_0, \theta_0, \phi_0) = (\pi/3, 0, \pi/2)$ | rad |
| Initial rates | $(\dot\psi_0, \dot\theta_0, \dot\phi_0) = (-2, 0, 1)/\tau$ | rad/s |
| Components of the angular velocity in $\mathcal B_b$ | $\omega_{xb}$, $\omega_{yb}$, $\omega_{zb}$ | rad/s |
| Coordinates of $P$ in $\mathcal B_b$ | $x_b = \tau\ell\,\omega_{xb}$, $y_b = \tau\ell\,\omega_{yb}$, $z_b = \tau\ell\,\omega_{zb}$ | m |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb30-rot-psi.svg]]

> [!derivation] Part (a): first rotation, psi about i0
> **Law:** simple rotation about the first axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.17; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View along $\mathbf i_0$ with $\mathbf i_0$ out of the paper (⊙), $\mathbf j_0$ to the right and $\mathbf k_0$ up; this is right-handed because the product of $\mathbf j_0$ and $\mathbf k_0$ is $\mathbf i_0$. A positive $\psi$ turns counterclockwise. Triangle of $\mathbf j_1$: hypotenuse 1, adjacent leg along $\mathbf j_0$ (cosine of $\psi$), opposite leg along $\mathbf k_0$ (sine). Triangle of $\mathbf k_1$: adjacent leg along $\mathbf k_0$ (cosine), opposite leg along minus $\mathbf j_0$ (sine), because the counterclockwise turn carries the tip of $\mathbf k_0$, which points up, to the left.
>
> $$\begin{aligned}
> \mathbf i_1 &= \mathbf i_0, \qquad \mathbf j_1 = \cos\psi\,\mathbf j_0 + \sin\psi\,\mathbf k_0, \qquad \mathbf k_1 = -\sin\psi\,\mathbf j_0 + \cos\psi\,\mathbf k_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\psi & -\sin\psi \cr 0 & \sin\psi & \cos\psi \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(expand along the first row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi \cr 0 & \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \mathbf i_0, \qquad \mathbf j_1 = \cos\psi\,\mathbf j_0 + \sin\psi\,\mathbf k_0, \qquad \mathbf k_1 = -\sin\psi\,\mathbf j_0 + \cos\psi\,\mathbf k_0}$$
>
> **Units:** dimensionless
> **Meaning:** the first turn leaves $\mathbf i_0$ in place and tilts the other two axes in the plane normal to it.

![[attachments/EM-SOL/rb30-rot-theta.svg]]

> [!derivation] Part (a): second rotation, theta about j1
> **Law:** simple rotation about the second axis; right-hand rule
> **Source:** Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View along $\mathbf j_1$ with $\mathbf j_1$ out of the paper (⊙), $\mathbf k_1$ to the right and $\mathbf i_1$ up; this is right-handed because the product of $\mathbf k_1$ and $\mathbf i_1$ is $\mathbf j_1$. A positive $\theta$ turns counterclockwise. Triangle of $\mathbf k_2$: adjacent leg along $\mathbf k_1$ (cosine of $\theta$), opposite leg along $\mathbf i_1$ (sine), because the counterclockwise turn carries the tip of $\mathbf k_1$, which points right, upwards. Triangle of $\mathbf i_2$: adjacent leg along $\mathbf i_1$ (cosine), opposite leg along minus $\mathbf k_1$ (sine), because the same turn carries the tip of $\mathbf i_1$, which points up, to the left. This is why the minus sign of a rotation about the second axis sits under the diagonal (third row, first column), unlike the rotations about the first and third axes, where it sits above the diagonal.
>
> $$\begin{aligned}
> \mathbf i_2 &= \cos\theta\,\mathbf i_1 - \sin\theta\,\mathbf k_1, \qquad \mathbf j_2 = \mathbf j_1, \qquad \mathbf k_2 = \sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf k_1 \quad &\text{(legs of the two triangles)} \\
> [{}_1R_2] &= \begin{bmatrix} \cos\theta & 0 & \sin\theta \cr 0 & 1 & 0 \cr -\sin\theta & 0 & \cos\theta \end{bmatrix} \quad &\text{(columns: $\mathbf i_2$, $\mathbf j_2$, $\mathbf k_2$ in $\mathcal B_1$)} \\
> \det[{}_1R_2] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the second row)} \\
> [{}_1R_2][{}_1R_2]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & 0 & -\cos\theta\sin\theta + \sin\theta\cos\theta \cr 0 & 1 & 0 \cr -\sin\theta\cos\theta + \cos\theta\sin\theta & 0 & \sin^2\theta + \cos^2\theta \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf i_1 &= \cos\theta\,\mathbf i_2 + \sin\theta\,\mathbf k_2 \quad &\text{(first row: the inverse is the transpose)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_2 = \cos\theta\,\mathbf i_1 - \sin\theta\,\mathbf k_1, \qquad \mathbf j_2 = \mathbf j_1, \qquad \mathbf k_2 = \sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf k_1, \qquad \mathbf i_0 = \mathbf i_1 = \cos\theta\,\mathbf i_2 + \sin\theta\,\mathbf k_2}$$
>
> **Units:** dimensionless
> **Meaning:** $\theta$ is the angle between $\mathbf k_2$ (the last axis, $\mathbf k_b$) and $\mathbf k_1$; the last relation is used for the angular velocity in part (b).

![[attachments/EM-SOL/rb30-rot-phi.svg]]

> [!derivation] Part (a): third rotation, phi about k2, and the full matrix
> **Law:** simple rotation about the third axis; product of rotation matrices
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.19; [Lecture 7, Slide 12]
>
> View along $\mathbf k_2$ with $\mathbf k_2$ out of the paper (⊙), $\mathbf i_2$ to the right and $\mathbf j_2$ up; a positive $\phi$ turns counterclockwise. Triangle of $\mathbf i_b$: adjacent leg along $\mathbf i_2$ (cosine of $\phi$), opposite leg along $\mathbf j_2$ (sine). Triangle of $\mathbf j_b$: adjacent leg along $\mathbf j_2$ (cosine), opposite leg along minus $\mathbf i_2$ (sine), because the counterclockwise turn carries the tip of $\mathbf j_2$, which points up, to the left.
>
> $$\begin{aligned}
> \mathbf i_b &= \cos\phi\,\mathbf i_2 + \sin\phi\,\mathbf j_2, \qquad \mathbf j_b = -\sin\phi\,\mathbf i_2 + \cos\phi\,\mathbf j_2, \qquad \mathbf k_b = \mathbf k_2 \quad &\text{(legs of the two triangles)} \\
> [{}_2R_b] &= \begin{bmatrix} \cos\phi & -\sin\phi & 0 \cr \sin\phi & \cos\phi & 0 \cr 0 & 0 & 1 \end{bmatrix}, \qquad \det[{}_2R_b] = 1\cdot\left(\cos^2\phi + \sin^2\phi\right) = 1 \quad &\text{(columns in $\mathcal B_2$; expand along the third row)} \\
> [{}_2R_b][{}_2R_b]^T &= \begin{bmatrix} \cos^2\phi + \sin^2\phi & \cos\phi\sin\phi - \sin\phi\cos\phi & 0 \cr \sin\phi\cos\phi - \cos\phi\sin\phi & \sin^2\phi + \cos^2\phi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf i_2 &= \cos\phi\,\mathbf i_b - \sin\phi\,\mathbf j_b, \qquad \mathbf j_2 = \sin\phi\,\mathbf i_b + \cos\phi\,\mathbf j_b \quad &\text{(rows: the inverse is the transpose)} \\
> [{}_0R_1][{}_1R_2] &= \begin{bmatrix} \cos\theta & 0 & \sin\theta \cr \sin\psi\sin\theta & \cos\psi & -\sin\psi\cos\theta \cr -\cos\psi\sin\theta & \sin\psi & \cos\psi\cos\theta \end{bmatrix} \quad &\text{(row of the first times column of the second)} \\
> [{}_0R_b] &= [{}_0R_1][{}_1R_2][{}_2R_b] = \begin{bmatrix} c_\theta c_\phi & -c_\theta s_\phi & s_\theta \cr c_\psi s_\phi + s_\psi s_\theta c_\phi & c_\psi c_\phi - s_\psi s_\theta s_\phi & -s_\psi c_\theta \cr s_\psi s_\phi - c_\psi s_\theta c_\phi & s_\psi c_\phi + c_\psi s_\theta s_\phi & c_\psi c_\theta \end{bmatrix} \quad &\text{(Eq. 9.19 for this sequence; $c$ and $s$ for cosine and sine)} \\
> \det[{}_0R_b] &= 1\cdot 1\cdot 1 = 1, \qquad [{}_0R_b][{}_0R_b]^T = [{}_0R_1][{}_1R_2][{}_2R_b][{}_2R_b]^T[{}_1R_2]^T[{}_0R_1]^T = [U] \quad &\text{(product of the three checked factors)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf i_b = \cos\theta\cos\phi\,\mathbf i_0 + \left(\cos\psi\sin\phi + \sin\psi\sin\theta\cos\phi\right)\mathbf j_0 + \left(\sin\psi\sin\phi - \cos\psi\sin\theta\cos\phi\right)\mathbf k_0 \\ \mathbf j_b = -\cos\theta\sin\phi\,\mathbf i_0 + \left(\cos\psi\cos\phi - \sin\psi\sin\theta\sin\phi\right)\mathbf j_0 + \left(\sin\psi\cos\phi + \cos\psi\sin\theta\sin\phi\right)\mathbf k_0 \\ \mathbf k_b = \sin\theta\,\mathbf i_0 - \sin\psi\cos\theta\,\mathbf j_0 + \cos\psi\cos\theta\,\mathbf k_0 \end{gathered}}$$
>
> **Units:** dimensionless
> **Meaning:** the three columns of $[{}_0R_b]$ are the body vectors in $\mathcal B_0$. Each column has unit length; for the third, the sum of the squares is the square of the sine of $\theta$ plus the square of its cosine times the sum of the squares of the sine and cosine of $\psi$, which is 1.

> [!derivation] Initial attitude of the body basis
> **Law:** the matrix of the previous box evaluated at the initial angles
> **Source:** Notes.pdf, Eq. 9.19; Problems.pdf, p. 60
>
> At the initial instant the sine of $\theta$ is 0 and its cosine 1, the sine of $\phi$ is 1 and its cosine 0, the cosine of $\psi$ is one half and its sine is the square root of 3 over 2.
>
> $$\begin{aligned}
> [{}_0R_b]_{t = 0} &= \begin{bmatrix} 1\cdot 0 & -1\cdot 1 & 0 \cr \tfrac12\cdot 1 + \tfrac{\sqrt3}{2}\cdot 0\cdot 0 & \tfrac12\cdot 0 - \tfrac{\sqrt3}{2}\cdot 0\cdot 1 & -\tfrac{\sqrt3}{2}\cdot 1 \cr \tfrac{\sqrt3}{2}\cdot 1 - \tfrac12\cdot 0\cdot 0 & \tfrac{\sqrt3}{2}\cdot 0 + \tfrac12\cdot 0\cdot 1 & \tfrac12\cdot 1 \end{bmatrix} = \begin{bmatrix} 0 & -1 & 0 \cr \tfrac12 & 0 & -\tfrac{\sqrt3}{2} \cr \tfrac{\sqrt3}{2} & 0 & \tfrac12 \end{bmatrix} \quad &\text{(substitution, entry by entry)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_b(0) = \tfrac12\,\mathbf j_0 + \tfrac{\sqrt3}{2}\,\mathbf k_0, \qquad \mathbf j_b(0) = -\mathbf i_0, \qquad \mathbf k_b(0) = -\tfrac{\sqrt3}{2}\,\mathbf j_0 + \tfrac12\,\mathbf k_0}$$
>
> **Units:** dimensionless
> **Meaning:** at the start the intermediate axis $\mathbf j_b$ points along minus $\mathbf i_0$ and the other two lie in the plane of $\mathbf j_0$ and $\mathbf k_0$; the angular momentum in $\mathcal B_0$ in part (d) uses this matrix.

> [!derivation] Part (b): angular velocity of the asteroid in the body basis
> **Law:** composition of angular velocities, each rate along its own axis
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Sec. 15.1
>
> The rate of $\psi$ acts along $\mathbf i_0$, the rate of $\theta$ along $\mathbf j_1$ and the rate of $\phi$ along $\mathbf k_2$. Each of them is written in $\mathcal B_b$ with the boxes of part (a): $\mathbf k_2$ is $\mathbf k_b$; $\mathbf j_1$ is $\mathbf j_2$; $\mathbf i_0$ is $\mathbf i_1$, written in $\mathcal B_2$ and then in $\mathcal B_b$.
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0} &= \boldsymbol\omega_{b2} + \boldsymbol\omega_{21} + \boldsymbol\omega_{10} = \dot\phi\,\mathbf k_2 + \dot\theta\,\mathbf j_1 + \dot\psi\,\mathbf i_0 \quad &\text{(composition, Eq. 9.21)} \\
> \mathbf i_0 &= \cos\theta\left(\cos\phi\,\mathbf i_b - \sin\phi\,\mathbf j_b\right) + \sin\theta\,\mathbf k_b \quad &\text{(second box, then the rows of the third)} \\
> \mathbf j_1 &= \mathbf j_2 = \sin\phi\,\mathbf i_b + \cos\phi\,\mathbf j_b \quad &\text{(third box)} \\
> \boldsymbol\omega_{b0} &= \dot\phi\,\mathbf k_b + \dot\theta\left(\sin\phi\,\mathbf i_b + \cos\phi\,\mathbf j_b\right) + \dot\psi\left(\cos\theta\cos\phi\,\mathbf i_b - \cos\theta\sin\phi\,\mathbf j_b + \sin\theta\,\mathbf k_b\right) \quad &\text{(substitution)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0} = \left(\dot\psi\cos\theta\cos\phi + \dot\theta\sin\phi\right)\mathbf i_b + \left(-\dot\psi\cos\theta\sin\phi + \dot\theta\cos\phi\right)\mathbf j_b + \left(\dot\psi\sin\theta + \dot\phi\right)\mathbf k_b}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ in every component
> **Meaning:** these are the components of the statement, in order the first, second and third components of the angular velocity in $\mathcal B_b$; they enter the momenta because the tensor is known in $\mathcal B_b$.

> [!derivation] Initial angular velocity and initial position of P
> **Law:** the expression of part (b) evaluated at the initial angles and rates; definition of $P$
> **Source:** Notes.pdf, Eq. 9.21; Problems.pdf, p. 60
>
> The rates are the first time derivatives of the angles; at the initial instant they are given, minus 2, 0 and 1 over $\tau$; the sines and cosines are those of the previous box.
>
> $$\begin{aligned}
> \omega_{xb}(0) &= \left(-\frac2\tau\right)\cdot 1\cdot 0 + 0\cdot 1 = 0 \quad &\text{(first component)} \\
> \omega_{yb}(0) &= -\left(-\frac2\tau\right)\cdot 1\cdot 1 + 0\cdot 0 = \frac2\tau \quad &\text{(second component)} \\
> \omega_{zb}(0) &= \left(-\frac2\tau\right)\cdot 0 + \frac1\tau = \frac1\tau \quad &\text{(third component)} \\
> \mathbf r_b^P(0) &= \tau\ell\left(0\,\mathbf i_b + \frac2\tau\,\mathbf j_b + \frac1\tau\,\mathbf k_b\right) = \ell\left(2\,\mathbf j_b + \mathbf k_b\right) \quad &\text{(definition of $P$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0}(0) = \frac1\tau\left(0\,\mathbf i_b + 2\,\mathbf j_b + \mathbf k_b\right), \qquad (x_b, y_b, z_b)_{t = 0} = \ell\,(0, 2, 1)}$$
>
> **Units:** $[\mathrm{T^{-1}}]$; $[\mathrm{T}][\mathrm L][\mathrm{T^{-1}}] = [\mathrm L]$
> **Meaning:** the initial angular velocity lies in the plane of $\mathbf j_b$ and $\mathbf k_b$; the cosine of its angle with $\mathbf k_b$ is 1 over the square root of 5 (63.4 degrees) and with $\mathbf j_b$ it is 2 over the square root of 5 (26.6 degrees), so it is geometrically closer to the intermediate axis $\mathbf j_b$. Part (f) shows that it nevertheless circulates about $\mathbf k_b$.

### Center of Mass and Inertia Tensor

$G$ is the centre of mass by the statement, and the tensor at $G$ is given in $\mathcal B_b$ with no products of inertia, so $\mathcal B_b$ is a principal basis with $I_x$, $I_y$, $I_z$ equal to 2, 4 and 8 times $m\ell^2$ (minor, intermediate and major axes); the shape is irregular and not described, so there is no integral to set up. The tensor is constant in $\mathcal B_b$ because the basis is attached to the body.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Part (c): kinetic energy of the asteroid
> **Law:** Koenig's theorem; rotational energy about $G$ with the tensor in the principal basis
> **Source:** Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 15.20
>
> $G$ is the origin of the inertial frame $S_0$ of the statement, so its velocity in $S_0$ is zero and only the rotational part remains.
>
> $$\begin{aligned}
> T_0^b &= \frac12 m\left|\mathbf v_0^G\right|^2 + \frac12\,\boldsymbol\omega_{b0}\cdot\bar{\bar I}_G\cdot\boldsymbol\omega_{b0} \quad &\text{(Koenig, Eq. 11.31)} \\
> \bar{\bar I}_G\cdot\boldsymbol\omega_{b0} &= m\ell^2\left(2\omega_{xb}\,\mathbf i_b + 4\omega_{yb}\,\mathbf j_b + 8\omega_{zb}\,\mathbf k_b\right) \quad &\text{(diagonal tensor times the components)} \\
> T_0^b &= 0 + \frac12 m\ell^2\left(2\omega_{xb}^2 + 4\omega_{yb}^2 + 8\omega_{zb}^2\right) \quad &\text{(dot product with the angular velocity)} \\
> T_0^b(0) &= \frac12 m\ell^2\left(2\cdot 0 + 4\cdot\frac{4}{\tau^2} + 8\cdot\frac{1}{\tau^2}\right) = \frac12 m\ell^2\cdot\frac{24}{\tau^2} \quad &\text{(initial components)}
> \end{aligned}$$
>
> $$\boxed{T_0^b = m\ell^2\left(\omega_{xb}^2 + 2\omega_{yb}^2 + 4\omega_{zb}^2\right), \qquad T_0^b(0) = 12\,\frac{m\ell^2}{\tau^2}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-2}}]$, J
> **Meaning:** the energy weighs each component with its principal moment; the initial value comes from the components along $\mathbf j_b$ (16 of the 24 units) and $\mathbf k_b$ (8 units).

> [!derivation] Part (d): angular momentum about G
> **Law:** angular momentum of a rigid body about its centre of mass; change of basis to $\mathcal B_0$
> **Source:** Notes.pdf, Eq. 11.21; Notes.pdf, Eq. 15.9
>
> $$\begin{aligned}
> \mathbf H_{G0}^b &= \bar{\bar I}_G\cdot\boldsymbol\omega_{b0} = m\ell^2\left(2\omega_{xb}\,\mathbf i_b + 4\omega_{yb}\,\mathbf j_b + 8\omega_{zb}\,\mathbf k_b\right) \quad &\text{(Eq. 11.21 at $G$, Eq. 15.9)} \\
> \mathbf H_{G0}^b(0) &= m\ell^2\left(2\cdot 0\,\mathbf i_b + 4\cdot\frac2\tau\,\mathbf j_b + 8\cdot\frac1\tau\,\mathbf k_b\right) = \frac{m\ell^2}{\tau}\left(8\,\mathbf j_b + 8\,\mathbf k_b\right) \quad &\text{(initial components)} \\
> \left|\mathbf H_{G0}^b(0)\right| &= \frac{m\ell^2}{\tau}\sqrt{0 + 64 + 64} = 8\sqrt2\,\frac{m\ell^2}{\tau} \quad &\text{(orthonormal basis)} \\
> \left[\mathbf H_{G0}^b(0)\right]_0 &= [{}_0R_b]_{t = 0}\begin{bmatrix} 0 \cr 8 \cr 8 \end{bmatrix}\frac{m\ell^2}{\tau} = \begin{bmatrix} 0 - 8 + 0 \cr 0 + 0 - 4\sqrt3 \cr 0 + 0 + 4 \end{bmatrix}\frac{m\ell^2}{\tau} \quad &\text{(initial matrix times the body components)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G0}^b = m\ell^2\left(2\omega_{xb}\,\mathbf i_b + 4\omega_{yb}\,\mathbf j_b + 8\omega_{zb}\,\mathbf k_b\right), \qquad \mathbf H_{G0}^b(0) = \frac{m\ell^2}{\tau}\left(-8\,\mathbf i_0 - 4\sqrt3\,\mathbf j_0 + 4\,\mathbf k_0\right), \qquad \left|\mathbf H_{G0}^b(0)\right| = 8\sqrt2\,\frac{m\ell^2}{\tau}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-1}}]$
> **Meaning:** the angular momentum is not parallel to the angular velocity (the components 0, 8, 8 against 0, 2, 1); the check of the magnitude in $\mathcal B_0$ gives 64 plus 48 plus 16, which is 128, the square of 8 times the square root of 2.

### Free-Body Diagram and Equations of Motion

No force acts on the asteroid (it floats freely in space): the free-body diagram is the body alone, with no load, and the resultant and the moment about $G$ are zero.

> [!derivation] Conservation of momentum and angular momentum; Euler's equations
> **Law:** force equation; moment equation about the centre of mass; derivative of a vector known in the body basis
> **Source:** Notes.pdf, Eq. 15.6; Notes.pdf, Eq. 15.7; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 15.11; Notes.pdf, Eq. 15.12; Notes.pdf, Eq. 15.13
>
> The pole of the moment equation is $G$, the centre of mass, so the pole term (the velocity of $G$ times the linear momentum, which is a vector times a multiple of itself) is zero. The angular velocity in the vector product is written with its components in $\mathcal B_b$.
>
> $$\begin{aligned}
> m\,\mathbf a_0^G &= \mathbf 0 \;\Rightarrow\; \mathbf v_0^G = \text{const} \quad &\text{(Eq. 15.6: no force)} \\
> \left.\frac{d\mathbf H_{G0}^b}{dt}\right|_0 &= \mathbf M_G - \mathbf v_0^G\times m\,\mathbf v_0^G = \mathbf 0 - \mathbf 0 \quad &\text{(Eq. 12.13 at $G$, Eq. 15.7)} \\
> \left.\frac{d\mathbf H_{G0}^b}{dt}\right|_0 &= \left.\frac{d\mathbf H_{G0}^b}{dt}\right|_b + \boldsymbol\omega_{b0}\times\mathbf H_{G0}^b \quad &\text{(Eq. 3.8 with the frame $S_b$)} \\
> \boldsymbol\omega_{b0}\times\mathbf H_{G0}^b &= m\ell^2\begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_b \cr \omega_{xb} & \omega_{yb} & \omega_{zb} \cr 2\omega_{xb} & 4\omega_{yb} & 8\omega_{zb} \end{vmatrix} = m\ell^2\left[\left(8 - 4\right)\omega_{yb}\omega_{zb}\,\mathbf i_b - \left(8 - 2\right)\omega_{xb}\omega_{zb}\,\mathbf j_b + \left(4 - 2\right)\omega_{xb}\omega_{yb}\,\mathbf k_b\right] \quad &\text{(expand along the first row)} \\
> \mathbf 0 &= m\ell^2\left(2\dot\omega_{xb}\,\mathbf i_b + 4\dot\omega_{yb}\,\mathbf j_b + 8\dot\omega_{zb}\,\mathbf k_b\right) + \boldsymbol\omega_{b0}\times\mathbf H_{G0}^b \quad &\text{(derivatives of the components in $S_b$, constant tensor)} \\
> \dot\omega_{xb}(0) &= -2\cdot\frac2\tau\cdot\frac1\tau = -\frac{4}{\tau^2}, \qquad \dot\omega_{yb}(0) = \frac32\cdot\frac1\tau\cdot 0 = 0, \qquad \dot\omega_{zb}(0) = -\frac14\cdot 0\cdot\frac2\tau = 0 \quad &\text{(previous row, component by component, at the initial instant)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G0}^b = \text{const in } S_0, \qquad \dot\omega_{xb} = -2\,\omega_{yb}\omega_{zb}, \qquad \dot\omega_{yb} = \frac32\,\omega_{zb}\omega_{xb}, \qquad \dot\omega_{zb} = -\frac14\,\omega_{xb}\omega_{yb}}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$ for the force equation; $[\mathrm{T^{-2}}]$ in each of Euler's equations
> **Meaning:** these are Euler's equations with no torque for moments 2, 4 and 8 (each component equation divided by its moment). At the start only the first component changes, and it becomes negative: the tip of the angular velocity leaves the plane of $\mathbf j_b$ and $\mathbf k_b$ towards minus $\mathbf i_b$.

> [!derivation] Conservation of kinetic energy
> **Law:** time derivative of the rotational energy with a constant tensor in the body basis; Euler's equations
> **Source:** Notes.pdf, Eq. 15.20; Notes.pdf, Eq. 15.10
>
> $$\begin{aligned}
> \frac{dT_0^b}{dt} &= m\ell^2\left(2\omega_{xb}\dot\omega_{xb} + 4\omega_{yb}\dot\omega_{yb} + 8\omega_{zb}\dot\omega_{zb}\right) \quad &\text{(chain rule on each square of the part (c) box)} \\
> &= m\ell^2\left(-4\,\omega_{xb}\omega_{yb}\omega_{zb} + 6\,\omega_{xb}\omega_{yb}\omega_{zb} - 2\,\omega_{xb}\omega_{yb}\omega_{zb}\right) = 0 \quad &\text{(Euler's equations of the previous box)} \\
> \left[T_0^b\right]_0^t &= 0 \;\Rightarrow\; T_0^b(t) = T_0^b(0) \quad &\text{(integrate from 0 to $t$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{T_0^b = 12\,\frac{m\ell^2}{\tau^2}\ \text{at all times}}$$
>
> **Units:** J
> **Meaning:** with no force there is no power, and the energy keeps its initial value; the three terms cancel because 4 minus 8, 8 minus 2 and 2 minus 4 add up to zero.

> [!derivation] Part (c): the body-fixed ellipsoid of P
> **Law:** constant kinetic energy written with the coordinates of $P$
> **Source:** Notes.pdf, Eq. 15.29
>
> Each angular velocity component is the matching coordinate of $P$ divided by $\tau\ell$.
>
> $$\begin{aligned}
> T_0^b &= m\ell^2\,\frac{x_b^2 + 2y_b^2 + 4z_b^2}{\tau^2\ell^2} = \frac{m}{\tau^2}\left(x_b^2 + 2y_b^2 + 4z_b^2\right) \quad &\text{(substitution in the part (c) box)} \\
> x_b^2 + 2y_b^2 + 4z_b^2 &= \frac{\tau^2}{m}\,T_0^b = \frac{\tau^2}{m}\cdot 12\,\frac{m\ell^2}{\tau^2} = 12\,\ell^2 \quad &\text{(energy constant)} \\
> \frac{x_b^2}{12} + \frac{y_b^2}{6} + \frac{z_b^2}{3} &= \ell^2 \quad &\text{(division by 12: the form of the hint)} \\
> a_x &= \sqrt{12}\,\ell, \qquad a_y = \sqrt6\,\ell, \qquad a_z = \sqrt3\,\ell \quad &\text{(semi-axes: set two coordinates to zero)} \\
> \frac{0}{12} + \frac{4}{6} + \frac{1}{3} &= 1 \quad &\text{(check with the initial $P$, in units of $\ell$)}
> \end{aligned}$$
>
> $$\boxed{\frac{x_b^2}{12} + \frac{y_b^2}{6} + \frac{z_b^2}{3} = \ell^2, \qquad a_x = 2\sqrt3\,\ell \approx 3.464\,\ell,\quad a_y = \sqrt6\,\ell \approx 2.449\,\ell,\quad a_z = \sqrt3\,\ell \approx 1.732\,\ell}$$
>
> **Units:** $[\mathrm L^2]$ in every term; semi-axes $[\mathrm L]$
> **Meaning:** the coordinates are in $\mathcal B_b$ and the right-hand side is constant, so $P$ stays on an ellipsoid fixed to the asteroid (the inertia ellipsoid of the notes, scaled by $\tau\ell$). The largest moment, along $\mathbf k_b$, gives the shortest semi-axis; the ratios of the semi-axes are the square roots of 4, 2 and 1.

> [!derivation] Part (d): the component of the angular velocity along the angular momentum
> **Law:** kinetic energy as half the dot product of angular velocity and angular momentum; both constant
> **Source:** Notes.pdf, Eq. 15.30; Notes.pdf, Eq. 15.31
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0}\cdot\mathbf H_{G0}^b &= m\ell^2\left(2\omega_{xb}^2 + 4\omega_{yb}^2 + 8\omega_{zb}^2\right) = 2T_0^b \quad &\text{(components in $\mathcal B_b$; part (c) box)} \\
> \omega_H &\equiv \boldsymbol\omega_{b0}\cdot\frac{\mathbf H_{G0}^b}{\left|\mathbf H_{G0}^b\right|} = \frac{2T_0^b}{\left|\mathbf H_{G0}^b\right|} \quad &\text{(definition of the component)} \\
> \omega_H &= \frac{24\,m\ell^2/\tau^2}{8\sqrt2\,m\ell^2/\tau} = \frac{3}{\sqrt2\,\tau} \quad &\text{(constant values of both boxes)} \\
> \omega_H(0) &= \frac{\left(0, 2, 1\right)\cdot\left(0, 8, 8\right)}{8\sqrt2\,\tau} = \frac{24}{8\sqrt2\,\tau} \quad &\text{(check with the initial components)}
> \end{aligned}$$
>
> $$\boxed{\omega_H = \frac{3\sqrt2}{2\,\tau} \approx \frac{2.121}{\tau}\ \text{(constant)}}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-2}}]/[\mathrm{M\,L^2\,T^{-1}}] = [\mathrm{T^{-1}}]$
> **Meaning:** the angular velocity changes in direction and size, but its projection on the fixed direction of the angular momentum stays the same, because the energy and the magnitude of the angular momentum are both constant.

> [!derivation] Part (d): the invariant plane of P and its distance from G
> **Law:** projection of the position of $P$ on the fixed unit vector of the angular momentum
> **Source:** Notes.pdf, Eq. 15.31; Notes.pdf, Sec. 15.4
>
> Write $\mathbf u_H$ for the unit vector of the angular momentum. It is constant in $S_0$ (first box of this section), and $G$ is the origin of $S_0$.
>
> $$\begin{aligned}
> \mathbf u_H &= \frac{1}{8\sqrt2}\left(-8\,\mathbf i_0 - 4\sqrt3\,\mathbf j_0 + 4\,\mathbf k_0\right) = -\frac{1}{\sqrt2}\,\mathbf i_0 - \frac{\sqrt3}{2\sqrt2}\,\mathbf j_0 + \frac{1}{2\sqrt2}\,\mathbf k_0 \quad &\text{(part (d) box, divided by the magnitude)} \\
> \mathbf r_b^P\cdot\mathbf u_H &= \tau\ell\,\boldsymbol\omega_{b0}\cdot\mathbf u_H = \tau\ell\,\omega_H = \tau\ell\cdot\frac{3\sqrt2}{2\,\tau} \quad &\text{(definition of $P$; previous box)} \\
> \mathbf r_b^P(0)\cdot\mathbf u_H &= \ell\,\frac{\left(0, 2, 1\right)\cdot\left(0, 8, 8\right)}{8\sqrt2} = \frac{24}{8\sqrt2}\,\ell \quad &\text{(check with the initial $P$, components in $\mathcal B_b$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_b^P\cdot\mathbf u_H = \delta, \qquad \delta = \frac{3\sqrt2}{2}\,\ell \approx 2.121\,\ell, \qquad \mathbf u_H = -\frac{1}{\sqrt2}\,\mathbf i_0 - \frac{\sqrt6}{4}\,\mathbf j_0 + \frac{\sqrt2}{4}\,\mathbf k_0}$$
>
> **Units:** $[\mathrm T][\mathrm L][\mathrm{T^{-1}}] = [\mathrm L]$
> **Meaning:** the points whose projection on a fixed unit vector has a fixed value form a plane normal to that vector, fixed in $S_0$, at the distance $\delta$ from $G$: this is the invariant plane. The distance lies between the shortest and the intermediate semi-axes (1.732, 2.121 and 2.449 times $\ell$), which the plane needs in order to touch the ellipsoid (it only requires a value between the shortest and the longest); being below the intermediate semi-axis is what puts the polhode around the major axis, and part (f) uses this order.

![[attachments/EM-SOL/rb30-poinsot.svg]]

> [!derivation] Part (e): the ellipsoid and the plane are tangent at P
> **Law:** the gradient of an implicit surface is normal to it; a weighted Cauchy-Schwarz inequality
> **Source:** Notes.pdf, Eq. 15.32; Problems.pdf, p. 81
>
> Write the ellipsoid of part (c) as $F$ equal to $12\ell^2$, with $F$ the sum of the square of $x_b$, twice the square of $y_b$ and four times the square of $z_b$. Its normal at $P$ is the gradient of $F$ there; the plane of part (d) has the normal $\mathbf u_H$. $P$ lies on both surfaces (parts (c) and (d)). For the last rows, $Q$ is any point of the ellipsoid with coordinates $x$, $y$, $z$, and the inequality is the Cauchy-Schwarz inequality for the inner product with weights 1, 2 and 4.
>
> $$\begin{aligned}
> \nabla F\big|_P &= 2x_b\,\mathbf i_b + 4y_b\,\mathbf j_b + 8z_b\,\mathbf k_b = 2\tau\ell\left(\omega_{xb}\,\mathbf i_b + 2\omega_{yb}\,\mathbf j_b + 4\omega_{zb}\,\mathbf k_b\right) \quad &\text{(partial derivatives; definition of $P$)} \\
> &= 2\tau\ell\cdot\frac{\mathbf H_{G0}^b}{2m\ell^2} = \frac{\tau}{m\ell}\,\mathbf H_{G0}^b \quad &\text{(part (d) box: components 2, 4, 8 times $m\ell^2$)} \\
> \mathbf r^Q\cdot\mathbf H_{G0}^b &= \frac{2m\ell}{\tau}\left(x\,x_b + 2\,y\,y_b + 4\,z\,z_b\right) \quad &\text{(the components of the angular momentum in terms of $P$)} \\
> &\le \frac{2m\ell}{\tau}\sqrt{x^2 + 2y^2 + 4z^2}\,\sqrt{x_b^2 + 2y_b^2 + 4z_b^2} = \frac{2m\ell}{\tau}\cdot 12\ell^2 = \mathbf r_b^P\cdot\mathbf H_{G0}^b \quad &\text{(Cauchy-Schwarz; both points on the ellipsoid)}
> \end{aligned}$$
>
> $$\boxed{\nabla F\big|_P = \frac{\tau}{m\ell}\,\mathbf H_{G0}^b\ \parallel\ \mathbf u_H, \qquad \mathbf r^Q\cdot\mathbf u_H \le \delta \ \text{for every point } Q \text{ of the ellipsoid}}$$
>
> **Units:** $[\mathrm L]$ for the gradient, and $[\mathrm T][\mathrm{M\,L^2\,T^{-1}}]/([\mathrm M][\mathrm L]) = [\mathrm L]$ for its expression; $[\mathrm L][\mathrm{M\,L^2\,T^{-1}}]$ on both sides of the inequality
> **Meaning:** at $P$ the normal of the ellipsoid and the normal of the plane are the same direction, which is the statement of the key; the surfaces share the point and the tangent plane, so they are tangent there. The inequality adds that the whole ellipsoid stays on the side of the plane where $G$ is: the plane touches it at $P$ and never cuts it.

#### Part (f): motion of the ellipsoid on the plane

> [!derivation] Part (f): the ellipsoid rolls without slipping on the invariant plane
> **Law:** velocity field of a rigid body; the vector product of a vector with itself is zero
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Sec. 15.4
>
> The material point of the asteroid (or of its ellipsoid) that is at $P$ at a given instant has the velocity of the field of the body at that position; $G$ is at rest in $S_0$.
>
> $$\begin{aligned}
> \mathbf v_0^{P(b)} &= \mathbf v_0^G + \boldsymbol\omega_{b0}\times\mathbf r_b^P \quad &\text{(Eq. 9.3)} \\
> &= \mathbf 0 + \boldsymbol\omega_{b0}\times\tau\ell\,\boldsymbol\omega_{b0} = \tau\ell\left(\boldsymbol\omega_{b0}\times\boldsymbol\omega_{b0}\right) = \mathbf 0 \quad &\text{(definition of $P$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^{P(b)} = \mathbf 0: \ \text{the ellipsoid rolls without slipping on the fixed plane, with its centre } G \text{ fixed at the distance } \delta}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** $P$ lies on the instantaneous axis of rotation (the line through $G$ along the angular velocity), so the body point in contact is at rest at every instant. The contact point moves over the ellipsoid along a body-fixed curve (the polhode) and over the plane along a curve fixed in $S_0$ (the herpolhode).

![[attachments/EM-SOL/rb30-polhode.svg]]

> [!derivation] Part (f): the polhode of this motion
> **Law:** intersection of the energy ellipsoid with the ellipsoid of constant magnitude of the angular momentum
> **Source:** Notes.pdf, Eq. 15.29; Notes.pdf, Eq. 15.33; Notes.pdf, Sec. 15.4
>
> The energy gives the first row and the square of the magnitude of the angular momentum (divided by the square of $m\ell^2$) gives the second; the other rows combine them to remove one component at a time.
>
> $$\begin{aligned}
> 2\omega_{xb}^2 + 4\omega_{yb}^2 + 8\omega_{zb}^2 &= \frac{24}{\tau^2} \quad &\text{(twice the energy, divided by $m\ell^2$)} \\
> 4\omega_{xb}^2 + 16\omega_{yb}^2 + 64\omega_{zb}^2 &= \frac{128}{\tau^2} \quad &\text{(square of the magnitude, Eq. 15.33)} \\
> 3\omega_{xb}^2 + 4\omega_{yb}^2 &= \frac{16}{\tau^2} \quad &\text{(8 times the first row minus the second, divided by 4)} \\
> 8\omega_{zb}^2 - \omega_{xb}^2 &= \frac{8}{\tau^2} \quad &\text{(the second row minus 4 times the first, divided by 4)} \\
> \omega_{yb}^2 + 6\,\omega_{zb}^2 &= \frac{10}{\tau^2} \quad &\text{(the second row minus 2 times the first, divided by 8)} \\
> \omega_{zb}^2 &= \frac{1}{\tau^2} + \frac{\omega_{xb}^2}{8} \ge \frac{1}{\tau^2}, \qquad \omega_{xb}^2 \le \frac{16}{3\tau^2}, \qquad \omega_{yb}^2 \le \frac{4}{\tau^2} \quad &\text{(ranges: squares are non-negative)}
> \end{aligned}$$
>
> $$\boxed{\text{polhode: } 3\omega_{xb}^2 + 4\omega_{yb}^2 = \frac{16}{\tau^2}, \quad 1 \le \tau\omega_{zb} \le \sqrt{5/3} \approx 1.291, \quad \left|\tau\omega_{xb}\right| \le \frac{4}{\sqrt3} \approx 2.309, \quad \left|\tau\omega_{yb}\right| \le 2}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ in every row
> **Meaning:** the third component of the angular velocity never vanishes and keeps the sign it had at the start (positive), so the polhode is a closed curve around plus $\mathbf k_b$, the major axis of inertia (shortest semi-axis of the ellipsoid), whose projection on the plane of $\mathbf i_b$ and $\mathbf j_b$ is the ellipse of the boxed equation. The initial angular velocity sits on it at the end of the $\mathbf j_b$ semi-axis of that ellipse, where the third component takes its smallest value, 1 over $\tau$. The motion is not a rotation about the intermediate axis: the second row minus 4 times the first is $32/\tau^2$, positive, which is the sign of a polhode about the major axis (zero would be the separatrix through the intermediate axis). The polhode does not pass through any principal axis, where the right-hand sides of Euler's equations would all vanish, so the tip of the angular velocity never stops on it and travels round it periodically, in the sense from plus $\mathbf j_b$ towards minus $\mathbf i_b$ found in Euler's equations at the start.

> [!derivation] Part (f): the herpolhode lies in an annulus of the plane
> **Law:** right triangle formed by $G$, the foot of the perpendicular from $G$ to the plane, and $P$
> **Source:** Notes.pdf, Sec. 15.4; Notes.pdf, Eq. 15.31
>
> Let $N$ be the foot of the perpendicular from $G$ to the invariant plane. In the right triangle $GNP$ the hypotenuse is the distance from $G$ to $P$, one leg is $\delta$ (along $\mathbf u_H$) and the other leg, $\rho$, lies in the plane. The magnitude of the angular velocity is written with the rows of the polhode box.
>
> $$\begin{aligned}
> \rho^2 &= \left|\mathbf r_b^P\right|^2 - \delta^2 = \tau^2\ell^2\left(\omega_{xb}^2 + \omega_{yb}^2 + \omega_{zb}^2\right) - \frac92\,\ell^2 \quad &\text{(Pythagoras in the triangle $GNP$)} \\
> \tau^2\left(\omega_{xb}^2 + \omega_{yb}^2 + \omega_{zb}^2\right) &= \left(8\tau^2\omega_{zb}^2 - 8\right) + \left(10 - 6\tau^2\omega_{zb}^2\right) + \tau^2\omega_{zb}^2 = 3\tau^2\omega_{zb}^2 + 2 \quad &\text{(polhode rows)} \\
> \rho^2 &= \left(3\tau^2\omega_{zb}^2 + 2 - \frac92\right)\ell^2, \qquad 1 \le \tau^2\omega_{zb}^2 \le \frac53 \quad &\text{(substitution; range of the polhode box)} \\
> \rho_{\min}^2 &= \left(3 + 2 - \frac92\right)\ell^2 = \frac12\,\ell^2, \qquad \rho_{\max}^2 = \left(5 + 2 - \frac92\right)\ell^2 = \frac52\,\ell^2 \quad &\text{(both ends of the range)}
> \end{aligned}$$
>
> $$\boxed{\frac{\ell}{\sqrt2} \approx 0.707\,\ell \le \rho \le \sqrt{\frac52}\,\ell \approx 1.581\,\ell, \qquad \rho(0) = \frac{\ell}{\sqrt2}}$$
>
> **Units:** $[\mathrm L^2]$ in every row of $\rho^2$
> **Meaning:** the contact point moves on the plane between two circles centred at $N$, of radii 0.707 and 1.581 times $\ell$. It starts on the inner circle (the third component of the angular velocity is then smallest) and touches the outer one when the second component vanishes. Whether the herpolhode closes depends on the ratio of the period of the polhode to the turn of the contact point about $N$; in general it does not (**extension**, not shown here).

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Body basis in $\mathcal B_0$ | $\mathbf i_b = c_\theta c_\phi\,\mathbf i_0 + (c_\psi s_\phi + s_\psi s_\theta c_\phi)\mathbf j_0 + (s_\psi s_\phi - c_\psi s_\theta c_\phi)\mathbf k_0$; $\mathbf j_b = -c_\theta s_\phi\,\mathbf i_0 + (c_\psi c_\phi - s_\psi s_\theta s_\phi)\mathbf j_0 + (s_\psi c_\phi + c_\psi s_\theta s_\phi)\mathbf k_0$; $\mathbf k_b = s_\theta\,\mathbf i_0 - s_\psi c_\theta\,\mathbf j_0 + c_\psi c_\theta\,\mathbf k_0$; initially $\mathbf i_b = \tfrac12\mathbf j_0 + \tfrac{\sqrt3}2\mathbf k_0$, $\mathbf j_b = -\mathbf i_0$, $\mathbf k_b = -\tfrac{\sqrt3}2\mathbf j_0 + \tfrac12\mathbf k_0$ |
| (b) Angular velocity in $\mathcal B_b$ | $\omega_{xb} = \dot\psi c_\theta c_\phi + \dot\theta s_\phi$, $\omega_{yb} = -\dot\psi c_\theta s_\phi + \dot\theta c_\phi$, $\omega_{zb} = \dot\psi s_\theta + \dot\phi$; initially $(0, 2, 1)/\tau$ |
| (c) Kinetic energy and ellipsoid | $T_0^b = m\ell^2(\omega_{xb}^2 + 2\omega_{yb}^2 + 4\omega_{zb}^2) = 12\,m\ell^2/\tau^2$ (constant); $x_b^2/12 + y_b^2/6 + z_b^2/3 = \ell^2$, semi-axes $2\sqrt3\,\ell$, $\sqrt6\,\ell$, $\sqrt3\,\ell$ along $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_b$ |
| (d) Angular momentum and invariant plane | $\mathbf H_{G0}^b = m\ell^2(2\omega_{xb}\mathbf i_b + 4\omega_{yb}\mathbf j_b + 8\omega_{zb}\mathbf k_b) = (m\ell^2/\tau)(-8\mathbf i_0 - 4\sqrt3\mathbf j_0 + 4\mathbf k_0)$, magnitude $8\sqrt2\,m\ell^2/\tau$; component of $\boldsymbol\omega_{b0}$ along it, twice the kinetic energy over the magnitude of the angular momentum, $3\sqrt2/(2\tau)$; plane normal to $\mathbf H_{G0}^b$ at the distance $\delta = 3\sqrt2\,\ell/2 \approx 2.121\,\ell$ from $G$ |
| (e) Tangency | $\nabla F$ at $P$ is $(\tau/m\ell)\,\mathbf H_{G0}^b$, the normal of the plane; the ellipsoid lies on the side of $G$ |
| (f) Motion | The ellipsoid rolls without slipping on the invariant plane with $G$ fixed; polhode $3\omega_{xb}^2 + 4\omega_{yb}^2 = 16/\tau^2$ around $+\mathbf k_b$ (major axis of inertia, not the intermediate one), with $\tau\omega_{zb}$ between 1 and 1.291; initial $\boldsymbol\omega_{b0}$ 26.6 degrees from $\mathbf j_b$, on the polhode, at its point on the $\mathbf j_b$ side; herpolhode between the circles of radii $0.707\,\ell$ and $1.581\,\ell$ about the foot $N$ of the perpendicular from $G$ |

**Check against the official key:** the key (Problems.pdf, p. 81) prints only, for part (e), that the ellipsoid and the plane are tangent if their normals at $P$ coincide. Part (e) shows exactly that: the gradient of the ellipsoid at $P$ is a positive multiple of the angular momentum, which is the normal of the invariant plane. Match. The key gives no numbers for the other parts.

* **Order of the distances.** The distance of the plane lies between the shortest and the intermediate semi-axes, so the contact point stays on the side of the shortest semi-axis: its direction keeps between about 61 and 63 degrees of $\mathbf k_b$ and encircles that axis, which agrees with the polhode about $\mathbf k_b$.
* **Separatrix.** If the square of the magnitude of the angular momentum equalled 4 times twice the energy ($96/\tau^2$ instead of $128/\tau^2$ in the polhode box), the polhode would pass through the intermediate axis; this motion is away from that case by $32/\tau^2$.
* **Dimensions.** The semi-axes and the distance of the plane are lengths; the component of the angular velocity along the angular momentum is a rate.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Asteroid at the initial instant, with its Poinsot ellipsoid (RB-30)", "intro": "Unit values: m = 1 kg, ℓ = 1 m, τ = 1 s. The default is the initial state of the statement: 1-2-3 angles (60°, 0, 90°) and rates (−2, 0, 1)/τ, so ω = (0, 2, 1)/τ in B_b. The archetype has no 1-2-3 sequence: the same basis is reached with the 3-1-3 angles (0, 60°, 90°), shown by the sliders, and the same ω with the 3-1-3 rates (0, −2, 1)/τ. The origin of the left view is G; the box encloses the Poinsot ellipsoid, with the semi-axes 2√3 ℓ, √6 ℓ and √3 ℓ along i_b, j_b and k_b; Q is the point P at τℓ ω, and its velocity ω × GP is zero: the ellipsoid rolls on the invariant plane. The orange arrow is H_G (scaled by 0.25). The readouts use the components of ω in B_b given by the archetype; moving the sliders off the default shows other states, not the motion.", "params": {"sequence": "313", "shape": "box", "a": 6.92820323, "b": 4.89897949, "c": 3.46410162, "psidot": 0, "thetadot": -2, "phidot": 1, "px": 0, "py": 2, "pz": 1, "extent": 4.6, "m": 1, "l": 1, "tau": 1}, "defaults": {"psi": 0, "theta": 60, "phi": 90}, "sliders": {"psi": {"label": "3-1-3 precession (0 here)"}, "theta": {"label": "3-1-3 nutation (60° here)"}, "phi": {"label": "3-1-3 spin (90° here)"}}, "readouts": [{"label": "(b) ω_xb", "expr": "w1", "unit": "rad/s", "digits": 3}, {"label": "(b) ω_yb", "expr": "w2", "unit": "rad/s", "digits": 3}, {"label": "(b) ω_zb", "expr": "w3", "unit": "rad/s", "digits": 3}, {"label": "(c) T = m ℓ² (ω_xb² + 2ω_yb² + 4ω_zb²)", "expr": "(m*l^2*(w1^2 + 2*w2^2 + 4*w3^2))", "unit": "J", "digits": 4}, {"label": "(d) |H_G| = m ℓ² √(4ω_xb² + 16ω_yb² + 64ω_zb²)", "expr": "(m*l^2*sqrt(4*w1^2 + 16*w2^2 + 64*w3^2))", "unit": "kg m²/s", "digits": 4}, {"label": "(d) H_G · i0", "expr": "m*l^2*(2*w1*(cos(psi)*cos(phi) - sin(psi)*cos(theta)*sin(phi)) + 4*w2*(-cos(psi)*sin(phi) - sin(psi)*cos(theta)*cos(phi)) + 8*w3*(sin(psi)*sin(theta)))", "unit": "kg m²/s", "digits": 4}, {"label": "(d) H_G · j0", "expr": "m*l^2*(2*w1*(sin(psi)*cos(phi) + cos(psi)*cos(theta)*sin(phi)) + 4*w2*(-sin(psi)*sin(phi) + cos(psi)*cos(theta)*cos(phi)) + 8*w3*(-cos(psi)*sin(theta)))", "unit": "kg m²/s", "digits": 4}, {"label": "(d) H_G · k0", "expr": "m*l^2*(2*w1*(sin(theta)*sin(phi)) + 4*w2*(sin(theta)*cos(phi)) + 8*w3*cos(theta))", "unit": "kg m²/s", "digits": 4}, {"label": "(d) ω · H/|H| = 2T/|H|", "expr": "2*(m*l^2*(w1^2 + 2*w2^2 + 4*w3^2))/(m*l^2*sqrt(4*w1^2 + 16*w2^2 + 64*w3^2))", "unit": "rad/s", "digits": 4}, {"label": "(d) Distance of the invariant plane δ = τℓ (ω · H/|H|)", "expr": "tau*l*2*(m*l^2*(w1^2 + 2*w2^2 + 4*w3^2))/(m*l^2*sqrt(4*w1^2 + 16*w2^2 + 64*w3^2))", "unit": "m", "digits": 4}, {"label": "(c) (x_b²/12 + y_b²/6 + z_b²/3) / ℓ², with r_P = τℓ ω", "expr": "tau^2*(w1^2/12 + w2^2/6 + w3^2/3)", "unit": "", "digits": 4}, {"label": "(f) Herpolhode radius ρ = √(|GP|² − δ²)", "expr": "sqrt(tau^2*l^2*(w1^2 + w2^2 + w3^2) - (tau*l*2*(m*l^2*(w1^2 + 2*w2^2 + 4*w3^2))/(m*l^2*sqrt(4*w1^2 + 16*w2^2 + 64*w3^2)))^2)", "unit": "m", "digits": 4}, {"label": "(f) Polhode 3ω_xb² + 4ω_yb² (16/τ²)", "expr": "3*w1^2 + 4*w2^2", "unit": "1/s²", "digits": 4}, {"label": "(f) Angle of ω from j_b", "expr": "deg(acos(w2/sqrt(w1^2 + w2^2 + w3^2)))", "unit": "deg", "digits": 2}], "vectors": [{"label": "H", "at": ["0", "0", "0"], "comp": ["m*l^2*(2*w1*(cos(psi)*cos(phi) - sin(psi)*cos(theta)*sin(phi)) + 4*w2*(-cos(psi)*sin(phi) - sin(psi)*cos(theta)*cos(phi)) + 8*w3*(sin(psi)*sin(theta)))", "m*l^2*(2*w1*(sin(psi)*cos(phi) + cos(psi)*cos(theta)*sin(phi)) + 4*w2*(-sin(psi)*sin(phi) + cos(psi)*cos(theta)*cos(phi)) + 8*w3*(-cos(psi)*sin(theta)))", "m*l^2*(2*w1*(sin(theta)*sin(phi)) + 4*w2*(sin(theta)*cos(phi)) + 8*w3*cos(theta))"], "scale": 0.25, "cls": "m3-acc"}]}

---

