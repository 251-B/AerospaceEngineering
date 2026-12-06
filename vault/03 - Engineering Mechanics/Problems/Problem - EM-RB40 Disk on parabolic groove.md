---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-40
title: "Problem RB-40: Disk on parabolic groove"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-40: Disk on parabolic groove"
heading_solution: "Problem RB-40: Disk on parabolic groove"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-40: Disk on parabolic groove

## Statement

A homogeneous, heavy disk $b$ of mass $m$, radius $R$, and center $G$ rolls without slip on the surface of a cavity with parabolic shape, whose geometry is given by

$$y = \frac{x^2}{4R},$$

and has a maximum depth of $3R$. The moment of inertia of the disk about $G$ is $I = mR^2/2$. To study the motion of the disk, we define an inertial reference frame $S_0$ and a body-fixed reference frame $S_b$ as shown below. We call $P$ the instantaneous point of contact between the disk and the parabola. We introduce the variables $x_P$ and $\phi$. An external, constant torque $Q\mathbf{k}_0$ is applied on the disk through an axle passing through $G$. Assume that the friction coefficient between the disk and the parabola $\mu$ is infinite, and that the disk and the parabola are always in contact. Initially, the disk is at rest with $x_P = 0$ and $\phi = 0$.

![[attachments/EM/T8-RB40-figure.png]]
*Figure: Disk b in the parabolic cavity with the torque $Q$, the frames $S_0$ (O, $\mathbf{i}_0$, $\mathbf{j}_0$) and $S_b$ (G, $\mathbf{i}_b$, $\mathbf{j}_b$), the contact point $P$, the angle $\phi$ and the coordinate $x_P$ Source: Problems.pdf, p. 69.*

* **(a)** How many degrees of freedom does the system have after taking into account all constraints? Write down the general expression of a tangent unit vector $\mathbf{e}_t$ and a normal unit vector $\mathbf{e}_n$ to the parabola at $P$ as a function of $x_P$, in terms of $\{\mathbf{i}_0, \mathbf{j}_0\}$.
* **(b)** Give the general expressions for the position and velocity of $G$, and the angular velocity of the disk $b$ with respect to $S_0$, as a function of $x_P$, $\phi$ and their derivatives.
* **(c)** Identify and give the mathematical expression of all forces and torques on the disk, introducing new unknowns as necessary. For each force, state clearly the point of application. Then, reduce the system to a resultant force $\mathbf{F}$ and a resultant torque $\mathbf{M}_G$ about $G$.
* **(d)** Express $\phi$ as a function of $x_P$.

  **Hint:** one of the resulting integrals is immediate; the other can be solved as

  $$\int \frac{\sqrt{u^2 + 4a^2}}{2a^2}\,\mathrm{d}u = \frac{u\sqrt{u^2 + 4a^2}}{4a^2} + \ln\left(\sqrt{u^2 + 4a^2} + u\right) + \text{const}$$

From this point on, assume the function $\phi(x_P)$ is known, even if you did not reach the correct result above.

* **(e)** Noting that the power of the constant torque is $Q\dot{\phi}$, write down a first-order differential equation for $x_P$, free of any other unknowns in the problem .
* **(f)** Determine the condition on the value of $Q$ to ensure that the disk gets out of the cavity.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous disk $b$ of mass $m$, radius $R$ and centre $G$ rolls without slip inside a fixed cavity whose section is the parabola of the statement (vertex at $O$, depth $3R$, so its rims are at the abscissas plus and minus $2\sqrt3\,R$, where the parabola reaches the height $3R$). The disk stays in contact with the parabola at the point $P$, of abscissa $x_P$. A constant torque $Q\,\mathbf k_0$ acts on the disk through an axle at $G$. Gravity acts downwards. The motion is planar.
* **Fixed frame:** $S_0\{O; \mathbf i_0, \mathbf j_0, \mathbf k_0\}$ at the vertex of the parabola, $\mathbf i_0$ horizontal to the right, $\mathbf j_0$ up, $\mathbf k_0$ out of the paper (⊙). The cavity is at rest, so the frame is inertial. Read from the figure: the arrow of $Q$, drawn above the disk and pointing to the left, turns counterclockwise, the sense of $\mathbf k_0$; a positive $Q$ is a counterclockwise torque.
* **Intrinsic basis of the parabola at P:** $\mathcal B_P\{\mathbf e_t, \mathbf e_n, \mathbf k_0\}$, with $\mathbf e_t$ tangent to the parabola in the sense of growing $x$ and $\mathbf e_n$ normal to it, towards the concave side (into the cavity, towards $G$). It is $\mathcal B_0$ turned by the slope angle $\beta$ of the tangent.
* **Body frame:** $S_b\{G; \mathbf i_b, \mathbf j_b, \mathbf k_0\}$. Read from the figure: $\phi$ is measured at $G$ from the horizontal direction $\mathbf i_0$ to $\mathbf i_b$, counterclockwise.
* **Part (a), degrees of freedom:** a plane body has three coordinates. Contact with the parabola (Notes.pdf, Eq. 13.1) places $G$ at the distance $R$ from $P$ along the normal: the two coordinates $x_P$ and $\phi$ remain. Rolling without slip adds one relation between their rates, which integrates into $\phi$ as a function of $x_P$ (part (d)): **one degree of freedom**, $x_P$.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the disk, homogeneous | $m$ | kg |
| Radius of the disk | $R$ | m |
| Moment of inertia about the normal axis through $G$ (statement) | $mR^2/2$ | kg m$^2$ |
| Parabola of the cavity | $y = x^2/(4R)$, depth $3R$, rims at $x = \pm 2\sqrt3\,R$ | m |
| Abscissa of the contact point | $x_P$ | m |
| Constant torque on the disk | $Q\,\mathbf k_0$ | N m |
| Friction coefficient | $\mu$ infinite (no slip) | - |
| Initial state | $x_P = 0$, $\phi = 0$, at rest | m, rad |
| Gravity | $g$, along $-\mathbf j_0$ | m/s$^2$ |
| Shorthand | $s = \sqrt{4R^2 + x_P^2}$ | m |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb40-tangent.svg]]

