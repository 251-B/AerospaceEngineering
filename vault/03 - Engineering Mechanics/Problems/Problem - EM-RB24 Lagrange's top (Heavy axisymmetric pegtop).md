---
type: problem
subject: Engineering Mechanics
unit: 7
id: rb-24
title: "Problem RB-24: Lagrange's top (Heavy axisymmetric pegtop)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-24: Lagrange's top (Heavy axisymmetric pegtop)"
heading_solution: "Problem RB-24: Lagrange's top (Heavy axisymmetric pegtop)"
tags: [engineering-mechanics, problem, topic-7]
---
# Problem RB-24: Lagrange's top (Heavy axisymmetric pegtop)

## Statement

In this problem, we are going to study the motion of a heavy, axisymmetric pegtop of mass $m$. We will assume that during the precession, nutation and spin of the pegtop, the vertex $O$ of the pegtop remains fixed at the origin of the inertial reference frame $Oxyz$. The distance $\ell$ between $O$ and the center of mass of the pegtop $G$ is known. Also the moment of inertia tensor with respect to the principal axes of inertia $Gx_By_Bz_B$ is known, and given by

$$ \overline{\overline{I}}_G = m\ell^2 \begin{bmatrix} A & 0 & 0 \\ 0 & A & 0 \\ 0 & 0 & B \end{bmatrix} . $$

The orientation of the body fixed reference frame $Gx_By_Bz_B$ with respect to the inertial reference frame $Oxyz$ is given by three sequential rotations. First, a rotation $\psi$ with respect to the axis $Oz$, (leading to an intermediate reference frame $Ox_1y_1z_1$). Second, a rotation $\theta$ with respect to the axis $Ox_1$, (leading to an intermediate reference frame $Ox_2y_2z_2$). And finally a rotation $\varphi$ with respect to the axis $Gz_2$, leading to $Gx_By_Bz_B$. The initial condition is $\psi = 0$, $\theta = \pi/6$, $\varphi = 0$, $\dot{\psi} = 0$, $\dot{\theta} = \Omega_1$, $\dot{\varphi} = \Omega_2$, where $\Omega_1$ and $\Omega_2$ are known constants.

* **(a)** Compute the inertia tensor, $\overline{\overline{I}}_O$ with respect to a reference frame, parallel to $Gx_By_Bz_B$ with origin in $O$, i.e. $Ox_By_Bz_B$.
* **(b)** Compute the angular momentum of the peg-top with respect to $O$ as a function of the variables of the problem at an arbitrary instant of time.
* **(c)** Compute the kinetic energy of the peg-top as a function of the variables of the problem.
* **(d)** Is the mechanical energy of the system conserved? Why?
* **(e)** Is there any conserved component of the angular momentum with respect to $O$? Why?
* **(f)** Obtain three **first order** ordinary differential equations that would allow to obtain the values of $\psi$, $\theta$ and $\varphi$ as a function of time.
* **(g)** Assuming that $\psi(t)$, $\theta(t)$ and $\varphi(t)$ are known, explain how you would obtain the value of the reaction at $O$. You do not need to obtain the final result, but the procedure needs to be sufficiently clear.

![[attachments/EM/T7-RB24-figure.png]]
*Figure: Heavy axisymmetric pegtop with fixed point $O$ and centre of mass $G$ on the symmetry axis $Gz_2 \equiv Gz_B$, the Euler angles $\psi$ (about $Oz \equiv Oz_1$) and $\theta$ (between $z$ and $z_2$), the frame $Oxyz$ with the axes $Ox_1 \equiv Ox_2$ (line of nodes) and $Oz_2 \equiv Oz_B$, and the gravity $g$. Source: Problems.pdf, p. 54.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a heavy axisymmetric pegtop of mass $m$ whose vertex $O$ stays fixed at the origin of the inertial frame. The centre of mass $G$ lies on the symmetry axis at the distance $\ell$ from $O$. Gravity acts along $-\mathbf k$ (read from the figure: $g$ points down, along $-z$).
* **Support:** the vertex rests on a fixed point, modelled as a spherical joint without friction: it applies a force $\mathbf R$ at $O$ and no torque.
* **Fixed frame:** $S_0\{O; \mathbf i, \mathbf j, \mathbf k\}$, the frame $Oxyz$ of the statement, with $\mathbf k$ vertical upwards. It is inertial.
* **Intermediate frames:** $S_1\{O; \mathbf i_1, \mathbf j_1, \mathbf k_1\}$ (precession $\psi$ about $\mathbf k$) and $S_2\{O; \mathbf i_2, \mathbf j_2, \mathbf k_2\}$ (nutation $\theta$ about $\mathbf i_1$). The axis $\mathbf k_2$ is the symmetry axis of the top; $S_2$ follows the axis but does not spin with the body.
* **Body frame:** $S_B\{G; \mathbf i_B, \mathbf j_B, \mathbf k_B\}$, principal axes of inertia at $G$, obtained from $S_2$ by the spin $\varphi$ about $\mathbf k_2$; so $\mathbf k_B$ and $\mathbf k_2$ coincide.
* **Coordinates:** the 3-1-3 Euler angles $\psi$, $\theta$, $\varphi$ of the statement.
* **Degrees of freedom:** a free rigid body has six; the fixed vertex removes the three coordinates of a body point. Three remain: $\psi$, $\theta$, $\varphi$.
* **Unknowns of the dynamics:** the three angles and the three components of $\mathbf R$; six scalar equations: the force equation (three) and the moment equation (three).

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass | $m$ | kg |
| Distance from the vertex to the centre of mass | $OG = \ell$ | m |
| Inertia tensor about $G$, principal axes | $m\ell^2\,\mathrm{diag}(A, A, B)$ in $\mathcal B_B$, with $A$ and $B$ dimensionless | kg m$^2$ |
| Gravity | $g$, along $-\mathbf k$ | m/s$^2$ |
| Initial conditions | $\psi = 0$, $\theta = \pi/6$, $\varphi = 0$, $\dot\psi = 0$, $\dot\theta = \Omega_1$, $\dot\varphi = \Omega_2$ | rad, rad/s |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb24-psi.svg]]

