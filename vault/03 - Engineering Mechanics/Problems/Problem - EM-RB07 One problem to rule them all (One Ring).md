---
type: problem
subject: Engineering Mechanics
unit: 7
id: rb-07
title: "Problem RB-07: One problem to rule them all (One Ring)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-07: One problem to rule them all (One Ring)"
heading_solution: "Problem RB-07: One problem to rule them all (One Ring)"
tags: [engineering-mechanics, problem, topic-7]
---
# Problem RB-07: One problem to rule them all (One Ring)

## Statement

We want to analyze the motion of the ring with respect to an inertial reference frame $S_0 : \{O; B_0\}$ (with unit vectors $\boldsymbol{i}$, $\boldsymbol{j}$ and $\boldsymbol{k}$) as shown in the figure. We are going to consider the ring as a rigid body, with a body-fixed reference frame $S_B : \{G; B_B\}$ (with unit vectors $\boldsymbol{i}_B$, $\boldsymbol{j}_B$ and $\boldsymbol{k}_B$) attached to it. In the instant considered,

* the ring is rolling without slipping.
* the centre of mass $G$ and the axes $Gx_B$ and $Gz_B$ are contained in the plane $Oxz$
* the angle between the axis $Ox$ and $Gx_B$ is $45^\circ$
* the contact point of the ring with the plane $Oxy$ is $C$. The coordinates of $C$ in the body-fixed reference frame are $R(-1, 0, -19)/20$.
* the velocity of $G$ is $\boldsymbol{v}_G = \Omega R \left(-\boldsymbol{i} + \frac{\sqrt{5}}{2}\boldsymbol{j} - \frac{9}{10}\boldsymbol{k}\right)$
* the angular velocity fulfills the condition $\boldsymbol{\omega} \cdot \boldsymbol{i}_B = \boldsymbol{\omega} \cdot \boldsymbol{k}_B$

The mass of the ring is $M$ and the inertia tensor with respect to the reference frame $S_B$ is approximately given by

$$ \overline{\overline{I}}_G = MR^2 \begin{bmatrix} B & 0 & 0 \\ 0 & D & 0 \\ 0 & 0 & D \end{bmatrix} $$

where $B$, and $D$ are considered as constants.

* **(a)** Compute the instantaneous axis of rotation
* **(b)** Compute the kinetic energy of the ring and the angular momentum of the ring with respect to $G$ as seen from $S_0$
* **(c)** Assume Mordor is located at the origin and attracts the ring with a force. The force applied at each differential mass is proportional to the differential mass and the distance, with proportionality constant being $\beta$. Compute the force and the moment with respect to $G$ due to the presence of Mordor.
* **(d)** If we know that $B = 2D$ and the moment of inertia with respect to $G$ is $I_G = MR^2$, solve for $B$ and $D$.

*...One Ring to rule them all*

![[attachments/EM/T7-RB07-figure.png]]
*Figure: Ring with the inertial frame $S_0$ (axes $x$, $y$, $z$) and the body frame $S_B$ (axes $x_B$, $y_B$, $z_B$, centre $G$), with the contact point $C$, shown in an oblique view and in front, side and top views. Source: Problems.pdf, p. 41.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** the ring, one rigid body of mass $M$ and radius $R$, rolling without slipping on the plane $Oxy$; parts (a) and (b) are a snapshot, part (c) adds the attraction of Mordor, part (d) the values of the inertia constants.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$, basis $\{\mathbf i, \mathbf j, \mathbf k\}$, with $\mathbf k$ normal to the ground plane $Oxy$ and pointing up (read from the figure).
* **Body frame:** $S_B\{G; \mathcal B_B\}$ at the centre of the ring, basis $\{\mathbf i_B, \mathbf j_B, \mathbf k_B\}$. Read from the side views of the figure: the ring lies in the plane $Gy_Bz_B$, and $\mathbf i_B$ is the axis of the ring (normal to its plane). At this instant $Gx_B$ and $Gz_B$ are in the plane $Oxz$, $\mathbf i_B$ leans up and towards positive $x$, $\mathbf k_B$ up and towards negative $x$, and $\mathbf j_B$ is parallel to $\mathbf j$.
* **Degrees of freedom:** a free rigid body has six. Keeping a point of the ring on the plane removes one; rolling without slipping adds the two conditions of zero tangential velocity at the contact point, which restrict velocities only (they are not integrable). At an instant, the condition of rolling makes the velocity of the body point $C$ in contact zero.
* **Basis of work:** $\mathcal B_B$, where the inertia tensor and the coordinates of $C$ are given; the results are also written in $\mathcal B_0$ where it helps.