> [!derivation] Part (a): tangent and normal unit vectors at P
> **Law:** slope of a plane curve; simple rotation about the third axis; chain rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 3.8; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> The slope of the parabola at $P$ is the derivative of $y$ with respect to $x$ at $x_P$. A tangent step of $2R$ along $\mathbf i_0$ rises by $x_P$ along $\mathbf j_0$: the right triangle has the horizontal leg $2R$ (adjacent to $\beta$), the vertical leg $x_P$ (opposite) and the hypotenuse $s$. View with $\mathbf k_0$ out of the paper (⊙): $\mathbf e_n$ is $\mathbf e_t$ turned counterclockwise by a right angle, so its $\mathbf i_0$ component carries the minus sign (for $x_P$ positive the normal leans to the left, towards the axis of the cavity).
>
> $$\begin{aligned}
> \tan\beta &= \frac{d}{dx}\left(\frac{x^2}{4R}\right)\bigg|_{x_P} = \frac{x_P}{2R}, \qquad \cos\beta = \frac{2R}{s}, \qquad \sin\beta = \frac{x_P}{s} \quad &\text{(derivative; adjacent and opposite legs over the hypotenuse)} \\
> \mathbf e_t &= \frac{2R\,\mathbf i_0 + x_P\,\mathbf j_0}{s}, \qquad \mathbf e_n = \mathbf k_0\times\mathbf e_t = \frac{-x_P\,\mathbf i_0 + 2R\,\mathbf j_0}{s} \quad &\text{(legs of the triangle; $\mathbf k_0\times\mathbf i_0 = \mathbf j_0$, $\mathbf k_0\times\mathbf j_0 = -\mathbf i_0$)} \\
> [{}_0R_P] &= \begin{bmatrix} \cos\beta & -\sin\beta & 0 \cr \sin\beta & \cos\beta & 0 \cr 0 & 0 & 1 \end{bmatrix}, \qquad \det[{}_0R_P] = \cos^2\beta + \sin^2\beta = 1 \quad &\text{(columns $\mathbf e_t$, $\mathbf e_n$, $\mathbf k_0$; expand along the third row)} \\
> [{}_0R_P][{}_0R_P]^T &= \begin{bmatrix} \cos^2\beta + \sin^2\beta & \cos\beta\sin\beta - \sin\beta\cos\beta & 0 \cr \sin\beta\cos\beta - \cos\beta\sin\beta & \sin^2\beta + \cos^2\beta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf j_0 &= \sin\beta\,\mathbf e_t + \cos\beta\,\mathbf e_n \quad &\text{(second row: the inverse is the transpose)} \\
> \dot\beta &= \frac{d}{dt}\arctan\frac{x_P}{2R} = \frac{1}{1 + x_P^2/(4R^2)}\cdot\frac{\dot x_P}{2R} = \frac{2R\,\dot x_P}{s^2} \quad &\text{(chain rule)} \\
> \dot{\mathbf e}_t &= \dot\beta\,\mathbf k_0\times\mathbf e_t = \dot\beta\,\mathbf e_n, \qquad \dot{\mathbf e}_n = \dot\beta\,\mathbf k_0\times\mathbf e_n = -\dot\beta\,\mathbf e_t \quad &\text{(Poisson)} \\
> \dot{\mathbf r}_0^P &= \frac{d}{dt}\left(x_P\,\mathbf i_0 + \frac{x_P^2}{4R}\,\mathbf j_0\right) = \dot x_P\left(\mathbf i_0 + \frac{x_P}{2R}\,\mathbf j_0\right) = \dot x_P\,\frac{s}{2R}\,\mathbf e_t \quad &\text{(velocity of the contact locus along the parabola; $2R\,\mathbf i_0 + x_P\,\mathbf j_0$ is $s\,\mathbf e_t$)} \\
> \rho_c &= \frac{\left|\dot{\mathbf r}_0^P\right|}{\left|\dot\beta\right|} = \frac{\left|\dot x_P\right| s/(2R)}{\left|\dot x_P\right| 2R/s^2} = \frac{s^3}{4R^2} \ge \frac{(2R)^3}{4R^2} = 2R \quad &\text{(radius of curvature: arc rate over turning rate, $\dot x_P \ne 0$; $s$ smallest at the vertex)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_t = \frac{2R\,\mathbf i_0 + x_P\,\mathbf j_0}{\sqrt{4R^2 + x_P^2}}, \qquad \mathbf e_n = \frac{-x_P\,\mathbf i_0 + 2R\,\mathbf j_0}{\sqrt{4R^2 + x_P^2}}, \qquad \dot\beta = \frac{2R\,\dot x_P}{4R^2 + x_P^2}}$$
>
> **Units:** dimensionless; $[\mathrm{L\,T^{-1}}]/[\mathrm{L^2}] = [\mathrm{T^{-1}}]$; $[\mathrm L]$
> **Meaning:** at the vertex the tangent is $\mathbf i_0$ and the normal $\mathbf j_0$. The parabola is curved most at its vertex, with a radius of curvature of $2R$, larger than the radius of the disk: the disk touches the cavity at one point only, as assumed.

![[attachments/EM-SOL/rb40-rot-phi.svg]]