> [!derivation] Precession: rotation psi about k
> **Law:** simple rotation about the third axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 1.20; [Lecture 7, Slide 12]
>
> View with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right and $\mathbf j$ up; positive $\psi$ is counterclockwise.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\psi\,\mathbf i + \sin\psi\,\mathbf j \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf i$, opposite leg along $\mathbf j$)} \\
> \mathbf j_1 &= -\sin\psi\,\mathbf i + \cos\psi\,\mathbf j \quad &\text{($\mathbf j$ turned counterclockwise about $\mathbf k$, out of the paper, leans to negative $\mathbf i$)} \\
> \mathbf k_1 &= \mathbf k \quad &\text{(the rotation axis does not move)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi & 0 \cr \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\psi\,\mathbf i + \sin\psi\,\mathbf j, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i + \cos\psi\,\mathbf j, \qquad \mathbf k_1 = \mathbf k}$$
>
> **Units:** dimensionless
> **Meaning:** $\mathbf i_1$ is the line of nodes, the horizontal line about which the axis of the top tilts.

![[attachments/EM-SOL/rb24-theta.svg]]

> [!derivation] Nutation: rotation theta about i1
> **Law:** simple rotation about the first axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 9.17; Notes.pdf, Eq. 1.18; [Lecture 7, Slide 12]
>
> View with $\mathbf i_1$ out of the paper (⊙), $\mathbf j_1$ to the right and $\mathbf k_1$ up (because $\mathbf j_1\times\mathbf k_1$ is $\mathbf i_1$); positive $\theta$ is counterclockwise, turning $\mathbf k_1$ towards $-\mathbf j_1$, as the figure of the statement draws the axis $z_2$ leaning away from $y$.
>
> $$\begin{aligned}
> \mathbf i_2 &= \mathbf i_1 \quad &\text{(the rotation axis does not move)} \\
> \mathbf j_2 &= \cos\theta\,\mathbf j_1 + \sin\theta\,\mathbf k_1 \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf j_1$, opposite leg along $\mathbf k_1$)} \\
> \mathbf k_2 &= -\sin\theta\,\mathbf j_1 + \cos\theta\,\mathbf k_1 \quad &\text{($\mathbf k_1$, pointing up, turned counterclockwise about $\mathbf i_1$ (⊙) leans to negative $\mathbf j_1$)} \\
> [{}_1R_2] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\theta & -\sin\theta \cr 0 & \sin\theta & \cos\theta \end{bmatrix} \quad &\text{(columns: $\mathbf i_2$, $\mathbf j_2$, $\mathbf k_2$ in $\mathcal B_1$)} \\
> \det[{}_1R_2] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the first row)} \\
> [{}_1R_2][{}_1R_2]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta \cr 0 & \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf k &= \mathbf k_1 = \sin\theta\,\mathbf j_2 + \cos\theta\,\mathbf k_2 \quad &\text{(inverse change: third row of $[{}_1R_2]$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf j_2 = \cos\theta\,\mathbf j_1 + \sin\theta\,\mathbf k_1, \qquad \mathbf k_2 = -\sin\theta\,\mathbf j_1 + \cos\theta\,\mathbf k_1, \qquad \mathbf k = \sin\theta\,\mathbf j_2 + \cos\theta\,\mathbf k_2}$$
>
> **Units:** dimensionless
> **Meaning:** $\theta$ is the angle between the vertical and the symmetry axis: the scalar product of $\mathbf k$ and $\mathbf k_2$ is the cosine of $\theta$.

![[attachments/EM-SOL/rb24-phi.svg]]

> [!derivation] Spin: rotation phi about k2
> **Law:** simple rotation about the third axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 9.18; Notes.pdf, Eq. 1.20; [Lecture 7, Slide 12]
>
> View with $\mathbf k_2$ out of the paper (⊙), $\mathbf i_2$ to the right and $\mathbf j_2$ up; positive $\varphi$ is counterclockwise.
>
> $$\begin{aligned}
> \mathbf i_B &= \cos\varphi\,\mathbf i_2 + \sin\varphi\,\mathbf j_2 \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf i_2$, opposite leg along $\mathbf j_2$)} \\
> \mathbf j_B &= -\sin\varphi\,\mathbf i_2 + \cos\varphi\,\mathbf j_2 \quad &\text{($\mathbf j_2$ turned counterclockwise about $\mathbf k_2$ (⊙) leans to negative $\mathbf i_2$)} \\
> \mathbf k_B &= \mathbf k_2 \quad &\text{(the rotation axis does not move)} \\
> [{}_2R_B] &= \begin{bmatrix} \cos\varphi & -\sin\varphi & 0 \cr \sin\varphi & \cos\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix}, \qquad \det[{}_2R_B] = \cos^2\varphi + \sin^2\varphi = 1 \quad &\text{(columns in $\mathcal B_2$; expand along the third row)} \\
> [{}_2R_B][{}_2R_B]^T &= [U] \quad &\text{(same row by row products as the precession, with $\varphi$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \cos\varphi\,\mathbf i_2 + \sin\varphi\,\mathbf j_2, \qquad \mathbf j_B = -\sin\varphi\,\mathbf i_2 + \cos\varphi\,\mathbf j_2, \qquad \mathbf k_B = \mathbf k_2}$$
>
> **Units:** dimensionless
> **Meaning:** the spin turns the body about its own symmetry axis; because the top is axisymmetric, this rotation will not change its inertia tensor (next section).

> [!derivation] Angular velocities by additivity, in the axle basis
> **Law:** derivative of the unit vectors of a simple rotation (Poisson); additivity of angular velocities
> **Source:** Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.14; Notes.pdf, Eq. 9.21; [Lecture 7, Slide 12]
>
> $$\begin{aligned}
> \frac{d\mathbf i_1}{dt} &= -\sin\psi\,\dot\psi\,\mathbf i + \cos\psi\,\dot\psi\,\mathbf j = \dot\psi\,\mathbf j_1 = \dot\psi\,\mathbf k\times\mathbf i_1 \quad &\text{(chain rule; $\mathbf k\times\mathbf i_1 = \mathbf j_1$)} \\
> \boldsymbol\omega_{10} &= \dot\psi\,\mathbf k, \qquad \boldsymbol\omega_{21} = \dot\theta\,\mathbf i_1, \qquad \boldsymbol\omega_{B2} = \dot\varphi\,\mathbf k_2 \quad &\text{(each simple rotation: its rate along its own axis)} \\
> \boldsymbol\omega_{20} &= \boldsymbol\omega_{21} + \boldsymbol\omega_{10} = \dot\theta\,\mathbf i_2 + \dot\psi\left(\sin\theta\,\mathbf j_2 + \cos\theta\,\mathbf k_2\right) \quad &\text{(Eq. 3.14; $\mathbf i_1 = \mathbf i_2$ and $\mathbf k$ from the nutation box)} \\
> \boldsymbol\omega_{B0} &= \boldsymbol\omega_{B2} + \boldsymbol\omega_{20} = \dot\theta\,\mathbf i_2 + \dot\psi\sin\theta\,\mathbf j_2 + \left(\dot\psi\cos\theta + \dot\varphi\right)\mathbf k_2 \quad &\text{(Eq. 3.14 again)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{20} = \dot\theta\,\mathbf i_2 + \dot\psi\sin\theta\,\mathbf j_2 + \dot\psi\cos\theta\,\mathbf k_2, \qquad \boldsymbol\omega_{B0} = \dot\theta\,\mathbf i_2 + \dot\psi\sin\theta\,\mathbf j_2 + r\,\mathbf k_2, \qquad r \equiv \dot\psi\cos\theta + \dot\varphi}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ in every term
> **Meaning:** the body and the axle frame $S_2$ share the first two components and differ only by the spin rate along the axis; $r$ is the total spin, the component of the angular velocity along the symmetry axis.

> [!derivation] Position and velocity of G
> **Law:** position along the symmetry axis; Poisson formula for the axis unit vector
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 9.3; [Lecture 7, Slide 6]
>
> $$\begin{aligned}
> \mathbf r_0^G &= \ell\,\mathbf k_2 \quad &\text{(G on the axis at the distance $\ell$ from $O$)} \\
> \frac{d\mathbf k_2}{dt} &= \boldsymbol\omega_{20}\times\mathbf k_2 = \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr \dot\theta & \dot\psi\sin\theta & \dot\psi\cos\theta \cr 0 & 0 & 1 \end{vmatrix} = \dot\psi\sin\theta\,\mathbf i_2 - \dot\theta\,\mathbf j_2 \quad &\text{(Poisson in $S_2$; expand along the first row)} \\
> \mathbf v_0^G &= \ell\,\dot\psi\sin\theta\,\mathbf i_2 - \ell\,\dot\theta\,\mathbf j_2 \quad &\text{($\ell$ constant)} \\
> z_G &= \mathbf r_0^G\cdot\mathbf k = \ell\,\mathbf k_2\cdot\left(\sin\theta\,\mathbf j_2 + \cos\theta\,\mathbf k_2\right) = \ell\cos\theta \quad &\text{(height of $G$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = \ell\,\mathbf k_2, \qquad \mathbf v_0^G = \ell\left(\dot\psi\sin\theta\,\mathbf i_2 - \dot\theta\,\mathbf j_2\right), \qquad z_G = \ell\cos\theta}$$
>
> **Units:** $[\mathrm L]$, $[\mathrm{L\,T^{-1}}]$
> **Meaning:** $G$ moves on a sphere of radius $\ell$ about $O$: along $\mathbf i_2$ through the precession (horizontal circle of radius $\ell\sin\theta$) and along $-\mathbf j_2$ through the nutation. The spin does not move $G$.

### Center of Mass and Inertia Tensor

![[attachments/EM-SOL/rb24-steiner.svg]]

> [!derivation] Part (a): inertia tensor about O in the axes parallel to the body axes
> **Law:** Steiner's theorem, term by term
> **Source:** Notes.pdf, Eq. 10.48; Notes.pdf, Eq. 10.38; [Lecture 8, Slide 15]
>
> The vector from $O$ to $G$ has components $(0, 0, \ell)$ in $\mathcal B_B$.
>
> $$\begin{aligned}
> \bar{\bar I}_O &= \bar{\bar I}_G + m\left[\left(r_O^G\right)^2\bar{\bar U} - \mathbf r_O^G\otimes\mathbf r_O^G\right] \quad &\text{(Eq. 10.48)} \\
> I_{x_B,O} &= A\,m\ell^2 + m\left(0^2 + \ell^2\right) = (A + 1)\,m\ell^2 \quad &\text{(entry $xx$: $y^2 + z^2$ of $G$)} \\
> I_{y_B,O} &= A\,m\ell^2 + m\left(0^2 + \ell^2\right) = (A + 1)\,m\ell^2 \quad &\text{(entry $yy$: $x^2 + z^2$ of $G$)} \\
> I_{z_B,O} &= B\,m\ell^2 + m\left(0^2 + 0^2\right) = B\,m\ell^2 \quad &\text{(entry $zz$: $x^2 + y^2$ of $G$; $G$ is on this axis)} \\
> P_{O} &= 0 + m\cdot 0\cdot 0 = 0 \quad &\text{(every product: at least one coordinate of $G$ among $x$, $y$ is zero)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_O = m\ell^2\begin{bmatrix} A + 1 & 0 & 0 \cr 0 & A + 1 & 0 \cr 0 & 0 & B \end{bmatrix}_{BB}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** moving the pole along the symmetry axis adds $m\ell^2$ to the two transverse moments and nothing to the axial one; the axes stay principal.

> [!derivation] The same tensor in the axle basis (axisymmetry)
> **Law:** change of basis of the inertia tensor by the rotation about the symmetry axis
> **Source:** Notes.pdf, Eq. 10.41; Notes.pdf, Eq. 1.16; [Lecture 8, Slide 13]
>
> Write $a$ for $(A + 1)m\ell^2$ and $c$ for $Bm\ell^2$, and $c_\varphi$, $s_\varphi$ for the cosine and sine of $\varphi$.
>
> $$\begin{aligned}
> [\bar{\bar I}_O]_{22} &= [{}_2R_B]\,[\bar{\bar I}_O]_{BB}\,[{}_2R_B]^T \quad &\text{(Eq. 10.41: components in $\mathcal B_2$ from those in $\mathcal B_B$)} \\
> [{}_2R_B]\,[\bar{\bar I}_O]_{BB} &= \begin{bmatrix} a\,c_\varphi & -a\,s_\varphi & 0 \cr a\,s_\varphi & a\,c_\varphi & 0 \cr 0 & 0 & c \end{bmatrix} \quad &\text{(row by column; each column of the rotation times its diagonal moment)} \\
> [\bar{\bar I}_O]_{22} &= \begin{bmatrix} a\left(c_\varphi^2 + s_\varphi^2\right) & a\left(c_\varphi s_\varphi - s_\varphi c_\varphi\right) & 0 \cr a\left(s_\varphi c_\varphi - c_\varphi s_\varphi\right) & a\left(s_\varphi^2 + c_\varphi^2\right) & 0 \cr 0 & 0 & c \end{bmatrix} \quad &\text{(times the transpose, row by column)}
> \end{aligned}$$
>
> $$\boxed{[\bar{\bar I}_O]_{22} = m\ell^2\begin{bmatrix} A + 1 & 0 & 0 \cr 0 & A + 1 & 0 \cr 0 & 0 & B \end{bmatrix}, \text{ constant}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** because the two transverse moments are equal, every pair of perpendicular axes normal to the symmetry axis is principal. The tensor has the same constant components in $\mathcal B_2$ as in $\mathcal B_B$, so the dynamics can be written in the axle basis, which does not spin, and $\varphi$ drops out of every coefficient.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Parts (b) and (c): angular momentum about O and kinetic energy
> **Law:** angular momentum and kinetic energy about a fixed body point; linear momentum from $G$
> **Source:** Notes.pdf, Eq. 11.13; Notes.pdf, Eq. 11.32; Notes.pdf, Eq. 11.3; [Lecture 9, Slide 5]; [Lecture 9, Slide 9]
>
> $O$ is a body point (the vertex) with zero velocity, so Eqs. 11.13 and 11.32 apply with the tensor about $O$.
>
> $$\begin{aligned}
> [\mathbf H_{O,0}]_2 &= m\ell^2\begin{bmatrix} A + 1 & 0 & 0 \cr 0 & A + 1 & 0 \cr 0 & 0 & B \end{bmatrix}\begin{bmatrix} \dot\theta \cr \dot\psi\sin\theta \cr \dot\psi\cos\theta + \dot\varphi \end{bmatrix} \quad &\text{(Eq. 11.13 in $\mathcal B_2$)} \\
> &= m\ell^2\begin{bmatrix} (A + 1)\,\dot\theta \cr (A + 1)\,\dot\psi\sin\theta \cr B\left(\dot\psi\cos\theta + \dot\varphi\right) \end{bmatrix} \quad &\text{(row by column)} \\
> T_0 &= \frac12\,\boldsymbol\omega_{B0}\cdot\mathbf H_{O,0} = \frac12\,m\ell^2\left[(A + 1)\dot\theta^2 + (A + 1)\dot\psi^2\sin^2\theta + B\left(\dot\psi\cos\theta + \dot\varphi\right)^2\right] \quad &\text{(Eq. 11.32: dot product of the two columns)} \\
> \mathbf p_0 &= m\,\mathbf v_0^G = m\ell\left(\dot\psi\sin\theta\,\mathbf i_2 - \dot\theta\,\mathbf j_2\right) \quad &\text{(Eq. 11.3)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{O,0} = m\ell^2\left[(A + 1)\dot\theta\,\mathbf i_2 + (A + 1)\dot\psi\sin\theta\,\mathbf j_2 + B\left(\dot\psi\cos\theta + \dot\varphi\right)\mathbf k_2\right], \qquad T_0 = \frac{m\ell^2}{2}\left[(A + 1)\left(\dot\theta^2 + \dot\psi^2\sin^2\theta\right) + B\left(\dot\psi\cos\theta + \dot\varphi\right)^2\right]}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-1}}]$ for the angular momentum; J for the energy
> **Meaning:** the angular momentum is not parallel to the angular velocity unless $A + 1$ equals $B$; its component along the axis is the axial moment times the total spin.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb24-fbd.svg]]

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf k = -mg(\sin\theta\,\mathbf j_2 + \cos\theta\,\mathbf k_2)$ | applied, conservative |
| Support reaction | $O$ | $\mathbf R$, three unknown components | constraint (no torque) |

