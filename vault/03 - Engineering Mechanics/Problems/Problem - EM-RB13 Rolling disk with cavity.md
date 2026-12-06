---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-13
title: "Problem RB-13: Rolling disk with cavity"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-13: Rolling disk with cavity"
heading_solution: "Problem RB-13: Rolling disk with cavity"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-13: Rolling disk with cavity

## Statement

A heavy homogeneous sheet is in the form of a disc that has a circular hole with diameter equal to the disc radius $R$, as shown in the figure. The mass of the sheet is $m$. The sheet is in contact with a horizontal rough straight line with friction coefficient $\mu$. Initially, the vector from the disk geometrical center $O$ to the center of the hole is in the horizontal direction, as shown in the figure. The initial angular velocity of the sheet is $\omega$ and the initial velocity of $O$ is $\omega R$. In the subsequent motion, the sheet can roll with or without slip or even can lose contact with the line (assuming unilateral constraint).

* **(a)** Determine the position of the center of mass.
* **(b)** Determine the moment of inertia about $O$.
* **(c)** Determine the moment of inertia about the center of mass.
* **(d)** Determine the initial velocity of the disk point that is in contact with the line.
* **(e)** Reduce the motion to quadratures (i.e., integrals) for $\mu = 0$.
* **(f)** Reduce the motion to quadratures for $\mu \to \infty$.

![[attachments/EM/T8-RB13-figure.png]]
*Figure: Circular sheet of radius $R$ with a circular hole of diameter $R$ in contact with a horizontal line; the straight arrow marks the initial velocity $\omega R$ of $O$ and the curved clockwise arrow the initial spin. Source: Problems.pdf, p. 45.*

(From Prieto's book)

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous flat sheet $B$ of mass $m$: a disc of radius $R$ and centre $O$ with a circular hole of diameter $R$. Read from the figure: the hole is tangent to the rim from inside, so its centre $O_h$ is at the distance $R/2$ from $O$. The sheet moves in its own vertical plane on a horizontal rough line with friction coefficient $\mu$; the contact is unilateral. Gravity acts downwards.
* **Fixed frame:** $S_0\{Q; \mathcal B_0\}$, with origin $Q$ at the point of the line touched at the initial instant, $\mathbf i$ along the line to the right (the sense of the initial velocity of $O$), $\mathbf j$ vertical upwards and $\mathbf k$ out of the paper (⊙). It is inertial.
* **Body frame:** $S_B\{O; \mathbf i_B, \mathbf j_B, \mathbf k\}$, with $\mathbf i_B$ from $O$ towards the centre of the hole and $\mathbf j_B$ completing a right-handed basis in the plane.
* **Coordinates:** the abscissa $x$ and the height $y_O$ of $O$, and the angle $\theta$ from $\mathbf i$ to $\mathbf i_B$, positive counterclockwise about $\mathbf k$ (right-hand rule).
* **Initial conditions:** $\theta$ is zero (the hole to the right of $O$, as in the figure), $x$ is zero, $y_O$ is $R$, the velocity of $O$ is $\omega R$ along $\mathbf i$, and the sheet turns clockwise (read from the curved arrow of the figure). A clockwise rotation has its angular velocity into the paper (⊗), along minus $\mathbf k$, so the initial rate of $\theta$ is minus $\omega$.
* **Degrees of freedom:** a rigid body in plane motion has three coordinates. While the contact holds (normal reaction positive), no penetration fixes the height of $O$: two remain, $x$ and $\theta$ (case $\mu$ equal to zero, free slip). Rolling without slipping adds one more relation and leaves one, $\theta$ (case $\mu$ tending to infinity).
* **Unknowns of the dynamics:** the coordinates and the contact force: normal reaction $N$ and friction $F$ (zero for $\mu$ equal to zero, unknown for rolling without slip).

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the sheet (with the hole) | $m$ | kg |
| Radius of the disc | $R$ | m |
| Diameter of the hole; distance from $O$ to its centre | $R$; $R/2$ (read from the figure) | m |
| Friction coefficient | $\mu$ (cases 0 and infinite) | - |
| Initial velocity of $O$ | $\omega R\,\mathbf i$ | m/s |
| Initial angular velocity | $-\omega\,\mathbf k$ (clockwise) | rad/s |
| Gravity | $g$, along $-\mathbf j$ | m/s$^2$ |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb13-rotation.svg]]

> [!derivation] Body basis: rotation about k by the angle theta
> **Law:** simple rotation about the third axis, positive by the right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 12]
>
> View with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right, $\mathbf j$ up; positive $\theta$ is counterclockwise. Triangle of $\mathbf i_B$: hypotenuse 1, adjacent leg along $\mathbf i$ (cosine), opposite leg along $\mathbf j$ (sine). Triangle of $\mathbf j_B$: hypotenuse 1, adjacent leg along $\mathbf j$ (cosine), opposite leg along minus $\mathbf i$ (sine), because the tip of $\mathbf j$ turned counterclockwise about the outward $\mathbf k$ moves to the left.
>
> $$\begin{aligned}
> \mathbf i_B &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{(legs of the triangle of $\mathbf i_B$)} \\
> \mathbf j_B &= -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(legs of the triangle of $\mathbf j_B$; tip towards minus $\mathbf i$)} \\
> [{}_0R_B] &= \begin{bmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_B] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_B][{}_0R_B]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{B0} &= \dot\theta\,\mathbf k, \qquad \boldsymbol\alpha_{B0} = \ddot\theta\,\mathbf k \quad &\text{(single rotation about the fixed axis $\mathbf k$)} \\
> \dot{\mathbf i}_B &= \dot\theta\,\mathbf k\times\mathbf i_B = \dot\theta\,\mathbf j_B, \qquad \dot{\mathbf j}_B = \dot\theta\,\mathbf k\times\mathbf j_B = -\dot\theta\,\mathbf i_B \quad &\text{(Poisson)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \qquad \mathbf j_B = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j, \qquad \boldsymbol\omega_{B0} = \dot\theta\,\mathbf k}$$
>
> **Units:** the matrix is dimensionless; the angular velocity in $[\mathrm{T^{-1}}]$
> **Meaning:** with the clockwise initial spin the angle starts to decrease: the hole first moves downwards.