> [!derivation] Body basis: rotation by phi about k0
> **Law:** simple rotation about the third axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View at $G$ with $\mathbf k_0$ out of the paper (⊙). $\mathbf i_b$ is $\mathbf i_0$ turned counterclockwise by $\phi$: adjacent leg along $\mathbf i_0$ (cosine), opposite leg along $\mathbf j_0$ (sine). $\mathbf j_b$: adjacent leg along $\mathbf j_0$ (cosine), opposite leg along minus $\mathbf i_0$ (sine), the counterclockwise turn carrying the tip of $\mathbf j_0$ to the left.
>
> $$\begin{aligned}
> \mathbf i_b &= \cos\phi\,\mathbf i_0 + \sin\phi\,\mathbf j_0, \qquad \mathbf j_b = -\sin\phi\,\mathbf i_0 + \cos\phi\,\mathbf j_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_b] &= \begin{bmatrix} \cos\phi & -\sin\phi & 0 \cr \sin\phi & \cos\phi & 0 \cr 0 & 0 & 1 \end{bmatrix}, \qquad \det[{}_0R_b] = \cos^2\phi + \sin^2\phi = 1 \quad &\text{(columns $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_0$; expand along the third row)} \\
> [{}_0R_b][{}_0R_b]^T &= \begin{bmatrix} \cos^2\phi + \sin^2\phi & \cos\phi\sin\phi - \sin\phi\cos\phi & 0 \cr \sin\phi\cos\phi - \cos\phi\sin\phi & \sin^2\phi + \cos^2\phi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{b0} &= \dot\phi\,\mathbf k_0, \qquad \boldsymbol\alpha_{b0} = \ddot\phi\,\mathbf k_0 \quad &\text{(simple rotation about the fixed $\mathbf k_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_b = \cos\phi\,\mathbf i_0 + \sin\phi\,\mathbf j_0, \qquad \mathbf j_b = -\sin\phi\,\mathbf i_0 + \cos\phi\,\mathbf j_0, \qquad \boldsymbol\omega_{b0} = \dot\phi\,\mathbf k_0}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** $\phi$ is the absolute rotation of the disk; a positive rate of $\phi$ is a counterclockwise spin.

> [!derivation] Part (b): position and velocity of G
> **Law:** position as a sum of segments; chain rule; derivative of a unit vector of a turning basis (Poisson)
> **Source:** Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 13.1; [Lecture 7, Slide 6]
>
> The centre of the disk lies on the normal at the contact point, at the distance $R$ on the concave side.
>
> $$\begin{aligned}
> \mathbf r_0^P &= x_P\,\mathbf i_0 + \frac{x_P^2}{4R}\,\mathbf j_0, \qquad \dot{\mathbf r}_0^P = \dot x_P\,\mathbf i_0 + \frac{x_P\dot x_P}{2R}\,\mathbf j_0 = \dot x_P\,\frac{s}{2R}\,\mathbf e_t \quad &\text{(chain rule; $2R\,\mathbf i_0 + x_P\,\mathbf j_0$ is $s\,\mathbf e_t$)} \\
> \mathbf r_0^G &= \mathbf r_0^P + R\,\mathbf e_n = \left(x_P - \frac{R\,x_P}{s}\right)\mathbf i_0 + \left(\frac{x_P^2}{4R} + \frac{2R^2}{s}\right)\mathbf j_0 \quad &\text{(sum of segments; $\mathbf e_n$ of the previous box)} \\
> \mathbf v_0^G &= \dot{\mathbf r}_0^P + R\,\dot{\mathbf e}_n = \dot x_P\,\frac{s}{2R}\,\mathbf e_t - R\,\dot\beta\,\mathbf e_t \quad &\text{(derivative of the sum; Poisson)} \\
> &= \dot x_P\left(\frac{s}{2R} - \frac{2R^2}{s^2}\right)\mathbf e_t \quad &\text{(rate of $\beta$ from the first box)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = \left(x_P - \frac{R\,x_P}{\sqrt{4R^2 + x_P^2}}\right)\mathbf i_0 + \left(\frac{x_P^2}{4R} + \frac{2R^2}{\sqrt{4R^2 + x_P^2}}\right)\mathbf j_0, \qquad \mathbf v_0^G = \dot x_P\left(\frac{s}{2R} - \frac{2R^2}{s^2}\right)\mathbf e_t, \qquad \boldsymbol\omega_{b0} = \dot\phi\,\mathbf k_0}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm{L\,T^{-1}}]$ (the bracket is dimensionless)
> **Meaning:** $G$ moves parallel to the tangent at $P$. At the vertex the bracket is one half: $G$ is on a curve of radius of curvature $2R$ minus $R$, half that of the parabola, so it moves at half the speed of the contact point.

> [!derivation] Rolling without slip at P
> **Law:** velocity field of the rigid body; rolling without slipping on a body at rest
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2
>
> $$\begin{aligned}
> \mathbf v_0^{P(b)} &= \mathbf v_0^G + \dot\phi\,\mathbf k_0\times\left(-R\,\mathbf e_n\right) = \mathbf v_0^G + R\dot\phi\,\mathbf e_t \quad &\text{(velocity field from $G$, Eq. 9.3; $\mathbf k_0\times\mathbf e_n = -\mathbf e_t$)} \\
> &= \left[\dot x_P\left(\frac{s}{2R} - \frac{2R^2}{s^2}\right) + R\dot\phi\right]\mathbf e_t = \mathbf 0 \quad &\text{(no slip on the fixed cavity, Eq. 13.5)} \\
> \dot\phi &= -f(x_P)\,\dot x_P, \qquad f(x_P) = \frac{s}{2R^2} - \frac{2R}{s^2} \quad &\text{(solve for the rate of $\phi$)} \\
> \mathbf v_0^G &= -R\dot\phi\,\mathbf e_t \quad &\text{(the bracket of the previous box is $R$ times $f$)}
> \end{aligned}$$
>
> $$\boxed{\dot\phi = -\left(\frac{\sqrt{4R^2 + x_P^2}}{2R^2} - \frac{2R}{4R^2 + x_P^2}\right)\dot x_P, \qquad \mathbf v_0^G = -R\dot\phi\,\mathbf e_t}$$
>
> **Units:** $[\mathrm{L^{-1}}][\mathrm{L\,T^{-1}}] = [\mathrm{T^{-1}}]$
> **Meaning:** $f$ is positive for every $x_P$ (its first term is at least $1/R$ and its second at most $1/(2R)$): moving to the right the disk turns clockwise, and moving to the left counterclockwise. The speed of $G$ is exactly $R$ times the spin.

