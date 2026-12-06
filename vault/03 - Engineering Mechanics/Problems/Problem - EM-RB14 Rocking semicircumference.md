---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-14
title: "Problem RB-14: Rocking semicircumference"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-14: Rocking semicircumference"
heading_solution: "Problem RB-14: Rocking semicircumference"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-14: Rocking semicircumference

## Statement

A thin 2D semi-circular arc of mass $M$ and radius $R_0$ rests on a flat plane. It is displaced through an angle $\theta_0$ and held at rest. It maintains rolling contact with the plane. (i.e. it rolls without slipping.). The location of the center of mass for the arc is $R_G = 2R_0/\pi$.

* What is the moment of inertia of the semicircular arc about its center, $I_C$ ?
* Using the parallel axis theorem, find the moment of inertia about the center of mass, $I_G$.
* What is the displacement of the point of contact, $X_C$? As it rolls, the center of mass displaces in both the horizontal and vertical directions.
* What is the vertical displacement of the center of mass, $y_{CM}$ ?
* What is the horizontal displacement of the center of mass $x_{CM}$ ?
* What is the potential energy in the displaced $\theta = \theta_0$ position with the arc at rest? Now the arc is released and returns to and past $\theta = 0$ in an oscillatory motion.
* What is the total kinetic energy in both translation and rotation as the arc passes through $\theta = 0$.

![[attachments/EM/T8-RB14-figure.png]]
*Figure: Semi-circular arc $M$ of radius $R_0$ in its rest position (dashed, with centre $C$ and centre of mass $G_0$ at distance $R_G$ below $C$) and displaced by rolling to the left by $\theta_0$ (solid, with centre of mass $G$ and contact-point displacement $X_C$). Source: Problems.pdf, p. 45.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a thin homogeneous semicircular arc (a wire) of mass $M$, radius $R_0$ and centre $C$, standing on a horizontal plane with its convex side down, rolling on the plane without slipping, in its own vertical plane. Gravity acts downwards. It is turned by $\theta_0$, held at rest and released.
* **Fixed frame:** $S_0\{Q; \mathcal B_0\}$, with origin $Q$ at the point of the plane touched in the rest position (straight below $C$ when the diameter is horizontal), $\mathbf i$ horizontal to the right, $\mathbf j$ vertical upwards, $\mathbf k$ out of the paper (⊙). It is inertial.
* **Body frame:** $S_B\{C; \mathbf i_B, \mathbf j_B, \mathbf k\}$, with $\mathbf j_B$ along the axis of symmetry of the arc, from its middle point towards $C$, and $\mathbf i_B$ along the diameter that joins the two ends of the arc, oriented towards the right end of the arc in the rest position (so that $\mathbf i_B$ coincides with $\mathbf i$ at zero angle).
* **Coordinates:** the abscissa $x_C$ of the centre $C$ (its height is fixed by the contact) and the angle $\theta$ from $\mathbf i$ to $\mathbf i_B$, positive counterclockwise about $\mathbf k$. Read from the figure: the displaced arc has rolled to the left, which with this convention is a positive angle.
* **Points:** $G$ is the centre of mass, $G_0$ its position in the rest configuration, $P$ the contact point with the plane.
* **Degrees of freedom:** three coordinates in plane motion; no penetration fixes the height of $C$; rolling without slipping links $x_C$ and $\theta$. One degree of freedom remains: $\theta$.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the arc, homogeneous | $M$ | kg |
| Radius | $R_0$ | m |
| Distance from $C$ to $G$ (given) | $R_G = 2R_0/\pi$ | m |
| Initial angle, released from rest | $\theta_0$ (with $\lvert\theta_0\rvert \lt \pi/2$) | rad |
| Gravity | $g$, along $-\mathbf j$ | m/s$^2$ |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb14-rotation.svg]]

