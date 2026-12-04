---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-50
title: "Problem 50: Double Pendulum"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 50: Double Pendulum"
heading_solution: "Problem 50: Double Pendulum"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 50: Double Pendulum

## Statement

A double pendulum consists of two heavy point masses $P$ and $Q$, each of mass $m$, connected to the origin $O$ and to each other by two rigid, massless bars of length $\ell$ as shown in the figure. We define the inertial frame $S_0$ with origin $O$ and vector basis $\mathcal{B}_0$. We define the two angles $\theta$ and $\phi$ shown in the figure, to describe the configuration of the system.

![[attachments/EM/T3-P50-figure.png]]
*Figure: Double pendulum O–P–Q with bars of length ℓ, angle θ of OP and angle φ of PQ from the vertical Source: Problems.pdf, p. 35.*

* **(a)** Write down the general expressions of the position, velocity, and acceleration vectors of $P$ and $Q$, using $\theta, \phi$ and their [derivatives].
* **(b)** Write down all forces acting on $P$ and $Q$, introducing new unknowns as needed.
* **(c)** Write down the equations of motion for $\theta$ and $\phi$, free of other unknowns.
* **(d)** Find and write down one conservation law of this problem.
* **(e)** If the initial conditions are $\theta = \phi = \pi/4, \dot{\theta} = \dot{\phi} = 0$, will $Q$ ever cross the $Ox$ axis? Justify your answer.
* **(f)** Consider now that we impose the additional constraint $\phi = 2\theta$. Compute the natural frequency of oscillation of the system under the assumption of small angles.

*(Hint: The mechanical energy of an ideal harmonic oscillator of natural frequency $\omega_0$ and mass $m$ can be written as $\frac{1}{2}m(\dot{x}^2 + \omega_0^2 x^2)$)*.


## Solution

### Reference Frames, Bases and Coordinates

