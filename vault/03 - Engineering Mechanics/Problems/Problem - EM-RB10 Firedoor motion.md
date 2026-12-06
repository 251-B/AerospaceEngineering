---
type: problem
subject: Engineering Mechanics
unit: 7
id: rb-10
title: "Problem RB-10: Firedoor motion"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-10: Firedoor motion"
heading_solution: "Problem RB-10: Firedoor motion"
tags: [engineering-mechanics, problem, topic-7]
---
# Problem RB-10: Firedoor motion

## Statement

A heavy fire door is a rectangular plate with mass $m$. The door is suspended from the ceiling by two rigid links with negligible mass. The door is also tied to the wall by a cable. In case of an emergency, this cable is severed and the door swings under the restraint of the rigid links. Derive the first-order differential equation of motion that governs the angle of inclination $\theta$ of the rigid links. Also derive the expressions for the forces exerted by the links on the plate.

![[attachments/EM/T7-RB10-figure.png]]
*Figure: Fire door of height $h$, with the distance $b$ between the pins $A$ and $B$ of its top edge, hung from the ceiling by two rigid links of length $L$ at the points $A$ and $B$, with the angle $\theta$ measured from the vertical, and the cable to the wall at the right. Source: Problems.pdf, p. 44.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a heavy rectangular plate (the door) of mass $m$ and height $h$, moving in a vertical plane. It hangs from the ceiling by two rigid massless links of length $L$, pinned to the ceiling at $O_A$ and $O_B$ and to the top edge of the door at $A$ and $B$. The cable to the wall is cut at the initial instant and plays no part afterwards.
* **Geometry read from the figure:** the two ceiling pins are a distance $b$ apart, the same as $A$ and $B$, and the links are drawn parallel; $A$ and $B$ lie on the top edge, symmetric about the vertical midline of the door (the door is slightly wider than $b$). The centre of mass $G$ is the centre of the plate, a depth $h/2$ below the top edge, straight below the midpoint of $AB$.
* **Pins:** smooth, so each link carries only a force along its own line (proved in the free-body section); the force is called a tension, positive when it pulls the door towards the ceiling.
* **Fixed frame:** $S_0\{O_A; \mathbf i, \mathbf j, \mathbf k\}$ with origin at the ceiling pin of the left link, $\mathbf i$ horizontal to the right (towards the wall), $\mathbf j$ up and $\mathbf k$ out of the paper (⊙). It is inertial.
* **Body frame:** $S_B\{G; \mathbf i_B, \mathbf j_B, \mathbf k\}$ attached to the door, with $\mathbf i_B$ along the top edge from $A$ to $B$ and $\mathbf j_B$ up along the side.
* **Coordinate:** the angle $\theta$ of the links from the downward vertical, positive when the lower ends lie to the right of the ceiling pins, as drawn (door pushed towards the wall).
* **Degrees of freedom:** a plane rigid body has three; each link fixes the distance from a body point to a fixed point, which removes one each. One degree of freedom remains, $\theta$ (the door turns out not to rotate, see the next section).
* **Unknowns of the dynamics:** $\theta(t)$ and the two link tensions $T_A$ and $T_B$; three scalar equations are needed: two force components and one moment component.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the door, homogeneous | $m$ | kg |
| Height of the door | $h$ | m |
| Distance between the pins (ceiling and door) | $b$ | m |
| Length of each link, massless | $L$ | m |
| Gravity | $g$, along $-\mathbf j$ | m/s$^2$ |
| Initial angle when the cable is cut (not given; used only for the link forces) | $\theta_0$, at rest | rad |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb10-parallelogram.svg]]

