---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-35
title: "Problem 35: String with Two Particles on a Cylinder"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 35: String with Two Particles on a Cylinder"
heading_solution: "Problem 35: String with Two Particles on a Cylinder"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 35: String with Two Particles on a Cylinder

## Statement

Two heavy particles $P$ and $Q$ of mass $m$ each are connected by an inextensible massless string of constant length $L$. Part of this string rests on top of a cylinder of radius $R$ and center at $O$. The string can slide over the cylinder without friction, and remains tense at all times. Furthermore, $P$ and $Q$ are also connected by a spring of zero natural length and stiffness $k$. We define the inertial reference frame $S_0$ as shown in the figure. We denote as $A$ and $B$ the points of tangency of the string with the cylinder.

![[attachments/EM/T3-P35-figure.png]]
*Figure: String over the cylinder of radius R centred at O with tangency points A and B, particles P and Q joined by the spring k Source: Problems.pdf, p. 23.*

* **(a)** How many degrees of freedom does this system have? Define your own generalized coordinates to parametrize the configuration of the system. You will use them in the rest of the problem.
* **(b)** Write down the general expression of the position, velocity and acceleration vectors of $P$ and $Q$ relative to the $S_0$ reference frame as a function of your chosen coordinates and their time derivatives.
* **(c)** Write down the expression of all forces acting on $P$ and $Q$.
* **(d)** Discuss whether the mechanical energy of $P$ is conserved; if so, write down the expression of the corresponding potential energy.
* **(e)** Consider now that we restrict the motion of the system to symmetric configurations about the $Oy$ axis only. What is the number of degrees of freedom now? Find the mathematical relations that exist between your previously-defined coordinates in this case.
* **(f)** Find the approximate value of your coordinates when the system is in equilibrium and the configuration is symmetric about the $Oy$ axis. To do so, assume that the deviation from the vertical of the $AP$ and $BQ$ segments is small, and linearize the equations of motion. Find the angular frequency of the oscillations around this equilibrium configuration.

---


## Solution

### Reference Frames, Bases and Coordinates