Two heavy particles $P$ and $Q$ of mass $m$ hang from the origin $O$ by two rigid massless bars of length $\ell$, $OP$ and $PQ$; the angles $\theta$ and $\phi$ of the bars with the downward vertical describe the configuration (Problems.pdf, p. 35). The statement asks for the kinematics, the forces, the equations of motion free of other unknowns, a conservation law, whether $Q$ can cross the axis $Ox$ for a given start and, with the extra constraint that $\phi$ is twice $\theta$, the natural frequency of small oscillations. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ of the figure (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ horizontal to the right (axis $Ox$), $\mathbf j$ vertical **upward**, $\mathbf k$ out of the paper |
| Basis of the bar $OP$ | $\mathcal B_1 = \{\mathbf i_1, \mathbf j_1, \mathbf k\}$, $\mathcal B_0$ turned about $\mathbf k$ by the polar angle $\theta - \pi/2$: $\mathbf i_1$ from $O$ to $P$, $\mathbf j_1$ along increasing $\theta$ |
| Basis of the bar $PQ$ | $\mathcal B_2 = \{\mathbf i_2, \mathbf j_2, \mathbf k\}$, $\mathcal B_0$ turned about $\mathbf k$ by $\phi - \pi/2$: $\mathbf i_2$ from $P$ to $Q$, $\mathbf j_2$ along increasing $\phi$ |
| Coordinates | $\theta$, angle of $OP$ from the downward vertical; $\phi$, angle of $PQ$ from the downward vertical; both positive counterclockwise, towards $\mathbf i$ from below (figure) |
| Hypotheses | planar motion in the plane $Oxy$ of the figure; joints without friction; bars rigid and massless |
| Constraints | plane of motion for each particle (2 equations); bars, $|\overrightarrow{OP}| = \ell$ and $|\overrightarrow{PQ}| = \ell$ (2 equations, holonomic, stationary, bilateral: a bar can push and pull) ([Lecture 3, Slide 17]; [Lecture 3, Slide 21]) |
| Degrees of freedom | 6 coordinates minus 4 constraint equations: 2, namely $\theta(t)$ and $\phi(t)$ ([Lecture 3, Slide 4]) |
| Data | $m$ [kg], $\ell$ [m], $g$ [m s$^{-2}$]; part (e): $\theta = \phi = \pi/4$ at rest; part (f): extra constraint, $\phi$ equal to $2\theta$ |
| Applied forces | weights $-mg\,\mathbf j$ on each particle |
| Constraint forces | forces of the bars along the bars: $T_1$ in $OP$ and $T_2$ in $PQ$, positive when the bar pulls (tension), negative when it pushes (Notes.pdf, Sec. 6.4) |

![[attachments/EM-SOL/p50-plane.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p50-rotations-k.svg]]

> [!derivation] Bases of the two bars: angles from the downward vertical
> **Law:** elementary rotation about the third axis, with the angle related to the usual polar angle; change of basis matrices and their checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Sec. 4.7
>
> View along $\mathbf k$, out of the paper (⊙), since $\mathbf k$ is the cross product of $\mathbf i$ (to the right) and $\mathbf j$ (up): positive angles are counterclockwise. $\theta$ is measured from the downward vertical, minus $\mathbf j$, which is itself at the polar angle minus $\pi/2$ from $\mathbf i$; so the polar angle of $OP$ is $\theta - \pi/2$, and $\mathbf i_1$ is Notes.pdf, Eq. 1.20 with that angle. The right triangle of $OP$ has hypotenuse $\ell$, horizontal leg $\ell\sin\theta$ (opposite to $\theta$, along $\mathbf i$) and vertical leg $\ell\cos\theta$ (adjacent to $\theta$, along minus $\mathbf j$): this is the minus sign on $\mathbf j$. $\mathbf j_1$ is $\mathbf i_1$ turned a quarter turn counterclockwise. The bar $PQ$ is the same construction with $\phi$.
>
> $$\begin{aligned}
> \cos\left(\theta - \tfrac{\pi}{2}\right) &= \cos\theta\cos\tfrac{\pi}{2} + \sin\theta\sin\tfrac{\pi}{2} = \sin\theta \quad &\text{(cosine of a difference)} \\
> \sin\left(\theta - \tfrac{\pi}{2}\right) &= \sin\theta\cos\tfrac{\pi}{2} - \cos\theta\sin\tfrac{\pi}{2} = -\cos\theta \quad &\text{(sine of a difference)} \\
> \mathbf i_1 &= \sin\theta\,\mathbf i - \cos\theta\,\mathbf j \quad &\text{(opposite leg along $\mathbf i$, adjacent leg along $-\mathbf j$, over $\ell$)} \\
> \mathbf j_1 &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{($\mathbf i_1$ turned by $\pi/2$ counterclockwise)} \\
> \mathbf i_2 &= \sin\phi\,\mathbf i - \cos\phi\,\mathbf j \quad &\text{(same construction with $\phi$: triangle of $PQ$)} \\
> \mathbf j_2 &= \cos\phi\,\mathbf i + \sin\phi\,\mathbf j \quad &\text{($\mathbf i_2$ turned by $\pi/2$ counterclockwise)} \\
> \mathbf i_1\times\mathbf j_1 &= \sin^2\theta\,\mathbf i\times\mathbf j - \cos^2\theta\,\mathbf j\times\mathbf i = \left(\sin^2\theta + \cos^2\theta\right)\mathbf k = \mathbf k \quad &\text{(right-handed)} \\
> \det[{}_0R_1] &= 1\cdot\left(\sin\theta\sin\theta - \cos\theta\left(-\cos\theta\right)\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \sin^2\theta + \cos^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{12} &= -\sin\theta\cos\theta + \cos\theta\sin\theta = 0 \quad &\text{(row 1 times row 2; row 3 is the unit row of $\mathbf k$)} \\
> \mathbf j &= -\cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1 = -\cos\phi\,\mathbf i_2 + \sin\phi\,\mathbf j_2 \quad &\text{(second rows of the matrices, Eq. 1.14)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \sin\theta & \cos\theta & 0 \cr -\cos\theta & \sin\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad [{}_0R_2] = \begin{pmatrix} \sin\phi & \cos\phi & 0 \cr -\cos\phi & \sin\phi & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det = 1, \quad RR^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** at rest, hanging, $\mathbf i_1$ and $\mathbf i_2$ are minus $\mathbf j$; the checks of $[{}_0R_2]$ are those of $[{}_0R_1]$ with $\phi$.

> [!derivation] Dot products between the two bases
> **Law:** dot products of components in the orthonormal basis $\mathcal B_0$; angle-difference identities
> **Source:** Notes.pdf, Eq. 1.13
>
> $$\begin{aligned}
> \mathbf i_1\cdot\mathbf i_2 &= \sin\theta\sin\phi + \cos\theta\cos\phi = \cos\left(\theta - \phi\right) \quad &\text{(cosine of a difference)} \\
> \mathbf j_1\cdot\mathbf j_2 &= \cos\theta\cos\phi + \sin\theta\sin\phi = \cos\left(\theta - \phi\right) \quad &\text{(cosine of a difference)} \\
> \mathbf i_1\cdot\mathbf j_2 &= \sin\theta\cos\phi - \cos\theta\sin\phi = \sin\left(\theta - \phi\right) \quad &\text{(sine of a difference)} \\
> \mathbf j_1\cdot\mathbf i_2 &= \cos\theta\sin\phi - \sin\theta\cos\phi = -\sin\left(\theta - \phi\right) \quad &\text{(sine of a difference, with a minus sign)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1\cdot\mathbf i_2 = \mathbf j_1\cdot\mathbf j_2 = \cos\left(\theta - \phi\right), \qquad \mathbf i_1\cdot\mathbf j_2 = -\mathbf j_1\cdot\mathbf i_2 = \sin\left(\theta - \phi\right)}$$
>
> **Units:** dimensionless
> **Meaning:** only the angle between the two bars, $\theta - \phi$, enters the coupling of the two particles.

> [!derivation] Position vectors of both particles
> **Law:** position vectors as sums of partial vectors along the bars
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Sec. 7.4
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} = \ell\,\mathbf i_1 = \ell\sin\theta\,\mathbf i - \ell\cos\theta\,\mathbf j \quad &\text{(legs of the triangle of $OP$)} \\
> \mathbf r_0^Q &= \overrightarrow{OP} + \overrightarrow{PQ} = \ell\,\mathbf i_1 + \ell\,\mathbf i_2 \quad &\text{(sum of partial vectors)} \\
> &= \ell\left(\sin\theta + \sin\phi\right)\mathbf i - \ell\left(\cos\theta + \cos\phi\right)\mathbf j \quad &\text{(legs of both triangles)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = \ell\,\mathbf i_1, \qquad \mathbf r_0^Q = \ell\,\mathbf i_1 + \ell\,\mathbf i_2, \qquad y_P = -\ell\cos\theta, \qquad y_Q = -\ell\left(\cos\theta + \cos\phi\right)}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** $Q$ is on the axis $Ox$ when its height $y_Q$ is zero, which is the question of part (e).

### Kinematics

> [!derivation] Derivatives of the bases of the bars
> **Law:** derivative of a unit vector turning about a fixed axis
> **Source:** Notes.pdf, Eq. 1.62
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \dot\theta\,\mathbf k \quad &\text{(the polar angle $\theta - \pi/2$ changes at the rate $\dot\theta$)} \\
> \boldsymbol\omega_{20} &= \dot\phi\,\mathbf k \quad &\text{(the polar angle $\phi - \pi/2$ changes at the rate $\dot\phi$)} \\
> \dot{\mathbf i}_1 &= \dot\theta\,\mathbf k\times\mathbf i_1 = \dot\theta\left(\sin\theta\,\mathbf j + \cos\theta\,\mathbf i\right) = \dot\theta\,\mathbf j_1 \quad &\text{($\mathbf k\times\mathbf i = \mathbf j$, $\mathbf k\times\mathbf j = -\mathbf i$)} \\
> \dot{\mathbf j}_1 &= \dot\theta\,\mathbf k\times\mathbf j_1 = \dot\theta\left(\cos\theta\,\mathbf j - \sin\theta\,\mathbf i\right) = -\dot\theta\,\mathbf i_1 \quad &\text{(same products)} \\
> \dot{\mathbf i}_2 &= \dot\phi\,\mathbf k\times\mathbf i_2 = \dot\phi\,\mathbf j_2 \quad &\text{(same products with $\phi$)} \\
> \dot{\mathbf j}_2 &= \dot\phi\,\mathbf k\times\mathbf j_2 = -\dot\phi\,\mathbf i_2 \quad &\text{(same products with $\phi$)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf i}_1 = \dot\theta\,\mathbf j_1, \quad \dot{\mathbf j}_1 = -\dot\theta\,\mathbf i_1, \quad \dot{\mathbf i}_2 = \dot\phi\,\mathbf j_2, \quad \dot{\mathbf j}_2 = -\dot\phi\,\mathbf i_2}$$
>
> **Units:** $[\dot\theta] = [\dot\phi] = [\mathrm{T^{-1}}]$
> **Meaning:** each bar turns about $\mathbf k$ with its own angular rate.

> [!derivation] (a) Position, velocity and acceleration of both particles
> **Law:** time derivatives in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Eq. 4.34; Notes.pdf, Eq. 4.35
>
> $$\begin{aligned}
> \mathbf v_0^P &= \ell\,\dot{\mathbf i}_1 = \ell\dot\theta\,\mathbf j_1 \quad &\text{($\ell$ constant)} \\
> \mathbf a_0^P &= \ell\ddot\theta\,\mathbf j_1 + \ell\dot\theta\,\dot{\mathbf j}_1 = \ell\ddot\theta\,\mathbf j_1 - \ell\dot\theta^2\,\mathbf i_1 \quad &\text{(product rule; derivative of $\mathbf j_1$)} \\
> \mathbf v_0^Q &= \ell\,\dot{\mathbf i}_1 + \ell\,\dot{\mathbf i}_2 = \ell\dot\theta\,\mathbf j_1 + \ell\dot\phi\,\mathbf j_2 \quad &\text{(sum of the two bar terms)} \\
> \mathbf a_0^Q &= \ell\ddot\theta\,\mathbf j_1 - \ell\dot\theta^2\,\mathbf i_1 + \ell\ddot\phi\,\mathbf j_2 - \ell\dot\phi^2\,\mathbf i_2 \quad &\text{(product rule on each term)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \mathbf r_0^P = \ell\,\mathbf i_1, \quad \mathbf v_0^P = \ell\dot\theta\,\mathbf j_1, \quad \mathbf a_0^P = \ell\ddot\theta\,\mathbf j_1 - \ell\dot\theta^2\,\mathbf i_1 \cr \mathbf r_0^Q = \ell\left(\mathbf i_1 + \mathbf i_2\right), \quad \mathbf v_0^Q = \ell\dot\theta\,\mathbf j_1 + \ell\dot\phi\,\mathbf j_2, \quad \mathbf a_0^Q = \ell\left(\ddot\theta\,\mathbf j_1 - \dot\theta^2\,\mathbf i_1 + \ddot\phi\,\mathbf j_2 - \dot\phi^2\,\mathbf i_2\right) \end{array}}$$
>
> **Units:** $[\ell\dot\theta] = [\mathrm{L\,T^{-1}}]$; $[\ell\ddot\theta] = [\ell\dot\theta^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** $P$ moves on a circle about $O$ (the pendulum of Notes.pdf, Sec. 4.7); $Q$ adds to the motion of $P$ its own circular motion about $P$.

### Forces and Equations of Motion

The free-body diagrams show on each particle its weight and the forces of the bars attached to it; the bar $PQ$ acts on $P$ and on $Q$ with equal and opposite forces. $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p50-fbd.svg]]

