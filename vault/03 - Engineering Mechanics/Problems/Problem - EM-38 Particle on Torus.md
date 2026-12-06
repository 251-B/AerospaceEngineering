---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-38
title: "Problem 38: Particle on Torus"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 38: Particle on Torus"
heading_solution: "Problem 38: Particle on Torus"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 38: Particle on Torus

## Statement

A heavy point particle $P$ with mass $m_P = 1$ moves without friction on a vertically-standing torus as shown in the figure. The particle cannot separate from the surface of this torus. The torus is defined in the Cartesian coordinates of the inertial reference frame $S_0$ by the following expressions:

![[attachments/EM/T3-P38-figure.png]]
*Figure: Vertically-standing torus with particle P on its surface and particle Q on the Ox0y0 plane Source: Problems.pdf, p. 26.*

$$ \begin{cases} x_0 = (2 + \cos\phi)\sin\theta \\ y_0 = \sin\phi \\ z_0 = 4 + (2 + \cos\phi)\cos\theta \end{cases} $$

A second particle $Q$ with mass $m_Q = 2$ is constrained to move on the $Ox_0y_0$ plane without friction. The two particles $P$ and $Q$ attract each other with a force that is proportional to the distance between them. The proportionality constant of this force is $k = 2$. Initially, the particle $P$ is located at $\mathbf{r}_0^P(t_0) = 2\mathbf{i}_0 + \mathbf{j}_0 + 4\mathbf{k}_0$ with $\mathbf{v}_0^P(t_0) = -\mathbf{k}_0$ and the particle $Q$ is located at $\mathbf{r}_0^Q(t_0) = 3\mathbf{i}_0 + \mathbf{j}_0$ with $\mathbf{v}_0^Q(t_0) = -\mathbf{i}_0 + \mathbf{j}_0$.

