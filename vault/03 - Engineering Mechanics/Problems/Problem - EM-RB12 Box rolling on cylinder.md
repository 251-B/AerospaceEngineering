---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-12
title: "Problem RB-12: Box rolling on cylinder"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-12: Box rolling on cylinder"
heading_solution: "Problem RB-12: Box rolling on cylinder"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-12: Box rolling on cylinder

## Statement

The homogeneous box, whose mass is $m$, is placed horizontally on the semicylindrical surface, such that contact is below the centroid $G$. Assuming that the box does not slip, derive the differential equation of motion governing the angle $\varphi$ by which the box rotates away from horizontal.

![[attachments/EM/T8-RB12-figure.png]]
*Figure: Box of width $b$ and height $h$ resting on a semicylindrical surface of radius $R$, with the centroid $G$ inside the box Source: Problems.pdf, p. 44.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous box of mass $m$, width $b$ and height $h$, resting on the fixed semicylindrical surface of radius $R$ and rolling on it without slipping, in the vertical plane of the figure. Gravity acts downwards. The box is a prism; its depth $c$ normal to the paper is not given and cancels from every result.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$ with origin $O$ at the centre of the semicircular section (the foot of the radius $R$ in the figure), $\mathbf i$ horizontal to the right, $\mathbf j$ vertical upwards and $\mathbf k$ out of the paper (⊙). The cylinder is at rest, so $S_0$ is inertial.
* **Body frame:** $S_B\{G; \mathbf i_B, \mathbf j_B, \mathbf k\}$, with $\mathbf i_B$ parallel to the bottom face (along the width $b$, to the right in the initial position) and $\mathbf j_B$ normal to it, from the bottom face towards the top face.
* **Points:** $T$ is the top of the cylinder (the initial contact point), $M$ is the body point at the middle of the bottom face (the body point that touches $T$ at the start) and $C$ is the current contact point.
* **Coordinate:** the angle $\varphi$ from $\mathbf i$ to $\mathbf i_B$, positive counterclockwise about $\mathbf k$ by the right-hand rule. It is the angle by which the box has turned away from the horizontal.
* **Degrees of freedom:** a rigid body in plane motion has three coordinates (two for $G$ and one angle). Keeping contact with the cylinder (no penetration, Notes.pdf, Eq. 13.1) removes one; rolling without slipping removes another, and in a plane problem this constraint can be integrated into a relation among the coordinates (Notes.pdf, Eq. 13.4). One degree of freedom remains: $\varphi$.
* **Unknowns of the dynamics:** $\varphi(t)$ and the two components of the contact force at $C$, the normal reaction $N$ and the friction force $F$ (unknown, because the box does not slip). Three scalar equations are available: two components of the force equation and the component along $\mathbf k$ of the moment equation.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the box, homogeneous | $m$ | kg |
| Width and height of the box | $b$, $h$ | m |
| Radius of the fixed cylinder | $R$ | m |
| Gravity | $g$, along $-\mathbf j$ | m/s$^2$ |
| Initial position | bottom face horizontal, $M$ on $T$, $G$ above $O$ | - |
| Contact | rolling without slipping, one contact point | - |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb12-rotation.svg]]