> [!derivation] (b) Forces on both particles
> **Law:** weight; constraint forces in the normal subspaces of the bar constraints, along the gradients of their equations
> **Source:** Notes.pdf, Sec. 6.4; [Lecture 3, Slide 13]; [Lecture 3, Slide 17]
>
> The bar $OP$ is the constraint whose equation is the square of the length of $OP$ minus $\ell^2$; its gradient with respect to the position of $P$ is twice $\overrightarrow{OP}$, along $\mathbf i_1$. The bar $PQ$ is the constraint on the square of the length of $PQ$; its gradient is twice $\overrightarrow{PQ}$ (along $\mathbf i_2$) with respect to $Q$ and minus that with respect to $P$, so its forces on $Q$ and $P$ are equal and opposite.
>
> $$\begin{aligned}
> \mathbf N_{OP\to P} &= -T_1\,\mathbf i_1 \quad &\text{(along the bar; $T_1 \gt 0$ pulls $P$ towards $O$)} \\
> \mathbf N_{PQ\to Q} &= -T_2\,\mathbf i_2 \quad &\text{(along the bar; $T_2 \gt 0$ pulls $Q$ towards $P$)} \\
> \mathbf N_{PQ\to P} &= +T_2\,\mathbf i_2 \quad &\text{(equal and opposite: minus the gradient with respect to $Q$)} \\
> \mathbf F^P &= -mg\,\mathbf j - T_1\,\mathbf i_1 + T_2\,\mathbf i_2 \quad &\text{(all forces on $P$)} \\
> \mathbf F^Q &= -mg\,\mathbf j - T_2\,\mathbf i_2 \quad &\text{(all forces on $Q$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F^P = -mg\,\mathbf j - T_1\,\mathbf i_1 + T_2\,\mathbf i_2, \qquad \mathbf F^Q = -mg\,\mathbf j - T_2\,\mathbf i_2}$$
>
> **Units:** $[mg] = [T_1] = [T_2] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** two new unknowns, $T_1$ and $T_2$; a bar, unlike a string, may also push, so they may take either sign.

> [!derivation] (c) Equations of motion free of the forces of the bars
> **Law:** Newton's second law in an inertial frame; projections chosen to eliminate $T_1$ and $T_2$
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 7.6; [Lecture 3, Slide 14]
>
> $\mathbf j_2$ is perpendicular to $\mathbf i_2$, so the equation of $Q$ along $\mathbf j_2$ is free of $T_2$. Adding the equations of $P$ and $Q$ cancels the pair $\pm T_2\,\mathbf i_2$, and $\mathbf j_1$ is perpendicular to $\mathbf i_1$, so the sum along $\mathbf j_1$ is free of $T_1$. The weight is projected with $\mathbf j\cdot\mathbf j_1 = \sin\theta$ and $\mathbf j\cdot\mathbf j_2 = \sin\phi$.
>
> $$\begin{aligned}
> m\,\mathbf a_0^P + m\,\mathbf a_0^Q &= \mathbf F^P + \mathbf F^Q = -2mg\,\mathbf j - T_1\,\mathbf i_1 \quad &\text{(Newton for each particle, added: the pair $\pm T_2\,\mathbf i_2$ cancels)} \\
> \mathbf a_0^Q\cdot\mathbf j_2 &= \ell\ddot\theta\cos\left(\theta - \phi\right) - \ell\dot\theta^2\sin\left(\theta - \phi\right) + \ell\ddot\phi \quad &\text{(dot products of the previous box)} \\
> Q,\ \mathbf j_2:\ m\ell\left[\ddot\phi + \ddot\theta\cos\left(\theta - \phi\right) - \dot\theta^2\sin\left(\theta - \phi\right)\right] &= -mg\sin\phi \quad &\text{(no $T_2$)} \\
> \left(\mathbf a_0^P + \mathbf a_0^Q\right)\cdot\mathbf j_1 &= 2\ell\ddot\theta + \ell\ddot\phi\cos\left(\theta - \phi\right) + \ell\dot\phi^2\sin\left(\theta - \phi\right) \quad &\text{($\mathbf j_2\cdot\mathbf j_1 = \cos(\theta - \phi)$, $\mathbf i_2\cdot\mathbf j_1 = -\sin(\theta - \phi)$)} \\
> P + Q,\ \mathbf j_1:\ m\ell\left[2\ddot\theta + \ddot\phi\cos\left(\theta - \phi\right) + \dot\phi^2\sin\left(\theta - \phi\right)\right] &= -2mg\sin\theta \quad &\text{(no $T_1$, no $T_2$)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} 2\ddot\theta + \ddot\phi\cos\left(\theta - \phi\right) + \dot\phi^2\sin\left(\theta - \phi\right) + \dfrac{2g}{\ell}\sin\theta = 0 \cr \ddot\phi + \ddot\theta\cos\left(\theta - \phi\right) - \dot\theta^2\sin\left(\theta - \phi\right) + \dfrac{g}{\ell}\sin\phi = 0 \end{array}}$$
>
> **Units:** $[\ddot\theta] = [\dot\phi^2] = [g/\ell] = [\mathrm{T^{-2}}]$
> **Meaning:** two coupled second-order equations for the two angles; they contain no force of the bars.

