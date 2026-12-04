---
type: problem
subject: Engineering Mechanics
unit: 4
id: prob-43
title: "Problem 43: Two Connected Particles, Plane with Hole"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 43: Two Connected Particles, Plane with Hole"
heading_solution: "Problem 43: Two Connected Particles, Plane with Hole"
tags: [engineering-mechanics, problem, topic-4]
---
# Problem 43: Two Connected Particles, Plane with Hole

## Statement

We consider a smooth horizontal plane wih [sic] a small hole in it. One of the ends of a massless cord of length $2a$ is passed through the hole and then, two point particles, $P_1$ and $P_2$, each with the same mass $m$, are attached to the ends of the cord. Therefore, $P_1$ is constrained to move on the plane and $P_2$ moves along a vertical line below the hole.

Initially, half of the cord lies under the plane and half of the cord is on the plane. At that instant, $P_1$ is pushed with a speed $v_0$ perpendicular to the cord, counterclockwise as seen from above. Assume that the cord is always in tension.

![[attachments/EM/T4-P43-figure.png]]
*Figure: Smooth horizontal plane with a small hole, particle P1 on the plane at distance r from the hole and particle P2 hanging below it, both of mass m Source: Problems.pdf, p. 30.*

* **(a)** What is the value of $v_0$ if $P_1$ describes a circumference?
* **(b)** In that case, what is the value of the tension in the cord?
* **(c)** If $v_0 = \sqrt{8ag/3}$, reduce the problem to integrals (i.e., quadratures).
* **(d)** Show that for this value of $v_0$, $P_1$ oscillates between $r = a$ and $r = 2a$.
* **(e)** Apply Newton's law to $P_2$ and show that the tension of the cord is $T = mg\left(\dfrac{1}{2} + \dfrac{4a^3}{3r^3}\right)$.
* **(f)** Write down the new equations of motion if the plane on which $P_1$ moves is rough, with a friction coefficient $\mu$.

*Hint: the roots of the polynomial $-3x^3 + 7x^2 - 4$ are $x_1 = 1$, $x_2 = 2$ and $x_3 = -2/3$.*

---


## Solution

### Reference Frames, Bases and Coordinates

Two point particles $P_1$ and $P_2$ of mass $m$ are tied to the ends of a massless cord of length $2a$ that passes through a small hole $O$ of a smooth horizontal plane: $P_1$ moves on the plane and $P_2$ hangs on the vertical line below the hole (Problems.pdf, p. 30; in-class problem of Session 8). At the start half of the cord is on the plane and $P_1$ is pushed with the speed $v_0$ perpendicular to the cord, counterclockwise seen from above; the cord is always tense. The statement asks for the speed and the tension of a circular motion, the reduction to quadratures and the band of radii for the speed $\sqrt{8ag/3}$, the tension from Newton's law for $P_2$, and the equations of motion on a rough plane. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the hole (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ and $\mathbf j$ horizontal on the plane, $\mathbf i$ along the initial position of $P_1$; $\mathbf k$ vertical **upward**, so that seen from above it points towards the observer and counterclockwise is the positive sense about $\mathbf k$ |
| Polar basis | $\mathcal B_1 = \{\mathbf e_r, \mathbf e_\theta, \mathbf k\}$, $\mathcal B_0$ turned by $\theta$ about $\mathbf k$; $\mathbf e_r$ horizontal, from $O$ towards $P_1$ (Notes.pdf, Eq. 2.24) |
| Coordinates | $r$, the distance $OP_1$ (the length of cord on the plane); $\theta$, the polar angle of $P_1$ from $\mathbf i$, counterclockwise seen from above |
| Hypotheses | smooth plane in parts (a) to (e) (rough with the coefficient $\mu$ in part (f)); small smooth hole, so the cord slides through it without friction; massless, inextensible cord, always tense (statement); $P_2$ stays below the hole, so the hanging length is not negative |
| Constraints | $P_1$ on the plane, $z_1 = 0$ (1 equation, holonomic, stationary, smooth); $P_2$ on the vertical through $O$, $x_2 = y_2 = 0$ (2 equations, holonomic, stationary, smooth); cord, $\lvert OP_1\rvert + \lvert OP_2\rvert = 2a$ (1 equation joining the particles, holonomic, stationary, **unilateral**) ([Lecture 3, Slide 17]; [Lecture 3, Slide 21]) |
| Degrees of freedom | 6 coordinates of two particles minus 4 constraint equations: 2, the functions $r(t)$ and $\theta(t)$ ([Lecture 3, Slide 4]) |
| Data | $m$ [kg], $a$ [m], $g$ [m s$^{-2}$], $v_0$ [m s$^{-1}$] (unknown in (a), $\sqrt{8ag/3}$ in (c) to (e)), $\mu$ [1] in (f) |
| Initial state | $r(0) = a$ (half of the cord on the plane), $\theta(0) = 0$, initial velocity of $P_1$ of magnitude $v_0$ perpendicular to the cord, counterclockwise seen from above |
| Applied forces | weights $-mg\,\mathbf k$ on each particle; in (f), the friction of the plane on $P_1$ |
| Constraint forces | on $P_1$: normal reaction of the plane along $\mathbf k$ and tension towards the hole; on $P_2$: tension upwards and reaction of the vertical guide, normal to it; the same tension $T$ at both ends (massless cord, smooth hole, [Lecture 3, Slide 17]) |

![[attachments/EM-SOL/p43-elevation.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p43-rotation-k.svg]]