> [!derivation] Body basis: rotation about k by the angle phi
> **Law:** simple rotation about the third axis, positive by the right-hand rule; Poisson's formula for the derivative of a unit vector
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 12]
>
> View of the plane of motion with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right and $\mathbf j$ up; a positive $\varphi$ turns counterclockwise. Right triangle of $\mathbf i_B$: hypotenuse the unit vector $\mathbf i_B$, adjacent leg along $\mathbf i$ (cosine), opposite leg along $\mathbf j$ (sine). Right triangle of $\mathbf j_B$: hypotenuse $\mathbf j_B$, adjacent leg along $\mathbf j$ (cosine), opposite leg along $\mathbf i$ (sine); the tip of $\mathbf j$, turned counterclockwise about $\mathbf k$ pointing out of the paper, moves towards negative $\mathbf i$, hence the minus sign.
>
> $$\begin{aligned}
> \mathbf i_B &= \cos\varphi\,\mathbf i + \sin\varphi\,\mathbf j \quad &\text{(legs of the triangle of $\mathbf i_B$)} \\
> \mathbf j_B &= -\sin\varphi\,\mathbf i + \cos\varphi\,\mathbf j \quad &\text{(legs of the triangle of $\mathbf j_B$; tip carried towards minus $\mathbf i$)} \\
> [{}_0R_B] &= \begin{bmatrix} \cos\varphi & -\sin\varphi & 0 \cr \sin\varphi & \cos\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_B] &= 1\cdot\left(\cos\varphi\cos\varphi - (-\sin\varphi)\sin\varphi\right) = \cos^2\varphi + \sin^2\varphi = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_B][{}_0R_B]^T &= \begin{bmatrix} \cos^2\varphi + \sin^2\varphi & \cos\varphi\sin\varphi - \sin\varphi\cos\varphi & 0 \cr \sin\varphi\cos\varphi - \cos\varphi\sin\varphi & \sin^2\varphi + \cos^2\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf i &= \cos\varphi\,\mathbf i_B - \sin\varphi\,\mathbf j_B, \qquad \mathbf j = \sin\varphi\,\mathbf i_B + \cos\varphi\,\mathbf j_B \quad &\text{(rows of the matrix: the inverse is the transpose)} \\
> \boldsymbol\omega_{B0} &= \dot\varphi\,\mathbf k, \qquad \boldsymbol\alpha_{B0} = \ddot\varphi\,\mathbf k \quad &\text{(single rotation about the fixed axis $\mathbf k$; product rule with zero derivative of $\mathbf k$)} \\
> \dot{\mathbf i}_B &= \boldsymbol\omega_{B0}\times\mathbf i_B = \dot\varphi\,\mathbf k\times\mathbf i_B = \dot\varphi\,\mathbf j_B \quad &\text{(Poisson; $\mathbf k\times\mathbf i_B = \mathbf j_B$)} \\
> \dot{\mathbf j}_B &= \boldsymbol\omega_{B0}\times\mathbf j_B = \dot\varphi\,\mathbf k\times\mathbf j_B = -\dot\varphi\,\mathbf i_B \quad &\text{(Poisson; $\mathbf k\times\mathbf j_B = -\mathbf i_B$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \cos\varphi\,\mathbf i + \sin\varphi\,\mathbf j, \qquad \mathbf j_B = -\sin\varphi\,\mathbf i + \cos\varphi\,\mathbf j, \qquad \boldsymbol\omega_{B0} = \dot\varphi\,\mathbf k}$$
>
> **Units:** the matrix is dimensionless; the angular velocity in $[\mathrm{T^{-1}}]$
> **Meaning:** for a positive angle the box has turned counterclockwise: its left end has gone down and its right end up.

![[attachments/EM-SOL/rb12-geometry.svg]]

> [!derivation] Contact point on the cylinder (no penetration)
> **Law:** the bottom face is tangent to the cylinder at the contact point; the normal to a circle passes through its centre
> **Source:** Notes.pdf, Eq. 13.1; Notes.pdf, Sec. 13.2
>
> At the contact the two bodies share the normal. The normal to the flat bottom face is $\mathbf j_B$; the normal to the cylinder at $C$ is the unit vector along $OC$. So $OC$ is parallel to $\mathbf j_B$ and the radius $OC$ makes the angle $\varphi$ with the vertical. Right triangle with hypotenuse $OC$ of length $R$: the vertical leg is adjacent to the angle $\varphi$ at $O$, the horizontal leg is opposite to it and points to the left (towards negative $\mathbf i$) for a positive angle.
>
> $$\begin{aligned}
> \mathbf r_0^C &= R\,\mathbf j_B \quad &\text{(radius of length $R$ along the common normal)} \\
> &= R\left(-\sin\varphi\,\mathbf i + \cos\varphi\,\mathbf j\right) \quad &\text{($\mathbf j_B$ from the rotation box)} \\
> &= -R\sin\varphi\,\mathbf i + R\cos\varphi\,\mathbf j \quad &\text{(opposite leg to the left, adjacent leg upwards)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^C = R\,\mathbf j_B = -R\sin\varphi\,\mathbf i + R\cos\varphi\,\mathbf j}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** when the box tilts counterclockwise the contact point runs to the left along the cylinder, by the same angle as the box.

> [!derivation] Rolling without slipping: equal arcs
> **Law:** without slip the contact point sweeps equal arc lengths on both bodies
> **Source:** Notes.pdf, Eq. 13.3; Notes.pdf, Eq. 13.2
>
> On the cylinder the contact point has moved from $T$ to $C$ along an arc of radius $R$ and angle $\varphi$. On the box it has moved from $M$ along the straight bottom face. The tilt lowers the left half of the box onto the cylinder, so the contact moves towards the left end of the face, along minus $\mathbf i_B$ (the next box checks this sign with the velocity field).
>
> $$\begin{aligned}
> s_{\mathrm{cyl}}(t) - s_{\mathrm{cyl}}(0) &= R\,\varphi \quad &\text{(arc of a circle: radius times angle in radians)} \\
> s_{\mathrm{box}}(t) - s_{\mathrm{box}}(0) &= s_{\mathrm{cyl}}(t) - s_{\mathrm{cyl}}(0) \quad &\text{(Eq. 13.3)} \\
> \mathbf r_M^C &= -R\,\varphi\,\mathbf i_B \quad &\text{(distance $R\varphi$ along the face, towards its left end)} \\
> \mathbf r_0^M &= \mathbf r_0^C - \mathbf r_M^C \quad &\text{(sum of segments: $O$ to $C$, then $C$ back to $M$)} \\
> &= R\,\mathbf j_B + R\,\varphi\,\mathbf i_B \quad &\text{(previous box)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^M = R\,\varphi\,\mathbf i_B + R\,\mathbf j_B}$$
>
> **Units:** $[\mathrm L] = [\mathrm L][1]$, the angle is dimensionless
> **Meaning:** the middle of the bottom face sits at the distance $R\varphi$ from the contact point, measured along the face; the contact stays on the face while that distance is smaller than $b/2$.

> [!derivation] Check: the contact body point has zero velocity
> **Law:** rolling without slip on a fixed body; velocity field of the rigid body
> **Source:** Notes.pdf, Eq. 13.5; Notes.pdf, Eq. 9.3
>
> $$\begin{aligned}
> \mathbf v_0^M &= \frac{d}{dt}\left(R\,\varphi\,\mathbf i_B + R\,\mathbf j_B\right) = R\,\dot\varphi\,\mathbf i_B + R\,\varphi\,\dot{\mathbf i}_B + R\,\dot{\mathbf j}_B \quad &\text{(product rule; $R$ constant)} \\
> &= R\,\dot\varphi\,\mathbf i_B + R\,\varphi\,\dot\varphi\,\mathbf j_B - R\,\dot\varphi\,\mathbf i_B \quad &\text{(Poisson derivatives of the rotation box)} \\
> &= R\,\varphi\,\dot\varphi\,\mathbf j_B \quad &\text{(the terms along $\mathbf i_B$ cancel)} \\
> \mathbf v_0^{C(B)} &= \mathbf v_0^M + \boldsymbol\omega_{B0}\times\mathbf r_M^C \quad &\text{(velocity field from $M$ to the body point at $C$, Eq. 9.3)} \\
> \boldsymbol\omega_{B0}\times\mathbf r_M^C &= \dot\varphi\,\mathbf k\times\left(-R\,\varphi\,\mathbf i_B\right) = -R\,\varphi\,\dot\varphi\,\mathbf j_B \quad &\text{($\mathbf k\times\mathbf i_B = \mathbf j_B$)} \\
> \mathbf v_0^{C(B)} &= R\,\varphi\,\dot\varphi\,\mathbf j_B - R\,\varphi\,\dot\varphi\,\mathbf j_B = \mathbf 0 \quad &\text{(add)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^{C(B)} = \mathbf 0 = \mathbf v_0^{C(\mathrm{cyl})}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the body point of the box at the contact has the velocity of the fixed cylinder there, zero, which is Eq. 13.5. With the opposite sign of the segment from $M$ to $C$ the terms along $\mathbf j_B$ would cancel and those along $\mathbf i_B$ would add, giving $-2R\dot\varphi\,\mathbf i_B$, a tangential velocity of the contact body point (slipping); this confirms the choice of the previous box.

> [!derivation] Position, velocity and acceleration of G
> **Law:** position vector as a sum of segments; time derivatives with the product rule and Poisson's formula
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 6]
>
> The centre of mass is at the centre of the box (Center of Mass section), at the height $h/2$ above $M$ along $\mathbf j_B$.
>
> $$\begin{aligned}
> \mathbf r_0^G &= \mathbf r_0^M + \frac h2\,\mathbf j_B = R\,\varphi\,\mathbf i_B + \left(R + \frac h2\right)\mathbf j_B \quad &\text{(sum of segments)} \\
> x_G &= \mathbf r_0^G\cdot\mathbf i = R\,\varphi\cos\varphi - \left(R + \frac h2\right)\sin\varphi \quad &\text{(components of $\mathbf i_B$ and $\mathbf j_B$ along $\mathbf i$)} \\
> y_G &= \mathbf r_0^G\cdot\mathbf j = R\,\varphi\sin\varphi + \left(R + \frac h2\right)\cos\varphi \quad &\text{(components along $\mathbf j$)} \\
> \mathbf v_0^G &= R\,\dot\varphi\,\mathbf i_B + R\,\varphi\,\dot\varphi\,\mathbf j_B - \left(R + \frac h2\right)\dot\varphi\,\mathbf i_B \quad &\text{(product rule and Poisson derivatives)} \\
> &= -\frac h2\,\dot\varphi\,\mathbf i_B + R\,\varphi\,\dot\varphi\,\mathbf j_B \quad &\text{(collect along $\mathbf i_B$)} \\
> \mathbf a_0^G &= -\frac h2\,\ddot\varphi\,\mathbf i_B - \frac h2\,\dot\varphi\,\dot{\mathbf i}_B + R\left(\dot\varphi^2 + \varphi\,\ddot\varphi\right)\mathbf j_B + R\,\varphi\,\dot\varphi\,\dot{\mathbf j}_B \quad &\text{(product rule; derivative of $\varphi\dot\varphi$ by the product rule)} \\
> &= -\frac h2\,\ddot\varphi\,\mathbf i_B - \frac h2\,\dot\varphi^2\,\mathbf j_B + R\left(\dot\varphi^2 + \varphi\,\ddot\varphi\right)\mathbf j_B - R\,\varphi\,\dot\varphi^2\,\mathbf i_B \quad &\text{(Poisson derivatives)} \\
> &= \left(-\frac h2\,\ddot\varphi - R\,\varphi\,\dot\varphi^2\right)\mathbf i_B + \left(R\,\varphi\,\ddot\varphi + \left(R - \frac h2\right)\dot\varphi^2\right)\mathbf j_B \quad &\text{(collect)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G = -\frac h2\,\dot\varphi\,\mathbf i_B + R\,\varphi\,\dot\varphi\,\mathbf j_B, \qquad \mathbf a_0^G = \left(-\frac h2\,\ddot\varphi - R\,\varphi\,\dot\varphi^2\right)\mathbf i_B + \left(R\,\varphi\,\ddot\varphi + \left(R - \frac h2\right)\dot\varphi^2\right)\mathbf j_B}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$ in every term
> **Meaning:** the velocity of $G$ is the rotation about the contact point at rest: $\boldsymbol\omega_{B0}\times\mathbf r_C^G$ with $\mathbf r_C^G = R\varphi\,\mathbf i_B + \tfrac h2\,\mathbf j_B$ gives the same two components.

### Center of Mass and Inertia Tensor

> [!derivation] Centre of mass and moment of inertia about the axis through G normal to the plane
> **Law:** first symmetry theorem; definition of the moment of inertia as an integral over the volume
> **Source:** Notes.pdf, Sec. 10.3; Notes.pdf, Eq. 10.8; Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.15; [Lecture 8, Slide 10]
>
> Coordinates $x_B, y_B, z_B$ along $\mathbf i_B, \mathbf j_B, \mathbf k$ from the centre of the box; the box occupies $|x_B| \le b/2$, $|y_B| \le h/2$, $|z_B| \le c/2$. Homogeneous: $dm = \rho\,dx_B\,dy_B\,dz_B$ with $\rho$ the density.
>
> $$\begin{aligned}
> \rho &= \frac{m}{b\,h\,c} \quad &\text{(mass over volume)} \\
> x_{BG} &= y_{BG} = z_{BG} = 0 \quad &\text{(the three coordinate planes are planes of symmetry: first symmetry theorem)} \\
> I_{z_B} &= \int(x_B^2 + y_B^2)\,dm = \rho\int_{-c/2}^{c/2}\int_{-h/2}^{h/2}\int_{-b/2}^{b/2}(x_B^2 + y_B^2)\,dx_B\,dy_B\,dz_B \quad &\text{(Eq. 10.11)} \\
> \int_{-b/2}^{b/2}x_B^2\,dx_B &= \left[\frac{x_B^3}{3}\right]_{-b/2}^{b/2} = \frac{b^3}{24} - \left(-\frac{b^3}{24}\right) = \frac{b^3}{12} \quad &\text{(antiderivative; Barrow with both limits)} \\
> \int_{-h/2}^{h/2}y_B^2\,dy_B &= \left[\frac{y_B^3}{3}\right]_{-h/2}^{h/2} = \frac{h^3}{12} \quad &\text{(same steps)} \\
> I_{z_B} &= \rho\,c\left(h\,\frac{b^3}{12} + b\,\frac{h^3}{12}\right) \quad &\text{(the other two integrals give the lengths $h$, $b$ and $c$)} \\
> &= \frac{m}{b\,h\,c}\cdot\frac{c\,b\,h\left(b^2 + h^2\right)}{12} = \frac{m\left(b^2 + h^2\right)}{12} \quad &\text{(value of $\rho$)} \\
> P_{x_Bz_B} &= \int x_B\,z_B\,dm = 0, \qquad P_{y_Bz_B} = \int y_B\,z_B\,dm = 0 \quad &\text{(odd integrand in $z_B$ over a symmetric interval)}
> \end{aligned}$$
>
> $$\boxed{G \text{ at the centre of the box}, \qquad I_G = I_{z_B} = \frac{m\left(b^2 + h^2\right)}{12}, \qquad P_{x_Bz_B} = P_{y_Bz_B} = 0}$$
>
> **Units:** $\rho$ in kg/m$^3$; the moment of inertia in $[\mathrm M][\mathrm L^2]$
> **Meaning:** the depth $c$ cancels, so the box behaves as a rectangular plate. The two other moments of the tensor depend on $c$ but are not needed: with zero products of inertia with $\mathbf k$ the angular momentum of a plane rotation about $\mathbf k$ only involves $I_G$.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum about $G$ from the inertia tensor; Koenig's decomposition
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = m\,\dot\varphi\left(-\frac h2\,\mathbf i_B + R\,\varphi\,\mathbf j_B\right) \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{G,0} &= \bar{\bar I}_G\cdot\boldsymbol\omega_{B0} = I_G\,\dot\varphi\,\mathbf k \quad &\text{(Eq. 11.12; zero products with $\mathbf k$)} \\
> \left(v_0^G\right)^2 &= \dot\varphi^2\left(\frac{h^2}{4} + R^2\varphi^2\right) \quad &\text{(sum of the squared components in the orthonormal basis $\mathcal B_B$)} \\
> T_0 &= \frac12\,m\left(v_0^G\right)^2 + \frac12\,I_G\,\dot\varphi^2 \quad &\text{(Eq. 11.31)} \\
> &= \frac12\,m\,\dot\varphi^2\left(\frac{h^2}{4} + R^2\varphi^2 + \frac{b^2}{12} + \frac{h^2}{12}\right) \quad &\text{(substitute)} \\
> &= \frac12\,m\,\dot\varphi^2\left(\frac{b^2}{12} + \frac{h^2}{3} + R^2\varphi^2\right) \quad &\text{($\tfrac14 + \tfrac1{12} = \tfrac13$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf p_0 = m\,\dot\varphi\left(-\frac h2\,\mathbf i_B + R\,\varphi\,\mathbf j_B\right), \qquad \mathbf H_{G,0} = \frac{m\left(b^2 + h^2\right)}{12}\,\dot\varphi\,\mathbf k, \qquad T_0 = \frac12\,m\left(\frac{b^2}{12} + \frac{h^2}{3} + R^2\varphi^2\right)\dot\varphi^2}$$
>
> **Units:** kg m/s, kg m$^2$/s and J
> **Meaning:** the bracket of the kinetic energy times $m$ is the moment of inertia about the contact point (Steiner from $G$ with the arm of length squared $h^2/4 + R^2\varphi^2$); it grows as the box rolls away from the top.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb12-fbd.svg]]

