---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-31
title: "Problem RB-31: Ball bearing between cylinder and cone"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-31: Ball bearing between cylinder and cone"
heading_solution: "Problem RB-31: Ball bearing between cylinder and cone"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-31: Ball bearing between cylinder and cone

## Statement

A rigid, homogeneous, heavy ball $b$ of mass $m$ and radius $R$ is always in contact with a rigid, homogeneous, heavy cone $c$ of half-angle $\beta$, radius at the base $2R$, and mass $2m$. The ball is also always in contact with a rigid cylindrical frame $d$ of inner radius $3R$ that has a base at the bottom and the same axis of symmetry as the cone. We call the instantaneous contact points between the bodies $I$, $P$ and $Q$, as shown in the figure. We call the center of mass of the ball and cone $A$ and $G$, respectively. The cylinder is at rest in the inertial reference frame $S_0$. The cone can rotate about its axis, which is constrained to coincide with $Oz_0$ at all times. We define the auxiliary reference frame $S_1$ that initially coincides with $S_0$ and rotates with respect to $\mathbf k_0$, such that $Ox_1$ follows the center of the ball in its motion. The angle between $Ox_0$ and $Ox_1$ is called $\theta$, and the angle of rotation of the cone with respect to $S_0$ is called $\phi$. Both angles are positive in the counterclockwise direction as seen from $Oz_0$. The friction coefficient of the ball with the other bodies is $\mu$. The ball can pivot freely at each contact point with the cone and the cylinder.

![[attachments/EM/T8-RB31-figure.png]]
*Figure: Cone $c$ with half-angle $\beta$ on the symmetry axis $Oz_1 \equiv Oz_0$, ball $b$ with centre $A$ between the cone and the cylindrical frame $d$, contact points $I$, $P$ and $Q$, the centre of mass $G$ of the cone, the axis $Ox_1$ and gravity $\boldsymbol g$ Source: Problems.pdf, p. 61.*

* **(a)** How many degrees of freedom does the system have in the limit $\mu = 0$? And in the limit $\mu = \infty$?
* **(b)** Write down the general expression of the position, velocity and acceleration of $A$ with respect to $S_0$ as a function of $\theta$ and its derivatives.

Assuming first that no slipping occurs between the ball and the other objects:

* **(c)** Locate the instantaneous axis of rotation (IAR) of the ball in $S_0$. Write down the general expression of the angular velocity and acceleration of the ball with respect to $S_0$ as a function of $\theta$ and its derivatives.
* **(d)** Find the relation between $\dot\theta$ and $\dot\phi$.
* **(e)** Identify and express all forces acting on the ball, and clearly state their point of application.
* **(f)** Obtain the equations of motion of the system and prove that the problem is undetermined (i.e., more unknowns than equations).

Considering now that the cone is rotating at a constant angular velocity, and assuming that the component in the $Ox_1z_1$ plane of the friction forces at points $P$ and $I$ are zero:

* **(g)** What is the maximum value of $\dot\theta$ for which the no-slipping condition holds?

Note: The moment of inertia of the sphere about any axis that passes through its center is $2mR^2/5$. The moment of inertia of the cone about its axis is $12mR^2/5$.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** three bodies. The ball $b$, homogeneous and solid, of mass $m$, radius $R$ and centre $A$; the cone $c$, homogeneous and solid, of mass $2m$, half-angle $\beta$, base radius $2R$ and centre of mass $G$ on its axis; the cylindrical frame $d$, of inner radius $3R$ with a flat bottom, at rest. The ball touches the bottom of the frame at $Q$, the wall of the frame at $P$ and the cone at $I$; the friction coefficient at the three contacts is $\mu$, and no contact transmits a torque (the ball pivots freely).
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$, with $\mathbf k_0$ along the common axis of the cone and of the frame, upwards, and $O$ on that axis at the height of $A$ (read from the figure: the axis $Ox_1$ passes through $A$ and $P$). Gravity is $-g\,\mathbf k_0$. The frame $d$ is at rest, so $S_0$ is inertial.
* **Frame of the ball centre:** $S_1\{O; \mathcal B_1\}$, turned by $\theta$ about $\mathbf k_0$, with $\mathbf i_1$ towards $A$, $\mathbf j_1$ horizontal and normal to it, $\mathbf k_1$ equal to $\mathbf k_0$.
* **Cone frame:** $S_c\{O; \mathcal B_c\}$, attached to the cone, turned by $\phi$ about $\mathbf k_0$. Both angles are positive counterclockwise as seen from above, as the statement says.
* **Geometry, read from the figure:** $P$ lies on $Ox_1$ on the wall, so $A$ is at the distance $3R - R$, that is $2R$, from the axis; $Q$ lies right below $A$, so the bottom of the frame is at the depth $R$ below $O$; $I$ lies on a generatrix of the cone, in the meridian plane $Ox_1z_1$, above and to the left of $A$.
* **Support of the cone, read from the statement:** the only constraint written is that the axis of the cone coincides with $Oz_0$. It is taken as an ideal cylindrical joint: it lets the cone turn about $\mathbf k_0$ and slide along it, and it exerts a force normal to the axis and a moment normal to the axis, but no axial force and no axial moment. The height of the cone is then held by the ball. If the support also held the cone axially, it would add one unknown (the axial force) and the contact with the cone would become a redundant geometric condition; the counts below change as stated where they are made.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass and radius of the ball | $m$, $R$ | kg, m |
| Mass, half-angle and base radius of the cone | $2m$, $\beta$, $2R$ | kg, rad, m |
| Inner radius of the frame | $3R$ | m |
| Position of the ball centre | $\mathbf r_0^A = 2R\,\mathbf i_1$ | m |
| Height of the centre of mass of the cone above $O$ | $z_G$ (fixed by the geometry) | m |
| Moment of the ball about any diameter (statement; integral below) | $\tfrac25 mR^2$ | kg m$^2$ |
| Moment of the cone about its axis (statement; integral below) | $\tfrac{12}{5} mR^2$ | kg m$^2$ |
| Friction coefficient at $I$, $P$, $Q$ | $\mu$ | - |
| Gravity | $-g\,\mathbf k_0$ | m/s$^2$ |

![[attachments/EM-SOL/rb31-meridian.svg]]

> [!derivation] Contact points in the meridian plane
> **Law:** geometry of tangent contact: the contact point lies on the line of centres along the common normal; right triangle of the generatrix
> **Source:** Notes.pdf, Sec. 13.2; Problems.pdf, p. 61
>
> Meridian plane $Ox_1z_1$ seen with $\mathbf i_1$ to the right and $\mathbf k_1$ up; the product of $\mathbf k_1$ and $\mathbf i_1$ is $\mathbf j_1$, so $\mathbf j_1$ points into the paper (⊗). The generatrix through $I$ makes the angle $\beta$ with the axis. Triangle of its upward unit tangent $\mathbf e_t$: hypotenuse 1 along the generatrix, adjacent leg along $\mathbf k_1$ (cosine of $\beta$), opposite leg along $\mathbf i_1$ (sine). The unit normal $\mathbf n$ of the cone surface, pointing out of the cone towards the ball, is $\mathbf e_t$ turned by a right angle clockwise in this view: adjacent leg along $\mathbf i_1$ (cosine), opposite leg along minus $\mathbf k_1$ (sine), because the outward normal of a cone that opens upwards points away from the axis and down.
>
> $$\begin{aligned}
> \mathbf e_t &= \sin\beta\,\mathbf i_1 + \cos\beta\,\mathbf k_1, \qquad \mathbf n = \cos\beta\,\mathbf i_1 - \sin\beta\,\mathbf k_1 \quad &\text{(legs of the two triangles)} \\
> \mathbf n\cdot\mathbf e_t &= \cos\beta\sin\beta - \sin\beta\cos\beta = 0 \quad &\text{(the two are orthogonal)} \\
> \mathbf r_0^Q &= \mathbf r_0^A - R\,\mathbf k_1 = 2R\,\mathbf i_1 - R\,\mathbf k_1 \quad &\text{(common normal of the bottom: $\mathbf k_1$)} \\
> \mathbf r_0^P &= \mathbf r_0^A + R\,\mathbf i_1 = 3R\,\mathbf i_1 \quad &\text{(common normal of the wall: $\mathbf i_1$)} \\
> \mathbf r_0^I &= \mathbf r_0^A - R\,\mathbf n = R\left(2 - \cos\beta\right)\mathbf i_1 + R\sin\beta\,\mathbf k_1 \quad &\text{(common normal of the cone: $\mathbf n$)}
> \end{aligned}$$
>
> $$\boxed{\overrightarrow{AQ} = -R\,\mathbf k_1, \qquad \overrightarrow{AP} = R\,\mathbf i_1, \qquad \overrightarrow{AI} = -R\cos\beta\,\mathbf i_1 + R\sin\beta\,\mathbf k_1, \qquad \mathbf r_0^I = R\left(2 - \cos\beta\right)\mathbf i_1 + R\sin\beta\,\mathbf k_1}$$
>
> **Units:** $[\mathrm L]$; the unit vectors are dimensionless
> **Meaning:** $I$ is at the distance $R(2 - \cos\beta)$ from the axis, less than $2R$, and at the height $R\sin\beta$ above $A$, as drawn: up and to the left of the centre of the ball.

