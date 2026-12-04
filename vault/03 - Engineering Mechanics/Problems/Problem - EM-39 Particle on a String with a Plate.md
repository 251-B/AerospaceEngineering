---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-39
title: "Problem 39: Particle on a String with a Plate"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 39: Particle on a String with a Plate"
heading_solution: "Problem 39: Particle on a String with a Plate"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 39: Particle on a String with a Plate

## Statement

A heavy point particle $P$ with mass $m$ is connected with point $O$ on the upper surface of a thin square plate by a massless, inextensible string of length $\ell$. The distance between $O$ and the edge of the plate is $d$. The string hangs over the edge of the plate and can slide without friction. You can assume that the string remains tense and in contact with the plate at all times. We denote the geometric point where the string is in contact with the plate edge as $Q$. We define the inertial reference frame $S_0 : \{O, \mathcal{B}_0\}$, with $\mathcal{B}_0 = \{\mathbf{i}_0, \mathbf{j}_0, \mathbf{k}_0\}$ as shown in the figure. We define the angle $\theta$ between the $Ox_0$ axis and the string segment $OQ$, and the angle $\phi$ between a vertical plane containing the plate edge and the line perpendicular to the plate edge that passes through $P$. Initially at time $t = 0$, $\theta(0) = \phi(0) = \pi/3\text{ rad}$, and the modulus of the velocity of $P$ is $v_0^P(0) = \sqrt{\ell g}$, where $g$ is the magnitude of the acceleration due to gravity.

![[attachments/EM/T3-P39-figure.png]]
*Figure: Plate with O on its upper surface, string OQ at angle θ to Ox0, hanging segment QP at angle φ, equal angles marked with dashed lines Source: Problems.pdf, p. 27.*

*(Hint: Note that under the conditions of the problem, the two angles marked with dashed lines are equal)*.