> [!derivation] The links form a parallelogram: the door does not rotate
> **Law:** constraint of a rigid link (fixed distance between its two pins); vector sum around a closed loop
> **Source:** Notes.pdf, Sec. 9.3; Notes.pdf, Eq. 9.3; Problems.pdf, p. 44
>
> Call $\mathbf e_L$ the unit vector along the left link, from $O_A$ to $A$. Going around the loop $O_A \to A \to B \to O_B \to O_A$ the vectors add to zero.
>
> $$\begin{aligned}
> \overrightarrow{O_AA} + \overrightarrow{AB} + \overrightarrow{BO_B} + \overrightarrow{O_BO_A} &= \mathbf 0 \quad &\text{(closed loop)} \\
> L\,\mathbf e_L + b\,\mathbf i_B - \overrightarrow{O_BB} - b\,\mathbf i &= \mathbf 0 \quad &\text{(lengths of the links and of the two pin spacings)} \\
> \overrightarrow{O_BB} &= L\,\mathbf e_L + b\left(\mathbf i_B - \mathbf i\right) \quad &\text{(solve for the right link)} \\
> \left\lvert\overrightarrow{O_BB}\right\rvert^2 &= L^2 + 2Lb\,\mathbf e_L\cdot(\mathbf i_B - \mathbf i) + b^2\left\lvert\mathbf i_B - \mathbf i\right\rvert^2 \quad &\text{(square the previous row)} \\
> 0 &= b\left\lvert\mathbf i_B - \mathbf i\right\rvert^2 + 2L\,\mathbf e_L\cdot(\mathbf i_B - \mathbf i) \quad &\text{(impose the right link length, $\lvert\overrightarrow{O_BB}\rvert = L$, subtract $L^2$ and divide by $b$)} \\
> \mathbf i_B &= \mathbf i \quad &\text{(this root keeps the door parallel to the ceiling, as drawn; the other root is the crossed four-bar branch, which is not reached from the figure)} \\
> \overrightarrow{O_BB} &= L\,\mathbf e_L \quad &\text{(put $\mathbf i_B = \mathbf i$ in the third row of the development)} \\
> \boldsymbol\omega_{B0} &= \mathbf 0, \qquad \boldsymbol\alpha_{B0} = \mathbf 0 \quad &\text{($\mathbf i_B$ keeps its direction at every instant)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \mathbf i, \qquad \mathbf j_B = \mathbf j, \qquad \boldsymbol\omega_{B0} = \mathbf 0}$$
>
> **Units:** dimensionless basis; $\boldsymbol\omega_{B0}$ in $[\mathrm{T^{-1}}]$
> **Meaning:** with equal links and equal pin spacings the quadrilateral $O_A A B O_B$ is a parallelogram, so the top edge stays parallel to the ceiling: the door moves in curvilinear translation and every point of it describes a circle of radius $L$.