> [!derivation] Moment of the forces about O
> **Law:** moment of a system of forces about a point; vector product by its determinant
> **Source:** Notes.pdf, Eq. 12.14; [Lecture 10, Slide 12]
>
> The reaction acts at $O$ itself and has no moment about it.
>
> $$\begin{aligned}
> \mathbf M_O &= \mathbf r_0^G\times\left(-mg\,\mathbf k\right) + \mathbf 0\times\mathbf R \quad &\text{(Eq. 12.14)} \\
> &= \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr 0 & 0 & \ell \cr 0 & -mg\sin\theta & -mg\cos\theta \end{vmatrix} = \mathbf i_2\left(0 + mg\ell\sin\theta\right) - \mathbf j_2\left(0 - 0\right) + \mathbf k_2\left(0 - 0\right) \quad &\text{(expand along the first row)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_O = mg\ell\sin\theta\,\mathbf i_2}$$
>
> **Units:** N m
> **Meaning:** the weight tends to increase the tilt; its moment is horizontal, along the line of nodes, normal both to the vertical and to the symmetry axis.

> [!derivation] Moment equation about O in the axle basis
> **Law:** moment equation about a fixed point; derivative of a vector in a moving frame
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 12.20; [Lecture 10, Slide 13]
>
> The pole $O$ is a fixed point, so the extra term of Eq. 12.13 (the velocity of the pole times the momentum) vanishes. The derivative is taken through $S_2$, where the components of the tensor are constant (previous section). Write $a$ for $(A + 1)m\ell^2$, $c$ for $Bm\ell^2$ and $r$ for the total spin.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_{O,0}}{dt}\right|_0 &= \left.\frac{d\mathbf H_{O,0}}{dt}\right|_2 + \boldsymbol\omega_{20}\times\mathbf H_{O,0} \quad &\text{(Eq. 3.8 with the frame $S_2$)} \\
> \left.\frac{d\mathbf H_{O,0}}{dt}\right|_2 &= a\,\ddot\theta\,\mathbf i_2 + a\left(\ddot\psi\sin\theta + \dot\psi\,\dot\theta\cos\theta\right)\mathbf j_2 + c\,\dot r\,\mathbf k_2 \quad &\text{(product and chain rules on each component)} \\
> \boldsymbol\omega_{20}\times\mathbf H_{O,0} &= \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr \dot\theta & \dot\psi\sin\theta & \dot\psi\cos\theta \cr a\,\dot\theta & a\,\dot\psi\sin\theta & c\,r \end{vmatrix} \quad &\text{(vector product)} \\
> &= \left(c\,r\,\dot\psi\sin\theta - a\,\dot\psi^2\sin\theta\cos\theta\right)\mathbf i_2 - \left(c\,r\,\dot\theta - a\,\dot\psi\,\dot\theta\cos\theta\right)\mathbf j_2 + \left(a\,\dot\theta\,\dot\psi\sin\theta - a\,\dot\psi\sin\theta\,\dot\theta\right)\mathbf k_2 \quad &\text{(expand along the first row; the third bracket is zero)} \\
> a\,\ddot\theta + c\,r\,\dot\psi\sin\theta - a\,\dot\psi^2\sin\theta\cos\theta &= mg\ell\sin\theta \quad &\text{($\mathbf i_2$ component equal to the moment)} \\
> a\left(\ddot\psi\sin\theta + 2\dot\psi\,\dot\theta\cos\theta\right) - c\,r\,\dot\theta &= 0 \quad &\text{($\mathbf j_2$ component)} \\
> c\,\dot r &= 0 \quad &\text{($\mathbf k_2$ component)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} (A + 1)\left(\ddot\theta - \dot\psi^2\sin\theta\cos\theta\right) + B\,r\,\dot\psi\sin\theta = \frac g\ell\sin\theta \\ (A + 1)\left(\ddot\psi\sin\theta + 2\dot\psi\,\dot\theta\cos\theta\right) - B\,r\,\dot\theta = 0 \\ \dot r = 0, \qquad r = \dot\psi\cos\theta + \dot\varphi \end{gathered}}$$
>
> **Units:** each equation divided by $m\ell^2$: $[\mathrm{T^{-2}}]$ in every term ($g/\ell$ in s$^{-2}$)
> **Meaning:** three second-order equations for the three Euler angles; the reaction does not appear, because its moment about $O$ is zero. The term in $B\,r$ is the gyroscopic coupling between spin, precession and nutation.