The forces on the box, in the inertial frame (no inertia forces):

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf j = -mg\left(\sin\varphi\,\mathbf i_B + \cos\varphi\,\mathbf j_B\right)$ | applied |
| Normal reaction | $C$ | $N\,\mathbf j_B$, $N$ unknown (unilateral: positive while in contact) | constraint |
| Friction | $C$ | $F\,\mathbf i_B$, $F$ unknown (no slip: static friction) | constraint |

> [!derivation] Force equation in the body basis
> **Law:** Newton's second law for the centre of mass of a rigid body
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Sec. 13.2; [Lecture 10, Slide 4]
>
> $$\begin{aligned}
> m\,\mathbf a_0^G &= F\,\mathbf i_B + N\,\mathbf j_B - mg\left(\sin\varphi\,\mathbf i_B + \cos\varphi\,\mathbf j_B\right) \quad &\text{(Eq. 12.8 with the forces of the table)} \\
> m\left(-\frac h2\,\ddot\varphi - R\,\varphi\,\dot\varphi^2\right) &= F - mg\sin\varphi \quad &\text{($\mathbf i_B$ component)} \\
> m\left(R\,\varphi\,\ddot\varphi + \left(R - \frac h2\right)\dot\varphi^2\right) &= N - mg\cos\varphi \quad &\text{($\mathbf j_B$ component)}
> \end{aligned}$$
>
> $$\boxed{F = mg\sin\varphi - m\left(\frac h2\,\ddot\varphi + R\,\varphi\,\dot\varphi^2\right), \qquad N = mg\cos\varphi + m\left(R\,\varphi\,\ddot\varphi + \left(R - \frac h2\right)\dot\varphi^2\right)}$$
>
> **Units:** $[\mathrm M][\mathrm{L\,T^{-2}}]$, N, in every term
> **Meaning:** at rest in the initial position the contact force is the vertical reaction $N$ equal to the weight; once the box moves, friction is needed to keep the contact point at rest.