* **(a)** How many degrees of freedom does the system have?
* **(b)** Obtain the general expression of a unit vector in the direction from $Q$ to $P$ as a function of $\theta$ and $\phi$.
* **(c)** Obtain the general expression for the position, velocity, and acceleration vectors of $Q$ and $P$ in $S_0$ as a function of $\theta, \phi$, their derivatives, and the parameters of the problem.
* **(d)** Identify and express mathematically all the forces acting on $P$.
* **(e)** Find a set of second order differential equations to determine the evolution of $\theta$ and $\phi$ in time, free of any other unknowns.
* **(f)** Does the tension force exert work on $P$? Provide proof of your answer.
* **(g)** Derive the general expression of the mechanical energy of $P$ in $S_0$ and compute its value initially. Is this a conserved quantity of motion? Justify your answer.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ hangs from a massless inextensible string of length $\ell$ tied at the point $O$ of the upper surface of a thin horizontal plate; the string runs on the plate to the point $Q$ of its straight edge, at the distance $d$ from $O$, and hangs over that edge, sliding on it without friction (Problems.pdf, p. 27). The statement asks for the degrees of freedom, the unit vector from $Q$ to $P$, the kinematics of $Q$ and $P$, the forces on $P$, the equations of motion, the work of the tension and the mechanical energy. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ of the figure (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $\mathbf k_0$ vertical **upward**, the plate in the plane $z_0 = 0$ |
| Edge of the plate | read from the figure: the straight line $x_0 = d$, $z_0 = 0$, parallel to $\mathbf j_0$ ($Ox_0$ is the perpendicular from $O$ to the edge); the plate occupies $x_0 \lt d$ |
| Basis of the hanging plane | $\mathcal B_1 = \{\mathbf i_1, \mathbf j_0, \mathbf k_1\}$, $\mathcal B_0$ turned by $\phi$ about $-\mathbf j_0$: minus $\mathbf k_1$ is the direction of the line from the edge to $P$ perpendicular to the edge |
| Coordinates | $\theta$: angle from $Ox_0$ to the segment $OQ$, in the plane of the plate; $\phi$: angle from the downward vertical to the line through $P$ perpendicular to the edge, positive away from the plate (towards $\mathbf i_0$), read from the figure |
| Hypotheses | the string is tense, lies straight on the plate from $O$ to $Q$ and straight in the air from $Q$ to $P$; the edge is smooth, so the tension has the same magnitude $T$ on both sides of $Q$ ([Lecture 3, Slide 17]); the hanging length stays positive, $\ell\cos\theta \gt d$ (at $t = 0$ this needs $\ell \gt 2d$) |
| Constraints | inextensible string: $|OQ| + |QP| = \ell$ with $Q$ on the edge (1 equation, holonomic, stationary, unilateral) ([Lecture 3, Slide 21]); the position of $Q$ on the edge is fixed by the balance of the string at the smooth edge (box of part (b)) |
| Degrees of freedom (a) | 3 coordinates of $P$ minus 1 constraint equation: 2, namely $\theta(t)$ and $\phi(t)$ ([Lecture 3, Slide 4]); $Q$ is a geometric point, not a particle, and adds no unknown |
| Data | $m$ [kg], $\ell$ [m], $d$ [m], $g$ [m s$^{-2}$]; at $t = 0$: $\theta = \phi = \pi/3$ and speed of $P$ equal to $\sqrt{\ell g}$ |
| Applied force | weight $-mg\,\mathbf k_0$ |
| Constraint force | tension $T \ge 0$ on $P$, from $P$ towards $Q$ (Notes.pdf, Sec. 7.5); the edge acts on the string only |

![[attachments/EM-SOL/p39-plate.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p39-rotation-j.svg]]

> [!derivation] Basis of the hanging plane: rotation about minus j0
> **Law:** elementary rotation about the second axis, with a negative angle; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19
>
> View of the vertical plane through $P$ perpendicular to the edge, with $\mathbf i_0$ to the right (away from the plate) and $\mathbf k_0$ up: $\mathbf j_0$, the cross product of $\mathbf k_0$ and $\mathbf i_0$, points into the paper (⊗), and a positive rotation about $\mathbf j_0$ is clockwise as seen. The angle $\phi$ goes from the downward vertical towards $\mathbf i_0$: counterclockwise, so the basis is Eq. 1.19 with the angle minus $\phi$ (a positive rotation about minus $\mathbf j_0$, which points out of the paper). $\mathbf i_1$ is $\mathbf i_0$ turned counterclockwise by $\phi$: hypotenuse 1, adjacent leg $\cos\phi$ along $\mathbf i_0$, opposite leg $\sin\phi$ along $\mathbf k_0$. $\mathbf k_1$ is $\mathbf k_0$ turned counterclockwise by $\phi$: adjacent leg $\cos\phi$ along $\mathbf k_0$, opposite leg $\sin\phi$ along minus $\mathbf i_0$, because the upward vector turned counterclockwise leans to the left (the minus sign).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\phi\,\mathbf i_0 + \sin\phi\,\mathbf k_0 \quad &\text{(right triangle of $\mathbf i_1$)} \\
> \mathbf k_1 &= -\sin\phi\,\mathbf i_0 + \cos\phi\,\mathbf k_0 \quad &\text{(right triangle of $\mathbf k_1$: opposite leg on $-\mathbf i_0$)} \\
> \mathbf i_1\times\mathbf j_0 &= \cos\phi\,\mathbf k_0 + \sin\phi\,\mathbf k_0\times\mathbf j_0 = \cos\phi\,\mathbf k_0 - \sin\phi\,\mathbf i_0 = \mathbf k_1 \quad &\text{(right-handed; $\mathbf k_0\times\mathbf j_0 = -\mathbf i_0$)} \\
> \det[{}_0R_1] &= \cos\phi\left(\cos\phi\right) - 0 + \left(-\sin\phi\right)\left(0 - \sin\phi\right) = 1 \quad &\text{(expansion along the first row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\phi + 0 + \sin^2\phi = 1 \quad &\text{(row 1 times row 1)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{13} &= \cos\phi\sin\phi - \sin\phi\cos\phi = 0 \quad &\text{(row 1 times row 3; row 2 is the unit row of $\mathbf j_0$)} \\
> \mathbf k_0 &= \sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf k_1 \quad &\text{(third row of the matrix, Eq. 1.14)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\phi & 0 & -\sin\phi \cr 0 & 1 & 0 \cr \sin\phi & 0 & \cos\phi \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** minus $\mathbf k_1$, equal to $\sin\phi\,\mathbf i_0 - \cos\phi\,\mathbf k_0$, points from the edge down to $P$ at the angle $\phi$ from the vertical; $\mathbf i_1$ is perpendicular to it in the same vertical plane.

> [!derivation] Position of Q and the two lengths of the string
> **Law:** right triangle in the plane of the plate; inextensible string
> **Source:** Notes.pdf, Eq. 2.2; [Lecture 3, Slide 17]; Problems.pdf, p. 27
>
> In the plane of the plate the triangle $O$, foot of the perpendicular on the edge, $Q$ is right-angled at the foot: the hypotenuse is $|OQ|$, the leg adjacent to $\theta$ is $d$ (along $\mathbf i_0$) and the opposite leg is $d\tan\theta$ (along the edge, $\mathbf j_0$).
>
> $$\begin{aligned}
> \mathbf r_0^Q &= d\,\mathbf i_0 + d\tan\theta\,\mathbf j_0 \quad &\text{(the two legs of the triangle)} \\
> |OQ| &= \frac{d}{\cos\theta} \quad &\text{(adjacent leg over the cosine)} \\
> \rho &= |QP| = \ell - \frac{d}{\cos\theta} \quad &\text{(constant total length)} \\
> \rho\cos\theta &= \ell\cos\theta - d \equiv u \quad &\text{(definition of $u$, used below)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^Q = d\,\mathbf i_0 + d\tan\theta\,\mathbf j_0, \qquad \rho = \ell - \frac{d}{\cos\theta}, \qquad u = \ell\cos\theta - d \gt 0}$$
>
> **Units:** $[d] = [\rho] = [u] = [\mathrm{L}]$
> **Meaning:** turning $OQ$ away from $Ox_0$ uses more string on the plate and shortens the hanging part.

> [!derivation] (b) Unit vector from Q to P
> **Law:** balance of the massless string at the smooth edge (no force along the edge); unit norm
> **Source:** Notes.pdf, Sec. 6.5; [Lecture 3, Slide 13]; [Lecture 3, Slide 17]; Problems.pdf, p. 27
>
> The edge is a smooth straight curve, and the reaction of a smooth curve lies in its normal subspace (Notes.pdf, Sec. 6.5; [Lecture 3, Slide 13]), so the force of the edge on the string at $Q$ is perpendicular to the edge (to $\mathbf j_0$); the massless string at $Q$ is pulled by $T$ towards $O$ and by $T$ towards $P$. The balance along the edge gives the hint of the statement (equal angles of both segments with the edge). The rest of the unit vector lies in the vertical plane perpendicular to the edge, along minus $\mathbf k_1$.
>
> $$\begin{aligned}
> \mathbf e_{QO} &= -\cos\theta\,\mathbf i_0 - \sin\theta\,\mathbf j_0 \quad &\text{(from $Q$ back to $O$: minus the direction of $OQ$)} \\
> T\left(\mathbf e_{QO} + \mathbf e_{QP}\right)\cdot\mathbf j_0 &= 0 \quad &\text{(no force along the edge on the massless string at $Q$)} \\
> \mathbf e_{QP}\cdot\mathbf j_0 &= -\mathbf e_{QO}\cdot\mathbf j_0 = \sin\theta \quad &\text{(divided by $T \gt 0$; $\mathbf e_{QO}\cdot\mathbf j_0 = -\sin\theta$)} \\
> \mathbf e_{QP} &= \sin\theta\,\mathbf j_0 + c\left(-\mathbf k_1\right) \quad &\text{(the rest lies along the line from the edge to $P$)} \\
> c^2 + \sin^2\theta &= 1 \Rightarrow c = \cos\theta \quad &\text{(unit norm; $c \gt 0$ since $P$ hangs below the edge)} \\
> \mathbf e_{QP} &= \sin\theta\,\mathbf j_0 - \cos\theta\left(-\sin\phi\,\mathbf i_0 + \cos\phi\,\mathbf k_0\right) \quad &\text{($\mathbf k_1$ in $\mathcal B_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_{QP} = \cos\theta\sin\phi\,\mathbf i_0 + \sin\theta\,\mathbf j_0 - \cos\theta\cos\phi\,\mathbf k_0 = \sin\theta\,\mathbf j_0 - \cos\theta\,\mathbf k_1}$$
>
> **Units:** dimensionless; $|\mathbf e_{QP}|^2 = \cos^2\theta\left(\sin^2\phi + \cos^2\phi\right) + \sin^2\theta = 1$
> **Meaning:** the hanging segment continues the direction of $OQ$ along the edge: its component along $\mathbf j_0$ equals that of $OQ$, as if the plate were unfolded about the edge.

> [!derivation] Position vector of P
> **Law:** position vector as a sum of partial vectors
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Sec. 7.4
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OQ} + \overrightarrow{QP} = d\,\mathbf i_0 + d\tan\theta\,\mathbf j_0 + \rho\left(\sin\theta\,\mathbf j_0 - \cos\theta\,\mathbf k_1\right) \quad &\text{(sum of partial vectors)} \\
> d\tan\theta + \rho\sin\theta &= d\tan\theta + \ell\sin\theta - \frac{d\sin\theta}{\cos\theta} = \ell\sin\theta \quad &\text{(component along $\mathbf j_0$)} \\
> \rho\cos\theta &= u \quad &\text{(component along $-\mathbf k_1$)} \\
> \mathbf r_0^P &= d\,\mathbf i_0 + \ell\sin\theta\,\mathbf j_0 - u\,\mathbf k_1 \quad &\text{(both components substituted)} \\
> &= \left(d + u\sin\phi\right)\mathbf i_0 + \ell\sin\theta\,\mathbf j_0 - u\cos\phi\,\mathbf k_0 \quad &\text{($\mathbf k_1$ in $\mathcal B_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = d\,\mathbf i_0 + \ell\sin\theta\,\mathbf j_0 - \left(\ell\cos\theta - d\right)\mathbf k_1, \qquad z_P = -\left(\ell\cos\theta - d\right)\cos\phi}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** $P$ sits on the vertical plane perpendicular to the edge at the abscissa $\ell\sin\theta$ along the edge, at the distance $u$ from the edge, swung out by $\phi$; in the right triangle of that distance the vertical leg is $u\cos\phi$ (adjacent to $\phi$) and the horizontal leg $u\sin\phi$ (opposite).

### Kinematics

> [!derivation] Derivatives of the basis of the hanging plane
> **Law:** derivative of a unit vector turning about a fixed axis
> **Source:** Notes.pdf, Eq. 1.62
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= -\dot\phi\,\mathbf j_0 \quad &\text{(rotation by $\phi$ about $-\mathbf j_0$)} \\
> \dot{\mathbf i}_1 &= -\dot\phi\,\mathbf j_0\times\left(\cos\phi\,\mathbf i_0 + \sin\phi\,\mathbf k_0\right) = -\dot\phi\left(-\cos\phi\,\mathbf k_0 + \sin\phi\,\mathbf i_0\right) = \dot\phi\,\mathbf k_1 \quad &\text{($\mathbf j_0\times\mathbf i_0 = -\mathbf k_0$, $\mathbf j_0\times\mathbf k_0 = \mathbf i_0$)} \\
> \dot{\mathbf k}_1 &= -\dot\phi\,\mathbf j_0\times\left(-\sin\phi\,\mathbf i_0 + \cos\phi\,\mathbf k_0\right) = -\dot\phi\left(\sin\phi\,\mathbf k_0 + \cos\phi\,\mathbf i_0\right) = -\dot\phi\,\mathbf i_1 \quad &\text{(same products)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf i}_1 = \dot\phi\,\mathbf k_1, \qquad \dot{\mathbf k}_1 = -\dot\phi\,\mathbf i_1, \qquad \dot{\mathbf j}_0 = \mathbf 0}$$
>
> **Units:** $[\dot\phi] = [\mathrm{T^{-1}}]$
> **Meaning:** the hanging plane does not turn; only the direction of the swing inside it changes.

> [!derivation] (c) Velocity and acceleration of Q
> **Law:** time derivatives in $S_0$; chain and quotient rules
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4
>
> $$\begin{aligned}
> \frac{d}{dt}\tan\theta &= \frac{\dot\theta}{\cos^2\theta} \quad &\text{(chain rule; derivative of the tangent)} \\
> \mathbf v_0^Q &= \frac{d\dot\theta}{\cos^2\theta}\,\mathbf j_0 \quad &\text{($d\,\mathbf i_0$ is constant)} \\
> \frac{d}{dt}\left(\frac{\dot\theta}{\cos^2\theta}\right) &= \frac{\ddot\theta\cos^2\theta - \dot\theta\cdot 2\cos\theta\left(-\sin\theta\right)\dot\theta}{\cos^4\theta} = \frac{\ddot\theta\cos\theta + 2\dot\theta^2\sin\theta}{\cos^3\theta} \quad &\text{(quotient rule; chain rule on $\cos^2\theta$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^Q = d\,\mathbf i_0 + d\tan\theta\,\mathbf j_0, \quad \mathbf v_0^Q = \frac{d\dot\theta}{\cos^2\theta}\,\mathbf j_0, \quad \mathbf a_0^Q = \frac{d\left(\ddot\theta\cos\theta + 2\dot\theta^2\sin\theta\right)}{\cos^3\theta}\,\mathbf j_0}$$
>
> **Units:** $[d\dot\theta] = [\mathrm{L\,T^{-1}}]$, $[d\ddot\theta] = [d\dot\theta^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the contact point slides along the edge only.

> [!derivation] (c) Velocity and acceleration of P
> **Law:** time derivatives in $S_0$; product and chain rules
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Sec. 7.4
>
> $$\begin{aligned}
> \dot u &= -\ell\sin\theta\,\dot\theta \quad &\text{(chain rule on $\ell\cos\theta - d$)} \\
> \mathbf v_0^P &= \ell\cos\theta\,\dot\theta\,\mathbf j_0 - \dot u\,\mathbf k_1 - u\,\dot{\mathbf k}_1 \quad &\text{(product rule; $d\,\mathbf i_0$ constant)} \\
> &= u\dot\phi\,\mathbf i_1 + \ell\dot\theta\cos\theta\,\mathbf j_0 + \ell\dot\theta\sin\theta\,\mathbf k_1 \quad &\text{($\dot u$ and the derivative of $\mathbf k_1$ substituted)} \\
> \frac{d}{dt}\left(u\dot\phi\,\mathbf i_1\right) &= \left(u\ddot\phi - \ell\sin\theta\,\dot\theta\dot\phi\right)\mathbf i_1 + u\dot\phi^2\,\mathbf k_1 \quad &\text{(product rule; derivative of $\mathbf i_1$)} \\
> \frac{d}{dt}\left(\ell\dot\theta\cos\theta\,\mathbf j_0\right) &= \ell\left(\ddot\theta\cos\theta - \dot\theta^2\sin\theta\right)\mathbf j_0 \quad &\text{(product and chain rules)} \\
> \frac{d}{dt}\left(\ell\dot\theta\sin\theta\,\mathbf k_1\right) &= \ell\left(\ddot\theta\sin\theta + \dot\theta^2\cos\theta\right)\mathbf k_1 - \ell\dot\theta\dot\phi\sin\theta\,\mathbf i_1 \quad &\text{(product rule; derivative of $\mathbf k_1$)} \\
> \mathbf a_0^P &= \left(u\ddot\phi - 2\ell\sin\theta\,\dot\theta\dot\phi\right)\mathbf i_1 + \ell\left(\ddot\theta\cos\theta - \dot\theta^2\sin\theta\right)\mathbf j_0 + \left[\ell\left(\ddot\theta\sin\theta + \dot\theta^2\cos\theta\right) + u\dot\phi^2\right]\mathbf k_1 \quad &\text{(sum of the three derivatives)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \mathbf v_0^P = \left(\ell\cos\theta - d\right)\dot\phi\,\mathbf i_1 + \ell\dot\theta\left(\cos\theta\,\mathbf j_0 + \sin\theta\,\mathbf k_1\right) \cr \mathbf a_0^P = \left[\left(\ell\cos\theta - d\right)\ddot\phi - 2\ell\sin\theta\,\dot\theta\dot\phi\right]\mathbf i_1 + \ell\left(\ddot\theta\cos\theta - \dot\theta^2\sin\theta\right)\mathbf j_0 + \left[\ell\left(\ddot\theta\sin\theta + \dot\theta^2\cos\theta\right) + \left(\ell\cos\theta - d\right)\dot\phi^2\right]\mathbf k_1 \end{array}}$$
>
> **Units:** $[u\dot\phi] = [\ell\dot\theta] = [\mathrm{L\,T^{-1}}]$; every acceleration term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the velocity has two orthogonal parts: the swing $u\dot\phi$ in the hanging plane and $\ell\dot\theta$ along $\cos\theta\,\mathbf j_0 + \sin\theta\,\mathbf k_1$, which is perpendicular to the string; so the speed squared is $\ell^2\dot\theta^2 + u^2\dot\phi^2$.

### Forces and Equations of Motion

The free-body diagram of $P$ shows its weight and the tension of the string, from $P$ towards $Q$. $S_0$ is inertial, so no inertia force acts; the plate and its edge act only on the string.

![[attachments/EM-SOL/p39-fbd.svg]]

> [!derivation] (d) Forces on P and a basis adapted to the string
> **Law:** weight; tension of a massless string along the string, pulling
> **Source:** Notes.pdf, Sec. 7.5; [Lecture 3, Slide 13]
>
> The unit vector $\mathbf e_\perp$, equal to $\cos\theta\,\mathbf j_0 + \sin\theta\,\mathbf k_1$, completes with $\mathbf i_1$ and $\mathbf e_{QP}$ an orthonormal triad: both $\mathbf i_1$ and $\mathbf e_\perp$ are perpendicular to the string.
>
> $$\begin{aligned}
> \mathbf T &= -T\,\mathbf e_{QP}, \quad T \ge 0 \quad &\text{(from $P$ towards $Q$; a string can only pull)} \\
> \mathbf e_\perp\cdot\mathbf e_{QP} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{($\mathbf e_\perp$ perpendicular to the string)} \\
> \mathbf i_1\cdot\mathbf e_{QP} &= \mathbf i_1\cdot\left(\sin\theta\,\mathbf j_0 - \cos\theta\,\mathbf k_1\right) = 0 \quad &\text{($\mathbf i_1$ perpendicular to the string)} \\
> -mg\,\mathbf k_0\cdot\mathbf i_1 &= -mg\sin\phi \quad &\text{($\mathbf k_0 = \sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf k_1$)} \\
> -mg\,\mathbf k_0\cdot\mathbf e_\perp &= -mg\cos\phi\,\mathbf k_1\cdot\left(\sin\theta\,\mathbf k_1\right) = -mg\cos\phi\sin\theta \quad &\text{(same expression of $\mathbf k_0$)} \\
> -mg\,\mathbf k_0\cdot\mathbf e_{QP} &= -mg\cos\phi\,\mathbf k_1\cdot\left(-\cos\theta\,\mathbf k_1\right) = mg\cos\phi\cos\theta \quad &\text{(same expression of $\mathbf k_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = -mg\,\mathbf k_0 - T\,\mathbf e_{QP} = -mg\sin\phi\,\mathbf i_1 - mg\sin\theta\cos\phi\,\mathbf e_\perp + \left(mg\cos\theta\cos\phi - T\right)\mathbf e_{QP}}$$
>
> **Units:** $[mg] = [T] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the tension appears only along $\mathbf e_{QP}$; the projections on $\mathbf i_1$ and $\mathbf e_\perp$ are free of it.

> [!derivation] (e) Equations of motion for the two angles
> **Law:** Newton's second law in an inertial frame, projected on the two directions perpendicular to the string
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 7.6; [Lecture 3, Slide 14]
>
> $$\begin{aligned}
> \mathbf a_0^P\cdot\mathbf i_1 &= u\ddot\phi - 2\ell\sin\theta\,\dot\theta\dot\phi \quad &\text{(component along $\mathbf i_1$)} \\
> \mathbf a_0^P\cdot\mathbf e_\perp &= \ell\cos^2\theta\,\ddot\theta - \ell\cos\theta\sin\theta\,\dot\theta^2 + \ell\sin^2\theta\,\ddot\theta + \ell\sin\theta\cos\theta\,\dot\theta^2 + u\sin\theta\,\dot\phi^2 \quad &\text{(components on $\mathbf j_0$, $\mathbf k_1$ times $\cos\theta$, $\sin\theta$)} \\
> &= \ell\ddot\theta + u\sin\theta\,\dot\phi^2 \quad &\text{($\cos^2\theta + \sin^2\theta = 1$; the $\dot\theta^2$ terms cancel)} \\
> \mathbf i_1:\ m\left(u\ddot\phi - 2\ell\sin\theta\,\dot\theta\dot\phi\right) &= -mg\sin\phi \quad &\text{(Newton, no tension)} \\
> \mathbf e_\perp:\ m\left(\ell\ddot\theta + u\sin\theta\,\dot\phi^2\right) &= -mg\sin\theta\cos\phi \quad &\text{(Newton, no tension)} \\
> \mathbf e_{QP}:\ -m\left(\ell\dot\theta^2 + u\cos\theta\,\dot\phi^2\right) &= mg\cos\theta\cos\phi - T \quad &\text{($\mathbf a_0^P\cdot\mathbf e_{QP}$ by the same products)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \ell\ddot\theta + \left(\ell\cos\theta - d\right)\sin\theta\,\dot\phi^2 + g\sin\theta\cos\phi = 0 \cr \left(\ell\cos\theta - d\right)\ddot\phi - 2\ell\sin\theta\,\dot\theta\dot\phi + g\sin\phi = 0 \cr T = m\left[\ell\dot\theta^2 + \left(\ell\cos\theta - d\right)\cos\theta\,\dot\phi^2\right] + mg\cos\theta\cos\phi \end{array}}$$
>
> **Units:** $[\ell\ddot\theta] = [u\dot\phi^2] = [g] = [\mathrm{L\,T^{-2}}]$; $[T] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** three equations for $\theta$, $\phi$ and $T$; the first two contain only the angles and give the motion, the third the tension, which must stay positive.

### Answers and Checks

#### (f) Work of the tension

> [!derivation] Power of the tension on P
> **Law:** power of a force, the dot product with the velocity
> **Source:** Notes.pdf, Eq. 4.11; [Lecture 3, Slide 16]; Problems.pdf, p. 76
>
> $$\begin{aligned}
> \mathbf e_{QP}\cdot\mathbf v_0^P &= \left(\sin\theta\,\mathbf j_0 - \cos\theta\,\mathbf k_1\right)\cdot\left(u\dot\phi\,\mathbf i_1 + \ell\dot\theta\cos\theta\,\mathbf j_0 + \ell\dot\theta\sin\theta\,\mathbf k_1\right) \quad &\text{(the two vectors in $\mathcal B_1$)} \\
> &= \ell\dot\theta\sin\theta\cos\theta - \ell\dot\theta\cos\theta\sin\theta = 0 \quad &\text{(orthonormal $\mathcal B_1$)} \\
> \dot W_T &= -T\,\mathbf e_{QP}\cdot\mathbf v_0^P = 0 \quad &\text{(power of the tension)}
> \end{aligned}$$
>
> $$\boxed{\mathbf T\cdot\mathbf v_0^P = 0 \ \text{for every motion: the tension does no work on } P}$$
>
> **Units:** power $[\mathrm{M\,L^2\,T^{-3}}]$, identically zero
> **Meaning:** $P$ never moves along the string: the plate is fixed and the string slides freely over the edge, so the constraint is stationary and its force is normal to every possible velocity.

#### (g) Mechanical energy

> [!derivation] Mechanical energy of P, its initial value and its conservation
> **Law:** theorem of kinetic energy; potential of the weight; zero power of the tension
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\tfrac12 m|\mathbf v_0^P|^2\right) &= -mg\,\mathbf k_0\cdot\mathbf v_0^P + 0 = -\frac{d}{dt}\left(mg\,z_P\right) \quad &\text{(power of the weight and of the tension)} \\
> |\mathbf v_0^P|^2 &= u^2\dot\phi^2 + \ell^2\dot\theta^2\left(\cos^2\theta + \sin^2\theta\right) = \ell^2\dot\theta^2 + u^2\dot\phi^2 \quad &\text{(orthonormal $\mathcal B_1$)} \\
> E &= \tfrac12 m\left(\ell^2\dot\theta^2 + u^2\dot\phi^2\right) - mg\,u\cos\phi \quad &\text{(kinetic plus potential energy; $z_P = -u\cos\phi$)} \\
> u(0) &= \ell\cos\tfrac{\pi}{3} - d = \tfrac{\ell}{2} - d \quad &\text{($\cos\frac{\pi}{3} = \frac12$)} \\
> z_P(0) &= -\left(\tfrac{\ell}{2} - d\right)\cos\tfrac{\pi}{3} = -\tfrac{\ell}{4} + \tfrac{d}{2} \quad &\text{(height of $P$ at $t = 0$)} \\
> E(0) &= \tfrac12 m\ell g - mg\left(\tfrac{\ell}{4} - \tfrac{d}{2}\right) = \frac{mg\ell}{4} + \frac{mgd}{2} \quad &\text{(speed squared $\ell g$ at $t = 0$)}
> \end{aligned}$$
>
> $$\boxed{E = \tfrac12 m\left[\ell^2\dot\theta^2 + \left(\ell\cos\theta - d\right)^2\dot\phi^2\right] - mg\left(\ell\cos\theta - d\right)\cos\phi = \frac{mg\ell}{4} + \frac{mgd}{2} = \text{const}}$$
>
> **Units:** $[m\ell^2\dot\theta^2] = [mg\ell] = [mgd] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the energy is conserved: the weight is conservative and the only other force, the tension, does no work (part (f)), because the plate is at rest.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Degrees of freedom | 2: $\theta$ and $\phi$ |
| (b) Unit vector $Q \to P$ | $\mathbf e_{QP} = \cos\theta\sin\phi\,\mathbf i_0 + \sin\theta\,\mathbf j_0 - \cos\theta\cos\phi\,\mathbf k_0$ |
| (c) Kinematics | $\mathbf r_0^Q = d\,\mathbf i_0 + d\tan\theta\,\mathbf j_0$, $\mathbf v_0^Q = d\dot\theta\cos^{-2}\theta\,\mathbf j_0$, $\mathbf a_0^Q = d(\ddot\theta\cos\theta + 2\dot\theta^2\sin\theta)\cos^{-3}\theta\,\mathbf j_0$; $\mathbf r_0^P = (d + u\sin\phi)\,\mathbf i_0 + \ell\sin\theta\,\mathbf j_0 - u\cos\phi\,\mathbf k_0$ with $u = \ell\cos\theta - d$; $\mathbf v_0^P = (\ell\cos\theta - d)\dot\phi\,\mathbf i_1 + \ell\dot\theta(\cos\theta\,\mathbf j_0 + \sin\theta\,\mathbf k_1)$, $\mathbf a_0^P = [(\ell\cos\theta - d)\ddot\phi - 2\ell\sin\theta\,\dot\theta\dot\phi]\,\mathbf i_1 + \ell(\ddot\theta\cos\theta - \dot\theta^2\sin\theta)\,\mathbf j_0 + [\ell(\ddot\theta\sin\theta + \dot\theta^2\cos\theta) + (\ell\cos\theta - d)\dot\phi^2]\,\mathbf k_1$, in the basis $\mathbf i_1 = \cos\phi\,\mathbf i_0 + \sin\phi\,\mathbf k_0$, $\mathbf j_0$, $\mathbf k_1 = -\sin\phi\,\mathbf i_0 + \cos\phi\,\mathbf k_0$ |
| (d) Forces on $P$ | weight $-mg\,\mathbf k_0$; tension $-T\,\mathbf e_{QP}$, $T \ge 0$ |
| (e) Equations of motion | $\ell\ddot\theta + (\ell\cos\theta - d)\sin\theta\,\dot\phi^2 + g\sin\theta\cos\phi = 0$; $(\ell\cos\theta - d)\ddot\phi - 2\ell\sin\theta\,\dot\theta\dot\phi + g\sin\phi = 0$ |
| (f) Work of the tension | none: $\mathbf e_{QP}\cdot\mathbf v_0^P = 0$ identically |
| (g) Mechanical energy | $E = \frac12 m[\ell^2\dot\theta^2 + (\ell\cos\theta - d)^2\dot\phi^2] - mg(\ell\cos\theta - d)\cos\phi$; $E(0) = mg\ell/4 + mgd/2$; conserved |

**Check against the official key:** Problems.pdf, p. 76, item 39, answers only part (f): the tension does no work, which is proved with the dot product of the unit vector of the string and the velocity of $P$ vanishing; the box of part (f) is that proof (**match**). The other parts have no key; the limiting cases below are independent checks.

> [!derivation] Limiting case: motion in the vertical plane through Ox0
> **Law:** an invariant solution of the equations of motion
> **Source:** Notes.pdf, Sec. 4.7; Notes.pdf, Eq. 4.4
>
> With $\theta$ identically zero, $Q$ stays at the foot $(d, 0, 0)$ of the perpendicular and the string hangs from the edge in the plane $y_0 = 0$.
>
> $$\begin{aligned}
> \ell\cdot 0 + \left(\ell - d\right)\cdot 0\cdot\dot\phi^2 + g\cdot 0\cdot\cos\phi &= 0 \quad &\text{(first equation with $\theta \equiv 0$: satisfied for every $\phi(t)$)} \\
> \left(\ell - d\right)\ddot\phi - 0 + g\sin\phi &= 0 \quad &\text{(second equation with $\theta \equiv 0$)} \\
> T &= m\left(\ell - d\right)\dot\phi^2 + mg\cos\phi \quad &\text{(tension with $\theta \equiv 0$)}
> \end{aligned}$$
>
> $$\boxed{\theta \equiv 0:\quad \ddot\phi + \frac{g}{\ell - d}\sin\phi = 0, \qquad T = m\left(\ell - d\right)\dot\phi^2 + mg\cos\phi}$$
>
> **Units:** $[g/(\ell - d)] = [\mathrm{T^{-2}}]$; $[T] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** a simple pendulum of length $\ell - d$ hanging from the edge, with its classical tension (Notes.pdf, Sec. 4.7): the general equations contain the expected special case.

> [!derivation] Limiting case: edge through the anchor point
> **Law:** the results with the distance d set to zero
> **Source:** Notes.pdf, Sec. 4.7
>
> $$\begin{aligned}
> d &\to 0:\quad \rho = \ell, \quad u = \ell\cos\theta \quad &\text{($Q$ coincides with $O$)} \\
> \mathbf r_0^P &= \ell\left(\cos\theta\sin\phi\,\mathbf i_0 + \sin\theta\,\mathbf j_0 - \cos\theta\cos\phi\,\mathbf k_0\right) = \ell\,\mathbf e_{QP} \quad &\text{(position box)} \\
> E(0) &= \frac{mg\ell}{4} + 0 = \tfrac12 m\ell g - mg\ell\cos\tfrac{\pi}{3}\cos\tfrac{\pi}{3} \quad &\text{(energy box)}
> \end{aligned}$$
>
> $$\boxed{d \to 0:\ |\mathbf r_0^P| = \ell, \quad E(0) = \frac{mg\ell}{4}}$$
>
> **Units:** $[\mathrm{L}]$; $[\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** $P$ stays on the sphere of radius $\ell$ centred at $O$: a spherical pendulum described by two angles, whose height is $-\ell\cos\theta\cos\phi$; the energy matches the general value with zero $d$.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "String over the edge of the plate, φ held at π/3 (Problem 39)", "intro": "The statement gives no lengths: sample values ℓ = 2 m, d = 0.5 m, m = 1 kg, g = 9.81 m/s², with the angles of the start, θ = φ = π/3. The plate is the plane z0 = 0 on the side x0 below d. The wire of the archetype is the edge of the plate, the line x0 = d of that plane, and the dot the archetype labels P is the point Q where the string crosses the edge; its arrow r is the string OQ on the plate. The blue arrow QP is the hanging string, with the particle at its tip. The archetype has one moving coordinate: the slider q is the position of Q along the edge, d tan θ, so it sets θ (default π/3), and φ is held at its initial value π/3. Keep the frame slider at zero: the plate does not turn.", "params": {"wire": "chord", "d": 0.5, "Omega": 0, "qdot": 0, "qmin": -1.9, "qmax": 1.9, "extent": 1.8, "ell": 2.0, "m": 1.0, "g": 9.81, "phi0": 1.047197551}, "defaults": {"psi": 0, "q": 0.866025}, "sliders": {"psi": {"label": "Frame angle (keep at 0)"}, "q": {"label": "Position of Q on the edge, d tan θ (m)", "min": -1.9, "max": 1.9, "step": 0.001}}, "readouts": [{"label": "Angle θ = arctan(y_Q/d)", "expr": "deg(atan(q/d))", "unit": "deg", "digits": 2}, {"label": "|OQ| = d/cos θ", "expr": "d/cos(atan(q/d))", "unit": "m", "digits": 4}, {"label": "|OQ| read from the drawing", "expr": "sqrt(x^2 + y^2)", "unit": "m", "digits": 4}, {"label": "Hanging length ρ = ℓ − d/cos θ", "expr": "ell - d/cos(atan(q/d))", "unit": "m", "digits": 4}, {"label": "u = ℓ cos θ − d (distance of P from the edge)", "expr": "(ell*cos(atan(q/d)) - d)", "unit": "m", "digits": 4}, {"label": "x_P = d + u sin φ", "expr": "d + (ell*cos(atan(q/d)) - d)*sin(phi0)", "unit": "m", "digits": 4}, {"label": "y_P = ℓ sin θ", "expr": "ell*sin(atan(q/d))", "unit": "m", "digits": 4}, {"label": "z_P = −(ℓ cos θ − d) cos φ", "expr": "-(ell*cos(atan(q/d)) - d)*cos(phi0)", "unit": "m", "digits": 4}, {"label": "(b) e_QP · i0 = cos θ sin φ", "expr": "cos(atan(q/d))*sin(phi0)", "unit": "", "digits": 4}, {"label": "(g) Potential energy −mg u cos φ", "expr": "-m*g*(ell*cos(atan(q/d)) - d)*cos(phi0)", "unit": "J", "digits": 4}, {"label": "(g) Initial energy E(0) = mgℓ/4 + mgd/2", "expr": "m*g*ell/4 + m*g*d/2", "unit": "J", "digits": 4}, {"label": "Initial kinetic energy ½ m ℓ g (speed √(ℓg))", "expr": "0.5*m*ell*g", "unit": "J", "digits": 4}, {"label": "Pendulum frequency of the case θ = 0, √(g/(ℓ − d))", "expr": "sqrt(g/(ell - d))", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "QP", "at": ["x", "y", "0"], "comp": ["(ell*cos(atan(q/d)) - d)*sin(phi0)", "ell*sin(atan(q/d)) - q", "-(ell*cos(atan(q/d)) - d)*cos(phi0)"], "scale": 1, "cls": "m3-b1 m3-mid"}]}

---