Two heavy particles $P$ and $Q$ of mass $m$ hang from the two ends of an inextensible massless string of length $L$ that lies over a smooth fixed cylinder of radius $R$ and centre $O$, touching it between the tangency points $A$ and $B$; a spring of zero natural length and stiffness $k$ joins $P$ and $Q$ (Problems.pdf, p. 23). The statement asks for the degrees of freedom and a set of coordinates, the kinematics, the forces, the mechanical energy of $P$, the symmetric configurations and, for them, the equilibrium and the frequency of small oscillations. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7, with the coordinates of the official key.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ of the figure, origin at the centre of the cylinder (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ along $Ox$ (to the right), $\mathbf j$ along $Oy$ (vertical, **upward**), $\mathbf k$ along the axis of the cylinder, out of the paper |
| Basis at $A$ | $\mathcal B_1 = \{\mathbf e_A, \mathbf e_\theta, \mathbf k\}$, $\mathcal B_0$ turned by $\theta$ about $\mathbf k$: $\mathbf e_A$ from $O$ to $A$, $\mathbf e_\theta$ tangent to the cylinder at $A$, counterclockwise |
| Basis at $B$ | $\mathcal B_2 = \{\mathbf e_B, \mathbf e_\psi, \mathbf k\}$, $\mathcal B_0$ turned by $\psi$ about $\mathbf k$: $\mathbf e_B$ from $O$ to $B$, $\mathbf e_\psi$ tangent at $B$, counterclockwise |
| Coordinates (a) | $\theta$, polar angle of $A$ from $Ox$; $\psi$, polar angle of $B$ from $Ox$ (with $\psi \gt \theta$); $\xi$, length of the straight segment $AP$. The length of $BQ$ is the auxiliary quantity $\zeta = L - \xi - R(\psi - \theta)$ |
| Hypotheses | motion in the plane $Oxy$ of the figure; the string is tense, touches the cylinder only along the arc from $A$ to $B$ over the top and slides on it without friction; the particles and the spring never touch the cylinder |
| Constraints | $P$ and $Q$ in the plane (2 equations, holonomic, stationary, bilateral); string: $\xi + R(\psi - \theta) + \zeta = L$, with each straight segment tangent to the cylinder (1 equation joining the two particles, holonomic, stationary, **unilateral**: the string can only pull) ([Lecture 3, Slide 17]; [Lecture 3, Slide 21]) |
| Degrees of freedom (a) | 6 coordinates of two particles minus 3 constraint equations: 3, namely $\theta(t)$, $\psi(t)$, $\xi(t)$ ([Lecture 3, Slide 4]) |
| Data | $m$ [kg], $L$ [m], $R$ [m], $k$ [N m$^{-1}$], $g$ [m s$^{-2}$] |
| Applied forces | weights $-mg\,\mathbf j$ on each particle; spring of zero natural length, $k\overrightarrow{PQ}$ on $P$ and $-k\overrightarrow{PQ}$ on $Q$ (Notes.pdf, Sec. 7.5) |
| Constraint forces | tension $T \ge 0$ of the string, along $PA$ on $P$ and along $QB$ on $Q$; the same magnitude at both ends (massless string on a smooth cylinder, [Lecture 3, Slide 17]); the cylinder acts on the string only |

![[attachments/EM-SOL/p35-plane.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p35-rotations-k.svg]]

> [!derivation] Bases at the tangency points: two rotations about k
> **Law:** elementary rotations about the third axis; change of basis matrices and their checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24
>
> View along $\mathbf k$, out of the paper (⊙), since $\mathbf k$ is the cross product of $\mathbf i$ (to the right) and $\mathbf j$ (up): positive angles are counterclockwise, as $\theta$ and $\psi$ in the figure. $\mathbf e_A$ is $\mathbf i$ turned by $\theta$: hypotenuse 1, adjacent leg $\cos\theta$ along $\mathbf i$, opposite leg $\sin\theta$ along $\mathbf j$. $\mathbf e_\theta$ is $\mathbf j$ turned by $\theta$: adjacent leg $\cos\theta$ along $\mathbf j$, opposite leg $\sin\theta$ along minus $\mathbf i$ (the upward vector turned counterclockwise leans to the left: the minus sign). The basis at $B$ is the same construction with the angle $\psi$.
>
> $$\begin{aligned}
> \mathbf e_A &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{(right triangle of $\mathbf e_A$)} \\
> \mathbf e_\theta &= -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(right triangle of $\mathbf e_\theta$: opposite leg on $-\mathbf i$)} \\
> \mathbf e_B &= \cos\psi\,\mathbf i + \sin\psi\,\mathbf j \quad &\text{(same triangles with $\psi$)} \\
> \mathbf e_\psi &= -\sin\psi\,\mathbf i + \cos\psi\,\mathbf j \quad &\text{(same triangles with $\psi$)} \\
> \mathbf e_A\times\mathbf e_\theta &= \left(\cos^2\theta + \sin^2\theta\right)\mathbf k = \mathbf k \quad &\text{(right-handed; $\mathbf i\times\mathbf j = \mathbf k$, $\mathbf j\times\mathbf i = -\mathbf k$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos\theta\cos\theta + \sin\theta\sin\theta\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{12} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(row 1 times row 2; row 3 is the unit row of $\mathbf k$)} \\
> \mathbf j &= \sin\theta\,\mathbf e_A + \cos\theta\,\mathbf e_\theta \quad &\text{(second row of $[{}_0R_1]$, Eq. 1.14)} \\
> \mathbf j &= \sin\psi\,\mathbf e_B + \cos\psi\,\mathbf e_\psi \quad &\text{(second row of $[{}_0R_2]$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad [{}_0R_2] = \begin{pmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det = 1, \quad RR^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** each tangency point carries its own polar basis; the checks of $[{}_0R_2]$ are those of $[{}_0R_1]$ with $\psi$ in place of $\theta$.

> [!derivation] Length of the second straight segment
> **Law:** inextensible string: straight segments plus the wound arc equal the total length
> **Source:** [Lecture 3, Slide 17]; Problems.pdf, p. 23
>
> The string touches the cylinder from $A$, at the polar angle $\theta$, counterclockwise over the top to $B$, at $\psi$; the arc is the radius times the angle it spans.
>
> $$\begin{aligned}
> \text{arc } AB &= R\left(\psi - \theta\right) \quad &\text{(radius times the angle from $A$ to $B$)} \\
> \xi + R\left(\psi - \theta\right) + \zeta &= L \quad &\text{(constant length)} \\
> \zeta &= L - \xi - R\left(\psi - \theta\right) \quad &\text{(solved for the length of $BQ$)}
> \end{aligned}$$
>
> $$\boxed{\zeta = L - \xi - R\left(\psi - \theta\right)}$$
>
> **Units:** $[\mathrm{L}]$ in every term ($\theta$, $\psi$ in radians)
> **Meaning:** the length of $BQ$ is not a fourth coordinate: it follows from the three chosen ones.

> [!derivation] Position vectors of both particles
> **Law:** position vectors as sums of partial vectors; tangency of the straight segments
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Sec. 7.4; Problems.pdf, p. 23
>
> Each straight segment is tangent to the cylinder at its tangency point, so it is perpendicular to the radius there. At $A$ the wound part continues counterclockwise (along $\mathbf e_\theta$), so $AP$ leaves along minus $\mathbf e_\theta$, down and to the right. At $B$ the wound part continues clockwise (along minus $\mathbf e_\psi$), so $BQ$ leaves along $\mathbf e_\psi$, down and to the left. Since $AP$ is perpendicular to $OA$, which makes the angle $\theta$ with the horizontal, $AP$ makes the angle $\theta$ with the downward vertical: in its right triangle the hypotenuse is $\xi$, the vertical leg $\xi\cos\theta$ (adjacent, downwards) and the horizontal leg $\xi\sin\theta$ (opposite, to the right). In the same way $BQ$ makes the angle $\pi - \psi$ with the downward vertical: hypotenuse $\zeta$, horizontal leg $\zeta\sin(\pi - \psi)$ to the left and vertical leg $\zeta\cos(\pi - \psi)$ downwards.
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OA} + \overrightarrow{AP} = R\,\mathbf e_A - \xi\,\mathbf e_\theta \quad &\text{(radius to $A$; segment along $-\mathbf e_\theta$)} \\
> &= \left(R\cos\theta + \xi\sin\theta\right)\mathbf i + \left(R\sin\theta - \xi\cos\theta\right)\mathbf j \quad &\text{($\mathcal B_1$ in $\mathcal B_0$)} \\
> \mathbf r_0^Q &= \overrightarrow{OB} + \overrightarrow{BQ} = R\,\mathbf e_B + \zeta\,\mathbf e_\psi \quad &\text{(radius to $B$; segment along $\mathbf e_\psi$)} \\
> &= \left(R\cos\psi - \zeta\sin\psi\right)\mathbf i + \left(R\sin\psi + \zeta\cos\psi\right)\mathbf j \quad &\text{($\mathcal B_2$ in $\mathcal B_0$)} \\
> \sin\left(\pi - \psi\right) &= \sin\psi, \quad \cos\left(\pi - \psi\right) = -\cos\psi \quad &\text{(supplementary angles: legs $\zeta\sin\psi$ to the left, $-\zeta\cos\psi$ downwards)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = R\,\mathbf e_A - \xi\,\mathbf e_\theta, \qquad \mathbf r_0^Q = R\,\mathbf e_B + \left[L - \xi - R\left(\psi - \theta\right)\right]\mathbf e_\psi}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** the position of each particle is the tangency point plus the hanging segment; in the figure $\psi$ lies between $\pi/2$ and $\pi$, so the cosine of $\psi$ is negative and the vertical leg of $BQ$ is positive downwards.

### Kinematics

> [!derivation] Derivatives of the two bases
> **Law:** derivative of a unit vector turning about a fixed axis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \dot\theta\,\mathbf k, \quad \boldsymbol\omega_{20} = \dot\psi\,\mathbf k \quad &\text{(each basis turns about the fixed $\mathbf k$ with its own angle)} \\
> \dot{\mathbf e}_A &= \dot\theta\,\mathbf k\times\mathbf e_A = \dot\theta\,\mathbf e_\theta \quad &\text{($\mathbf k\times\mathbf e_A = \cos\theta\,\mathbf j - \sin\theta\,\mathbf i$)} \\
> \dot{\mathbf e}_\theta &= \dot\theta\,\mathbf k\times\mathbf e_\theta = -\dot\theta\,\mathbf e_A \quad &\text{($\mathbf k\times\mathbf e_\theta = -\sin\theta\,\mathbf j - \cos\theta\,\mathbf i$)} \\
> \dot{\mathbf e}_B &= \dot\psi\,\mathbf e_\psi, \quad \dot{\mathbf e}_\psi = -\dot\psi\,\mathbf e_B \quad &\text{(same products with $\psi$)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_A = \dot\theta\,\mathbf e_\theta, \quad \dot{\mathbf e}_\theta = -\dot\theta\,\mathbf e_A, \quad \dot{\mathbf e}_B = \dot\psi\,\mathbf e_\psi, \quad \dot{\mathbf e}_\psi = -\dot\psi\,\mathbf e_B}$$
>
> **Units:** $[\dot\theta] = [\dot\psi] = [\mathrm{T^{-1}}]$
> **Meaning:** the bases follow the tangency points, which slide round the cylinder as the configuration changes.

> [!derivation] (b) Position, velocity and acceleration of P
> **Law:** time derivatives in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Sec. 7.4
>
> $$\begin{aligned}
> \mathbf v_0^P &= R\,\dot{\mathbf e}_A - \dot\xi\,\mathbf e_\theta - \xi\,\dot{\mathbf e}_\theta \quad &\text{(product rule; $R$ constant)} \\
> &= R\dot\theta\,\mathbf e_\theta - \dot\xi\,\mathbf e_\theta + \xi\dot\theta\,\mathbf e_A \quad &\text{(derivatives of the basis)} \\
> &= \xi\dot\theta\,\mathbf e_A + \left(R\dot\theta - \dot\xi\right)\mathbf e_\theta \quad &\text{(grouped)} \\
> \mathbf a_0^P &= \left(\dot\xi\dot\theta + \xi\ddot\theta\right)\mathbf e_A + \xi\dot\theta\,\dot{\mathbf e}_A + \left(R\ddot\theta - \ddot\xi\right)\mathbf e_\theta + \left(R\dot\theta - \dot\xi\right)\dot{\mathbf e}_\theta \quad &\text{(product rule on each term)} \\
> &= \left(\dot\xi\dot\theta + \xi\ddot\theta\right)\mathbf e_A + \xi\dot\theta^2\,\mathbf e_\theta + \left(R\ddot\theta - \ddot\xi\right)\mathbf e_\theta - \left(R\dot\theta - \dot\xi\right)\dot\theta\,\mathbf e_A \quad &\text{(derivatives of the basis)} \\
> &= \left(\xi\ddot\theta + 2\dot\xi\dot\theta - R\dot\theta^2\right)\mathbf e_A + \left(R\ddot\theta - \ddot\xi + \xi\dot\theta^2\right)\mathbf e_\theta \quad &\text{(grouped)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \mathbf r_0^P = R\,\mathbf e_A - \xi\,\mathbf e_\theta, \quad \mathbf v_0^P = \xi\dot\theta\,\mathbf e_A + \left(R\dot\theta - \dot\xi\right)\mathbf e_\theta \cr \mathbf a_0^P = \left(\xi\ddot\theta + 2\dot\xi\dot\theta - R\dot\theta^2\right)\mathbf e_A + \left(R\ddot\theta - \ddot\xi + \xi\dot\theta^2\right)\mathbf e_\theta \end{array}}$$
>
> **Units:** $[\xi\dot\theta] = [\dot\xi] = [\mathrm{L\,T^{-1}}]$; $[\xi\ddot\theta] = [\dot\xi\dot\theta] = [R\dot\theta^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the component along $\mathbf e_\theta$ (along the string, positive towards $A$) is the speed at which the string is pulled over $A$; the component along $\mathbf e_A$ is the swing of the segment.

> [!derivation] (b) Position, velocity and acceleration of Q
> **Law:** time derivatives in $S_0$; product rule; the length of $BQ$ differentiated with the chain rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; [Lecture 3, Slide 17]
>
> $$\begin{aligned}
> \dot\zeta &= -\dot\xi - R\left(\dot\psi - \dot\theta\right) \quad &\text{(derivative of the length of $BQ$; $L$, $R$ constant)} \\
> R\dot\psi + \dot\zeta &= R\dot\theta - \dot\xi \quad &\text{(previous row with $R\dot\psi$ moved to the left: the rate along each segment is the same)} \\
> R\ddot\psi + \ddot\zeta &= R\ddot\theta - \ddot\xi \quad &\text{(time derivative of the previous row)} \\
> \mathbf v_0^Q &= R\,\dot{\mathbf e}_B + \dot\zeta\,\mathbf e_\psi + \zeta\,\dot{\mathbf e}_\psi \quad &\text{(product rule on $\zeta\,\mathbf e_\psi$; $R$ constant)} \\
> &= R\dot\psi\,\mathbf e_\psi + \dot\zeta\,\mathbf e_\psi - \zeta\dot\psi\,\mathbf e_B \quad &\text{(derivatives of $\mathbf e_B$ and $\mathbf e_\psi$)} \\
> &= -\zeta\dot\psi\,\mathbf e_B + \left(R\dot\theta - \dot\xi\right)\mathbf e_\psi \quad &\text{(grouped; $R\dot\psi + \dot\zeta = R\dot\theta - \dot\xi$)} \\
> \mathbf a_0^Q &= -\left(\dot\zeta\dot\psi + \zeta\ddot\psi\right)\mathbf e_B - \zeta\dot\psi\,\dot{\mathbf e}_B + \left(R\ddot\theta - \ddot\xi\right)\mathbf e_\psi + \left(R\dot\theta - \dot\xi\right)\dot{\mathbf e}_\psi \quad &\text{(product rule on each term)} \\
> &= -\left(\dot\zeta\dot\psi + \zeta\ddot\psi\right)\mathbf e_B - \zeta\dot\psi^2\,\mathbf e_\psi + \left(R\ddot\theta - \ddot\xi\right)\mathbf e_\psi - \left(R\dot\theta - \dot\xi\right)\dot\psi\,\mathbf e_B \quad &\text{(derivatives of $\mathbf e_B$ and $\mathbf e_\psi$)} \\
> &= -\left(\dot\zeta\dot\psi + \zeta\ddot\psi\right)\mathbf e_B - \zeta\dot\psi^2\,\mathbf e_\psi + \left(R\ddot\theta - \ddot\xi\right)\mathbf e_\psi - \left(R\dot\psi + \dot\zeta\right)\dot\psi\,\mathbf e_B \quad &\text{($R\dot\theta - \dot\xi = R\dot\psi + \dot\zeta$)} \\
> &= -\left(\zeta\ddot\psi + 2\dot\zeta\dot\psi + R\dot\psi^2\right)\mathbf e_B + \left(R\ddot\theta - \ddot\xi - \zeta\dot\psi^2\right)\mathbf e_\psi \quad &\text{(grouped)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \mathbf r_0^Q = R\,\mathbf e_B + \zeta\,\mathbf e_\psi, \quad \mathbf v_0^Q = -\zeta\dot\psi\,\mathbf e_B + \left(R\dot\theta - \dot\xi\right)\mathbf e_\psi \cr \mathbf a_0^Q = -\left(\zeta\ddot\psi + 2\dot\zeta\dot\psi + R\dot\psi^2\right)\mathbf e_B + \left(R\ddot\theta - \ddot\xi - \zeta\dot\psi^2\right)\mathbf e_\psi \cr \zeta = L - \xi - R\left(\psi - \theta\right), \quad \dot\zeta = R\dot\theta - R\dot\psi - \dot\xi \end{array}}$$
>
> **Units:** $[\zeta\dot\psi] = [R\dot\theta] = [\mathrm{L\,T^{-1}}]$; every acceleration term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** $Q$ moves along its segment ($\mathbf e_\psi$, away from $B$) at the same rate at which $P$ moves towards $A$: whatever the string gains on one side it loses on the other.

### Forces and Equations of Motion

The free-body diagrams show on each particle its weight, the tension towards its tangency point and the force of the spring towards the other particle. $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p35-fbd.svg]]

> [!derivation] (c) Forces on both particles
> **Law:** weight; spring of zero natural length; tension of a massless string, equal at both ends on a smooth support
> **Source:** Notes.pdf, Sec. 7.5; [Lecture 3, Slide 13]; [Lecture 3, Slide 17]; Problems.pdf, p. 75
>
> $$\begin{aligned}
> \mathbf r_0^A - \mathbf r_0^P &= \xi\,\mathbf e_\theta, \quad \mathbf r_0^B - \mathbf r_0^Q = -\zeta\,\mathbf e_\psi \quad &\text{(directions from each particle to its tangency point)} \\
> \overrightarrow{PQ} &= \mathbf r_0^Q - \mathbf r_0^P = R\left(\mathbf e_B - \mathbf e_A\right) + \zeta\,\mathbf e_\psi + \xi\,\mathbf e_\theta \quad &\text{(difference of the position vectors)} \\
> \mathbf F_{S,P} &= k\overrightarrow{PQ} = kR\left(\mathbf e_B - \mathbf e_A\right) + k\left[L - \xi - R\left(\psi - \theta\right)\right]\mathbf e_\psi + k\xi\,\mathbf e_\theta \quad &\text{(zero natural length: the force is $k$ times the extension vector)} \\
> \mathbf F_{S,Q} &= -\mathbf F_{S,P} \quad &\text{(action and reaction of the massless spring)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \mathbf F^P = -mg\,\mathbf j + T\,\mathbf e_\theta + k\overrightarrow{PQ} \cr \mathbf F^Q = -mg\,\mathbf j - T\,\mathbf e_\psi - k\overrightarrow{PQ} \cr k\overrightarrow{PQ} = kR\left(\mathbf e_B - \mathbf e_A\right) + k\left[L - \xi - R\left(\psi - \theta\right)\right]\mathbf e_\psi + k\xi\,\mathbf e_\theta, \quad T \ge 0 \end{array}}$$
>
> **Units:** $[mg] = [T] = [kR] = [k\xi] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the tension is the only reaction on the particles, a single unknown $T(t)$ shared by both, since the smooth cylinder acts only on the string; the spring pair is equal and opposite.

> [!derivation] Newton's second law for both particles
> **Law:** Newton's second law in an inertial frame with all the forces, each particle projected on its own basis
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 7.6; [Lecture 3, Slide 14]
>
> The weight is projected with the rows of the matrices; the spring with the dot products of $\overrightarrow{PQ}$, written $\overrightarrow{PQ}\cdot\mathbf e_A$ and so on.
>
> $$\begin{aligned}
> P,\ \mathbf e_A:\ m\left(\xi\ddot\theta + 2\dot\xi\dot\theta - R\dot\theta^2\right) &= -mg\sin\theta + k\overrightarrow{PQ}\cdot\mathbf e_A \quad &\text{(no tension: $\mathbf e_\theta\cdot\mathbf e_A = 0$)} \\
> P,\ \mathbf e_\theta:\ m\left(R\ddot\theta - \ddot\xi + \xi\dot\theta^2\right) &= -mg\cos\theta + T + k\overrightarrow{PQ}\cdot\mathbf e_\theta \quad &\text{(along $PA$)} \\
> Q,\ \mathbf e_B:\ -m\left(\zeta\ddot\psi + 2\dot\zeta\dot\psi + R\dot\psi^2\right) &= -mg\sin\psi - k\overrightarrow{PQ}\cdot\mathbf e_B \quad &\text{(no tension: $\mathbf e_\psi\cdot\mathbf e_B = 0$)} \\
> Q,\ \mathbf e_\psi:\ m\left(R\ddot\theta - \ddot\xi - \zeta\dot\psi^2\right) &= -mg\cos\psi - T - k\overrightarrow{PQ}\cdot\mathbf e_\psi \quad &\text{(along $BQ$)} \\
> m\left(2R\ddot\theta - 2\ddot\xi + \xi\dot\theta^2 - \zeta\dot\psi^2\right) &= -mg\left(\cos\theta + \cos\psi\right) + k\overrightarrow{PQ}\cdot\left(\mathbf e_\theta - \mathbf e_\psi\right) \quad &\text{(sum of the two string projections: $T$ eliminated)}
> \end{aligned}$$
>
> $$\boxed{\text{3 equations free of } T \text{ (the } \mathbf e_A \text{, } \mathbf e_B \text{ projections and their string sum) for } \theta, \psi, \xi; \quad T \text{ from the } \mathbf e_\theta \text{ projection}}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** four scalar equations for the four unknowns $\theta$, $\psi$, $\xi$ and $T$; the motion decouples from the tension, which is computed afterwards and must stay positive.

> [!derivation] (d) Work of the forces on P and the energy of the pair
> **Law:** power of a force; the tension transfers energy between the particles; potential of the weights and of the spring
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; [Lecture 3, Slide 17]
>
> $$\begin{aligned}
> T\,\mathbf e_\theta\cdot\mathbf v_0^P &= T\left(R\dot\theta - \dot\xi\right) \quad &\text{(power of the tension on $P$: not zero in general)} \\
> -T\,\mathbf e_\psi\cdot\mathbf v_0^Q &= -T\left(R\dot\theta - \dot\xi\right) \quad &\text{(power of the tension on $Q$)} \\
> k\overrightarrow{PQ}\cdot\mathbf v_0^P - k\overrightarrow{PQ}\cdot\mathbf v_0^Q &= -k\overrightarrow{PQ}\cdot\frac{d\overrightarrow{PQ}}{dt} = -\frac{d}{dt}\left(\tfrac12 k\left|\overrightarrow{PQ}\right|^2\right) \quad &\text{(power of the spring on both; chain rule)} \\
> -mg\,\mathbf j\cdot\left(\mathbf v_0^P + \mathbf v_0^Q\right) &= -\frac{d}{dt}\left[mg\left(y_P + y_Q\right)\right] \quad &\text{(power of the weights)} \\
> \frac{d}{dt}\left[\tfrac12 m\left(|\mathbf v_0^P|^2 + |\mathbf v_0^Q|^2\right)\right] &= -\frac{d}{dt}\left[mg\left(y_P + y_Q\right) + \tfrac12 k\left|\overrightarrow{PQ}\right|^2\right] \quad &\text{(sum of all powers; the two tension powers cancel)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} E_P \ \text{not conserved: } \dot E_P = T\left(R\dot\theta - \dot\xi\right) + \text{power of the spring, which depends on the motion of } Q \cr E = \tfrac12 m\left(|\mathbf v_0^P|^2 + |\mathbf v_0^Q|^2\right) + V = \text{const}, \quad V = mg\left(R\sin\theta - \xi\cos\theta + R\sin\psi + \zeta\cos\psi\right) + \tfrac12 k\left|\overrightarrow{PQ}\right|^2 \end{array}}$$
>
> **Units:** $[mgR] = [k\xi^2] = [\mathrm{M\,L^2\,T^{-2}}]$; powers $[\mathrm{M\,L^2\,T^{-3}}]$
> **Meaning:** the mechanical energy of $P$ alone is not conserved: the string works on $P$ whenever it slides over $A$, and the spring force on $P$ depends on where $Q$ is, so it has no potential of the position of $P$ alone. The pair is conservative: the string only transfers energy from one particle to the other and the spring is an internal conservative force, so the potential energy is the one in the box.

### Answers and Checks

#### (e) Symmetric configurations

> [!derivation] Coordinates of a configuration symmetric about Oy
> **Law:** mirror symmetry about the vertical axis; the length constraint
> **Source:** [Lecture 3, Slide 4]; Problems.pdf, p. 23
>
> The mirror in $Oy$ changes the sign of $x$ and keeps $y$; it sends the polar angle $\theta$ to $\pi - \theta$.
>
> $$\begin{aligned}
> \psi &= \pi - \theta \quad &\text{($B$ is the mirror image of $A$)} \\
> R\cos\psi - \zeta\sin\psi &= -R\cos\theta - \zeta\sin\theta \quad &\text{($x_Q$ with $\cos(\pi - \theta) = -\cos\theta$, $\sin(\pi - \theta) = \sin\theta$)} \\
> -R\cos\theta - \zeta\sin\theta &= -\left(R\cos\theta + \xi\sin\theta\right) \iff \zeta = \xi \quad &\text{(mirror condition $x_Q = -x_P$)} \\
> \xi &= L - \xi - R\left(\pi - \theta - \theta\right) \quad &\text{(length constraint with both relations)} \\
> \xi &= \frac{L - \pi R}{2} + R\theta \quad &\text{(solved for $\xi$)}
> \end{aligned}$$
>
> $$\boxed{\psi = \pi - \theta, \qquad \xi = \zeta = \ell_0 + R\theta, \qquad \ell_0 = \frac{L - \pi R}{2}; \qquad \text{1 degree of freedom, } \theta}$$
>
> **Units:** $[\ell_0] = [R\theta] = [\mathrm{L}]$
> **Meaning:** $\ell_0$ is the length of each hanging segment when $A$ and $B$ are at the ends of the horizontal diameter; the symmetric motion keeps one coordinate, and the vertical coordinates of $P$ and $Q$ are then equal.

#### (f) Equilibrium and small oscillations of the symmetric configuration

![[attachments/EM-SOL/p35-symmetric.svg]]

> [!derivation] Equation of motion of a symmetric motion
> **Law:** projection of Newton's second law perpendicular to the string (free of the tension), with the symmetric relations
> **Source:** Notes.pdf, Eq. 4.4; [Lecture 3, Slide 14]
>
> With the relations of part (e), the spring is horizontal: $\overrightarrow{PQ}$ is minus twice the abscissa of $P$ times $\mathbf i$, and its projection on $\mathbf e_A$ uses the first row of $[{}_0R_1]$.
>
> $$\begin{aligned}
> \overrightarrow{PQ} &= -2\left(R\cos\theta + \xi\sin\theta\right)\mathbf i \quad &\text{($x_Q = -x_P$, $y_Q = y_P$)} \\
> \overrightarrow{PQ}\cdot\mathbf e_A &= -2\left(R\cos\theta + \xi\sin\theta\right)\cos\theta \quad &\text{($\mathbf i\cdot\mathbf e_A = \cos\theta$)} \\
> \dot\xi &= R\dot\theta \quad &\text{(derivative of $\xi = \ell_0 + R\theta$)} \\
> 2\dot\xi\dot\theta - R\dot\theta^2 &= 2R\dot\theta^2 - R\dot\theta^2 = R\dot\theta^2 \quad &\text{(substitution in the acceleration along $\mathbf e_A$)} \\
> m\left(\xi\ddot\theta + R\dot\theta^2\right) &= -mg\sin\theta - 2k\cos\theta\left(R\cos\theta + \xi\sin\theta\right) \quad &\text{(projection of $P$ on $\mathbf e_A$)}
> \end{aligned}$$
>
> $$\boxed{m\left(\ell_0 + R\theta\right)\ddot\theta + mR\dot\theta^2 + mg\sin\theta + 2k\cos\theta\left[R\cos\theta + \left(\ell_0 + R\theta\right)\sin\theta\right] = 0}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the projection of $Q$ on $\mathbf e_B$ gives the same equation (mirror image of every term), so a symmetric start stays symmetric and no extra force is needed to keep it so.

> [!derivation] Linearisation for nearly vertical segments: equilibrium
> **Law:** small deviation of the segments from the vertical (the angle $\theta$, as shown in the position box): first-order expansion of the equation of motion; equilibrium with zero rate and acceleration
> **Source:** Notes.pdf, Eq. 4.32; [Lecture 6, Slide 15]
>
> Every term is expanded to first order in $\theta$ and its derivatives: products of two small quantities are dropped.
>
> $$\begin{aligned}
> m\left(\ell_0 + R\theta\right)\ddot\theta &\simeq m\ell_0\ddot\theta \quad &\text{($R\theta\ddot\theta$ is of second order)} \\
> mR\dot\theta^2 &\simeq 0 \quad &\text{(second order)} \\
> mg\sin\theta &\simeq mg\theta \quad &\text{($\sin\theta \simeq \theta$)} \\
> 2k\left[R\cos^2\theta + \left(\ell_0 + R\theta\right)\sin\theta\cos\theta\right] &\simeq 2k\left(R + \ell_0\theta\right) \quad &\text{($\cos^2\theta \simeq 1$; $\sin\theta\cos\theta \simeq \theta$; $R\theta^2$ dropped)} \\
> m\ell_0\ddot\theta + \left(mg + 2k\ell_0\right)\theta + 2kR &= 0 \quad &\text{(linearised equation)} \\
> \left(mg + 2k\ell_0\right)\theta_0 + 2kR &= 0 \quad &\text{(equilibrium: $\ddot\theta = 0$)}
> \end{aligned}$$
>
> $$\boxed{\theta_0 \simeq -\frac{2kR}{mg + 2k\ell_0}, \qquad \psi_0 = \pi - \theta_0 \simeq \pi + \frac{2kR}{mg + 2k\ell_0}, \qquad \xi_0 = \zeta_0 \simeq \ell_0 - \frac{2kR^2}{mg + 2k\ell_0}}$$
>
> **Units:** $[kR]/[mg] = [\mathrm{M\,T^{-2}}][\mathrm{L}]/[\mathrm{M\,L\,T^{-2}}] = [1]$ and $[k\ell_0] = [mg]$, so $\theta_0$ is dimensionless; $[kR^2/(mg)] = [\mathrm{L}]$
> **Meaning:** $\theta_0$ is negative: $A$ sits slightly below the horizontal diameter and the segments lean inwards, because the spring pulls the particles together and the horizontal part of the tension must balance it. The approximation holds when $2kR$ is small compared with the sum of $mg$ and $2k\ell_0$.

> [!derivation] Linearisation for nearly vertical segments: frequency
> **Law:** deviation from the equilibrium in the linearised equation; harmonic oscillator
> **Source:** Notes.pdf, Eq. 5.6; [Lecture 6, Slide 6]; [Lecture 6, Slide 15]
>
> $$\begin{aligned}
> \theta &= \theta_0 + \delta, \quad \ddot\theta = \ddot\delta \quad &\text{(deviation from the equilibrium; $\theta_0$ constant)} \\
> m\ell_0\ddot\delta + \left(mg + 2k\ell_0\right)\delta + \left[\left(mg + 2k\ell_0\right)\theta_0 + 2kR\right] &= 0 \quad &\text{(substitution in the linearised equation)} \\
> m\ell_0\ddot\delta + \left(mg + 2k\ell_0\right)\delta &= 0 \quad &\text{(the bracket is the equilibrium condition: zero)} \\
> \ddot\delta + \left(\frac{g}{\ell_0} + \frac{2k}{m}\right)\delta &= 0 \quad &\text{(divided by $m\ell_0$: the form of Eq. 5.6)}
> \end{aligned}$$
>
> $$\boxed{\omega_0 = \sqrt{\frac{g}{\ell_0} + \frac{2k}{m}}, \qquad \ell_0 = \frac{L - \pi R}{2}}$$
>
> **Units:** $[g/\ell_0] = [\mathrm{T^{-2}}]$; $[k/m] = [\mathrm{M\,T^{-2}}]/[\mathrm{M}] = [\mathrm{T^{-2}}]$; so $[\omega_0] = [\mathrm{T^{-1}}]$
> **Meaning:** two restoring effects add: gravity, as for a pendulum of length $\ell_0$, and the spring, which pulls both particles inwards when they swing apart. This is the frequency to leading order; the equilibrium shift $\theta_0$ corrects the frequency squared by a first-order factor that comes from the inertia of the segment at the shifted equilibrium (box "Correction of the frequency from the equilibrium shift" below), which is the 2.6 percent of the numerical check.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Degrees of freedom | 3: $\theta$ (polar angle of $A$), $\psi$ (polar angle of $B$), $\xi$ (length of $AP$); $\zeta = L - \xi - R(\psi - \theta)$ |
| (b) Kinematics | $\mathbf r_0^P = R\,\mathbf e_A - \xi\,\mathbf e_\theta$, $\mathbf v_0^P = \xi\dot\theta\,\mathbf e_A + (R\dot\theta - \dot\xi)\,\mathbf e_\theta$, $\mathbf a_0^P = (\xi\ddot\theta + 2\dot\xi\dot\theta - R\dot\theta^2)\,\mathbf e_A + (R\ddot\theta - \ddot\xi + \xi\dot\theta^2)\,\mathbf e_\theta$; $\mathbf r_0^Q = R\,\mathbf e_B + \zeta\,\mathbf e_\psi$, $\mathbf v_0^Q = -\zeta\dot\psi\,\mathbf e_B + (R\dot\theta - \dot\xi)\,\mathbf e_\psi$, $\mathbf a_0^Q = -(\zeta\ddot\psi + 2\dot\zeta\dot\psi + R\dot\psi^2)\,\mathbf e_B + (R\ddot\theta - \ddot\xi - \zeta\dot\psi^2)\,\mathbf e_\psi$ |
| (c) Forces | $P$: $-mg\,\mathbf j$, $T\,\mathbf e_\theta$, $k\overrightarrow{PQ}$; $Q$: $-mg\,\mathbf j$, $-T\,\mathbf e_\psi$, $-k\overrightarrow{PQ}$; $k\overrightarrow{PQ} = kR(\mathbf e_B - \mathbf e_A) + k[L - \xi - R(\psi - \theta)]\,\mathbf e_\psi + k\xi\,\mathbf e_\theta$ |
| (d) Energy | of $P$ alone: not conserved (tension power $T(R\dot\theta - \dot\xi)$, spring force depends on $Q$); of the pair: conserved, $V = mg(y_P + y_Q) + \frac12 k|\overrightarrow{PQ}|^2$ |
| (e) Symmetric motion | 1 degree of freedom; $\psi = \pi - \theta$, $\xi = \zeta = \ell_0 + R\theta$, $\ell_0 = (L - \pi R)/2$ |
| (f) Equilibrium and frequency | $\theta_0 \simeq -2kR/(mg + 2k\ell_0)$, $\psi_0 = \pi - \theta_0$, $\xi_0 \simeq \ell_0 - 2kR^2/(mg + 2k\ell_0)$; $\omega_0 = \sqrt{g/\ell_0 + 2k/m}$ |

**Check against the official key:** Problems.pdf, p. 75, item 35, gives only the spring forces on $P$ and $Q$, written in the same coordinates $\theta$, $\psi$, $\xi$ and the same unit vectors: the key's vector is term by term the one of the box of part (c) (**match**). The other parts have no key; the box below checks the linearisation of part (f) against the exact nonlinear equation with sample data.

> [!derivation] Independent check of the linearisation with sample data
> **Law:** exact equilibrium of the nonlinear symmetric equation (root found by bisection) and its exact stiffness, compared with the first-order formulas
> **Source:** Notes.pdf, Eq. 4.32; [Lecture 6, Slide 15]
>
> Sample data: $R$ of 1 m, $\ell_0$ of 2 m, $m$ of 1 kg, $k$ of 0.3 N/m, $g$ of 9.81 m/s². The nonlinear equilibrium condition is $f(\theta)$ equal to zero, with $f$ the sum of the weight term and the spring term of the symmetric equation of motion.
>
> $$\begin{aligned}
> \theta_0^{\text{lin}} &= -\frac{2(0.3)(1)}{(1)(9.81) + 2(0.3)(2)} = -\frac{0.6}{11.01} = -0.05450\ \text{rad} \quad &\text{(formula of part (f))} \\
> f(\theta) &= mg\sin\theta + 2k\cos\theta\left[R\cos\theta + \left(\ell_0 + R\theta\right)\sin\theta\right] = 0 \ \Rightarrow\ \theta_0 = -0.05453\ \text{rad} \quad &\text{(exact root, bisection)} \\
> \omega_0^{2,\text{lin}} &= \frac{9.81}{2} + \frac{2(0.3)}{1} = 4.905 + 0.600 = 5.505\ \text{s}^{-2} \quad &\text{(formula of part (f))} \\
> \omega_0^2 &= \frac{f'(\theta_0)}{m\left(\ell_0 + R\theta_0\right)} = 5.648\ \text{s}^{-2} \quad &\text{(exact stiffness over the exact inertia at the root)}
> \end{aligned}$$
>
> $$\boxed{\theta_0:\ -0.05453 \ \text{(exact)}\ \text{vs}\ -0.05450 \ \text{(linear)}; \qquad \omega_0^2:\ 5.648 \ \text{vs}\ 5.505\ \text{s}^{-2}}$$
>
> **Units:** angles in rad; $[\omega_0^2] = [\mathrm{T^{-2}}]$
> **Meaning:** the equilibrium agrees to 0.06 percent and the frequency squared to 2.6 percent, a relative difference of the order of the small angle itself (5 percent), as a first-order approximation allows: the linearised results are confirmed.

> [!derivation] Correction of the frequency from the equilibrium shift
> **Law:** linearisation of the symmetric equation of motion about the exact equilibrium (first-order Taylor expansion); product rule
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Eq. 5.6; [Lecture 6, Slide 15]
>
> The symmetric equation of motion of part (f) is written with the function $f$ of the check box (weight term plus spring term), and the motion is taken about the exact equilibrium $\theta_0$, where $f$ vanishes.
>
> $$\begin{aligned}
> \theta &= \theta_0 + \delta, \quad \ddot\theta = \ddot\delta \quad &\text{(deviation from the equilibrium; $\theta_0$ constant)} \\
> f\left(\theta_0 + \delta\right) &\simeq f\left(\theta_0\right) + f'\left(\theta_0\right)\delta = f'\left(\theta_0\right)\delta \quad &\text{(first-order Taylor expansion; $f(\theta_0) = 0$ at the equilibrium)} \\
> m\left(\ell_0 + R\theta_0\right)\ddot\delta + f'\left(\theta_0\right)\delta &= 0 \quad &\text{(substitution in the equation of motion; $R\delta\ddot\delta$ and $mR\dot\delta^2$ of second order)} \\
> \frac{d}{d\theta}\left\{\cos\theta\left[R\cos\theta + \left(\ell_0 + R\theta\right)\sin\theta\right]\right\} &= -\sin\theta\left[R\cos\theta + \left(\ell_0 + R\theta\right)\sin\theta\right] + \cos\theta\left[-R\sin\theta + R\sin\theta + \left(\ell_0 + R\theta\right)\cos\theta\right] \quad &\text{(product rule; chain rule inside the bracket)} \\
> &= -R\sin\theta\cos\theta + \left(\ell_0 + R\theta\right)\left(\cos^2\theta - \sin^2\theta\right) \quad &\text{(brackets expanded; $-R\sin\theta + R\sin\theta$ cancels)} \\
> f'\left(\theta\right) &= mg\cos\theta + 2k\left[-R\sin\theta\cos\theta + \left(\ell_0 + R\theta\right)\left(\cos^2\theta - \sin^2\theta\right)\right] \quad &\text{(derivative of $f$ term by term)} \\
> f'\left(\theta_0\right) &\simeq mg + 2k\left(-R\theta_0 + \ell_0 + R\theta_0\right) = mg + 2k\ell_0 \quad &\text{($\cos\theta_0 \simeq 1$, $\sin\theta_0 \simeq \theta_0$; terms in $\theta_0^2$ dropped)} \\
> \omega_0^2 &= \frac{f'\left(\theta_0\right)}{m\left(\ell_0 + R\theta_0\right)} \simeq \frac{mg + 2k\ell_0}{m\left(\ell_0 + R\theta_0\right)} \quad &\text{(stiffness over inertia, form of Eq. 5.6)} \\
> &= \left(\frac{g}{\ell_0} + \frac{2k}{m}\right)\frac{1}{1 + R\theta_0/\ell_0} \quad &\text{(numerator and denominator divided by $m\ell_0$)} \\
> &\simeq \left(\frac{g}{\ell_0} + \frac{2k}{m}\right)\left(1 - \frac{R\theta_0}{\ell_0}\right) \quad &\text{($1/(1 + \varepsilon) \simeq 1 - \varepsilon$ for a small $\varepsilon$)} \\
> &= 5.505\left(1 + 0.5\cdot 0.05453\right) = 5.655\ \text{s}^{-2} \quad &\text{(sample data of the check box)}
> \end{aligned}$$
>
> $$\boxed{\omega_0^2 \simeq \left(\frac{g}{\ell_0} + \frac{2k}{m}\right)\left(1 - \frac{R\theta_0}{\ell_0}\right) + O\left(\theta_0^2\right); \qquad \text{sample data: } 5.655 \ \text{vs}\ 5.648\ \text{s}^{-2} \ \text{(exact)}}$$
>
> **Units:** $[R\theta_0/\ell_0] = [\mathrm{L}]/[\mathrm{L}] = [1]$, so the factor is dimensionless and $[\omega_0^2] = [\mathrm{T^{-2}}]$
> **Meaning:** the stiffness at the shifted equilibrium is unchanged to first order, but the inertia is that of the segment length $\ell_0 + R\theta_0$, shorter than $\ell_0$ because $\theta_0$ is negative, so the oscillation is slightly faster; this factor accounts for the 2.6 percent of the check box, and the remaining 0.1 percent is of second order.

> [!derivation] Limiting cases of the frequency
> **Law:** the equilibrium and frequency of part (f) at the ends of the range of the data
> **Source:** Notes.pdf, Eq. 5.6; Notes.pdf, Sec. 4.7
>
> $$\begin{aligned}
> k \to 0:\quad \theta_0 &\to 0, \quad \omega_0 \to \sqrt{\frac{g}{\ell_0}} \quad &\text{(no spring)} \\
> R \to 0:\quad \theta_0 &\to 0, \quad \ell_0 \to \frac{L}{2}, \quad \omega_0 \to \sqrt{\frac{2g}{L} + \frac{2k}{m}} \quad &\text{(cylinder shrunk to a point)}
> \end{aligned}$$
>
> $$\boxed{k \to 0:\ \omega_0 = \sqrt{g/\ell_0}\ \text{(simple pendulum)}; \qquad R \to 0:\ \omega_0 = \sqrt{2g/L + 2k/m}}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ in both limits
> **Meaning:** without the spring each particle is a simple pendulum of length $\ell_0$ hanging vertically from its tangency point; with a vanishing cylinder the two particles hang from one point on segments of length $L/2$, and the spring adds its stiffness to the symmetric swing.

> [!example] Interactive simulator
> sim: {"archetype": "oscillator-phase", "title": "Symmetric swing of the two hanging segments, linearised (Problem 35)", "intro": "Sample data of the solution's own numerical check: R = 1 m, ℓ0 = 2 m (so the string length is L = 2ℓ0 + πR), m = 1 kg, k = 0.3 N/m, g = 9.81 m/s². The archetype draws no cylinder: the mass is the coordinate δ = θ − θ0 of the symmetric motion of part (f), in radians, the deviation of the polar angle of A from its equilibrium, which tilts both hanging segments together. The default is a sample release from rest at δ = 0.05 rad, at t = 0; the oscillation has the frequency ω0 of the linearised equation, and the damping ratio must stay at zero (the model has no damping). The readouts are the equilibrium and the frequency of part (f) and the first-order correction of the check box.", "params": {"mode": "free", "wn": 2.346274, "zeta": 0, "x0": 0.05, "v0": 0, "tmax": 10, "extent": 0.08, "R": 1.0, "l0": 2.0, "m": 1.0, "ks": 0.3, "g": 9.81}, "defaults": {"t": 0, "zeta": 0}, "readouts": [{"label": "String length L = 2ℓ0 + πR for this ℓ0", "expr": "2*l0 + pi*R", "unit": "m", "digits": 4}, {"label": "(f) Equilibrium θ0 = −2kR/(mg + 2kℓ0)", "expr": "(-2*ks*R/(m*g + 2*ks*l0))", "unit": "rad", "digits": 5}, {"label": "(f) ψ0 = π − θ0", "expr": "deg(pi - (-2*ks*R/(m*g + 2*ks*l0)))", "unit": "deg", "digits": 3}, {"label": "(f) Segment length ξ0 = ℓ0 − 2kR²/(mg + 2kℓ0)", "expr": "l0 - 2*ks*R^2/(m*g + 2*ks*l0)", "unit": "m", "digits": 5}, {"label": "(f) ω0 = √(g/ℓ0 + 2k/m)", "expr": "sqrt(g/l0 + 2*ks/m)", "unit": "rad/s", "digits": 4}, {"label": "(f) ω0² = g/ℓ0 + 2k/m", "expr": "g/l0 + 2*ks/m", "unit": "1/s²", "digits": 3}, {"label": "Corrected ω0² (g/ℓ0 + 2k/m)(1 − Rθ0/ℓ0)", "expr": "(g/l0 + 2*ks/m)*(1 - R*(-2*ks*R/(m*g + 2*ks*l0))/l0)", "unit": "1/s²", "digits": 3}, {"label": "Period 2π/ω0", "expr": "2*pi/sqrt(g/l0 + 2*ks/m)", "unit": "s", "digits": 3}, {"label": "Polar angle of A, θ = θ0 + δ", "expr": "(-2*ks*R/(m*g + 2*ks*l0)) + x", "unit": "rad", "digits": 4}]}

---