> [!derivation] Moment equation about G
> **Law:** moment equation about the centre of mass; vector product by its determinant
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.14; [Lecture 10, Slide 5]
>
> The pole is $G$: the extra term of Eq. 12.13 is the product of the velocity of $G$ with itself, zero, and the weight has no arm. The arm of the contact force goes from $G$ to $C$.
>
> $$\begin{aligned}
> \mathbf r_G^C &= \mathbf r_0^C - \mathbf r_0^G = R\,\mathbf j_B - R\,\varphi\,\mathbf i_B - \left(R + \frac h2\right)\mathbf j_B = -R\,\varphi\,\mathbf i_B - \frac h2\,\mathbf j_B \quad &\text{(head minus tail)} \\
> \mathbf M_G &= \mathbf r_G^C\times\left(F\,\mathbf i_B + N\,\mathbf j_B\right) = \begin{vmatrix} \mathbf i_B & \mathbf j_B & \mathbf k \cr -R\varphi & -h/2 & 0 \cr F & N & 0 \end{vmatrix} \quad &\text{(determinant in the basis $\mathcal B_B$)} \\
> &= \mathbf i_B\,(0) - \mathbf j_B\,(0) + \mathbf k\left(-R\,\varphi\,N - \left(-\frac h2\right)F\right) \quad &\text{(expand along the first row)} \\
> &= \left(\frac h2\,F - R\,\varphi\,N\right)\mathbf k \quad &\text{(simplify)} \\
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 &= I_G\,\ddot\varphi\,\mathbf k + I_G\,\dot\varphi\,\dot{\mathbf k} = I_G\,\ddot\varphi\,\mathbf k \quad &\text{(product rule; $\mathbf k$ is fixed)} \\
> I_G\,\ddot\varphi &= \frac h2\,F - R\,\varphi\,N \quad &\text{(equate the $\mathbf k$ components)}
> \end{aligned}$$
>
> $$\boxed{\frac{m\left(b^2 + h^2\right)}{12}\,\ddot\varphi = \frac h2\,F - R\,\varphi\,N}$$
>
> **Units:** $[\mathrm{M\,L^2}][\mathrm{T^{-2}}]$ on the left; $[\mathrm L][\mathrm{M\,L\,T^{-2}}]$ on the right, N m
> **Meaning:** the friction force, applied $h/2$ below $G$, and the normal reaction, applied $R\varphi$ to the side of $G$, are the only torques about the centre of mass.