![[attachments/EM-SOL/rb13-geometry.svg]]

> [!derivation] Velocity of the contact body point and the no-penetration constraint
> **Law:** velocity field of the rigid body; no penetration at a contact with a fixed line
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.1; Notes.pdf, Sec. 13.2
>
> The rim is a circle of centre $O$ (the hole touches it at a single point), so the contact point $C$ is always straight below $O$, at the distance $R$.
>
> $$\begin{aligned}
> \mathbf r_0^O &= x\,\mathbf i + y_O\,\mathbf j, \qquad \mathbf r_O^C = -R\,\mathbf j \quad &\text{(coordinates of $O$; the radius to the contact is vertical)} \\
> \mathbf v_0^{C(B)} &= \mathbf v_0^O + \boldsymbol\omega_{B0}\times\mathbf r_O^C = \dot x\,\mathbf i + \dot y_O\,\mathbf j + \dot\theta\,\mathbf k\times\left(-R\,\mathbf j\right) \quad &\text{(velocity field from $O$, Eq. 9.3)} \\
> \dot\theta\,\mathbf k\times\left(-R\,\mathbf j\right) &= -R\,\dot\theta\left(\mathbf k\times\mathbf j\right) = R\,\dot\theta\,\mathbf i \quad &\text{($\mathbf k\times\mathbf j = -\mathbf i$)} \\
> \mathbf v_0^{C(B)} &= \left(\dot x + R\,\dot\theta\right)\mathbf i + \dot y_O\,\mathbf j \quad &\text{(collect)} \\
> \mathbf v_0^{C(B)}\cdot\mathbf j &= \dot y_O = 0 \quad &\text{(Eq. 13.1: the line is at rest and the normal is $\mathbf j$)} \\
> y_O(t) - y_O(0) &= \int_0^t \dot y_O\,dt' = 0 \quad &\text{(Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{y_O = R \ \text{(while in contact)}, \qquad \mathbf v_0^{C(B)} = \left(\dot x + R\,\dot\theta\right)\mathbf i}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$; the height in $[\mathrm L]$
> **Meaning:** the bracket is the slip velocity of the sheet on the line; it is zero when the sheet rolls without slipping.