> [!derivation] Part (d): phi as a function of x_P
> **Law:** integration of the rolling relation; antiderivatives (the hint, verified by differentiation, and the arctangent); Barrow's rule
> **Source:** Notes.pdf, Eq. 13.3; Notes.pdf, Eq. 13.5; Problems.pdf, p. 69
>
> Integrate from the initial state, $x_P$ and $\phi$ zero, with the substitution $u = x_P(t')$, $du = \dot x_P\,dt'$. Write $A(u)$ for the antiderivative of the hint with $a$ equal to $R$.
>
> $$\begin{aligned}
> \int_0^{\phi}d\phi' &= -\int_0^{x_P}\left(\frac{\sqrt{u^2 + 4R^2}}{2R^2} - \frac{2R}{u^2 + 4R^2}\right)du \quad &\text{(separate; substitution $du = \dot x_P\,dt'$)} \\
> A(u) &= \frac{u\sqrt{u^2 + 4R^2}}{4R^2} + \ln\left(\sqrt{u^2 + 4R^2} + u\right) \quad &\text{(hint with $a$ equal to $R$)} \\
> \frac{dA}{du} &= \frac{\sqrt{u^2 + 4R^2}}{4R^2} + \frac{u^2}{4R^2\sqrt{u^2 + 4R^2}} + \frac{1 + u/\sqrt{u^2 + 4R^2}}{\sqrt{u^2 + 4R^2} + u} \quad &\text{(product rule; chain rule)} \\
> &= \frac{2u^2 + 4R^2}{4R^2\sqrt{u^2 + 4R^2}} + \frac{1}{\sqrt{u^2 + 4R^2}} = \frac{u^2 + 4R^2}{2R^2\sqrt{u^2 + 4R^2}} = \frac{\sqrt{u^2 + 4R^2}}{2R^2} \quad &\text{(common denominators: the hint is right)} \\
> \int\frac{2R\,du}{u^2 + 4R^2} &= \int\frac{dv}{1 + v^2} = \arctan v = \arctan\frac{u}{2R} \quad &\text{(substitution $v = u/(2R)$, $du = 2R\,dv$)} \\
> \left[\phi'\right]_0^{\phi} &= -\left[A(u) - \arctan\frac{u}{2R}\right]_0^{x_P} = -\left[\frac{x_P\,s}{4R^2} + \ln\left(s + x_P\right) - \ln 2R - \arctan\frac{x_P}{2R}\right] \quad &\text{(Barrow's rule; $A(0) = \ln 2R$, $\arctan 0 = 0$)}
> \end{aligned}$$
>
> $$\boxed{\phi(x_P) = -\frac{x_P\sqrt{4R^2 + x_P^2}}{4R^2} - \ln\frac{x_P + \sqrt{4R^2 + x_P^2}}{2R} + \arctan\frac{x_P}{2R}}$$
>
> **Units:** dimensionless in every term (the logarithm has a dimensionless argument after Barrow's rule)
> **Meaning:** $R$ times the first two terms is the arc length of the parabola from $O$ to $P$, and the last term is the slope angle $\beta$: the disk turns clockwise by the arc rolled over $R$, and the turning of the tangent gives back $\beta$ (equal arcs, Eq. 13.3). The function is odd. At the left rim, with $x_P$ equal to minus $2\sqrt3\,R$, it is $2\sqrt3 + \ln(2 + \sqrt3) - \pi/3$, that is 3.734 rad.

### Center of Mass and Inertia Tensor

> [!derivation] Centre of mass and moment of inertia of the disk
> **Law:** symmetry of the homogeneous disk; moment of inertia as an area integral in polar coordinates (jacobian $\rho$)
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.5; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 16]
>
> Polar coordinates $(\rho, \chi)$ about $G$, area element $\rho\,d\rho\,d\chi$, surface density $\sigma$ equal to $m$ over $\pi R^2$. $G$ is the centre of the disk by symmetry, and $\mathbf k_0$ is a principal axis (the disk is symmetric about its plane).
>
> $$\begin{aligned}
> I &= \sigma\int_0^{2\pi}\int_0^R\rho^2\,\rho\,d\rho\,d\chi = \sigma\left[\chi\right]_0^{2\pi}\left[\frac{\rho^4}{4}\right]_0^R \quad &\text{(Eq. 10.11; separable integral; antiderivatives)} \\
> &= \sigma\cdot 2\pi\cdot\frac{R^4}{4} = \frac{m}{\pi R^2}\cdot\frac{\pi R^4}{2} = \frac{mR^2}{2} \quad &\text{(Barrow's rule; value of $\sigma$)}
> \end{aligned}$$
>
> $$\boxed{I = \frac{mR^2}{2}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the datum of the statement; the plane motion needs only this component.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and energies
> **Law:** linear momentum from $G$; angular momentum about $G$ about a principal axis; kinetic energy about $G$; potential of the weight
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 12.34
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = -mR\dot\phi\,\mathbf e_t, \qquad \mathbf H_G = \frac{mR^2}{2}\,\dot\phi\,\mathbf k_0 \quad &\text{(Eq. 11.3 with rolling; Eq. 11.12)} \\
> T_0 &= \frac12\,m\left(R\dot\phi\right)^2 + \frac12\cdot\frac{mR^2}{2}\,\dot\phi^2 = \frac{mR^2}{2}\dot\phi^2 + \frac{mR^2}{4}\dot\phi^2 = \frac34\,mR^2\dot\phi^2 \quad &\text{(Eq. 11.31; speed of $G$ equal to $R$ times the spin)} \\
> V_0 &= m\,g\,\mathbf r_0^G\cdot\mathbf j_0 = m\,g\left(\frac{x_P^2}{4R} + \frac{2R^2}{s}\right) \quad &\text{(Eq. 12.34; height of $G$ from part (b))}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_G = \frac{mR^2}{2}\dot\phi\,\mathbf k_0, \qquad T_0 = \frac34\,mR^2\dot\phi^2, \qquad V_0 = mg\left(\frac{x_P^2}{4R} + \frac{2R^2}{\sqrt{4R^2 + x_P^2}}\right)}$$
>
> **Units:** kg m$^2$/s; J
> **Meaning:** two thirds of the kinetic energy is in the motion of $G$ and one third in the spin. At the start $G$ is at the height $R$ above $O$; at a rim, at $3.5R$.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb40-fbd.svg]]

