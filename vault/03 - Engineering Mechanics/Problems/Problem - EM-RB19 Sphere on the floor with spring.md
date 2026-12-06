---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-19
title: "Problem RB-19: Sphere on the floor with spring"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-19: Sphere on the floor with spring"
heading_solution: "Problem RB-19: Sphere on the floor with spring"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-19: Sphere on the floor with spring

## Statement

The motion of a heavy sphere of mass $M$ and radius $a$ is to be analyzed. The sphere rests on a horizontal plane $Oxy$. Moreover, a point $A$ on its surface is attached to a point $C$ on the vertical axis $Oz$ by means of a spring with zero natural length and constant $k$. The distance $|OC|$ is equal to $2a$. An intermediate reference frame is defined in the following way: axis $Gz_2$ is the direction of the line connecting the center of mass of the sphere, $G$, and $A$; axis $Gy_2$ perpendicular to both $Gz_2$ and $Oz$ and, therefore, parallel to the horizontal plane $Oxy$; and $Gx_2$ forming a right-handed reference frame. The position of the sphere is given by $\xi, \eta$, coordinates of the projection of $G$ on the horizontal plane $Oxy$, angle $\psi$ between $Gy_2$ and $Oy$, angle $\theta$ between $Gz_2$ and $Oz$, and angle $\varphi$ corresponding to the rotation of the sphere about the $Gz_2$ axis. Note that the difference between the $Gx_2y_2z_2$ reference frame and a truly body-fixed reference frame is a rotation $\varphi$ about the $Gz_2$ axis.

![[attachments/EM/T8-RB19-figure.png]]
*Figure: Sphere on the plane $Oxy$, with the spring from point $A$ on its surface to point $C$ on the axis $Oz$ at height $2a$, and the axes $x_2$, $y_2$, $z_2$ at $G$. Source: Problems.pdf, p. 49.*

* **(a)** Considering the horizontal plane a smooth surface:
  * **i.** express the angular momentum of the sphere with respect to $G$ as a function of the variables of the problem,
  * **ii.** express force and torque of the spring as a function of the variables of the problem,
  * **iii.** obtain the set of five ordinary differential equations to solve the motion,
  * **iv.** compute also the reaction as a function of the above-mentioned coordinates.
* **(b)** If the horizontal plane is rough, and assuming that the sphere rolls without slipping, indicate the changes on the set of required equations to solve the motion and the reactions.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous solid sphere $b$ of mass $M$, radius $a$ and centre $G$, resting on the horizontal plane $Oxy$ and touching it at one point $P$. A spring of constant $k$ and zero natural length joins the point $A$ of the surface of the sphere to the fixed point $C$ of the vertical axis, at the height $2a$ above $O$. Gravity acts downwards. The spring is massless, so it pulls on $A$ along the line from $A$ to $C$.
* **Fixed frame:** $S_0\{O; \mathbf i, \mathbf j, \mathbf k\}$, the frame $Oxyz$ of the figure, with $\mathbf k$ vertical upwards. It is inertial. The bold letter $\mathbf k$ is the unit vector; the plain $k$ is the spring constant.
* **Intermediate frames:** $S_1\{G; \mathbf i_1, \mathbf j_1, \mathbf k\}$, obtained by turning $\mathcal B_0$ by $\psi$ about $\mathbf k$; $S_2\{G; \mathbf i_2, \mathbf j_2, \mathbf k_2\}$, the frame $Gx_2y_2z_2$ of the statement, obtained by turning $\mathcal B_1$ by $\theta$ about $\mathbf j_1$. Then $\mathbf j_2$ equals $\mathbf j_1$: it is horizontal and normal to both $\mathbf k_2$ and $\mathbf k$, as the statement requires; $\psi$ is the angle from $Oy$ to $Gy_2$ and $\theta$ the angle from $Oz$ to $Gz_2$, which points from $G$ to $A$.
* **Body frame:** $S_b\{G; \mathbf i_b, \mathbf j_b, \mathbf k_2\}$, obtained by turning $\mathcal B_2$ by $\varphi$ about $\mathbf k_2$; this is the rotation by which, in the statement, the frame $Gx_2y_2z_2$ differs from a body frame. The three angles are Euler angles in the order 3-2-3.
* **Coordinates:** $\xi$, $\eta$ (projection of $G$ on the plane), $\psi$, $\theta$, $\varphi$.
* **Degrees of freedom, smooth plane:** six coordinates of a free body minus the no-penetration constraint (Notes.pdf, Eq. 13.1), which fixes the height of $G$ at $a$: five, the five coordinates above. Unknowns: the five coordinates and the normal reaction $N$.
* **Degrees of freedom, rough plane with rolling without slip:** the two no-slip conditions (Notes.pdf, Eq. 13.5) relate rates and cannot be integrated, so the five coordinates are still needed but only three velocities are independent. Unknowns: the five coordinates, $N$ and the two friction components.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the sphere, homogeneous | $M$ | kg |
| Radius | $a$ | m |
| Spring constant, zero natural length | $k$ | N/m |
| Height of the anchor point $C$ on $Oz$ | $2a$ | m |
| Gravity | $g$, along $-\mathbf k$ | m/s$^2$ |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb19-rot-psi.svg]]