> [!derivation] Link basis: the right triangle of the link
> **Law:** projection of a unit vector on two perpendicular axes; rotation about the axis normal to the plane
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 1.15; [Lecture 7, Slide 12]
>
> The left link is the hypotenuse, of length $L$, of a right triangle whose horizontal leg (opposite to $\theta$) is $L\sin\theta$ and whose vertical leg (adjacent to $\theta$, measured from the downward vertical) is $L\cos\theta$. Define the unit vector $\mathbf e_n$ along the link from the door to the ceiling and the unit vector $\mathbf e_t$ normal to it, in the sense of increasing $\theta$. View with $\mathbf k$ out of the paper (⊙): $\mathbf e_t$ is $\mathbf i$ turned counterclockwise by $\theta$, and $\mathbf e_n$ is $\mathbf j$ turned by the same angle.
>
> $$\begin{aligned}
> \overrightarrow{O_AA} &= L\sin\theta\,\mathbf i - L\cos\theta\,\mathbf j \quad &\text{(opposite leg to the right, adjacent leg downwards)} \\
> \mathbf e_t &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf i$, opposite leg along $\mathbf j$)} \\
> \mathbf e_n &= -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{($\mathbf j$ turned counterclockwise about $\mathbf k$, out of the paper, leans to negative $\mathbf i$)} \\
> \det\begin{bmatrix} \cos\theta & -\sin\theta \cr \sin\theta & \cos\theta \end{bmatrix} &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(columns $\mathbf e_t$, $\mathbf e_n$ in $\{\mathbf i, \mathbf j\}$; orthonormal and right-handed)} \\
> \mathbf e_t\cdot\mathbf e_n &= -\cos\theta\sin\theta + \sin\theta\cos\theta = 0 \quad &\text{(product of the matrix by its transpose gives the identity)} \\
> \mathbf j &= \sin\theta\,\mathbf e_t + \cos\theta\,\mathbf e_n \quad &\text{(inverse change: rows of the matrix)} \\
> \frac{d\mathbf e_t}{dt} &= -\sin\theta\,\dot\theta\,\mathbf i + \cos\theta\,\dot\theta\,\mathbf j = \dot\theta\,\mathbf e_n \quad &\text{(chain rule; $\mathbf i$, $\mathbf j$ fixed)} \\
> \frac{d\mathbf e_n}{dt} &= -\cos\theta\,\dot\theta\,\mathbf i - \sin\theta\,\dot\theta\,\mathbf j = -\dot\theta\,\mathbf e_t \quad &\text{(chain rule)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_t = \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \qquad \mathbf e_n = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j, \qquad \overrightarrow{O_AA} = -L\,\mathbf e_n}$$
>
> **Units:** $[\mathrm L]$ for the position, unit vectors dimensionless
> **Meaning:** the link points from the ceiling down to the door along $-\mathbf e_n$; the derivatives of the two unit vectors are those of a basis turning at the rate of the links, which is not the rate of the door (zero).

![[attachments/EM-SOL/rb10-kinematics.svg]]