> [!derivation] Part (d): initial velocity of the contact point
> **Law:** previous box at the initial instant
> **Source:** Notes.pdf, Eq. 9.3; Problems.pdf, p. 45
>
> $$\begin{aligned}
> \dot x(0) &= \omega R, \qquad \dot\theta(0) = -\omega \quad &\text{(initial data: clockwise spin)} \\
> \mathbf v_0^{C(B)}(0) &= \left(\omega R + R\,(-\omega)\right)\mathbf i \quad &\text{(substitute)} \\
> &= \mathbf 0 \quad &\text{(the two terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^{C(B)}(0) = \mathbf 0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the sheet is launched rolling without slip: the contact point is at rest at the initial instant, whatever the friction coefficient.

> [!derivation] Position, velocity and acceleration of G
> **Law:** position vector as a sum of segments; time derivatives with the chain rule
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 6]
>
> The centre of mass is on the line of $\mathbf i_B$, at the distance $R/6$ from $O$ on the side opposite to the hole (part (a), next section). Right triangle with hypotenuse $OG$ of length $R/6$ along minus $\mathbf i_B$: the horizontal leg $\tfrac R6\cos\theta$ (adjacent to $\theta$) points to the left and the vertical leg $\tfrac R6\sin\theta$ (opposite to $\theta$) points downwards.
>
> $$\begin{aligned}
> \mathbf r_0^G &= \mathbf r_0^O + \mathbf r_O^G = x\,\mathbf i + R\,\mathbf j - \frac R6\left(\cos\theta\,\mathbf i + \sin\theta\,\mathbf j\right) \quad &\text{(sum of segments; contact kept)} \\
> x_G &= x - \frac R6\cos\theta, \qquad y_G = R - \frac R6\sin\theta \quad &\text{(components)} \\
> \frac{d}{dt}\cos\theta &= -\sin\theta\,\dot\theta, \qquad \frac{d}{dt}\sin\theta = \cos\theta\,\dot\theta \quad &\text{(chain rule)} \\
> \dot x_G &= \dot x + \frac R6\sin\theta\,\dot\theta, \qquad \dot y_G = -\frac R6\cos\theta\,\dot\theta \quad &\text{(derivative of the components)} \\
> \ddot x_G &= \ddot x + \frac R6\left(\cos\theta\,\dot\theta^2 + \sin\theta\,\ddot\theta\right) \quad &\text{(product rule on $\sin\theta\,\dot\theta$)} \\
> \ddot y_G &= -\frac R6\left(\cos\theta\,\ddot\theta - \sin\theta\,\dot\theta^2\right) \quad &\text{(product rule on $\cos\theta\,\dot\theta$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G = \left(\dot x + \frac R6\sin\theta\,\dot\theta\right)\mathbf i - \frac R6\cos\theta\,\dot\theta\,\mathbf j, \qquad \ddot y_G = -\frac R6\left(\cos\theta\,\ddot\theta - \sin\theta\,\dot\theta^2\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the centre of mass circles around $O$ at the radius $R/6$ while $O$ translates; the same velocity follows from the velocity field, $\dot x\,\mathbf i + \dot\theta\,\mathbf k\times(-\tfrac R6\,\mathbf i_B)$.

### Center of Mass and Inertia Tensor

![[attachments/EM-SOL/rb13-composite.svg]]

> [!derivation] Part (a): centre of mass of the disc with a hole
> **Law:** additivity of the first moment over disjoint domains, the hole entering with negative mass; first symmetry theorem
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.8; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 17]
>
> Surface density $\sigma$ (homogeneous sheet). The full disc $D$ and the hole $H$ are each symmetric about their own centre, so each has its centre of mass at its centre.
>
> $$\begin{aligned}
> A &= \pi R^2 - \pi\left(\frac R2\right)^2 = \frac{3\pi R^2}{4} \quad &\text{(area of the sheet: disc minus hole)} \\
> \sigma &= \frac mA = \frac{4m}{3\pi R^2} \quad &\text{(mass over area)} \\
> m_D &= \sigma\,\pi R^2 = \frac{4m}{3}, \qquad m_H = \sigma\,\pi\left(\frac R2\right)^2 = \frac m3 \quad &\text{(masses of the full disc and of the hole)} \\
> m\,\mathbf r_O^G &= m_D\,\mathbf r_O^O - m_H\,\mathbf r_O^{O_h} \quad &\text{(additivity, the hole with negative mass)} \\
> &= \frac{4m}{3}\,\mathbf 0 - \frac m3\cdot\frac R2\,\mathbf i_B = -\frac{mR}{6}\,\mathbf i_B \quad &\text{(the centre of the hole is at $R/2$ along $\mathbf i_B$)} \\
> \mathbf r_O^G &= -\frac R6\,\mathbf i_B \quad &\text{(divide by $m$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_O^G = -\frac R6\,\mathbf i_B, \qquad \overline{OG} = \frac R6 \ \text{on the side opposite to the hole}}$$
>
> **Units:** $\sigma$ in kg/m$^2$; the distance in $[\mathrm L]$
> **Meaning:** removing material on one side moves the centre of mass to the other side; the line $OO_h$ is an axis of symmetry, so $G$ lies on it.

> [!derivation] Part (b): moment of inertia about the axis through O normal to the sheet
> **Law:** moment of inertia as an integral in polar coordinates (jacobian $r$); parallel axis theorem for the hole; additivity
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.48; Notes.pdf, Sec. 10.8.1; [Lecture 8, Slide 16]; [Lecture 8, Slide 17]
>
> Polar coordinates $(r, \alpha)$ about the centre of each circle; area element $r\,dr\,d\alpha$, so $dm = \sigma\,r\,dr\,d\alpha$; the squared distance to the normal axis through the centre is $r^2$.
>
> $$\begin{aligned}
> I_{D,O} &= \int_0^{2\pi}\int_0^{R}\sigma\,r^2\,r\,dr\,d\alpha = 2\pi\sigma\left[\frac{r^4}{4}\right]_0^R = 2\pi\sigma\left(\frac{R^4}{4} - 0\right) \quad &\text{(Eq. 10.11; antiderivative; Barrow)} \\
> &= \frac{\pi\sigma R^4}{2} = \frac{4m}{3\pi R^2}\cdot\frac{\pi R^4}{2} = \frac23\,m R^2 \quad &\text{(value of $\sigma$)} \\
> I_{H,O_h} &= \int_0^{2\pi}\int_0^{R/2}\sigma\,r^3\,dr\,d\alpha = 2\pi\sigma\left[\frac{r^4}{4}\right]_0^{R/2} = 2\pi\sigma\,\frac{R^4}{64} \quad &\text{(same integral, radius $R/2$)} \\
> &= \frac{4m}{3\pi R^2}\cdot\frac{\pi R^4}{32} = \frac{m R^2}{24} \quad &\text{(value of $\sigma$)} \\
> I_{H,O} &= I_{H,O_h} + m_H\left(\frac R2\right)^2 = \frac{mR^2}{24} + \frac m3\cdot\frac{R^2}{4} \quad &\text{(parallel axis theorem from $O_h$ to $O$)} \\
> &= \frac{mR^2}{24} + \frac{2mR^2}{24} = \frac{mR^2}{8} \quad &\text{(common denominator)} \\
> I_O &= I_{D,O} - I_{H,O} = \frac23\,mR^2 - \frac18\,mR^2 = \frac{16 - 3}{24}\,mR^2 \quad &\text{(additivity: the hole is subtracted)}
> \end{aligned}$$
>
> $$\boxed{I_O = \frac{13}{24}\,m R^2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** a full disc of mass $m$ would have $\tfrac12 mR^2$; the sheet has slightly more because the hole removes mass near the centre and the remaining mass is, on average, farther from $O$.

> [!derivation] Part (c): moment of inertia about the centre of mass
> **Law:** parallel axis theorem between $G$ and $O$; flat body
> **Source:** Notes.pdf, Eq. 10.48; Notes.pdf, Sec. 10.8.1; Notes.pdf, Eq. 10.22; [Lecture 8, Slide 16]
>
> $$\begin{aligned}
> I_O &= I_G + m\,\overline{OG}^2 \quad &\text{(parallel axis theorem: the axis through $G$ is the one of least moment)} \\
> I_G &= \frac{13}{24}\,mR^2 - m\,\frac{R^2}{36} \quad &\text{(distance $R/6$)} \\
> &= \frac{39 - 2}{72}\,mR^2 = \frac{37}{72}\,mR^2 \quad &\text{(common denominator 72)} \\
> P_{xz} &= \int x\,z\,dm = 0, \qquad P_{yz} = \int y\,z\,dm = 0 \quad &\text{(flat body in the plane $z = 0$)}
> \end{aligned}$$
>
> $$\boxed{I_G = \frac{37}{72}\,m R^2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** with zero products of inertia with the normal axis, the angular momentum about $G$ of the plane rotation is $I_G\dot\theta\,\mathbf k$.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G, kinetic and potential energy
> **Law:** linear momentum from $G$; angular momentum about $G$; Koenig's decomposition; potential of the weight
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 12.34; [Lecture 9, Slide 5]
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = m\left(\dot x + \frac R6\sin\theta\,\dot\theta\right)\mathbf i - m\,\frac R6\cos\theta\,\dot\theta\,\mathbf j \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{G,0} &= I_G\,\dot\theta\,\mathbf k = \frac{37}{72}\,mR^2\,\dot\theta\,\mathbf k \quad &\text{(Eq. 11.12; flat body)} \\
> \left(v_0^G\right)^2 &= \dot x^2 + \frac R3\sin\theta\,\dot x\,\dot\theta + \frac{R^2}{36}\left(\sin^2\theta + \cos^2\theta\right)\dot\theta^2 \quad &\text{(square of the binomial plus the second component)} \\
> T_0 &= \frac12\,m\left(v_0^G\right)^2 + \frac12\,I_G\,\dot\theta^2 \quad &\text{(Eq. 11.31)} \\
> &= \frac12\,m\left(\dot x^2 + \frac R3\sin\theta\,\dot x\,\dot\theta + \left(\frac{2}{72} + \frac{37}{72}\right)R^2\dot\theta^2\right) \quad &\text{($\sin^2 + \cos^2 = 1$; $\tfrac1{36} = \tfrac2{72}$)} \\
> &= \frac12\,m\left(\dot x^2 + \frac R3\sin\theta\,\dot x\,\dot\theta + \frac{13}{24}\,R^2\dot\theta^2\right) \quad &\text{($\tfrac{39}{72} = \tfrac{13}{24}$)} \\
> V_0 &= m\,g\,y_G = m\,g\,R\left(1 - \frac16\sin\theta\right) \quad &\text{(Eq. 12.34)}
> \end{aligned}$$
>
> $$\boxed{T_0 = \frac m2\left(\dot x^2 + \frac R3\sin\theta\,\dot x\,\dot\theta + \frac{13}{24}R^2\dot\theta^2\right), \qquad V_0 = mgR\left(1 - \frac16\sin\theta\right)}$$
>
> **Units:** J in every term ($[\mathrm{M\,L^2\,T^{-2}}]$)
> **Meaning:** the coefficient $\tfrac{13}{24}$ is $I_O/(mR^2)$: written from $O$, the energy is the translation of $O$, the rotation about $O$ and the cross term due to the offset of $G$.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb13-fbd.svg]]

The forces on the sheet while it touches the line, in the inertial frame:

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf j$ | applied |
| Normal reaction | $C$ | $N\,\mathbf j$, with $N \ge 0$ (unilateral) | constraint |
| Friction | $C$ | $F\,\mathbf i$: zero for $\mu$ equal to zero; unknown for rolling without slip | constraint |

> [!derivation] Force and moment equations
> **Law:** Newton's second law for the centre of mass; moment equation about $G$ with the vector product by its determinant
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.14; [Lecture 10, Slide 4]; [Lecture 10, Slide 5]
>
> The arm of the contact force from $G$: the contact point is $x\,\mathbf i$ (on the line, below $O$).
>
> $$\begin{aligned}
> m\,\ddot x_G &= F, \qquad m\,\ddot y_G = N - mg \quad &\text{(components of Eq. 12.8)} \\
> \mathbf r_G^C &= x\,\mathbf i - \left(x - \frac R6\cos\theta\right)\mathbf i - \left(R - \frac R6\sin\theta\right)\mathbf j = \frac R6\cos\theta\,\mathbf i - \left(R - \frac R6\sin\theta\right)\mathbf j \quad &\text{(head minus tail)} \\
> \mathbf M_G &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr \tfrac R6\cos\theta & -\left(R - \tfrac R6\sin\theta\right) & 0 \cr F & N & 0 \end{vmatrix} \quad &\text{(moment of the contact force; the weight has no arm)} \\
> &= \mathbf k\left(\frac R6\cos\theta\,N + \left(R - \frac R6\sin\theta\right)F\right) \quad &\text{(expand along the first row: only the $\mathbf k$ term survives)} \\
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 &= I_G\,\ddot\theta\,\mathbf k \quad &\text{(product rule; $\mathbf k$ fixed)} \\
> I_G\,\ddot\theta &= \frac R6\cos\theta\,N + \left(R - \frac R6\sin\theta\right)F \quad &\text{(Eq. 12.14 with the pole at $G$)}
> \end{aligned}$$
>
> $$\boxed{m\,\ddot x_G = F, \qquad N = m\left(g + \ddot y_G\right) = m\left(g - \frac R6\left(\cos\theta\,\ddot\theta - \sin\theta\,\dot\theta^2\right)\right), \qquad \frac{37}{72}\,mR^2\,\ddot\theta = \frac R6\cos\theta\,N + \left(R - \frac R6\sin\theta\right)F}$$
>
> **Units:** N for the force equations; N m for the moment equation
> **Meaning:** three equations for the two coordinates and the two contact forces, completed by the contact law: zero friction, or zero slip velocity.

> [!derivation] Power of the contact force
> **Law:** power of a force applied at a body point
> **Source:** Notes.pdf, Eq. 12.31; Notes.pdf, Eq. 12.33; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> \dot W_C &= \left(F\,\mathbf i + N\,\mathbf j\right)\cdot\mathbf v_0^{C(B)} \quad &\text{(power at the body point in contact)} \\
> &= \left(F\,\mathbf i + N\,\mathbf j\right)\cdot\left(\dot x + R\,\dot\theta\right)\mathbf i = F\left(\dot x + R\,\dot\theta\right) \quad &\text{(contact velocity of the kinematics section)}
> \end{aligned}$$
>
> $$\boxed{\dot W_C = F\left(\dot x + R\,\dot\theta\right)}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}][\mathrm{L\,T^{-1}}]$, W
> **Meaning:** the normal reaction never works; friction works only while the sheet slips. In both limiting cases of the statement the power is zero: with no friction the force is zero, with no slip the velocity is zero. The weight is conservative, so the mechanical energy is conserved in both cases (Eq. 12.33).

#### Part (e): quadratures for mu = 0

> [!derivation] First integral of the horizontal momentum
> **Law:** horizontal component of the force equation with no friction; Barrow's rule
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 11.3
>
> $$\begin{aligned}
> m\,\ddot x_G &= 0 \quad &\text{(no horizontal force)} \\
> \dot x_G(t) - \dot x_G(0) &= \int_0^t \ddot x_G\,dt' = 0 \quad &\text{(Barrow's rule)} \\
> \dot x_G(0) &= \omega R + \frac R6\sin 0\cdot(-\omega) = \omega R \quad &\text{(initial data)} \\
> \dot x + \frac R6\sin\theta\,\dot\theta &= \omega R \quad &\text{(velocity of $G$ of the kinematics section)} \\
> 6\,\dot x + R\,\dot\theta\sin\theta &= 6\,\omega R \quad &\text{(multiply by 6)} \\
> x(t) &= \omega R\,t - \frac R6\int_0^t\sin\theta\,\dot\theta\,dt' \quad &\text{(integrate from 0, with $x(0)$ zero)} \\
> \int_0^t\sin\theta\,\dot\theta\,dt' &= \int_0^{\theta}\sin u\,du = \left[-\cos u\right]_0^{\theta} = 1 - \cos\theta \quad &\text{(substitution $u = \theta(t')$, $du = \dot\theta\,dt'$; Barrow)}
> \end{aligned}$$
>
> $$\boxed{6\,\dot x + R\,\dot\theta\sin\theta = 6\,\omega R, \qquad x(t) = \omega R\,t - \frac R6\left(1 - \cos\theta(t)\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm L]$ in every term
> **Meaning:** with no friction the centre of mass keeps its initial horizontal velocity $\omega R$; $O$ oscillates about that uniform motion as $G$ turns around it.

> [!derivation] First integral of the energy
> **Law:** conservation of the mechanical energy (no work of the contact force)
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> T_0 + V_0 &= T_0(0) + V_0(0) \quad &\text{(Eq. 12.33)} \\
> \frac{48}{m}\left(T_0 + V_0\right) &= 24\,\dot x^2 + 8R\sin\theta\,\dot x\,\dot\theta + 13R^2\dot\theta^2 + 48gR - 8gR\sin\theta \quad &\text{(multiply the expressions of $T_0$ and $V_0$ by $48/m$)} \\
> \frac{48}{m}\left(T_0(0) + V_0(0)\right) &= 24\,\omega^2R^2 + 0 + 13R^2\omega^2 + 48gR - 0 \quad &\text{(initial data; $\sin 0 = 0$)} \\
> 24\,\dot x^2 + 13\,\dot\theta^2R^2 + 8\,\dot x\,\dot\theta R\sin\theta - 8gR\sin\theta &= 37\,\omega^2R^2 \quad &\text{(equate; $48gR$ cancels)}
> \end{aligned}$$
>
> $$\boxed{24\,\dot x^2 + 13\,\dot\theta^2R^2 + 8\,\dot x\,\dot\theta R\sin\theta - 8gR\sin\theta = 37\,\omega^2R^2}$$
>
> **Units:** $[\mathrm{L^2\,T^{-2}}]$ in every term
> **Meaning:** the second first integral. Two first integrals for two degrees of freedom reduce the motion to quadratures.

> [!derivation] Reduction to a quadrature in theta
> **Law:** elimination of the rate of $x$ between the two first integrals; separation of variables
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 2.6
>
> $$\begin{aligned}
> \dot x &= \omega R - \frac R6\sin\theta\,\dot\theta \quad &\text{(momentum integral)} \\
> 24\,\dot x^2 &= 24\,\omega^2R^2 - 8\,\omega R^2\sin\theta\,\dot\theta + \frac23\,R^2\sin^2\theta\,\dot\theta^2 \quad &\text{(square of the binomial times 24)} \\
> 8R\sin\theta\,\dot x\,\dot\theta &= 8\,\omega R^2\sin\theta\,\dot\theta - \frac43\,R^2\sin^2\theta\,\dot\theta^2 \quad &\text{(cross term)} \\
> R^2\dot\theta^2\left(13 - \frac23\sin^2\theta\right) - 8gR\sin\theta &= 13\,\omega^2R^2 \quad &\text{(substitute in the energy integral; the terms in $\omega\dot\theta$ cancel)} \\
> \dot\theta^2 &= \frac{39\,\omega^2R + 24\,g\sin\theta}{R\left(39 - 2\sin^2\theta\right)} \quad &\text{(multiply by 3 and divide)} \\
> \dot\theta &= -\sqrt{\frac{39\,\omega^2R + 24\,g\sin\theta}{R\left(39 - 2\sin^2\theta\right)}} \quad &\text{(negative root: initial rate $-\omega$)} \\
> t &= \int_{\theta}^{0}\sqrt{\frac{R\left(39 - 2\sin^2u\right)}{39\,\omega^2R + 24\,g\sin u}}\,du \quad &\text{(separate $dt = d\theta/\dot\theta$ and integrate from 0 to $\theta$)}
> \end{aligned}$$
>
> $$\boxed{t(\theta) = \int_{\theta}^{0}\sqrt{\frac{R\left(39 - 2\sin^2u\right)}{39\,\omega^2R + 24\,g\sin u}}\,du, \qquad x = \omega R\,t - \frac R6\left(1 - \cos\theta\right), \qquad y_O = R}$$
>
> **Units:** the integrand is $\sqrt{[\mathrm L]/[\mathrm{L\,T^{-2}}]} = [\mathrm T]$ per radian, so $t$ is in s
> **Meaning:** the quadrature gives $t(\theta)$, its inverse gives $\theta(t)$ and the momentum integral gives $x(t)$. It holds while the root stays real and the contact holds. If $39\omega^2R$ is smaller than $24g$ the rate vanishes where the sine of $\theta$ equals $-39\omega^2R/(24g)$ and the sheet rocks back (the integral is then continued with the other sign of the root).

#### Part (f): quadratures for mu tending to infinity

> [!derivation] Rolling without slip and its integrated form
> **Law:** zero velocity of the contact body point on a fixed line; Barrow's rule
> **Source:** Notes.pdf, Eq. 13.4; Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2
>
> With an unbounded friction coefficient the friction force can always reach the value that keeps the contact point at rest, and part (d) shows that this point starts at rest. So the sheet rolls without slipping for as long as it touches the line.
>
> $$\begin{aligned}
> \mathbf v_0^{C(B)} &= \left(\dot x + R\,\dot\theta\right)\mathbf i = \mathbf 0 \quad &\text{(Eq. 13.5)} \\
> \dot x &= -R\,\dot\theta \quad &\text{(component along $\mathbf i$)} \\
> x(t) - x(0) &= -R\left(\theta(t) - \theta(0)\right) \quad &\text{(integrate from 0 to $t$, Barrow's rule)} \\
> x &= -R\,\theta \quad &\text{(both zero at the start)}
> \end{aligned}$$
>
> $$\boxed{x = -R\,\theta, \qquad \dot x = -R\,\dot\theta}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** a clockwise rotation (decreasing angle) makes $O$ advance to the right by the arc unrolled on the line.

> [!derivation] Energy integral and quadrature for rolling without slip
> **Law:** conservation of the mechanical energy (the contact force acts at a point at rest); separation of variables
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 13.5; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> 24\,\dot x^2 + 13\,\dot\theta^2R^2 + 8\,\dot x\,\dot\theta R\sin\theta - 8gR\sin\theta &= 37\,\omega^2R^2 \quad &\text{(energy integral of part (e), valid because the power is zero)} \\
> 24R^2\dot\theta^2 + 13R^2\dot\theta^2 - 8R^2\dot\theta^2\sin\theta - 8gR\sin\theta &= 37\,\omega^2R^2 \quad &\text{(substitute the rate of $x$)} \\
> \dot\theta^2R\left(37 - 8\sin\theta\right) - 8g\sin\theta &= 37\,\omega^2R \quad &\text{(collect and divide by $R$)} \\
> \dot\theta &= -\sqrt{\frac{37\,\omega^2R + 8\,g\sin\theta}{R\left(37 - 8\sin\theta\right)}} \quad &\text{(negative root: initial rate $-\omega$)} \\
> t &= \int_{\theta}^{0}\sqrt{\frac{R\left(37 - 8\sin u\right)}{37\,\omega^2R + 8\,g\sin u}}\,du \quad &\text{(separate and integrate from 0 to $\theta$)}
> \end{aligned}$$
>
> $$\boxed{\dot\theta^2R\left(37 - 8\sin\theta\right) - 8g\sin\theta = 37\,\omega^2R, \qquad t(\theta) = \int_{\theta}^{0}\sqrt{\frac{R\left(37 - 8\sin u\right)}{37\,\omega^2R + 8\,g\sin u}}\,du, \qquad x = -R\,\theta}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$ in every term of the first integral; $t$ in s
> **Meaning:** one degree of freedom, one first integral, one quadrature. The coefficient $37 - 8\sin\theta$ is $24/(mR^2)$ times the moment of inertia about the contact point: $\tfrac{37}{72} mR^2$ plus $m$ times the squared distance from $G$ to $C$.

> [!derivation] Check: the moment equation gives the same motion
> **Law:** time derivative of the energy integral with the chain rule, compared with the moment equation with friction and normal reaction from the force equation
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13
>
> $$\begin{aligned}
> \frac{d}{dt}\left[\dot\theta^2R\left(37 - 8\sin\theta\right) - 8g\sin\theta\right] &= 2\dot\theta\ddot\theta R\left(37 - 8\sin\theta\right) - 8R\cos\theta\,\dot\theta^3 - 8g\cos\theta\,\dot\theta \quad &\text{(product and chain rules)} \\
> R\left(37 - 8\sin\theta\right)\ddot\theta - 4R\cos\theta\,\dot\theta^2 - 4g\cos\theta &= 0 \quad &\text{(set to zero and divide by $2\dot\theta$)} \\
> F &= m\,\ddot x_G = m\left(-R\,\ddot\theta + \frac R6\left(\cos\theta\,\dot\theta^2 + \sin\theta\,\ddot\theta\right)\right) \quad &\text{(force equation with the rate of $x$ of rolling)} \\
> \frac{37}{72}mR^2\ddot\theta - \frac R6\cos\theta\,N - \left(R - \frac R6\sin\theta\right)F &= \frac{mR}{24}\left[R\left(37 - 8\sin\theta\right)\ddot\theta - 4R\cos\theta\,\dot\theta^2 - 4g\cos\theta\right] \quad &\text{(substitute $N$ and $F$ and expand)}
> \end{aligned}$$
>
> $$\boxed{R\left(37 - 8\sin\theta\right)\ddot\theta - 4R\cos\theta\,\dot\theta^2 - 4g\cos\theta = 0}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$ in every term
> **Meaning:** the moment equation about $G$ is the same equation of motion times $mR/24$, so the energy integral is exactly its first integral (the expansion was also checked symbolically).

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Centre of mass | on the line from the centre of the hole through $O$, at $R/6$ from $O$ on the side opposite to the hole: $\mathbf r_O^G = -\tfrac R6\,\mathbf i_B$ |
| (b) Moment of inertia about $O$ (normal axis) | $I_O = \tfrac{13}{24}mR^2$ |
| (c) Moment of inertia about $G$ (normal axis) | $I_G = \tfrac{37}{72}mR^2$ |
| (d) Initial velocity of the contact point | $\mathbf 0$: the sheet starts rolling without slip |
| (e) Quadratures, no friction | $6\dot x + R\dot\theta\sin\theta = 6\omega R$; $24\dot x^2 + 13\dot\theta^2R^2 + 8\dot x\dot\theta R\sin\theta - 8gR\sin\theta = 37\omega^2R^2$; hence $\dot\theta^2 R(39 - 2\sin^2\theta) = 39\omega^2R + 24g\sin\theta$, $t = \int_\theta^0\sqrt{R(39 - 2\sin^2u)/(39\omega^2R + 24g\sin u)}\,du$, $x = \omega Rt - \tfrac R6(1 - \cos\theta)$ |
| (f) Quadratures, infinite friction | $x = -R\theta$; $\dot\theta^2R(37 - 8\sin\theta) - 8g\sin\theta = 37\omega^2R$; $t = \int_\theta^0\sqrt{R(37 - 8\sin u)/(37\omega^2R + 8g\sin u)}\,du$ |
| Validity of both | contact while $N = m\left(g - \tfrac R6(\cos\theta\,\ddot\theta - \sin\theta\,\dot\theta^2)\right) \gt 0$ |

**Check against the official key:** the key (Problems.pdf, p. 79) prints, for the frictionless case, the momentum integral and the energy integral, and for the case of infinite friction the single energy integral of rolling without slip. The three expressions obtained in the boxes of parts (e) and (f) are identical term by term, with the same coordinates: $x$ the abscissa of $O$ and $\theta$ the counterclockwise angle of the line from $O$ to the centre of the hole, zero at the start. Match. The key prints no value for parts (a) to (d); the quadratures written here are the explicit next step of its first integrals.

> [!derivation] Check: lift-off with the hole straight below O
> **Law:** vertical force equation with the reduced first integrals; unilateral contact
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Sec. 13.2
>
> With the hole straight below $O$ the sine of $\theta$ is minus one and its cosine is zero, so the angular acceleration drops out of the normal reaction.
>
> $$\begin{aligned}
> N &= m\left(g - \frac R6\left(0\cdot\ddot\theta + \dot\theta^2\right)\right) = m\left(g - \frac{R\,\dot\theta^2}{6}\right) \quad &\text{(normal reaction of the force equation)} \\
> \dot\theta^2 &= \frac{39\,\omega^2R - 24\,g}{37\,R} \quad &\text{(frictionless integral with the sine equal to $-1$)} \\
> N \lt 0 &\iff 39\,\omega^2R - 24\,g \gt 222\,g \iff \omega^2 \gt \frac{82}{13}\,\frac gR \quad &\text{(substitute and solve)} \\
> \dot\theta^2 &= \frac{37\,\omega^2R - 8\,g}{45\,R} \quad &\text{(rolling integral with the sine equal to $-1$)} \\
> N \lt 0 &\iff 37\,\omega^2R - 8\,g \gt 270\,g \iff \omega^2 \gt \frac{278}{37}\,\frac gR \quad &\text{(substitute and solve)}
> \end{aligned}$$
>
> $$\boxed{\text{lift-off if } \omega^2 \gt \frac{82}{13}\frac gR \approx 6.31\,\frac gR \ (\mu = 0), \qquad \omega^2 \gt \frac{278}{37}\frac gR \approx 7.51\,\frac gR \ (\mu \to \infty)}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ on both sides of each inequality
> **Meaning:** when the heavy side passes over the top fast enough, the centripetal acceleration of $G$ exceeds gravity and the sheet jumps off the line; the unilateral contact must therefore be checked along the motion.

**Limiting cases and consistency:**

* **Initial instant.** At the start the sine of $\theta$ is zero and both reduced integrals give a squared rate equal to the square of $\omega$, the initial data.
* **No hole.** For a full disc the centre of mass is at $O$, the terms in the sine of $\theta$ disappear (they come from the offset of $G$) and the rolling disc keeps a constant angular velocity, as a homogeneous disc rolling on a horizontal line must.
* **Slow launch.** If the launch is slow (the numerator of the reduced integral can vanish), the rate of $\theta$ becomes zero before the heavy side reaches the top and the sheet rocks back: it cannot make a full turn.
* **Dimensions.** Every term of the first integrals is in m$^2$/s$^2$ or m/s$^2$ after division by $R$; the quadratures give seconds.

> [!example] Interactive simulator
> sim: {"archetype": "rb-rolling-contact", "title": "Sheet with a hole rolling on the line (RB-13)", "intro": "Sample values: m = 1 kg, R = 1 m, ω = 2 rad/s, g = 9.81 m/s² (the statement leaves them symbolic). The default is the initial instant of the statement: O above the origin Q, the centre of the hole to the right of O (θ = 0, the blue mark is i_B, from O towards the hole), the velocity of O equal to ω R to the right and the sheet turning clockwise. The hole itself is not drawn; G is drawn at R/6 from O, on the side opposite to the hole. The slider is the abscissa x of O; the disc rolls without slip, x = −R θ, which is the case of part (f). The readouts of part (e) give the frictionless motion at the same angle θ. The point labelled C is the centre O of the disc and K the contact point.", "params": {"surface": "plane", "beta": 0, "shape": "disk", "r": 1.0, "e": -0.16666666666666666, "sdot": 2.0, "smin": -3, "smax": 3, "extent": 2.2, "m": 1, "R": 1.0, "omega": 2.0, "g": 9.81}, "defaults": {"s": 0}, "sliders": {"s": {"label": "Abscissa x of O (m)"}}, "readouts": [{"label": "Angle θ = −x / R (part f)", "expr": "deg(-s/R)", "unit": "deg", "digits": 2}, {"label": "(a) Distance from O to G, R/6, opposite to the hole", "expr": "R/6", "unit": "m", "digits": 4}, {"label": "x_G = x − (R/6) cos θ", "expr": "s - R/6*cos(phi)", "unit": "m", "digits": 4}, {"label": "(b) I_O = (13/24) m R²", "expr": "13/24*m*R^2", "unit": "kg m²", "digits": 4}, {"label": "(c) I_G = (37/72) m R²", "expr": "37/72*m*R^2", "unit": "kg m²", "digits": 4}, {"label": "(d) Initial velocity of the contact point, ω R − ω R", "expr": "omega*R - omega*R", "unit": "m/s", "digits": 4}, {"label": "(f) θ̇ = −√((37 ω² R + 8 g sin θ) / (R (37 − 8 sin θ)))", "expr": "-sqrt((37*omega^2*R + 8*g*sin(phi))/(R*(37 - 8*sin(phi))))", "unit": "rad/s", "digits": 4}, {"label": "(e) θ̇ = −√((39 ω² R + 24 g sin θ) / (R (39 − 2 sin²θ)))", "expr": "-sqrt((39*omega^2*R + 24*g*sin(phi))/(R*(39 - 2*sin(phi)^2)))", "unit": "rad/s", "digits": 4}, {"label": "(e) ẋ = ω R − R θ̇ sin θ / 6", "expr": "omega*R + R*sqrt((39*omega^2*R + 24*g*sin(phi))/(R*(39 - 2*sin(phi)^2)))*sin(phi)/6", "unit": "m/s", "digits": 4}, {"label": "Lift-off threshold, frictionless: ω² R / g = 82/13", "expr": "82/13", "unit": "", "digits": 3}, {"label": "Lift-off threshold, rolling: ω² R / g = 278/37", "expr": "278/37", "unit": "", "digits": 3}, {"label": "ω² R / g of these sample values", "expr": "omega^2*R/g", "unit": "", "digits": 3}]}

---

