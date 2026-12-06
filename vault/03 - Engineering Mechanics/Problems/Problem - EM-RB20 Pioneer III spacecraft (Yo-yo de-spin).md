---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-20
title: "Problem RB-20: Pioneer III spacecraft (Yo-yo de-spin)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-20: Pioneer III spacecraft (Yo-yo de-spin)"
heading_solution: "Problem RB-20: Pioneer III spacecraft (Yo-yo de-spin)"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-20: Pioneer III spacecraft (Yo-yo de-spin)

## Statement

The Pioneer III lunar probe is an axisymmetric space vehicle, as shown in the figure. The mass of the probe is $m$, radius is $R$, and moment of inertia with respect to the axis of symmetry is $I$. It is launched with an initial constant spin rate $\omega_0$. By using a yo-yo with two weights of mass $m/2$ each, it is desired to reduce the spin rate to $\omega_f$. Each mass is connected to the spacecraft by a cord, as shown in the figure for one of the mass [sic]. The cords are attached to the spacecraft at $H$ and $H'$. Both masses are released simultaneously by explosive bolts, so that the cords unwrap in the manner shown in the figure. In doing so, the points of tangency, $T$ and $T'$, move around the circumference towards $H$ and $H'$ (respectively). When $T$ and $T'$ reach the hinges $H$ and $H'$, the cords are automatically released from the spacecraft. The gravitational interaction with all celestial bodies (Sun, Earth, etc.) may be considered negligible.

![[attachments/EM/T8-RB20-figure.png]]
*Figure: Photograph of the Pioneer III probe, a cone-shaped axisymmetric body with a ring of yo-yo masses below it. Source: Problems.pdf, p. 50.*

![[attachments/EM/T8-RB20-figure-b.png]]
*Figure: Top view of the probe with its centre $G$, the cords at $H$ and $H'$, the points of tangency $T$, the yo-yo masses $m/2$ at $A$ and $A'$, the point $P$ with position $\mathbf r$ and velocity $\mathbf v$, the radius $R$, the angle $\phi$ and the spin $\omega$. Source: Problems.pdf, p. 50.*

* **(a)** Analyze the motion after the release of the yo-yo masses and compute the evolution of the probe's angular velocity as function of time.
* **(b)** In order to obtain the desired final angular velocity, what is the required length of the cord that joins the yo-yo masses and the probe?
* **(c)** Compute the evolution of the tension in the cord as function of time.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** three bodies in free space. The probe, an axisymmetric rigid body of mass $m$, radius $R$ and moment of inertia $I$ about its axis of symmetry, with centre $G$; two yo-yo masses of $m/2$ each, modelled as particles $P$ and $P'$; two massless, inextensible cords, wound on the rim of the probe, attached to it at $H$ and $H'$. No external force acts (gravity negligible).
* **Plane of the motion:** the spin axis of the probe is normal to the plane of the figure and the masses move in that plane, so the motion is planar.
* **Inertial frame:** $S_0\{G; \mathcal B_0\}$, with $\mathbf i_0$, $\mathbf j_0$ in the plane of the figure and $\mathbf k_0$ out of the paper (⊙) along the spin axis. Its origin is the position of $G$, which is shown below to stay at rest.
* **Probe frame:** $S_1\{G; \mathcal B_1\}$, attached to the probe, with $\mathbf i_1$ along $GA$, the radius through the point $A$ of the rim where the mass sat before the release (the axes $x$, $y$ of the figure), and $\mathbf j_1$ normal to it. The angle $\theta$ goes from $\mathbf i_0$ to $\mathbf i_1$ about $\mathbf k_0$; the spin of the statement is the rate of $\theta$, with the initial value $\omega_0$.
* **Cord basis:** $\mathcal B_2\{\mathbf e_r, \mathbf e_t, \mathbf k_0\}$, with $\mathbf e_r$ along $GT$ (the radius to the point of tangency $T$) and $\mathbf e_t$ tangent to the rim at $T$, counterclockwise. The angle $\phi$ goes from $\mathbf i_1$ to $\mathbf e_r$ about $\mathbf k_0$, measured in the probe, as in the figure.
* **Senses, read from the figure (the velocity arrow drawn at $P$ in the statement is only schematic: the true velocity has a radial part from the winding):** the cord is wound counterclockwise from $A$ over the top towards $H$, the point $T$ moves counterclockwise from $A$ towards $H$, and the straight part of the cord leaves $T$ in the clockwise tangent direction, towards $P$ (the figure, with $T$ at about 70 degrees, puts $P$ at about 1.5 $R$ to the right and 0.5 $R$ up, which the position vector below reproduces). With this winding the cord pulls the rim clockwise, so it slows the probe only if the spin is counterclockwise: the spin is read as counterclockwise (rate of $\theta$ positive). The mirror reading (cord and spin both clockwise) changes the sign of every angle and leaves every magnitude unchanged.
* **Degrees of freedom:** the planar probe has three coordinates and each particle two (seven); each taut cord leaves its particle on the curve given by its angle of tangency, one condition per cord. **Five degrees of freedom**: the two coordinates of $G$, $\theta$ and the two angles of tangency. Both masses are released at the same instant from diametrically opposite points with equal cords, and the motion considered is the symmetric one, in which $P'$ is the image of $P$ by the half-turn about $G$ (it satisfies every equation below, written once for $P$); then the two angles of tangency are equal to $\phi$, $G$ stays at rest (shown in the next sections) and **two coordinates remain**, $\theta$ and $\phi$.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the probe | $m$ | kg |
| Radius of the probe (rim on which the cords are wound) | $R$ | m |
| Moment of inertia of the probe about its axis | $I$ | kg m$^2$ |
| Mass of each yo-yo weight | $m/2$ | kg |
| Initial spin, desired final spin | $\omega_0$, $\omega_f$ | rad/s |
| Length of each cord (unknown of part (b)) | $L$ | m |
| Tension of each cord (unknown of part (c)) | $T_c \ge 0$ | N |
| Ratio used by the key | $K$, equal to $mR^2/(I + mR^2)$ | - |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb20-bases.svg]]