| Datum | Value | SI unit |
| :--- | :--- | :--- |
| Mass, radius of the ring | $M$, $R$ | kg, m |
| Angle from $Ox$ to $Gx_B$ | $45^\circ$, with $Gx_B$, $Gz_B$ and $G$ in the plane $Oxz$ | rad |
| Contact point $C$ in $S_B$ | $\mathbf r_G^C = \tfrac{R}{20}(-1, 0, -19)_B$, on the plane $Oxy$ | m |
| Velocity of $G$ | $\mathbf v_0^G = \Omega R\,(-\mathbf i + \tfrac{\sqrt5}{2}\,\mathbf j - \tfrac{9}{10}\,\mathbf k)$ | m/s |
| Condition on the angular velocity | $\boldsymbol\omega_{B0}\cdot\mathbf i_B = \boldsymbol\omega_{B0}\cdot\mathbf k_B$ | rad/s |
| Inertia tensor about $G$ | $MR^2\,\mathrm{diag}(B, D, D)$ in $\mathcal B_B$ | kg m$^2$ |
| Attraction of Mordor | force on each mass element proportional to $dm$ and to its distance from $O$, constant $\beta$ | N/(kg m) |

* **Unknowns:** the three components of $\boldsymbol\omega_{B0}$ and the instantaneous axis (a); $T_0$ and $\mathbf H_{G,0}$ (b); the force and moment about $G$ of the attraction (c); the constants $B$ and $D$ (d).
* **Count of equations:** the zero velocity of $C$ gives three scalar equations, one of which contains no angular velocity (a check of the data); the condition of the statement closes the system.

### Change of Basis, Position Vectors and Constraint Kinematics

#### The body basis: one rotation about j

![[attachments/EM-SOL/rb07-rotation.svg]]