> [!derivation] First rotation: psi about k
> **Law:** simple rotation about the third axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View from above with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right and $\mathbf j$ up; a positive $\psi$ turns counterclockwise. Triangle of $\mathbf i_1$: hypotenuse 1, adjacent leg along $\mathbf i$ (cosine), opposite leg along $\mathbf j$ (sine). Triangle of $\mathbf j_1$: hypotenuse 1, adjacent leg along $\mathbf j$ (cosine), opposite leg along minus $\mathbf i$ (sine): the counterclockwise turn about the outward axis carries the tip of $\mathbf j$ to the left.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\psi\,\mathbf i + \sin\psi\,\mathbf j, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i + \cos\psi\,\mathbf j \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi & 0 \cr \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf i &= \cos\psi\,\mathbf i_1 - \sin\psi\,\mathbf j_1, \qquad \mathbf j = \sin\psi\,\mathbf i_1 + \cos\psi\,\mathbf j_1 \quad &\text{(rows of the matrix: the inverse is the transpose)} \\
> \boldsymbol\omega_{10} &= \dot\psi\,\mathbf k \quad &\text{(rotation about the fixed axis $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\psi\,\mathbf i + \sin\psi\,\mathbf j, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i + \cos\psi\,\mathbf j, \qquad \boldsymbol\omega_{10} = \dot\psi\,\mathbf k}$$
>
> **Units:** dimensionless matrix; $[\mathrm{T^{-1}}]$
> **Meaning:** $\psi$ is the angle between $Oy$ and the horizontal axis $Gy_2$, as the statement defines it.

![[attachments/EM-SOL/rb19-rot-theta.svg]]

> [!derivation] Second rotation: theta about j1
> **Law:** simple rotation about the second axis; right-hand rule
> **Source:** Notes.pdf, Sec. 9.2; Notes.pdf, Eq. 9.17
>
> View with $\mathbf j_1$ pointing into the paper (⊗), $\mathbf i_1$ to the right and $\mathbf k$ up; this view is right-handed because the product of $\mathbf k$ and $\mathbf i_1$ is $\mathbf j_1$, and a positive rotation about an axis pointing into the paper looks clockwise. Triangle of $\mathbf i_2$: hypotenuse 1, adjacent leg along $\mathbf i_1$ (cosine of $\theta$), opposite leg along minus $\mathbf k$ (sine): the tip of $\mathbf i_1$ drops, as $Gx_2$ does in the figure. Triangle of $\mathbf k_2$: hypotenuse 1, adjacent leg along $\mathbf k$ (cosine), opposite leg along $\mathbf i_1$ (sine).
>
> $$\begin{aligned}
> \mathbf i_2 &= \cos\theta\,\mathbf i_1 - \sin\theta\,\mathbf k, \qquad \mathbf k_2 = \sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf k, \qquad \mathbf j_2 = \mathbf j_1 \quad &\text{(legs of the two triangles; rotation axis unchanged)} \\
> [{}_1R_2] &= \begin{bmatrix} \cos\theta & 0 & \sin\theta \cr 0 & 1 & 0 \cr -\sin\theta & 0 & \cos\theta \end{bmatrix} \quad &\text{(columns: $\mathbf i_2$, $\mathbf j_2$, $\mathbf k_2$ in $\mathcal B_1$)} \\
> \det[{}_1R_2] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the second row)} \\
> [{}_1R_2][{}_1R_2]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & 0 & -\cos\theta\sin\theta + \sin\theta\cos\theta \cr 0 & 1 & 0 \cr -\sin\theta\cos\theta + \cos\theta\sin\theta & 0 & \sin^2\theta + \cos^2\theta \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf i_1 &= \cos\theta\,\mathbf i_2 + \sin\theta\,\mathbf k_2, \qquad \mathbf k = -\sin\theta\,\mathbf i_2 + \cos\theta\,\mathbf k_2 \quad &\text{(rows: the inverse is the transpose)} \\
> \mathbf k_2 &= \sin\theta\cos\psi\,\mathbf i + \sin\theta\sin\psi\,\mathbf j + \cos\theta\,\mathbf k \quad &\text{($\mathbf i_1$ of the first rotation)} \\
> \boldsymbol\omega_{21} &= \dot\theta\,\mathbf j_2 \quad &\text{(rotation about $\mathbf j_1$, equal to $\mathbf j_2$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\theta\,\mathbf i_2 + \sin\theta\,\mathbf k_2, \qquad \mathbf k = -\sin\theta\,\mathbf i_2 + \cos\theta\,\mathbf k_2, \qquad \mathbf k_2 = \sin\theta\cos\psi\,\mathbf i + \sin\theta\sin\psi\,\mathbf j + \cos\theta\,\mathbf k}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** $\theta$ is the angle between $Oz$ and $GA$; with $\theta$ zero the point $A$ is at the top of the sphere, at the height of $C$.

![[attachments/EM-SOL/rb19-rot-phi.svg]]

> [!derivation] Third rotation: phi about k2
> **Law:** simple rotation about the third axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.18; Notes.pdf, Sec. 9.2
>
> View with $\mathbf k_2$ out of the paper (⊙), $\mathbf i_2$ to the right and $\mathbf j_2$ up; the triangles are those of the first rotation with $\varphi$ in place of $\psi$.
>
> $$\begin{aligned}
> \mathbf i_b &= \cos\varphi\,\mathbf i_2 + \sin\varphi\,\mathbf j_2, \qquad \mathbf j_b = -\sin\varphi\,\mathbf i_2 + \cos\varphi\,\mathbf j_2 \quad &\text{(adjacent legs along $\mathbf i_2$ and $\mathbf j_2$; tip of $\mathbf j_2$ towards minus $\mathbf i_2$)} \\
> [{}_2R_b] &= \begin{bmatrix} \cos\varphi & -\sin\varphi & 0 \cr \sin\varphi & \cos\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_2$ in $\mathcal B_2$)} \\
> \det[{}_2R_b] &= 1\cdot\left(\cos^2\varphi + \sin^2\varphi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_2R_b][{}_2R_b]^T &= \begin{bmatrix} \cos^2\varphi + \sin^2\varphi & \cos\varphi\sin\varphi - \sin\varphi\cos\varphi & 0 \cr \sin\varphi\cos\varphi - \cos\varphi\sin\varphi & \sin^2\varphi + \cos^2\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{b2} &= \dot\varphi\,\mathbf k_2 \quad &\text{(rotation about $\mathbf k_2$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_b = \cos\varphi\,\mathbf i_2 + \sin\varphi\,\mathbf j_2, \qquad \mathbf j_b = -\sin\varphi\,\mathbf i_2 + \cos\varphi\,\mathbf j_2, \qquad \boldsymbol\omega_{b2} = \dot\varphi\,\mathbf k_2}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** the spin about $GA$ does not move $A$, so it does not change the spring force.

> [!derivation] Angular velocities of the sphere and of the frame Gx2y2z2
> **Law:** composition of the angular velocities of the simple rotations
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Sec. 15.1
>
> $$\begin{aligned}
> \boldsymbol\omega_{20} &= \boldsymbol\omega_{21} + \boldsymbol\omega_{10} = \dot\theta\,\mathbf j_2 + \dot\psi\left(-\sin\theta\,\mathbf i_2 + \cos\theta\,\mathbf k_2\right) \quad &\text{(composition; $\mathbf k$ in $\mathcal B_2$)} \\
> \boldsymbol\omega_{b0} &= \boldsymbol\omega_{b2} + \boldsymbol\omega_{20} = -\dot\psi\sin\theta\,\mathbf i_2 + \dot\theta\,\mathbf j_2 + \left(\dot\psi\cos\theta + \dot\varphi\right)\mathbf k_2 \quad &\text{(add the spin; Eq. 9.21)} \\
> \boldsymbol\omega_{b0} &= \dot\psi\,\mathbf k + \dot\theta\left(-\sin\psi\,\mathbf i + \cos\psi\,\mathbf j\right) + \dot\varphi\left(\sin\theta\cos\psi\,\mathbf i + \sin\theta\sin\psi\,\mathbf j + \cos\theta\,\mathbf k\right) \quad &\text{(same vector in $\mathcal B_0$)} \\
> \omega_x &= -\dot\theta\sin\psi + \dot\varphi\sin\theta\cos\psi, \qquad \omega_y = \dot\theta\cos\psi + \dot\varphi\sin\theta\sin\psi \quad &\text{(horizontal components, used for rolling)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0} = -\dot\psi\sin\theta\,\mathbf i_2 + \dot\theta\,\mathbf j_2 + n\,\mathbf k_2, \qquad n = \dot\psi\cos\theta + \dot\varphi, \qquad \boldsymbol\omega_{20} = -\dot\psi\sin\theta\,\mathbf i_2 + \dot\theta\,\mathbf j_2 + \dot\psi\cos\theta\,\mathbf k_2}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ in every term
> **Meaning:** the sphere and the frame $Gx_2y_2z_2$ differ only by the spin along $\mathbf k_2$; $n$ is the total spin of the sphere about $GA$.