#### Parts (d) and (e): conserved quantities

> [!derivation] Part (d): conservation of the mechanical energy
> **Law:** power of the forces on a rigid body reduced at a body point; work and energy theorem; potential of the weight
> **Source:** Notes.pdf, Eq. 12.29; Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> \dot W_{\mathbf R} &= \mathbf R\cdot\mathbf v_0^O = \mathbf R\cdot\mathbf 0 = 0 \quad &\text{(Eq. 12.29 at $O$: the reaction acts at a point at rest and has no moment about it)} \\
> V_0 &= m g\,z_G = m g\ell\cos\theta \quad &\text{(Eq. 12.34; height of $G$ from the kinematics)} \\
> \frac{dE}{dt} &= \dot\theta\left[\mathbf i_2\right] + \dot\psi\sin\theta\left[\mathbf j_2\right] + r\left[\mathbf k_2\right] = 0 \quad &\text{(check: the three component equations times the components of $\boldsymbol\omega_{B0}$, added)} \\
> &= a\,\dot\theta\,\ddot\theta + a\,\dot\psi\,\ddot\psi\sin^2\theta + a\,\dot\psi^2\dot\theta\sin\theta\cos\theta + c\,r\,\dot r - mg\ell\sin\theta\,\dot\theta \quad &\text{(the gyroscopic terms in $c\,r$ cancel)} \\
> &= \frac{d}{dt}\left[\frac a2\left(\dot\theta^2 + \dot\psi^2\sin^2\theta\right) + \frac c2\,r^2 + mg\ell\cos\theta\right] \quad &\text{(chain and product rules read backwards)}
> \end{aligned}$$
>
> $$\boxed{E = \frac{m\ell^2}{2}\left[(A + 1)\left(\dot\theta^2 + \dot\psi^2\sin^2\theta\right) + B\,r^2\right] + mg\ell\cos\theta = \frac{m\ell^2}{2}\left[(A + 1)\,\Omega_1^2 + B\,\Omega_2^2\right] + \frac{\sqrt3}{2}\,mg\ell}$$
>
> **Units:** J
> **Meaning:** yes, the energy is conserved: the weight is conservative and the reaction at the fixed vertex does no work. The constant follows from the initial conditions, where $r$ equals $\Omega_2$ (the precession rate is zero) and the cosine of $\pi/6$ is the square root of three over two.