#### Part (a): degrees of freedom with no friction

The second limit (infinite friction) needs the kinematics of parts (c) and (d), so it is answered after them, in the box "Part (a), second limit".

> [!derivation] Part (a), first limit: degrees of freedom when the coefficient of friction is zero
> **Law:** six coordinates per free rigid body; one geometric equation per contact without friction (no penetration, Eq. 13.1)
> **Source:** Notes.pdf, Sec. 13.1; Notes.pdf, Eq. 13.1; Notes.pdf, Sec. 14.1
>
> Without friction a contact only forbids penetration: one scalar equation among the coordinates per contact. The ball has the three coordinates of $A$ and three angles; the cone, held by the cylindrical joint, keeps the angle $\phi$ and its height along the axis.
>
> $$\begin{aligned}
> n_q &= 6 + 2 = 8 \quad &\text{(ball: position of $A$ and three angles; cone: $\phi$ and its height)} \\
> n_c &= 1 + 1 + 1 = 3 \quad &\text{($Q$: height of $A$; $P$: distance of $A$ to the axis; $I$: height of the cone)} \\
> n_{\mathrm{dof}} &= n_q - n_c = 8 - 3 = 5 \quad &\text{(the three equations are independent)}
> \end{aligned}$$
>
> $$\boxed{\mu \to 0:\quad n_{\mathrm{dof}} = 5,\qquad \text{coordinates } \theta,\ \text{three angles of the ball},\ \phi}$$
>
> **Units:** dimensionless counts
> **Meaning:** the centre of the ball can only run round the circle of radius $2R$ at the height of $O$; the ball can turn in any way about its centre, and the cone can turn on its own, because no friction couples the rotations. With the other reading of the support (cone held axially) the count is seven coordinates minus the two independent equations at $Q$ and $P$, the contact at $I$ being then a redundant consequence of the geometry: five as well.

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb31-rot-theta.svg]]

> [!derivation] Frame of the ball centre and cone frame: rotations about k0
> **Law:** simple rotation about the third axis; right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 12]
>
> View from above with $\mathbf k_0$ out of the paper (⊙), $\mathbf i_0$ to the right and $\mathbf j_0$ up: a positive angle turns counterclockwise. Triangle of $\mathbf i_1$: hypotenuse 1, adjacent leg along $\mathbf i_0$ (cosine of $\theta$), opposite leg along $\mathbf j_0$ (sine). Triangle of $\mathbf j_1$: adjacent leg along $\mathbf j_0$ (cosine), opposite leg along minus $\mathbf i_0$ (sine), because the counterclockwise turn carries the tip of $\mathbf j_0$ to the left. The cone basis is built in the same way with $\phi$.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0, \qquad \mathbf k_1 = \mathbf k_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ in $\mathcal B_0$; $[{}_0R_c]$ has the same form with $\phi$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products; the same with $\phi$)} \\
> \boldsymbol\omega_{10} &= \dot\theta\,\mathbf k_0, \qquad \boldsymbol\omega_{c0} = \dot\phi\,\mathbf k_0 \quad &\text{(rates of the angles along their axis)} \\
> \dot{\mathbf i}_1 &= \dot\theta\,\mathbf k_0\times\mathbf i_1 = \dot\theta\,\mathbf j_1, \qquad \dot{\mathbf j}_1 = \dot\theta\,\mathbf k_0\times\mathbf j_1 = -\dot\theta\,\mathbf i_1, \qquad \dot{\mathbf k}_1 = \mathbf 0 \quad &\text{(Poisson, Eq. 9.4)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0, \quad \mathbf j_1 = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0, \quad \boldsymbol\omega_{10} = \dot\theta\,\mathbf k_0, \quad \boldsymbol\omega_{c0} = \dot\phi\,\mathbf k_0, \quad \dot{\mathbf i}_1 = \dot\theta\,\mathbf j_1, \quad \dot{\mathbf j}_1 = -\dot\theta\,\mathbf i_1}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** $S_1$ follows the centre of the ball round the axis; in it the points $A$, $P$, $Q$ and $I$ have fixed coordinates.

> [!derivation] Part (b): position, velocity and acceleration of A
> **Law:** position vector in a moving basis; derivative with Poisson's formula and the product rule; check by the components in the fixed basis and the chain rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 3.8
>
> $$\begin{aligned}
> \mathbf r_0^A &= 2R\,\mathbf i_1 = 2R\cos\theta\,\mathbf i_0 + 2R\sin\theta\,\mathbf j_0 \quad &\text{(distance $2R$ from the axis, at the height of $O$)} \\
> \mathbf v_0^A &= 2R\,\dot{\mathbf i}_1 = 2R\dot\theta\,\mathbf j_1 \quad &\text{($R$ constant; Poisson)} \\
> \frac{d}{dt}\left(2R\cos\theta\right) &= -2R\sin\theta\,\dot\theta, \qquad \frac{d}{dt}\left(2R\sin\theta\right) = 2R\cos\theta\,\dot\theta \quad &\text{(chain rule on the fixed components: the same vector)} \\
> \mathbf a_0^A &= 2R\ddot\theta\,\mathbf j_1 + 2R\dot\theta\,\dot{\mathbf j}_1 = 2R\ddot\theta\,\mathbf j_1 - 2R\dot\theta^2\,\mathbf i_1 \quad &\text{(product rule; Poisson)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_0^A = 2R\,\mathbf i_1 = 2R\left(\cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0\right), \qquad \mathbf v_0^A = 2R\dot\theta\,\mathbf j_1 = 2R\dot\theta\left(-\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0\right) \\ \mathbf a_0^A = -2R\dot\theta^2\,\mathbf i_1 + 2R\ddot\theta\,\mathbf j_1 = -2R\left(\dot\theta^2\cos\theta + \ddot\theta\sin\theta\right)\mathbf i_0 + 2R\left(\ddot\theta\cos\theta - \dot\theta^2\sin\theta\right)\mathbf j_0 \end{gathered}}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm L][\mathrm{T^{-1}}]$; $[\mathrm L][\mathrm{T^{-2}}]$
> **Meaning:** these hold with or without friction, since they only use the contacts at $Q$ and $P$: the centre runs on a horizontal circle of radius $2R$; the acceleration has a tangential part from the second rate of $\theta$ and a part towards the axis from the square of the first rate.

#### Parts (c) and (d): rolling without slip