> [!derivation] Body basis: rotation about j by 45 degrees
> **Law:** simple rotation about the second axis, positive by the right-hand rule about the axis that points out of the paper
> **Source:** Notes.pdf, Eq. 1.19; Notes.pdf, Eq. 1.15; [Lecture 7, Slide 12]
>
> View of the plane $Oxz$ with $\mathbf i$ to the right and $\mathbf k$ up. The vector out of the paper is then right times up, $\mathbf i\times\mathbf k = -\mathbf j$, so $\mathbf j$ points into the paper (⊗). The figure turns $Gx_B$ counterclockwise by 45 degrees from $Ox$: a positive rotation about the axis out of the paper, $-\mathbf j$.
>
> $$\begin{aligned}
> \mathbf i_B &= \cos 45^\circ\,\mathbf i + \sin 45^\circ\,\mathbf k \quad &\text{(right triangle with hypotenuse 1: adjacent leg along $\mathbf i$, opposite leg along $\mathbf k$)} \\
> \mathbf k_B &= -\sin 45^\circ\,\mathbf i + \cos 45^\circ\,\mathbf k \quad &\text{($\mathbf k$ turned counterclockwise about the axis out of the paper leans to negative $\mathbf i$)} \\
> \mathbf j_B &= \mathbf j \quad &\text{(the rotation axis does not move)} \\
> [{}_0R_B] &= \frac{1}{\sqrt2}\begin{bmatrix} 1 & 0 & -1 \cr 0 & \sqrt2 & 0 \cr 1 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k_B$ in $\mathcal B_0$)} \\
> \det[{}_0R_B] &= 1\cdot\left(\tfrac{1}{\sqrt2}\cdot\tfrac{1}{\sqrt2} - \left(-\tfrac{1}{\sqrt2}\right)\tfrac{1}{\sqrt2}\right) = 1 \quad &\text{(expand along the second row)} \\
> [{}_0R_B][{}_0R_B]^T &= \frac12\begin{bmatrix} 1 + 1 & 0 & 1 - 1 \cr 0 & 2 & 0 \cr 1 - 1 & 0 & 1 + 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf j_B\times\mathbf k_B &= \mathbf j\times\frac{-\mathbf i + \mathbf k}{\sqrt2} = \frac{\mathbf k + \mathbf i}{\sqrt2} = \mathbf i_B \quad &\text{(right-handed check: $\mathbf j\times\mathbf i = -\mathbf k$, $\mathbf j\times\mathbf k = \mathbf i$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \frac{\mathbf i + \mathbf k}{\sqrt2}, \qquad \mathbf j_B = \mathbf j, \qquad \mathbf k_B = \frac{-\mathbf i + \mathbf k}{\sqrt2}}$$
>
> **Units:** dimensionless
> **Meaning:** the ring is tilted by 45 degrees: its axis $\mathbf i_B$ and its diameter $\mathbf k_B$ make 45 degrees with the ground; the diameter $\mathbf j_B$ stays horizontal.

#### Position of the contact point and height of G

![[attachments/EM-SOL/rb07-contact-section.svg]]

> [!derivation] Contact point in the fixed basis and position of G
> **Law:** components of a vector in another basis; the contact point lies on the plane z = 0
> **Source:** Notes.pdf, Eq. 1.12; Problems.pdf, p. 41
>
> $$\begin{aligned}
> [\mathbf r_G^C]_0 &= [{}_0R_B]\,[\mathbf r_G^C]_B = \frac{1}{\sqrt2}\begin{bmatrix} 1 & 0 & -1 \cr 0 & \sqrt2 & 0 \cr 1 & 0 & 1 \end{bmatrix}\frac{R}{20}\begin{bmatrix} -1 \cr 0 \cr -19 \end{bmatrix} \quad &\text{(change of basis of the datum)} \\
> &= \frac{R}{20\sqrt2}\begin{bmatrix} -1 + 19 \cr 0 \cr -1 - 19 \end{bmatrix} = \frac{R}{20\sqrt2}\begin{bmatrix} 18 \cr 0 \cr -20 \end{bmatrix} \quad &\text{(row by column products)} \\
> &= \begin{bmatrix} \tfrac{9\sqrt2}{20}R \cr 0 \cr -\tfrac{\sqrt2}{2}R \end{bmatrix} \quad &\text{(simplify)} \\
> z_C &= z_G - \frac{\sqrt2}{2}R = 0 \quad &\text{(C on the ground plane)} \\
> z_G &= \frac{\sqrt2}{2}R, \qquad y_G = 0 \quad &\text{(solve; $G$ is in the plane $Oxz$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_G^C = \frac{9\sqrt2}{20}R\,\mathbf i - \frac{\sqrt2}{2}R\,\mathbf k, \qquad \mathbf r_0^G = x_G\,\mathbf i + \frac{\sqrt2}{2}R\,\mathbf k}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** the centre of the tilted ring is at the height $R/\sqrt2$, and the contact point lies slightly to the side of the ring (the component $-R/20$ along the axis $\mathbf i_B$ is the half width of the band). The abscissa $x_G$ is not given by the statement and stays as a symbol.

#### Rolling condition and angular velocity

> [!derivation] Velocity of G in the body basis
> **Law:** components of a vector in another basis, with the inverse matrix equal to the transpose
> **Source:** Notes.pdf, Eq. 1.12; Notes.pdf, Eq. 1.14
>
> $$\begin{aligned}
> [\mathbf v_0^G]_B &= [{}_0R_B]^T[\mathbf v_0^G]_0 = \frac{1}{\sqrt2}\begin{bmatrix} 1 & 0 & 1 \cr 0 & \sqrt2 & 0 \cr -1 & 0 & 1 \end{bmatrix}\Omega R\begin{bmatrix} -1 \cr \tfrac{\sqrt5}{2} \cr -\tfrac{9}{10} \end{bmatrix} \quad &\text{(transpose of the matrix; data)} \\
> &= \frac{\Omega R}{\sqrt2}\begin{bmatrix} -1 - \tfrac{9}{10} \cr \tfrac{\sqrt{10}}{2} \cr 1 - \tfrac{9}{10} \end{bmatrix} \quad &\text{(row by column products)} \\
> &= \Omega R\begin{bmatrix} -\tfrac{19\sqrt2}{20} \cr \tfrac{\sqrt5}{2} \cr \tfrac{\sqrt2}{20} \end{bmatrix} \quad &\text{(rationalize: one over root two is root two over two)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G = \Omega R\left(-\frac{19\sqrt2}{20}\,\mathbf i_B + \frac{\sqrt5}{2}\,\mathbf j_B + \frac{\sqrt2}{20}\,\mathbf k_B\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the centre moves against the axis of the ring and along the horizontal diameter $\mathbf j_B$, with a small component along $\mathbf k_B$.

> [!derivation] Consistency of the data with rolling
> **Law:** equal projections of the velocities of two body points on the segment that joins them; zero velocity of the contact point
> **Source:** Notes.pdf, Eq. 9.7; Notes.pdf, Eq. 9.3
>
> $$\begin{aligned}
> \mathbf v_0^C\cdot\mathbf r_G^C &= \mathbf v_0^G\cdot\mathbf r_G^C \quad &\text{(Eq. 9.7)} \\
> 0 &= \mathbf v_0^G\cdot\mathbf r_G^C \quad &\text{(rolling without slipping: the body point in contact is at rest)} \\
> \mathbf v_0^G\cdot\mathbf r_G^C &= \frac{\Omega R^2}{20}\left[\left(-\tfrac{19\sqrt2}{20}\right)(-1) + \tfrac{\sqrt5}{2}\cdot 0 + \tfrac{\sqrt2}{20}\,(-19)\right] \quad &\text{(components in $\mathcal B_B$)} \\
> &= \frac{\Omega R^2}{20}\left(\tfrac{19\sqrt2}{20} - \tfrac{19\sqrt2}{20}\right) = 0 \quad &\text{(the two terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G\cdot\mathbf r_G^C = 0 \ \text{(the data are compatible with rolling)}}$$
>
> **Units:** $[\mathrm{L^2\,T^{-1}}]$
> **Meaning:** the velocity of the centre is perpendicular to the segment from the centre to the contact point, as it must be when the contact point is at rest.

> [!derivation] Angular velocity from the rolling condition
> **Law:** velocity field from $G$ to the contact point $C$, with zero velocity at $C$; vector product by its determinant
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 1.31; [Lecture 7, Slide 6]
>
> The condition of the statement lets the angular velocity be written as $\boldsymbol\omega_{B0} = p\,\mathbf i_B + q\,\mathbf j_B + p\,\mathbf k_B$.
>
> $$\begin{aligned}
> \mathbf 0 &= \mathbf v_0^G + \boldsymbol\omega_{B0}\times\mathbf r_G^C \quad &\text{(velocity field from $G$ to $C$; rolling)} \\
> \boldsymbol\omega_{B0}\times\mathbf r_G^C &= \frac{R}{20}\begin{vmatrix} \mathbf i_B & \mathbf j_B & \mathbf k_B \cr p & q & p \cr -1 & 0 & -19 \end{vmatrix} \quad &\text{(determinant form)} \\
> &= \frac{R}{20}\left[\mathbf i_B\,(-19q - 0) - \mathbf j_B\,(-19p + p) + \mathbf k_B\,(0 + q)\right] \quad &\text{(expand along the first row)} \\
> &= \frac{R}{20}\left(-19q\,\mathbf i_B + 18p\,\mathbf j_B + q\,\mathbf k_B\right) \quad &\text{(carry out the products)} \\
> -\frac{19\sqrt2}{20}\,\Omega R - \frac{19}{20}\,qR &= 0 \quad &\text{($\mathbf i_B$ component)} \\
> q &= -\sqrt2\,\Omega \quad &\text{(solve)} \\
> \frac{\sqrt5}{2}\,\Omega R + \frac{18}{20}\,pR &= 0 \quad &\text{($\mathbf j_B$ component)} \\
> p &= -\frac{10\sqrt5}{18}\,\Omega = -\frac{5\sqrt5}{9}\,\Omega \quad &\text{(solve)} \\
> \frac{\sqrt2}{20}\,\Omega R + \frac{1}{20}\,qR &= 0 \quad &\text{($\mathbf k_B$ component: satisfied by the same $q$, the check of the previous box)} \\
> \omega_{B0}^2 &= 2\cdot\frac{125}{81}\,\Omega^2 + 2\,\Omega^2 = \frac{412}{81}\,\Omega^2 \quad &\text{(squared modulus)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{B0} = -\Omega\left(\frac{5\sqrt5}{9}\,\mathbf i_B + \sqrt2\,\mathbf j_B + \frac{5\sqrt5}{9}\,\mathbf k_B\right), \qquad \omega_{B0} = \frac{2\sqrt{103}}{9}\,\Omega \approx 2.255\,\Omega}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}] = [\mathrm{T^{-1}}][\mathrm L]$, so $p$ and $q$ are in $[\mathrm{T^{-1}}]$
> **Meaning:** the component along the axis $\mathbf i_B$ is the spin of the ring as it rolls; the components along the diameters $\mathbf j_B$ and $\mathbf k_B$ describe how its plane turns and tilts.

> [!derivation] Angular velocity in the fixed basis
> **Law:** components of a vector in another basis
> **Source:** Notes.pdf, Eq. 1.12
>
> $$\begin{aligned}
> [\boldsymbol\omega_{B0}]_0 &= [{}_0R_B][\boldsymbol\omega_{B0}]_B = \frac{1}{\sqrt2}\begin{bmatrix} 1 & 0 & -1 \cr 0 & \sqrt2 & 0 \cr 1 & 0 & 1 \end{bmatrix}\begin{bmatrix} p \cr q \cr p \end{bmatrix} \quad &\text{(change of basis)} \\
> &= \begin{bmatrix} (p - p)/\sqrt2 \cr q \cr (p + p)/\sqrt2 \end{bmatrix} = \begin{bmatrix} 0 \cr q \cr \sqrt2\,p \end{bmatrix} \quad &\text{(row by column products)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{B0} = -\Omega\left(\sqrt2\,\mathbf j + \frac{5\sqrt{10}}{9}\,\mathbf k\right)}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** the equal components along $\mathbf i_B$ and $\mathbf k_B$ cancel along $\mathbf i$: the angular velocity has no component along $Ox$ and lies in the vertical plane through $\mathbf j$ and $\mathbf k$.

#### Instantaneous axis of rotation

> [!derivation] Instantaneous axis of rotation
> **Law:** a body point of zero velocity lies on the instantaneous axis; the slip velocity is zero when one body point is at rest
> **Source:** Notes.pdf, Eq. 9.5; Notes.pdf, Eq. 9.8; Notes.pdf, Eq. 9.11; [Lecture 7, Slide 9]
>
> $$\begin{aligned}
> \mathbf v_0^C &= \mathbf 0 \quad &\text{(rolling without slipping)} \\
> v_{0\parallel} &= \mathbf v_0^C\cdot\mathbf e_\omega = 0 \quad &\text{(slip speed, the same for all body points, Eq. 9.5)} \\
> \mathbf v_0^G\cdot\boldsymbol\omega_{B0} &= \Omega R\cdot\Omega\left[\tfrac{19\sqrt2}{20}\cdot\tfrac{5\sqrt5}{9} - \tfrac{\sqrt5}{2}\sqrt2 - \tfrac{\sqrt2}{20}\cdot\tfrac{5\sqrt5}{9}\right] \quad &\text{(check with $G$, components in $\mathcal B_B$)} \\
> &= \Omega^2R\sqrt{10}\left[\tfrac{95 - 5}{180} - \tfrac12\right] = 0 \quad &\text{(common factor $\sqrt{10}$; $90/180$ is one half)} \\
> \mathbf r_0^C &= \mathbf r_0^G + \mathbf r_G^C = \left(x_G + \tfrac{9\sqrt2}{20}R\right)\mathbf i \quad &\text{(position of $C$ from the box of the contact point)}
> \end{aligned}$$
>
> $$\boxed{\text{axis: } \mathbf r_0^P = \left(x_G + \tfrac{9\sqrt2}{20}R\right)\mathbf i + \lambda\left(\sqrt2\,\mathbf j + \tfrac{5\sqrt{10}}{9}\,\mathbf k\right)}$$
>
> **Units:** $[\mathrm L]$; the parameter $\lambda$ is a length
> **Meaning:** the ring turns, at this instant, about the line through the contact point parallel to the angular velocity. The motion is a pure rotation: every body point moves perpendicular to that line.

### Center of Mass and Inertia Tensor

The centre of mass is the centre $G$ of the ring (the planes $Gx_By_B$, $Gx_Bz_B$ and $Gy_Bz_B$ are planes of symmetry of the band). The statement gives the inertia tensor about $G$ in $\mathcal B_B$ with two constants; part (d) fixes them. The relation used is the sum of the three moments of inertia; a thin circular wire is then used as an independent check.

> [!derivation] Part (d): the constants B and D
> **Law:** the polar moment of inertia about a point is half the sum of the moments about three orthogonal axes through it
> **Source:** Notes.pdf, Eq. 10.13; Notes.pdf, Eq. 10.38; [Lecture 8, Slide 10]
>
> $$\begin{aligned}
> 2\,I_G &= I_{x_B} + I_{y_B} + I_{z_B} \quad &\text{(Eq. 10.13 at the point $G$)} \\
> 2\,MR^2 &= MR^2\,(B + D + D) \quad &\text{(datum and diagonal of the tensor)} \\
> B + 2D &= 2 \quad &\text{(divide by $MR^2$)} \\
> 2D + 2D &= 2 \quad &\text{(datum: $B$ is twice $D$)} \\
> D &= \frac12, \qquad B = 1 \quad &\text{(solve)}
> \end{aligned}$$
>
> $$\boxed{B = 1, \qquad D = \frac12, \qquad \bar{\bar I}_G = MR^2\,\mathrm{diag}\left(1, \tfrac12, \tfrac12\right)_{BB}}$$
>
> **Units:** $B$ and $D$ are pure numbers; the tensor is in kg m$^2$
> **Meaning:** the moment about the axis of the ring is twice the moment about a diameter, as for any flat body (the moment about the normal axis is the sum of the two in-plane ones).

> [!derivation] Check: moments of inertia of a thin circular ring by integration
> **Law:** definition of the moment of inertia about an axis; mass element of a homogeneous wire
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Sec. 10.5; [Lecture 8, Slide 10]
>
> Model the ring as a wire of radius $R$ in the plane $Gy_Bz_B$, with the point at angle $\phi$ at $y_B = R\cos\phi$ and $z_B = R\sin\phi$.
>
> $$\begin{aligned}
> dm &= \frac{M}{2\pi R}\,R\,d\phi = \frac{M}{2\pi}\,d\phi \quad &\text{(linear density times the arc length $R\,d\phi$)} \\
> I_{x_B} &= \int_0^{2\pi}\left(y_B^2 + z_B^2\right)dm = \int_0^{2\pi} R^2\,\frac{M}{2\pi}\,d\phi \quad &\text{(distance to the axis $\mathbf i_B$ is $R$; $x_B = 0$)} \\
> &= \frac{MR^2}{2\pi}\,\big[\phi\big]_0^{2\pi} = \frac{MR^2}{2\pi}\,(2\pi - 0) = MR^2 \quad &\text{(Barrow with both limits)} \\
> I_{y_B} &= \int_0^{2\pi}\left(x_B^2 + z_B^2\right)dm = \frac{MR^2}{2\pi}\int_0^{2\pi}\sin^2\phi\,d\phi \quad &\text{(distance to the axis $\mathbf j_B$: $z_B$ only)} \\
> &= \frac{MR^2}{2\pi}\int_0^{2\pi}\frac{1 - \cos 2\phi}{2}\,d\phi \quad &\text{(double-angle identity)} \\
> &= \frac{MR^2}{2\pi}\left[\frac{\phi}{2} - \frac{\sin 2\phi}{4}\right]_0^{2\pi} = \frac{MR^2}{2\pi}\left(\pi - 0 - 0 + 0\right) = \frac{MR^2}{2} \quad &\text{(antiderivative; Barrow with both limits)} \\
> I_{z_B} &= I_{y_B} = \frac{MR^2}{2} \quad &\text{(same steps with $\cos^2\phi$, whose integral over a period is also $\pi$)}
> \end{aligned}$$
>
> $$\boxed{I_{x_B} = MR^2, \qquad I_{y_B} = I_{z_B} = \frac{MR^2}{2}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the thin-wire model gives exactly the values of part (d), and its polar moment, half of the sum, is $MR^2$, the datum of the statement. The products of inertia vanish because the three coordinate planes are planes of symmetry.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Linear momentum and angular momentum about G
> **Law:** linear momentum from the velocity of $G$; angular momentum about $G$ from the inertia tensor
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.19; [Lecture 9, Slide 5]
>
> $$\begin{aligned}
> \mathbf p_0 &= M\,\mathbf v_0^G \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{G,0} &= \bar{\bar I}_G\cdot\boldsymbol\omega_{B0} \quad &\text{(Eq. 11.12 with $A$ at $G$; equal in $S_0$ and $S_G$, Eq. 11.19)} \\
> [\mathbf H_{G,0}]_B &= MR^2\begin{bmatrix} B & 0 & 0 \cr 0 & D & 0 \cr 0 & 0 & D \end{bmatrix}\begin{bmatrix} p \cr q \cr p \end{bmatrix} = MR^2\begin{bmatrix} Bp \cr Dq \cr Dp \end{bmatrix} \quad &\text{(row by column products)} \\
> &= -MR^2\Omega\begin{bmatrix} \tfrac{5\sqrt5}{9}B \cr \sqrt2\,D \cr \tfrac{5\sqrt5}{9}D \end{bmatrix} \quad &\text{(values of $p$ and $q$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G,0} = -M\Omega R^2\left(\frac{5\sqrt5}{9}\,B\,\mathbf i_B + \sqrt2\,D\,\mathbf j_B + \frac{5\sqrt5}{9}\,D\,\mathbf k_B\right)}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-1}}]$
> **Meaning:** with $B$ different from $D$ the angular momentum is not parallel to the angular velocity: the spin about the axis of the ring is weighted by the larger moment $B$.

> [!derivation] Kinetic energy by Koenig's decomposition
> **Law:** kinetic energy of a rigid body: translation of $G$ plus rotation about $G$
> **Source:** Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 11.37; [Lecture 9, Slide 10]
>
> $$\begin{aligned}
> T_0 &= \frac12\,M\left(v_0^G\right)^2 + \frac12\,\boldsymbol\omega_{B0}\cdot\bar{\bar I}_G\cdot\boldsymbol\omega_{B0} \quad &\text{(Eq. 11.31)} \\
> \left(v_0^G\right)^2 &= \Omega^2R^2\left(1 + \tfrac54 + \tfrac{81}{100}\right) = \frac{306}{100}\,\Omega^2R^2 = \frac{153}{50}\,\Omega^2R^2 \quad &\text{(sum of the squared components in $\mathcal B_0$)} \\
> \boldsymbol\omega_{B0}\cdot\bar{\bar I}_G\cdot\boldsymbol\omega_{B0} &= MR^2\left(Bp^2 + Dq^2 + Dp^2\right) \quad &\text{(scalar product of $\boldsymbol\omega_{B0}$ with the previous box)} \\
> &= MR^2\Omega^2\left(\frac{125}{81}B + 2D + \frac{125}{81}D\right) = \frac{MR^2\Omega^2}{81}\left(125B + 287D\right) \quad &\text{(squares of $p$ and $q$; common denominator 81)} \\
> T_0 &= \frac{153}{100}\,M\Omega^2R^2 + \frac{125B + 287D}{162}\,M\Omega^2R^2 \quad &\text{(add both halves)}
> \end{aligned}$$
>
> $$\boxed{T_0 = M\Omega^2R^2\left(\frac{153}{100} + \frac{125B + 287D}{162}\right) = \frac{M\Omega^2R^2}{8100}\left(12393 + 6250B + 14350D\right)}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-2}}]$ (J)
> **Meaning:** with the values of part (d), one and one half, the energy is $\tfrac{4303}{1350}\,M\Omega^2R^2 \approx 3.187\,M\Omega^2R^2$: a little less than half of it is translation of the centre and the rest is rotation.