> [!derivation] Part (e): conserved components of the angular momentum about O
> **Law:** moment equation about the fixed point, projected on a fixed direction and on the axis
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 3.8; [Lecture 10, Slide 13]
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\mathbf H_{O,0}\cdot\mathbf k\right) &= \left.\frac{d\mathbf H_{O,0}}{dt}\right|_0\cdot\mathbf k = \mathbf M_O\cdot\mathbf k = mg\ell\sin\theta\,\mathbf i_2\cdot\mathbf k = 0 \quad &\text{(product rule; $\mathbf k$ fixed in $S_0$; $\mathbf i_2$ is horizontal)} \\
> \mathbf H_{O,0}\cdot\mathbf k &= \mathbf H_{O,0}\cdot\left(\sin\theta\,\mathbf j_2 + \cos\theta\,\mathbf k_2\right) = a\,\dot\psi\sin^2\theta + c\,r\cos\theta \quad &\text{(components of $\mathbf k$ in $\mathcal B_2$)} \\
> \frac{d}{dt}\left(a\,\dot\psi\sin^2\theta + c\,r\cos\theta\right) &= \sin\theta\left[\mathbf j_2\right] + \cos\theta\left[\mathbf k_2\right] = 0 \quad &\text{(check: the $\mathbf j_2$ and $\mathbf k_2$ equations combined)} \\
> \mathbf H_{O,0}\cdot\mathbf k_2 &= c\,r, \qquad \frac{d}{dt}\left(c\,r\right) = 0 \quad &\text{(the $\mathbf k_2$ equation: no moment about the axis)}
> \end{aligned}$$
>
> $$\boxed{H_z \equiv \mathbf H_{O,0}\cdot\mathbf k = m\ell^2\left[(A + 1)\,\dot\psi\sin^2\theta + B\,r\cos\theta\right] = \frac{\sqrt3}{2}\,B\,m\ell^2\,\Omega_2, \qquad \mathbf H_{O,0}\cdot\mathbf k_2 = B\,m\ell^2\,r = B\,m\ell^2\,\Omega_2}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-1}}]$
> **Meaning:** yes, two: the vertical component (the moment of the weight about $O$ is horizontal) and the component along the symmetry axis (the moment is normal to the axis, and the axisymmetry removes the term that would otherwise couple it to the transverse rates). The values come from the initial conditions.