* **(a)** Pick a minimal, valid set of coordinates to describe the configuration of the system. Indicate what is the geometrical meaning of the chosen coordinates.
* **(b)** Obtain a general expression for the position, velocity, and acceleration vectors of $P$ and $Q$ in $S_0$ using the chosen coordinates and their derivatives.
* **(c)** Obtain two independent tangent vectors and one normal vector to the torus as a function of the chosen coordinates.
* **(d)** Identify and express mathematically all the forces acting on $P$ and $Q$.
* **(e)** Find down a set of second order differential equations to determine the evolution of the chosen coordinates in time, free of any other unknowns.
* **(f)** Obtain a scalar conservation law.
* **(g)** Attending to this conservation law alone, can $P$ ever reach the highest point of the torus?

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m_P$ moves without friction on a vertically standing torus and cannot leave it; a second particle $Q$ of mass $m_Q$ moves without friction on the horizontal plane $Ox_0y_0$; the two attract each other with a force proportional to their distance, of constant $k$ (Problems.pdf, p. 26). The statement asks for a minimal set of coordinates, the kinematics of both particles, two tangent vectors and a normal vector of the torus, the forces, the equations of motion free of reactions, a conservation law and whether $P$ can reach the top of the torus. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ of the figure (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $\mathbf k_0$ vertical **upward**, $\mathbf i_0$ and $\mathbf j_0$ horizontal, right-handed |
| Torus | read from its parametric equations: the centre circle of the tube is $(2\sin\theta, 0, 4 + 2\cos\theta)$, of radius 2, in the vertical plane $Ox_0z_0$, centred at $C = (0, 0, 4)$; the tube has radius 1. The axis of symmetry of the torus is the horizontal line through $C$ parallel to $\mathbf j_0$ |
| Toroidal basis | $\mathcal B_1 = \{\mathbf i_1, \mathbf j_1, \mathbf k_1\}$, $\mathcal B_0$ turned by $\theta$ about $\mathbf j_0$ ($\mathbf j_1 = \mathbf j_0$): $\mathbf k_1$ from $C$ towards the centre of the tube section that holds $P$, $\mathbf i_1$ along increasing $\theta$ |
| Poloidal basis | $\mathcal B_2 = \{\mathbf i_2, \mathbf j_2, \mathbf k_2\}$, $\mathcal B_1$ turned by the angle $\phi$ about $-\mathbf i_1$ ($\mathbf i_2 = \mathbf i_1$): $\mathbf k_2$ the outward normal of the torus at $P$, $\mathbf j_2$ along increasing $\phi$ |
| Coordinates (a) | $\theta$: angle of the meridian half-plane of $P$ about the axis of the torus, from $\mathbf k_0$ towards $\mathbf i_0$; $\phi$: angle round the tube in that half-plane, from the outward direction $\mathbf k_1$ towards $\mathbf j_0$; $\xi$, $\eta$: Cartesian coordinates of $Q$ in the plane $Ox_0y_0$ (the letters of the official key) |
| Constraints | $P$ on the torus (1 equation, holonomic, stationary, smooth, bilateral: it cannot separate); $Q$ on the plane, $z_Q = 0$ (1 equation, holonomic, stationary, smooth, bilateral) ([Lecture 3, Slide 21]) |
| Degrees of freedom (a) | 6 coordinates of two particles minus 2 constraint equations: 4, namely $\theta$, $\phi$, $\xi$, $\eta$ ([Lecture 3, Slide 4]) |
| Data | $m_P = 1$, $m_Q = 2$, $k = 2$, lengths as in the equations of the torus; read as SI units (kg, N m$^{-1}$, m); $g$ [m s$^{-2}$] |
| Initial conditions (at $t_0$) | $\mathbf r_0^P(t_0) = 2\mathbf i_0 + \mathbf j_0 + 4\mathbf k_0$, $\mathbf v_0^P(t_0) = -\mathbf k_0$; $\mathbf r_0^Q(t_0) = 3\mathbf i_0 + \mathbf j_0$, $\mathbf v_0^Q(t_0) = -\mathbf i_0 + \mathbf j_0$ |
| Applied forces | weights $-m_Pg\,\mathbf k_0$ and $-m_Qg\,\mathbf k_0$; mutual attraction $k\overrightarrow{PQ}$ on $P$ and $-k\overrightarrow{PQ}$ on $Q$ (a zero-length spring, Notes.pdf, Sec. 7.5) |
| Constraint forces | normal reaction of the torus $N\,\mathbf k_2$ on $P$ (one unknown, Notes.pdf, Sec. 6.4); normal reaction of the plane $N_Q\,\mathbf k_0$ on $Q$ |

![[attachments/EM-SOL/p38-meridian.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p38-rotation-j.svg]]

> [!derivation] Toroidal basis: rotation about j0
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19
>
> View of the vertical plane $Ox_0z_0$ with $\mathbf i_0$ to the right and $\mathbf k_0$ up: $\mathbf j_0$, the cross product of $\mathbf k_0$ and $\mathbf i_0$, points into the paper (⊗), so a positive rotation about $\mathbf j_0$ is clockwise as seen. The angle $\theta$ goes from $\mathbf k_0$ (up) towards $\mathbf i_0$ (right): clockwise, a positive rotation. $\mathbf k_1$ is $\mathbf k_0$ turned by $\theta$: hypotenuse 1, adjacent leg $\cos\theta$ along $\mathbf k_0$, opposite leg $\sin\theta$ along $\mathbf i_0$. $\mathbf i_1$ is $\mathbf i_0$ turned by $\theta$: adjacent leg $\cos\theta$ along $\mathbf i_0$, opposite leg $\sin\theta$ along minus $\mathbf k_0$, because the vector to the right turned clockwise points downwards (the minus sign).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\theta\,\mathbf i_0 - \sin\theta\,\mathbf k_0 \quad &\text{(right triangle of $\mathbf i_1$: opposite leg on $-\mathbf k_0$)} \\
> \mathbf k_1 &= \sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf k_0 \quad &\text{(right triangle of $\mathbf k_1$)} \\
> \mathbf i_1\times\mathbf j_0 &= \cos\theta\,\mathbf k_0 - \sin\theta\,\mathbf k_0\times\mathbf j_0 = \cos\theta\,\mathbf k_0 + \sin\theta\,\mathbf i_0 = \mathbf k_1 \quad &\text{(right-handed; $\mathbf k_0\times\mathbf j_0 = -\mathbf i_0$)} \\
> \det[{}_0R_1] &= \cos\theta\left(\cos\theta\right) - 0 + \sin\theta\left(0 + \sin\theta\right) = 1 \quad &\text{(expansion along the first row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\theta + 0 + \sin^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{13} &= -\cos\theta\sin\theta + \sin\theta\cos\theta = 0 \quad &\text{(row 1 times row 3; row 2 is the unit row of $\mathbf j_0$)} \\
> \mathbf i_0 &= \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf k_1, \quad \mathbf k_0 = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf k_1 \quad &\text{(rows 1 and 3 of the matrix, Eq. 1.14)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & 0 & \sin\theta \cr 0 & 1 & 0 \cr -\sin\theta & 0 & \cos\theta \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** $\mathbf k_1$ points from the centre $C$ of the torus to the centre of the tube section through $P$; $\mathbf i_1$ is the direction in which $P$ moves when only $\theta$ changes.

> [!derivation] Poloidal basis: rotation in the meridian half-plane
> **Law:** elementary rotation about the first axis, with a negative angle; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.18
>
> View of the meridian half-plane with $\mathbf j_1$ to the right and $\mathbf k_1$ up: $\mathbf i_1$, the cross product of $\mathbf j_1$ and $\mathbf k_1$, points out of the paper (⊙), so positive angles about $\mathbf i_1$ are counterclockwise. The angle $\phi$ goes from $\mathbf k_1$ (up) towards $\mathbf j_1$ (right): clockwise, so the poloidal basis is Eq. 1.18 with the angle minus $\phi$. $\mathbf k_2$ is $\mathbf k_1$ turned clockwise by $\phi$: hypotenuse 1, adjacent leg $\cos\phi$ along $\mathbf k_1$, opposite leg $\sin\phi$ along $\mathbf j_1$. $\mathbf j_2$ is $\mathbf j_1$ turned clockwise by $\phi$: adjacent leg $\cos\phi$ along $\mathbf j_1$, opposite leg $\sin\phi$ along minus $\mathbf k_1$, since the vector to the right turned clockwise points downwards (the minus sign).
>
> $$\begin{aligned}
> \mathbf j_2 &= \cos\phi\,\mathbf j_1 - \sin\phi\,\mathbf k_1 \quad &\text{(right triangle of $\mathbf j_2$: opposite leg on $-\mathbf k_1$)} \\
> \mathbf k_2 &= \sin\phi\,\mathbf j_1 + \cos\phi\,\mathbf k_1 \quad &\text{(right triangle of $\mathbf k_2$)} \\
> \mathbf i_2\times\mathbf j_2 &= \cos\phi\,\mathbf i_1\times\mathbf j_1 - \sin\phi\,\mathbf i_1\times\mathbf k_1 = \cos\phi\,\mathbf k_1 + \sin\phi\,\mathbf j_1 = \mathbf k_2 \quad &\text{(right-handed; $\mathbf i_1\times\mathbf k_1 = -\mathbf j_1$)} \\
> \det[{}_1R_2] &= 1\cdot\left(\cos\phi\cos\phi - \sin\phi\left(-\sin\phi\right)\right) = 1 \quad &\text{(expansion along the first row)} \\
> \left([{}_1R_2][{}_1R_2]^T\right)_{22} &= 0 + \cos^2\phi + \sin^2\phi = 1 \quad &\text{(row 2 times row 2)} \\
> \left([{}_1R_2][{}_1R_2]^T\right)_{23} &= -\cos\phi\sin\phi + \sin\phi\cos\phi = 0 \quad &\text{(row 2 times row 3; row 1 is the unit row of $\mathbf i_1$)} \\
> \mathbf j_1 &= \cos\phi\,\mathbf j_2 + \sin\phi\,\mathbf k_2, \quad \mathbf k_1 = -\sin\phi\,\mathbf j_2 + \cos\phi\,\mathbf k_2 \quad &\text{(rows 2 and 3 of the matrix)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_2] = \begin{pmatrix} 1 & 0 & 0 \cr 0 & \cos\phi & \sin\phi \cr 0 & -\sin\phi & \cos\phi \end{pmatrix}, \quad \det[{}_1R_2] = 1, \quad [{}_1R_2][{}_1R_2]^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** $\mathbf k_2$ is the outward normal of the tube at $P$ and $\mathbf j_2$ its tangent along the small circle of the section.

> [!derivation] Position vectors of both particles
> **Law:** position vector as a sum of partial vectors; constraints substituted
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Sec. 7.4; Problems.pdf, p. 26
>
> $\overrightarrow{OC}$ is $4\mathbf k_0$; the centre $D$ of the tube section of $P$ is at the distance 2 from $C$ along $\mathbf k_1$; $P$ is at the distance 1 from $D$ along $\mathbf k_2$. In the right triangle of $DP$ (meridian figure) the hypotenuse is 1, the leg along $\mathbf k_1$ is $\cos\phi$ (adjacent to $\phi$) and the leg along $\mathbf j_1$ is $\sin\phi$ (opposite).
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OC} + \overrightarrow{CD} + \overrightarrow{DP} = 4\,\mathbf k_0 + 2\,\mathbf k_1 + \mathbf k_2 \quad &\text{(sum of partial vectors)} \\
> &= 4\,\mathbf k_0 + \left(2 + \cos\phi\right)\mathbf k_1 + \sin\phi\,\mathbf j_1 \quad &\text{($\mathbf k_2$ in $\mathcal B_1$)} \\
> &= \left(2 + \cos\phi\right)\sin\theta\,\mathbf i_0 + \sin\phi\,\mathbf j_0 + \left[4 + \left(2 + \cos\phi\right)\cos\theta\right]\mathbf k_0 \quad &\text{($\mathbf k_1$ in $\mathcal B_0$; the equations of the statement)} \\
> \mathbf r_0^Q &= \xi\,\mathbf i_0 + \eta\,\mathbf j_0 \quad &\text{(on the plane $z_Q = 0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = 4\,\mathbf k_0 + \varrho\,\mathbf k_1 + \sin\phi\,\mathbf j_1, \quad \varrho = 2 + \cos\phi; \qquad \mathbf r_0^Q = \xi\,\mathbf i_0 + \eta\,\mathbf j_0}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** $\varrho$ is the distance from $P$ to the axis of the torus; the third line reproduces the parametric equations of the statement, which confirms the reading of $\theta$ and $\phi$.

> [!derivation] Coordinates at the initial instant
> **Law:** the initial position and velocity written with the coordinates
> **Source:** Problems.pdf, p. 26
>
> $$\begin{aligned}
> \sin\phi_0 &= 1 \Rightarrow \phi_0 = \tfrac{\pi}{2}, \quad \varrho_0 = 2 + 0 = 2 \quad &\text{($y_P = 1$)} \\
> 2\sin\theta_0 &= 2, \quad 4 + 2\cos\theta_0 = 4 \Rightarrow \theta_0 = \tfrac{\pi}{2} \quad &\text{($x_P = 2$, $z_P = 4$)} \\
> \mathbf i_1 &= -\mathbf k_0, \quad \mathbf j_2 = -\mathbf k_1 = -\mathbf i_0, \quad \mathbf k_2 = \mathbf j_0 \quad &\text{(bases at $\theta = \phi = \pi/2$)} \\
> \mathbf v_0^P &= \varrho\dot\theta\,\mathbf i_1 + \dot\phi\,\mathbf j_2 = -2\dot\theta\,\mathbf k_0 - \dot\phi\,\mathbf i_0 = -\mathbf k_0 \quad &\text{(velocity of the kinematics box below at $t_0$)} \\
> \xi_0 &= 3, \quad \eta_0 = 1, \quad \dot\xi_0 = -1, \quad \dot\eta_0 = 1 \quad &\text{(position and velocity of $Q$)}
> \end{aligned}$$
>
> $$\boxed{\text{at } t = t_0:\quad \theta_0 = \phi_0 = \tfrac{\pi}{2}, \quad \dot\theta_0 = \tfrac12, \quad \dot\phi_0 = 0; \qquad \xi_0 = 3, \quad \eta_0 = 1, \quad \dot\xi_0 = -1, \quad \dot\eta_0 = 1}$$
>
> **Units:** angles in rad, rates in $[\mathrm{T^{-1}}]$; $[\xi] = [\mathrm{L}]$
> **Meaning:** $P$ starts at the meridian angle $\theta = \pi/2$, where its tube section is the horizontal circle centred at $(2, 0, 4)$; the angle $\phi = \pi/2$ is the point of that circle farthest along $+\mathbf j_0$. The normal there is $\mathbf j_0$, perpendicular to the initial velocity $-\mathbf k_0$ (as it must be), and $P$ starts moving straight down along the toroidal direction $\mathbf i_1$, which is $-\mathbf k_0$ at that instant.

### Kinematics

> [!derivation] Derivatives of the toroidal basis
> **Law:** derivative of a unit vector turning about a fixed axis
> **Source:** Notes.pdf, Eq. 1.62
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \dot\theta\,\mathbf j_0 \quad &\text{($\mathcal B_1$ turns about the fixed $\mathbf j_0$ with $\theta$)} \\
> \dot{\mathbf k}_1 &= \dot\theta\,\mathbf j_1\times\mathbf k_1 = \dot\theta\,\mathbf i_1 \quad &\text{($\mathbf j_1\times\mathbf k_1 = \mathbf i_1$)} \\
> \dot{\mathbf i}_1 &= \dot\theta\,\mathbf j_1\times\mathbf i_1 = -\dot\theta\,\mathbf k_1 \quad &\text{($\mathbf j_1\times\mathbf i_1 = -\mathbf k_1$)} \\
> \dot{\mathbf j}_1 &= \mathbf 0 \quad &\text{($\mathbf j_1 = \mathbf j_0$ is fixed)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf i}_1 = -\dot\theta\,\mathbf k_1, \qquad \dot{\mathbf j}_1 = \mathbf 0, \qquad \dot{\mathbf k}_1 = \dot\theta\,\mathbf i_1}$$
>
> **Units:** $[\dot\theta] = [\mathrm{T^{-1}}]$
> **Meaning:** the meridian half-plane of $P$ turns about the axis of the torus.

> [!derivation] (b) Position, velocity and acceleration of P
> **Law:** time derivatives in $S_0$; product and chain rules; projection on the poloidal basis
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Sec. 7.4
>
> $$\begin{aligned}
> \dot\varrho &= -\sin\phi\,\dot\phi \quad &\text{(chain rule on $2 + \cos\phi$)} \\
> \mathbf v_0^P &= \dot\varrho\,\mathbf k_1 + \varrho\,\dot{\mathbf k}_1 + \cos\phi\,\dot\phi\,\mathbf j_1 \quad &\text{(product rule; $4\,\mathbf k_0$ and $\mathbf j_1$ fixed)} \\
> &= \varrho\dot\theta\,\mathbf i_1 - \sin\phi\,\dot\phi\,\mathbf k_1 + \cos\phi\,\dot\phi\,\mathbf j_1 \quad &\text{(derivatives of $\varrho$ and $\mathbf k_1$ substituted)} \\
> &= \varrho\dot\theta\,\mathbf i_1 + \dot\phi\left(\cos\phi\,\mathbf j_1 - \sin\phi\,\mathbf k_1\right) \quad &\text{(common factor $\dot\phi$)} \\
> &= \varrho\dot\theta\,\mathbf i_2 + \dot\phi\,\mathbf j_2 \quad &\text{($\mathbf i_2 = \mathbf i_1$; the bracket is $\mathbf j_2$ of the poloidal basis)} \\
> \mathbf a_0^P &= \left(\dot\varrho\dot\theta + \varrho\ddot\theta\right)\mathbf i_1 + \varrho\dot\theta\,\dot{\mathbf i}_1 + \left(\cos\phi\,\ddot\phi - \sin\phi\,\dot\phi^2\right)\mathbf j_1 - \left(\sin\phi\,\ddot\phi + \cos\phi\,\dot\phi^2\right)\mathbf k_1 - \sin\phi\,\dot\phi\,\dot{\mathbf k}_1 \quad &\text{(product and chain rules on the velocity in $\mathcal B_1$)} \\
> &= \left(\varrho\ddot\theta - 2\sin\phi\,\dot\phi\dot\theta\right)\mathbf i_1 + \left(\cos\phi\,\ddot\phi - \sin\phi\,\dot\phi^2\right)\mathbf j_1 - \left(\varrho\dot\theta^2 + \sin\phi\,\ddot\phi + \cos\phi\,\dot\phi^2\right)\mathbf k_1 \quad &\text{(derivatives of $\mathbf i_1$, $\mathbf k_1$; grouped)} \\
> \mathbf a_0^P\cdot\mathbf j_2 &= \cos^2\phi\,\ddot\phi - \cos\phi\sin\phi\,\dot\phi^2 + \sin\phi\,\varrho\dot\theta^2 + \sin^2\phi\,\ddot\phi + \sin\phi\cos\phi\,\dot\phi^2 \quad &\text{(dot product with $\cos\phi\,\mathbf j_1 - \sin\phi\,\mathbf k_1$, expanded)} \\
> &= \left(\cos^2\phi + \sin^2\phi\right)\ddot\phi + \varrho\sin\phi\,\dot\theta^2 \quad &\text{(the terms in $\dot\phi^2$ cancel; terms in $\ddot\phi$ collected)} \\
> &= \ddot\phi + \varrho\sin\phi\,\dot\theta^2 \quad &\text{($\cos^2\phi + \sin^2\phi = 1$)} \\
> \mathbf a_0^P\cdot\mathbf k_2 &= \sin\phi\cos\phi\,\ddot\phi - \sin^2\phi\,\dot\phi^2 - \cos\phi\,\varrho\dot\theta^2 - \cos\phi\sin\phi\,\ddot\phi - \cos^2\phi\,\dot\phi^2 \quad &\text{(dot product with $\sin\phi\,\mathbf j_1 + \cos\phi\,\mathbf k_1$, expanded)} \\
> &= -\left(\sin^2\phi + \cos^2\phi\right)\dot\phi^2 - \varrho\cos\phi\,\dot\theta^2 \quad &\text{(the terms in $\ddot\phi$ cancel; terms in $\dot\phi^2$ collected)} \\
> &= -\dot\phi^2 - \varrho\cos\phi\,\dot\theta^2 \quad &\text{($\sin^2\phi + \cos^2\phi = 1$)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \mathbf r_0^P = 4\,\mathbf k_0 + \varrho\,\mathbf k_1 + \sin\phi\,\mathbf j_1, \quad \mathbf v_0^P = \varrho\dot\theta\,\mathbf i_2 + \dot\phi\,\mathbf j_2 \cr \mathbf a_0^P = \left(\varrho\ddot\theta - 2\sin\phi\,\dot\theta\dot\phi\right)\mathbf i_2 + \left(\ddot\phi + \varrho\sin\phi\,\dot\theta^2\right)\mathbf j_2 - \left(\dot\phi^2 + \varrho\cos\phi\,\dot\theta^2\right)\mathbf k_2, \quad \varrho = 2 + \cos\phi \end{array}}$$
>
> **Units:** lengths in m (the tube radius 1 m multiplies $\dot\phi$): $[\varrho\dot\theta] = [\mathrm{L\,T^{-1}}]$; every acceleration term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the velocity lies in the tangent plane of the torus (no $\mathbf k_2$ component) while the acceleration has a normal part, the centripetal acceleration of the two circular motions, which the reaction and the forces must supply.

> [!derivation] (b) Position, velocity and acceleration of Q
> **Law:** time derivatives in $S_0$ of Cartesian components
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4
>
> $$\begin{aligned}
> \mathbf v_0^Q &= \dot\xi\,\mathbf i_0 + \dot\eta\,\mathbf j_0 \quad &\text{(fixed unit vectors)} \\
> \mathbf a_0^Q &= \ddot\xi\,\mathbf i_0 + \ddot\eta\,\mathbf j_0 \quad &\text{(derivative of the velocity)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^Q = \xi\,\mathbf i_0 + \eta\,\mathbf j_0, \quad \mathbf v_0^Q = \dot\xi\,\mathbf i_0 + \dot\eta\,\mathbf j_0, \quad \mathbf a_0^Q = \ddot\xi\,\mathbf i_0 + \ddot\eta\,\mathbf j_0}$$
>
> **Units:** $[\mathrm{L}]$, $[\mathrm{L\,T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$
> **Meaning:** $Q$ moves freely in the horizontal plane.

> [!derivation] (c) Tangent and normal vectors of the torus
> **Law:** tangent vectors as partial derivatives of the parametric form; normal as their cross product
> **Source:** [Lecture 3, Slide 9]; Notes.pdf, Sec. 6.3
>
> $$\begin{aligned}
> \mathbf t_\theta &= \frac{\partial\mathbf r_0^P}{\partial\theta} = \varrho\,\frac{\partial\mathbf k_1}{\partial\theta} = \varrho\,\mathbf i_1 \quad &\text{($\partial\mathbf k_1/\partial\theta = \cos\theta\,\mathbf i_0 - \sin\theta\,\mathbf k_0 = \mathbf i_1$)} \\
> \mathbf t_\phi &= \frac{\partial\mathbf r_0^P}{\partial\phi} = -\sin\phi\,\mathbf k_1 + \cos\phi\,\mathbf j_1 = \mathbf j_2 \quad &\text{(derivative of $\varrho\,\mathbf k_1 + \sin\phi\,\mathbf j_1$)} \\
> \mathbf t_\theta\times\mathbf t_\phi &= \varrho\,\mathbf i_2\times\mathbf j_2 = \varrho\,\mathbf k_2 \quad &\text{(right-handed $\mathcal B_2$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf t_\theta = \left(2 + \cos\phi\right)\mathbf i_1, \quad \mathbf t_\phi = \cos\phi\,\mathbf j_1 - \sin\phi\,\mathbf k_1, \quad \mathbf n = \mathbf k_2 = \sin\phi\,\mathbf j_1 + \cos\phi\,\mathbf k_1}$$
>
> **Units:** $[\mathbf t_\theta] = [\mathbf t_\phi] = [\mathrm{L}]$ per radian; $\mathbf n$ dimensionless
> **Meaning:** the two tangent vectors are orthogonal and $\varrho$ never vanishes (its minimum is 1), so the parametrisation is regular everywhere; in $\mathcal B_0$, $\mathbf i_1 = \cos\theta\,\mathbf i_0 - \sin\theta\,\mathbf k_0$ and $\mathbf k_1 = \sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf k_0$.

### Forces and Equations of Motion

The free-body diagrams show on $P$ its weight, the attraction towards $Q$ and the normal reaction of the torus; on $Q$ its weight, the attraction towards $P$ and the normal reaction of the plane. $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p38-fbd.svg]]

> [!derivation] (d) Forces on both particles
> **Law:** weight; attraction proportional to the distance (zero-length spring); normal reactions of smooth surfaces
> **Source:** Notes.pdf, Sec. 6.4; Notes.pdf, Sec. 7.5; [Lecture 3, Slide 13]; Problems.pdf, p. 75
>
> $$\begin{aligned}
> \overrightarrow{PQ} &= \mathbf r_0^Q - \mathbf r_0^P = \left(\xi - \varrho\sin\theta\right)\mathbf i_0 + \left(\eta - \sin\phi\right)\mathbf j_0 - \left(4 + \varrho\cos\theta\right)\mathbf k_0 \quad &\text{(difference of the position vectors)} \\
> \mathbf F_P &= k\overrightarrow{PQ} = 2\left[\xi - \left(2 + \cos\phi\right)\sin\theta\right]\mathbf i_0 + 2\left(\eta - \sin\phi\right)\mathbf j_0 - 2\left[4 + \left(2 + \cos\phi\right)\cos\theta\right]\mathbf k_0 \quad &\text{(attraction on $P$, $k = 2$)} \\
> \mathbf F_Q &= -k\overrightarrow{PQ} \quad &\text{(action and reaction)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} P:\ -m_Pg\,\mathbf k_0, \quad \mathbf F_P = k\overrightarrow{PQ}, \quad N\,\mathbf k_2 \cr Q:\ -m_Qg\,\mathbf k_0, \quad -k\overrightarrow{PQ}, \quad N_Q\,\mathbf k_0 \end{array}}$$
>
> **Units:** $[k\,|\overrightarrow{PQ}|] = [\mathrm{M\,T^{-2}}][\mathrm{L}] = [mg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** two unknown reactions, $N$ and $N_Q$, each along the single normal direction of its smooth surface.

> [!derivation] Projections of the forces on the tangent plane of the torus
> **Law:** dot products with the poloidal basis, using the rows of the change of basis matrices
> **Source:** Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.16
>
> From the two matrices: $\mathbf i_0$ has the components $\cos\theta$, $-\sin\theta\sin\phi$, $\sin\theta\cos\phi$ on $\mathbf i_2$, $\mathbf j_2$, $\mathbf k_2$; $\mathbf j_0$ has $0$, $\cos\phi$, $\sin\phi$; $\mathbf k_0$ has $-\sin\theta$, $-\cos\theta\sin\phi$, $\cos\theta\cos\phi$; $\mathbf k_1$ has $0$, $-\sin\phi$, $\cos\phi$.
>
> $$\begin{aligned}
> \overrightarrow{PQ} &= \xi\,\mathbf i_0 + \eta\,\mathbf j_0 - 4\,\mathbf k_0 - \varrho\,\mathbf k_1 - \sin\phi\,\mathbf j_1 \quad &\text{(position vectors in mixed bases)} \\
> \overrightarrow{PQ}\cdot\mathbf i_2 &= \xi\cos\theta + 4\sin\theta \quad &\text{(components on $\mathbf i_2$; $\mathbf k_1$, $\mathbf j_1$ have none)} \\
> \overrightarrow{PQ}\cdot\mathbf j_2 &= -\xi\sin\theta\sin\phi + \eta\cos\phi + 4\cos\theta\sin\phi + \varrho\sin\phi - \sin\phi\cos\phi \quad &\text{(components on $\mathbf j_2$)} \\
> &= -\xi\sin\theta\sin\phi + \eta\cos\phi + 4\cos\theta\sin\phi + 2\sin\phi \quad &\text{($\varrho\sin\phi - \sin\phi\cos\phi = 2\sin\phi$)} \\
> -m_Pg\,\mathbf k_0\cdot\mathbf i_2 &= m_Pg\sin\theta, \quad -m_Pg\,\mathbf k_0\cdot\mathbf j_2 = m_Pg\cos\theta\sin\phi \quad &\text{(weight)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \left(\mathbf F_P - m_Pg\,\mathbf k_0\right)\cdot\mathbf i_2 = m_Pg\sin\theta + k\left(\xi\cos\theta + 4\sin\theta\right) \cr \left(\mathbf F_P - m_Pg\,\mathbf k_0\right)\cdot\mathbf j_2 = m_Pg\cos\theta\sin\phi + k\left(-\xi\sin\theta\sin\phi + \eta\cos\phi + 4\cos\theta\sin\phi + 2\sin\phi\right) \end{array}}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the reaction $N\,\mathbf k_2$ has no component on $\mathbf i_2$ or $\mathbf j_2$, so these two projections carry the applied forces only.

> [!derivation] (e) Equations of motion free of reactions
> **Law:** Newton's second law in an inertial frame; projections on the tangent plane of the torus and on the plane of $Q$, free of the reactions
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 7.6; [Lecture 3, Slide 14]
>
> $$\begin{aligned}
> P,\ \mathbf i_2:\ m_P\left(\varrho\ddot\theta - 2\sin\phi\,\dot\theta\dot\phi\right) &= m_Pg\sin\theta + k\left(\xi\cos\theta + 4\sin\theta\right) \quad &\text{(toroidal direction)} \\
> P,\ \mathbf j_2:\ m_P\left(\ddot\phi + \varrho\sin\phi\,\dot\theta^2\right) &= m_Pg\cos\theta\sin\phi + k\left(-\xi\sin\theta\sin\phi + \eta\cos\phi + 4\cos\theta\sin\phi + 2\sin\phi\right) \quad &\text{(poloidal direction)} \\
> Q,\ \mathbf i_0:\ m_Q\ddot\xi &= -k\left(\xi - \varrho\sin\theta\right) \quad &\text{(horizontal: no reaction)} \\
> Q,\ \mathbf j_0:\ m_Q\ddot\eta &= -k\left(\eta - \sin\phi\right) \quad &\text{(horizontal: no reaction)} \\
> m_P = 1,\ m_Q = 2,\ k = 2 &\Rightarrow \text{the system below} \quad &\text{(data substituted)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \left(2 + \cos\phi\right)\ddot\theta = 2\sin\phi\,\dot\theta\dot\phi + g\sin\theta + 2\left(\xi\cos\theta + 4\sin\theta\right) \cr \ddot\phi = -\left(2 + \cos\phi\right)\sin\phi\,\dot\theta^2 + g\cos\theta\sin\phi + 2\left(-\xi\sin\theta\sin\phi + \eta\cos\phi + 4\cos\theta\sin\phi + 2\sin\phi\right) \cr \ddot\xi = -\xi + \left(2 + \cos\phi\right)\sin\theta, \qquad \ddot\eta = -\eta + \sin\phi \end{array}}$$
>
> **Units:** with the data in SI, $[\ddot\phi] = [\mathrm{T^{-2}}]$ and every term of its equation (divided by the tube radius 1 m) is $[\mathrm{T^{-2}}]$; $[\ddot\xi] = [\xi]\,[k/m_Q] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** four second-order equations for the four coordinates, free of $N$ and $N_Q$; the reactions follow afterwards from the projections on $\mathbf k_2$ (for $P$) and on $\mathbf k_0$ (for $Q$, which gives $N_Q = m_Qg - k\,z_P$).

### Answers and Checks

#### (f) A scalar conservation law

> [!derivation] Mechanical energy of the pair
> **Law:** theorem of kinetic energy for each particle; stationary smooth constraints do no work; internal conservative attraction
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; Notes.pdf, Eq. 6.12; [Lecture 3, Slide 16]
>
> $$\begin{aligned}
> N\,\mathbf k_2\cdot\mathbf v_0^P &= N\,\mathbf k_2\cdot\left(\varrho\dot\theta\,\mathbf i_2 + \dot\phi\,\mathbf j_2\right) = 0, \quad N_Q\,\mathbf k_0\cdot\mathbf v_0^Q = 0 \quad &\text{(reactions normal to the velocities)} \\
> k\overrightarrow{PQ}\cdot\mathbf v_0^P - k\overrightarrow{PQ}\cdot\mathbf v_0^Q &= -k\overrightarrow{PQ}\cdot\frac{d\overrightarrow{PQ}}{dt} = -\frac{d}{dt}\left(\tfrac12 k\left|\overrightarrow{PQ}\right|^2\right) \quad &\text{(power of the attraction on both; chain rule)} \\
> -m_Pg\,\mathbf k_0\cdot\mathbf v_0^P - m_Qg\,\mathbf k_0\cdot\mathbf v_0^Q &= -\frac{d}{dt}\left(m_Pg\,z_P\right) \quad &\text{($z_Q = 0$ always)} \\
> \frac{d}{dt}\left[\tfrac12 m_P|\mathbf v_0^P|^2 + \tfrac12 m_Q|\mathbf v_0^Q|^2\right] &= -\frac{d}{dt}\left[m_Pg\,z_P + \tfrac12 k\left|\overrightarrow{PQ}\right|^2\right] \quad &\text{(sum of all powers)} \\
> |\mathbf v_0^P|^2 &= \varrho^2\dot\theta^2 + \dot\phi^2 \quad &\text{(orthonormal $\mathcal B_2$)}
> \end{aligned}$$
>
> $$\boxed{E = \tfrac12\left[\left(2 + \cos\phi\right)^2\dot\theta^2 + \dot\phi^2\right] + \left(\dot\xi^2 + \dot\eta^2\right) + g\left[4 + \left(2 + \cos\phi\right)\cos\theta\right] + \left|\overrightarrow{PQ}\right|^2 = \text{const}}$$
>
> **Units:** every term $[\mathrm{M\,L^2\,T^{-2}}]$ with the masses and $k$ in SI ($\frac12 m_Q = 1$ kg, $\frac12 k = 1$ N m$^{-1}$)
> **Meaning:** the torus and the plane are fixed and smooth, so their reactions do no work; the weight of $Q$ does no work because $Q$ stays at zero height; the attraction is internal and conservative. The total mechanical energy is the scalar conservation law.

> [!derivation] Value of the energy at the initial instant
> **Law:** the conservation law evaluated with the initial conditions
> **Source:** Problems.pdf, p. 26
>
> $$\begin{aligned}
> \tfrac12 m_P|\mathbf v_0^P|^2 &= \tfrac12(1)(1)^2 = 0.5 \quad &\text{($\mathbf v_0^P = -\mathbf k_0$)} \\
> \tfrac12 m_Q|\mathbf v_0^Q|^2 &= \tfrac12(2)\left[(-1)^2 + 1^2\right] = 2 \quad &\text{($\mathbf v_0^Q = -\mathbf i_0 + \mathbf j_0$)} \\
> m_Pg\,z_P &= (1)\,g\,(4) = 4g \quad &\text{($z_P = 4$)} \\
> \left|\overrightarrow{PQ}\right|^2 &= (3 - 2)^2 + (1 - 1)^2 + (0 - 4)^2 = 17 \quad &\text{(initial positions)} \\
> \tfrac12 k\left|\overrightarrow{PQ}\right|^2 &= \tfrac12(2)(17) = 17 \quad &\text{(attraction potential)} \\
> E_0 &= 0.5 + 2 + 4g + 17 = 19.5 + 4g \quad &\text{(sum)}
> \end{aligned}$$
>
> $$\boxed{E_0 = 19.5 + 4g\ \text{J} = 58.74\ \text{J} \ (g = 9.81\ \text{m s}^{-2})}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-2}}]$, joules
> **Meaning:** most of the initial energy is the potential of the attraction (17 J) and of the height of $P$ (39.24 J).

#### (g) Can P reach the highest point of the torus?

> [!derivation] Energy needed at the top of the torus
> **Law:** the kinetic energies are never negative, so at any reachable state the potential energy cannot exceed the constant energy
> **Source:** Notes.pdf, Eq. 4.28; Notes.pdf, Eq. 4.31
>
> The highest point of the torus is where $z_P$ is largest: $\cos\theta = 1$ and $\cos\phi = 1$, that is $\theta = \phi = 0$, with $z_P = 4 + 3 = 7$. There $P$ is 7 above the plane of $Q$, so the distance $|PQ|$ is at least 7.
>
> $$\begin{aligned}
> z_{P,\max} &= 4 + \left(2 + 1\right)\left(1\right) = 7 \quad &\text{($\theta = \phi = 0$)} \\
> \left|\overrightarrow{PQ}\right|^2 &= \left(\xi - 0\right)^2 + \left(\eta - 0\right)^2 + \left(0 - 7\right)^2 \ge 49 \quad &\text{(at the top; $\xi$, $\eta$ free)} \\
> E &\ge m_Pg\,(7) + \tfrac12 k\,(49) = 7g + 49 \quad &\text{(kinetic energies dropped)} \\
> E_0 - \left(7g + 49\right) &= 19.5 + 4g - 7g - 49 = -29.5 - 3g \lt 0 \quad &\text{(for every $g \ge 0$)}
> \end{aligned}$$
>
> $$\boxed{E_0 = 58.74\ \text{J} \lt 7g + 49 = 117.67\ \text{J}: \ P \ \text{can never reach the top of the torus}}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-2}}]$, joules
> **Meaning:** the energy falls short by 58.9 J; even without the attraction term (which only strengthens the conclusion) the gravity term alone would need $7g$ = 68.67 J against 58.74 J available. The answer does not depend on the value of $g$.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Coordinates | $\theta$ (meridian angle about the axis of the torus, the horizontal line through $(0, 0, 4)$ parallel to $\mathbf j_0$), $\phi$ (angle round the tube), $\xi$, $\eta$ (Cartesian coordinates of $Q$): 4 degrees of freedom |
| (b) Kinematics | $\mathbf r_0^P = 4\,\mathbf k_0 + \varrho\,\mathbf k_1 + \sin\phi\,\mathbf j_1$, $\mathbf v_0^P = \varrho\dot\theta\,\mathbf i_2 + \dot\phi\,\mathbf j_2$, $\mathbf a_0^P = (\varrho\ddot\theta - 2\sin\phi\,\dot\theta\dot\phi)\,\mathbf i_2 + (\ddot\phi + \varrho\sin\phi\,\dot\theta^2)\,\mathbf j_2 - (\dot\phi^2 + \varrho\cos\phi\,\dot\theta^2)\,\mathbf k_2$, $\varrho = 2 + \cos\phi$; $\mathbf r_0^Q = \xi\,\mathbf i_0 + \eta\,\mathbf j_0$, $\mathbf v_0^Q = \dot\xi\,\mathbf i_0 + \dot\eta\,\mathbf j_0$, $\mathbf a_0^Q = \ddot\xi\,\mathbf i_0 + \ddot\eta\,\mathbf j_0$ |
| (c) Tangent and normal | $\mathbf t_\theta = (2 + \cos\phi)\,\mathbf i_1$, $\mathbf t_\phi = \cos\phi\,\mathbf j_1 - \sin\phi\,\mathbf k_1$, $\mathbf n = \sin\phi\,\mathbf j_1 + \cos\phi\,\mathbf k_1$, with $\mathbf i_1 = \cos\theta\,\mathbf i_0 - \sin\theta\,\mathbf k_0$, $\mathbf k_1 = \sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf k_0$ |
| (d) Forces | $P$: $-m_Pg\,\mathbf k_0$, $k\overrightarrow{PQ} = 2[\xi - (2 + \cos\phi)\sin\theta]\,\mathbf i_0 + 2(\eta - \sin\phi)\,\mathbf j_0 - 2[4 + (2 + \cos\phi)\cos\theta]\,\mathbf k_0$, $N\,\mathbf n$; $Q$: $-m_Qg\,\mathbf k_0$, $-k\overrightarrow{PQ}$, $N_Q\,\mathbf k_0$ |
| (e) Equations of motion | $(2 + \cos\phi)\ddot\theta = 2\sin\phi\,\dot\theta\dot\phi + g\sin\theta + 2(\xi\cos\theta + 4\sin\theta)$; $\ddot\phi = -(2 + \cos\phi)\sin\phi\,\dot\theta^2 + g\cos\theta\sin\phi + 2(-\xi\sin\theta\sin\phi + \eta\cos\phi + 4\cos\theta\sin\phi + 2\sin\phi)$; $\ddot\xi = -\xi + (2 + \cos\phi)\sin\theta$; $\ddot\eta = -\eta + \sin\phi$ |
| (f) Conservation law | $E = \frac12[(2 + \cos\phi)^2\dot\theta^2 + \dot\phi^2] + \dot\xi^2 + \dot\eta^2 + g\,z_P + |\overrightarrow{PQ}|^2$, $E_0 = 19.5 + 4g$ |
| (g) Top of the torus | no: it needs at least $7g + 49$, more than $E_0$ for any $g$ |