> [!derivation] Forces of the bars, afterwards
> **Law:** Newton's second law projected along the bars
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.37
>
> $$\begin{aligned}
> Q,\ \mathbf i_2:\ m\ell\left[-\ddot\theta\sin\left(\theta - \phi\right) - \dot\theta^2\cos\left(\theta - \phi\right) - \dot\phi^2\right] &= mg\cos\phi - T_2 \quad &\text{($\mathbf j_1\cdot\mathbf i_2 = -\sin(\theta - \phi)$; $-\mathbf j\cdot\mathbf i_2 = \cos\phi$)} \\
> P,\ \mathbf i_1:\ -m\ell\dot\theta^2 &= mg\cos\theta - T_1 + T_2\cos\left(\theta - \phi\right) \quad &\text{($-\mathbf j\cdot\mathbf i_1 = \cos\theta$; $\mathbf i_2\cdot\mathbf i_1 = \cos(\theta - \phi)$)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} T_2 = mg\cos\phi + m\ell\left[\ddot\theta\sin\left(\theta - \phi\right) + \dot\theta^2\cos\left(\theta - \phi\right) + \dot\phi^2\right] \cr T_1 = mg\cos\theta + m\ell\dot\theta^2 + T_2\cos\left(\theta - \phi\right) \end{array}}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** hanging at rest ($\theta$, $\phi$ and their rates zero) the lower bar carries the weight of $Q$, $T_2 = mg$, and the upper bar both weights, $T_1 = 2mg$.