#### Part (f): three first-order equations

> [!derivation] Part (f): precession, spin and nutation rates
> **Law:** the three first integrals solved for the three rates
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> (A + 1)\,\dot\psi\sin^2\theta + B\,\Omega_2\cos\theta &= \frac{\sqrt3}{2}\,B\,\Omega_2 \quad &\text{(vertical angular momentum over $m\ell^2$, with $r = \Omega_2$)} \\
> \dot\psi &= \frac{B\,\Omega_2}{A + 1}\,\frac{\tfrac{\sqrt3}{2} - \cos\theta}{\sin^2\theta} \quad &\text{(solve; $\sin\theta \neq 0$)} \\
> \dot\varphi &= \Omega_2 - \dot\psi\cos\theta \quad &\text{(definition of the total spin $r$)} \\
> (A + 1)\left(\dot\theta^2 + \dot\psi^2\sin^2\theta\right) &= (A + 1)\,\Omega_1^2 + \frac{2g}{\ell}\left(\frac{\sqrt3}{2} - \cos\theta\right) \quad &\text{(energy over $m\ell^2/2$; the terms in $B\,\Omega_2^2$ cancel)} \\
> \dot\theta^2 &= \Omega_1^2 + \frac{2g}{(A + 1)\,\ell}\left(\frac{\sqrt3}{2} - \cos\theta\right) - \left(\frac{B\,\Omega_2}{A + 1}\right)^2\frac{\left(\tfrac{\sqrt3}{2} - \cos\theta\right)^2}{\sin^2\theta} \quad &\text{(substitute the precession rate)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \dot\psi = \frac{B\,\Omega_2}{A + 1}\,\frac{\tfrac{\sqrt3}{2} - \cos\theta}{\sin^2\theta}, \qquad \dot\varphi = \Omega_2 - \dot\psi\cos\theta \\ \dot\theta = \pm\sqrt{\Omega_1^2 + \frac{2g}{(A + 1)\,\ell}\left(\frac{\sqrt3}{2} - \cos\theta\right) - \left(\frac{B\,\Omega_2}{A + 1}\right)^2\frac{\left(\tfrac{\sqrt3}{2} - \cos\theta\right)^2}{\sin^2\theta}} \end{gathered}}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ on both sides of each equation ($\sqrt{g/\ell}$ in s$^{-1}$)
> **Meaning:** the nutation equation contains $\theta$ only, so it can be integrated first (sign of $\Omega_1$ at the start, sign changes at the turning points where the radicand vanishes: these are the nutation bounds); then the precession and spin follow by quadrature. Checked numerically: integrating the second-order equations keeps the energy, the vertical angular momentum and $r$ constant, and the rates satisfy these three relations.

#### Part (g): reaction at O