### Free-Body Diagram and Equations of Motion

Only the attraction of Mordor is asked for (part (c)); the weight and the contact force at $C$ are not part of the question, and no equation of motion is requested.

![[attachments/EM-SOL/rb07-mordor.svg]]

> [!derivation] Part (c): resultant force of the attraction of Mordor
> **Law:** an attraction towards $O$ proportional to the mass element and to its distance; definition of the centre of mass
> **Source:** Notes.pdf, Eq. 10.7; Notes.pdf, Eq. 12.14; [Lecture 10, Slide 9]
>
> $$\begin{aligned}
> d\mathbf F &= -\beta\,\mathbf r_0^P\,dm \quad &\text{(modulus $\beta\,r_0^P\,dm$, directed from $P$ towards $O$: hence the minus sign)} \\
> \mathbf F_{\mathcal M} &= \int_{\mathcal R} -\beta\,\mathbf r_0^P\,dm = -\beta\int_{\mathcal R}\mathbf r_0^P\,dm \quad &\text{(sum over the ring; $\beta$ is constant)} \\
> &= -\beta M\,\mathbf r_0^G \quad &\text{(first moment of the mass, Eq. 10.7)} \\
> &= -\beta M\left(x_G\,\mathbf i + \frac{\sqrt2}{2}R\,\mathbf k\right) \quad &\text{(position of $G$ found above)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_{\mathcal M} = -\beta M\,\mathbf r_0^G = -\beta M\left(x_G\,\mathbf i + \frac{\sqrt2}{2}R\,\mathbf k\right)}$$
>
> **Units:** $\beta$ in $[\mathrm{T^{-2}}]$ (N per kg per m), so $[\mathrm{T^{-2}}][\mathrm M][\mathrm L] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the distributed attraction acts like a single spring of stiffness $\beta M$ between $O$ and the centre of mass.

