---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-15
title: "Problem RB-15: Rocking hollow hemisphere"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-15: Rocking hollow hemisphere"
heading_solution: "Problem RB-15: Rocking hollow hemisphere"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-15: Rocking hollow hemisphere

## Statement

An empty homegeneous [sic] semi-sphere of mass $m$, radius $a$ and negligible thickness is moving on a smooth horizontal plane. An auxiliar [sic] reference frame $Gxyz$ can be defined in the following way: the $Gz$ axis is the axis of revolution of the semi-sphere and is oriented towards the edge of the semi-sphere; the $Gx$ is always parallel to the plane $O_1x_1y_1$ and perpendicular to $Gz$; and finally $Gy$ is orthogonal to $Gz$ and $Gx$, contituting [sic] a right-handed reference system. The position of the sphere is determined by five parameters: the coordinates $\xi$, $\eta$ of the projection of $G$ on the plane $O_1x_1y_1$; the angle $\psi$ between $Gx$ and $O_1x_1$; the angle $\theta$ between $Gz$ and $O_1z_1$; and the angle $\varphi$ of the rotation of the semi-sphere about the $Gz$ axis.

* **(a)** Compute the inertia tensor of the semi-sphere with respect to its center $O$ and a set of axis parallel to $Gxyz$. It can be deduced from symmetry considerations, knowing that the moment of inertia of a spherical shell of radius $R$ and mass $M$ with respect an axis that passes through its center is $I = 2MR^2/3$.
* **(b)** Determine the position of the center of mass of the semi-sphere.
* **(c)** Determine the inertia tensor at $G$
* **(d)** Determine the angular velocity of the semi-sphere expressed as a function of $\psi,\theta,\varphi$ and its time derivatives.
* **(e)** Determine the kinetic energy of the semi-sphere as a function of the parameters that determine its position and their time derivatives.
* **(f)** Write down and integrate the linear momentum equation (a) with respect to the axis $O_1x_1$ and $O_1y_1$
* **(g)** Write down and compute the first integral (b) of the angular momentum equation with respect to the $Gz$ axis.
* **(h)** Write down and compute the first integral (c) of the angular momentum equation with respect to the vertical along $G$.
* **(i)** Write down and get a first integral (d) from the energy equation.

![[attachments/EM/T8-RB15-figure.png]]
*Figure: Semi-sphere with the auxiliary frame $Gxyz$ and the fixed frame $O_1x_1y_1z_1$, with the centre $O$ and the centre of mass $G$ Source: Problems.pdf, p. 46.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a thin homogeneous hemispherical shell $b$ of mass $m$ and radius $a$, with centre $O$ (the centre of the sphere, in the plane of the rim), resting with its curved side on a smooth horizontal plane. Gravity acts downwards. The contact is a single point $P$ and, being smooth, transmits only a normal force.
* **Fixed frame:** $S_0\{O_1; \mathbf i_1, \mathbf j_1, \mathbf k_1\}$, the frame $O_1x_1y_1z_1$ of the statement: $O_1$ on the plane, $\mathbf k_1$ vertical upwards. It is inertial.
* **Intermediate frame:** $S_1\{G; \mathbf i, \mathbf j', \mathbf k_1\}$, obtained by turning $\mathcal B_0$ by $\psi$ about $\mathbf k_1$; $\mathbf i$ is the horizontal axis $Gx$ of the statement.
* **Auxiliary frame of the statement:** $Gxyz$, that is $S_2\{G; \mathbf i, \mathbf j, \mathbf k\}$, obtained by turning $S_1$ by $\theta$ about $\mathbf i$: $\mathbf k$ is the axis of revolution, oriented from the pole towards the rim, and $\mathbf i$ stays horizontal and normal to it (it is the line of nodes). This frame is not attached to the body: it does not follow the spin.
* **Body frame:** $S_b\{G; \mathbf i_b, \mathbf j_b, \mathbf k\}$, obtained by turning $S_2$ by $\varphi$ about $\mathbf k$.
* **Coordinates:** the five parameters of the statement: $\xi$, $\eta$ (horizontal coordinates of $G$), $\psi$ (precession, from $\mathbf i_1$ to $\mathbf i$), $\theta$ (nutation, from $\mathbf k_1$ to $\mathbf k$) and $\varphi$ (spin about $\mathbf k$). They are the 3-1-3 Euler angles of the course.
* **Degrees of freedom:** a free rigid body has six coordinates; no penetration of the plane fixes the height of $G$ as a function of $\theta$, which leaves five. The plane is smooth, so there is no rolling condition and the five parameters are independent.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the shell, homogeneous, negligible thickness | $m$ | kg |
| Radius | $a$ | m |
| Moment of inertia of a full spherical shell (mass $M$, radius $R$) about a diameter, given | $2MR^2/3$ | kg m$^2$ |
| Plane | horizontal, smooth | - |
| Gravity | $g$, along $-\mathbf k_1$ | m/s$^2$ |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb15-rot-psi.svg]]