> [!derivation] Polar basis of P1: rotation about k
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24
>
> View from above along $\mathbf k$, which points out of the paper (⊙, upward towards the observer) with $\mathbf i$ to the right and $\mathbf j$ up the page: a positive rotation about $\mathbf k$ is counterclockwise, the sense of the push. $\mathbf e_r$ is $\mathbf i$ turned by $\theta$: hypotenuse 1, adjacent leg $\cos\theta$ along $\mathbf i$, opposite leg $\sin\theta$ along $\mathbf j$. $\mathbf e_\theta$ is $\mathbf j$ turned by $\theta$: adjacent leg $\cos\theta$ along $\mathbf j$, opposite leg $\sin\theta$ along minus $\mathbf i$ (the vector $\mathbf j$ turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf e_r &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{(right triangle of $\mathbf e_r$)} \\
> \mathbf e_\theta &= -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(right triangle of $\mathbf e_\theta$: opposite leg on $-\mathbf i$)} \\
> \mathbf e_r\times\mathbf e_\theta &= \cos^2\theta\,\mathbf i\times\mathbf j - \sin^2\theta\,\mathbf j\times\mathbf i \quad &\text{(distributive law; $\mathbf i\times\mathbf i = \mathbf j\times\mathbf j = \mathbf 0$)} \\
> &= \left(\cos^2\theta + \sin^2\theta\right)\mathbf k = \mathbf k \quad &\text{(right-handed; $\mathbf i\times\mathbf j = \mathbf k$, $\mathbf j\times\mathbf i = -\mathbf k$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{12} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(row 1 times row 2; row 3 is the unit row of $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** $\mathbf e_r$ points along the cord on the plane, from the hole to $P_1$, and $\mathbf e_\theta$ is the horizontal direction of the push at the initial instant.

> [!derivation] Position vectors and the length of cord on each side
> **Law:** position vectors with the constraints substituted; inextensible cord
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.28; [Lecture 3, Slide 17]
>
> The cord runs straight on the plane from $P_1$ to the hole, with the length $r$, and then straight down to $P_2$; the hanging length is the rest of the cord.
>
> $$\begin{aligned}
> \mathbf r_0^{P_1} &= r\,\mathbf e_r \quad &\text{(cylindrical position, Eq. 2.28, with $z_1 = 0$)} \\
> \lvert OP_2\rvert &= 2a - r \quad &\text{(inextensible cord of length $2a$)} \\
> \mathbf r_0^{P_2} &= -\left(2a - r\right)\mathbf k \quad &\text{(on the vertical through $O$, below the hole)} \\
> &= \left(r - 2a\right)\mathbf k \quad &\text{(sign distributed)} \\
> 2a - r &\ge 0 \quad &\text{($P_2$ cannot rise above the hole)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^{P_1} = r\,\mathbf e_r, \qquad \mathbf r_0^{P_2} = \left(r - 2a\right)\mathbf k, \qquad 0 \lt r \le 2a}$$
>
> **Units:** $[r] = [a] = [\mathrm{L}]$
> **Meaning:** both particles are described by the two coordinates; when $P_1$ moves away from the hole, $P_2$ rises by the same amount. At the start, with $r$ equal to $a$, the hanging length is also $a$: half of the cord on each side.

![[attachments/EM-SOL/p43-top.svg]]

### Kinematics

> [!derivation] Derivatives of the polar unit vectors
> **Law:** derivative of a unit vector turning about a fixed axis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \dot\theta\,\mathbf k \quad &\text{($\mathcal B_1$ turns about the fixed $\mathbf k$ with the angle $\theta$)} \\
> \mathbf k\times\mathbf e_r &= \cos\theta\,\mathbf j - \sin\theta\,\mathbf i = \mathbf e_\theta \quad &\text{($\mathbf k\times\mathbf i = \mathbf j$, $\mathbf k\times\mathbf j = -\mathbf i$)} \\
> \mathbf k\times\mathbf e_\theta &= -\sin\theta\,\mathbf j - \cos\theta\,\mathbf i = -\mathbf e_r \quad &\text{(same products)} \\
> \dot{\mathbf e}_r &= \boldsymbol\omega_{10}\times\mathbf e_r = \dot\theta\,\mathbf e_\theta \quad &\text{(Eq. 1.62)} \\
> \dot{\mathbf e}_\theta &= \boldsymbol\omega_{10}\times\mathbf e_\theta = -\dot\theta\,\mathbf e_r \quad &\text{(Eq. 1.62)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_r = \dot\theta\,\mathbf e_\theta, \qquad \dot{\mathbf e}_\theta = -\dot\theta\,\mathbf e_r}$$
>
> **Units:** $[\dot\theta] = [\mathrm{T^{-1}}]$
> **Meaning:** the polar basis follows $P_1$ round the hole; $\mathbf k$ is fixed.

> [!derivation] Velocity and acceleration of both particles
> **Law:** time derivatives of the position vectors in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Sec. 7.4
>
> $$\begin{aligned}
> \mathbf v_0^{P_1} &= \dot r\,\mathbf e_r + r\,\dot{\mathbf e}_r \quad &\text{(Eq. 2.3; product rule)} \\
> &= \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta \quad &\text{($\dot{\mathbf e}_r = \dot\theta\,\mathbf e_\theta$)} \\
> \mathbf a_0^{P_1} &= \ddot r\,\mathbf e_r + \dot r\,\dot{\mathbf e}_r + \dot r\dot\theta\,\mathbf e_\theta + r\ddot\theta\,\mathbf e_\theta + r\dot\theta\,\dot{\mathbf e}_\theta \quad &\text{(Eq. 2.4; product rule on each term)} \\
> &= \ddot r\,\mathbf e_r + \dot r\dot\theta\,\mathbf e_\theta + \dot r\dot\theta\,\mathbf e_\theta + r\ddot\theta\,\mathbf e_\theta - r\dot\theta^2\,\mathbf e_r \quad &\text{(derivatives of the unit vectors substituted)} \\
> &= \left(\ddot r - r\dot\theta^2\right)\mathbf e_r + \left(r\ddot\theta + 2\dot r\dot\theta\right)\mathbf e_\theta \quad &\text{(grouped)} \\
> \mathbf v_0^{P_2} &= \frac{d}{dt}\left[\left(r - 2a\right)\mathbf k\right] = \dot r\,\mathbf k \quad &\text{($a$ constant, $\mathbf k$ fixed)} \\
> \mathbf a_0^{P_2} &= \ddot r\,\mathbf k \quad &\text{(derivative again)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \mathbf v_0^{P_1} = \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta, \quad \mathbf a_0^{P_1} = \left(\ddot r - r\dot\theta^2\right)\mathbf e_r + \left(r\ddot\theta + 2\dot r\dot\theta\right)\mathbf e_\theta \cr \mathbf v_0^{P_2} = \dot r\,\mathbf k, \quad \mathbf a_0^{P_2} = \ddot r\,\mathbf k \end{array}}$$
>
> **Units:** $[\dot r] = [r\dot\theta] = [\mathrm{L\,T^{-1}}]$; $[\ddot r] = [r\dot\theta^2] = [\dot r\dot\theta] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** $P_2$ moves only vertically, with the radial rate of $P_1$: the cord transmits the radial motion through the hole.

> [!derivation] Initial state
> **Law:** initial velocity of P1 decomposed in the polar basis
> **Source:** Notes.pdf, Sec. 7.7; Problems.pdf, p. 30
>
> The push is perpendicular to the cord, which lies along $\mathbf e_r$, and counterclockwise seen from above, the sense of positive $\theta$: the initial velocity is $v_0\,\mathbf e_\theta$.
>
> $$\begin{aligned}
> \mathbf v_0^{P_1}(0) &= \dot r(0)\,\mathbf e_r + a\,\dot\theta(0)\,\mathbf e_\theta \quad &\text{(velocity at $t = 0$, with $r(0) = a$)} \\
> &= v_0\,\mathbf e_\theta \quad &\text{(push perpendicular to the cord, counterclockwise)} \\
> \dot r(0) &= 0, \quad \dot\theta(0) = \frac{v_0}{a} \quad &\text{(components along $\mathbf e_r$ and $\mathbf e_\theta$ compared)} \\
> \mathbf v_0^{P_2}(0) &= \dot r(0)\,\mathbf k = \mathbf 0 \quad &\text{($P_2$ starts at rest)}
> \end{aligned}$$
>
> $$\boxed{r(0) = a, \quad \dot r(0) = 0, \quad \theta(0) = 0, \quad \dot\theta(0) = \frac{v_0}{a}}$$
>
> **Units:** $[v_0/a] = [\mathrm{T^{-1}}]$
> **Meaning:** $P_1$ starts moving round the hole without approaching or leaving it, and $P_2$ starts at rest at the depth $a$.

### Forces and Equations of Motion

The free-body diagrams show on $P_1$ its weight, the normal reaction of the plane and the tension towards the hole (and, in part (f), the friction opposite to the velocity); on $P_2$ its weight, the tension upwards and the reaction of the vertical guide. $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p43-fbd.svg]]

> [!derivation] Forces on both particles (smooth plane)
> **Law:** weight; tension of a massless cord through a small smooth hole; reactions in the normal subspaces
> **Source:** Notes.pdf, Sec. 6.4; Notes.pdf, Sec. 7.5; [Lecture 3, Slide 13]; [Lecture 3, Slide 17]
>
> $$\begin{aligned}
> -\frac{\mathbf r_0^{P_1}}{r} &= -\mathbf e_r \quad &\text{(unit vector from $P_1$ towards the hole, along the cord)} \\
> \mathbf F^{P_1} &= -mg\,\mathbf k + N_1\,\mathbf k - T\,\mathbf e_r \quad &\text{(weight, normal reaction of the smooth plane, tension $T \ge 0$)} \\
> \mathbf F^{P_2} &= -mg\,\mathbf k + T\,\mathbf k + R_x\,\mathbf i + R_y\,\mathbf j \quad &\text{(weight, tension towards the hole, guide reaction normal to the vertical)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F^{P_1} = -T\,\mathbf e_r + \left(N_1 - mg\right)\mathbf k, \qquad \mathbf F^{P_2} = \left(T - mg\right)\mathbf k + R_x\,\mathbf i + R_y\,\mathbf j}$$
>
> **Units:** every force $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** four unknown reactions, $T$, $N_1$, $R_x$, $R_y$; no force on $P_1$ has a component along $\mathbf e_\theta$, and the tension on $P_1$ passes through the hole.

> [!derivation] Newton's second law for each particle
> **Law:** Newton's second law in an inertial frame, projected on the polar basis (P1) and on the fixed basis (P2)
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 7.6; [Lecture 3, Slide 14]
>
> $$\begin{aligned}
> P_1,\ \mathbf e_r:\ m\left(\ddot r - r\dot\theta^2\right) &= -T \quad &\text{(dot product with $\mathbf e_r$)} \\
> P_1,\ \mathbf e_\theta:\ m\left(r\ddot\theta + 2\dot r\dot\theta\right) &= 0 \quad &\text{(no force along $\mathbf e_\theta$)} \\
> P_1,\ \mathbf k:\ 0 &= N_1 - mg \quad &\text{($P_1$ stays on the plane: no vertical acceleration)} \\
> P_2,\ \mathbf k:\ m\ddot r &= T - mg \quad &\text{(along the vertical)} \\
> P_2,\ \mathbf i,\ \mathbf j:\ 0 &= R_x, \quad 0 = R_y \quad &\text{($\mathbf a_0^{P_2}$ has no horizontal part)}
> \end{aligned}$$
>
> $$\boxed{N_1 = mg, \qquad R_x = R_y = 0, \qquad T = m\left(g + \ddot r\right)}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** six scalar equations for the six unknowns $r$, $\theta$, $T$, $N_1$, $R_x$, $R_y$. The plane carries the weight of $P_1$ (the cord is horizontal on it), the guide exerts no force, and the tension is the weight of $P_2$ corrected by its vertical acceleration.

> [!derivation] Equations of motion free of the tension
> **Law:** elimination of the tension between the equations of P1 and P2
> **Source:** Notes.pdf, Sec. 7.6
>
> $$\begin{aligned}
> m\left(\ddot r - r\dot\theta^2\right) + m\ddot r &= -T + T - mg \quad &\text{(equation of $P_1$ along $\mathbf e_r$ plus equation of $P_2$)} \\
> 2\ddot r - r\dot\theta^2 + g &= 0 \quad &\text{(divided by $m$; all terms on the left)}
> \end{aligned}$$
>
> $$\boxed{2\ddot r - r\dot\theta^2 + g = 0, \qquad r\ddot\theta + 2\dot r\dot\theta = 0}$$
>
> **Units:** $[\ddot r] = [r\dot\theta^2] = [g] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** two equations for $r$ and $\theta$ only. The factor 2 is the inertia of both particles, which move with the same radial rate; the only driving terms are the centrifugal term of $P_1$ and the weight of $P_2$.

> [!derivation] Two first integrals: angular momentum and energy
> **Law:** exact derivatives (product and chain rules); Barrow's rule
> **Source:** Notes.pdf, Eq. 4.58; Notes.pdf, Eq. 4.31; Notes.pdf, Eq. 8.7; [Lecture 3, Slide 17]; [Lecture 4, Slide 7]
>
> $$\begin{aligned}
> \frac{d}{dt}\left(r^2\dot\theta\right) &= 2r\dot r\dot\theta + r^2\ddot\theta \quad &\text{(product rule; chain rule on $r^2$)} \\
> &= r\left(r\ddot\theta + 2\dot r\dot\theta\right) \quad &\text{(common factor $r$)} \\
> &= 0 \quad &\text{(transverse equation)} \\
> r^2\dot\theta &= r(0)^2\,\dot\theta(0) \quad &\text{(Barrow's rule between $0$ and $t$)} \\
> &= a^2\,\frac{v_0}{a} = a\,v_0 \equiv h \quad &\text{(initial state)} \\
> 2\ddot r - \frac{h^2}{r^3} + g &= 0 \quad &\text{(radial equation; $r\dot\theta^2 = h^2/r^3$)} \\
> 2\dot r\ddot r - \frac{h^2}{r^3}\,\dot r + g\,\dot r &= 0 \quad &\text{(times $\dot r$)} \\
> \frac{d}{dt}\left(\dot r^2\right) &= 2\dot r\ddot r \quad &\text{(chain rule)} \\
> \frac{d}{dt}\left(\frac{h^2}{2r^2}\right) &= -\frac{h^2}{r^3}\,\dot r \quad &\text{(chain rule; $h$ constant)} \\
> \frac{d}{dt}\left(g\,r\right) &= g\,\dot r \quad &\text{($g$ constant)} \\
> \frac{d}{dt}\left[\dot r^2 + \frac{h^2}{2r^2} + g\,r\right] &= 0 \quad &\text{(the previous equation is this sum of derivatives)} \\
> \left[\dot r^2 + \frac{h^2}{2r^2} + g\,r\right]_0^t &= 0 \quad &\text{(Barrow's rule)} \\
> m\dot r^2 + \frac{m h^2}{2r^2} + mg\left(r - 2a\right) &= E = \text{const} \quad &\text{(times $m$, minus the constant $2mga$)} \\
> \tfrac12 m\,\mathbf v_0^{P_1}\cdot\mathbf v_0^{P_1} + \tfrac12 m\,\mathbf v_0^{P_2}\cdot\mathbf v_0^{P_2} + mg\,z_2 &= E \quad &\text{(the same: $\dot r^2 + h^2/r^2$, $\dot r^2$ and $z_2 = r - 2a$)}
> \end{aligned}$$
>
> $$\boxed{r^2\dot\theta = h = a\,v_0, \qquad E = m\dot r^2 + \frac{m h^2}{2r^2} + mg\left(r - 2a\right) = \text{const}}$$
>
> **Units:** $[h] = [\mathrm{L^2\,T^{-1}}]$; every term of $E$ $[\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the first is the angular momentum of $P_1$ about the vertical through the hole per unit mass, constant because the tension passes through the hole; the second is the mechanical energy of the pair: the tension does the power $-T\dot r$ on $P_1$ and $+T\dot r$ on $P_2$, which cancel, and the smooth stationary constraints do no work.

### Answers and Checks

#### (a) and (b) Circular motion

> [!derivation] Speed and tension for a circular motion of P1
> **Law:** equations of motion with a constant radius
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 7.7
>
> A circumference of $P_1$ about the hole has a constant radius, equal to its initial value $a$.
>
> $$\begin{aligned}
> r &\equiv a, \quad \dot r = \ddot r = 0 \quad &\text{(constant radius)} \\
> m\cdot 0 &= T - mg \quad &\text{(equation of $P_2$)} \\
> T &= mg \quad &\text{(solved)} \\
> \dot\theta &= \frac{h}{a^2} \quad &\text{(areal integral with $r = a$)} \\
> &= \frac{v_0}{a} \quad &\text{($h = a v_0$)} \\
> m\left(0 - a\dot\theta^2\right) &= -T \quad &\text{(equation of $P_1$ along $\mathbf e_r$)} \\
> T &= m a\dot\theta^2 \quad &\text{(solved)} \\
> &= \frac{m v_0^2}{a} \quad &\text{($\dot\theta = v_0/a$)} \\
> \frac{m v_0^2}{a} &= mg \quad &\text{(the two values of $T$)} \\
> v_0 &= \sqrt{a g} \quad &\text{(positive root)}
> \end{aligned}$$
>
> $$\boxed{\text{(a)}\ v_0 = \sqrt{a g}, \qquad \text{(b)}\ T = mg}$$
>
> **Units:** $[\sqrt{ag}] = [\mathrm{L\,T^{-1}}]$; $[mg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** $P_2$ hangs at rest, so the cord carries its weight; that weight is exactly the centripetal force that keeps $P_1$ on the circle of radius $a$.

#### (c) Reduction to quadratures for the speed of the statement

> [!derivation] First integrals evaluated with the initial state
> **Law:** the first integrals with the initial data; energy integral solved for the radial rate
> **Source:** Notes.pdf, Eq. 4.27; Problems.pdf, p. 30
>
> $$\begin{aligned}
> v_0^2 &= \frac{8ag}{3} \quad &\text{(statement)} \\
> h^2 &= a^2v_0^2 = \frac{8a^3g}{3} \quad &\text{($h = a v_0$)} \\
> \frac{E}{m} &= \dot r(0)^2 + \frac{h^2}{2a^2} + g\left(a - 2a\right) \quad &\text{(energy at $t = 0$)} \\
> &= 0 + \frac{4ag}{3} - g a \quad &\text{($\dot r(0) = 0$; $h^2/(2a^2) = 4ag/3$)} \\
> &= \frac{g a}{3} \quad &\text{(added)} \\
> \dot r^2 &= \frac{E}{m} - \frac{h^2}{2r^2} - g\left(r - 2a\right) \quad &\text{(energy integral solved for $\dot r^2$)} \\
> &= \frac{g a}{3} - \frac{4a^3g}{3r^2} - g r + 2g a \quad &\text{(values substituted)} \\
> &= \frac{7g a}{3} - g r - \frac{4a^3g}{3r^2} \quad &\text{(constant terms added)} \\
> &= \frac{g\left(7a r^2 - 3r^3 - 4a^3\right)}{3r^2} \quad &\text{(common denominator $3r^2$)}
> \end{aligned}$$
>
> $$\boxed{h^2 = \frac{8a^3g}{3}, \qquad \dot r^2 = \frac{g\,P(r)}{3r^2}, \qquad P(r) = -3r^3 + 7a r^2 - 4a^3}$$
>
> **Units:** $[g\,P/r^2] = [\mathrm{L\,T^{-2}}][\mathrm{L^3}][\mathrm{L^{-2}}] = [\mathrm{L^2\,T^{-2}}] = [\dot r^2]$
> **Meaning:** the radial motion obeys a one-dimensional energy equation: the radial rate is known from the radius alone.

> [!derivation] Quadrature for the time
> **Law:** separation of variables in the energy integral; Barrow's rule
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.44
>
> The sign of the radial rate is fixed by the radial acceleration at the start, where the rate is zero.
>
> $$\begin{aligned}
> \ddot r(0) &= \tfrac12\left(-g + \frac{h^2}{a^3}\right) \quad &\text{(equation of motion free of $T$ with $r\dot\theta^2 = h^2/r^3$, at $r = a$)} \\
> &= \tfrac12\left(-g + \frac{8g}{3}\right) \quad &\text{($h^2 = 8a^3g/3$)} \\
> &= \frac{5g}{6} \gt 0 \quad &\text{(added: $r$ starts to grow)} \\
> \frac{dr}{dt} &= +\sqrt{\frac{g}{3}}\,\frac{\sqrt{P(r)}}{r} \quad &\text{(positive root while $r$ grows)} \\
> \frac{r\,dr}{\sqrt{P(r)}} &= \sqrt{\frac{g}{3}}\,dt \quad &\text{(separation of variables)} \\
> \int_a^r\frac{r'\,dr'}{\sqrt{P(r')}} &= \sqrt{\frac{g}{3}}\int_0^t dt' \quad &\text{(integrated from the initial state)} \\
> &= \sqrt{\frac{g}{3}}\;t \quad &\text{(Barrow's rule on the right side)}
> \end{aligned}$$
>
> $$\boxed{t = \sqrt{\frac{3}{g}}\int_a^r\frac{r'\,dr'}{\sqrt{P(r')}} \ \ (r \text{ growing}), \qquad t = \frac{\tau_r}{2} + \sqrt{\frac{3}{g}}\int_r^{2a}\frac{r'\,dr'}{\sqrt{P(r')}} \ \ (r \text{ decreasing from } 2a)}$$
>
> **Units:** $[\sqrt{3/g}\;r\,dr/\sqrt{P}] = [\mathrm{T\,L^{-1/2}}][\mathrm{L^2}][\mathrm{L^{-3/2}}] = [\mathrm{T}]$
> **Meaning:** the integrand is improper at the turning radii, where $P$ has simple roots (next part), but it is integrable; after the outer turning point the root changes sign and the motion repeats with the radial period $\tau_r$, twice the time from $a$ to $2a$.

> [!derivation] Quadrature for the angle
> **Law:** areal integral with the time element of the previous box; Barrow's rule
> **Source:** Notes.pdf, Eq. 8.7
>
> $$\begin{aligned}
> d\theta &= \frac{h}{r^2}\,dt \quad &\text{(areal integral, $\dot\theta = h/r^2$)} \\
> &= \frac{h}{r^2}\,\sqrt{\frac{3}{g}}\,\frac{r\,dr}{\sqrt{P(r)}} \quad &\text{($dt$ of the previous box)} \\
> &= h\sqrt{\frac{3}{g}}\,\frac{dr}{r\sqrt{P(r)}} \quad &\text{(one power of $r$ cancelled)} \\
> h\sqrt{\frac{3}{g}} &= \sqrt{\frac{8a^3g}{3}\cdot\frac{3}{g}} \quad &\text{(product of the square roots)} \\
> &= \sqrt{8a^3} = 2\sqrt2\,a^{3/2} \quad &\text{($g$ and 3 cancel)} \\
> \theta - 0 &= 2\sqrt2\,a^{3/2}\int_a^r\frac{dr'}{r'\sqrt{P(r')}} \quad &\text{(Barrow's rule from $\theta(0) = 0$)}
> \end{aligned}$$
>
> $$\boxed{\theta(r) = 2\sqrt2\,a^{3/2}\int_a^r\frac{dr'}{r'\sqrt{P(r')}} \ \ (r \text{ growing}), \qquad \theta(t) = \int_0^t\frac{h}{r(t')^2}\,dt' \ \ (\text{all } t)}$$
>
> **Units:** $[a^{3/2}\,dr/(r\sqrt P)] = [\mathrm{L^{3/2}}][\mathrm{L}][\mathrm{L^{-1}}][\mathrm{L^{-3/2}}] = [1]$
> **Meaning:** the angle grows monotonically, since the angular rate is always positive; together with the quadrature for the time it gives the orbit of $P_1$ and, through the cord, the height of $P_2$.

#### (d) Oscillation between a and 2a

![[attachments/EM-SOL/p43-band.svg]]

> [!derivation] Band of radii and turning points
> **Law:** the square of the radial rate cannot be negative; radial acceleration at the turning points
> **Source:** Notes.pdf, Eq. 4.28; Problems.pdf, p. 30
>
> With $x = r/a$ the polynomial is factored with the roots of the hint.
>
> $$\begin{aligned}
> P(r) &= a^3\left(-3x^3 + 7x^2 - 4\right) \quad &\text{($r = a x$; $a^3$ factored out)} \\
> \left(x - 1\right)\left(x - 2\right) &= x^2 - 3x + 2 \quad &\text{(product)} \\
> \left(x^2 - 3x + 2\right)\left(3x + 2\right) &= 3x^3 - 7x^2 + 4 \quad &\text{(product)} \\
> -3x^3 + 7x^2 - 4 &= -\left(x - 1\right)\left(x - 2\right)\left(3x + 2\right) \quad &\text{(minus the previous row: roots $1$, $2$, $-2/3$)} \\
> P \ge 0 &\iff \left(x - 1\right)\left(x - 2\right) \le 0 \quad &\text{($\dot r^2 \ge 0$; $3x + 2 \gt 0$ for $x \gt 0$)} \\
> &\iff 1 \le x \le 2 \quad &\text{(a product of two factors is not positive between their roots)} \\
> \ddot r &= -\frac{g}{2} + \frac{h^2}{2r^3} \quad &\text{(equation of motion free of $T$, $r\dot\theta^2 = h^2/r^3$, divided by 2)} \\
> &= -\frac{g}{2} + \frac{4a^3g}{3r^3} \quad &\text{($h^2 = 8a^3g/3$)} \\
> \ddot r\big|_{r = a} &= -\frac{g}{2} + \frac{4g}{3} \quad &\text{(inner turning point)} \\
> &= \frac{5g}{6} \gt 0 \quad &\text{(added)} \\
> \ddot r\big|_{r = 2a} &= -\frac{g}{2} + \frac{g}{6} \quad &\text{(outer turning point: $4a^3/(3\cdot 8a^3) = 1/6$)} \\
> &= -\frac{g}{3} \lt 0 \quad &\text{(added)}
> \end{aligned}$$
>
> $$\boxed{a \le r(t) \le 2a; \ \text{the radial rate vanishes at } r = a \ (\ddot r = 5g/6 \gt 0) \text{ and at } r = 2a \ (\ddot r = -g/3 \lt 0): \ P_1 \text{ oscillates between them}}$$
>
> **Units:** $x$ dimensionless; $[\ddot r] = [g] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** at both ends of the band the radial rate vanishes and the radial acceleration points back into the band, so $r$ reverses in a finite time at each end. At the outer end the hanging length $2a - r$ is zero: $P_2$ arrives at the hole with zero velocity, exactly at the limit allowed by the cord, and goes down again.

#### (e) Tension of the cord

> [!derivation] Tension from Newton's law for P2
> **Law:** equation of P2 along the vertical; radial acceleration from the equation free of the tension
> **Source:** Notes.pdf, Eq. 4.4; Problems.pdf, p. 30
>
> $$\begin{aligned}
> T &= m\left(g + \ddot r\right) \quad &\text{(equation of $P_2$ along $\mathbf k$)} \\
> \ddot r &= -\frac{g}{2} + \frac{4a^3g}{3r^3} \quad &\text{(previous box)} \\
> T &= m\left(g - \frac{g}{2} + \frac{4a^3g}{3r^3}\right) \quad &\text{(substituted)} \\
> &= mg\left(\frac12 + \frac{4a^3}{3r^3}\right) \quad &\text{(common factor $mg$)} \\
> T(a) &= mg\left(\frac12 + \frac43\right) \quad &\text{(inner end of the band)} \\
> &= \frac{11}{6}\,mg \quad &\text{(added)} \\
> T(2a) &= mg\left(\frac12 + \frac{4}{24}\right) \quad &\text{(outer end of the band)} \\
> &= \frac23\,mg \quad &\text{(added)}
> \end{aligned}$$
>
> $$\boxed{T = mg\left(\frac12 + \frac{4a^3}{3r^3}\right), \qquad \frac23\,mg \le T \le \frac{11}{6}\,mg}$$
>
> **Units:** $[mg] = [\mathrm{M\,L\,T^{-2}}]$; $a^3/r^3$ dimensionless
> **Meaning:** the expression of the statement. The tension decreases with $r$ and is smallest at the outer end, where it is still positive: the cord stays tense during the whole motion, as assumed.

#### (f) Rough plane

> [!derivation] Friction force on P1
> **Law:** Coulomb friction of a sliding particle, opposite to its velocity relative to the (fixed) plane
> **Source:** Notes.pdf, Eq. 6.20; Notes.pdf, Eq. 6.21; [Lecture 3, Slide 18]
>
> The friction lies in the plane, so the vertical equation of $P_1$ is unchanged and the normal reaction is still the weight. The plane is at rest in $S_0$, so the relative velocity is the velocity of $P_1$.
>
> $$\begin{aligned}
> N_1 &= mg \quad &\text{(equation of $P_1$ along $\mathbf k$)} \\
> \lvert\mathbf v_0^{P_1}\rvert &= \sqrt{\dot r^2 + r^2\dot\theta^2} \quad &\text{(orthonormal polar basis)} \\
> \mathbf R &= -\mu N_1\,\frac{\mathbf v_0^{P_1}}{\lvert\mathbf v_0^{P_1}\rvert} \quad &\text{(Eq. 6.21, $P_1$ sliding)} \\
> &= -\mu mg\,\frac{\dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta}{\sqrt{\dot r^2 + r^2\dot\theta^2}} \quad &\text{($N_1$ and the velocity substituted)}
> \end{aligned}$$
>
> $$\boxed{\mathbf R = -\mu mg\,\frac{\dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta}{\sqrt{\dot r^2 + r^2\dot\theta^2}}}$$
>
> **Units:** $[\mu mg] = [\mathrm{M\,L\,T^{-2}}]$; the fraction is dimensionless
> **Meaning:** a force of constant magnitude opposite to the velocity of $P_1$; it adds no unknown while $P_1$ slides.

> [!derivation] Equations of motion on the rough plane
> **Law:** Newton's second law with the friction added; elimination of the tension
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 6.6; [Lecture 3, Slide 18]
>
> $$\begin{aligned}
> P_1,\ \mathbf e_r:\ m\left(\ddot r - r\dot\theta^2\right) &= -T - \mu mg\,\frac{\dot r}{\sqrt{\dot r^2 + r^2\dot\theta^2}} \quad &\text{(dot product with $\mathbf e_r$)} \\
> P_1,\ \mathbf e_\theta:\ m\left(r\ddot\theta + 2\dot r\dot\theta\right) &= -\mu mg\,\frac{r\dot\theta}{\sqrt{\dot r^2 + r^2\dot\theta^2}} \quad &\text{(dot product with $\mathbf e_\theta$)} \\
> P_2,\ \mathbf k:\ m\ddot r &= T - mg \quad &\text{(unchanged)} \\
> 2\ddot r - r\dot\theta^2 + g + \mu g\,\frac{\dot r}{\sqrt{\dot r^2 + r^2\dot\theta^2}} &= 0 \quad &\text{(first plus third, divided by $m$)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} 2\ddot r - r\dot\theta^2 + g + \mu g\,\dfrac{\dot r}{\sqrt{\dot r^2 + r^2\dot\theta^2}} = 0 \cr r\ddot\theta + 2\dot r\dot\theta + \mu g\,\dfrac{r\dot\theta}{\sqrt{\dot r^2 + r^2\dot\theta^2}} = 0 \cr T = m\left(g + \ddot r\right), \quad N_1 = mg \end{array}}$$
>
> **Units:** every term of the first two equations $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the two equations for $r$ and $\theta$ hold while $P_1$ slides and the cord is tense; the tension and the normal reaction follow afterwards.

> [!derivation] Angular momentum and energy on the rough plane
> **Law:** transverse equation times r; theorem of the kinetic energy for both particles (power of the forces)
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Sec. 6.6; [Lecture 3, Slide 17]
>
> $$\begin{aligned}
> \frac{d}{dt}\left(r^2\dot\theta\right) &= 2r\dot r\dot\theta + r^2\ddot\theta \quad &\text{(product rule; chain rule on $r^2$)} \\
> &= r\left(r\ddot\theta + 2\dot r\dot\theta\right) \quad &\text{(common factor $r$)} \\
> &= -\mu g\,\frac{r^2\dot\theta}{\sqrt{\dot r^2 + r^2\dot\theta^2}} \quad &\text{(transverse equation of the previous box)} \\
> \frac{dE}{dt} &= -T\,\mathbf e_r\cdot\mathbf v_0^{P_1} + T\,\mathbf k\cdot\mathbf v_0^{P_2} + \mathbf R\cdot\mathbf v_0^{P_1} \quad &\text{(power of the forces not in $E$; $N_1$ and the guide are normal to the velocities)} \\
> &= -T\dot r + T\dot r + \mathbf R\cdot\mathbf v_0^{P_1} \quad &\text{($\mathbf e_r\cdot\mathbf v_0^{P_1} = \dot r$, $\mathbf k\cdot\mathbf v_0^{P_2} = \dot r$)} \\
> &= -\mu mg\,\frac{\mathbf v_0^{P_1}\cdot\mathbf v_0^{P_1}}{\lvert\mathbf v_0^{P_1}\rvert} \quad &\text{(friction of the previous box)} \\
> &= -\mu mg\,\lvert\mathbf v_0^{P_1}\rvert \quad &\text{(square of the magnitude over the magnitude)}
> \end{aligned}$$
>
> $$\boxed{\frac{d}{dt}\left(r^2\dot\theta\right) = -\mu g\,\frac{r^2\dot\theta}{\lvert\mathbf v_0^{P_1}\rvert} \lt 0, \qquad \frac{dE}{dt} = -\mu mg\,\lvert\mathbf v_0^{P_1}\rvert \lt 0}$$
>
> **Units:** $[\mu g\,r^2\dot\theta/v] = [\mathrm{L^2\,T^{-2}}]$; $[\mu mg\,v] = [\mathrm{M\,L^2\,T^{-3}}]$, a power
> **Meaning:** the friction has a moment about the hole and dissipates energy, so neither first integral survives and the problem no longer reduces to the quadratures of part (c): the turning of $P_1$ slows down and the pair loses energy at the rate of the friction power.

#### Answers

| Part of the statement | Answer |
| :--- | :--- |
| (a) Circular motion | $v_0 = \sqrt{ag}$ (circle of radius $a$, $\dot\theta = \sqrt{g/a}$) |
| (b) Tension in that case | $T = mg$ |
| (c) Quadratures, $v_0 = \sqrt{8ag/3}$ | $r^2\dot\theta = h$, $h^2 = 8a^3g/3$; $\dot r^2 = g(-3r^3 + 7ar^2 - 4a^3)/(3r^2)$; $t = \sqrt{3/g}\int_a^r r'\,dr'/\sqrt{-3r'^3 + 7ar'^2 - 4a^3}$ while $r$ grows (from $2a$ downwards on the way back); $\theta = 2\sqrt2\,a^{3/2}\int_a^r dr'/(r'\sqrt{-3r'^3 + 7ar'^2 - 4a^3})$ |
| (d) Band of radii | $\dot r^2 = -g(r - a)(r - 2a)(3r + 2a)/(3r^2) \ge 0$ gives $a \le r \le 2a$; turning points $r = a$ ($\ddot r = 5g/6$) and $r = 2a$ ($\ddot r = -g/3$) |
| (e) Tension | $T = m(g + \ddot r) = mg\left(\frac12 + \frac{4a^3}{3r^3}\right)$, between $\frac23 mg$ and $\frac{11}{6}mg$ |
| (f) Rough plane | $2\ddot r - r\dot\theta^2 + g + \mu g\,\dot r/\sqrt{\dot r^2 + r^2\dot\theta^2} = 0$; $r\ddot\theta + 2\dot r\dot\theta + \mu g\,r\dot\theta/\sqrt{\dot r^2 + r^2\dot\theta^2} = 0$; $T = m(g + \ddot r)$, $N_1 = mg$ |

**Check against the official key:** Problems.pdf, p. 76 lists item 43 with no answer, so there is no key to compare with. The statement itself prints the tension of part (e) and the roots of the polynomial of part (d): the box of part (e) reproduces that tension and the box of part (d) the factorisation with those roots (**match** with the statement). Independent checks: the quadratures were evaluated numerically with unit data ($a$ of 1 m, $g$ of 1 m s$^{-2}$; substitution of $x$ by 3/2 minus one half of the cosine of a new variable $s$, which removes the endpoint singularities, and the midpoint rule with 200000 points) and compared with a direct fourth-order Runge-Kutta integration of the equations of motion free of the tension (step $10^{-5}$ s):

| Quantity | Quadrature of part (c) | Direct integration |
| :--- | :--- | :--- |
| time from $r = a$ to $r = 1.5a$ | $1.36154\sqrt{a/g}$ | $1.36154\sqrt{a/g}$ |
| angle turned from $r = a$ to $r = 1.5a$ | $1.63506$ rad | $1.63507$ rad |
| radial period $\tau_r$ | $6.34243\sqrt{a/g}$ | (not integrated) |
| angle turned in one radial period | $5.0813$ rad ($291.1^\circ$) | (not integrated) |

> [!derivation] Limiting case: the circle of part (a) as a radial equilibrium
> **Law:** equilibrium and linearisation of the radial equation of motion
> **Source:** Notes.pdf, Sec. 4.6; Notes.pdf, Eq. 5.6
>
> With the speed of part (a) the angular momentum is $a\sqrt{ag}$. A small radial perturbation $\rho$ about $r = a$ is kept to first order.
>
> $$\begin{aligned}
> h^2 &= a^2\cdot a g = a^3g \quad &\text{($h = a v_0$, $v_0^2 = ag$)} \\
> \ddot r &= -\frac{g}{2} + \frac{a^3g}{2r^3} \quad &\text{(equation of motion free of $T$ with this $h$)} \\
> \ddot r\big|_{r = a} &= -\frac{g}{2} + \frac{g}{2} = 0 \quad &\text{($r = a$ is an equilibrium of the radial motion)} \\
> \frac{a^3}{\left(a + \rho\right)^3} &\simeq 1 - \frac{3\rho}{a} \quad &\text{(first-order expansion, $\lvert\rho\rvert \ll a$)} \\
> \ddot\rho &= -\frac{g}{2} + \frac{g}{2}\left(1 - \frac{3\rho}{a}\right) \quad &\text{($r = a + \rho$ substituted)} \\
> \ddot\rho + \frac{3g}{2a}\,\rho &= 0 \quad &\text{(simplified: the form of Eq. 5.6)}
> \end{aligned}$$
>
> $$\boxed{v_0 = \sqrt{ag}: \ r = a \ \text{is a stable radial equilibrium}, \qquad \omega_r = \sqrt{\frac{3g}{2a}}}$$
>
> **Units:** $[g/a] = [\mathrm{T^{-2}}]$, so $[\omega_r] = [\mathrm{T^{-1}}]$
> **Meaning:** consistent with parts (a) and (b): with the speed $\sqrt{ag}$ the radial acceleration vanishes at $r = a$, and a slightly different push makes $r$ oscillate harmonically about $a$, as the speed $\sqrt{8ag/3}$ does with a large amplitude between $a$ and $2a$.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "P1 on the plane with a hole, P2 hanging below it (Problem 43)", "intro": "Sample values a = 1 m, g = 9.81 m/s², with the speed of parts (c) to (e), v0 = √(8ag/3). The wire of the archetype is the cord on the plane, a horizontal arm from the hole O to P1 that turns about the vertical k0 with the polar angle θ (frame slider) at the initial rate v0/a. The slider q is the radius r; the default r = a, θ = 0 is the start, half of the cord on the plane, and the drag velocity arrow is the push v0, perpendicular to the cord and counterclockwise seen from above. The blue arrow from O down the axis ends at P2, at the depth 2a − r. The readouts follow the first integrals of part (c): move q through the band from a to 2a.", "params": {"wire": "horizontal", "hgt": 0, "Omega": 5.114685, "qdot": 0, "qmin": 0.5, "qmax": 2, "extent": 1.0, "a": 1.0, "g": 9.81}, "defaults": {"psi": 0, "q": 1}, "sliders": {"psi": {"label": "Polar angle θ"}, "q": {"label": "Radius r of P1 (m)", "min": 0.5, "max": 2, "step": 0.01}}, "readouts": [{"label": "(a) Speed for a circle of radius a, v0 = √(ag)", "expr": "sqrt(a*g)", "unit": "m/s", "digits": 4}, {"label": "(c) Speed of the statement v0 = √(8ag/3)", "expr": "sqrt(8*a*g/3)", "unit": "m/s", "digits": 4}, {"label": "(c) Areal constant h = a v0, h² = 8a³g/3", "expr": "sqrt(8*a^3*g/3)", "unit": "m²/s", "digits": 4}, {"label": "Azimuthal rate θ̇ = h/r²", "expr": "sqrt(8*a^3*g/3)/q^2", "unit": "rad/s", "digits": 4}, {"label": "(c) ṙ² = g(−3r³ + 7ar² − 4a³)/(3r²)", "expr": "g*(-3*q^3 + 7*a*q^2 - 4*a^3)/(3*q^2)", "unit": "m²/s²", "digits": 4}, {"label": "(d) Radial acceleration r̈ = −g/2 + 4a³g/(3r³)", "expr": "-g/2 + 4*a^3*g/(3*q^3)", "unit": "m/s²", "digits": 4}, {"label": "(e) Tension T/(mg) = 1/2 + 4a³/(3r³)", "expr": "0.5 + 4*a^3/(3*q^3)", "unit": "", "digits": 4}, {"label": "Depth of P2 below the hole, 2a − r", "expr": "2*a - q", "unit": "m", "digits": 4}, {"label": "Circle of part (a): radial frequency √(3g/(2a))", "expr": "sqrt(3*g/(2*a))", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "P2", "at": ["0", "0", "0"], "comp": ["0", "0", "-(2*a - q)"], "scale": 1, "cls": "m3-b1"}]}

---