> [!derivation] Equation of motion of the angle phi
> **Law:** elimination of the two contact unknowns between the three scalar equations
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 14.1
>
> $$\begin{aligned}
> \frac h2\,F &= \frac h2\,mg\sin\varphi - m\,\frac{h^2}{4}\,\ddot\varphi - m\,\frac h2\,R\,\varphi\,\dot\varphi^2 \quad &\text{(multiply the friction by $h/2$)} \\
> R\,\varphi\,N &= R\,\varphi\,mg\cos\varphi + m\,R^2\varphi^2\,\ddot\varphi + m\,R\,\varphi\left(R - \frac h2\right)\dot\varphi^2 \quad &\text{(multiply the normal reaction by $R\varphi$)} \\
> I_G\,\ddot\varphi &= \frac h2\,mg\sin\varphi - m\,\frac{h^2}{4}\,\ddot\varphi - m\,R^2\varphi^2\,\ddot\varphi - m\,R^2\varphi\,\dot\varphi^2 - mg\,R\,\varphi\cos\varphi \quad &\text{(subtract; the terms $\pm m\tfrac h2 R\varphi\dot\varphi^2$ cancel)} \\
> \left(\frac{b^2 + h^2}{12} + \frac{h^2}{4} + R^2\varphi^2\right)\ddot\varphi + R^2\varphi\,\dot\varphi^2 + g\left(R\,\varphi\cos\varphi - \frac h2\sin\varphi\right) &= 0 \quad &\text{(divide by $m$ and move every term to the left)} \\
> \frac{b^2 + h^2}{12} + \frac{h^2}{4} &= \frac{b^2}{12} + \frac{h^2}{3} \quad &\text{(add the fractions)}
> \end{aligned}$$
>
> $$\boxed{\left(\frac{b^2}{12} + \frac{h^2}{3} + R^2\varphi^2\right)\ddot\varphi + R^2\,\varphi\,\dot\varphi^2 + g\left(R\,\varphi\cos\varphi - \frac h2\sin\varphi\right) = 0}$$
>
> **Units:** $[\mathrm L^2][\mathrm{T^{-2}}]$ in every term (m$^2$/s$^2$)
> **Meaning:** a single second-order differential equation for the single degree of freedom. The gravity term contains the restoring part $gR\varphi\cos\varphi$, due to the shift of the contact point under $G$, and the overturning part $-g\tfrac h2\sin\varphi$, due to the height of $G$ above the face.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| Differential equation of motion of $\varphi$ | $\left(\tfrac{b^2}{12} + \tfrac{h^2}{3} + R^2\varphi^2\right)\ddot\varphi + R^2\varphi\dot\varphi^2 + g\left(R\varphi\cos\varphi - \tfrac h2\sin\varphi\right) = 0$ |
| Contact forces (by-product) | $F = mg\sin\varphi - m\left(\tfrac h2\ddot\varphi + R\varphi\dot\varphi^2\right)$ along $\mathbf i_B$; $N = mg\cos\varphi + m\left(R\varphi\ddot\varphi + (R - \tfrac h2)\dot\varphi^2\right)$ along $\mathbf j_B$ |
| Validity | the contact stays on the bottom face while $R\lvert\varphi\rvert \lt b/2$; $N \gt 0$ and enough friction |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the equation is checked with the energy integral and with limiting cases.