![[attachments/EM-SOL/rb19-spring.svg]]

> [!derivation] Positions of G, A and C, the spring vector and the contact point
> **Law:** position vectors as sums of segments; no penetration; velocity field of the rigid body
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.1; Notes.pdf, Sec. 13.2
>
> The plane is tangent to the sphere at $P$ and the normal to a sphere passes through its centre, so $P$ is straight below $G$ and $G$ is at the height $a$. Write $\rho_1$ and $\rho_2$ for the components of the horizontal position of $G$ along $\mathbf i_1$ and $\mathbf j_1$.
>
> $$\begin{aligned}
> \mathbf r_0^G &= \xi\,\mathbf i + \eta\,\mathbf j + a\,\mathbf k, \qquad \mathbf r_G^A = a\,\mathbf k_2, \qquad \mathbf r_0^C = 2a\,\mathbf k, \qquad \mathbf r_G^P = -a\,\mathbf k \quad &\text{(definitions of the statement)} \\
> \overrightarrow{AC} &= \mathbf r_0^C - \mathbf r_0^G - \mathbf r_G^A = -\xi\,\mathbf i - \eta\,\mathbf j + a\,\mathbf k - a\,\mathbf k_2 \quad &\text{(head minus tail)} \\
> &= -\left(\xi + a\sin\theta\cos\psi\right)\mathbf i - \left(\eta + a\sin\theta\sin\psi\right)\mathbf j + a\left(1 - \cos\theta\right)\mathbf k \quad &\text{(in $\mathcal B_0$, with $\mathbf k_2$ of the second rotation)} \\
> -\xi\,\mathbf i - \eta\,\mathbf j &= -\rho_1\,\mathbf i_1 - \rho_2\,\mathbf j_1, \qquad \rho_1 = \xi\cos\psi + \eta\sin\psi, \quad \rho_2 = -\xi\sin\psi + \eta\cos\psi \quad &\text{($\mathbf i$ and $\mathbf j$ in $\mathcal B_1$)} \\
> \overrightarrow{AC} &= -\left(\rho_1\cos\theta + a\sin\theta\right)\mathbf i_2 - \rho_2\,\mathbf j_2 + \left(a\cos\theta - a - \rho_1\sin\theta\right)\mathbf k_2 \quad &\text{(in $\mathcal B_2$, with $\mathbf i_1$ and $\mathbf k$ of the second rotation)} \\
> \boldsymbol\omega\times\left(-a\,\mathbf k\right) &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr \omega_x & \omega_y & \omega_z \cr 0 & 0 & -a \end{vmatrix} = -a\,\omega_y\,\mathbf i + a\,\omega_x\,\mathbf j \quad &\text{(expand along the first row; $\overrightarrow{GP} = -a\,\mathbf k$)} \\
> \mathbf v_0^G &= \dot\xi\,\mathbf i + \dot\eta\,\mathbf j, \qquad \mathbf v_0^{P(b)} = \left(\dot\xi - a\,\omega_y\right)\mathbf i + \left(\dot\eta + a\,\omega_x\right)\mathbf j \quad &\text{(velocity field from $G$; the product of the angular velocity with $-a\,\mathbf k$ by its determinant)}
> \end{aligned}$$
>
> $$\boxed{\overrightarrow{AC} = -\left(\xi + a\sin\theta\cos\psi\right)\mathbf i - \left(\eta + a\sin\theta\sin\psi\right)\mathbf j + a\left(1 - \cos\theta\right)\mathbf k, \qquad \mathbf v_0^{P(b)} = \left(\dot\xi - a\,\omega_y\right)\mathbf i + \left(\dot\eta + a\,\omega_x\right)\mathbf j}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the vertical component of the spring vector is never negative: $A$ is never above the height $2a$ of $C$, so the vertical component of the spring force is never downward; it vanishes when $A$ is at the top. The contact velocity has no vertical component (no penetration); on a smooth plane its horizontal components are free.