> [!derivation] Probe basis and cord basis: two rotations about k0
> **Law:** simple rotations about the third axis; right-hand rule; additivity of angular velocities; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 3.14; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 12]
>
> View of the plane of the figure with $\mathbf k_0$ out of the paper (⊙): positive angles turn counterclockwise. $\mathbf i_1$ is $\mathbf i_0$ turned by $\theta$: hypotenuse 1, adjacent leg along $\mathbf i_0$ (cosine), opposite leg along $\mathbf j_0$ (sine). $\mathbf j_1$ is $\mathbf j_0$ turned by $\theta$: adjacent leg along $\mathbf j_0$ (cosine); the counterclockwise turn carries the tip of $\mathbf j_0$ to the left, towards minus $\mathbf i_0$, which is the minus sign. The cord basis is the probe basis turned by $\phi$ in the same way.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_0$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf e_r &= \cos\phi\,\mathbf i_1 + \sin\phi\,\mathbf j_1, \qquad \mathbf e_t = -\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1 \quad &\text{(same triangles with $\phi$; same matrix with $\phi$ in place of $\theta$)} \\
> \boldsymbol\omega_{10} &= \dot\theta\,\mathbf k_0, \qquad \boldsymbol\omega_{21} = \dot\phi\,\mathbf k_0, \qquad \boldsymbol\omega_{20} = \boldsymbol\omega_{21} + \boldsymbol\omega_{10} = \left(\dot\theta + \dot\phi\right)\mathbf k_0 \quad &\text{(rates along the common axis; Eq. 3.14)} \\
> \dot{\mathbf e}_r &= \left(\dot\theta + \dot\phi\right)\mathbf k_0\times\mathbf e_r = \left(\dot\theta + \dot\phi\right)\mathbf e_t, \qquad \dot{\mathbf e}_t = \left(\dot\theta + \dot\phi\right)\mathbf k_0\times\mathbf e_t = -\left(\dot\theta + \dot\phi\right)\mathbf e_r \quad &\text{(Poisson in $S_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_r = \cos\phi\,\mathbf i_1 + \sin\phi\,\mathbf j_1, \quad \mathbf e_t = -\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1, \quad \dot{\mathbf e}_r = \left(\dot\theta + \dot\phi\right)\mathbf e_t, \quad \dot{\mathbf e}_t = -\left(\dot\theta + \dot\phi\right)\mathbf e_r}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** the absolute angle of the radius to the point of tangency is the sum of $\theta$ and $\phi$, so the cord basis turns with the sum of the two rates.

![[attachments/EM-SOL/rb20-involute.svg]]

> [!derivation] Position, velocity and acceleration of the yo-yo mass P
> **Law:** position as a sum of segments (taut, inextensible cord leaving the rim tangentially); product rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 9.4; Notes.pdf, Sec. 13.1
>
> The cord was wound on the rim from $A$; the free part, from $T$ to $P$, is straight and tangent to the rim at $T$, and its length is the unwound arc from $A$ to $T$, of length $R$ times $\phi$ (inextensible cord). The triangle $GTP$ has its right angle at $T$, the leg $R$ along $\mathbf e_r$, the leg of length $R\phi$ along minus $\mathbf e_t$, and the hypotenuse $GP$. The probe point at $T$ moves with the probe.
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{GT} + \overrightarrow{TP} = R\,\mathbf e_r - R\phi\,\mathbf e_t \quad &\text{(sum of segments; $G$ at rest at the origin)} \\
> \left|\mathbf r_0^P\right| &= R\sqrt{1 + \phi^2} \quad &\text{(Pythagoras in the triangle $GTP$)} \\
> \mathbf v_0^P &= R\,\dot{\mathbf e}_r - R\dot\phi\,\mathbf e_t - R\phi\,\dot{\mathbf e}_t \quad &\text{(product rule; $R$ constant)} \\
> &= R\left(\dot\theta + \dot\phi\right)\mathbf e_t - R\dot\phi\,\mathbf e_t + R\phi\left(\dot\theta + \dot\phi\right)\mathbf e_r = R\phi\left(\dot\theta + \dot\phi\right)\mathbf e_r + R\dot\theta\,\mathbf e_t \quad &\text{(Poisson; collect)} \\
> \mathbf a_0^P &= R\left[\dot\phi\left(\dot\theta + \dot\phi\right) + \phi\left(\ddot\theta + \ddot\phi\right)\right]\mathbf e_r + R\phi\left(\dot\theta + \dot\phi\right)\dot{\mathbf e}_r + R\ddot\theta\,\mathbf e_t + R\dot\theta\,\dot{\mathbf e}_t \quad &\text{(product rule on each term)} \\
> &= R\left[\left(\dot\phi - \dot\theta\right)\left(\dot\theta + \dot\phi\right) + \phi\left(\ddot\theta + \ddot\phi\right)\right]\mathbf e_r + R\left[\phi\left(\dot\theta + \dot\phi\right)^2 + \ddot\theta\right]\mathbf e_t \quad &\text{(Poisson; collect)} \\
> \mathbf v_0^{T(\text{probe})} &= \dot\theta\,\mathbf k_0\times R\,\mathbf e_r = R\dot\theta\,\mathbf e_t \quad &\text{(velocity field of the probe from $G$, Eq. 9.3)} \\
> \mathbf v_0^P - \mathbf v_0^{T(\text{probe})} &= R\phi\left(\dot\theta + \dot\phi\right)\mathbf e_r \quad &\text{(difference: normal to the cord)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = R\,\mathbf e_r - R\phi\,\mathbf e_t, \quad \mathbf v_0^P = R\phi\left(\dot\theta + \dot\phi\right)\mathbf e_r + R\dot\theta\,\mathbf e_t, \quad \mathbf a_0^P = R\left[\left(\dot\phi - \dot\theta\right)\left(\dot\theta + \dot\phi\right) + \phi\left(\ddot\theta + \ddot\phi\right)\right]\mathbf e_r + R\left[\phi\left(\dot\theta + \dot\phi\right)^2 + \ddot\theta\right]\mathbf e_t}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm L][\mathrm{T^{-1}}]$; $[\mathrm L][\mathrm{T^{-2}}]$ in every term
> **Meaning:** relative to the probe, $P$ moves on the involute of the rim. Along the cord ($\mathbf e_t$) the mass and the probe point at $T$ have the same velocity, as an inextensible cord requires; their relative velocity is normal to the cord. At the release the angle $\phi$ is zero and the velocity of $P$ is the rim velocity, whatever the rate of $\phi$.