> [!derivation] Check: conservation of the mechanical energy gives the same equation
> **Law:** the contact force acts at a body point at rest and does no work; the weight is conservative
> **Source:** Notes.pdf, Eq. 12.31; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> \dot W_{C} &= \left(F\,\mathbf i_B + N\,\mathbf j_B\right)\cdot\mathbf v_0^{C(B)} = 0 \quad &\text{(power of the contact force; zero velocity of $C(B)$)} \\
> E &= T_0 + m\,g\,y_G = \frac12\,m\,J(\varphi)\,\dot\varphi^2 + m\,g\left(R\,\varphi\sin\varphi + \left(R + \frac h2\right)\cos\varphi\right) \quad &\text{(Eq. 12.34, with $J = \tfrac{b^2}{12} + \tfrac{h^2}{3} + R^2\varphi^2$)} \\
> \frac{dJ}{dt} &= \frac{dJ}{d\varphi}\,\dot\varphi = 2R^2\varphi\,\dot\varphi \quad &\text{(chain rule)} \\
> \frac{d}{dt}\left(\varphi\sin\varphi\right) &= \left(\sin\varphi + \varphi\cos\varphi\right)\dot\varphi \quad &\text{(product and chain rules)} \\
> \frac{dE}{dt} &= m\,J\,\dot\varphi\,\ddot\varphi + m\,R^2\varphi\,\dot\varphi^3 + m\,g\,\dot\varphi\left(R\sin\varphi + R\,\varphi\cos\varphi - \left(R + \frac h2\right)\sin\varphi\right) \quad &\text{(derivative term by term)} \\
> &= m\,\dot\varphi\left[J\,\ddot\varphi + R^2\varphi\,\dot\varphi^2 + g\left(R\,\varphi\cos\varphi - \frac h2\sin\varphi\right)\right] \quad &\text{(the terms $\pm gR\sin\varphi$ cancel; factor out)} \\
> 0 &= m\,\dot\varphi\cdot 0 \quad &\text{(Eq. 12.33: $E$ constant; the bracket is the equation of motion)}
> \end{aligned}$$
>
> $$\boxed{\frac12\left(\frac{b^2}{12} + \frac{h^2}{3} + R^2\varphi^2\right)\dot\varphi^2 + g\left(R\,\varphi\sin\varphi + \left(R + \frac h2\right)\cos\varphi\right) = \text{const}}$$
>
> **Units:** $[\mathrm{L^2\,T^{-2}}]$ (J/kg) in every term
> **Meaning:** a first integral of the equation of motion, obtained without the contact forces; its time derivative reproduces the bracket of the Newtonian equation term by term.