| Force on the disk | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf j_0 = -mg(\sin\beta\,\mathbf e_t + \cos\beta\,\mathbf e_n)$ | applied |
| Torque of the axle | couple on the disk (axle through $G$) | $Q\,\mathbf k_0$ | applied |
| Normal reaction of the cavity | $P$ | $N\,\mathbf e_n$, with $N \ge 0$ (pushes the disk towards the concave side) | constraint |
| Friction of the cavity | $P$ | $T_f\,\mathbf e_t$ (unknown: no slip, $\mu$ infinite) | constraint |

> [!derivation] Part (c): resultant force and moment about G
> **Law:** sum of forces; moment of a force about $G$ by a determinant expanded along the first row; a couple has the same moment about every point
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 2.6
>
> The arm of the contact force from $G$ is minus $R\,\mathbf e_n$; the weight acts at $G$.
>
> $$\begin{aligned}
> \mathbf F &= \left(T_f - mg\sin\beta\right)\mathbf e_t + \left(N - mg\cos\beta\right)\mathbf e_n \quad &\text{(sum by components; $\mathbf j_0$ in $\mathcal B_P$)} \\
> -R\,\mathbf e_n\times\left(T_f\,\mathbf e_t + N\,\mathbf e_n\right) &= \begin{vmatrix} \mathbf e_t & \mathbf e_n & \mathbf k_0 \cr 0 & -R & 0 \cr T_f & N & 0 \end{vmatrix} = R\,T_f\,\mathbf k_0 \quad &\text{(expand along the first row)} \\
> \mathbf M_G &= Q\,\mathbf k_0 + R\,T_f\,\mathbf k_0 \quad &\text{(couple plus moment of the contact force)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = \left(T_f - mg\sin\beta\right)\mathbf e_t + \left(N - mg\cos\beta\right)\mathbf e_n, \qquad \mathbf M_G = \left(Q + R\,T_f\right)\mathbf k_0, \qquad \sin\beta = \frac{x_P}{s}, \ \cos\beta = \frac{2R}{s}}$$
>
> **Units:** N; N m
> **Meaning:** the contact adds two unknowns, $N$ and $T_f$, to the coordinate $x_P$.

> [!derivation] Equations of motion
> **Law:** Newton's second law for the centre of mass; moment equation about the centre of mass; elimination of the friction
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 4]; [Lecture 10, Slide 5]
>
> The pole $G$ is the centre of mass, so Eq. 12.13 has no term in the velocity of the pole. The acceleration of $G$ is the derivative of minus $R$ times the rate of $\phi$ times $\mathbf e_t$ (product rule, Poisson for $\mathbf e_t$).
>
> $$\begin{aligned}
> \mathbf a_0^G &= -R\ddot\phi\,\mathbf e_t - R\dot\phi\,\dot{\mathbf e}_t = -R\ddot\phi\,\mathbf e_t - R\dot\phi\dot\beta\,\mathbf e_n \quad &\text{(product rule; Poisson)} \\
> -mR\ddot\phi &= T_f - mg\sin\beta \quad &\text{(force along $\mathbf e_t$)} \\
> -mR\dot\phi\dot\beta &= N - mg\cos\beta \quad &\text{(force along $\mathbf e_n$)} \\
> \frac{mR^2}{2}\,\ddot\phi &= Q + R\,T_f \quad &\text{(moment along $\mathbf k_0$)} \\
> \frac{mR^2}{2}\,\ddot\phi &= Q + mgR\sin\beta - mR^2\ddot\phi \quad &\text{(friction from the first force equation)}
> \end{aligned}$$
>
> $$\boxed{\frac32\,mR^2\ddot\phi = Q + mgR\,\frac{x_P}{\sqrt{4R^2 + x_P^2}}, \qquad T_f = mg\sin\beta - mR\ddot\phi, \qquad N = mg\cos\beta - mR\dot\phi\dot\beta}$$
>
> **Units:** N m in the first equation; N in the other two
> **Meaning:** three equations for the three unknowns $x_P$ (with $\phi$ tied to it by part (d)), $T_f$ and $N$. On the right-hand side of the cavity gravity gives a positive (counterclockwise) moment that rolls the disk back to the left; a positive torque does the same everywhere. In either direction of motion the rates of $\phi$ and $\beta$ have opposite signs, so $N$ exceeds the normal component of the weight.