> [!derivation] Position, velocity and acceleration of G
> **Law:** position vector as a sum of segments; time derivatives in $S_0$ with the chain and product rules
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 9.3; [Lecture 7, Slide 6]
>
> $$\begin{aligned}
> \mathbf r_0^G &= \overrightarrow{O_AA} + \overrightarrow{AG} = L\sin\theta\,\mathbf i - L\cos\theta\,\mathbf j + \frac b2\,\mathbf i - \frac h2\,\mathbf j \quad &\text{(link, then half the pin spacing to the right and half the height down)} \\
> \mathbf r_0^G &= \left(L\sin\theta + \frac b2\right)\mathbf i - \left(L\cos\theta + \frac h2\right)\mathbf j \quad &\text{(collect)} \\
> \mathbf v_0^G &= L\cos\theta\,\dot\theta\,\mathbf i + L\sin\theta\,\dot\theta\,\mathbf j = L\,\dot\theta\,\mathbf e_t \quad &\text{(chain rule; $b$, $h$, $L$ constant)} \\
> \mathbf a_0^G &= L\,\ddot\theta\,\mathbf e_t + L\,\dot\theta\,\frac{d\mathbf e_t}{dt} \quad &\text{(product rule)} \\
> &= L\,\ddot\theta\,\mathbf e_t + L\,\dot\theta^2\,\mathbf e_n \quad &\text{(derivative of $\mathbf e_t$ from the link box)} \\
> \mathbf v_0^A &= \mathbf v_0^G + \boldsymbol\omega_{B0}\times\mathbf r_G^A = \mathbf v_0^G \quad &\text{(velocity field with zero angular velocity: all points move alike)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = \left(L\sin\theta + \frac b2\right)\mathbf i - \left(L\cos\theta + \frac h2\right)\mathbf j, \qquad \mathbf v_0^G = L\,\dot\theta\,\mathbf e_t, \qquad \mathbf a_0^G = L\,\ddot\theta\,\mathbf e_t + L\,\dot\theta^2\,\mathbf e_n}$$
>
> **Units:** $[\mathrm L]$, $[\mathrm{L\,T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$
> **Meaning:** $G$ moves on a circle of radius $L$ centred a distance $b/2$ to the right of $O_A$ and $h/2$ below it; its acceleration has a tangential part and a centripetal part pointing along the links, towards the ceiling.

### Center of Mass and Inertia Tensor

![[attachments/EM-SOL/rb10-plate.svg]]

> [!derivation] Centre of mass of the door
> **Law:** definition of the centre of mass of a homogeneous plate; symmetric limits
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.8; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 9]
>
> Take provisional axes $x'$, $y'$ through the centre of the rectangle, parallel to $\mathbf i_B$ and $\mathbf j_B$; call $w$ the width of the door (not given: read from the figure it is slightly larger than $b$). The plate covers $x'$ from $-w/2$ to $w/2$ and $y'$ from $-h/2$ to $h/2$.
>
> $$\begin{aligned}
> dm &= \frac{m}{w h}\,dx'\,dy' \quad &\text{(homogeneous: mass over area)} \\
> \int x'\,dm &= \frac{m}{wh}\,h\left[\frac{x'^2}{2}\right]_{-w/2}^{w/2} = \frac{m}{w}\left(\frac{w^2}{8} - \frac{w^2}{8}\right) = 0 \quad &\text{(inner integral in $y'$ gives $h$; Barrow with both limits)} \\
> \int y'\,dm &= \frac{m}{wh}\,w\left[\frac{y'^2}{2}\right]_{-h/2}^{h/2} = \frac{m}{h}\left(\frac{h^2}{8} - \frac{h^2}{8}\right) = 0 \quad &\text{(same steps)} \\
> \mathbf r_G^A &= -\frac b2\,\mathbf i + \frac h2\,\mathbf j, \qquad \mathbf r_G^B = \frac b2\,\mathbf i + \frac h2\,\mathbf j \quad &\text{(pins on the top edge, symmetric about the midline: read from the figure)}
> \end{aligned}$$
>
> $$\boxed{G \text{ at the centre of the plate}, \qquad \mathbf r_G^A = -\frac b2\,\mathbf i + \frac h2\,\mathbf j, \qquad \mathbf r_G^B = \frac b2\,\mathbf i + \frac h2\,\mathbf j}$$
>
> **Units:** $[\mathrm M\,\mathrm L]$ for the first moments, $[\mathrm L]$ for the arms
> **Meaning:** the first moments about the centre vanish, so $G$ is the centre of the rectangle; the arms from $G$ to the two pins are mirror images.

The inertia tensor of the door about $G$ is not needed: the angular momentum about $G$ is the tensor applied to the angular velocity, which is zero (see the next box), whatever the moments of inertia are. The width $w$ therefore never enters the answer.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum about $G$ from the inertia tensor; kinetic energy decomposed at $G$
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]; [Lecture 9, Slide 9]
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = m L\,\dot\theta\,\mathbf e_t \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{G,0} &= \bar{\bar I}_G\cdot\boldsymbol\omega_{B0} = \bar{\bar I}_G\cdot\mathbf 0 = \mathbf 0 \quad &\text{(Eq. 11.12; translation)} \\
> T_0 &= \frac12\,m\left(v_0^G\right)^2 + \frac12\,\boldsymbol\omega_{B0}\cdot\bar{\bar I}_G\cdot\boldsymbol\omega_{B0} = \frac12\,m L^2\dot\theta^2 + 0 \quad &\text{(Eq. 11.31; $\mathbf e_t$ is a unit vector)}
> \end{aligned}$$
>
> $$\boxed{\mathbf p_0 = m L\,\dot\theta\,\mathbf e_t, \qquad \mathbf H_{G,0} = \mathbf 0, \qquad T_0 = \frac12\,m L^2\dot\theta^2}$$
>
> **Units:** kg m/s, kg m$^2$/s, J
> **Meaning:** the door carries the kinetic energy of a point mass $m$ at the end of a pendulum of length $L$; it has no angular momentum about its own centre of mass.