> [!derivation] Small oscillations about the initial position
> **Law:** first-order Taylor expansion about the equilibrium; harmonic oscillator
> **Source:** Notes.pdf, Sec. 14.4; Notes.pdf, Eq. 5.6
>
> $$\begin{aligned}
> \sin\varphi &\approx \varphi, \qquad \cos\varphi \approx 1 \quad &\text{(first order in $\varphi$)} \\
> R^2\varphi^2\,\ddot\varphi &\approx 0, \qquad R^2\varphi\,\dot\varphi^2 \approx 0 \quad &\text{(second and third order: dropped)} \\
> \left(\frac{b^2}{12} + \frac{h^2}{3}\right)\ddot\varphi + g\left(R - \frac h2\right)\varphi &= 0 \quad &\text{(linearized equation)}
> \end{aligned}$$
>
> $$\boxed{\ddot\varphi + \frac{g\left(R - h/2\right)}{b^2/12 + h^2/3}\,\varphi = 0, \qquad \text{stable if } R \gt \frac h2, \qquad \Omega = \sqrt{\frac{12\,g\left(R - h/2\right)}{b^2 + 4h^2}}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}][\mathrm L]/[\mathrm L^2] = [\mathrm{T^{-2}}]$, so the frequency is in rad/s
> **Meaning:** the height of $G$ has a minimum at the top position, so the box rocks back, when the height $h/2$ of $G$ above the contact is smaller than the radius $R$ of the cylinder; if $G$ is higher than that, its height has a maximum there and the box falls off.

**Limiting cases and consistency:**