> [!derivation] Precession: rotation by psi about k1
> **Law:** simple rotation about the third axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View from above with $\mathbf k_1$ out of the paper (⊙), $\mathbf i_1$ to the right and $\mathbf j_1$ up; a positive $\psi$ turns counterclockwise. Triangle of $\mathbf i$: hypotenuse 1, adjacent leg along $\mathbf i_1$ (cosine), opposite leg along $\mathbf j_1$ (sine). Triangle of $\mathbf j'$: hypotenuse 1, adjacent leg along $\mathbf j_1$ (cosine), opposite leg along minus $\mathbf i_1$ (sine): the counterclockwise turn about the outward axis carries the tip of $\mathbf j_1$ to the left.
>
> $$\begin{aligned}
> \mathbf i &= \cos\psi\,\mathbf i_1 + \sin\psi\,\mathbf j_1, \qquad \mathbf j' = -\sin\psi\,\mathbf i_1 + \cos\psi\,\mathbf j_1 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i$, $\mathbf j'$, $\mathbf k_1$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi & 0 \cr \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{10} &= \dot\psi\,\mathbf k_1 \quad &\text{(rotation about the fixed axis $\mathbf k_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i = \cos\psi\,\mathbf i_1 + \sin\psi\,\mathbf j_1, \qquad \mathbf j' = -\sin\psi\,\mathbf i_1 + \cos\psi\,\mathbf j_1, \qquad \boldsymbol\omega_{10} = \dot\psi\,\mathbf k_1}$$
>
> **Units:** dimensionless matrix; angular velocity in $[\mathrm{T^{-1}}]$
> **Meaning:** $\psi$ is the angle between $Gx$ and $O_1x_1$, as the statement defines it; $\mathbf i$ is horizontal by construction.

![[attachments/EM-SOL/rb15-rot-theta.svg]]

> [!derivation] Nutation: rotation by theta about i
> **Law:** simple rotation about the first axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.17; Notes.pdf, Sec. 9.2
>
> View with $\mathbf i$ out of the paper (⊙), $\mathbf j'$ to the right and $\mathbf k_1$ up (right-handed, since the product of $\mathbf j'$ and $\mathbf k_1$ is $\mathbf i$). A positive $\theta$ turns counterclockwise. Triangle of $\mathbf j$: hypotenuse 1, adjacent leg along $\mathbf j'$ (cosine), opposite leg along $\mathbf k_1$ (sine). Triangle of $\mathbf k$: hypotenuse 1, adjacent leg along $\mathbf k_1$ (cosine), opposite leg along minus $\mathbf j'$ (sine): the tip of $\mathbf k_1$, turned counterclockwise about the outward $\mathbf i$, moves to the left.
>
> $$\begin{aligned}
> \mathbf j &= \cos\theta\,\mathbf j' + \sin\theta\,\mathbf k_1, \qquad \mathbf k = -\sin\theta\,\mathbf j' + \cos\theta\,\mathbf k_1 \quad &\text{(legs of the two triangles)} \\
> [{}_1R_2] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\theta & -\sin\theta \cr 0 & \sin\theta & \cos\theta \end{bmatrix} \quad &\text{(columns: $\mathbf i$, $\mathbf j$, $\mathbf k$ in $\mathcal B_1$)} \\
> \det[{}_1R_2] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the first row)} \\
> [{}_1R_2][{}_1R_2]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta \cr 0 & \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf k_1 &= \sin\theta\,\mathbf j + \cos\theta\,\mathbf k, \qquad \mathbf j' = \cos\theta\,\mathbf j - \sin\theta\,\mathbf k \quad &\text{(rows of the matrix: the inverse is the transpose)} \\
> \boldsymbol\omega_{21} &= \dot\theta\,\mathbf i \quad &\text{(rotation about $\mathbf i$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf k = -\sin\theta\,\mathbf j' + \cos\theta\,\mathbf k_1, \qquad \mathbf k_1 = \sin\theta\,\mathbf j + \cos\theta\,\mathbf k, \qquad \boldsymbol\omega_{21} = \dot\theta\,\mathbf i}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** $\theta$ is the angle between $Gz$ and $O_1z_1$; for zero nutation the axis of revolution is vertical, with the rim up.

![[attachments/EM-SOL/rb15-rot-phi.svg]]

> [!derivation] Spin: rotation by phi about k
> **Law:** simple rotation about the third axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.18; Notes.pdf, Sec. 9.2
>
> View with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right, $\mathbf j$ up; the triangles are those of the precession with $\varphi$ in place of $\psi$.
>
> $$\begin{aligned}
> \mathbf i_b &= \cos\varphi\,\mathbf i + \sin\varphi\,\mathbf j, \qquad \mathbf j_b = -\sin\varphi\,\mathbf i + \cos\varphi\,\mathbf j \quad &\text{(adjacent legs along $\mathbf i$ and $\mathbf j$; tip of $\mathbf j$ towards minus $\mathbf i$)} \\
> [{}_2R_b] &= \begin{bmatrix} \cos\varphi & -\sin\varphi & 0 \cr \sin\varphi & \cos\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_b$, $\mathbf j_b$, $\mathbf k$ in $\mathcal B_2$)} \\
> \det[{}_2R_b] &= 1\cdot\left(\cos^2\varphi + \sin^2\varphi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_2R_b][{}_2R_b]^T &= \begin{bmatrix} \cos^2\varphi + \sin^2\varphi & \cos\varphi\sin\varphi - \sin\varphi\cos\varphi & 0 \cr \sin\varphi\cos\varphi - \cos\varphi\sin\varphi & \sin^2\varphi + \cos^2\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{b2} &= \dot\varphi\,\mathbf k \quad &\text{(rotation about $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_b = \cos\varphi\,\mathbf i + \sin\varphi\,\mathbf j, \qquad \mathbf j_b = -\sin\varphi\,\mathbf i + \cos\varphi\,\mathbf j, \qquad \boldsymbol\omega_{b2} = \dot\varphi\,\mathbf k}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** the spin turns the shell about its own axis of revolution; it changes neither $Gxyz$ nor the position of $G$.

> [!derivation] Part (d): angular velocity of the shell
> **Law:** composition of angular velocities of the three simple rotations
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Sec. 15.1
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0} &= \boldsymbol\omega_{b2} + \boldsymbol\omega_{21} + \boldsymbol\omega_{10} = \dot\varphi\,\mathbf k + \dot\theta\,\mathbf i + \dot\psi\,\mathbf k_1 \quad &\text{(composition, Eq. 9.21)} \\
> &= \dot\theta\,\mathbf i + \dot\psi\left(\sin\theta\,\mathbf j + \cos\theta\,\mathbf k\right) + \dot\varphi\,\mathbf k \quad &\text{($\mathbf k_1$ in $Gxyz$, nutation box)} \\
> &= \dot\theta\,\mathbf i + \dot\psi\sin\theta\,\mathbf j + \left(\dot\psi\cos\theta + \dot\varphi\right)\mathbf k \quad &\text{(collect)} \\
> \boldsymbol\omega_{20} &= \boldsymbol\omega_{b0} - \dot\varphi\,\mathbf k = \dot\theta\,\mathbf i + \dot\psi\sin\theta\,\mathbf j + \dot\psi\cos\theta\,\mathbf k \quad &\text{(angular velocity of $Gxyz$ itself)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0} = \dot\theta\,\mathbf i + \dot\psi\sin\theta\,\mathbf j + \left(\dot\psi\cos\theta + \dot\varphi\right)\mathbf k, \qquad \boldsymbol\omega_{20} = \dot\theta\,\mathbf i + \dot\psi\sin\theta\,\mathbf j + \dot\psi\cos\theta\,\mathbf k}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ in every term
> **Meaning:** written in $Gxyz$, the components do not depend on the spin angle; the third component, the total spin about the axis of revolution, is called $n$ below.