> [!derivation] Body basis: rotation about k by the angle theta
> **Law:** simple rotation about the third axis, positive by the right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 12]
>
> View with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right, $\mathbf j$ up. Triangle of $\mathbf i_B$: hypotenuse 1, adjacent leg along $\mathbf i$ (cosine), opposite leg along $\mathbf j$ (sine). Triangle of $\mathbf j_B$: hypotenuse 1, adjacent leg along $\mathbf j$ (cosine), opposite leg along minus $\mathbf i$ (sine): turning counterclockwise about the outward $\mathbf k$ carries the tip of $\mathbf j$ to the left.
>
> $$\begin{aligned}
> \mathbf i_B &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \qquad \mathbf j_B = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(legs of the two triangles)} \\
> [{}_0R_B] &= \begin{bmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_B] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_B][{}_0R_B]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{B0} &= \dot\theta\,\mathbf k \quad &\text{(single rotation about the fixed axis $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \qquad \mathbf j_B = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j, \qquad \boldsymbol\omega_{B0} = \dot\theta\,\mathbf k}$$
>
> **Units:** the matrix is dimensionless; the angular velocity in $[\mathrm{T^{-1}}]$
> **Meaning:** in the rest position the diameter is horizontal and the arc hangs below it; a positive angle tilts the arc counterclockwise.

![[attachments/EM-SOL/rb14-geometry.svg]]

> [!derivation] No penetration and rolling without slip: the contact point
> **Law:** the normal of a circle passes through its centre; zero velocity of the contact body point on a fixed plane; Barrow's rule
> **Source:** Notes.pdf, Eq. 13.1; Notes.pdf, Eq. 13.4; Notes.pdf, Eq. 13.5; Notes.pdf, Eq. 9.3
>
> The plane is tangent to the circle of the arc at $P$, so the radius $CP$ is vertical and $C$ stays at the height $R_0$ (this holds while $P$ belongs to the arc, that is while the tilt is below a right angle).
>
> $$\begin{aligned}
> \mathbf r_0^C &= x_C\,\mathbf i + R_0\,\mathbf j, \qquad \mathbf r_C^P = -R_0\,\mathbf j \quad &\text{(height fixed by no penetration; vertical radius to the contact)} \\
> \mathbf v_0^{P(B)} &= \dot x_C\,\mathbf i + \dot\theta\,\mathbf k\times\left(-R_0\,\mathbf j\right) \quad &\text{(velocity field from $C$, Eq. 9.3)} \\
> &= \dot x_C\,\mathbf i - R_0\,\dot\theta\left(\mathbf k\times\mathbf j\right) = \left(\dot x_C + R_0\,\dot\theta\right)\mathbf i \quad &\text{($\mathbf k\times\mathbf j = -\mathbf i$)} \\
> \dot x_C + R_0\,\dot\theta &= 0 \quad &\text{(Eq. 13.5: rolling without slip on a plane at rest)} \\
> x_C(t) - x_C(0) &= -R_0\left(\theta(t) - \theta(0)\right) \quad &\text{(integrate from the rest position; Barrow's rule)} \\
> x_C &= -R_0\,\theta \quad &\text{(both zero in the rest position)}
> \end{aligned}$$
>
> $$\boxed{x_C = -R_0\,\theta, \qquad X_C = \lvert x_P(\theta_0) - x_P(0)\rvert = R_0\,\theta_0 \ \text{(to the left)}}$$
>
> **Units:** $[\mathrm L] = [\mathrm L][1]$
> **Meaning:** the contact point is always straight below $C$, so it moves with $C$; the distance it travels along the plane equals the arc of the semicircle unrolled on it, $R_0\theta_0$ (Eq. 13.3: equal arcs).

> [!derivation] Position and velocity of the centre of mass
> **Law:** position vector as a sum of segments; chain rule
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 2.6; [Lecture 7, Slide 6]
>
> $G$ is on the axis of symmetry at the distance $R_G$ below $C$ in the body (next section): along minus $\mathbf j_B$. Right triangle with hypotenuse $CG$ of length $R_G$, tilted by $\theta$ from the downward vertical: the vertical leg $R_G\cos\theta$ (adjacent) points down, the horizontal leg $R_G\sin\theta$ (opposite) points to the right.
>
> $$\begin{aligned}
> \mathbf r_C^G &= -R_G\,\mathbf j_B = R_G\sin\theta\,\mathbf i - R_G\cos\theta\,\mathbf j \quad &\text{($\mathbf j_B$ of the rotation box; legs of the triangle)} \\
> \mathbf r_0^G &= \mathbf r_0^C + \mathbf r_C^G = \left(-R_0\,\theta + R_G\sin\theta\right)\mathbf i + \left(R_0 - R_G\cos\theta\right)\mathbf j \quad &\text{(sum of segments)} \\
> \mathbf r_0^{G_0} &= \left(R_0 - R_G\right)\mathbf j \quad &\text{(value at zero angle)} \\
> \mathbf v_0^G &= \left(-R_0 + R_G\cos\theta\right)\dot\theta\,\mathbf i + R_G\sin\theta\,\dot\theta\,\mathbf j \quad &\text{(chain rule on each component)} \\
> \left(v_0^G\right)^2 &= \dot\theta^2\left(R_0^2 - 2R_0R_G\cos\theta + R_G^2\cos^2\theta + R_G^2\sin^2\theta\right) \quad &\text{(sum of the squared components)} \\
> &= \dot\theta^2\left(R_0^2 - 2R_0R_G\cos\theta + R_G^2\right) \quad &\text{($\cos^2 + \sin^2 = 1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G - \mathbf r_0^{G_0} = \left(R_G\sin\theta - R_0\,\theta\right)\mathbf i + R_G\left(1 - \cos\theta\right)\mathbf j, \qquad \left(v_0^G\right)^2 = \dot\theta^2\left(R_0^2 - 2R_0R_G\cos\theta + R_G^2\right)}$$
>
> **Units:** $[\mathrm L]$ and $[\mathrm{L^2\,T^{-2}}]$
> **Meaning:** the centre of mass rises by $R_G(1 - \cos\theta)$ and moves horizontally by the rolling $-R_0\theta$ of $C$ corrected by $R_G\sin\theta$ in the opposite sense; since $R_0\theta$ exceeds $R_G\sin\theta$, it moves in the sense of rolling.

### Center of Mass and Inertia Tensor

![[attachments/EM-SOL/rb14-arc-element.svg]]

> [!derivation] Centre of mass of the arc (check of the given value)
> **Law:** definition of the centre of mass with a linear density; first symmetry theorem
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.8; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 18]
>
> Body coordinates from $C$: a point of the arc is $R_0(\cos\alpha\,\mathbf i_B - \sin\alpha\,\mathbf j_B)$ with $\alpha$ from 0 to $\pi$ (the arc below the diameter). Arc element $ds = R_0\,d\alpha$, linear density $\lambda$.
>
> $$\begin{aligned}
> \lambda &= \frac{M}{\pi R_0}, \qquad dm = \lambda R_0\,d\alpha = \frac M\pi\,d\alpha \quad &\text{(mass over length of a half circle)} \\
> M\,x_{BG} &= \int_0^{\pi}R_0\cos\alpha\,\frac M\pi\,d\alpha = \frac{MR_0}{\pi}\left[\sin\alpha\right]_0^{\pi} = 0 \quad &\text{(antiderivative; Barrow; also by symmetry)} \\
> M\,y_{BG} &= \int_0^{\pi}\left(-R_0\sin\alpha\right)\frac M\pi\,d\alpha = -\frac{MR_0}{\pi}\left[-\cos\alpha\right]_0^{\pi} \quad &\text{(antiderivative)} \\
> &= -\frac{MR_0}{\pi}\left(1 - (-1)\right) = -\frac{2MR_0}{\pi} \quad &\text{(Barrow with both limits)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_C^G = -\frac{2R_0}{\pi}\,\mathbf j_B, \qquad R_G = \frac{2R_0}{\pi}}$$
>
> **Units:** $\lambda$ in kg/m; the distance in $[\mathrm L]$
> **Meaning:** the value given in the statement is confirmed: $G$ is on the axis of symmetry at about $0.637R_0$ from the centre, off the wire itself.

> [!derivation] Moment of inertia about C (normal axis)
> **Law:** definition of the moment of inertia as an integral over the arc
> **Source:** Notes.pdf, Eq. 10.11; [Lecture 8, Slide 10]; [Lecture 8, Slide 18]
>
> Every element of the arc is at the distance $R_0$ from the axis through $C$ normal to the plane.
>
> $$\begin{aligned}
> I_C &= \int r^2\,dm = \int_0^{\pi}R_0^2\,\frac M\pi\,d\alpha \quad &\text{(Eq. 10.11; squared distance $R_0^2$)} \\
> &= \frac{MR_0^2}{\pi}\left[\alpha\right]_0^{\pi} = \frac{MR_0^2}{\pi}\left(\pi - 0\right) \quad &\text{(antiderivative; Barrow)}
> \end{aligned}$$
>
> $$\boxed{I_C = M R_0^2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** a thin arc of any angle has all its mass at the radius $R_0$, so its moment about the centre is the mass times the squared radius.

> [!derivation] Moment of inertia about the centre of mass
> **Law:** parallel axis theorem between $C$ and $G$; flat body
> **Source:** Notes.pdf, Eq. 10.48; Notes.pdf, Sec. 10.8.1; Notes.pdf, Eq. 10.22; [Lecture 8, Slide 16]
>
> $$\begin{aligned}
> I_C &= I_G + M\,R_G^2 \quad &\text{(parallel axis theorem, axes normal to the plane)} \\
> I_G &= MR_0^2 - M\,\frac{4R_0^2}{\pi^2} \quad &\text{(value of $R_G$ squared)} \\
> &= MR_0^2\left(1 - \frac{4}{\pi^2}\right) \quad &\text{(factor out)} \\
> P_{xz} &= P_{yz} = 0 \quad &\text{(flat body in the plane $z = 0$)}
> \end{aligned}$$
>
> $$\boxed{I_G = MR_0^2\left(1 - \frac{4}{\pi^2}\right) \approx 0.595\,MR_0^2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** smaller than the moment about $C$, as it must be for the axis through the centre of mass.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Kinetic and potential energy as functions of theta
> **Law:** Koenig's decomposition; potential of the weight
> **Source:** Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 12.34; [Lecture 9, Slide 10]
>
> $$\begin{aligned}
> \mathbf p_0 &= M\,\mathbf v_0^G, \qquad \mathbf H_{G,0} = I_G\,\dot\theta\,\mathbf k \quad &\text{(Eqs. 11.3 and 11.12; flat body)} \\
> T_0 &= \frac12\,M\left(v_0^G\right)^2 + \frac12\,I_G\,\dot\theta^2 \quad &\text{(Eq. 11.31: translation of $G$ plus rotation about $G$)} \\
> &= \frac12\,M\dot\theta^2\left(R_0^2 - 2R_0R_G\cos\theta + R_G^2 + R_0^2 - R_G^2\right) \quad &\text{(previous boxes; $I_G = M(R_0^2 - R_G^2)$)} \\
> &= M R_0\,\dot\theta^2\left(R_0 - R_G\cos\theta\right) \quad &\text{(simplify)} \\
> V_0 &= M\,g\,y_G = M\,g\left(R_0 - R_G\cos\theta\right) \quad &\text{(Eq. 12.34, zero level on the plane)}
> \end{aligned}$$
>
> $$\boxed{T_0 = M R_0\left(R_0 - R_G\cos\theta\right)\dot\theta^2, \qquad V_0 = M g\left(R_0 - R_G\cos\theta\right)}$$
>
> **Units:** J in both
> **Meaning:** $2MR_0(R_0 - R_G\cos\theta)$ is the moment of inertia about the contact point $P$, the instantaneous centre of rotation, since the squared distance from $P$ to $G$ is $R_0^2 - 2R_0R_G\cos\theta + R_G^2$.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb14-fbd.svg]]

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-Mg\,\mathbf j$ | applied, conservative |
| Normal reaction | $P$ | $N\,\mathbf j$ | constraint |
| Friction | $P$ | $F\,\mathbf i$, unknown (no slip) | constraint |

> [!derivation] Power of the contact force and conservation of energy
> **Law:** power of a force at a body point; work and energy theorem
> **Source:** Notes.pdf, Eq. 12.31; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 13.5; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> \dot W_P &= \left(F\,\mathbf i + N\,\mathbf j\right)\cdot\mathbf v_0^{P(B)} = \left(F\,\mathbf i + N\,\mathbf j\right)\cdot\mathbf 0 = 0 \quad &\text{(the contact body point is at rest)} \\
> T_0 + V_0 &= T_0(0) + V_0(0) = 0 + M g\left(R_0 - R_G\cos\theta_0\right) \quad &\text{(Eq. 12.33; released from rest at $\theta_0$)} \\
> M R_0\left(R_0 - R_G\cos\theta\right)\dot\theta^2 &= M g R_G\left(\cos\theta - \cos\theta_0\right) \quad &\text{(subtract the potential at $\theta$)}
> \end{aligned}$$
>
> $$\boxed{R_0\left(R_0 - R_G\cos\theta\right)\dot\theta^2 = g R_G\left(\cos\theta - \cos\theta_0\right)}$$
>
> **Units:** $[\mathrm{L^2\,T^{-2}}]$ on both sides
> **Meaning:** a first integral: the arc oscillates between $-\theta_0$ and $\theta_0$, where the rate vanishes.

> [!derivation] Equation of motion
> **Law:** time derivative of the energy integral with the chain rule
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 2.6
>
> $$\begin{aligned}
> \frac{d}{dt}\left[R_0\left(R_0 - R_G\cos\theta\right)\dot\theta^2\right] &= R_0 R_G\sin\theta\,\dot\theta^3 + 2R_0\left(R_0 - R_G\cos\theta\right)\dot\theta\,\ddot\theta \quad &\text{(product and chain rules)} \\
> \frac{d}{dt}\left[g R_G\left(\cos\theta - \cos\theta_0\right)\right] &= -g R_G\sin\theta\,\dot\theta \quad &\text{(chain rule; $\theta_0$ is constant)} \\
> 2R_0\left(R_0 - R_G\cos\theta\right)\ddot\theta + R_0 R_G\sin\theta\,\dot\theta^2 + g R_G\sin\theta &= 0 \quad &\text{(equate and divide by the rate)}
> \end{aligned}$$
>
> $$\boxed{2R_0\left(R_0 - R_G\cos\theta\right)\ddot\theta + R_0 R_G\sin\theta\,\dot\theta^2 + g R_G\sin\theta = 0}$$
>
> **Units:** $[\mathrm{L^2\,T^{-2}}]$ in every term
> **Meaning:** the weight, applied at $G$ which is displaced sideways from the contact point, pulls the arc back towards the rest position.

#### Displacements and energies asked in the statement

> [!derivation] Displacements and potential energy at the released position
> **Law:** position of $G$ of the kinematics section at the angle $\theta_0$; potential of the weight
> **Source:** Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 13.4
>
> $$\begin{aligned}
> y_{CM} &= R_G\left(1 - \cos\theta_0\right) = \frac{2R_0}{\pi}\left(1 - \cos\theta_0\right) \quad &\text{(rise of $G$)} \\
> x_{CM} &= R_0\,\theta_0 - R_G\sin\theta_0 = R_0\,\theta_0 - \frac{2R_0}{\pi}\sin\theta_0 \quad &\text{(shift of $G$ in the sense of rolling, to the left)} \\
> \Delta V &= M g\,y_{CM} = \frac{2}{\pi}\,M g R_0\left(1 - \cos\theta_0\right) \quad &\text{(Eq. 12.34, zero at the rest position)}
> \end{aligned}$$
>
> $$\boxed{X_C = R_0\theta_0, \qquad y_{CM} = \frac{2R_0}{\pi}\left(1 - \cos\theta_0\right), \qquad x_{CM} = R_0\theta_0 - \frac{2R_0}{\pi}\sin\theta_0, \qquad \Delta V = \frac2\pi M g R_0\left(1 - \cos\theta_0\right)}$$
>
> **Units:** m and J
> **Meaning:** lifting $G$ stores potential energy; it is all returned as kinetic energy when the arc passes through the rest position.

> [!derivation] Kinetic energy at theta = 0, translation and rotation
> **Law:** energy integral at zero angle; Koenig's decomposition
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 11.31
>
> $$\begin{aligned}
> \dot\theta^2\big|_{0} &= \frac{g R_G\left(1 - \cos\theta_0\right)}{R_0\left(R_0 - R_G\right)} = \frac{2g\left(1 - \cos\theta_0\right)}{R_0\left(\pi - 2\right)} \quad &\text{(energy integral at zero angle; $R_G/(R_0 - R_G) = 2/(\pi - 2)$)} \\
> T_{\mathrm{tr}} &= \frac12\,M\left(R_0 - R_G\right)^2\dot\theta^2\big|_{0} = \frac12\,MR_0^2\,\frac{(\pi - 2)^2}{\pi^2}\cdot\frac{2g\left(1 - \cos\theta_0\right)}{R_0(\pi - 2)} \quad &\text{(speed of $G$ is $(R_0 - R_G)$ times the rate at zero angle)} \\
> &= \frac{\pi - 2}{\pi^2}\,M g R_0\left(1 - \cos\theta_0\right) \quad &\text{(simplify)} \\
> T_{\mathrm{rot}} &= \frac12\,I_G\,\dot\theta^2\big|_{0} = \frac12\,MR_0^2\,\frac{(\pi - 2)(\pi + 2)}{\pi^2}\cdot\frac{2g\left(1 - \cos\theta_0\right)}{R_0(\pi - 2)} \quad &\text{($1 - 4/\pi^2 = (\pi - 2)(\pi + 2)/\pi^2$)} \\
> &= \frac{\pi + 2}{\pi^2}\,M g R_0\left(1 - \cos\theta_0\right) \quad &\text{(simplify)} \\
> T_{\mathrm{tr}} + T_{\mathrm{rot}} &= \frac{2\pi}{\pi^2}\,M g R_0\left(1 - \cos\theta_0\right) = \frac2\pi\,M g R_0\left(1 - \cos\theta_0\right) \quad &\text{(add: equal to the potential energy released)}
> \end{aligned}$$
>
> $$\boxed{T_0\big|_{\theta = 0} = \frac2\pi M g R_0\left(1 - \cos\theta_0\right), \qquad T_{\mathrm{tr}} = \frac{\pi - 2}{\pi^2}M g R_0\left(1 - \cos\theta_0\right), \qquad T_{\mathrm{rot}} = \frac{\pi + 2}{\pi^2}M g R_0\left(1 - \cos\theta_0\right)}$$
>
> **Units:** J in every term
> **Meaning:** about 18 percent of the energy is translation of $G$ and 82 percent rotation about $G$ at the lowest position; at that instant $G$ moves horizontally, straight above the contact point.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| $I_C$ | $MR_0^2$ |
| $I_G$ | $MR_0^2(1 - 4/\pi^2) \approx 0.595\,MR_0^2$ |
| $X_C$ | $R_0\theta_0$, in the sense of rolling |
| $y_{CM}$ | $\tfrac{2R_0}{\pi}(1 - \cos\theta_0)$, upwards |
| $x_{CM}$ | $R_0\theta_0 - \tfrac{2R_0}{\pi}\sin\theta_0$, in the sense of rolling |
| Potential energy at $\theta_0$ (zero at the rest position) | $\tfrac2\pi MgR_0(1 - \cos\theta_0)$ |
| Kinetic energy at $\theta = 0$ | total $\tfrac2\pi MgR_0(1 - \cos\theta_0)$; translation $\tfrac{\pi - 2}{\pi^2}MgR_0(1 - \cos\theta_0)$; rotation about $G$ $\tfrac{\pi + 2}{\pi^2}MgR_0(1 - \cos\theta_0)$ |
| Equation of motion (by-product) | $2R_0(R_0 - R_G\cos\theta)\ddot\theta + R_0R_G\sin\theta\,\dot\theta^2 + gR_G\sin\theta = 0$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with limiting cases.

> [!derivation] Check: small oscillations
> **Law:** first-order expansion of the equation of motion about zero angle; harmonic oscillator
> **Source:** Notes.pdf, Sec. 14.4; Notes.pdf, Eq. 5.6
>
> $$\begin{aligned}
> 2R_0\left(R_0 - R_G\right)\ddot\theta + g R_G\,\theta &= 0 \quad &\text{(cosine about 1, sine about the angle, the squared rate dropped)} \\
> \Omega^2 &= \frac{g R_G}{2R_0\left(R_0 - R_G\right)} = \frac{g\,(2/\pi)}{2R_0\left(1 - 2/\pi\right)} \quad &\text{(divide; value of $R_G$)} \\
> &= \frac{g}{R_0\left(\pi - 2\right)} \quad &\text{(multiply numerator and denominator by $\pi/2$)}
> \end{aligned}$$
>
> $$\boxed{\Omega = \sqrt{\frac{g}{(\pi - 2)\,R_0}}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]/[\mathrm L] = [\mathrm{T^{-2}}]$
> **Meaning:** the arc rocks like a pendulum of length $(\pi - 2)R_0 \approx 1.14R_0$; small amplitudes give the same period whatever $\theta_0$.

**Limiting cases and consistency:**

* **Energy balance.** The translational and rotational parts add up to the potential energy released, with no loss: the contact force does no work because its body point is at rest.
* **Zero amplitude.** For a vanishing $\theta_0$ every displacement and every energy vanishes; to first order the rise of $G$ is quadratic in the amplitude while the horizontal shift is linear, $(R_0 - R_G)\theta_0$, as for a body rolling about its lowest point.
* **Range.** The results hold while the contact point stays on the arc, that is for an amplitude below a right angle; at a right angle an end of the arc touches the plane.
* **Dimensions.** Lengths in m, energies in J, frequency in rad/s.

> [!example] Interactive simulator
> sim: {"archetype": "rb-rolling-contact", "title": "Semicircular arc rocking on the plane (RB-14)", "intro": "Unit values: M = 1 kg, R0 = 1 m, g = 9.81 m/s², and the sample amplitude θ0 = 30° (the statement leaves it symbolic). The default is the displaced position of the figure: the arc rolled to the left by θ0 (counterclockwise, positive), held at rest. The archetype draws the full circle of radius R0 around the centre C; the arc is its lower half, the side below the diameter i_B (blue mark). G is the tip of the arrow CG, at R_G = 2R0/π from C on the axis of symmetry. The slider is the abscissa of C (zero in the rest position), x_C = −R0 θ; the readouts treat the angle of the slider as θ0, the release angle.", "params": {"surface": "plane", "beta": 0, "shape": "hoop", "r": 1.0, "e": 0, "sdot": 0, "smin": -1.5, "smax": 1.5, "extent": 1.8, "M": 1.0, "R0": 1.0, "RG": 0.6366197723675814, "g": 9.81}, "defaults": {"s": -0.5235987755982988}, "sliders": {"s": {"label": "Abscissa of the centre C, x_C = −R0 θ (m)"}}, "readouts": [{"label": "Angle θ0 = −x_C / R0", "expr": "deg(phi)", "unit": "deg", "digits": 2}, {"label": "I_C = M R0²", "expr": "M*R0^2", "unit": "kg m²", "digits": 4}, {"label": "I_G = M R0² (1 − 4/π²)", "expr": "M*R0^2*(1 - 4/pi^2)", "unit": "kg m²", "digits": 4}, {"label": "X_C = R0 θ0", "expr": "R0*phi", "unit": "m", "digits": 4}, {"label": "y_CM = (2R0/π)(1 − cos θ0)", "expr": "RG*(1 - cos(phi))", "unit": "m", "digits": 4}, {"label": "x_CM = R0 θ0 − (2R0/π) sin θ0", "expr": "R0*phi - RG*sin(phi)", "unit": "m", "digits": 4}, {"label": "Potential energy (2/π) M g R0 (1 − cos θ0)", "expr": "2/pi*M*g*R0*(1 - cos(phi))", "unit": "J", "digits": 4}, {"label": "Kinetic energy of translation at θ = 0, ((π − 2)/π²) M g R0 (1 − cos θ0)", "expr": "(pi - 2)/pi^2*M*g*R0*(1 - cos(phi))", "unit": "J", "digits": 4}, {"label": "Kinetic energy of rotation at θ = 0, ((π + 2)/π²) M g R0 (1 − cos θ0)", "expr": "(pi + 2)/pi^2*M*g*R0*(1 - cos(phi))", "unit": "J", "digits": 4}, {"label": "Small oscillations Ω = √(g / ((π − 2) R0))", "expr": "sqrt(g/((pi - 2)*R0))", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "CG", "at": ["xC", "yC", "0"], "comp": ["RG*sin(phi)", "-RG*cos(phi)", "0"], "scale": 1, "cls": "m3-acc"}]}

---