### Center of Mass and Inertia Tensor

> [!derivation] Centre of mass of the system and rotational inertia
> **Law:** definition of the centre of mass of a system; moment of inertia of particles; symmetry of the probe
> **Source:** Notes.pdf, Eq. 13.11; Notes.pdf, Eq. 10.9; Notes.pdf, Eq. 10.5
>
> The probe is axisymmetric: its centre of mass is $G$, on the axis $\mathbf k_0$, which is a principal axis with the moment $I$ (datum). In the symmetric motion the position of $P'$ from $G$ is minus that of $P$. The masses are particles: they have no inertia about their own centre.
>
> $$\begin{aligned}
> \left(m + \frac m2 + \frac m2\right)\mathbf r_0^{C} &= m\,\mathbf r_0^G + \frac m2\left(\mathbf r_0^G + \mathbf r_G^P\right) + \frac m2\left(\mathbf r_0^G - \mathbf r_G^P\right) \quad &\text{(Eq. 13.11 with the three parts)} \\
> \mathbf r_0^{C} &= \mathbf r_0^G \quad &\text{(the two terms in $\mathbf r_G^P$ cancel; divide by $2m$)} \\
> I_{\text{masses}}(t = 0) &= \frac m2 R^2 + \frac m2 R^2 = mR^2 \quad &\text{(Eq. 10.9 for two particles at the distance $R$ from the axis)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^{C} = \mathbf r_0^G, \qquad I_{\text{probe}} = I, \qquad I_{\text{masses}}(t = 0) = mR^2}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm{M\,L^2}]$
> **Meaning:** the centre of mass of the whole system is the centre of the probe at every instant of the symmetric motion; before the release the system turns as one body with the moment $I$ plus $mR^2$, the sum that appears in the key.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momenta and kinetic energy of the system
> **Law:** linear momentum from the centre of mass; angular momentum of a body about its centre of mass and of a particle about a point; kinetic energy (Koenig) and kinetic energy of a particle
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 13.12
>
> The probe turns about its principal axis $\mathbf k_0$ with $\boldsymbol\omega_{10}$; each mass contributes the moment of its momentum about $G$, and $P'$ contributes the same as $P$ (both its position and its velocity are reversed).
>
> $$\begin{aligned}
> \mathbf p_0 &= 2m\,\mathbf v_0^{C} = 2m\,\mathbf v_0^G \quad &\text{(Eq. 11.3 for the system; previous box)} \\
> \mathbf r_0^P\times\mathbf v_0^P &= \begin{vmatrix} \mathbf e_r & \mathbf e_t & \mathbf k_0 \cr R & -R\phi & 0 \cr R\phi\left(\dot\theta + \dot\phi\right) & R\dot\theta & 0 \end{vmatrix} = \left[R^2\dot\theta + R^2\phi^2\left(\dot\theta + \dot\phi\right)\right]\mathbf k_0 \quad &\text{(expand along the first row)} \\
> \mathbf H_G &= I\dot\theta\,\mathbf k_0 + 2\cdot\frac m2\,\mathbf r_0^P\times\mathbf v_0^P = \left[\left(I + mR^2\right)\dot\theta + mR^2\phi^2\left(\dot\theta + \dot\phi\right)\right]\mathbf k_0 \quad &\text{(Eq. 11.12 for the probe; two equal particle terms)} \\
> \left(v_0^P\right)^2 &= R^2\phi^2\left(\dot\theta + \dot\phi\right)^2 + R^2\dot\theta^2 \quad &\text{($\mathbf e_r$ and $\mathbf e_t$ orthonormal)} \\
> T_0 &= \frac12\,I\dot\theta^2 + 2\cdot\frac12\cdot\frac m2\left(v_0^P\right)^2 = \frac12\left(I + mR^2\right)\dot\theta^2 + \frac12\,mR^2\phi^2\left(\dot\theta + \dot\phi\right)^2 \quad &\text{(Eq. 11.31 with $G$ at rest; two particles)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_G = \left[\left(I + mR^2\right)\dot\theta + mR^2\phi^2\left(\dot\theta + \dot\phi\right)\right]\mathbf k_0, \qquad T_0 = \frac12\left(I + mR^2\right)\dot\theta^2 + \frac12\,mR^2\phi^2\left(\dot\theta + \dot\phi\right)^2}$$
>
> **Units:** kg m$^2$/s; J
> **Meaning:** as the cords unwind, the masses move out and their share of the angular momentum grows with the square of $\phi$; since the total does not change (next section), the probe's own share, and so its spin, must decrease.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb20-exploded.svg]]

The exploded view cuts each cord at the probe. A cord is massless and straight between $T$ and $P$, so it transmits the same tension $T_c$ along its own direction to both ends: on the mass it pulls towards $T$, along $\mathbf e_t$; on the probe it pulls at $T$ towards $P$, along minus $\mathbf e_t$. For the image cord, $T'$ is minus $R\,\mathbf e_r$ and the cord direction is reversed.