### Free-Body Diagram and Equations of Motion

> [!derivation] Each massless link pulls along its own line
> **Law:** force and moment equations of a body of zero mass, with the pin forces at its two ends
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 4]
>
> Isolate the left link: the ceiling pin applies $\mathbf F_1$ at $O_A$, the door applies $\mathbf F_2$ at $A$; smooth pins apply no torque, and the link has no weight.
>
> $$\begin{aligned}
> \mathbf F_1 + \mathbf F_2 &= 0\cdot\mathbf a_0^{G_\ell} = \mathbf 0 \quad &\text{(Eq. 12.8 with zero mass)} \\
> \overrightarrow{O_AA}\times\mathbf F_2 &= \left.\frac{d\mathbf H_{O_A,0}}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 12.13 about the fixed pin; zero mass, zero angular momentum)} \\
> \mathbf F_2 &\parallel \overrightarrow{O_AA} \quad &\text{(a vector product of non-zero vectors vanishes only if they are parallel)}
> \end{aligned}$$
>
> $$\boxed{\text{force of the left link on the door: } T_A\,\mathbf e_n \text{ at } A, \qquad \text{right link: } T_B\,\mathbf e_n \text{ at } B}$$
>
> **Units:** N
> **Meaning:** by the third law the door receives the opposite of the force it applies to the link; it lies along the link, and $\mathbf e_n$ points from the door towards the ceiling, so positive $T_A$ and $T_B$ are tensions. The right link is parallel to the left one, so its force is along the same $\mathbf e_n$.

![[attachments/EM-SOL/rb10-fbd.svg]]

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf j = -mg(\sin\theta\,\mathbf e_t + \cos\theta\,\mathbf e_n)$ | applied |
| Left link | $A$ | $T_A\,\mathbf e_n$, $T_A$ unknown | constraint (two-force member) |
| Right link | $B$ | $T_B\,\mathbf e_n$, $T_B$ unknown | constraint (two-force member) |

> [!derivation] Force equation in the link basis
> **Law:** Newton's second law for the centre of mass of a rigid body
> **Source:** Notes.pdf, Eq. 12.8; [Lecture 10, Slide 4]
>
> $$\begin{aligned}
> m\left(L\,\ddot\theta\,\mathbf e_t + L\,\dot\theta^2\,\mathbf e_n\right) &= \left(T_A + T_B\right)\mathbf e_n - mg\left(\sin\theta\,\mathbf e_t + \cos\theta\,\mathbf e_n\right) \quad &\text{(Eq. 12.8 with the forces of the table)} \\
> m L\,\ddot\theta &= -mg\sin\theta \quad &\text{($\mathbf e_t$ component: the links have no component along $\mathbf e_t$)} \\
> m L\,\dot\theta^2 &= T_A + T_B - mg\cos\theta \quad &\text{($\mathbf e_n$ component)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta + \frac gL\sin\theta = 0, \qquad T_A + T_B = m\left(g\cos\theta + L\,\dot\theta^2\right)}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ in the first equation ($g/L$ in s$^{-2}$); N in the second
> **Meaning:** the door swings exactly like a simple pendulum of length $L$, independently of its size and mass; the sum of the tensions carries the normal component of the weight plus the centripetal force.