### Answers and Checks

#### (d) Conservation law

> [!derivation] Mechanical energy of the double pendulum
> **Law:** theorem of kinetic energy; the forces of the stationary bars do no total work; potential of the weights
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; [Lecture 3, Slide 16]; [Lecture 3, Slide 17]
>
> $$\begin{aligned}
> -T_1\,\mathbf i_1\cdot\mathbf v_0^P &= -T_1\,\mathbf i_1\cdot\ell\dot\theta\,\mathbf j_1 = 0 \quad &\text{(power of the bar $OP$)} \\
> T_2\,\mathbf i_2\cdot\mathbf v_0^P - T_2\,\mathbf i_2\cdot\mathbf v_0^Q &= -T_2\,\mathbf i_2\cdot\left(\mathbf v_0^Q - \mathbf v_0^P\right) = -T_2\,\mathbf i_2\cdot\ell\dot\phi\,\mathbf j_2 = 0 \quad &\text{(total power of the bar $PQ$)} \\
> -mg\,\mathbf j\cdot\left(\mathbf v_0^P + \mathbf v_0^Q\right) &= -\frac{d}{dt}\left[mg\left(y_P + y_Q\right)\right] \quad &\text{(power of the weights)} \\
> \frac{d}{dt}\left[\tfrac12 m|\mathbf v_0^P|^2 + \tfrac12 m|\mathbf v_0^Q|^2\right] &= -\frac{d}{dt}\left[mg\left(y_P + y_Q\right)\right] \quad &\text{(theorem of kinetic energy for each particle, added: sum of all powers; the bar powers are zero)} \\
> |\mathbf v_0^P|^2 &= \ell^2\dot\theta^2\,\mathbf j_1\cdot\mathbf j_1 = \ell^2\dot\theta^2 \quad &\text{(square of $\mathbf v_0^P$; $\mathbf j_1$ unit)} \\
> |\mathbf v_0^Q|^2 &= \ell^2\left[\dot\theta^2 + \dot\phi^2 + 2\dot\theta\dot\phi\cos\left(\theta - \phi\right)\right] \quad &\text{(square of $\mathbf v_0^Q$; $\mathbf j_1\cdot\mathbf j_2 = \cos(\theta - \phi)$)} \\
> E &= \tfrac12 m\ell^2\dot\theta^2 + \tfrac12 m|\mathbf v_0^Q|^2 - mg\ell\cos\theta - mg\ell\left(\cos\theta + \cos\phi\right) \quad &\text{(Barrow's rule: the bracket of kinetic plus potential energy is constant; $|\mathbf v_0^P|^2$, $y_P$, $y_Q$ substituted)}
> \end{aligned}$$
>
> $$\boxed{E = \tfrac12 m\ell^2\left[2\dot\theta^2 + \dot\phi^2 + 2\dot\theta\dot\phi\cos\left(\theta - \phi\right)\right] - mg\ell\left(2\cos\theta + \cos\phi\right) = \text{const}}$$
>
> **Units:** $[m\ell^2\dot\theta^2] = [mg\ell] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the bars only transfer energy between the particles: the bar $OP$ is perpendicular to the velocity of $P$, and the bar $PQ$ is perpendicular to the velocity of $Q$ relative to $P$. Only the conservative weights work.

#### (e) Can Q cross the axis Ox?

> [!derivation] Energy needed to bring Q to the height of O
> **Law:** the kinetic energy is never negative, so the potential energy cannot exceed the constant energy
> **Source:** Notes.pdf, Eq. 4.28; Notes.pdf, Eq. 4.31
>
> $$\begin{aligned}
> E_0 &= 0 - mg\ell\left(2\cos\tfrac{\pi}{4} + \cos\tfrac{\pi}{4}\right) = -\frac{3\sqrt2}{2}\,mg\ell = -2.121\,mg\ell \quad &\text{(at rest, $\theta = \phi = \pi/4$)} \\
> y_Q &= -\ell\left(\cos\theta + \cos\phi\right) = 0 \iff \cos\phi = -\cos\theta \quad &\text{($Q$ on the axis $Ox$)} \\
> V &= -mg\ell\left(2\cos\theta - \cos\theta\right) = -mg\ell\cos\theta \ge -mg\ell \quad &\text{(potential there; $\cos\theta \le 1$)} \\
> E_0 - V &\le -2.121\,mg\ell + mg\ell = -1.121\,mg\ell \lt 0 \quad &\text{(the kinetic energy would be negative)}
> \end{aligned}$$
>
> $$\boxed{E_0 = -\tfrac{3\sqrt2}{2}\,mg\ell \lt -mg\ell \le V\big|_{y_Q = 0}: \quad Q \ \text{never reaches, so never crosses, the axis } Ox}$$
>
> **Units:** $[mg\ell] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** whatever the configuration with $Q$ at the height of $O$, it needs at least the potential energy $-mg\ell$, more than the energy available; the motion stays below the axis.

#### (f) Small oscillations with the extra constraint

> [!derivation] Energy of the constrained system for small angles
> **Law:** the extra constraint is ideal and stationary (no work), so the energy of part (d) is still conserved; second-order expansion in the small angle; comparison with the energy of a harmonic oscillator
> **Source:** Notes.pdf, Eq. 5.6; [Lecture 6, Slide 7]; [Lecture 3, Slide 16]; Problems.pdf, p. 35
>
> With $\phi$ equal to $2\theta$ the system has one degree of freedom, $\theta$. The kinetic energy is already quadratic in the rate, so its coefficient is kept to zeroth order in $\theta$; the potential is expanded to second order with the Taylor series of the cosine.
>
> $$\begin{aligned}
> \dot\phi &= 2\dot\theta \quad &\text{(derivative of the extra constraint)} \\
> \cos\left(\theta - \phi\right) &= \cos\left(-\theta\right) = \cos\theta \quad &\text{(angle between the bars; cosine is even)} \\
> K &= \tfrac12 m\ell^2\left[2 + 4 + 4\cos\theta\right]\dot\theta^2 \simeq \tfrac12 m\ell^2\left(10\right)\dot\theta^2 = 5m\ell^2\dot\theta^2 \quad &\text{(kinetic energy of part (d); $\cos\theta \simeq 1$)} \\
> \cos\theta &\simeq 1 - \tfrac{\theta^2}{2} \quad &\text{(Taylor series to second order)} \\
> \cos 2\theta &\simeq 1 - \tfrac{\left(2\theta\right)^2}{2} = 1 - 2\theta^2 \quad &\text{(the same series with the argument $2\theta$)} \\
> V &= -mg\ell\left(2\cos\theta + \cos 2\theta\right) \simeq -mg\ell\left(2 - \theta^2 + 1 - 2\theta^2\right) = -3mg\ell + 3mg\ell\,\theta^2 \quad &\text{(potential of part (d))} \\
> E + 3mg\ell &\simeq 5m\ell^2\dot\theta^2 + 3mg\ell\,\theta^2 = \tfrac12\left(10m\ell^2\right)\left(\dot\theta^2 + \frac{3g}{5\ell}\,\theta^2\right) \quad &\text{(common factor $5m\ell^2$)} \\
> 10m\ell^2\dot\theta\ddot\theta + 6mg\ell\,\theta\dot\theta &= 0 \Rightarrow \ddot\theta + \frac{3g}{5\ell}\,\theta = 0 \quad &\text{(time derivative of the constant energy, chain rule; divided by $10m\ell^2\dot\theta$)}
> \end{aligned}$$
>
> $$\boxed{\omega_0 = \sqrt{\frac{3g}{5\ell}}}$$
>
> **Units:** $[g/\ell] = [\mathrm{T^{-2}}]$, so $[\omega_0] = [\mathrm{T^{-1}}]$
> **Meaning:** the energy has the form of the hint, with the mass replaced by $10m\ell^2$ and the coordinate by $\theta$; the linearised equation is the harmonic oscillator of Notes.pdf, Eq. 5.6. The frequency squared is 0.6 times that of a simple pendulum of length $\ell$: $Q$, which moves three times as far as $P$, adds more inertia than restoring weight.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Kinematics | $\mathbf r_0^P = \ell\,\mathbf i_1$, $\mathbf v_0^P = \ell\dot\theta\,\mathbf j_1$, $\mathbf a_0^P = \ell(\ddot\theta\,\mathbf j_1 - \dot\theta^2\,\mathbf i_1)$; $\mathbf r_0^Q = \ell(\mathbf i_1 + \mathbf i_2)$, $\mathbf v_0^Q = \ell(\dot\theta\,\mathbf j_1 + \dot\phi\,\mathbf j_2)$, $\mathbf a_0^Q = \ell(\ddot\theta\,\mathbf j_1 - \dot\theta^2\,\mathbf i_1 + \ddot\phi\,\mathbf j_2 - \dot\phi^2\,\mathbf i_2)$, with $\mathbf i_1 = \sin\theta\,\mathbf i - \cos\theta\,\mathbf j$, $\mathbf j_1 = \cos\theta\,\mathbf i + \sin\theta\,\mathbf j$ and the same with $\phi$ |
| (b) Forces | $P$: $-mg\,\mathbf j$, $-T_1\,\mathbf i_1$, $T_2\,\mathbf i_2$; $Q$: $-mg\,\mathbf j$, $-T_2\,\mathbf i_2$ |
| (c) Equations of motion | $2\ddot\theta + \ddot\phi\cos(\theta - \phi) + \dot\phi^2\sin(\theta - \phi) + (2g/\ell)\sin\theta = 0$; $\ddot\phi + \ddot\theta\cos(\theta - \phi) - \dot\theta^2\sin(\theta - \phi) + (g/\ell)\sin\phi = 0$ |
| (d) Conservation law | $\frac12 m\ell^2[2\dot\theta^2 + \dot\phi^2 + 2\dot\theta\dot\phi\cos(\theta - \phi)] - mg\ell(2\cos\theta + \cos\phi) = E$ |
| (e) Crossing $Ox$ | never: $E_0 = -\frac{3\sqrt2}{2}mg\ell$ is below the least potential $-mg\ell$ with $Q$ on the axis |
| (f) Constrained small oscillations | $\omega_0 = \sqrt{3g/(5\ell)}$ |

**Check against the official key:** Problems.pdf, p. 76 lists item 50 with no answer, so there is no key to compare with. Independent checks: the energy of part (d) was obtained from the powers of the forces, and its time derivative vanishes along the equations of part (c) (box below); the static forces of the bars are the expected ones; and the frequency of part (f) belongs to a family of constraints whose limits are checked below.

> [!derivation] The energy is a first integral of the equations of motion
> **Law:** time derivative of the energy of part (d) (product and chain rules), compared with the equations of part (c) multiplied by the rates
> **Source:** Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; Notes.pdf, Eq. 4.4
>
> Write $\mathcal E_1$ and $\mathcal E_2$ for the left-hand sides of the first and second equations of the box of part (c); both vanish along every motion.
>
> $$\begin{aligned}
> \frac{d}{dt}\cos\left(\theta - \phi\right) &= -\sin\left(\theta - \phi\right)\left(\dot\theta - \dot\phi\right) \quad &\text{(chain rule)} \\
> \dot E &= m\ell^2\left[2\dot\theta\ddot\theta + \dot\phi\ddot\phi + \ddot\theta\dot\phi\cos\left(\theta - \phi\right) + \dot\theta\ddot\phi\cos\left(\theta - \phi\right) - \dot\theta\dot\phi\left(\dot\theta - \dot\phi\right)\sin\left(\theta - \phi\right)\right] + mg\ell\left(2\dot\theta\sin\theta + \dot\phi\sin\phi\right) \quad &\text{(product and chain rules on each term of $E$)} \\
> m\ell^2\dot\theta\,\mathcal E_1 &= m\ell^2\left[2\dot\theta\ddot\theta + \dot\theta\ddot\phi\cos\left(\theta - \phi\right) + \dot\theta\dot\phi^2\sin\left(\theta - \phi\right)\right] + 2mg\ell\,\dot\theta\sin\theta \quad &\text{(first equation of part (c) times $m\ell^2\dot\theta$)} \\
> m\ell^2\dot\phi\,\mathcal E_2 &= m\ell^2\left[\dot\phi\ddot\phi + \dot\phi\ddot\theta\cos\left(\theta - \phi\right) - \dot\theta^2\dot\phi\sin\left(\theta - \phi\right)\right] + mg\ell\,\dot\phi\sin\phi \quad &\text{(second equation of part (c) times $m\ell^2\dot\phi$)} \\
> \dot E &= m\ell^2\dot\theta\,\mathcal E_1 + m\ell^2\dot\phi\,\mathcal E_2 \quad &\text{(term by term, with $-\dot\theta\dot\phi\left(\dot\theta - \dot\phi\right) = \dot\theta\dot\phi^2 - \dot\theta^2\dot\phi$)} \\
> &= 0 \quad &\text{($\mathcal E_1 = \mathcal E_2 = 0$ along the motion)}
> \end{aligned}$$
>
> $$\boxed{\dot E = m\ell^2\left(\dot\theta\,\mathcal E_1 + \dot\phi\,\mathcal E_2\right) = 0}$$
>
> **Units:** $[m\ell^2\dot\theta\ddot\theta] = [mg\ell\dot\theta] = [\mathrm{M\,L^2\,T^{-3}}]$, a power
> **Meaning:** the energy of part (d), found from the powers of the forces, is also a first integral of the equations of part (c), found by projections: the two routes agree, which checks the signs and coefficients of both.

> [!derivation] Limiting cases: a family of imposed constraints
> **Law:** the energy method of part (f) with the constraint that $\phi$ equals $\lambda\theta$, for a constant $\lambda$
> **Source:** Notes.pdf, Eq. 5.6; Notes.pdf, Sec. 4.7
>
> $$\begin{aligned}
> K &\simeq \tfrac12 m\ell^2\left(2 + \lambda^2 + 2\lambda\right)\dot\theta^2 \quad &\text{(kinetic energy of part (d), $\dot\phi = \lambda\dot\theta$, $\cos(\theta - \phi) \simeq 1$)} \\
> V &\simeq -3mg\ell + \tfrac12 mg\ell\left(2 + \lambda^2\right)\theta^2 \quad &\text{(Taylor series of $\cos\theta$ and $\cos\lambda\theta$)} \\
> \omega_0^2 &= \frac{g}{\ell}\,\frac{2 + \lambda^2}{2 + 2\lambda + \lambda^2} \quad &\text{(ratio of the two coefficients)} \\
> \lambda = 0:\ \omega_0^2 &= \frac{g}{\ell}\,\frac{2}{2} = \frac{g}{\ell} \quad &\text{(lower bar held vertical)} \\
> \lambda = 2:\ \omega_0^2 &= \frac{g}{\ell}\,\frac{2 + 4}{2 + 4 + 4} = \frac{3g}{5\ell} \quad &\text{(the constraint of the statement)}
> \end{aligned}$$
>
> $$\boxed{\lambda = 0:\ \omega_0 = \sqrt{g/\ell}\ \text{(simple pendulum)}; \qquad \lambda = 2:\ \omega_0 = \sqrt{3g/(5\ell)}\ \text{(part (f))}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$
> **Meaning:** with the lower bar kept vertical both particles move with $P$ and swing together as one simple pendulum of length $\ell$, the frequency of Notes.pdf, Sec. 4.7; the general formula reproduces the result of part (f) for the constraint of the statement.

> [!example] Interactive simulator
> sim: {"archetype": "oscillator-phase", "title": "Double pendulum with the constraint φ = 2θ: small oscillations (Problem 50)", "intro": "Sample values ℓ = 1 m, g = 9.81 m/s² (the statement gives none). The archetype draws no bars: the mass is the coordinate θ of part (f), in radians, and the lower bar follows with φ = 2θ. The default is a sample release from rest at θ = 0.1 rad, at t = 0; the oscillation has the frequency ω0 of the energy of the hint, and the damping ratio must stay at zero. The readouts give the frequency, its comparison with the simple pendulum through the family of constraints φ = λθ of the limiting cases, the height of Q at the drawn θ, and the energies of part (e).", "params": {"mode": "free", "wn": 2.426108, "zeta": 0, "x0": 0.1, "v0": 0, "tmax": 10, "extent": 0.15, "ell": 1.0, "g": 9.81}, "defaults": {"t": 0, "zeta": 0}, "readouts": [{"label": "(f) ω0 = √(3g/(5ℓ))", "expr": "sqrt(3*g/(5*ell))", "unit": "rad/s", "digits": 4}, {"label": "Simple pendulum √(g/ℓ), for comparison", "expr": "sqrt(g/ell)", "unit": "rad/s", "digits": 4}, {"label": "ω0²/(g/ℓ) = (2 + λ²)/(2 + 2λ + λ²), λ = 2", "expr": "(2 + 2^2)/(2 + 2*2 + 2^2)", "unit": "", "digits": 3}, {"label": "Period 2π/ω0", "expr": "2*pi/sqrt(3*g/(5*ell))", "unit": "s", "digits": 3}, {"label": "Angle θ of the upper bar (φ = 2θ)", "expr": "deg(x)", "unit": "deg", "digits": 3}, {"label": "Height of Q, y_Q = −ℓ(cos θ + cos 2θ)", "expr": "-ell*(cos(x) + cos(2*x))", "unit": "m", "digits": 5}, {"label": "(e) Initial energy E0/(mgℓ) = −3√2/2", "expr": "-3*sqrt(2)/2", "unit": "", "digits": 4}, {"label": "(e) Least potential with Q on Ox, over mgℓ", "expr": "-1", "unit": "", "digits": 1}]}