> [!derivation] Part (c): moment of the attraction about G
> **Law:** moment of a distributed force about a point; the first moment about the centre of mass vanishes
> **Source:** Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 10.44; [Lecture 10, Slide 12]
>
> $$\begin{aligned}
> \mathbf M_{G,\mathcal M} &= \int_{\mathcal R}\mathbf r_G^P\times d\mathbf F = -\beta\int_{\mathcal R}\mathbf r_G^P\times\mathbf r_0^P\,dm \quad &\text{(Eq. 12.14 summed over the mass elements)} \\
> &= -\beta\int_{\mathcal R}\mathbf r_G^P\times\left(\mathbf r_0^G + \mathbf r_G^P\right)dm \quad &\text{(position of $P$ through $G$)} \\
> &= -\beta\left(\int_{\mathcal R}\mathbf r_G^P\,dm\right)\times\mathbf r_0^G - \beta\int_{\mathcal R}\mathbf r_G^P\times\mathbf r_G^P\,dm \quad &\text{(distribute; $\mathbf r_0^G$ is the same for all elements)} \\
> &= -\beta\,\mathbf 0\times\mathbf r_0^G - \mathbf 0 \quad &\text{(Eq. 10.44; a vector crossed with itself is zero)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_{G,\mathcal M} = \mathbf 0}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-2}}]$ (N m)
> **Meaning:** like uniform gravity, this attraction is equivalent to a single force applied at $G$; it cannot change the angular momentum about the centre of mass.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Instantaneous axis of rotation | through the contact point $C$, at $(x_G + \tfrac{9\sqrt2}{20}R)\,\mathbf i$, parallel to $\boldsymbol\omega_{B0} = -\Omega(\tfrac{5\sqrt5}{9}\mathbf i_B + \sqrt2\,\mathbf j_B + \tfrac{5\sqrt5}{9}\mathbf k_B) = -\Omega(\sqrt2\,\mathbf j + \tfrac{5\sqrt{10}}{9}\mathbf k)$; zero slip |
| (b) Kinetic energy | $T_0 = M\Omega^2R^2[\tfrac{153}{100} + \tfrac{125B + 287D}{162}]$; with part (d), $\tfrac{4303}{1350}M\Omega^2R^2$ |
| (b) Angular momentum about $G$ | $\mathbf H_{G,0} = -M\Omega R^2(\tfrac{5\sqrt5}{9}B\,\mathbf i_B + \sqrt2\,D\,\mathbf j_B + \tfrac{5\sqrt5}{9}D\,\mathbf k_B)$ |
| (c) Force and moment of Mordor | $\mathbf F_{\mathcal M} = -\beta M\,\mathbf r_0^G$, $\mathbf M_{G,\mathcal M} = \mathbf 0$ |
| (d) Inertia constants | $B = 1$, $D = 1/2$ |