> [!derivation] Moment equation about G
> **Law:** moment equation about the centre of mass; moments of the link forces by their determinants
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 12.16; [Lecture 10, Slide 5]
>
> The pole is $G$: the extra term of Eq. 12.13 vanishes for the pole $G$, and the weight has no moment about it. The components of $\mathbf e_n$ in $\{\mathbf i, \mathbf j\}$ are $-\sin\theta$ and $\cos\theta$.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 &= \mathbf 0 \quad &\text{(angular momentum identically zero)} \\
> \mathbf r_G^A\times T_A\,\mathbf e_n &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr -b/2 & h/2 & 0 \cr -T_A\sin\theta & T_A\cos\theta & 0 \end{vmatrix} = T_A\left(-\frac b2\cos\theta + \frac h2\sin\theta\right)\mathbf k \quad &\text{(expand along the first row: only $\mathbf k$ survives)} \\
> \mathbf r_G^B\times T_B\,\mathbf e_n &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr b/2 & h/2 & 0 \cr -T_B\sin\theta & T_B\cos\theta & 0 \end{vmatrix} = T_B\left(\frac b2\cos\theta + \frac h2\sin\theta\right)\mathbf k \quad &\text{(expand along the first row)} \\
> 0 &= T_A\left(h\sin\theta - b\cos\theta\right) + T_B\left(h\sin\theta + b\cos\theta\right) \quad &\text{(Eq. 12.13 at $G$, $\mathbf k$ component, times 2)} \\
> 0 &= \left(T_A + T_B\right)h\sin\theta + \left(T_B - T_A\right)b\cos\theta \quad &\text{(regroup)}
> \end{aligned}$$
>
> $$\boxed{T_A - T_B = \left(T_A + T_B\right)\frac hb\tan\theta}$$
>
> **Units:** N m in every term before dividing by $b\cos\theta$
> **Meaning:** the door cannot rotate, so the two link forces must have no net moment about $G$; when the links lean ($\theta$ positive) the left link must pull harder.

> [!derivation] Link forces
> **Law:** solution of the two linear equations for the tensions
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 8]
>
> $$\begin{aligned}
> T_A &= \frac12\left[\left(T_A + T_B\right) + \left(T_A - T_B\right)\right] = \frac12\left(T_A + T_B\right)\left(1 + \frac hb\tan\theta\right) \quad &\text{(half the sum plus half the difference)} \\
> T_B &= \frac12\left[\left(T_A + T_B\right) - \left(T_A - T_B\right)\right] = \frac12\left(T_A + T_B\right)\left(1 - \frac hb\tan\theta\right) \quad &\text{(half the sum minus half the difference)}
> \end{aligned}$$
>
> $$\boxed{T_A = \frac m2\left(g\cos\theta + L\,\dot\theta^2\right)\left(1 + \frac hb\tan\theta\right), \qquad T_B = \frac m2\left(g\cos\theta + L\,\dot\theta^2\right)\left(1 - \frac hb\tan\theta\right)}$$
>
> **Units:** kg times m/s$^2$: N
> **Meaning:** at $\theta$ equal to zero each link carries half the load. If the tangent of the angle exceeds the ratio of the pin spacing to the height, the force of the right link changes sign: the link is rigid, so it is then in compression and pushes the door; the model stays valid (only a cable or string in its place would go slack).

#### First-order equation of motion