| Load | Body | Point | Expression | Kind |
| :--- | :--- | :--- | :--- | :--- |
| Cord 1 on the probe | probe | $T$, at $R\,\mathbf e_r$ from $G$ | $-T_c\,\mathbf e_t$ | constraint (pair) |
| Cord 2 on the probe | probe | $T'$, at $-R\,\mathbf e_r$ from $G$ | $T_c\,\mathbf e_t$ | constraint (pair) |
| Cord 1 on the mass | $P$ | $P$ | $T_c\,\mathbf e_t$ | constraint (pair) |
| Cord 2 on the mass | $P'$ | $P'$ | $-T_c\,\mathbf e_t$ | constraint (pair) |
| Gravity | all | - | negligible (statement) | - |

> [!derivation] Equations of the probe (force, and moment about its centre G)
> **Law:** Newton's second law for the centre of mass; moment equation about the centre of mass; moments by determinants expanded along the first row
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.9
>
> The pole $G$ is the centre of mass of the probe, so the pole term of Eq. 12.13 vanishes. The probe turns about its fixed principal axis $\mathbf k_0$, so its angular momentum is $I$ times the rate of $\theta$ along $\mathbf k_0$ and its derivative is $I$ times the second rate.
>
> $$\begin{aligned}
> m\,\mathbf a_0^G &= -T_c\,\mathbf e_t + T_c\,\mathbf e_t = \mathbf 0 \quad &\text{(Eq. 12.8; the two cord forces cancel)} \\
> \mathbf M_G &= R\,\mathbf e_r\times\left(-T_c\,\mathbf e_t\right) + \left(-R\,\mathbf e_r\right)\times T_c\,\mathbf e_t = \begin{vmatrix} \mathbf e_r & \mathbf e_t & \mathbf k_0 \cr R & 0 & 0 \cr 0 & -T_c & 0 \end{vmatrix} + \begin{vmatrix} \mathbf e_r & \mathbf e_t & \mathbf k_0 \cr -R & 0 & 0 \cr 0 & T_c & 0 \end{vmatrix} = -2RT_c\,\mathbf k_0 \quad &\text{(expand along the first row)} \\
> I\ddot\theta\,\mathbf k_0 &= -2RT_c\,\mathbf k_0 \quad &\text{(Eq. 12.13 about $G$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^G = \mathbf 0, \qquad I\ddot\theta = -2RT_c}$$
>
> **Units:** N; N m
> **Meaning:** the centre of the probe does not accelerate, so with $G$ initially at rest it stays at rest, as assumed in the position vector. Each taut cord pulls the rim clockwise with the arm $R$: the spin decreases while the tension is positive.

> [!derivation] Equations of the yo-yo mass P
> **Law:** Newton's second law for a particle
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 13.10
>
> $$\begin{aligned}
> \frac m2\,\mathbf a_0^P &= T_c\,\mathbf e_t \quad &\text{(the cord is the only force)} \\
> \frac m2\,R\left[\left(\dot\phi - \dot\theta\right)\left(\dot\theta + \dot\phi\right) + \phi\left(\ddot\theta + \ddot\phi\right)\right] &= 0 \quad &\text{(component along $\mathbf e_r$; acceleration box)} \\
> \frac m2\,R\left[\phi\left(\dot\theta + \dot\phi\right)^2 + \ddot\theta\right] &= T_c \quad &\text{(component along $\mathbf e_t$)}
> \end{aligned}$$
>
> $$\boxed{\left(\dot\phi - \dot\theta\right)\left(\dot\theta + \dot\phi\right) + \phi\left(\ddot\theta + \ddot\phi\right) = 0, \qquad T_c = \frac{mR}{2}\left[\phi\left(\dot\theta + \dot\phi\right)^2 + \ddot\theta\right]}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ in the first equation; N in the second
> **Meaning:** with the probe equation, three equations for three unknowns ($\theta$, $\phi$ and $T_c$); the equations of $P'$ are the same, by the symmetry.

> [!derivation] Combination: conservation of the angular momentum about G
> **Law:** elimination of the tension between the probe and the mass; product rule
> **Source:** Notes.pdf, Sec. 13.4; Notes.pdf, Eq. 13.12; Notes.pdf, Eq. 12.13
>
> Write $\Omega$ for the sum of the rates of $\theta$ and $\phi$ (the absolute rate of the cord basis). The radial equation of the mass, multiplied by $\phi$, gives the square of $\phi$ times the rate of $\Omega$.
>
> $$\begin{aligned}
> I\ddot\theta &= -2R\cdot\frac{mR}{2}\left(\phi\,\Omega^2 + \ddot\theta\right) \;\Rightarrow\; \left(I + mR^2\right)\ddot\theta + mR^2\phi\,\Omega^2 = 0 \quad &\text{(probe equation with the tangential equation of the mass)} \\
> \phi^2\dot\Omega &= -\phi\left(\dot\phi - \dot\theta\right)\Omega \quad &\text{(radial equation of the mass times $\phi$)} \\
> \frac{d}{dt}\left(\phi^2\Omega\right) &= 2\phi\dot\phi\,\Omega + \phi^2\dot\Omega = 2\phi\dot\phi\,\Omega - \phi\dot\phi\,\Omega + \phi\dot\theta\,\Omega = \phi\,\Omega^2 \quad &\text{(product rule; previous row; collect)} \\
> \frac{d}{dt}\left[\left(I + mR^2\right)\dot\theta + mR^2\phi^2\Omega\right] &= \left(I + mR^2\right)\ddot\theta + mR^2\phi\,\Omega^2 = 0 \quad &\text{(first row)} \\
> \left[H_G\right]_0^t &= 0 \;\Rightarrow\; H_G(t) = H_G(0) \quad &\text{(integrate from 0 to $t$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\left(I + mR^2\right)\dot\theta + mR^2\phi^2\left(\dot\theta + \dot\phi\right) = H_G(0)}$$
>
> **Units:** kg m$^2$/s
> **Meaning:** the bracket is the angular momentum of the previous section: the equations of the parts reproduce the conservation that Eq. 13.12 gives directly for the whole system, on which no external moment acts and whose centre of mass $G$ is at rest (no pole term).

> [!derivation] Combination: conservation of the kinetic energy
> **Law:** probe equation times the rate of $\theta$ plus the mass equations; product rule; Barrow's rule
> **Source:** Notes.pdf, Eq. 12.30; Notes.pdf, Sec. 13.4
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\phi^2\Omega^2\right) &= 2\phi\dot\phi\,\Omega^2 + 2\phi^2\Omega\dot\Omega = 2\phi\dot\phi\,\Omega^2 - 2\phi\left(\dot\phi - \dot\theta\right)\Omega^2 = 2\phi\dot\theta\,\Omega^2 \quad &\text{(product rule; radial equation times $\phi$)} \\
> \frac{d}{dt}\left[\left(I + mR^2\right)\dot\theta^2 + mR^2\phi^2\Omega^2\right] &= 2\dot\theta\left[\left(I + mR^2\right)\ddot\theta + mR^2\phi\,\Omega^2\right] = 0 \quad &\text{(chain rule; first row of the previous box)} \\
> \left[T_0\right]_0^t &= 0 \;\Rightarrow\; T_0(t) = T_0(0) \quad &\text{(integrate; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\left(I + mR^2\right)\dot\theta^2 + mR^2\phi^2\left(\dot\theta + \dot\phi\right)^2 = 2\,T_0(0)}$$
>
> **Units:** J
> **Meaning:** the cords do no net work: they only transfer energy from the spin of the probe to the motion of the masses (checked with the power of the pairs in Answers and Checks).

> [!derivation] Part (a): initial values and the spin of the probe as a function of time
> **Law:** the two first integrals with the state at the release; solution of two algebraic equations; Barrow's rule
> **Source:** Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 13.12; Notes.pdf, Eq. 2.6
>
> At the release ($t$ zero) the masses ride on the rim: $\phi$ is zero and the velocity of $P$, from the velocity box with $\phi$ zero, is $R$ times the initial spin along $\mathbf e_t$, whatever the rate of $\phi$. The integrals are evaluated with that velocity. Write $\omega$ for the rate of $\theta$ and $c$ for the ratio of $I + mR^2$ to $mR^2$ (the inverse of $K$).
>
> $$\begin{aligned}
> H_G(0) &= I\omega_0 + m\,R\cdot R\omega_0 = \left(I + mR^2\right)\omega_0, \qquad 2T_0(0) = I\omega_0^2 + m\left(R\omega_0\right)^2 = \left(I + mR^2\right)\omega_0^2 \quad &\text{(state at the release)} \\
> \phi^2\,\Omega &= c\left(\omega_0 - \omega\right), \qquad \phi^2\,\Omega^2 = c\left(\omega_0^2 - \omega^2\right) = c\left(\omega_0 - \omega\right)\left(\omega_0 + \omega\right) \quad &\text{(the two integrals divided by $mR^2$)} \\
> \Omega &= \omega_0 + \omega \;\Rightarrow\; \dot\phi = \Omega - \omega = \omega_0 \quad &\text{(divide the second by the first, allowed while the spin differs from $\omega_0$)} \\
> \int_0^t\dot\phi\,dt' &= \int_0^t\omega_0\,dt' \;\Rightarrow\; \left[\phi\right]_0^t = \omega_0\left[t'\right]_0^t \;\Rightarrow\; \phi = \omega_0 t \quad &\text{(antiderivatives; Barrow's rule; $\phi$ zero at the release)} \\
> \omega_0^2 t^2\left(\omega_0 + \omega\right) &= c\left(\omega_0 - \omega\right) \quad &\text{(first integral with $\phi$ and $\Omega$)} \\
> \omega\left(c + \omega_0^2 t^2\right) &= \omega_0\left(c - \omega_0^2 t^2\right) \;\Rightarrow\; \omega = \omega_0\,\frac{c - \omega_0^2 t^2}{c + \omega_0^2 t^2} = \omega_0\,\frac{1 - K\omega_0^2 t^2}{1 + K\omega_0^2 t^2} \quad &\text{(collect the spin; divide numerator and denominator by $c$)}
> \end{aligned}$$
>
> $$\boxed{\dot\phi = \omega_0, \quad \phi = \omega_0 t, \qquad \omega(t) = \dot\theta = \omega_0\,\frac{1 - K\omega_0^2 t^2}{1 + K\omega_0^2 t^2}, \quad K = \frac{mR^2}{I + mR^2}}$$
>
> **Units:** $K\omega_0^2 t^2$ is $[\mathrm{T^{-2}}][\mathrm{T^2}]$, dimensionless; $\omega$ in $[\mathrm{T^{-1}}]$
> **Meaning:** the cords unwind at the constant relative rate $\omega_0$, from the first instant: the rate of $\phi$ is not continuous at the release, which is allowed because at $\phi$ zero the velocity of the mass does not depend on it. The other root of the division, a spin equal to $\omega_0$ for all time, needs the product of the square of $\phi$ and $\Omega$ to stay zero: either the masses stay on the rim, or the cords wind back with $\phi$ negative; neither is the released motion. The spin falls monotonically; it is zero when the product of $K$ and the square of the time and of $\omega_0$ equals one, and negative (reversed) afterwards.

> [!derivation] Part (a): attitude of the probe and motion of the masses
> **Law:** integration of the spin with Barrow's rule; derivative of the arctangent (chain rule)
> **Source:** Notes.pdf, Eq. 2.6
>
> The spin is rewritten as twice $\omega_0$ over the denominator, minus $\omega_0$. The derivative of the arctangent of $\sqrt K\,\omega_0 t$ is $\sqrt K\,\omega_0$ over the same denominator (chain rule).
>
> $$\begin{aligned}
> \omega &= \frac{2\omega_0}{1 + K\omega_0^2 t^2} - \omega_0 \quad &\text{(add and subtract one in the fraction)} \\
> \int_0^t\omega\,dt' &= \left[\frac{2}{\sqrt K}\arctan\left(\sqrt K\,\omega_0 t'\right) - \omega_0 t'\right]_0^t \quad &\text{(antiderivative)} \\
> \theta(t) - \theta(0) &= \frac{2}{\sqrt K}\arctan\left(\sqrt K\,\omega_0 t\right) - \omega_0 t \quad &\text{(Barrow's rule; the arctangent of zero is zero)} \\
> \theta + \phi &= \theta(0) + \frac{2}{\sqrt K}\arctan\left(\sqrt K\,\omega_0 t\right) \quad &\text{(absolute angle of the point of tangency, with $\phi$ from part (a))}
> \end{aligned}$$
>
> $$\boxed{\theta(t) = \theta(0) + \frac{2}{\sqrt K}\arctan\left(\sqrt K\,\omega_0 t\right) - \omega_0 t, \qquad \mathbf r_0^P = R\,\mathbf e_r - R\,\omega_0 t\,\mathbf e_t}$$
>
> **Units:** radians; m
> **Meaning:** the point of tangency turns in space at the rate $\Omega$, twice $\omega_0$ over the denominator: it starts at twice $\omega_0$ and decreases towards zero as time grows, so its absolute angle tends to the finite value $\pi$ over $\sqrt K$. When the cords are released, each mass leaves along a straight line with its velocity at that instant, and the probe keeps its final spin, since no torque acts on it any longer.

> [!derivation] Part (b): length of the cord for the final spin
> **Law:** part (a) at the instant of release of the cords
> **Source:** Notes.pdf, Eq. 13.12
>
> The cords leave the probe when $T$ reaches $H$: the whole cord, of length $L$, is then straight, so the unwound arc $R\phi$ equals $L$; at that instant the spin must be $\omega_f$.
>
> $$\begin{aligned}
> \phi_f &= \frac LR = \omega_0 t_f \quad &\text{(whole cord unwound; part (a))} \\
> \omega_f &= \omega_0\,\frac{1 - K\phi_f^2}{1 + K\phi_f^2} \;\Rightarrow\; \omega_f + K\phi_f^2\omega_f = \omega_0 - K\phi_f^2\omega_0 \quad &\text{(part (a) at $t_f$; multiply out)} \\
> K\phi_f^2 &= \frac{\omega_0 - \omega_f}{\omega_0 + \omega_f} \quad &\text{(collect)} \\
> L^2 &= R^2\phi_f^2 = \frac{R^2}{K}\cdot\frac{\omega_0 - \omega_f}{\omega_0 + \omega_f} = \frac{I + mR^2}{m}\cdot\frac{\omega_0 - \omega_f}{\omega_0 + \omega_f} \quad &\text{(value of $K$)}
> \end{aligned}$$
>
> $$\boxed{L^2 = \frac{\left(I + mR^2\right)\left(\omega_0 - \omega_f\right)}{m\left(\omega_0 + \omega_f\right)}, \qquad t_f = \frac{L}{R\,\omega_0}}$$
>
> **Units:** $[\mathrm{M\,L^2}]/[\mathrm M] = [\mathrm{L^2}]$; $[\mathrm L]/([\mathrm L][\mathrm{T^{-1}}]) = [\mathrm T]$
> **Meaning:** the length does not depend on $\omega_0$ itself, only on the ratio of the two spins. To stop the spin completely the cord must be the square root of the ratio of $I + mR^2$ to $m$; with $I$ equal to $mR^2$ this is $\sqrt 2$ times $R$, about 1.414 $R$. A longer cord reverses the spin.

> [!derivation] Part (c): tension of each cord as a function of time
> **Law:** probe equation; derivative of the spin of part (a) by the chain rule
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.8
>
> Write $u$ for the product of $K$, the square of $\omega_0$ and the square of $t$; its rate is twice the product of $K$, the square of $\omega_0$ and $t$.
>
> $$\begin{aligned}
> \frac{d\omega}{du} &= \omega_0\,\frac{-\left(1 + u\right) - \left(1 - u\right)}{\left(1 + u\right)^2} = -\frac{2\omega_0}{\left(1 + u\right)^2} \quad &\text{(quotient rule)} \\
> \ddot\theta &= \frac{d\omega}{du}\,\frac{du}{dt} = -\frac{2\omega_0}{\left(1 + u\right)^2}\cdot 2K\omega_0^2 t = -\frac{4K\omega_0^3 t}{\left(1 + K\omega_0^2 t^2\right)^2} \quad &\text{(chain rule)} \\
> T_c &= -\frac{I\ddot\theta}{2R} = \frac{2KI\omega_0^3 t}{R\left(1 + K\omega_0^2 t^2\right)^2} \quad &\text{(probe equation)} \\
> \frac{d}{dt}\left[\frac{t}{\left(1 + u\right)^2}\right] &= \frac{\left(1 + u\right) - 4u}{\left(1 + u\right)^3} = 0 \;\Rightarrow\; u = \frac13 \quad &\text{(quotient and chain rules; maximum)} \\
> T_{c,\max} &= \frac{2KI\omega_0^3}{R}\cdot\frac{1}{\omega_0\sqrt{3K}}\cdot\frac{9}{16} = \frac{3\sqrt3}{8}\,\sqrt K\,\frac{I\omega_0^2}{R} \quad &\text{(time of the maximum; value of the bracket at $u$ one third)} \\
> K\omega_0^2 t_f^2 &= K\phi_f^2 = \frac{\omega_0 - \omega_f}{\omega_0 + \omega_f} \ge \frac13 \iff \omega_f \le \frac{\omega_0}{2} \quad &\text{(the peak lies before the release only if $u$ reaches one third; otherwise $T_c$ grows up to $t_f$ and its maximum is $T_c(t_f)$)}
> \end{aligned}$$
>
> $$\boxed{T_c(t) = \frac{2KI\omega_0^3\,t}{R\left(1 + K\omega_0^2 t^2\right)^2} \quad (0 \le t \le t_f), \qquad T_{c,\max} = \frac{3\sqrt3}{8}\sqrt K\,\frac{I\omega_0^2}{R} \ \text{ at } \ t = \frac{1}{\omega_0\sqrt{3K}} \ \text{ if } \ \omega_f \le \frac{\omega_0}{2}; \ \text{ else } \ T_{c,\max} = T_c(t_f)}$$
>
> **Units:** $[\mathrm{M\,L^2}][\mathrm{T^{-3}}][\mathrm T]/[\mathrm L] = [\mathrm{M\,L\,T^{-2}}]$, N
> **Meaning:** the tension starts at zero, is positive for every later time (the cords stay taut, as assumed), peaks and then decays (the peak is reached before the release only when the target spin is at most half the initial one); it vanishes after the release of the cords. With $K$ equal to one half the peak is about 0.459 times the ratio of $I$ times the square of $\omega_0$ to $R$, at $\omega_0 t$ about 0.816 (graph below).

![[attachments/EM-SOL/rb20-graph.svg]]

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Motion and spin of the probe | $G$ at rest; cords unwind at the constant rate $\dot\phi = \omega_0$, $\phi = \omega_0 t$; $\omega(t) = \omega_0(1 - K\omega_0^2t^2)/(1 + K\omega_0^2t^2)$ with $K = mR^2/(I + mR^2)$; $\theta = \theta_0 + (2/\sqrt K)\arctan(\sqrt K\omega_0 t) - \omega_0 t$; masses on the involute $\mathbf r^P = R\,\mathbf e_r - R\omega_0 t\,\mathbf e_t$ |
| (b) Cord length | $L^2 = (I + mR^2)(\omega_0 - \omega_f)/[m(\omega_0 + \omega_f)]$, released at $t_f = L/(R\omega_0)$ |
| (c) Tension of each cord | $T_c = 2KI\omega_0^3 t/[R(1 + K\omega_0^2t^2)^2]$ for $0 \le t \le t_f$; maximum $\tfrac{3\sqrt3}{8}\sqrt K\,I\omega_0^2/R$ at $t = 1/(\omega_0\sqrt{3K})$ when the target spin is at most half the initial one; otherwise the maximum is the value at $t_f$ |

> [!derivation] Check: power of the cord pairs and the tension from the mass equation
> **Law:** power of the forces of a pair on two bodies; tangential equation of the mass with the motion of part (a)
> **Source:** Notes.pdf, Eq. 12.29; Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 12.8
>
> First, the energy integral without the equations: the pair of cord 1 acts on $P$ and on the probe point at $T$. Second, the tension from the equation of the mass instead of the probe, with the rate of $\phi$ equal to $\omega_0$ and $\Omega$ equal to $\omega_0 + \omega$.
>
> $$\begin{aligned}
> \dot W^{\text{cord 1}} &= T_c\,\mathbf e_t\cdot\mathbf v_0^P - T_c\,\mathbf e_t\cdot\mathbf v_0^{T(\text{probe})} = T_c\,\mathbf e_t\cdot R\phi\,\Omega\,\mathbf e_r = 0 \quad &\text{(relative velocity normal to the cord, position box)} \\
> \omega_0 + \omega &= \frac{2\omega_0}{1 + u}, \qquad \phi\left(\omega_0 + \omega\right)^2 = \frac{4\omega_0^2\,\omega_0 t}{\left(1 + u\right)^2} \quad &\text{(part (a); $u$ of part (c))} \\
> \phi\,\Omega^2 + \ddot\theta &= \frac{4\omega_0^3 t - 4K\omega_0^3 t}{\left(1 + u\right)^2} = \frac{4\left(1 - K\right)\omega_0^3 t}{\left(1 + u\right)^2} \quad &\text{(second rate of $\theta$ from part (c))} \\
> 1 - K &= \frac{I}{I + mR^2} = \frac{KI}{mR^2} \quad &\text{(value of $K$)} \\
> \frac{mR}{2}\left(\phi\,\Omega^2 + \ddot\theta\right) &= \frac{mR}{2}\cdot\frac{4KI\omega_0^3 t}{mR^2\left(1 + u\right)^2} = \frac{2KI\omega_0^3 t}{R\left(1 + u\right)^2} \quad &\text{(tangential equation of the mass)}
> \end{aligned}$$
>
> $$\boxed{\dot W^{\text{cord}} = 0, \qquad T_c\big|_{\text{mass}} = T_c\big|_{\text{probe}} = \frac{2KI\omega_0^3 t}{R\left(1 + K\omega_0^2t^2\right)^2}}$$
>
> **Units:** W; N
> **Meaning:** the cords are workless, which confirms the energy integral; the tension computed from either end of the cord is the same, so the tangential equation of the mass is satisfied by the motion of part (a); the radial equation is satisfied too, because its two terms cancel for the same motion (centripetal term of the mass against the term of the winding rate).

**Check against the official key:** the key (Problems.pdf, p. 80) prints the required length, the square of $L$ equal to $(I + mR^2)(\omega_0 - \omega_f)$ over $m(\omega_0 + \omega_f)$, and the tension $2KI\omega_0^3 t$ over $R(1 + K\omega_0^2t^2)^2$, with $K$ equal to $mR^2/(I + mR^2)$. Both coincide with the boxes of parts (b) and (c); the key's tension is that of one cord (the probe equation holds twice that tension, one per cord): **match**. The key prints no expression for part (a); the spin of part (a) is the one consistent with both printed results.

**Limiting cases and consistency:**

* **Light weights.** With $m$ much smaller than the ratio of $I$ to the square of $R$, $K$ tends to zero: the spin hardly changes during any finite time and the length of part (b) grows without bound.
* **No de-spin requested.** With $\omega_f$ equal to $\omega_0$ the length of part (b) is zero: no cord, no change.
* **Complete stop.** With $\omega_f$ zero, the square of $\phi_f$ is the inverse of $K$; at that instant the angular momentum is carried by the masses alone, each at the distance $R\sqrt{1 + \phi_f^2}$ from $G$.
* **Tension at the start.** At the release the tension is zero, consistent with the masses riding on the rim at that instant.
* **Dimensions.** $K$ is a ratio of two moments of inertia; $K\omega_0^2t^2$ is dimensionless; $L^2$ is a moment of inertia over a mass; $T_c$ is a moment of inertia times an angular acceleration over a length.

> [!example] Interactive simulator
> sim: {"archetype": "rb-inertia-principal", "title": "Yo-yo de-spin seen from the probe (RB-20)", "intro": "Unit values: m = 1 kg, R = 1 m, I = 1 kg m², ω0 = 1 rad/s, and the sample target ω_f = 0 (complete stop), so K = mR²/(I + mR²) = 1/2. The view turns with the probe: its fixed axes x, y are i1 (along GA, where the mass sat before the release) and j1, and the disc is the probe, centre G. The slider is the unwinding angle φ = ω0 t, the angle from i1 to the radius GT; the rotated axes x′, y′ are e_r and e_t, with the matrix of that change of basis on the right. The default is the instant of the figure, with T at about 70°. The pink arrows are the two straight cords, from T to the mass P and from T′ to P′; the blue arrow i0 shows the inertial direction as seen from the probe, turned back by θ − θ0. The principal axes I, II, III and the tensor readouts of the archetype belong to a uniform disc and are not used.", "params": {"shape": "disk", "R": 1.0, "m": 1.0, "axis": "z", "extent": 2.0, "Ip": 1.0, "Om0": 1.0, "wf": 0.0}, "defaults": {"alpha": 70}, "sliders": {"alpha": {"label": "Unwinding angle φ = ω0 t (as α)", "min": 0, "max": 81}}, "readouts": [{"label": "Time t = φ / ω0", "expr": "(alpha/Om0)", "unit": "s", "digits": 4}, {"label": "K = m R² / (I + m R²)", "expr": "(m*R^2/(Ip + m*R^2))", "unit": "", "digits": 4}, {"label": "(a) ω(t) = ω0 (1 − K ω0² t²) / (1 + K ω0² t²)", "expr": "Om0*(1 - (m*R^2/(Ip + m*R^2))*Om0^2*(alpha/Om0)^2)/(1 + (m*R^2/(Ip + m*R^2))*Om0^2*(alpha/Om0)^2)", "unit": "rad/s", "digits": 4}, {"label": "(a) θ − θ0 = (2/√K) arctan(√K ω0 t) − ω0 t", "expr": "deg(2/sqrt((m*R^2/(Ip + m*R^2)))*atan(sqrt((m*R^2/(Ip + m*R^2)))*Om0*(alpha/Om0)) - Om0*(alpha/Om0))", "unit": "deg", "digits": 2}, {"label": "(a) Distance of the mass from G, R √(1 + φ²)", "expr": "R*sqrt(1 + alpha^2)", "unit": "m", "digits": 4}, {"label": "(c) Tension T_c = 2 K I ω0³ t / (R (1 + K ω0² t²)²)", "expr": "2*(m*R^2/(Ip + m*R^2))*Ip*Om0^3*(alpha/Om0)/(R*(1 + (m*R^2/(Ip + m*R^2))*Om0^2*(alpha/Om0)^2)^2)", "unit": "N", "digits": 4}, {"label": "(c) Maximum tension (3√3/8) √K I ω0² / R", "expr": "3*sqrt(3)/8*sqrt((m*R^2/(Ip + m*R^2)))*Ip*Om0^2/R", "unit": "N", "digits": 4}, {"label": "(c) at t = 1 / (ω0 √(3K))", "expr": "1/(Om0*sqrt(3*(m*R^2/(Ip + m*R^2))))", "unit": "s", "digits": 4}, {"label": "(b) Cord length L = √((I + mR²)(ω0 − ω_f) / (m (ω0 + ω_f)))", "expr": "sqrt((Ip + m*R^2)*(Om0 - wf)/(m*(Om0 + wf)))", "unit": "m", "digits": 4}, {"label": "(b) Release at t_f = L / (R ω0)", "expr": "sqrt((Ip + m*R^2)*(Om0 - wf)/(m*(Om0 + wf)))/(R*Om0)", "unit": "s", "digits": 4}], "vectors": [{"label": "cord", "at": ["R*cos(alpha)", "R*sin(alpha)", "0"], "comp": ["R*alpha*sin(alpha)", "-R*alpha*cos(alpha)", "0"], "scale": 1, "cls": "m3-w"}, {"label": "cord′", "at": ["-R*cos(alpha)", "-R*sin(alpha)", "0"], "comp": ["-R*alpha*sin(alpha)", "R*alpha*cos(alpha)", "0"], "scale": 1, "cls": "m3-w"}, {"label": "i_0", "at": ["0", "0", "0"], "comp": ["0.45*R*cos((2/sqrt((m*R^2/(Ip + m*R^2)))*atan(sqrt((m*R^2/(Ip + m*R^2)))*Om0*(alpha/Om0)) - Om0*(alpha/Om0)))", "-0.45*R*sin((2/sqrt((m*R^2/(Ip + m*R^2)))*atan(sqrt((m*R^2/(Ip + m*R^2)))*Om0*(alpha/Om0)) - Om0*(alpha/Om0)))", "0"], "scale": 1, "cls": "m3-b1"}]}

---