**Check against the official key:** the key (Problems.pdf, p. 78) prints only part (c): the force is $\beta M\,\mathbf r_0^G$ and the moment about $G$ is zero. The moment matches. The force matches in modulus and line of action; its sign differs.

> [!warning] Discrepancy with the official solution
> The key writes the force as the integral of $\beta\,\mathbf r_0^P\,dm$, which points away from $O$ for a positive constant. The statement says that Mordor attracts the ring, so each element is pulled towards $O$ and this solution writes the integral of $-\beta\,\mathbf r_0^P\,dm$, which gives $-\beta M\,\mathbf r_0^G$. The two expressions coincide if the constant of the key is read as a signed constant, negative for an attraction. The moment about $G$ is zero with either sign, because the first moment of the mass about $G$ vanishes. The key prints no answer for parts (a), (b) and (d).

**Limiting cases and consistency:**

* **Rolling check.** The velocity of $G$ found from the angular velocity and the contact point, through the velocity field, reproduces the datum in all three components (the $\mathbf k_B$ component was not used to find $q$ and agrees with it).
* **Speed against distance to the axis.** In a pure rotation the speed of $G$ equals the angular speed times the distance from $G$ to the axis. The speed of $G$ is about $1.749\,\Omega R$. The segment from $G$ to $C$ has length about $0.951\,R$ and makes with the angular velocity an angle of cosine about $0.579$, so the distance from $G$ to the axis is about $0.776\,R$; times the angular speed, about $2.255\,\Omega$, it gives $1.749\,\Omega R$ again.
* **Thin ring.** The values of part (d) are those of a thin circular wire, computed by integration in the inertia section.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Rolling ring at the instant of the statement (RB-07)", "intro": "Unit values: R = 1 m, Ω = 1 rad/s, M = 1 kg, β = 1 N/(kg m); B = 1 and D = 1/2 from part (d). G is at the origin and the ring is drawn as a disk in its own plane. The body axes x3, y3, z3 of the simulator are j_B, k_B, i_B (the same cyclic order, still right-handed), so the 3-1-3 angles ψ = 90°, θ = 45°, φ = 0 give the tilt of the statement: the axis i_B and the diameter k_B at 45° to the ground, j_B along j. The precession and nutation rates are set to the angular velocity found, ω = −Ω(√2 j + (5√10/9) k), so at the default angles the view is the solution. Q is the contact point C, and its arrow v is ω × GC, equal to −v_G because C is at rest. The ground plane z = −R√2/2 through C is not drawn; the dashed axis is drawn through G, and the instantaneous axis is parallel to it through C (arrow axis).", "params": {"sequence": "313", "shape": "disk", "R": 1, "psidot": -1.75682092, "thetadot": -1.41421356, "phidot": 0, "px": 0, "py": -0.95, "pz": -0.05, "extent": 1.3, "Omega": 1, "M": 1, "B": 1, "D": 0.5, "beta": 1, "vGx": -1, "vGy": 1.11803399, "vGz": -0.9}, "defaults": {"psi": 90, "theta": 45, "phi": 0}, "readouts": [{"label": "p = ω · i_B = −(5√5/9) Ω (i_B is z3)", "expr": "w3", "unit": "rad/s", "digits": 4}, {"label": "q = ω · j_B = −√2 Ω (j_B is x3)", "expr": "w1", "unit": "rad/s", "digits": 4}, {"label": "ω · k_B (y3), equal to ω · i_B by the statement", "expr": "w2", "unit": "rad/s", "digits": 4}, {"label": "|ω_B0| = (2√103/9) Ω", "expr": "w", "unit": "rad/s", "digits": 4}, {"label": "Slip speed v_G · ω / |ω| (zero: rolling)", "expr": "(vGx*wx + vGy*wy + vGz*wz)/w", "unit": "m/s", "digits": 4}, {"label": "|v_G| = |ω × GC| (C at rest)", "expr": "vQ", "unit": "m/s", "digits": 4}, {"label": "T0 = (1/2) M v_G² + (1/2) M R² (B p² + D q² + D p²)", "expr": "0.5*M*(vGx^2 + vGy^2 + vGz^2) + 0.5*M*R^2*(B*w3^2 + D*w1^2 + D*w2^2)", "unit": "J", "digits": 4}, {"label": "H_G · i_B = M R² B p", "expr": "M*R^2*B*w3", "unit": "kg m²/s", "digits": 4}, {"label": "H_G · j_B = M R² D q", "expr": "M*R^2*D*w1", "unit": "kg m²/s", "digits": 4}, {"label": "H_G · k_B = M R² D p", "expr": "M*R^2*D*w2", "unit": "kg m²/s", "digits": 4}, {"label": "Force of Mordor along k, −β M (√2/2) R (attraction, towards O)", "expr": "-beta*M*R*sqrt(2)/2", "unit": "N", "digits": 4}], "vectors": [{"label": "axis", "at": ["0.63640", "0", "-0.70711"], "comp": ["wx", "wy", "wz"], "scale": -0.3, "cls": "m3-w"}]}

---