> [!derivation] Part (c): no slip at Q and P
> **Law:** velocity field of the ball; rolling without slipping on a body at rest; vector products by determinants
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2
>
> Write the angular velocity of the ball in $\mathcal B_1$ with three unknown components. The frame is at rest, so the ball points at $Q$ and at $P$ have zero velocity (Eq. 13.5). The normal component of each condition (along $\mathbf k_1$ at $Q$, along $\mathbf i_1$ at $P$) holds already by part (b); the other two components of each are new.
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0} &= \omega_1\,\mathbf i_1 + \omega_2\,\mathbf j_1 + \omega_3\,\mathbf k_1 \quad &\text{(unknown components)} \\
> \boldsymbol\omega_{b0}\times\overrightarrow{AQ} &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr \omega_1 & \omega_2 & \omega_3 \cr 0 & 0 & -R \end{vmatrix} = -R\omega_2\,\mathbf i_1 + R\omega_1\,\mathbf j_1 \quad &\text{(expand along the first row)} \\
> \mathbf v_0^{Q(b)} &= 2R\dot\theta\,\mathbf j_1 - R\omega_2\,\mathbf i_1 + R\omega_1\,\mathbf j_1 = \mathbf 0 \quad &\text{(Eq. 9.3 from $A$; no slip on the bottom)} \\
> \boldsymbol\omega_{b0}\times\overrightarrow{AP} &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr \omega_1 & \omega_2 & \omega_3 \cr R & 0 & 0 \end{vmatrix} = R\omega_3\,\mathbf j_1 - R\omega_2\,\mathbf k_1 \quad &\text{(expand along the first row)} \\
> \mathbf v_0^{P(b)} &= 2R\dot\theta\,\mathbf j_1 + R\omega_3\,\mathbf j_1 - R\omega_2\,\mathbf k_1 = \mathbf 0 \quad &\text{(Eq. 9.3 from $A$; no slip on the wall)} \\
> \omega_2 &= 0 \ \text{(twice)}, \qquad \omega_1 = -2\dot\theta, \qquad \omega_3 = -2\dot\theta \quad &\text{(the four scalar conditions; one repeats)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0} = -2\dot\theta\left(\mathbf i_1 + \mathbf k_1\right)}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** four scalar conditions, only three independent: a turn of the ball about $\mathbf j_1$ would move both $Q$ and $P$ tangentially, and both conditions forbid it. With a positive rate of $\theta$ the ball rolls along the bottom towards plus $\mathbf j_1$, so it turns about minus $\mathbf i_1$, and along the wall, so it turns about minus $\mathbf k_1$, as the signs of the box show.

> [!derivation] Part (c): instantaneous axis of rotation and angular acceleration of the ball
> **Law:** points of zero velocity of a rigid body; derivative of a vector written in a moving basis (product rule, Poisson)
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Sec. 9.2; Notes.pdf, Eq. 9.4
>
> $Q$ and $P$ have zero velocity, so every point $X$ of the line through them, with $\overrightarrow{QX}$ equal to $\lambda(\mathbf i_1 + \mathbf k_1)$, has the velocity below, zero because the angular velocity is parallel to the line.
>
> $$\begin{aligned}
> \mathbf v_0^{X} &= \mathbf v_0^{Q(b)} + \boldsymbol\omega_{b0}\times\lambda\left(\mathbf i_1 + \mathbf k_1\right) = \mathbf 0 - 2\dot\theta\lambda\left(\mathbf i_1 + \mathbf k_1\right)\times\left(\mathbf i_1 + \mathbf k_1\right) = \mathbf 0 \quad &\text{(Eq. 9.3 from $Q$; product of parallel vectors)} \\
> \mathbf r_0^{X} &= \left(2R + \lambda\right)\mathbf i_1 + \left(\lambda - R\right)\mathbf k_1 \quad &\text{(points of the axis)} \\
> \mathbf r_0^{X}\big|_{\lambda = -2R} &= -3R\,\mathbf k_1 \quad &\text{(the axis meets $Oz_0$)} \\
> \boldsymbol\alpha_{b0} &= \frac{d}{dt}\left(-2\dot\theta\right)\left(\mathbf i_1 + \mathbf k_1\right) - 2\dot\theta\left(\dot{\mathbf i}_1 + \dot{\mathbf k}_1\right) \quad &\text{(product rule)} \\
> &= -2\ddot\theta\left(\mathbf i_1 + \mathbf k_1\right) - 2\dot\theta\left(\dot\theta\,\mathbf j_1 + \mathbf 0\right) \quad &\text{(Poisson for $\mathbf i_1$; $\mathbf k_1$ fixed)}
> \end{aligned}$$
>
> $$\boxed{\text{IAR: line } PQ,\ \ \mathbf r_0^X = 2R\,\mathbf i_1 - R\,\mathbf k_1 + \lambda\left(\mathbf i_1 + \mathbf k_1\right); \qquad \boldsymbol\omega_{b0} = -2\dot\theta\left(\mathbf i_1 + \mathbf k_1\right), \qquad \boldsymbol\alpha_{b0} = -2\ddot\theta\left(\mathbf i_1 + \mathbf k_1\right) - 2\dot\theta^2\,\mathbf j_1}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm{T^{-1}}]$; $[\mathrm{T^{-2}}]$
> **Meaning:** the instantaneous axis is the line of the two contacts with the frame, at 45 degrees in the meridian plane; it turns with $S_1$ and always passes through the axis point at the depth $3R$ below $O$. Points on it have zero velocity (no sliding along the axis either). Even at a constant rate of $\theta$ the angular acceleration is not zero: the direction of the angular velocity turns with the meridian plane.