**Check against the official key:** Problems.pdf, p. 75, item 38, gives the force on $P$ due to $Q$ in the same coordinates (the key's letters $\xi$, $\eta$ for $Q$): identical, component by component, to the box of part (d) (**match**). The other parts have no key; the independent checks are the reproduction of the parametric equations of the statement by the position vector, the orthogonality of the initial velocity to the normal $\mathbf j_0$ in the box of the initial coordinates, and the limiting case below.

> [!derivation] Limiting case: P alone at the top of its tube section
> **Law:** the equations of motion with the attraction removed, at a point of symmetry
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Eq. 4.4
>
> Without the attraction ($k$ set to zero) $P$ is a heavy particle on a fixed smooth torus. The highest point, $\theta = \phi = 0$, must then be an equilibrium, since every tangent direction there is horizontal.
>
> $$\begin{aligned}
> \left(2 + 1\right)\ddot\theta &= 0 + g\sin 0 + 0 = 0 \quad &\text{(toroidal equation at rest, $k = 0$)} \\
> \ddot\phi &= 0 + g\cos 0\sin 0 + 0 = 0 \quad &\text{(poloidal equation at rest, $k = 0$)} \\
> m_P\,\mathbf a_0^P\cdot\mathbf k_2 &= 0 = -m_Pg\cos 0\cos 0 + N \quad &\text{(normal projection at rest: $\mathbf k_0\cdot\mathbf k_2 = \cos\theta\cos\phi$)}
> \end{aligned}$$
>
> $$\boxed{k = 0,\ \theta = \phi = 0,\ \text{at rest}:\ \ddot\theta = \ddot\phi = 0, \quad N = m_Pg}$$
>
> **Units:** $[N] = [m_Pg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the equations recognise the top as an equilibrium where the torus carries the whole weight, as it must; this confirms the signs of the gravity terms ($g\sin\theta$ and $g\cos\theta\sin\phi$ push $P$ away from the top).

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Particle P on the torus, attracted by Q on the plane (Problem 38)", "intro": "Data of the statement: m_P = 1 kg, m_Q = 2 kg, k = 2 N/m, g = 9.81 m/s². The view is turned so that its vertical axis k0 is the axis of the torus (the horizontal line through C = (0, 0, 4), parallel to the j0 of the statement) and its origin is C: the axis i0 of the view is the true upward vertical and j0 of the view is the i0 of the statement. The hoop is the section of the tube (radius 1 m, centre 2 m from the axis) in the meridian half-plane of P; the frame slider is θ and the hoop slider q is φ + 90°. The default θ = 90°, q = 180° is the initial point (2, 1, 4) of the statement, and the drag velocity arrow, with the frame rate 0.5 rad/s, is the initial velocity −k0, so it points down the true vertical. Q is not drawn: the readouts hold it at its initial point (3, 1, 0) of the plane z0 = 0.", "params": {"wire": "hoop", "R": 1, "e": 2, "hgt": 0, "Omega": 0.5, "qdot": 0, "extent": 4.5, "g": 9.81, "mP": 1.0, "katt": 2.0, "xi": 3.0, "eta": 1.0}, "defaults": {"psi": 90, "q": 180}, "sliders": {"psi": {"label": "Angle θ about the axis of the torus"}, "q": {"label": "Hoop angle q = φ + 90°"}}, "readouts": [{"label": "ϱ = 2 + cos φ (cos φ = sin q)", "expr": "2 + sin(q)", "unit": "m", "digits": 4}, {"label": "x_P = (2 + cos φ) sin θ", "expr": "(2 + sin(q))*sin(psi)", "unit": "m", "digits": 4}, {"label": "y_P = sin φ", "expr": "-cos(q)", "unit": "m", "digits": 4}, {"label": "z_P = 4 + (2 + cos φ) cos θ", "expr": "4 + (2 + sin(q))*cos(psi)", "unit": "m", "digits": 4}, {"label": "z_P read from the drawing, 4 + x of the view", "expr": "4 + x", "unit": "m", "digits": 4}, {"label": "|PQ|² with Q at its initial point (3, 1, 0)", "expr": "(xi - (2 + sin(q))*sin(psi))^2 + (eta + cos(q))^2 + (4 + (2 + sin(q))*cos(psi))^2", "unit": "m²", "digits": 4}, {"label": "Kinetic energy of P, ½ m_P ϱ²θ̇² (θ̇ = 0.5 rad/s, φ̇ = 0)", "expr": "0.5*mP*(2 + sin(q))^2*Omega^2", "unit": "J", "digits": 4}, {"label": "(f) Initial energy E0 = 19.5 + 4g", "expr": "19.5 + 4*g", "unit": "J", "digits": 2}, {"label": "(g) Least energy with P at the top, 7g + 49", "expr": "7*g + 49", "unit": "J", "digits": 2}]}

---