> [!derivation] First integral of the equation of motion
> **Law:** multiplication by the rate of the angle and integration in time (chain rule and Barrow's rule)
> **Source:** Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 12.33; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> \dot\theta\,\ddot\theta + \frac gL\sin\theta\,\dot\theta &= 0 \quad &\text{(multiply the equation of motion by the rate of the angle)} \\
> \frac{d}{dt}\left(\frac12\,\dot\theta^2\right) &= \dot\theta\,\ddot\theta, \qquad \frac{d}{dt}\left(-\cos\theta\right) = \sin\theta\,\dot\theta \quad &\text{(chain rule on each term)} \\
> \frac{d}{dt}\left(\frac12\,\dot\theta^2 - \frac gL\cos\theta\right) &= 0 \quad &\text{(sum of the two exact derivatives)} \\
> \left[\frac12\,\dot\theta^2 - \frac gL\cos\theta\right]_0^t &= 0 \quad &\text{(integrate from the initial instant; Barrow's rule)} \\
> \frac L2\,\dot\theta^2 - g\cos\theta &= \frac L2\,\dot\theta_0^2 - g\cos\theta_0 \equiv C \quad &\text{(multiply by $L$; both limits substituted)}
> \end{aligned}$$
>
> $$\boxed{\frac{L\,\dot\theta^2}{2} - g\cos\theta = C, \qquad C = -g\cos\theta_0 \text{ if released from rest at } \theta_0}$$
>
> **Units:** $[\mathrm L][\mathrm{T^{-2}}] = [\mathrm{L\,T^{-2}}]$ for both terms (energy per unit mass and length)
> **Meaning:** this is the energy integral of the door divided by $mL$: with the potential energy of the weight, the energy $\tfrac12 mL^2\dot\theta^2 - mg(L\cos\theta + h/2)$ is constant, because the link forces are normal to the velocity of their points of application.

> [!derivation] Link forces as functions of the angle (release from rest)
> **Law:** substitution of the first integral in the link forces
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.30
>
> $$\begin{aligned}
> L\,\dot\theta^2 &= 2g\left(\cos\theta - \cos\theta_0\right) \quad &\text{(first integral with $C = -g\cos\theta_0$)} \\
> T_A + T_B &= m\left(g\cos\theta + 2g\cos\theta - 2g\cos\theta_0\right) = mg\left(3\cos\theta - 2\cos\theta_0\right) \quad &\text{(sum of the tensions)}
> \end{aligned}$$
>
> $$\boxed{T_{A,B} = \frac{mg}{2}\left(3\cos\theta - 2\cos\theta_0\right)\left(1 \pm \frac hb\tan\theta\right)}$$
>
> **Units:** N
> **Meaning:** at the release ($\theta$ equal to $\theta_0$) the sum of the tensions drops to $mg\cos\theta_0$; at the bottom it reaches $mg(3 - 2\cos\theta_0)$, more than the weight, because of the centripetal force.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| Kinematics | curvilinear translation: $\boldsymbol\omega_{B0} = \mathbf 0$; $\mathbf v_0^G = L\dot\theta\,\mathbf e_t$ |
| First-order equation of motion | $\tfrac12 L\dot\theta^2 - g\cos\theta = C$ (from $\ddot\theta + \tfrac gL\sin\theta = 0$); $C = -g\cos\theta_0$ for release from rest |
| Force of the left link on the door (at $A$) | $T_A\,\mathbf e_n$, $T_A = \tfrac m2(g\cos\theta + L\dot\theta^2)(1 + \tfrac hb\tan\theta)$ |
| Force of the right link on the door (at $B$) | $T_B\,\mathbf e_n$, $T_B = \tfrac m2(g\cos\theta + L\dot\theta^2)(1 - \tfrac hb\tan\theta)$ |
| Unit vector along the links | $\mathbf e_n = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j$ (from the door to the ceiling) |

**Check against the official key:** `Problems.pdf` (p. 79, see [[Problem Set - Rigid Body Official Key]]) prints the first-order equation of motion, with the constant $C$ fixed by the initial conditions. It is the boxed first integral above, term by term: match. The key prints no link forces.

| Quantity | Official key | This solution |
| :--- | :--- | :--- |
| Equation of motion | $L\dot\theta^2/2 - g\cos\theta = C$ | $\tfrac12 L\dot\theta^2 - g\cos\theta = C$ |

**Limiting cases and consistency:**

* **Small swings.** For a small angle the sine is replaced by the angle and the door oscillates with the angular frequency of a simple pendulum, the square root of $g/L$, whatever its height and width: in translation the door behaves as a point mass at $G$ (Notes.pdf, Eq. 5.6; [Lecture 6, Slide 15]).
* **Vertical links.** At $\theta$ equal to zero the two tensions are equal, each one half of the weight plus the centripetal force: the symmetric case.
* **Moment balance.** About $G$ the horizontal components of the two tensions (both to the left, total $(T_A + T_B)\sin\theta$) act with the arm $h/2$ above $G$ and tend to turn the door; the unequal vertical components with arms $\mp b/2$ cancel that moment. Checked symbolically: the three equations solved together give the same tensions.
* **Energy.** The links do no work: each force is along $\mathbf e_n$ while its point moves along $\mathbf e_t$. Differentiating the boxed first integral returns the equation of motion.
* **Dimensions.** The equation of motion in s$^{-2}$, the first integral in m/s$^2$, the forces in N.

> [!example] Interactive simulator
> sim: {"archetype": "rb-planar-dynamics", "title": "Fire door on two parallel links (RB-10)", "intro": "Sample values read from the figure: L = b = h = 1 m, the cable cut at θ0 = 30° with the door at rest; m = 1 kg, g = 9.81 m/s². The bar is the left link O_A A, which turns about the ceiling pin: the archetype labels that pin A and the midpoint of the link G, and its weight arrow there only shows the direction of gravity (the links are massless). The door is drawn by the blue arrows: AB along its top edge, the right link from B up to its ceiling pin O_B, and AG to the centre of mass of the door, where its weight acts. The link forces T_A and T_B along e_n are in the readouts. The door translates (ω = 0), so every arrow follows θ. The rate and the forces are those of the release from rest at θ0; the rate exists only for |θ| ≤ θ0.", "params": {"shape": "bar", "L": 1, "zero": "down", "thetadot": 0, "extent": 2.0, "m": 1, "g": 9.81, "b": 1, "h": 1, "theta0d": 30}, "defaults": {"theta": 30}, "readouts": [{"label": "Rate from the first integral, θ̇ = √(2g (cos θ − cos θ0) / L)", "expr": "sqrt(2*g*(cos(theta) - cos(rad(theta0d)))/L)", "unit": "rad/s", "digits": 4}, {"label": "Constant C = −g cos θ0", "expr": "-g*cos(rad(theta0d))", "unit": "m/s²", "digits": 4}, {"label": "L θ̇² / 2 − g cos θ (equal to C)", "expr": "L*(2*g*(cos(theta) - cos(rad(theta0d)))/L)/2 - g*cos(theta)", "unit": "m/s²", "digits": 4}, {"label": "T_A = (mg/2)(3 cos θ − 2 cos θ0)(1 + (h/b) tan θ)", "expr": "m*g/2*(3*cos(theta) - 2*cos(rad(theta0d)))*(1 + h/b*tan(theta))", "unit": "N", "digits": 4}, {"label": "T_B = (mg/2)(3 cos θ − 2 cos θ0)(1 − (h/b) tan θ)", "expr": "m*g/2*(3*cos(theta) - 2*cos(rad(theta0d)))*(1 - h/b*tan(theta))", "unit": "N", "digits": 4}, {"label": "T_A + T_B = m g (3 cos θ − 2 cos θ0)", "expr": "m*g*(3*cos(theta) - 2*cos(rad(theta0d)))", "unit": "N", "digits": 4}, {"label": "Kinetic energy of the door (1/2) m L² θ̇²", "expr": "0.5*m*L^2*(2*g*(cos(theta) - cos(rad(theta0d)))/L)", "unit": "J", "digits": 4}, {"label": "Small swings: ω = √(g/L)", "expr": "sqrt(g/L)", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "AB", "at": ["L*sin(theta)", "-L*cos(theta)", "0"], "comp": ["b", "0", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "right link", "at": ["b + L*sin(theta)", "-L*cos(theta)", "0"], "comp": ["-L*sin(theta)", "L*cos(theta)", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "AG", "at": ["L*sin(theta)", "-L*cos(theta)", "0"], "comp": ["b/2", "-h/2", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "mg (door)", "at": ["L*sin(theta) + b/2", "-L*cos(theta) - h/2", "0"], "comp": ["0", "-m*g", "0"], "scale": 0.04, "cls": "m3-w"}]}

---