* **Knife edge.** For a vanishing radius the equation becomes the one of an inverted pendulum pivoting about $M$: the coefficient of the angular acceleration is the moment of inertia about $M$ divided by the mass, and the only torque is the overturning one of the weight; the top position is then unstable, as expected.
* **Thin plank.** For a vanishing height the overturning term disappears and the box is stable on any cylinder: the contact point moves under the lowered side, which leaves $G$ on the raised side, so the weight always pulls it back.
* **Contact force at rest.** At the initial position with zero velocity the friction is zero and the normal reaction equals the weight.
* **Dimensions.** Every term of the equation of motion is in m$^2$/s$^2$; the frequency is in rad/s.

> [!example] Interactive simulator
> sim: {"archetype": "rb-planar-dynamics", "title": "Box rocking on the fixed cylinder (RB-12)", "intro": "Proportions read from the figure: R = 1 m, b = 1.7 m, h = 0.65 m, with m = 1 kg and g = 9.81 m/s². The default is the position of the statement: the box horizontal on the top of the cylinder, G above the centre O of the section, at rest (φ = 0). The slider is the angle φ, counterclockwise about k. The archetype turns the box about a fixed point: the point labelled A is the centre O of the cylinder, which is not drawn. The rectangle is therefore drawn turned about O, without the shift R φ of rolling; the true contact point C (blue arrow from O, R j_B) and the true segment from C to G of the rolling box (orange arrow, R φ i_B + (h/2) j_B) are drawn as two arrows, which lie on the arrow r at φ = 0, and the readouts give the true position of G. The rates and forces are those of a release from rest at the angle of the slider.", "params": {"shape": "rect", "a": 1.7, "b": 0.65, "px": 0, "py": -1.325, "zero": "up", "thetadot": 0, "extent": 1.8, "Rc": 1.0, "bw": 1.7, "hh": 0.65, "m": 1.0, "g": 9.81}, "defaults": {"theta": 0}, "sliders": {"theta": {"label": "Angle φ of the box (as θ)", "min": -60, "max": 60}}, "readouts": [{"label": "I_G = m (b² + h²) / 12", "expr": "m*(bw^2 + hh^2)/12", "unit": "kg m²", "digits": 4}, {"label": "x_G = R φ cos φ − (R + h/2) sin φ", "expr": "Rc*theta*cos(theta) - (Rc + hh/2)*sin(theta)", "unit": "m", "digits": 4}, {"label": "y_G = R φ sin φ + (R + h/2) cos φ", "expr": "Rc*theta*sin(theta) + (Rc + hh/2)*cos(theta)", "unit": "m", "digits": 4}, {"label": "Shift of the contact along the face, R φ", "expr": "Rc*theta", "unit": "m", "digits": 4}, {"label": "J(φ) = b²/12 + h²/3 + R² φ²", "expr": "(bw^2/12 + hh^2/3 + Rc^2*theta^2)", "unit": "m²", "digits": 4}, {"label": "Released from rest: φ̈ = −g (R φ cos φ − (h/2) sin φ) / J", "expr": "(-g*(Rc*theta*cos(theta) - hh/2*sin(theta))/(bw^2/12 + hh^2/3 + Rc^2*theta^2))", "unit": "rad/s²", "digits": 4}, {"label": "Friction F = m g sin φ − m (h/2) φ̈ (at rest)", "expr": "m*g*sin(theta) - m*hh/2*(-g*(Rc*theta*cos(theta) - hh/2*sin(theta))/(bw^2/12 + hh^2/3 + Rc^2*theta^2))", "unit": "N", "digits": 4}, {"label": "Normal reaction N = m g cos φ + m R φ φ̈ (at rest)", "expr": "m*g*cos(theta) + m*Rc*theta*(-g*(Rc*theta*cos(theta) - hh/2*sin(theta))/(bw^2/12 + hh^2/3 + Rc^2*theta^2))", "unit": "N", "digits": 4}, {"label": "Small oscillations Ω = √(12 g (R − h/2) / (b² + 4h²))", "expr": "sqrt(12*g*(Rc - hh/2)/(bw^2 + 4*hh^2))", "unit": "rad/s", "digits": 4}, {"label": "Stability margin R − h/2 (stable if positive)", "expr": "Rc - hh/2", "unit": "m", "digits": 4}, {"label": "Contact leaves the face at |φ| = b / (2R)", "expr": "deg(bw/(2*Rc))", "unit": "deg", "digits": 2}], "vectors": [{"label": "", "at": ["0", "0", "0"], "comp": ["-Rc*sin(theta)", "Rc*cos(theta)", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "", "at": ["-Rc*sin(theta)", "Rc*cos(theta)", "0"], "comp": ["Rc*theta*cos(theta) - hh/2*sin(theta)", "Rc*theta*sin(theta) + hh/2*cos(theta)", "0"], "scale": 1, "cls": "m3-acc"}]}

---