> [!derivation] Part (g): procedure for the reaction and its expression
> **Law:** Newton's second law for the centre of mass; acceleration of $G$ by the derivative theorem in $S_2$
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 3.8; [Lecture 10, Slide 4]
>
> Once $\psi(t)$, $\theta(t)$ and $\varphi(t)$ are known, the moment equation has been used up; the reaction comes from the force equation, with the acceleration of $G$ computed from the angles.
>
> $$\begin{aligned}
> \mathbf a_0^G &= \left.\frac{d\mathbf v_0^G}{dt}\right|_2 + \boldsymbol\omega_{20}\times\mathbf v_0^G \quad &\text{(Eq. 3.8 with the frame $S_2$)} \\
> \left.\frac{d\mathbf v_0^G}{dt}\right|_2 &= \ell\left(\ddot\psi\sin\theta + \dot\psi\,\dot\theta\cos\theta\right)\mathbf i_2 - \ell\,\ddot\theta\,\mathbf j_2 \quad &\text{(product and chain rules)} \\
> \boldsymbol\omega_{20}\times\mathbf v_0^G &= \ell\begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr \dot\theta & \dot\psi\sin\theta & \dot\psi\cos\theta \cr \dot\psi\sin\theta & -\dot\theta & 0 \end{vmatrix} = \ell\left[\dot\psi\,\dot\theta\cos\theta\,\mathbf i_2 + \dot\psi^2\sin\theta\cos\theta\,\mathbf j_2 - \left(\dot\theta^2 + \dot\psi^2\sin^2\theta\right)\mathbf k_2\right] \quad &\text{(expand along the first row)} \\
> \mathbf R &= m\,\mathbf a_0^G + mg\,\mathbf k = m\,\mathbf a_0^G + mg\left(\sin\theta\,\mathbf j_2 + \cos\theta\,\mathbf k_2\right) \quad &\text{(Eq. 12.8 solved for the reaction)}
> \end{aligned}$$
>
> $$\boxed{\mathbf R = m\ell\left(\ddot\psi\sin\theta + 2\dot\psi\,\dot\theta\cos\theta\right)\mathbf i_2 + m\left[\ell\left(\dot\psi^2\sin\theta\cos\theta - \ddot\theta\right) + g\sin\theta\right]\mathbf j_2 + m\left[g\cos\theta - \ell\left(\dot\theta^2 + \dot\psi^2\sin^2\theta\right)\right]\mathbf k_2}$$
>
> **Units:** N in every term
> **Meaning:** the second derivatives are taken from the moment equations (or by differentiating the first-order ones), so the reaction is a known function of time. The vertical vertex force equals the weight only on average; the term in $\dot\theta^2 + \dot\psi^2\sin^2\theta$ is the centripetal force of $G$ on its sphere.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) $\bar{\bar I}_O$ in $Ox_By_Bz_B$ | $m\ell^2\,\mathrm{diag}(A + 1, A + 1, B)$ |
| (b) $\mathbf H_{O,0}$ | $m\ell^2[(A + 1)\dot\theta\,\mathbf i_2 + (A + 1)\dot\psi\sin\theta\,\mathbf j_2 + B(\dot\psi\cos\theta + \dot\varphi)\,\mathbf k_2]$ |
| (c) $T_0$ | $\tfrac12 m\ell^2[(A + 1)(\dot\theta^2 + \dot\psi^2\sin^2\theta) + B(\dot\psi\cos\theta + \dot\varphi)^2]$ |
| (d) Energy | conserved (weight conservative, reaction at a fixed point does no work): $T_0 + mg\ell\cos\theta = \tfrac12 m\ell^2[(A + 1)\Omega_1^2 + B\Omega_2^2] + \tfrac{\sqrt3}{2}mg\ell$ |
| (e) Conserved angular momentum | vertical component $m\ell^2[(A + 1)\dot\psi\sin^2\theta + B r\cos\theta] = \tfrac{\sqrt3}{2}Bm\ell^2\Omega_2$; also the axial component $Bm\ell^2 r$, with $r = \dot\psi\cos\theta + \dot\varphi = \Omega_2$ |
| (f) First-order equations | $\dot\psi = \tfrac{B\Omega_2}{A+1}\tfrac{\sqrt3/2 - \cos\theta}{\sin^2\theta}$; $\dot\varphi = \Omega_2 - \dot\psi\cos\theta$; $\dot\theta^2 = \Omega_1^2 + \tfrac{2g}{(A+1)\ell}(\tfrac{\sqrt3}{2} - \cos\theta) - (\tfrac{B\Omega_2}{A+1})^2\tfrac{(\sqrt3/2 - \cos\theta)^2}{\sin^2\theta}$ |
| (g) Reaction at $O$ | $\mathbf R = m\mathbf a_0^G + mg\,\mathbf k$, with $\mathbf a_0^G$ from the angles (boxed expression in $\mathcal B_2$) |

`Problems.pdf` prints no answer for this problem (see [[Problem Set - Rigid Body Official Key]]), so the results are checked by consistency and limiting cases.

> [!derivation] Check: initial instant and steady precession
> **Law:** the nutation equation evaluated at the initial conditions and with constant nutation
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.23; [Lecture 10, Slide 14]
>
> $$\begin{aligned}
> (A + 1)\,\ddot\theta(0) &= \frac g\ell\sin\frac{\pi}{6} - 0 + 0 \quad &\text{(nutation equation with zero precession rate)} \\
> \ddot\theta(0) &= \frac{g}{2(A + 1)\,\ell} \quad &\text{($\sin(\pi/6) = 1/2$)} \\
> B\,r\,\dot\psi - (A + 1)\,\dot\psi^2\cos\theta &= \frac g\ell \quad &\text{(steady precession: zero nutation rate and acceleration, divide by $\sin\theta$)} \\
> \dot\psi &\approx \frac{g}{B\,\ell\,r} \quad &\text{(fast top: large spin, the quadratic term is negligible)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta(0) = \frac{g}{2(A + 1)\ell}, \qquad \text{fast top: } \dot\psi \approx \frac{g}{B\,\ell\,r} = \frac{mg\ell}{B\,m\ell^2\,r}}$$
>
> **Units:** s$^{-2}$ and s$^{-1}$
> **Meaning:** at the start only the weight acts on the nutation, so the top begins to fall like a compound pendulum about $O$ with moment of inertia $(A + 1)m\ell^2$; a fast top precesses slowly at the rate "moment of the weight over axial angular momentum".