![[attachments/EM-SOL/rb15-meridian.svg]]

> [!derivation] No penetration: height of G and position of the contact point
> **Law:** the plane is tangent to the sphere at the contact, and the normal of a sphere passes through its centre; position vector as a sum of segments
> **Source:** Notes.pdf, Eq. 13.1; Notes.pdf, Sec. 13.2; Notes.pdf, Eq. 9.3
>
> The lowest point of the sphere of centre $O$ is at the distance $a$ below $O$; it belongs to the shell (the curved side, from the pole to the rim) while the pole direction, minus $\mathbf k$, points downwards, that is while $\theta$ is below a right angle. In the vertical plane of $\mathbf j'$ and $\mathbf k_1$ (meridian section), the segment from $O$ to $G$ has length $a/2$ (part (b)) along minus $\mathbf k$; right triangle with that hypotenuse: the vertical leg $\tfrac a2\cos\theta$ (adjacent to $\theta$) points down and the horizontal leg $\tfrac a2\sin\theta$ (opposite) points along $\mathbf j'$.
>
> $$\begin{aligned}
> \mathbf r_O^P &= -a\,\mathbf k_1 \quad &\text{(contact straight below the centre, at distance $a$)} \\
> z_O &= a \quad &\text{(the contact point is on the plane $z_1 = 0$)} \\
> \mathbf r_O^G &= -\frac a2\,\mathbf k = \frac a2\sin\theta\,\mathbf j' - \frac a2\cos\theta\,\mathbf k_1 \quad &\text{(part (b); $\mathbf k$ of the nutation box)} \\
> z_G &= a - \frac a2\cos\theta \quad &\text{(vertical leg below $O$)} \\
> \mathbf r_0^G &= \xi\,\mathbf i_1 + \eta\,\mathbf j_1 + \left(a - \frac a2\cos\theta\right)\mathbf k_1 \quad &\text{(definition of $\xi$ and $\eta$)} \\
> \mathbf r_G^P &= \mathbf r_G^O + \mathbf r_O^P = \frac a2\,\mathbf k - a\,\mathbf k_1 \quad &\text{(sum of segments)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = \xi\,\mathbf i_1 + \eta\,\mathbf j_1 + \left(a - \frac a2\cos\theta\right)\mathbf k_1, \qquad \mathbf r_G^P = \frac a2\,\mathbf k - a\,\mathbf k_1}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** the height of $G$ depends only on the nutation: it is lowest, $a/2$, with the axis vertical and rises as the shell tilts.