> [!derivation] Part (e): first-order equation for x_P
> **Law:** energy theorem with the power of the torque; the contact force does no work (its body point is at rest); Barrow's rule
> **Source:** Notes.pdf, Eq. 12.29; Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 13.5
>
> The power of the contact force is its dot product with the velocity of the body point $P$, which is zero; the power of the torque is $Q$ times the rate of $\phi$ (statement); the weight derives from $V_0$. Integrate from the initial rest, where $\phi$ is zero and $V_0$ is $mgR$.
>
> $$\begin{aligned}
> \frac{dT_0}{dt} &= Q\dot\phi - \frac{dV_0}{dt} \quad &\text{(energy theorem, Eq. 12.30 per unit time; power Eq. 12.29)} \\
> \int_0^t\frac{d}{dt'}\left(T_0 + V_0 - Q\phi\right)dt' &= \left[T_0 + V_0 - Q\phi\right]_0^t = 0 \quad &\text{($Q$ constant; antiderivative; Barrow's rule)} \\
> \frac34\,mR^2\dot\phi^2 + mg\left(\frac{x_P^2}{4R} + \frac{2R^2}{s}\right) - Q\phi &= 0 + mgR - 0 \quad &\text{(values at the start)} \\
> \frac34\,mR^2 f(x_P)^2\,\dot x_P^2 &= Q\,\phi(x_P) - mg\left(\frac{x_P^2}{4R} + \frac{2R^2}{s} - R\right) \quad &\text{(rate of $\phi$ equal to minus $f$ times the rate of $x_P$)}
> \end{aligned}$$
>
> $$\boxed{\dot x_P^2 = \frac{4\left[Q\,\phi(x_P) - mg\left(\dfrac{x_P^2}{4R} + \dfrac{2R^2}{\sqrt{4R^2 + x_P^2}} - R\right)\right]}{3mR^2\left(\dfrac{\sqrt{4R^2 + x_P^2}}{2R^2} - \dfrac{2R}{4R^2 + x_P^2}\right)^2}, \qquad x_P(0) = 0}$$
>
> **Units:** numerator J; denominator kg ($f$ is an inverse length); quotient m$^2$/s$^2$
> **Meaning:** the only unknown is $x_P$, with $\phi(x_P)$ of part (d). Until the first turning point, the first-order equation is the square root with the sign opposite to $Q$ (if the torque is too small the disk stops and rolls back, and the sign changes): with $Q$ positive the second rate of $\phi$ starts at $2Q/(3mR^2)$, positive, so $\phi$ grows and $x_P$ decreases (the disk climbs the left-hand side). At $x_P$ zero the right-hand side vanishes; as in any start from rest, the second-order equation selects the motion.

> [!derivation] Part (f): condition to leave the cavity
> **Law:** the first-order equation of part (e) must keep a positive right-hand side all the way to the rim
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; Problems.pdf, p. 69
>
> Take $Q$ positive (a negative $Q$ is the mirror image, towards the right-hand rim). The disk moves left; write $z$ for minus $x_P$ over $R$, from 0 to $2\sqrt3$ at the left rim. Because $\phi$ is odd, $\phi(x_P)$ is $\Phi(z)$, the bracket of part (d) evaluated at $z$, which is positive. The disk gets out when the contact point reaches the rim with the right-hand side still positive at every intermediate point.
>
> $$\begin{aligned}
> \Phi(z) &= \frac{z\sqrt{4 + z^2}}{4} + \ln\frac{z + \sqrt{4 + z^2}}{2} - \arctan\frac z2, \qquad Y(z) = \frac{z^2}{4} + \frac{2}{\sqrt{4 + z^2}} - 1 \quad &\text{(part (d) and the height of $G$ over $R$, minus 1, in terms of $z$)} \\
> Q\,\Phi(z) - mgR\,Y(z) &\gt 0 \;\Leftrightarrow\; \frac{Q}{mgR} \gt \frac{Y(z)}{\Phi(z)} \quad \text{for every } z \in \left(0, 2\sqrt3\right] \quad &\text{(positive kinetic energy; $\Phi$ positive)} \\
> \Phi\left(2\sqrt3\right) &= \frac{2\sqrt3\cdot 4}{4} + \ln\frac{2\sqrt3 + 4}{2} - \arctan\sqrt3 = 2\sqrt3 + \ln\left(2 + \sqrt3\right) - \frac\pi3 \quad &\text{(at the rim, the square root is 4)} \\
> Y\left(2\sqrt3\right) &= 3 + \frac12 - 1 = \frac52 \quad &\text{(the rim: $G$ at $3.5R$)} \\
> Q_c &= \frac{5\,mgR}{2\left(2\sqrt3 + \ln\left(2 + \sqrt3\right) - \pi/3\right)} = \frac{2.5}{3.7339}\,mgR \approx 0.6695\,mgR \quad &\text{(the ratio $Y/\Phi$ grows with $z$, table below: its largest value is at the rim)}
> \end{aligned}$$
>
> $$\boxed{|Q| \gt Q_c = \frac{5\,mgR}{2\left(2\sqrt3 + \ln(2 + \sqrt3) - \pi/3\right)} \approx 0.670\,mgR}$$
>
> **Units:** N m on both sides
> **Meaning:** why the rim decides: the weight adds the rise $dY$ for a turn $d\Phi$ at the rate given by the sine of the angle of the groove, which increases with $z$ from zero, so $Y$ is convex in $\Phi$ with both starting at zero and the ratio $Y/\Phi$ increases up to the rim (the table shows it). The work of the torque over the rotation 3.734 rad must exceed the rise of $G$ from $R$ to $3.5R$. With $Q$ exactly $Q_c$ the disk would reach the rim at rest and roll back, because there the moment of the weight, $mgR$ times the sine of 60 degrees, about $0.866\,mgR$, exceeds $Q_c$.

| $z = -x_P/R$ | $\Phi(z)$ (rad) | $Y(z)$ | $Y/\Phi$ |
| :--- | :--- | :--- | :--- |
| 0.5 | 0.2602 | 0.0326 | 0.1255 |
| 1 | 0.5766 | 0.1444 | 0.2505 |
| 2 | 1.5102 | 0.7071 | 0.4682 |
| 3 | 2.9161 | 1.8047 | 0.6189 |
| $2\sqrt3 \approx 3.464$ (rim) | 3.7339 | 2.5000 | 0.6695 |

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Degrees of freedom; tangent and normal | one ($x_P$); $\mathbf e_t = (2R\,\mathbf i_0 + x_P\,\mathbf j_0)/\sqrt{4R^2 + x_P^2}$, $\mathbf e_n = (-x_P\,\mathbf i_0 + 2R\,\mathbf j_0)/\sqrt{4R^2 + x_P^2}$ |
| (b) Kinematics | $\mathbf r^G = \mathbf r^P + R\,\mathbf e_n$ (components in part (b)); $\mathbf v^G = \dot x_P(s/(2R) - 2R^2/s^2)\,\mathbf e_t$; $\boldsymbol\omega = \dot\phi\,\mathbf k_0$; rolling: $\dot\phi = -(s/(2R^2) - 2R/s^2)\,\dot x_P$ |
| (c) Forces and reduction at $G$ | $-mg\,\mathbf j_0$ at $G$; $N\,\mathbf e_n + T_f\,\mathbf e_t$ at $P$; couple $Q\,\mathbf k_0$; $\mathbf F = (T_f - mg\sin\beta)\,\mathbf e_t + (N - mg\cos\beta)\,\mathbf e_n$, $\mathbf M_G = (Q + RT_f)\,\mathbf k_0$ |
| (d) $\phi(x_P)$ | $\phi = -\tfrac{x_P s}{4R^2} - \ln\tfrac{x_P + s}{2R} + \arctan\tfrac{x_P}{2R}$ |
| (e) First-order equation | $\tfrac34 mR^2 f(x_P)^2\,\dot x_P^2 = Q\,\phi(x_P) - mg(\tfrac{x_P^2}{4R} + \tfrac{2R^2}{s} - R)$, $f = s/(2R^2) - 2R/s^2$, $x_P(0) = 0$ |
| (f) Leaving the cavity | $\lvert Q\rvert > 5mgR/[2(2\sqrt3 + \ln(2 + \sqrt3) - \pi/3)] \approx 0.670\,mgR$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with a second route and limiting cases.

> [!derivation] Check: the energy equation from the Newton-Euler equations
> **Law:** the equation of motion multiplied by the rate of $\phi$; chain rule on the height of $G$
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.33
>
> $$\begin{aligned}
> \frac{d}{dx_P}\left(\frac{x_P^2}{4R} + \frac{2R^2}{s}\right) &= \frac{x_P}{2R} - \frac{2R^2 x_P}{s^3} = R\,\frac{x_P}{s}\left(\frac{s}{2R^2} - \frac{2R}{s^2}\right) = R\sin\beta\,f(x_P) \quad &\text{(chain rule on $s$; factor out $R\sin\beta$)} \\
> \frac{dV_0}{dt} &= mgR\sin\beta\,f\,\dot x_P = -mgR\sin\beta\,\dot\phi \quad &\text{(chain rule; rolling)} \\
> \frac{d}{dt}\left(\frac34\,mR^2\dot\phi^2\right) &= \frac32\,mR^2\dot\phi\ddot\phi = \left(Q + mgR\sin\beta\right)\dot\phi = Q\dot\phi - \frac{dV_0}{dt} \quad &\text{(chain rule; equation of motion times the rate of $\phi$)}
> \end{aligned}$$
>
> $$\boxed{\frac{dT_0}{dt} = Q\dot\phi - \frac{dV_0}{dt}}$$
>
> **Units:** W in every term
> **Meaning:** the Newton-Euler equation gives exactly the power balance used in part (e): the reactions do no work.

**Limiting cases and consistency:**

* **No torque.** With $Q$ zero the disk released at the vertex stays there: the equation of motion has zero right-hand side at $x_P$ zero, and the first-order equation gives no motion. Near the vertex the slope sine is about $x_P/(2R)$ and $\phi$ about minus $x_P/(2R)$, so the equation of motion becomes three halves of $R$ times the second rate of $\phi$ equal to minus $g$ times $\phi$: small oscillations with the squared angular frequency $2g/(3R)$, the value of a disk rolling in a circular track of radius $2R$ (centre path of radius $R$).
* **Insufficient torque.** The ratio of the table grows continuously from zero at the vertex to 0.6695 at the rim. For $Q$ between zero and $Q_c$ it therefore equals $Q/(mgR)$ at some point short of the rim, where the right-hand side of part (e) vanishes: the disk stops there and rolls back.
* **Edge of the cavity (extension).** The statement keeps the disk on the parabola; beyond the rim the disk would pivot about the corner, turning a further 60 degrees while $G$ rises from $3.5R$ to $4R$. If it kept rolling round the corner without losing contact, the energy condition along that pivot raises the threshold slightly, to about $0.678\,mgR$ (largest ratio of the potential rise to the rotation, reached with the line from the corner to $G$ at about 43 degrees from the vertical).
* **Dimensions.** Every term of the energy equation is an energy; $Q_c$ is a multiple of $mgR$.

> [!example] Interactive simulator
> sim: {"archetype": "rb-rolling-contact", "title": "Disk rolling in the parabolic cavity under the torque Q (RB-40)", "intro": "Sample values: m = 1 kg, R = 1 m, g = 9.81 m/s² and Q = 8 N m, above the threshold Q_c ≈ 0.670 mgR of part (f). The default is the initial state: x_P = 0, φ = 0, at rest at the vertex. The archetype has no parabola: the drawn track is the osculating circle of the cavity at its vertex, of radius 2R (centre at the origin of the view, 2R above the vertex O), exact at the vertex and close to the parabola near it, so the slider stops well before the rims. The point labelled C is the centre G and K the contact point P; the blue mark is −i_b (the archetype starts its mark on the other side). The readouts evaluate the formulas of the solution, on the true parabola, at the abscissa x_P of the drawn contact point K. A positive Q turns the disk counterclockwise and drives it to the left, x_P < 0; on the other side the rate is shown as zero.", "params": {"surface": "inner", "shape": "disk", "R": 2.0, "r": 1.0, "e": 0, "sdot": 0, "extent": 2.4, "Rd": 1.0, "m": 1.0, "g": 9.81, "Q": 8.0}, "defaults": {"s": 180}, "sliders": {"s": {"label": "Angle of K on the osculating circle, + 180° (as θ)", "min": 110, "max": 250}}, "readouts": [{"label": "x_P, abscissa of the drawn contact point", "expr": "xK", "unit": "m", "digits": 3}, {"label": "(d) φ(x_P) = −x_P s/(4R²) − ln((x_P + s)/(2R)) + arctan(x_P/(2R))", "expr": "deg(-xK*sqrt(4*Rd^2 + xK^2)/(4*Rd^2) - log((xK + sqrt(4*Rd^2 + xK^2))/(2*Rd)) + atan(xK/(2*Rd)))", "unit": "deg", "digits": 2}, {"label": "(a) Slope of e_t, arctan(x_P/(2R))", "expr": "deg(atan(xK/(2*Rd)))", "unit": "deg", "digits": 2}, {"label": "(b) x_G = x_P − R x_P / s", "expr": "xK - Rd*xK/sqrt(4*Rd^2 + xK^2)", "unit": "m", "digits": 4}, {"label": "(b) y_G = x_P²/(4R) + 2R²/s", "expr": "xK^2/(4*Rd) + 2*Rd^2/sqrt(4*Rd^2 + xK^2)", "unit": "m", "digits": 4}, {"label": "(e) ẋ_P from the first-order equation (from rest at the vertex)", "expr": "(-sqrt(max(0, (4*(Q*(-xK*sqrt(4*Rd^2 + xK^2)/(4*Rd^2) - log((xK + sqrt(4*Rd^2 + xK^2))/(2*Rd)) + atan(xK/(2*Rd))) - m*g*(xK^2/(4*Rd) + 2*Rd^2/sqrt(4*Rd^2 + xK^2) - Rd))/(3*m*Rd^2*(sqrt(4*Rd^2 + xK^2)/(2*Rd^2) - 2*Rd/(4*Rd^2 + xK^2))^2)))))", "unit": "m/s", "digits": 4}, {"label": "(b) φ̇ = −(s/(2R²) − 2R/s²) ẋ_P", "expr": "(-(sqrt(4*Rd^2 + xK^2)/(2*Rd^2) - 2*Rd/(4*Rd^2 + xK^2))*(-sqrt(max(0, (4*(Q*(-xK*sqrt(4*Rd^2 + xK^2)/(4*Rd^2) - log((xK + sqrt(4*Rd^2 + xK^2))/(2*Rd)) + atan(xK/(2*Rd))) - m*g*(xK^2/(4*Rd) + 2*Rd^2/sqrt(4*Rd^2 + xK^2) - Rd))/(3*m*Rd^2*(sqrt(4*Rd^2 + xK^2)/(2*Rd^2) - 2*Rd/(4*Rd^2 + xK^2))^2))))))", "unit": "rad/s", "digits": 4}, {"label": "T0 = (3/4) m R² φ̇²", "expr": "0.75*m*Rd^2*(-(sqrt(4*Rd^2 + xK^2)/(2*Rd^2) - 2*Rd/(4*Rd^2 + xK^2))*(-sqrt(max(0, (4*(Q*(-xK*sqrt(4*Rd^2 + xK^2)/(4*Rd^2) - log((xK + sqrt(4*Rd^2 + xK^2))/(2*Rd)) + atan(xK/(2*Rd))) - m*g*(xK^2/(4*Rd) + 2*Rd^2/sqrt(4*Rd^2 + xK^2) - Rd))/(3*m*Rd^2*(sqrt(4*Rd^2 + xK^2)/(2*Rd^2) - 2*Rd/(4*Rd^2 + xK^2))^2))))))^2", "unit": "J", "digits": 4}, {"label": "V0 = m g (x_P²/(4R) + 2R²/s)", "expr": "m*g*(xK^2/(4*Rd) + 2*Rd^2/sqrt(4*Rd^2 + xK^2))", "unit": "J", "digits": 4}, {"label": "(c) φ̈ = (Q + m g R x_P/s) / ((3/2) m R²)", "expr": "((Q + m*g*Rd*xK/sqrt(4*Rd^2 + xK^2))/(1.5*m*Rd^2))", "unit": "rad/s²", "digits": 4}, {"label": "(c) Friction T_f = m g sin β − m R φ̈", "expr": "m*g*xK/sqrt(4*Rd^2 + xK^2) - m*Rd*((Q + m*g*Rd*xK/sqrt(4*Rd^2 + xK^2))/(1.5*m*Rd^2))", "unit": "N", "digits": 4}, {"label": "(c) Normal N = m g cos β − m R φ̇ β̇", "expr": "m*g*2*Rd/sqrt(4*Rd^2 + xK^2) - m*Rd*(-(sqrt(4*Rd^2 + xK^2)/(2*Rd^2) - 2*Rd/(4*Rd^2 + xK^2))*(-sqrt(max(0, (4*(Q*(-xK*sqrt(4*Rd^2 + xK^2)/(4*Rd^2) - log((xK + sqrt(4*Rd^2 + xK^2))/(2*Rd)) + atan(xK/(2*Rd))) - m*g*(xK^2/(4*Rd) + 2*Rd^2/sqrt(4*Rd^2 + xK^2) - Rd))/(3*m*Rd^2*(sqrt(4*Rd^2 + xK^2)/(2*Rd^2) - 2*Rd/(4*Rd^2 + xK^2))^2))))))*(2*Rd*(-sqrt(max(0, (4*(Q*(-xK*sqrt(4*Rd^2 + xK^2)/(4*Rd^2) - log((xK + sqrt(4*Rd^2 + xK^2))/(2*Rd)) + atan(xK/(2*Rd))) - m*g*(xK^2/(4*Rd) + 2*Rd^2/sqrt(4*Rd^2 + xK^2) - Rd))/(3*m*Rd^2*(sqrt(4*Rd^2 + xK^2)/(2*Rd^2) - 2*Rd/(4*Rd^2 + xK^2))^2)))))/(4*Rd^2 + xK^2))", "unit": "N", "digits": 4}, {"label": "(f) Q_c = 5mgR / (2(2√3 + ln(2 + √3) − π/3))", "expr": "(5*m*g*Rd/(2*(2*sqrt(3) + log(2 + sqrt(3)) - pi/3)))", "unit": "N m", "digits": 4}, {"label": "Q / Q_c (out of the cavity if larger than 1)", "expr": "Q/(5*m*g*Rd/(2*(2*sqrt(3) + log(2 + sqrt(3)) - pi/3)))", "unit": "", "digits": 3}, {"label": "Q = 0: small oscillations √(2g/(3R))", "expr": "sqrt(2*g/(3*Rd))", "unit": "rad/s", "digits": 4}]}

---