> [!derivation] Part (d): no slip at I and the relation between the rates
> **Law:** velocity fields of the ball and of the cone; rolling without slipping between two moving bodies
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.2; Notes.pdf, Sec. 13.2
>
> The cone turns about the fixed axis, so its point at $I$ moves with the field from $O$. The tangent plane at $I$ is spanned by $\mathbf j_1$ and the generatrix $\mathbf e_t$.
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0}\times\overrightarrow{AI} &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr -2\dot\theta & 0 & -2\dot\theta \cr -R\cos\beta & 0 & R\sin\beta \end{vmatrix} = -\mathbf j_1\left(-2R\dot\theta\sin\beta - 2R\dot\theta\cos\beta\right) \quad &\text{(expand along the first row; the other two minors vanish)} \\
> \mathbf v_0^{I(b)} &= 2R\dot\theta\,\mathbf j_1 + 2R\dot\theta\left(\sin\beta + \cos\beta\right)\mathbf j_1 = 2R\dot\theta\left(1 + \sin\beta + \cos\beta\right)\mathbf j_1 \quad &\text{(Eq. 9.3 from $A$)} \\
> \mathbf v_0^{I(c)} &= \dot\phi\,\mathbf k_1\times\left(R\left(2 - \cos\beta\right)\mathbf i_1 + R\sin\beta\,\mathbf k_1\right) = R\left(2 - \cos\beta\right)\dot\phi\,\mathbf j_1 \quad &\text{(Eq. 9.3 from $O$; $\mathbf k_1\times\mathbf i_1 = \mathbf j_1$)} \\
> \left(\mathbf v_0^{I(b)} - \mathbf v_0^{I(c)}\right)\cdot\mathbf e_t &= 0 - 0 = 0 \quad &\text{(both are along $\mathbf j_1$: identically satisfied)} \\
> \left(\mathbf v_0^{I(b)} - \mathbf v_0^{I(c)}\right)\cdot\mathbf j_1 &= 2R\dot\theta\left(1 + \sin\beta + \cos\beta\right) - R\left(2 - \cos\beta\right)\dot\phi = 0 \quad &\text{(no slip, Eq. 13.2)} \\
> 2 - \cos\beta &\ge 1 \gt 0 \;\Rightarrow\; \dot\phi = \frac{2\left(1 + \sin\beta + \cos\beta\right)}{2 - \cos\beta}\,\dot\theta \quad &\text{(division valid for every $\beta$, since $\cos\beta \le 1$)} \\
> \left[\phi\right]_{\phi_0}^{\phi} &= \kappa\left[\theta\right]_{\theta_0}^{\theta} \;\Rightarrow\; \phi - \phi_0 = \kappa\left(\theta - \theta_0\right) \quad &\text{(integrate the relation from $0$ to $t$ with constant $\kappa$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\dot\phi = \kappa\,\dot\theta, \qquad \kappa = \frac{2\left(1 + \sin\beta + \cos\beta\right)}{2 - \cos\beta}, \qquad \ddot\phi = \kappa\,\ddot\theta}$$
>
> **Units:** dimensionless ratio of two rates, $[\mathrm{T^{-1}}]$ on both sides
> **Meaning:** the cone turns in the same sense as the centre of the ball and faster: $\kappa$ is positive, and for $\beta$ equal to 30 degrees it is $2(1 + 0.5 + 0.866)/(2 - 0.866)$, about 4.17. The normal component of the condition is the contact itself, already imposed by the geometry.

> [!derivation] Part (a), second limit: degrees of freedom when the coefficient of friction is infinite
> **Law:** independent velocities minus independent no-slip conditions; integrability of the conditions; composition of angular velocities
> **Source:** Notes.pdf, Sec. 14.1; Notes.pdf, Sec. 13.2; Notes.pdf, Eq. 9.21; Notes.pdf, Eq. 3.14
>
> With infinite friction nothing slips at $I$, $P$ or $Q$. The five velocities of the first limit are the rate of $\theta$, the three components of the angular velocity of the ball and the rate of $\phi$. The previous boxes give three independent conditions at $Q$ and $P$ and one at $I$. To see whether the conditions can be integrated, take the angular velocity of the ball relative to $S_1$, in which $A$ is fixed.
>
> $$\begin{aligned}
> n_{\mathrm{dof}} &= 5 - \left(3 + 1\right) = 1 \quad &\text{(independent velocities minus independent conditions)} \\
> \boldsymbol\omega_{b1} &= \boldsymbol\omega_{b0} - \boldsymbol\omega_{10} = -2\dot\theta\,\mathbf i_1 - 2\dot\theta\,\mathbf k_1 - \dot\theta\,\mathbf k_1 = -\dot\theta\left(2\,\mathbf i_1 + 3\,\mathbf k_1\right) \quad &\text{(composition, Eq. 9.21)} \\
> \int_0^t -\sqrt{13}\,\dot\theta\,dt' &= -\sqrt{13}\int_{\theta_0}^{\theta} d\theta' = -\sqrt{13}\left[\theta'\right]_{\theta_0}^{\theta} = -\sqrt{13}\left(\theta - \theta_0\right) \quad &\text{(substitution with $d\theta' = \dot\theta\,dt'$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\mu \to \infty:\quad n_{\mathrm{dof}} = 1,\ \text{coordinate } \theta}$$
>
> **Units:** dimensionless counts; $[\mathrm{T^{-1}}]$ for the angular velocity
> **Meaning:** relative to $S_1$ the ball turns about a line through the fixed point $A$ with the fixed direction of $2\,\mathbf i_1$ plus $3\,\mathbf k_1$ (norm the square root of 13), by the angle of the last row: its attitude, like $\phi$ by part (d), is a function of $\theta$. The conditions are integrable, so one coordinate is enough. With the other reading of the support the cone contact adds nothing, and the count is the same.

### Center of Mass and Inertia Tensor

> [!derivation] Inertia of the ball about its centre
> **Law:** moments and products of inertia as volume integrals in spherical coordinates (jacobian $r^2\sin\vartheta$); symmetry
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.13; Notes.pdf, Eq. 10.15; [Lecture 8, Slide 16]
>
> Spherical coordinates about $A$: $r$ from 0 to $R$, polar angle $\vartheta$ from 0 to $\pi$ measured from an arbitrary diameter, azimuth $\chi$ from 0 to $2\pi$; density $\rho$; the squared distance to that diameter is $r^2\sin^2\vartheta$. The centre of mass is $A$ and the products of inertia vanish, because the integrands of the first moments and of the products are odd under the reflections that leave the ball invariant.
>
> $$\begin{aligned}
> m &= \rho\int_0^{2\pi}\!\!\int_0^{\pi}\!\!\int_0^R r^2\sin\vartheta\,dr\,d\vartheta\,d\chi = \rho\left[\chi\right]_0^{2\pi}\left[-\cos\vartheta\right]_0^{\pi}\left[\frac{r^3}{3}\right]_0^R = \rho\cdot 2\pi\cdot 2\cdot\frac{R^3}{3} = \frac{4\pi\rho R^3}{3} \quad &\text{(antiderivatives; Barrow's rule)} \\
> \int_0^{\pi}\sin^3\vartheta\,d\vartheta &= \left[-\cos\vartheta + \frac{\cos^3\vartheta}{3}\right]_0^{\pi} = \left(1 - \frac13\right) - \left(-1 + \frac13\right) = \frac43 \quad &\text{(antiderivative; Barrow's rule)} \\
> I &= \rho\int_0^{2\pi}\!\!\int_0^{\pi}\!\!\int_0^R r^2\sin^2\vartheta\,r^2\sin\vartheta\,dr\,d\vartheta\,d\chi = \rho\cdot 2\pi\cdot\frac43\cdot\left[\frac{r^5}{5}\right]_0^R = \frac{8\pi\rho R^5}{15} \quad &\text{(squared distance times the element)} \\
> \frac{I}{m} &= \frac{8\pi\rho R^5/15}{4\pi\rho R^3/3} = \frac{2R^2}{5} \quad &\text{(divide)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_A^{\,b} = \frac25 mR^2\,[U] \ \text{in any basis}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the value of the statement. Every diameter is principal with the same moment, so the angular momentum of the ball about $A$ is parallel to its angular velocity.

> [!derivation] Inertia of the cone about its axis
> **Law:** moment of inertia as a volume integral in cylindrical coordinates (jacobian $\varrho$); symmetry of revolution
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.41; [Lecture 8, Slide 16]
>
> Height of the cone $h_c$, apex at $\zeta$ equal to 0 and base at $h_c$; the section at the height $\zeta$ is a disc of radius $a(\zeta)$, equal to $2R\zeta/h_c$ (similar triangles with the base). Cylindrical coordinates $(\varrho, \chi, \zeta)$, element $\varrho\,d\varrho\,d\chi\,d\zeta$, density $\rho_c$. $G$ lies on the axis and the products of inertia with the axis vanish, by the symmetry of revolution.
>
> $$\begin{aligned}
> 2m &= \rho_c\int_0^{h_c}\!\!\int_0^{2\pi}\!\!\int_0^{a(\zeta)}\varrho\,d\varrho\,d\chi\,d\zeta = \rho_c\int_0^{h_c}\pi\,\frac{4R^2\zeta^2}{h_c^2}\,d\zeta = \rho_c\,\frac{4\pi R^2}{h_c^2}\left[\frac{\zeta^3}{3}\right]_0^{h_c} = \frac{4\pi\rho_c R^2 h_c}{3} \quad &\text{(inner integrals; antiderivative; Barrow's rule)} \\
> I_c &= \rho_c\int_0^{h_c}\!\!\int_0^{2\pi}\!\!\int_0^{a(\zeta)}\varrho^2\,\varrho\,d\varrho\,d\chi\,d\zeta = \rho_c\int_0^{h_c}2\pi\,\frac{16R^4\zeta^4}{4h_c^4}\,d\zeta = \rho_c\,\frac{8\pi R^4}{h_c^4}\left[\frac{\zeta^5}{5}\right]_0^{h_c} = \frac{8\pi\rho_c R^4 h_c}{5} \quad &\text{(squared distance $\varrho^2$; Barrow's rule)} \\
> \frac{I_c}{2m} &= \frac{8\pi\rho_c R^4 h_c/5}{4\pi\rho_c R^2 h_c/3} = \frac{6R^2}{5} \quad &\text{(divide)}
> \end{aligned}$$
>
> $$\boxed{I_c = \frac{12}{5}\,mR^2 \ \text{about } \mathbf k_0, \ \text{a principal axis of the cone}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the value of the statement, independent of the height of the cone. Only this moment enters the equations, because the cone only turns about its axis.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momenta and rates of the ball and of the cone
> **Law:** linear momentum; angular momentum about the centre of mass; derivative in $S_0$ of a vector known in a moving basis (gyroscopic term)
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 12.20; Notes.pdf, Eq. 12.21
>
> The centre of mass of the cone stays at rest: it is on the fixed axis and the ball holds its height. The cone turns about its symmetry axis, so its angular velocity has no transverse component and its angular momentum is along $\mathbf k_0$.
>
> $$\begin{aligned}
> \mathbf p_0^b &= m\,\mathbf v_0^A = 2mR\dot\theta\,\mathbf j_1, \qquad \mathbf p_0^c = 2m\,\mathbf v_0^G = \mathbf 0 \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{A,0}^b &= \bar{\bar I}_A^{\,b}\cdot\boldsymbol\omega_{b0} = \frac25 mR^2\left(-2\dot\theta\right)\left(\mathbf i_1 + \mathbf k_1\right) \quad &\text{(Eq. 11.12; isotropic tensor)} \\
> \left.\frac{d\mathbf H_{A,0}^b}{dt}\right|_0 &= \bar{\bar I}_A^{\,b}\cdot\boldsymbol\alpha_{b0} + \boldsymbol\omega_{b0}\times\left(\frac25 mR^2\,\boldsymbol\omega_{b0}\right) = \frac25 mR^2\,\boldsymbol\alpha_{b0} + \mathbf 0 \quad &\text{(Eq. 12.21; product of parallel vectors)} \\
> &= \frac25 mR^2\left(-2\ddot\theta\,\mathbf i_1 - 2\dot\theta^2\,\mathbf j_1 - 2\ddot\theta\,\mathbf k_1\right) \quad &\text{(part (c))} \\
> \mathbf H_{G,0}^c &= I_c\,\dot\phi\,\mathbf k_0 = \frac{12}{5} mR^2\kappa\,\dot\theta\,\mathbf k_0, \qquad \left.\frac{d\mathbf H_{G,0}^c}{dt}\right|_0 = \frac{12}{5} mR^2\kappa\,\ddot\theta\,\mathbf k_0 \quad &\text{(Eq. 11.12; $\mathbf k_0$ fixed; part (d))}
> \end{aligned}$$
>
> $$\boxed{\left.\frac{d\mathbf H_{A,0}^b}{dt}\right|_0 = -\frac45 mR^2\left(\ddot\theta\,\mathbf i_1 + \dot\theta^2\,\mathbf j_1 + \ddot\theta\,\mathbf k_1\right), \qquad \left.\frac{d\mathbf H_{G,0}^c}{dt}\right|_0 = \frac{12}{5} mR^2\kappa\,\ddot\theta\,\mathbf k_0}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-2}}]$, N m
> **Meaning:** the gyroscopic term of the ball vanishes because its tensor is isotropic, yet a moment along minus $\mathbf j_1$ is needed even at a constant rate of $\theta$, to turn the angular momentum of the ball with the meridian plane.

> [!derivation] Kinetic energy of the system
> **Law:** Koenig's theorem for the ball; rotation about a fixed axis for the cone
> **Source:** Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 11.32; [Lecture 9, Slide 9]
>
> $$\begin{aligned}
> T^b &= \frac12 m\left(2R\dot\theta\right)^2 + \frac12\cdot\frac25 mR^2\left(\left(-2\dot\theta\right)^2 + \left(-2\dot\theta\right)^2\right) = 2mR^2\dot\theta^2 + \frac85 mR^2\dot\theta^2 \quad &\text{(Eq. 11.31)} \\
> T^c &= \frac12\cdot\frac{12}{5} mR^2\dot\phi^2 = \frac65 mR^2\kappa^2\dot\theta^2 \quad &\text{(Eq. 11.32; part (d))}
> \end{aligned}$$
>
> $$\boxed{T = T^b + T^c = \frac{6}{5}\,mR^2\left(3 + \kappa^2\right)\dot\theta^2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-2}}]$, J
> **Meaning:** the energy of the whole bearing is fixed by the rate of $\theta$ alone, as expected with one degree of freedom; it is used in part (f) as a check.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb31-exploded.svg]]

#### Part (e): forces on the ball

The exploded view separates the ball, the cone and the frame. Each contact force acts at the contact point, with the opposite force on the other body (third law of Newton); no contact torque acts, because the ball pivots freely. Without slip, each contact force has three unknown components: the normal one, which points into the ball, and two of friction in the tangent plane (Notes.pdf, Sec. 13.2). The cylindrical joint acts on the cone with a force normal to the axis and a moment normal to the axis, reduced at $G$.

| Load | Body | Point | Expression | Kind |
| :--- | :--- | :--- | :--- | :--- |
| Weight of the ball | $b$ | $A$ | $-mg\,\mathbf k_1$ | applied |
| Bottom of the frame on the ball | $b$ | $Q$ | $\mathbf F_Q = F_{Qx}\,\mathbf i_1 + F_{Qy}\,\mathbf j_1 + N_Q\,\mathbf k_1$ | constraint: normal $N_Q$, friction $F_{Qx}$, $F_{Qy}$ |
| Wall of the frame on the ball | $b$ | $P$ | $\mathbf F_P = -N_P\,\mathbf i_1 + F_{Py}\,\mathbf j_1 + F_{Pz}\,\mathbf k_1$ | constraint: normal $N_P$, friction $F_{Py}$, $F_{Pz}$ |
| Cone on the ball | $b$ | $I$ | $\mathbf F_I = N_I\,\mathbf n + F_{Ij}\,\mathbf j_1 + F_{It}\,\mathbf e_t$ | constraint (pair): normal $N_I$, friction $F_{Ij}$, $F_{It}$ |
| Ball on the cone | $c$ | $I$ | $-\mathbf F_I$ | constraint (pair) |
| Weight of the cone | $c$ | $G$ | $-2mg\,\mathbf k_1$ | applied |
| Joint on the cone | $c$ | $G$ | $X\,\mathbf i_1 + Y\,\mathbf j_1$ and moment $M_x\,\mathbf i_1 + M_y\,\mathbf j_1$ | constraint |
| Ball on the frame | $d$ | $Q$, $P$ | $-\mathbf F_Q$, $-\mathbf F_P$ | constraint (pairs) |

> [!derivation] Part (e): resultant force and moment about A of the loads on the ball
> **Law:** sum of forces; moment of a force about a point; vector products by determinants
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Sec. 13.2; Notes.pdf, Sec. 6.6
>
> In $\mathcal B_1$ the force at $I$ has the components $N_I\cos\beta + F_{It}\sin\beta$, $F_{Ij}$ and $-N_I\sin\beta + F_{It}\cos\beta$ (the triangles of $\mathbf n$ and $\mathbf e_t$). The normal forces act along the lines $QA$, $PA$ and $IA$, so their arms about $A$ are parallel to them and their moments vanish; the weight acts at $A$.
>
> $$\begin{aligned}
> \mathbf F^b &= \left(F_{Qx} - N_P + N_I\cos\beta + F_{It}\sin\beta\right)\mathbf i_1 + \left(F_{Qy} + F_{Py} + F_{Ij}\right)\mathbf j_1 + \left(N_Q - mg + F_{Pz} - N_I\sin\beta + F_{It}\cos\beta\right)\mathbf k_1 \quad &\text{(sum of the four forces)} \\
> \overrightarrow{AQ}\times\mathbf F_Q &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr 0 & 0 & -R \cr F_{Qx} & F_{Qy} & N_Q \end{vmatrix} = R F_{Qy}\,\mathbf i_1 - R F_{Qx}\,\mathbf j_1 \quad &\text{(expand along the first row)} \\
> \overrightarrow{AP}\times\mathbf F_P &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr R & 0 & 0 \cr -N_P & F_{Py} & F_{Pz} \end{vmatrix} = -R F_{Pz}\,\mathbf j_1 + R F_{Py}\,\mathbf k_1 \quad &\text{(expand along the first row)} \\
> \overrightarrow{AI}\times F_{Ij}\,\mathbf j_1 &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr -R\cos\beta & 0 & R\sin\beta \cr 0 & F_{Ij} & 0 \end{vmatrix} = -R\sin\beta\,F_{Ij}\,\mathbf i_1 - R\cos\beta\,F_{Ij}\,\mathbf k_1 \quad &\text{(expand along the first row)} \\
> \overrightarrow{AI}\times F_{It}\,\mathbf e_t &= R F_{It}\left(-\cos\beta\,\mathbf i_1 + \sin\beta\,\mathbf k_1\right)\times\left(\sin\beta\,\mathbf i_1 + \cos\beta\,\mathbf k_1\right) = R F_{It}\left(\cos^2\beta + \sin^2\beta\right)\mathbf j_1 \quad &\text{($\mathbf i_1\times\mathbf k_1 = -\mathbf j_1$, $\mathbf k_1\times\mathbf i_1 = \mathbf j_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_A^b = R\left(F_{Qy} - F_{Ij}\sin\beta\right)\mathbf i_1 + R\left(F_{It} - F_{Qx} - F_{Pz}\right)\mathbf j_1 + R\left(F_{Py} - F_{Ij}\cos\beta\right)\mathbf k_1}$$
>
> **Units:** N in the force; N m in the moment
> **Meaning:** nine unknown contact components act on the ball: three at $Q$ (bottom), three at $P$ (wall), three at $I$ (cone), each applied at its contact point; with the weight at $A$ they reduce to the resultant $\mathbf F^b$ and the moment $\mathbf M_A^b$ at the centre. Only the friction components turn the ball.

#### Part (f): equations of motion and their count

> [!derivation] Part (f): equations of the ball and of the cone
> **Law:** Newton's second law for the centre of mass; moment equation about the centre of mass (pole term zero); Newton's third law at $I$
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.9; Notes.pdf, Eq. 13.10
>
> Poles: $A$ for the ball and $G$ for the cone, the centres of mass, so the pole term of Eq. 12.13 is zero. Arm from $G$ to $I$: $\ell_1\,\mathbf i_1 + \ell_3\,\mathbf k_1$, with $\ell_1$ equal to $R(2 - \cos\beta)$ and $\ell_3$ equal to $R\sin\beta - z_G$. The force of the ball on the cone, $-\mathbf F_I$, has the components $-F_1$, $-F_{Ij}$, $-F_3$ in $\mathcal B_1$, with $F_1$ and $F_3$ the first and third components of the previous box.
>
> $$\begin{aligned}
> m\,\mathbf a_0^A &= \mathbf F^b, \qquad \left.\frac{d\mathbf H_{A,0}^b}{dt}\right|_0 = \mathbf M_A^b \quad &\text{(ball: Eq. 12.8 and Eq. 12.13 at $A$)} \\
> \overrightarrow{GI}\times\left(-\mathbf F_I\right) &= -\begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr \ell_1 & 0 & \ell_3 \cr F_1 & F_{Ij} & F_3 \end{vmatrix} = \ell_3 F_{Ij}\,\mathbf i_1 + \left(\ell_1 F_3 - \ell_3 F_1\right)\mathbf j_1 - \ell_1 F_{Ij}\,\mathbf k_1 \quad &\text{(expand along the first row)} \\
> \mathbf 0 &= -\mathbf F_I - 2mg\,\mathbf k_1 + X\,\mathbf i_1 + Y\,\mathbf j_1 \quad &\text{(cone: Eq. 12.8 with $G$ at rest)} \\
> \frac{12}{5} mR^2\kappa\,\ddot\theta\,\mathbf k_1 &= \overrightarrow{GI}\times\left(-\mathbf F_I\right) + M_x\,\mathbf i_1 + M_y\,\mathbf j_1 \quad &\text{(cone: Eq. 12.13 at $G$)}
> \end{aligned}$$
>
> Out of the meridian plane (components along $\mathbf j_1$ of the forces, along $\mathbf i_1$ and $\mathbf k_1$ of the moments):
>
> $$\begin{aligned}
> 2mR\ddot\theta &= F_{Qy} + F_{Py} + F_{Ij} \quad &\text{(ball, $\mathbf j_1$; part (b))} \\
> -\frac45 mR^2\ddot\theta &= R\left(F_{Qy} - F_{Ij}\sin\beta\right) \quad &\text{(ball, moment along $\mathbf i_1$)} \\
> -\frac45 mR^2\ddot\theta &= R\left(F_{Py} - F_{Ij}\cos\beta\right) \quad &\text{(ball, moment along $\mathbf k_1$)} \\
> \frac{12}{5} mR^2\kappa\,\ddot\theta &= -R\left(2 - \cos\beta\right)F_{Ij} \quad &\text{(cone, moment along $\mathbf k_1$)} \\
> 0 &= Y - F_{Ij}, \qquad 0 = M_x + \ell_3 F_{Ij} \quad &\text{(cone, $\mathbf j_1$; cone, moment along $\mathbf i_1$)}
> \end{aligned}$$
>
> In the meridian plane (components along $\mathbf i_1$ and $\mathbf k_1$ of the forces, along $\mathbf j_1$ of the moments):
>
> $$\begin{aligned}
> -2mR\dot\theta^2 &= F_{Qx} - N_P + N_I\cos\beta + F_{It}\sin\beta \quad &\text{(ball, $\mathbf i_1$; part (b))} \\
> 0 &= N_Q - mg + F_{Pz} - N_I\sin\beta + F_{It}\cos\beta \quad &\text{(ball, $\mathbf k_1$)} \\
> -\frac45 mR^2\dot\theta^2 &= R\left(F_{It} - F_{Qx} - F_{Pz}\right) \quad &\text{(ball, moment along $\mathbf j_1$)} \\
> 0 &= X - N_I\cos\beta - F_{It}\sin\beta \quad &\text{(cone, $\mathbf i_1$)} \\
> 0 &= N_I\sin\beta - F_{It}\cos\beta - 2mg \quad &\text{(cone, $\mathbf k_1$)} \\
> 0 &= M_y + \ell_1 F_3 - \ell_3 F_1 \quad &\text{(cone, moment along $\mathbf j_1$)}
> \end{aligned}$$
>
> $$\boxed{\text{12 scalar equations (6 of the ball, 6 of the cone) in the second rate of } \theta \text{ and the 13 reactions } N_Q, F_{Qx}, F_{Qy}, N_P, F_{Py}, F_{Pz}, N_I, F_{Ij}, F_{It}, X, Y, M_x, M_y}$$
>
> **Units:** N in the force equations; N m in the moment equations
> **Meaning:** the second rate of $\phi$ is not a new unknown, part (d) gives it; the cone height is constant, so the acceleration of $G$ is zero. The equations split into two groups that do not share unknowns, solved in the next box.

> [!derivation] Part (f): solution of the out-of-plane group and the free unknowns of the meridian plane
> **Law:** elimination; rank of a linear system
> **Source:** Notes.pdf, Sec. 14.1; Notes.pdf, Eq. 13.9; Notes.pdf, Eq. 13.10
>
> Out-of-plane group: four equations (the first four) in the four unknowns $\ddot\theta$, $F_{Qy}$, $F_{Py}$, $F_{Ij}$; the last two give $Y$ and $M_x$. Meridian group: five equations (the first five) in the seven unknowns $N_Q$, $F_{Qx}$, $N_P$, $F_{Pz}$, $N_I$, $F_{It}$, $X$; the last gives $M_y$. Take $F_{It}$ and $F_{Pz}$ as the free unknowns.
>
> $$\begin{aligned}
> F_{Qy} &= F_{Ij}\sin\beta - \frac45 mR\ddot\theta, \qquad F_{Py} = F_{Ij}\cos\beta - \frac45 mR\ddot\theta \quad &\text{(the two moments of the ball)} \\
> 2mR\ddot\theta &= F_{Ij}\left(1 + \sin\beta + \cos\beta\right) - \frac85 mR\ddot\theta \;\Rightarrow\; F_{Ij} = \frac{18\,mR\ddot\theta}{5\left(1 + \sin\beta + \cos\beta\right)} \quad &\text{(substitute in the force along $\mathbf j_1$)} \\
> \ddot\theta\left(\frac{18}{5\left(1 + \sin\beta + \cos\beta\right)} + \frac{12\,\kappa}{5\left(2 - \cos\beta\right)}\right)mR^2 &= 0 \quad &\text{(substitute in the moment of the cone along $\mathbf k_1$)} \\
> \ddot\theta &= 0, \qquad F_{Qy} = F_{Py} = F_{Ij} = Y = M_x = 0 \quad &\text{(the bracket is positive for $0 \lt \beta \lt \pi/2$)} \\
> N_I &= \frac{2mg + F_{It}\cos\beta}{\sin\beta} \quad &\text{(cone, $\mathbf k_1$)} \\
> F_{Qx} &= F_{It} - F_{Pz} + \frac45 mR\dot\theta^2 \quad &\text{(ball, moment along $\mathbf j_1$)} \\
> N_Q &= mg + N_I\sin\beta - F_{It}\cos\beta - F_{Pz} = 3mg - F_{Pz} \quad &\text{(ball, $\mathbf k_1$)} \\
> N_P &= F_{Qx} + N_I\cos\beta + F_{It}\sin\beta + 2mR\dot\theta^2 = \frac{14}{5} mR\dot\theta^2 + 2mg\cot\beta + F_{It}\left(1 + \frac{1}{\sin\beta}\right) - F_{Pz} \quad &\text{(ball, $\mathbf i_1$; $\cos^2\beta + \sin^2\beta = 1$)} \\
> X &= N_I\cos\beta + F_{It}\sin\beta = 2mg\cot\beta + \frac{F_{It}}{\sin\beta} \quad &\text{(cone, $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta = 0; \qquad 14 \text{ unknowns},\ 12 \text{ independent equations}: \ F_{It} \text{ and } F_{Pz} \text{ stay free (two-parameter family)}}$$
>
> **Units:** N for every reaction; $[\mathrm{T^{-2}}]$ for the second rate
> **Meaning:** the motion is determined (a constant rate of $\theta$, hence of $\phi$), the reactions are not. A value of $F_{Pz}$ adds at $P$ the force $F_{Pz}$ times the sum of $\mathbf i_1$ and $\mathbf k_1$ and at $Q$ the opposite force: a pair along the chord $PQ$ that squeezes or stretches the ball with no resultant and no moment. A value of $F_{It}$ adds at $I$ a horizontal push along $\mathbf i_1$ of size $F_{It}$ over the sine of $\beta$, taken by the wall at $P$ and the friction at $Q$ on the ball, and by the joint on the cone. Rigid bodies cannot tell these preloads apart: the problem is undetermined. Under the other reading of the support (cone held axially), the axial force adds a third free unknown.

> [!derivation] Part (f): check by the energy theorem
> **Law:** power of the forces on each body; equal velocities at a rolling contact; energy theorem
> **Source:** Notes.pdf, Eq. 12.29; Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 13.2; Notes.pdf, Eq. 13.5
>
> $$\begin{aligned}
> \dot W^{Q} + \dot W^{P} &= \mathbf F_Q\cdot\mathbf 0 + \mathbf F_P\cdot\mathbf 0 = 0 \quad &\text{(no slip on the frame at rest)} \\
> \dot W^{I} &= \mathbf F_I\cdot\mathbf v_0^{I(b)} - \mathbf F_I\cdot\mathbf v_0^{I(c)} = 0 \quad &\text{(the pair acts on points with equal velocities, part (d))} \\
> \dot W^{\mathrm{joint}} &= \left(X\,\mathbf i_1 + Y\,\mathbf j_1\right)\cdot\mathbf 0 + \left(M_x\,\mathbf i_1 + M_y\,\mathbf j_1\right)\cdot\dot\phi\,\mathbf k_1 = 0 \quad &\text{(Eq. 12.29 at $G$, at rest; moment normal to $\mathbf k_1$)} \\
> \dot W^{g} &= -mg\,\mathbf k_1\cdot\mathbf v_0^A - 2mg\,\mathbf k_1\cdot\mathbf 0 = -mg\,\mathbf k_1\cdot 2R\dot\theta\,\mathbf j_1 = 0 \quad &\text{(weights; $A$ moves horizontally)} \\
> \frac{dT}{dt} &= \frac65 mR^2\left(3 + \kappa^2\right)\cdot 2\dot\theta\ddot\theta = 0 \quad &\text{(Eq. 12.30: the total power is zero; chain rule)}
> \end{aligned}$$
>
> $$\boxed{\dot\theta\,\ddot\theta = 0 \;\Rightarrow\; \ddot\theta = 0 \text{ while the bearing turns}}$$
>
> **Units:** W in the powers
> **Meaning:** no force does work, so the kinetic energy and with it the rate of $\theta$ are constant: the same result as the out-of-plane group, by a second route.

#### Part (g): maximum rate without slip

> [!derivation] Part (g): reactions at a constant rate and the limit of the friction at Q
> **Law:** the equations of part (f) with the two assumptions of the statement; Coulomb's law of friction without slip
> **Source:** Notes.pdf, Sec. 13.2; Notes.pdf, Sec. 6.6; Notes.pdf, Eq. 12.13
>
> The cone turns at a constant rate, so by part (d) the second rate of $\theta$ is zero; a torque $\Gamma\,\mathbf k_0$ from whatever keeps that rate is added to the cone, and its axial equation reads zero equal to $\Gamma$ minus $R(2 - \cos\beta)F_{Ij}$. The statement sets to zero the components of the friction at $P$ and at $I$ in the plane $Ox_1z_1$, which are $F_{Pz}$ and $F_{It}$: exactly the two free unknowns of part (f).
>
> $$\begin{aligned}
> F_{Ij}\left(1 + \sin\beta + \cos\beta\right) &= \frac{18}{5} mR\cdot 0 = 0 \;\Rightarrow\; F_{Ij} = F_{Qy} = F_{Py} = 0, \quad \Gamma = 0 \quad &\text{(out-of-plane group of the ball, previous box)} \\
> N_I &= \frac{2mg}{\sin\beta}, \qquad X = 2mg\cot\beta \quad &\text{(cone, with $F_{It}$ zero)} \\
> F_{Qx} &= \frac45 mR\dot\theta^2, \qquad N_Q = 3mg \quad &\text{(ball, with $F_{It}$ and $F_{Pz}$ zero)} \\
> N_P &= \frac{14}{5} mR\dot\theta^2 + 2mg\cot\beta \quad &\text{(ball, $\mathbf i_1$)} \\
> \left|\mathbf F_Q^{\mathrm{fr}}\right| &= \sqrt{F_{Qx}^2 + F_{Qy}^2} = \frac45 mR\dot\theta^2 \le \mu N_Q = 3\mu mg \quad &\text{(Coulomb at $Q$)} \\
> \dot\theta^2 &\le \frac{15\,\mu g}{4R} \quad &\text{(divide by $4mR/5$)}
> \end{aligned}$$
>
> $$\boxed{\dot\theta_{\max} = \sqrt{\frac{15\,\mu g}{4R}}}$$
>
> **Units:** $\sqrt{[\mathrm{L\,T^{-2}}]/[\mathrm L]} = [\mathrm{T^{-1}}]$
> **Meaning:** the friction at $P$ and at $I$ is zero, below any limit, and the three normal forces are positive for $0 \lt \beta \lt \pi/2$, so contact is kept and only $Q$ can slip. There the friction, along plus $\mathbf i_1$ (outwards), supplies the moment along minus $\mathbf j_1$ that turns the angular momentum of the ball with the meridian plane; it grows with the square of the rate of $\theta$, while the normal force at $Q$ stays at the weight of the ball plus that of the cone. No torque is needed to keep the cone turning.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Degrees of freedom | $\mu \to 0$: five ($\theta$, three angles of the ball, $\phi$). $\mu \to \infty$: one ($\theta$); the no-slip conditions are integrable |
| (b) Kinematics of $A$ | $\mathbf r_0^A = 2R\,\mathbf i_1$, $\mathbf v_0^A = 2R\dot\theta\,\mathbf j_1$, $\mathbf a_0^A = -2R\dot\theta^2\,\mathbf i_1 + 2R\ddot\theta\,\mathbf j_1$, with $\mathbf i_1 = \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0$, $\mathbf j_1 = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0$ |
| (c) IAR, angular velocity and acceleration | IAR: the line $PQ$, through $Q$ along $\mathbf i_1 + \mathbf k_1$; $\boldsymbol\omega_{b0} = -2\dot\theta(\mathbf i_1 + \mathbf k_1)$; $\boldsymbol\alpha_{b0} = -2\ddot\theta(\mathbf i_1 + \mathbf k_1) - 2\dot\theta^2\,\mathbf j_1$ |
| (d) Relation of the rates | $\dot\phi = \dfrac{2(1 + \sin\beta + \cos\beta)}{2 - \cos\beta}\,\dot\theta$ |
| (e) Forces on the ball | $-mg\,\mathbf k_1$ at $A$; $\mathbf F_Q = F_{Qx}\mathbf i_1 + F_{Qy}\mathbf j_1 + N_Q\mathbf k_1$ at $Q$; $\mathbf F_P = -N_P\mathbf i_1 + F_{Py}\mathbf j_1 + F_{Pz}\mathbf k_1$ at $P$; $\mathbf F_I = N_I(\cos\beta\,\mathbf i_1 - \sin\beta\,\mathbf k_1) + F_{Ij}\mathbf j_1 + F_{It}(\sin\beta\,\mathbf i_1 + \cos\beta\,\mathbf k_1)$ at $I$; no contact torques |
| (f) Equations and indeterminacy | 12 equations (ball and cone) for 14 unknowns; $\ddot\theta = 0$, $F_{Qy} = F_{Py} = F_{Ij} = 0$; $F_{It}$ and $F_{Pz}$ free, the rest as in the box of part (f) |
| (g) Maximum rate without slip | $\dot\theta_{\max} = \sqrt{15\mu g/(4R)}$, with $N_Q = 3mg$, $F_{Qx} = \tfrac45 mR\dot\theta^2$, $N_I = 2mg/\sin\beta$, $N_P = \tfrac{14}{5}mR\dot\theta^2 + 2mg\cot\beta$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked).

**Limiting cases and consistency:**

* **Cylindrical inner race.** With $\beta$ tending to zero the cone becomes a cylinder of radius $R$ touching the ball at the height of $A$; part (d) then gives a ratio of 4 between the rates, the classic ball bearing: the inner race point at $I$ moves at twice the speed of the centre of the ball, whose speed is $2R$ times the rate of $\theta$.
* **Ratio of the rates.** For $\beta$ equal to 30 degrees, $\kappa$ is about 4.17 (recomputed in part (d)); it is positive for every half-angle between 0 and a right angle, so the cone and the centre of the ball always turn in the same sense.
* **Free motion.** Both the out-of-plane group and the energy theorem give a constant rate of $\theta$ when no torque acts on the cone.
* **Vertical balance in part (g).** The bottom carries $3mg$, the weight of the ball and of the cone: the joint has no axial force, so the cone weighs on the ball and the ball on the bottom.
* **Dimensions.** Every force term is a mass times $R$ times a squared rate or a mass times $g$; every moment has one more length.

> [!example] Interactive simulator
> sim: {"archetype": "rb-gyro-multibody", "title": "Ball rolling between the cone and the frame (RB-31)", "intro": "Sample values: m = 1 kg, R = 1 m, β = 30° (as in the limiting cases), μ = 0.5, g = 9.81 m/s² and the sample rate θ̇ = 1 rad/s, with θ = 0. O is on the common axis at the height of the centre of the ball; the axle of the archetype is the line OA (labelled O to G: the point labelled G is the centre A of the ball), of length 2R, and the disk drawn is the equator of the ball normal to OA. The archetype uses 3-1-3 angles: the line OA is reached with precession θ + 90° and nutation 90°, so the first slider shows θ + 90°. Its three rates are entered so that the drawn ω is the angular velocity of part (c), −2θ̇ (i1 + k1); its dashed line passes through O, parallel to the true instantaneous axis, which is the line PQ (orange arrow from Q). The blue arrows go from A to the contact points Q, P and I. The cone and the frame are not drawn. H is the angular momentum of the ball about A, (2/5) m R² ω.", "params": {"L": 2.0, "a": 1.0, "arm": 0, "floor": 0, "psidot": -2.0, "thetadot": 0, "phidot": -2.0, "I3": 0.4, "I1": 0.4, "extent": 3.4, "Rb": 1.0, "m": 1.0, "beta": 30.0, "mu": 0.5, "thd": 1.0, "g": 9.81}, "defaults": {"psi": 90, "theta": 90, "phi": 0}, "sliders": {"psi": {"label": "θ + 90° (as precession)"}, "theta": {"label": "OA horizontal, 90° (as nutation)"}}, "readouts": [{"label": "Angle θ of the statement", "expr": "deg(psi - pi/2)", "unit": "deg", "digits": 1}, {"label": "(d) κ = 2(1 + sin β + cos β)/(2 − cos β)", "expr": "2*(1 + sin(rad(beta)) + cos(rad(beta)))/(2 - cos(rad(beta)))", "unit": "", "digits": 4}, {"label": "(d) φ̇ = κ θ̇", "expr": "2*(1 + sin(rad(beta)) + cos(rad(beta)))/(2 - cos(rad(beta)))*thd", "unit": "rad/s", "digits": 4}, {"label": "(b) |v_A| = 2R θ̇", "expr": "2*Rb*abs(thd)", "unit": "m/s", "digits": 4}, {"label": "(b) |a_A| = 2R θ̇² (θ̈ = 0)", "expr": "2*Rb*thd^2", "unit": "m/s²", "digits": 4}, {"label": "(c) ω · i1 = −2θ̇", "expr": "-2*thd", "unit": "rad/s", "digits": 4}, {"label": "(c) ω · k1 = −2θ̇", "expr": "-2*thd", "unit": "rad/s", "digits": 4}, {"label": "(c) |ω| = 2√2 θ̇", "expr": "2*sqrt(2)*abs(thd)", "unit": "rad/s", "digits": 4}, {"label": "(c) α · j1 = −2θ̇² (θ̈ = 0)", "expr": "-2*thd^2", "unit": "rad/s²", "digits": 4}, {"label": "T = (6/5) m R² (3 + κ²) θ̇²", "expr": "1.2*m*Rb^2*(3 + (2*(1 + sin(rad(beta)) + cos(rad(beta)))/(2 - cos(rad(beta))))^2)*thd^2", "unit": "J", "digits": 4}, {"label": "(g) θ̇_max = √(15 μ g / (4R))", "expr": "sqrt(15*mu*g/(4*Rb))", "unit": "rad/s", "digits": 4}, {"label": "(g) N_Q = 3 m g", "expr": "3*m*g", "unit": "N", "digits": 4}, {"label": "(g) F_Qx = (4/5) m R θ̇²", "expr": "0.8*m*Rb*thd^2", "unit": "N", "digits": 4}, {"label": "(g) N_I = 2 m g / sin β", "expr": "2*m*g/sin(rad(beta))", "unit": "N", "digits": 4}, {"label": "(g) N_P = (14/5) m R θ̇² + 2 m g cot β", "expr": "2.8*m*Rb*thd^2 + 2*m*g/tan(rad(beta))", "unit": "N", "digits": 4}, {"label": "r_I · i1 = R (2 − cos β)", "expr": "Rb*(2 - cos(rad(beta)))", "unit": "m", "digits": 4}], "vectors": [{"label": "Q", "at": ["xG", "yG", "0"], "comp": ["0", "0", "-Rb"], "scale": 1, "cls": "m3-b1"}, {"label": "P", "at": ["xG", "yG", "0"], "comp": ["Rb*sin(psi)", "Rb*(-cos(psi))", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "I", "at": ["xG", "yG", "0"], "comp": ["-Rb*cos(rad(beta))*sin(psi)", "-Rb*cos(rad(beta))*(-cos(psi))", "Rb*sin(rad(beta))"], "scale": 1, "cls": "m3-b1"}, {"label": "PQ", "at": ["xG", "yG", "-Rb"], "comp": ["1.6*Rb*sin(psi)", "1.6*Rb*(-cos(psi))", "1.6*Rb"], "scale": 1, "cls": "m3-acc"}]}

---