**Limiting cases and consistency:**

* **Zero spin.** With $\Omega_2$ equal to zero the conserved spin $r$ is zero, the precession rate stays zero (part f) and the top is a compound pendulum about the fixed point, inverted: the nutation equation reduces to the pendulum equation with the sine of $\theta$ on the right and the positive sign of an unstable (upright) equilibrium. With a non-zero initial precession it would be the spherical pendulum of a body.
* **Fast top.** For a large spin the last term of the nutation radicand dominates away from the initial angle, so the nutation stays in a narrow band around $\pi/6$ and the axis precesses slowly at the rate found above: the gyroscopic behaviour.
* **Sleeping top (extension).** The upright spinning top, $\theta$ equal to zero, is an equilibrium where the 3-1-3 angles are singular. Linearizing the nutation equation with the vertical angular momentum equal to $Bm\ell^2r$ gives the classical condition for the upright spin to be stable: the square of the product of $B$ and $r$ must exceed four times $A + 1$ times the ratio of $g$ to $\ell$ (the gyroscopic stiffness must beat the toppling moment). It is beyond the notes.
* **Nutation bounds.** At the initial angle the radicand equals the square of $\Omega_1$; the turning points are the roots of the radicand on either side, and $\theta$ oscillates between them (checked numerically for sample data).
* **Dimensions.** $A$ and $B$ are dimensionless, so every equation divided by $m\ell^2$ is in s$^{-2}$, every rate in s$^{-1}$.

> [!example] Interactive simulator
> sim: {"archetype": "rb-gyro-multibody", "title": "Lagrange's top at the initial instant (RB-24)", "intro": "Unit values: m = 1 kg, ℓ = 1 m, Ω1 = Ω2 = 1 rad/s, and the sample constants A = B = 1 (the statement leaves them symbolic); g = 9.81 m/s². The default state is the initial condition of the statement: ψ = 0, θ = 30°, φ = 0, with ψ̇ = 0, θ̇ = Ω1 and φ̇ = Ω2. The vertex O is the fixed point, the disk stands for the top with G at its centre on the axis k2, and H is the angular momentum about O, drawn with the moments about O, (A + 1) m ℓ² transverse and B m ℓ² axial. The rates stay those of the initial instant; the readouts of part (f) give the rates that the first integrals require at the angle θ of the slider.", "params": {"L": 1, "a": 0.4, "arm": 0, "floor": 0, "psidot": 0, "thetadot": 1, "phidot": 1, "I3": 1, "I1": 2, "extent": 1.4, "m": 1, "ell": 1, "A": 1, "B": 1, "Om1": 1, "Om2": 1, "g": 9.81}, "defaults": {"psi": 0, "theta": 30, "phi": 0}, "readouts": [{"label": "Total spin r = ψ̇ cos θ + φ̇ (= Ω2)", "expr": "psidot*cos(theta) + phidot", "unit": "rad/s", "digits": 4}, {"label": "H_O · i_2 = m ℓ² (A + 1) θ̇", "expr": "m*ell^2*(A + 1)*thetadot", "unit": "kg m²/s", "digits": 4}, {"label": "H_O · j_2 = m ℓ² (A + 1) ψ̇ sin θ", "expr": "m*ell^2*(A + 1)*psidot*sin(theta)", "unit": "kg m²/s", "digits": 4}, {"label": "H_O · k_2 = m ℓ² B r", "expr": "m*ell^2*B*(psidot*cos(theta) + phidot)", "unit": "kg m²/s", "digits": 4}, {"label": "T0 = (m ℓ²/2)[(A + 1)(θ̇² + ψ̇² sin²θ) + B r²]", "expr": "m*ell^2/2*((A + 1)*(thetadot^2 + psidot^2*sin(theta)^2) + B*(psidot*cos(theta) + phidot)^2)", "unit": "J", "digits": 4}, {"label": "E = T0 + m g ℓ cos θ", "expr": "m*ell^2/2*((A + 1)*(thetadot^2 + psidot^2*sin(theta)^2) + B*(psidot*cos(theta) + phidot)^2) + m*g*ell*cos(theta)", "unit": "J", "digits": 4}, {"label": "H_z = m ℓ² [(A + 1) ψ̇ sin²θ + B r cos θ] = (√3/2) B m ℓ² Ω2", "expr": "m*ell^2*((A + 1)*psidot*sin(theta)^2 + B*(psidot*cos(theta) + phidot)*cos(theta))", "unit": "kg m²/s", "digits": 4}, {"label": "Part (f): ψ̇ = (B Ω2/(A + 1)) (√3/2 − cos θ) / sin²θ", "expr": "(B*Om2/(A + 1)*(sqrt(3)/2 - cos(theta))/sin(theta)^2)", "unit": "rad/s", "digits": 4}, {"label": "Part (f): φ̇ = Ω2 − ψ̇ cos θ", "expr": "Om2 - (B*Om2/(A + 1)*(sqrt(3)/2 - cos(theta))/sin(theta)^2)*cos(theta)", "unit": "rad/s", "digits": 4}, {"label": "Part (f): θ̇ (positive root)", "expr": "sqrt(Om1^2 + 2*g/((A + 1)*ell)*(sqrt(3)/2 - cos(theta)) - (B*Om2/(A + 1))^2*(sqrt(3)/2 - cos(theta))^2/sin(theta)^2)", "unit": "rad/s", "digits": 4}, {"label": "θ̈(0) = g / (2 (A + 1) ℓ)", "expr": "g/(2*(A + 1)*ell)", "unit": "rad/s²", "digits": 4}, {"label": "Moment of the weight M_O = m g ℓ sin θ, along i_2", "expr": "m*g*ell*sin(theta)", "unit": "N m", "digits": 4}]}

---