### Center of Mass and Inertia Tensor

> [!derivation] Centre of mass and inertia tensor of the sphere
> **Law:** mass, centre of mass and moments of inertia as volume integrals in spherical coordinates (jacobian $r^2\sin\chi$); relation between the three axial moments and the polar integral
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.13; Notes.pdf, Eq. 10.15; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 21]
>
> Spherical coordinates about $G$: distance $r$ from 0 to $a$, colatitude $\chi$ from 0 to $\pi$, longitude $\lambda$ from 0 to $2\pi$; volume element $r^2\sin\chi\,dr\,d\chi\,d\lambda$; density $\rho$.
>
> $$\begin{aligned}
> V &= \int_0^{2\pi}d\lambda\int_0^{\pi}\sin\chi\,d\chi\int_0^a r^2\,dr = 2\pi\left[-\cos\chi\right]_0^{\pi}\left[\frac{r^3}{3}\right]_0^a \quad &\text{(separable integral; antiderivatives)} \\
> &= 2\pi\left(-\cos\pi + \cos 0\right)\left(\frac{a^3}{3} - 0\right) = \frac{4\pi a^3}{3} \quad &\text{(Barrow's rule)} \\
> \rho &= \frac{3M}{4\pi a^3}, \qquad \mathbf r_G^G = \mathbf 0 \quad &\text{(homogeneous; every plane through the centre is a plane of symmetry)} \\
> I_x + I_y + I_z &= 2\int r^2\,dm = 2\rho\cdot 2\pi\cdot 2\cdot\left[\frac{r^5}{5}\right]_0^a = \frac{8\pi\rho a^5}{5} \quad &\text{(Eq. 10.13; same angular factors; Barrow's rule)} \\
> &= \frac{8\pi a^5}{5}\cdot\frac{3M}{4\pi a^3} = \frac65\,Ma^2 \quad &\text{(value of $\rho$)} \\
> I_x &= I_y = I_z = \frac25\,Ma^2 \quad &\text{(the three axes are equivalent for a sphere)} \\
> \left[\frac{\sin^2\lambda}{2}\right]_0^{2\pi} &= 0, \quad \left[\sin\lambda\right]_0^{2\pi} = 0, \quad \left[-\cos\lambda\right]_0^{2\pi} = 0 \quad &\text{(longitude integrals of $\cos\lambda\sin\lambda$, $\cos\lambda$, $\sin\lambda$: products of inertia zero, Eq. 10.15)} \\
> [R]\left(\tfrac25 Ma^2[U]\right)[R]^T &= \tfrac25 Ma^2\,[U] \quad &\text{(any change of basis, Eq. 10.41)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G = \frac25\,Ma^2\begin{bmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{bmatrix} \ \text{in every basis, in particular in } Gx_2y_2z_2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the frame $Gx_2y_2z_2$ is not attached to the sphere, but the tensor has the same constant components there, which is what makes that frame convenient.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Part (a)i: momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum from the tensor; Koenig's decomposition
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]; [Lecture 9, Slide 10]
>
> $$\begin{aligned}
> \mathbf p_0 &= M\left(\dot\xi\,\mathbf i + \dot\eta\,\mathbf j\right) \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{G,0} &= \frac25\,Ma^2\begin{bmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{bmatrix}\begin{bmatrix} -\dot\psi\sin\theta \cr \dot\theta \cr n \end{bmatrix} \quad &\text{(Eq. 11.12 in $\mathcal B_2$)} \\
> &= \frac25\,Ma^2\left(-\dot\psi\sin\theta\,\mathbf i_2 + \dot\theta\,\mathbf j_2 + n\,\mathbf k_2\right) \quad &\text{(row by column)} \\
> T_0 &= \frac12\,M\left(\dot\xi^2 + \dot\eta^2\right) + \frac15\,Ma^2\left(\dot\psi^2\sin^2\theta + \dot\theta^2 + n^2\right) \quad &\text{(Eq. 11.31)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G,0} = \frac25\,Ma^2\left[-\dot\psi\sin\theta\,\mathbf i_2 + \dot\theta\,\mathbf j_2 + \left(\dot\psi\cos\theta + \dot\varphi\right)\mathbf k_2\right]}$$
>
> **Units:** kg m$^2$/s; J
> **Meaning:** the angular momentum is parallel to the angular velocity; written in $Gx_2y_2z_2$ its components do not depend on $\varphi$.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb19-fbd.svg]]

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-Mg\,\mathbf k$ | applied, conservative |
| Spring | $A$ | $k$ times the vector from $A$ to $C$ | applied, conservative |
| Normal reaction | $P$ | $N\,\mathbf k$ | constraint |
| Friction (part (b) only) | $P$ | $F_x\,\mathbf i + F_y\,\mathbf j$, unknown | constraint |

> [!derivation] Part (a)ii: force and torque of the spring
> **Law:** linear spring of zero natural length; moment about $G$ by a determinant in $\mathcal B_2$
> **Source:** Notes.pdf, Eq. 5.1; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 2.6
>
> A spring of zero natural length pulls each end towards the other with a force equal to the constant times the full extension vector.
>
> $$\begin{aligned}
> \mathbf F_s &= k\,\overrightarrow{AC} = -k\left(\xi + a\sin\theta\cos\psi\right)\mathbf i - k\left(\eta + a\sin\theta\sin\psi\right)\mathbf j + ka\left(1 - \cos\theta\right)\mathbf k \quad &\text{(Eq. 5.1 in vector form)} \\
> \mathbf M_{G,s} &= \mathbf r_G^A\times\mathbf F_s = \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr 0 & 0 & a \cr -k\left(\rho_1\cos\theta + a\sin\theta\right) & -k\rho_2 & k\left(a\cos\theta - a - \rho_1\sin\theta\right) \end{vmatrix} \quad &\text{(arm $a\,\mathbf k_2$; spring vector in $\mathcal B_2$)} \\
> &= \mathbf i_2\left(0 + ka\rho_2\right) - \mathbf j_2\left(0 + ka\left(\rho_1\cos\theta + a\sin\theta\right)\right) + \mathbf k_2\,(0 - 0) \quad &\text{(expand along the first row)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_{G,s} = ka\left(-\xi\sin\psi + \eta\cos\psi\right)\mathbf i_2 - ka\left(\left(\xi\cos\psi + \eta\sin\psi\right)\cos\theta + a\sin\theta\right)\mathbf j_2}$$
>
> **Units:** N; N m
> **Meaning:** the torque of the spring is normal to $GA$, so it never changes the spin about $GA$; the weight acts at $G$ and the normal reaction passes through $G$, so on the smooth plane the spring is the only source of moment.

> [!derivation] Part (a)iii and (a)iv: force equation and normal reaction
> **Law:** Newton's second law for the centre of mass
> **Source:** Notes.pdf, Eq. 12.8; [Lecture 10, Slide 4]
>
> $$\begin{aligned}
> M\,\mathbf a_0^G &= \mathbf F_s - Mg\,\mathbf k + N\,\mathbf k \quad &\text{(Eq. 12.8, smooth plane)} \\
> \mathbf a_0^G &= \ddot\xi\,\mathbf i + \ddot\eta\,\mathbf j \quad &\text{(second derivative of the position; height constant)} \\
> M\,\ddot\xi &= -k\left(\xi + a\sin\theta\cos\psi\right) \quad &\text{(component along $\mathbf i$)} \\
> M\,\ddot\eta &= -k\left(\eta + a\sin\theta\sin\psi\right) \quad &\text{(component along $\mathbf j$)} \\
> 0 &= ka\left(1 - \cos\theta\right) - Mg + N \quad &\text{(component along $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{M\,\ddot\xi = -k\left(\xi + a\sin\theta\cos\psi\right), \qquad M\,\ddot\eta = -k\left(\eta + a\sin\theta\sin\psi\right), \qquad N = Mg - ka\left(1 - \cos\theta\right)}$$
>
> **Units:** N in every term
> **Meaning:** the spring pulls $G$ towards the vertical through $C$, shifted by the horizontal offset of $A$ from $G$. The normal reaction depends only on $\theta$: it equals the weight with $A$ at the top and is smallest, $Mg - 2ka$, with $A$ at the bottom; the sphere stays on the plane while it is positive.

> [!derivation] Part (a)iii: moment equation about G
> **Law:** moment equation about the centre of mass; Coriolis theorem between $S_0$ and $Gx_2y_2z_2$; vector product by its determinant
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 12.20
>
> Write $I$ for the moment of inertia two fifths of $Ma^2$. The pole $G$ is allowed because the term in the velocity of the pole of Eq. 12.13 vanishes for the centre of mass.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 &= \left.\frac{d\mathbf H_{G,0}}{dt}\right|_2 + \boldsymbol\omega_{20}\times\mathbf H_{G,0} \quad &\text{(Coriolis theorem, Eq. 3.8)} \\
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_2 &= I\left(-\ddot\psi\sin\theta - \dot\psi\cos\theta\,\dot\theta\right)\mathbf i_2 + I\ddot\theta\,\mathbf j_2 + I\dot n\,\mathbf k_2 \quad &\text{(derivatives of the components; product and chain rules)} \\
> \boldsymbol\omega_{20}\times\mathbf H_{G,0} &= I\begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr -\dot\psi\sin\theta & \dot\theta & \dot\psi\cos\theta \cr -\dot\psi\sin\theta & \dot\theta & n \end{vmatrix} \quad &\text{(determinant form)} \\
> &= I\left[\mathbf i_2\,\dot\theta\left(n - \dot\psi\cos\theta\right) - \mathbf j_2\left(-\dot\psi\sin\theta\,n + \dot\psi^2\sin\theta\cos\theta\right) + \mathbf k_2\left(-\dot\psi\sin\theta\,\dot\theta + \dot\theta\dot\psi\sin\theta\right)\right] \quad &\text{(expand along the first row)} \\
> &= I\left(\dot\theta\dot\varphi\,\mathbf i_2 + \dot\psi\dot\varphi\sin\theta\,\mathbf j_2\right) \quad &\text{($n$ minus the rate of $\psi$ times the cosine is the rate of $\varphi$)} \\
> I\left(-\ddot\psi\sin\theta - \dot\psi\dot\theta\cos\theta + \dot\theta\dot\varphi\right) &= ka\,\rho_2 \quad &\text{(component along $\mathbf i_2$)} \\
> I\left(\ddot\theta + \dot\psi\dot\varphi\sin\theta\right) &= -ka\left(\rho_1\cos\theta + a\sin\theta\right) \quad &\text{(component along $\mathbf j_2$)} \\
> I\,\dot n &= 0 \quad &\text{(component along $\mathbf k_2$)}
> \end{aligned}$$
>
> $$\boxed{\tfrac25 Ma\left(-\ddot\psi\sin\theta - \dot\psi\dot\theta\cos\theta + \dot\theta\dot\varphi\right) = k\left(-\xi\sin\psi + \eta\cos\psi\right), \quad \tfrac25 Ma\left(\ddot\theta + \dot\psi\dot\varphi\sin\theta\right) = -k\left(\left(\xi\cos\psi + \eta\sin\psi\right)\cos\theta + a\sin\theta\right), \quad \dot\psi\cos\theta + \dot\varphi = n_0}$$
>
> **Units:** N in the first two equations (each side divided by $a$); $[\mathrm{T^{-1}}]$ for $n_0$
> **Meaning:** the spin about the moving axis $GA$ is conserved for two reasons together: no force has a moment along $GA$ (the spring acts on $GA$ itself and the other forces pass through $G$), and the gyroscopic term has no component along $GA$ because the tensor is isotropic. With the two force equations, these are the five ordinary differential equations for $\xi$, $\eta$, $\psi$, $\theta$, $\varphi$.

#### Part (b): rough plane, rolling without slip

> [!derivation] Changes to the equations and to the reactions
> **Law:** no-slip conditions; friction as an unknown reaction; moment of the friction about $G$ by a determinant
> **Source:** Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2; Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13
>
> Write the friction in $\mathcal B_1$ as $F_1\,\mathbf i_1 + F_2\,\mathbf j_1$, so that $F_1$ is the $\mathbf i$ component times the cosine of $\psi$ plus the $\mathbf j$ component times its sine, and $F_2$ minus the $\mathbf i$ component times the sine plus the $\mathbf j$ component times the cosine.
>
> $$\begin{aligned}
> \dot\xi &= a\left(\dot\theta\cos\psi + \dot\varphi\sin\theta\sin\psi\right), \qquad \dot\eta = -a\left(-\dot\theta\sin\psi + \dot\varphi\sin\theta\cos\psi\right) \quad &\text{(contact velocity zero, Eq. 13.5)} \\
> M\,\ddot\xi &= -k\left(\xi + a\sin\theta\cos\psi\right) + F_x, \qquad M\,\ddot\eta = -k\left(\eta + a\sin\theta\sin\psi\right) + F_y \quad &\text{(force equation with the friction)} \\
> \left(-a\,\mathbf k\right)\times\left(F_1\,\mathbf i_1 + F_2\,\mathbf j_1\right) &= -aF_1\,\mathbf j_1 + aF_2\,\mathbf i_1 \quad &\text{($\mathbf k\times\mathbf i_1 = \mathbf j_1$, $\mathbf k\times\mathbf j_1 = -\mathbf i_1$)} \\
> &= aF_2\cos\theta\,\mathbf i_2 - aF_1\,\mathbf j_2 + aF_2\sin\theta\,\mathbf k_2 \quad &\text{($\mathbf i_1$ of the second rotation)} \\
> I\left(-\ddot\psi\sin\theta - \dot\psi\dot\theta\cos\theta + \dot\theta\dot\varphi\right) &= ka\,\rho_2 + aF_2\cos\theta \quad &\text{(component along $\mathbf i_2$)} \\
> I\left(\ddot\theta + \dot\psi\dot\varphi\sin\theta\right) &= -ka\left(\rho_1\cos\theta + a\sin\theta\right) - aF_1 \quad &\text{(component along $\mathbf j_2$)} \\
> I\,\frac{d}{dt}\left(\dot\psi\cos\theta + \dot\varphi\right) &= aF_2\sin\theta \quad &\text{(component along $\mathbf k_2$)} \\
> N &= Mg - ka\left(1 - \cos\theta\right) \quad &\text{(vertical component unchanged: the friction is horizontal)}
> \end{aligned}$$
>
> $$\boxed{\text{7 equations (2 forces, 3 moments, 2 rolling conditions) for } \xi, \eta, \psi, \theta, \varphi, F_x, F_y; \qquad N = Mg - ka\left(1 - \cos\theta\right)}$$
>
> **Units:** N for the forces; N m for the moments; m/s for the rolling conditions
> **Meaning:** the friction becomes two more unknowns, balanced by the two rolling conditions. It enters the two force equations and all three moment equations; in particular the spin about $GA$ is no longer conserved, because the friction has the moment $aF_2\sin\theta$ about $GA$ whenever that axis is tilted. The normal reaction keeps the same expression. The friction can be eliminated with the force equations, $F_x$ equal to $M$ times the second rate of $\xi$ plus the spring term, and three second-order moment equations remain, which together with the two first-order rolling relations give five equations for the five coordinates.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a)i Angular momentum about $G$ | $\tfrac25 Ma^2\left[-\dot\psi\sin\theta\,\mathbf i_2 + \dot\theta\,\mathbf j_2 + (\dot\psi\cos\theta + \dot\varphi)\,\mathbf k_2\right]$ |
| (a)ii Spring force | $-k(\xi + a\sin\theta\cos\psi)\,\mathbf i - k(\eta + a\sin\theta\sin\psi)\,\mathbf j + ka(1 - \cos\theta)\,\mathbf k$ at $A$ |
| (a)ii Spring torque about $G$ | $ka(-\xi\sin\psi + \eta\cos\psi)\,\mathbf i_2 - ka\left((\xi\cos\psi + \eta\sin\psi)\cos\theta + a\sin\theta\right)\mathbf j_2$ |
| (a)iii Five equations | $M\ddot\xi = -k(\xi + a\sin\theta\cos\psi)$; $M\ddot\eta = -k(\eta + a\sin\theta\sin\psi)$; $\tfrac25 Ma(-\ddot\psi\sin\theta - \dot\psi\dot\theta\cos\theta + \dot\theta\dot\varphi) = k(-\xi\sin\psi + \eta\cos\psi)$; $\tfrac25 Ma(\ddot\theta + \dot\psi\dot\varphi\sin\theta) = -k((\xi\cos\psi + \eta\sin\psi)\cos\theta + a\sin\theta)$; $\dot\psi\cos\theta + \dot\varphi = n_0$ |
| (a)iv Reaction | $N\,\mathbf k$ with $N = Mg - ka(1 - \cos\theta)$ |
| (b) Rough plane | add $F_x\,\mathbf i + F_y\,\mathbf j$ at $P$ to the force equations and its moment $aF_2\cos\theta\,\mathbf i_2 - aF_1\,\mathbf j_2 + aF_2\sin\theta\,\mathbf k_2$ to the moment equations (the third one loses its first integral), plus the two rolling conditions; $N$ unchanged |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with an independent derivation and limiting cases.

> [!derivation] Check: energy integral on the smooth plane
> **Law:** conservation of the mechanical energy; potential of a spring of zero natural length and of the weight
> **Source:** Notes.pdf, Eq. 5.2; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34
>
> $$\begin{aligned}
> V_0 &= \frac12\,k\left|\overrightarrow{AC}\right|^2 + Mga \quad &\text{(Eq. 5.2 with the extension equal to the length; Eq. 12.34 with $G$ at height $a$)} \\
> \left|\overrightarrow{AC}\right|^2 &= \left(\xi + a\sin\theta\cos\psi\right)^2 + \left(\eta + a\sin\theta\sin\psi\right)^2 + a^2\left(1 - \cos\theta\right)^2 \quad &\text{(components in $\mathcal B_0$)} \\
> \dot W_P &= N\,\mathbf k\cdot\mathbf v_0^{P(b)} = 0 \quad &\text{(the contact velocity is horizontal)} \\
> T_0 + V_0 &= E_0 \quad &\text{(Eq. 12.33)}
> \end{aligned}$$
>
> $$\boxed{\frac12 M\left(\dot\xi^2 + \dot\eta^2\right) + \frac15 Ma^2\left(\dot\psi^2\sin^2\theta + \dot\theta^2 + n_0^2\right) + \frac12 k\left|\overrightarrow{AC}\right|^2 = E_0 - Mga}$$
>
> **Units:** J in every term
> **Meaning:** the five equations of part (a) were also obtained independently from these kinetic and potential energies with the five coordinates (Lagrange's equations, used only as a check); the two force equations and the equations for $\theta$ and $\varphi$ coincide term by term, and the equation for $\psi$ is the combination of the components along $\mathbf i_2$ and $\mathbf k_2$ that gives the moment about the vertical $\mathbf k$.

**Limiting cases and consistency:**

* **Equilibrium.** With $G$ above $O$ and $A$ at the top ($\xi$, $\eta$, $\theta$ zero), $A$ coincides with $C$, the spring is unstretched, every right-hand side vanishes and $N$ equals $Mg$: an equilibrium.
* **No spring.** With $k$ zero, $G$ moves uniformly on the plane and the three moment equations are those of a free sphere, whose angular velocity is constant.
* **Lift-off.** On the smooth plane the reaction can only vanish if the spring pulls hard enough: $N$ becomes zero for $ka(1 - \cos\theta)$ equal to $Mg$, possible only if $2ka$ exceeds $Mg$.
* **Dimensions.** $k$ times a length is a force; the equations with the factor two fifths of $Ma$ have N on both sides.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Sphere tied to the vertical axis by a spring (RB-19)", "intro": "Unit values: M = 1 kg, a = 1 m, k = 1 N/m, g = 9.81 m/s²; sample position ξ = a, η = 2a and sample rates ψ̇ = θ̇ = 0.5 rad/s, φ̇ = 1 rad/s. Angles read from the figure: ψ = 90° (y2 along −x, x2 towards +y and down), θ = 30°, φ = 0. The archetype has 3-1-3 angles, not the 3-2-3 angles of the statement: the same orientation is reached with ψ_sim = ψ + 90° and φ_sim = φ − 90°, the nutation being the same, so the sliders show ψ + 90° and φ − 90°; the readouts are written in the angles of the statement. G is at the origin of the left view, the circles are the sphere, Q is the point A (on the axis z2), and the pink arrow is the spring from A to C, at the height 2a on the axis Oz. The plane is not drawn.", "params": {"sequence": "313", "shape": "sphere", "R": 1.0, "psidot": 0.5, "thetadot": 0.5, "phidot": 1.0, "px": 0, "py": 0, "pz": 1.0, "extent": 2.2, "a": 1.0, "M": 1.0, "k": 1.0, "g": 9.81, "xi": 1.0, "eta": 2.0}, "defaults": {"psi": 180, "theta": 30, "phi": -90}, "sliders": {"psi": {"label": "ψ + 90° of the statement (as ψ)"}, "phi": {"label": "φ − 90° of the statement (as φ)"}}, "readouts": [{"label": "Angle ψ of the statement", "expr": "deg(psi - pi/2)", "unit": "deg", "digits": 1}, {"label": "Angle φ of the statement", "expr": "deg(phi + pi/2)", "unit": "deg", "digits": 1}, {"label": "(a)i H_G · i_2 = −(2/5) M a² ψ̇ sin θ", "expr": "-0.4*M*a^2*psidot*sin(theta)", "unit": "kg m²/s", "digits": 4}, {"label": "(a)i H_G · j_2 = (2/5) M a² θ̇", "expr": "0.4*M*a^2*thetadot", "unit": "kg m²/s", "digits": 4}, {"label": "(a)i H_G · k_2 = (2/5) M a² (ψ̇ cos θ + φ̇)", "expr": "0.4*M*a^2*(psidot*cos(theta) + phidot)", "unit": "kg m²/s", "digits": 4}, {"label": "|ω| = √(ψ̇² sin²θ + θ̇² + (ψ̇ cos θ + φ̇)²)", "expr": "sqrt(psidot^2*sin(theta)^2 + thetadot^2 + (psidot*cos(theta) + phidot)^2)", "unit": "rad/s", "digits": 4}, {"label": "(a)ii Spring force · i = −k (ξ + a sin θ cos ψ)", "expr": "-k*(xi + a*sin(theta)*cos(psi - pi/2))", "unit": "N", "digits": 4}, {"label": "(a)ii Spring force · j = −k (η + a sin θ sin ψ)", "expr": "-k*(eta + a*sin(theta)*sin(psi - pi/2))", "unit": "N", "digits": 4}, {"label": "(a)ii Spring force · k = k a (1 − cos θ)", "expr": "k*a*(1 - cos(theta))", "unit": "N", "digits": 4}, {"label": "(a)ii Torque · i_2 = k a (−ξ sin ψ + η cos ψ)", "expr": "k*a*(-xi*sin(psi - pi/2) + eta*cos(psi - pi/2))", "unit": "N m", "digits": 4}, {"label": "(a)ii Torque · j_2 = −k a ((ξ cos ψ + η sin ψ) cos θ + a sin θ)", "expr": "-k*a*((xi*cos(psi - pi/2) + eta*sin(psi - pi/2))*cos(theta) + a*sin(theta))", "unit": "N m", "digits": 4}, {"label": "(a)iv N = M g − k a (1 − cos θ)", "expr": "M*g - k*a*(1 - cos(theta))", "unit": "N", "digits": 4}, {"label": "(a)iii ξ̈ = −(k/M)(ξ + a sin θ cos ψ)", "expr": "-k/M*(xi + a*sin(theta)*cos(psi - pi/2))", "unit": "m/s²", "digits": 4}, {"label": "|AC|² (spring energy ½ k |AC|²)", "expr": "(xi + a*sin(theta)*cos(psi - pi/2))^2 + (eta + a*sin(theta)*sin(psi - pi/2))^2 + a^2*(1 - cos(theta))^2", "unit": "m²", "digits": 4}], "vectors": [{"label": "spring", "at": ["a*sin(theta)*sin(psi)", "-a*sin(theta)*cos(psi)", "a*cos(theta)"], "comp": ["-xi - a*sin(theta)*sin(psi)", "-eta + a*sin(theta)*cos(psi)", "a - a*cos(theta)"], "scale": 1, "cls": "m3-w"}]}

---