> [!derivation] Velocity of G and check of the no-penetration condition
> **Law:** chain rule; velocity field of the rigid body; scalar triple product
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.1; Notes.pdf, Eq. 2.6
>
> $$\begin{aligned}
> \mathbf v_0^G &= \dot\xi\,\mathbf i_1 + \dot\eta\,\mathbf j_1 + \frac a2\sin\theta\,\dot\theta\,\mathbf k_1 \quad &\text{(derivative of the position; chain rule on the cosine)} \\
> \mathbf v_0^{P(b)}\cdot\mathbf k_1 &= \mathbf v_0^G\cdot\mathbf k_1 + \left(\boldsymbol\omega_{b0}\times\frac a2\,\mathbf k\right)\cdot\mathbf k_1 - a\left(\boldsymbol\omega_{b0}\times\mathbf k_1\right)\cdot\mathbf k_1 \quad &\text{(velocity field from $G$ to $P$, vertical component)} \\
> \left(\boldsymbol\omega_{b0}\times\mathbf k_1\right)\cdot\mathbf k_1 &= 0 \quad &\text{(a vector product is normal to its factors)} \\
> \left(\boldsymbol\omega_{b0}\times\mathbf k\right)\cdot\mathbf k_1 &= \boldsymbol\omega_{b0}\cdot\left(\mathbf k\times\mathbf k_1\right) = \boldsymbol\omega_{b0}\cdot\left(\sin\theta\,\mathbf k\times\mathbf j\right) = -\sin\theta\,\dot\theta \quad &\text{(cyclic triple product; $\mathbf k\times\mathbf j = -\mathbf i$)} \\
> \mathbf v_0^{P(b)}\cdot\mathbf k_1 &= \frac a2\sin\theta\,\dot\theta - \frac a2\sin\theta\,\dot\theta = 0 \quad &\text{(add)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G = \dot\xi\,\mathbf i_1 + \dot\eta\,\mathbf j_1 + \frac a2\sin\theta\,\dot\theta\,\mathbf k_1, \qquad \mathbf v_0^{P(b)}\cdot\mathbf k_1 = 0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the body point at the contact has no vertical velocity (Eq. 13.1); it may slide horizontally, since the plane is smooth.

### Center of Mass and Inertia Tensor

![[attachments/EM-SOL/rb15-shell-element.svg]]

> [!derivation] Part (a): inertia tensor about O
> **Law:** moments and products of inertia as integrals over the surface (jacobian $a^2\sin\beta$); relation between the moments about the axes and about the point
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.13; Notes.pdf, Eq. 10.15; Notes.pdf, Eq. 10.5; [Lecture 8, Slide 21]
>
> Spherical coordinates about $O$ in body axes: a point of the shell is $a(\sin\beta\cos\alpha\,\mathbf i_b + \sin\beta\sin\alpha\,\mathbf j_b - \cos\beta\,\mathbf k)$, with $\beta$ from 0 (the pole, at $-a\,\mathbf k$) to $\pi/2$ (the rim) and $\alpha$ from 0 to $2\pi$. Area element $a^2\sin\beta\,d\beta\,d\alpha$, surface density $\sigma$.
>
> $$\begin{aligned}
> A &= \int_0^{2\pi}\int_0^{\pi/2}a^2\sin\beta\,d\beta\,d\alpha = 2\pi a^2\left[-\cos\beta\right]_0^{\pi/2} = 2\pi a^2\left(0 + 1\right) \quad &\text{(area; Barrow)} \\
> \sigma &= \frac{m}{2\pi a^2}, \qquad dm = \sigma a^2\sin\beta\,d\beta\,d\alpha \quad &\text{(mass over area)} \\
> I_{Oz} &= \int\left(x^2 + y^2\right)dm = \sigma a^4\int_0^{2\pi}d\alpha\int_0^{\pi/2}\sin^3\beta\,d\beta \quad &\text{($x^2 + y^2 = a^2\sin^2\beta$)} \\
> \int_0^{\pi/2}\sin^3\beta\,d\beta &= \int_0^{\pi/2}\left(1 - \cos^2\beta\right)\sin\beta\,d\beta = \int_0^{1}\left(1 - u^2\right)du \quad &\text{($u = \cos\beta$, $du = -\sin\beta\,d\beta$, limits 1 to 0 reversed)} \\
> &= \left[u - \frac{u^3}{3}\right]_0^1 = \frac23 \quad &\text{(antiderivative; Barrow)} \\
> I_{Oz} &= \sigma a^4\cdot 2\pi\cdot\frac23 = \frac{m}{2\pi a^2}\cdot\frac{4\pi a^4}{3} = \frac23\,m a^2 \quad &\text{(value of $\sigma$)} \\
> I_{Ox} + I_{Oy} + I_{Oz} &= 2\int\left(x^2 + y^2 + z^2\right)dm = 2\int a^2\,dm = 2ma^2 \quad &\text{(Eq. 10.13; every point is at distance $a$ from $O$)} \\
> \int_0^{2\pi}\cos^2\alpha\,d\alpha &= \left[\frac\alpha2 + \frac{\sin2\alpha}{4}\right]_0^{2\pi} = \pi - 0 = \pi \quad &\text{(half-angle identity, antiderivative, Barrow's rule)} \\
> \int_0^{2\pi}\sin^2\alpha\,d\alpha &= \left[\frac\alpha2 - \frac{\sin2\alpha}{4}\right]_0^{2\pi} = \pi - 0 = \pi \quad &\text{(same steps, opposite sign of the second term)} \\
> \int x^2\,dm &= \sigma a^4\int_0^{\pi/2}\sin^3\beta\,d\beta\int_0^{2\pi}\cos^2\alpha\,d\alpha = \int y^2\,dm \quad &\text{(the two angular integrals are both $\pi$)} \\
> I_{Ox} &= I_{Oy} = \frac12\left(2ma^2 - \frac23\,ma^2\right) = \frac23\,ma^2 \quad &\text{(equal moments; subtract the axial one)} \\
> P_{xy},\ P_{xz},\ P_{yz} &\propto \int_0^{2\pi}\cos\alpha\sin\alpha\,d\alpha,\ \int_0^{2\pi}\cos\alpha\,d\alpha,\ \int_0^{2\pi}\sin\alpha\,d\alpha = 0,\ 0,\ 0 \quad &\text{(antiderivatives $\tfrac12\sin^2\alpha$, $\sin\alpha$, $-\cos\alpha$; Barrow over a full turn)} \\
> [R]\left(\tfrac23 ma^2[U]\right)[R]^T &= \tfrac23 ma^2\,[R][R]^T = \tfrac23 ma^2\,[U] \quad &\text{(change of basis by any rotation, Eq. 10.41)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_O = \frac23\,m a^2\begin{bmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{bmatrix} \ \text{in axes parallel to } Gxyz \text{ (and in any other axes through } O\text{)}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the result agrees with the symmetry argument suggested by the statement: a full shell of mass $2m$ has $\tfrac23(2m)a^2$ about any diameter, and a reflection in the plane of the rim maps each half onto the other without changing the distance of any point to a diameter in that plane or to the axis, so each half carries half of it.

> [!derivation] Part (b): centre of mass
> **Law:** definition of the centre of mass; first symmetry theorem
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.8; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 21]
>
> $$\begin{aligned}
> x_G &= y_G = 0 \quad &\text{(the axis of revolution is an axis of symmetry)} \\
> m\,z_G &= \int z\,dm = \int_0^{2\pi}\int_0^{\pi/2}\left(-a\cos\beta\right)\sigma a^2\sin\beta\,d\beta\,d\alpha \quad &\text{(Eq. 10.8, $z$ from $O$ along $\mathbf k$)} \\
> \int_0^{\pi/2}\cos\beta\sin\beta\,d\beta &= \int_0^1 u\,du = \left[\frac{u^2}{2}\right]_0^1 = \frac12 \quad &\text{($u = \sin\beta$, $du = \cos\beta\,d\beta$; Barrow)} \\
> m\,z_G &= -\sigma a^3\cdot 2\pi\cdot\frac12 = -\frac{m}{2\pi a^2}\,\pi a^3 = -\frac{ma}{2} \quad &\text{(value of $\sigma$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_O^G = -\frac a2\,\mathbf k}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** $G$ lies on the axis of revolution, halfway between the centre $O$ and the pole; the axis $Gz$ therefore points from $G$ towards $O$ and the rim, as the statement says.

> [!derivation] Part (c): inertia tensor about G
> **Law:** parallel axis theorem component by component; invariance of an axisymmetric tensor under rotations about its axis
> **Source:** Notes.pdf, Eq. 10.48; Notes.pdf, Eq. 10.41; Notes.pdf, Sec. 10.8.1; [Lecture 8, Slide 15]
>
> The position of $G$ relative to $O$ is $(0, 0, -a/2)$ in axes parallel to $Gxyz$.
>
> $$\begin{aligned}
> I_{Gx} &= I_{Ox} - m\left(y_G^2 + z_G^2\right) = \frac23\,ma^2 - m\,\frac{a^2}{4} = \frac{5}{12}\,ma^2 \quad &\text{(Steiner; $\tfrac23 - \tfrac14 = \tfrac{8 - 3}{12}$)} \\
> I_{Gy} &= I_{Oy} - m\left(x_G^2 + z_G^2\right) = \frac{5}{12}\,ma^2 \quad &\text{(same distance)} \\
> I_{Gz} &= I_{Oz} - m\left(x_G^2 + y_G^2\right) = \frac23\,ma^2 \quad &\text{(the axis already passes through $G$)} \\
> P_{G,xz} &= P_{O,xz} - m\,x_G z_G = 0, \quad P_{G,yz} = P_{O,yz} - m\,y_G z_G = 0, \quad P_{G,xy} = P_{O,xy} - m\,x_G y_G = 0 \quad &\text{(Steiner for products; $x_G$, $y_G$ zero)} \\
> [{}_2R_b]\begin{bmatrix} A & 0 & 0 \cr 0 & A & 0 \cr 0 & 0 & C \end{bmatrix}[{}_2R_b]^T &= \begin{bmatrix} A(\cos^2\varphi + \sin^2\varphi) & 0 & 0 \cr 0 & A(\sin^2\varphi + \cos^2\varphi) & 0 \cr 0 & 0 & C \end{bmatrix} \quad &\text{(body axes to $Gxyz$, Eq. 10.41; the off-diagonal terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G = \begin{bmatrix} A & 0 & 0 \cr 0 & A & 0 \cr 0 & 0 & C \end{bmatrix}_{Gxyz}, \qquad A = \frac{5}{12}\,ma^2, \qquad C = \frac23\,ma^2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the shell is axisymmetric, so the tensor has the same constant components in the body axes and in $Gxyz$, although $Gxyz$ does not spin with the body; this is what makes $Gxyz$ convenient.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Part (e): momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum from the tensor; Koenig's decomposition
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]; [Lecture 9, Slide 10]
>
> Write $n$ for the third component of the angular velocity, the rate of $\psi$ times the cosine of $\theta$ plus the rate of $\varphi$.
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = m\left(\dot\xi\,\mathbf i_1 + \dot\eta\,\mathbf j_1 + \frac a2\sin\theta\,\dot\theta\,\mathbf k_1\right) \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{G,0} &= \begin{bmatrix} A & 0 & 0 \cr 0 & A & 0 \cr 0 & 0 & C \end{bmatrix}\begin{bmatrix} \dot\theta \cr \dot\psi\sin\theta \cr n \end{bmatrix} = A\dot\theta\,\mathbf i + A\dot\psi\sin\theta\,\mathbf j + C\,n\,\mathbf k \quad &\text{(Eq. 11.12; row by column)} \\
> \left(v_0^G\right)^2 &= \dot\xi^2 + \dot\eta^2 + \frac{a^2}{4}\sin^2\theta\,\dot\theta^2 \quad &\text{(squared components)} \\
> T_0 &= \frac12\,m\left(v_0^G\right)^2 + \frac12\left(A\dot\theta^2 + A\dot\psi^2\sin^2\theta + C\,n^2\right) \quad &\text{(Eq. 11.31; diagonal tensor)}
> \end{aligned}$$
>
> $$\boxed{T_0 = \frac m2\left(\dot\xi^2 + \dot\eta^2 + \frac{a^2}{4}\sin^2\theta\,\dot\theta^2\right) + \frac{5ma^2}{24}\left(\dot\theta^2 + \dot\psi^2\sin^2\theta\right) + \frac{ma^2}{3}\left(\dot\psi\cos\theta + \dot\varphi\right)^2}$$
>
> **Units:** J in every term
> **Meaning:** the energy depends on the angles only through $\theta$; neither $\psi$, nor $\varphi$, nor $\xi$, $\eta$ appear, which announces the first integrals below.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb15-fbd.svg]]

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf k_1$ | applied, conservative |
| Normal reaction | $P$ | $N\,\mathbf k_1$ (smooth plane: no tangential part) | constraint |

> [!derivation] Part (f): linear momentum equation and its integration
> **Law:** Newton's second law for the centre of mass; Barrow's rule twice
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 11.3; [Lecture 10, Slide 4]
>
> $$\begin{aligned}
> m\,\mathbf a_0^G &= \left(N - mg\right)\mathbf k_1 \quad &\text{(Eq. 12.8; both forces are vertical)} \\
> m\,\ddot\xi &= 0, \qquad m\,\ddot\eta = 0 \quad &\text{(components along $\mathbf i_1$ and $\mathbf j_1$)} \\
> \dot\xi(t) - \dot\xi(0) &= \int_0^t\ddot\xi\,dt' = 0, \qquad \xi(t) - \xi(0) = \int_0^t\dot\xi(0)\,dt' = \dot\xi(0)\,t \quad &\text{(Barrow twice; same for $\eta$)} \\
> m\,\ddot z_G &= N - mg, \qquad \ddot z_G = \frac a2\left(\cos\theta\,\dot\theta^2 + \sin\theta\,\ddot\theta\right) \quad &\text{(vertical component; product rule on $\tfrac a2\sin\theta\,\dot\theta$)}
> \end{aligned}$$
>
> $$\boxed{\xi = \xi_0 + \dot\xi_0\,t, \qquad \eta = \eta_0 + \dot\eta_0\,t, \qquad N = m\left(g + \frac a2\left(\cos\theta\,\dot\theta^2 + \sin\theta\,\ddot\theta\right)\right)}$$
>
> **Units:** m; N
> **Meaning:** first integral (a): the projection of $G$ on the plane moves in a straight line at constant speed, because a smooth plane exerts no horizontal force.

> [!derivation] Part (g): angular momentum equation about G and the integral about Gz
> **Law:** moment equation about the centre of mass; Coriolis theorem between $S_0$ and $Gxyz$; vector products by determinants
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 12.23
>
> In $Gxyz$, the arm from $G$ to $P$ is $\tfrac a2\,\mathbf k - a(\sin\theta\,\mathbf j + \cos\theta\,\mathbf k)$ and the reaction is $N(\sin\theta\,\mathbf j + \cos\theta\,\mathbf k)$. The derivative of the angular momentum is taken in $Gxyz$, whose components of the tensor are constant, plus the angular velocity of that frame crossed with the angular momentum.
>
> $$\begin{aligned}
> \mathbf M_G &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr 0 & -a\sin\theta & a\left(\tfrac12 - \cos\theta\right) \cr 0 & N\sin\theta & N\cos\theta \end{vmatrix} \quad &\text{(moment of the reaction; the weight acts at $G$)} \\
> &= \mathbf i\left(-aN\sin\theta\cos\theta - a\left(\tfrac12 - \cos\theta\right)N\sin\theta\right) - \mathbf j\,(0 - 0) + \mathbf k\,(0 - 0) \quad &\text{(expand along the first row)} \\
> &= -\frac a2\,N\sin\theta\,\mathbf i \quad &\text{(the terms in $\sin\theta\cos\theta$ cancel)} \\
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 &= \left.\frac{d\mathbf H_{G,0}}{dt}\right|_2 + \boldsymbol\omega_{20}\times\mathbf H_{G,0} \quad &\text{(Coriolis theorem, Eq. 3.8)} \\
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_2 &= A\ddot\theta\,\mathbf i + A\left(\ddot\psi\sin\theta + \dot\psi\cos\theta\,\dot\theta\right)\mathbf j + C\,\dot n\,\mathbf k \quad &\text{(derivative of the components; product and chain rules)} \\
> \boldsymbol\omega_{20}\times\mathbf H_{G,0} &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr \dot\theta & \dot\psi\sin\theta & \dot\psi\cos\theta \cr A\dot\theta & A\dot\psi\sin\theta & C\,n \end{vmatrix} \quad &\text{(determinant form)} \\
> &= \mathbf i\left(C\,n\,\dot\psi\sin\theta - A\dot\psi^2\sin\theta\cos\theta\right) - \mathbf j\left(C\,n\,\dot\theta - A\dot\psi\cos\theta\,\dot\theta\right) + \mathbf k\left(A\dot\theta\dot\psi\sin\theta - A\dot\psi\sin\theta\,\dot\theta\right) \quad &\text{(expand along the first row)} \\
> A\ddot\theta + C\,n\,\dot\psi\sin\theta - A\dot\psi^2\sin\theta\cos\theta &= -\frac a2\,N\sin\theta \quad &\text{(component along $\mathbf i$, Eq. 12.14)} \\
> A\left(\ddot\psi\sin\theta + 2\dot\psi\dot\theta\cos\theta\right) - C\,n\,\dot\theta &= 0 \quad &\text{(component along $\mathbf j$)} \\
> C\,\dot n &= 0 \quad &\text{(component along $\mathbf k$: the bracket is zero)} \\
> n(t) - n(0) &= \int_0^t\dot n\,dt' = 0 \quad &\text{(Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{n = \dot\psi\cos\theta + \dot\varphi = n_0 \ \text{(constant)}, \qquad \mathbf H_{G,0}\cdot\mathbf k = \frac23\,ma^2\,n_0}$$
>
> **Units:** N m for the moment equation; $[\mathrm{T^{-1}}]$ for $n$
> **Meaning:** first integral (b): the reaction is vertical through the contact point, so its line passes through the centre $O$, which lies on the axis of revolution; a force whose line meets an axis has no moment about it. Because the axis $Gz$ itself turns, that alone is not enough: the gyroscopic term along it also vanishes, since the two transverse moments of inertia are equal (axial symmetry), and so the total spin about that axis is conserved.

> [!derivation] Part (h): integral of the angular momentum about the vertical through G
> **Law:** moment equation about $G$ projected on a fixed direction
> **Source:** Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 12.13
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\mathbf H_{G,0}\cdot\mathbf k_1\right) &= \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0\cdot\mathbf k_1 + \mathbf H_{G,0}\cdot\left.\frac{d\mathbf k_1}{dt}\right|_0 \quad &\text{(product rule for the scalar product)} \\
> &= \mathbf M_G\cdot\mathbf k_1 + 0 = -\frac a2\,N\sin\theta\,\mathbf i\cdot\mathbf k_1 = 0 \quad &\text{($\mathbf k_1$ fixed; $\mathbf i$ is horizontal)} \\
> \mathbf H_{G,0}\cdot\mathbf k_1 &= \left(A\dot\theta\,\mathbf i + A\dot\psi\sin\theta\,\mathbf j + C\,n\,\mathbf k\right)\cdot\left(\sin\theta\,\mathbf j + \cos\theta\,\mathbf k\right) \quad &\text{($\mathbf k_1$ in $Gxyz$)} \\
> &= A\dot\psi\sin^2\theta + C\,n_0\cos\theta \quad &\text{(scalar product in an orthonormal basis)}
> \end{aligned}$$
>
> $$\boxed{\frac{5}{12}\,ma^2\,\dot\psi\sin^2\theta + \frac23\,ma^2\,n_0\cos\theta = K \ \text{(constant)}}$$
>
> **Units:** kg m$^2$/s
> **Meaning:** first integral (c): the reaction is vertical and the weight acts at $G$, so neither has a moment about the vertical through $G$. Multiplying the $\mathbf j$ equation of the previous box by $\sin\theta$ gives exactly the time derivative of this expression, a consistency check between the two boxes.

> [!derivation] Part (i): energy integral
> **Law:** power of the reaction at the contact body point; conservation of the mechanical energy
> **Source:** Notes.pdf, Eq. 12.31; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> \dot W_P &= N\,\mathbf k_1\cdot\mathbf v_0^{P(b)} = 0 \quad &\text{(the contact body point has no vertical velocity: kinematics section)} \\
> T_0 + m\,g\,z_G &= E \quad &\text{(Eq. 12.33 with the potential of the weight, Eq. 12.34)} \\
> \frac m2\left(\dot\xi^2 + \dot\eta^2\right) &= \frac m2\left(\dot\xi_0^2 + \dot\eta_0^2\right), \qquad \frac{ma^2}{3}\,n^2 = \frac{ma^2}{3}\,n_0^2 \quad &\text{(constants by the integrals (a) and (b))} \\
> \frac m2\left(\frac{5a^2}{12} + \frac{a^2}{4}\sin^2\theta\right)\dot\theta^2 + \frac{5ma^2}{24}\,\dot\psi^2\sin^2\theta - \frac{mga}{2}\cos\theta &= E' \quad &\text{(subtract the constants and $mga$; $E'$ a new constant)} \\
> \dot\psi &= \frac{K - C\,n_0\cos\theta}{A\sin^2\theta} \quad &\text{(integral (c) solved for the precession rate)}
> \end{aligned}$$
>
> $$\boxed{\frac12\left(\frac{5}{12} + \frac14\sin^2\theta\right)a^2\dot\theta^2 + \frac{5a^2}{24}\,\dot\psi^2\sin^2\theta - \frac{ga}{2}\cos\theta = \frac{E'}{m}}$$
>
> **Units:** $[\mathrm{L^2\,T^{-2}}]$ in every term
> **Meaning:** first integral (d). With the precession rate replaced from integral (c), it is an equation in $\theta$ and its rate alone, so the nutation is reduced to a quadrature; $\psi$ then follows from (c), $\varphi$ from (b) and $\xi$, $\eta$ from (a).

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Inertia tensor about $O$, axes parallel to $Gxyz$ | $\tfrac23 ma^2\,[U]$ (isotropic) |
| (b) Centre of mass | on the axis, $\mathbf r_O^G = -\tfrac a2\,\mathbf k$ (halfway between $O$ and the pole); height $z_G = a - \tfrac a2\cos\theta$ |
| (c) Inertia tensor at $G$ | $\mathrm{diag}\left(\tfrac{5}{12}ma^2, \tfrac{5}{12}ma^2, \tfrac23 ma^2\right)$ in $Gxyz$ |
| (d) Angular velocity | $\dot\theta\,\mathbf i + \dot\psi\sin\theta\,\mathbf j + (\dot\psi\cos\theta + \dot\varphi)\,\mathbf k$ |
| (e) Kinetic energy | $\tfrac m2\left(\dot\xi^2 + \dot\eta^2 + \tfrac{a^2}{4}\sin^2\theta\,\dot\theta^2\right) + \tfrac{5ma^2}{24}\left(\dot\theta^2 + \dot\psi^2\sin^2\theta\right) + \tfrac{ma^2}{3}(\dot\psi\cos\theta + \dot\varphi)^2$ |
| (f) Linear momentum, integral (a) | $\ddot\xi = \ddot\eta = 0$: $\xi = \xi_0 + \dot\xi_0 t$, $\eta = \eta_0 + \dot\eta_0 t$; $N = m\left(g + \tfrac a2(\cos\theta\,\dot\theta^2 + \sin\theta\,\ddot\theta)\right)$ |
| (g) Integral (b), about $Gz$ | $\dot\psi\cos\theta + \dot\varphi = n_0$ |
| (h) Integral (c), about the vertical through $G$ | $5\dot\psi\sin^2\theta + 8n_0\cos\theta = 12K/(ma^2)$ |
| (i) Energy integral (d) | $\tfrac12\left(\tfrac{5}{12} + \tfrac14\sin^2\theta\right)a^2\dot\theta^2 + \tfrac{5a^2}{24}\dot\psi^2\sin^2\theta - \tfrac{ga}{2}\cos\theta = E'/m$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with limiting cases.

> [!derivation] Check: plane rocking and its small oscillations
> **Law:** the first integrals with no precession and no spin; derivative of the energy integral with the chain rule; first-order expansion
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Sec. 14.4; Notes.pdf, Eq. 5.6
>
> With zero initial precession and spin rates, $n_0$ and $K$ are zero, so integral (c) keeps the precession rate at zero and the shell rocks in a fixed vertical plane.
>
> $$\begin{aligned}
> \frac12\left(\frac{5}{12} + \frac14\sin^2\theta\right)a^2\dot\theta^2 - \frac{ga}{2}\cos\theta &= \frac{E'}{m} \quad &\text{(energy integral with no precession)} \\
> \left(\frac{5}{12} + \frac14\sin^2\theta\right)a^2\dot\theta\ddot\theta + \frac14\sin\theta\cos\theta\,a^2\dot\theta^3 + \frac{ga}{2}\sin\theta\,\dot\theta &= 0 \quad &\text{(product and chain rules)} \\
> \frac{5}{12}\,a\,\ddot\theta + \frac g2\,\theta &= 0 \quad &\text{(divide by $a\dot\theta$; first order in $\theta$)} \\
> \Omega^2 &= \frac{g/2}{5a/12} = \frac{6g}{5a} \quad &\text{(coefficient of the harmonic oscillator)}
> \end{aligned}$$
>
> $$\boxed{\Omega = \sqrt{\frac{6g}{5a}}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]/[\mathrm L] = [\mathrm{T^{-2}}]$
> **Meaning:** on a smooth plane $G$ moves only vertically, and to first order not at all, so the shell rocks about the horizontal axis through $G$ with the moment of inertia $\tfrac{5}{12}ma^2$, restored by the weight with the arm $\tfrac a2\sin\theta$ that separates the contact point from the vertical through $G$.

**Limiting cases and consistency:**

* **Equilibrium.** The axis vertical with the rim up, at rest, is an equilibrium: the normal reaction equals the weight and passes through $G$ and $O$.
* **Spin only.** With the axis vertical and a pure spin, integral (b) keeps the spin constant and integral (c) reduces to the spin itself times $C$; the shell spins in place, as a top on its pole.
* **Full sphere check.** The tensor about $O$ is the one of a full shell with half the mass, as the symmetry argument of the statement predicts.
* **Independent derivation.** The three equations of the moment box and the vertical force equation were also compared symbolically with the equations obtained from the kinetic and potential energies of part (e) with the five parameters; they coincide.
* **Dimensions.** Every term of the energy integral is in m$^2$/s$^2$; the angular momentum integrals are in kg m$^2$/s.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Hollow hemisphere on the smooth plane (RB-15)", "intro": "Unit values: m = 1 kg, a = 1 m, g = 9.81 m/s²; sample rates ψ̇ = 1, θ̇ = 0.5 and φ̇ = 2 rad/s, with ξ̇ = η̇ = 0. The angles are the 3-1-3 Euler angles of the statement, read from the figure: ψ = 90° (the axis Gx along y1) and θ = 50° (the axis of revolution k tilted from the vertical), φ = 0. The origin of the left view is the centre O of the sphere, and the disc drawn there is the rim of the hemisphere, normal to k; the curved shell below it, the plane and the frame O1 are not drawn. Q is the centre of mass G, at a/2 from O towards the pole (−k), and its arrow v is ω × OG, the velocity of G relative to O. The readouts give ω in the auxiliary basis Gxyz, which does not spin.", "params": {"sequence": "313", "shape": "disk", "R": 1.0, "psidot": 1.0, "thetadot": 0.5, "phidot": 2.0, "px": 0, "py": 0, "pz": -0.5, "extent": 1.6, "a": 1.0, "m": 1.0, "g": 9.81}, "defaults": {"psi": 90, "theta": 50, "phi": 0}, "readouts": [{"label": "(d) ω · i = θ̇", "expr": "thetadot", "unit": "rad/s", "digits": 4}, {"label": "(d) ω · j = ψ̇ sin θ", "expr": "psidot*sin(theta)", "unit": "rad/s", "digits": 4}, {"label": "(d) ω · k = ψ̇ cos θ + φ̇ (= n0)", "expr": "psidot*cos(theta) + phidot", "unit": "rad/s", "digits": 4}, {"label": "|ω| from these components", "expr": "sqrt(thetadot^2 + psidot^2*sin(theta)^2 + (psidot*cos(theta) + phidot)^2)", "unit": "rad/s", "digits": 4}, {"label": "(b) Height of G, z_G = a − (a/2) cos θ", "expr": "a - a/2*cos(theta)", "unit": "m", "digits": 4}, {"label": "(c) Transverse moment at G, (5/12) m a²", "expr": "5/12*m*a^2", "unit": "kg m²", "digits": 4}, {"label": "(c) Axial moment at G, (2/3) m a²", "expr": "2/3*m*a^2", "unit": "kg m²", "digits": 4}, {"label": "(e) T = (m/2)(a²/4) sin²θ θ̇² + (5ma²/24)(θ̇² + ψ̇² sin²θ) + (ma²/3) n0² (ξ̇ = η̇ = 0)", "expr": "m/2*a^2/4*sin(theta)^2*thetadot^2 + 5*m*a^2/24*(thetadot^2 + psidot^2*sin(theta)^2) + m*a^2/3*(psidot*cos(theta) + phidot)^2", "unit": "J", "digits": 4}, {"label": "(h) 12K/(m a²) = 5 ψ̇ sin²θ + 8 n0 cos θ", "expr": "5*psidot*sin(theta)^2 + 8*(psidot*cos(theta) + phidot)*cos(theta)", "unit": "rad/s", "digits": 4}, {"label": "(i) E'/m = ½(5/12 + ¼ sin²θ) a² θ̇² + (5a²/24) ψ̇² sin²θ − (g a/2) cos θ", "expr": "0.5*(5/12 + 0.25*sin(theta)^2)*a^2*thetadot^2 + 5*a^2/24*psidot^2*sin(theta)^2 - g*a/2*cos(theta)", "unit": "m²/s²", "digits": 4}, {"label": "Small rocking Ω = √(6g / (5a))", "expr": "sqrt(6*g/(5*a))", "unit": "rad/s", "digits": 4}]}

---

