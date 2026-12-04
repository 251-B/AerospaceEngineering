---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-40
title: "Problem 40: Spring-Coupled Particles on a Vertical Axis and a Revolving Ring"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 40: Spring-Coupled Particles on a Vertical Axis and a Revolving Ring"
heading_solution: "Problem 40: Spring-Coupled Particles on a Vertical Axis and a Revolving Ring"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 40: Spring-Coupled Particles on a Vertical Axis and a Revolving Ring

## Statement

Two heavy particles $P$ and $Q$, each of mass $m$, are connected with a spring of stiffness $k$ as shown in the figure. An inertial reference frame $S_0$ is defined with origin $O$ and vector basis $\mathcal{B}_0 = \{\mathbf{i}_0, \mathbf{j}_0, \mathbf{k}_0\}$. Particle $P$ slides without friction along the vertical axis, while particle $Q$ slides without friction on a ring of radius $R$ contained in the horizontal plane defined by $O$, $\mathbf{i}_0$ and $\mathbf{j}_0$. The center $D$ of this ring is located a distance $\ell$ from $O$ and rotates around the vertical axis of $S_0$ with a known constant angular rate $\Omega$. A rotating reference frame $S_1$ is defined so that the $\mathbf{j}_1$ vector follows the position of $D$. We define the generalized coordinates $\zeta$ (vertical position of $P$) and $\phi$ (angle of $Q$ on the circle from $\mathbf{j}_1$) as shown.

![[attachments/EM/T5-P40-figure.png]]
*Figure: Particle P on the vertical axis k0 = k1, particle Q on a horizontal ring of centre D on the j1 axis, spring k between P and Q, frame S1 rotated by Omega t about k0 Source: Problems.pdf, p. 28.*

* **(a)** How many degrees of freedom does the system have? Define the vectors $\mathbf{i}_1$, $\mathbf{j}_1$ and $\mathbf{k}_1$ in terms of the vectors of $\mathcal{B}_0$.
* **(b)** Write down the general expression of the position, velocity, and acceleration of $P$ and $Q$ with respect to $S_1$ in terms of $\zeta$, $\phi$ and their derivatives.
* **(c)** Identify and write down the general expression of all the forces acting on $P$ and $Q$.
* **(d)** Using $S_1$ for your analysis, write down the scalar equations of motion of $P$ and $Q$.
* **(e)** Starting from these equations, write down a system of two differential equations for $\zeta$ and $\phi$, that do not depend on any other unknowns of the problem.
* **(f)** Find one conservation law of the problem (i.e., a first integral of motion) in reference frame $S_1$.

---


## Solution

### Reference Frames, Bases and Coordinates

Two heavy particles $P$ and $Q$ of mass $m$ are joined by a spring of stiffness $k$. $P$ slides without friction on the vertical axis of $S_0$; $Q$ slides without friction on a horizontal ring of radius $R$, in the plane of $\mathbf i_0$ and $\mathbf j_0$, whose centre $D$ is at the distance $\ell$ from $O$ and revolves about the vertical at the constant rate $\Omega$ (Problems.pdf, p. 28). The statement asks for the degrees of freedom and the basis of $S_1$, the position, velocity and acceleration of both particles in $S_1$, the forces, the scalar equations of motion in $S_1$, two equations for $\zeta$ and $\phi$ alone, and one first integral. The ring is at rest in $S_1$, so the solution works there, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $\mathbf k_0$ vertical, up; gravity $-g\,\mathbf k_0$ |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$, same origin, $\mathbf k_1 = \mathbf k_0$, $\mathbf j_1$ from $O$ towards $D$; it turns by $\Omega t$ about $\mathbf k_0$, from $\mathbf i_0$ towards $\mathbf j_0$ (figure), and coincides with $S_0$ at $t = 0$ |
| Ring basis at $Q$ | $\{\mathbf e_r, \mathbf e_\phi, \mathbf k_1\}$: $\mathbf e_r$ from $D$ towards $Q$, $\mathbf e_\phi$ tangent to the ring in the sense of growing $\phi$ (deduced below) |
| Coordinates | $\zeta$, height of $P$ on the axis; $\phi$, angle of $DQ$ measured from $\mathbf j_1$ about $\mathbf k_1$ |
| Data | $m$ [kg], $k$ [N m$^{-1}$], $R$ [m], $\ell$ [m], $\Omega$ [rad s$^{-1}$], $g$ [m s$^{-2}$] |
| Unknowns | $\zeta(t)$, $\phi(t)$ and four reaction components $N_1, N_2$ (axis on $P$), $N_3, N_4$ (ring on $Q$) |
| Applied forces | weights $-mg\,\mathbf k_1$; spring between $P$ and $Q$ |
| Inertia forces (in $S_1$) | centrifugal and Coriolis; no origin or Euler terms (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial; uniform gravity; massless linear spring; smooth bilateral contacts; $\Omega$ constant; the ring is rigidly attached to $S_1$ |
| Readings | (1) The statement gives no natural length; the spring is read as one of zero natural length, force on $P$ equal to $k\,\overrightarrow{PQ}$. With a natural length $L_0$ the factor $k$ becomes $k(1 - L_0/\lvert PQ\rvert)$ in every spring term and the two equations of part (e) couple (box at the end of part (e)). (2) $\phi$ is read from the figure as positive from $\mathbf j_1$ towards $-\mathbf i_1$ (counterclockwise seen from above); this is also the sense in the official ring reaction, which contains $-\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1$. With the opposite sense $\phi$ changes sign everywhere and the equations of part (e) keep their form |

#### (a) Degrees of freedom

> [!derivation] Coordinates minus independent constraints
> **Law:** each holonomic constraint removes one coordinate; the motion of $D$ is prescribed and adds none
> **Source:** Notes.pdf, Ch. 6; Notes.pdf, Sec. 6.2; Problems.pdf, p. 28
>
> In $S_1$ write $(x_1^P, y_1^P, z_1^P)$ and $(x_1^Q, y_1^Q, z_1^Q)$ for the Cartesian coordinates of the two particles.
>
> $$\begin{aligned}
> P:&\quad x_1^P = 0, \quad y_1^P = 0 \quad &\text{(on the vertical axis: two constraints)} \\
> Q:&\quad z_1^Q = 0, \quad \left(x_1^Q\right)^2 + \left(y_1^Q - \ell\right)^2 - R^2 = 0 \quad &\text{(horizontal plane and ring: two constraints)} \\
> \text{degrees of freedom} &= 3 + 3 - 4 = 2 \quad &\text{(six coordinates, four constraints)}
> \end{aligned}$$
>
> $$\boxed{\text{2 degrees of freedom: } \zeta,\ \phi}$$
>
> **Units:** $[\zeta] = [\mathrm L]$, $[\phi] = [1]$
> **Meaning:** one coordinate per particle; the four constraints become the four reaction components.

### Change of Basis and Position Vector

![[attachments/EM-SOL/p40-top-view.svg]]

> [!derivation] Basis of S1: rotation by Omega t about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf k_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf j_0$, the cross product of $\mathbf k_0$ and $\mathbf i_0$, points up the page. The figure measures $\Omega t$ from $\mathbf i_0$ towards $\mathbf j_0$, so $S_1$ turns counterclockwise in this view. $\mathbf i_1$ is $\mathbf i_0$ turned by $\Omega t$: hypotenuse 1, adjacent leg $\cos\Omega t$ along $\mathbf i_0$, opposite leg $\sin\Omega t$ along plus $\mathbf j_0$. $\mathbf j_1$, the direction of $D$, is $\mathbf j_0$ turned by the same angle; the counterclockwise turn carries its tip to the left, so its opposite leg $\sin\Omega t$ lies along minus $\mathbf i_0$ (the minus sign).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\Omega t\,\mathbf i_0 + \sin\Omega t\,\mathbf j_0, \quad \mathbf j_1 = -\sin\Omega t\,\mathbf i_0 + \cos\Omega t\,\mathbf j_0, \quad \mathbf k_1 = \mathbf k_0 \quad &\text{(the two right triangles; axis)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\Omega t\cos\Omega t - \left(-\sin\Omega t\right)\sin\Omega t\right) = 1 \quad &\text{(expansion along the third row, cofactor sign $(-1)^{3+3}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\Omega t + \sin^2\Omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = -\cos\Omega t\sin\Omega t + \sin\Omega t\cos\Omega t = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\Omega t & -\sin\Omega t & 0 \cr \sin\Omega t & \cos\Omega t & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[\Omega t] = [1]$
> **Meaning:** these are the vectors of $\mathcal B_1$ in terms of $\mathcal B_0$, as part (a) asks; the third row and column hold the fixed vertical.

![[attachments/EM-SOL/p40-ring.svg]]

> [!derivation] Position of Q: through the centre D of the ring
> **Law:** vector sum of positions; right triangle $DFQ$; standard polar angle
> **Source:** Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 3.16; Problems.pdf, p. 28
>
> The plane of the ring is seen from above ($\mathbf k_1$ out of the paper, ⊙), with $\mathbf i_1$ to the right and $\mathbf j_1$ up, towards $D$. The distance that stays constant is $DQ$, so the path goes from $O$ to $D$ and then to $Q$. Let $F$ be the foot of the perpendicular from $Q$ to the line through $D$ along $\mathbf j_1$. In the shaded right triangle $DFQ$ (right angle at $F$) the hypotenuse is $DQ$, of length $R$; the leg adjacent to $\phi$ is $DF$, of length $R\cos\phi$, along plus $\mathbf j_1$; the opposite leg is $FQ$, of length $R\sin\phi$, along minus $\mathbf i_1$, because a counterclockwise turn from $\mathbf j_1$ carries the point to the left.
>
> $$\begin{aligned}
> \overrightarrow{OD} &= \ell\,\mathbf j_1, \quad \overrightarrow{DQ} = \overrightarrow{DF} + \overrightarrow{FQ} = R\cos\phi\,\mathbf j_1 - R\sin\phi\,\mathbf i_1 \quad &\text{(triangle $DFQ$)} \\
> \mathbf e_r &= \frac{\overrightarrow{DQ}}{R} = -\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1 \quad &\text{(unit vector from $D$ to $Q$)} \\
> \mathbf r_1^Q &= \overrightarrow{OD} + \overrightarrow{DQ} = -R\sin\phi\,\mathbf i_1 + \left(\ell + R\cos\phi\right)\mathbf j_1 \quad &\text{(Eq. 3.16 with the common origin $O$)} \\
> \cos\left(\phi + \tfrac{\pi}{2}\right) &= \cos\phi\cdot 0 - \sin\phi\cdot 1 = -\sin\phi, \quad \sin\left(\phi + \tfrac{\pi}{2}\right) = \sin\phi\cdot 0 + \cos\phi\cdot 1 = \cos\phi \quad &\text{(sum formulas)} \\
> \mathbf e_r &= \cos\psi\,\mathbf i_1 + \sin\psi\,\mathbf j_1, \quad \psi = \phi + \tfrac{\pi}{2} \quad &\text{(standard polar angle about $D$, from $\mathbf i_1$)} \\
> \mathbf r_1^P &= \zeta\,\mathbf k_1 \quad &\text{($P$ on the axis at the height $\zeta$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = \zeta\,\mathbf k_1, \qquad \mathbf r_1^Q = \ell\,\mathbf j_1 + R\,\mathbf e_r = -R\sin\phi\,\mathbf i_1 + \left(\ell + R\cos\phi\right)\mathbf j_1}$$
>
> **Units:** $[\ell] = [R] = [\zeta] = [\mathrm L]$
> **Meaning:** $\phi$ is the polar angle about $D$ counted from the direction $OD$; at zero $Q$ is the point of the ring farthest from the axis, at a half turn the nearest.

> [!derivation] Ring basis and its derivatives
> **Law:** tangent vector as the derivative of the radial unit vector; handedness by the vector product
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.5
>
> The determinant is expanded along its first row, with the cofactor signs plus, minus, plus.
>
> $$\begin{aligned}
> \mathbf e_\phi &= \frac{d\mathbf e_r}{d\phi} = -\cos\phi\,\mathbf i_1 - \sin\phi\,\mathbf j_1 \quad &\text{($\tfrac{d}{d\phi}(-\sin\phi) = -\cos\phi$, $\tfrac{d}{d\phi}\cos\phi = -\sin\phi$)} \\
> \mathbf e_r\cdot\mathbf e_\phi &= \sin\phi\cos\phi - \cos\phi\sin\phi = 0, \quad \left|\mathbf e_\phi\right|^2 = \cos^2\phi + \sin^2\phi = 1 \quad &\text{(orthonormal)} \\
> \mathbf e_r\times\mathbf e_\phi &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr -\sin\phi & \cos\phi & 0 \cr -\cos\phi & -\sin\phi & 0 \end{vmatrix} = (+1)(0)\,\mathbf i_1 + (-1)(0)\,\mathbf j_1 + (+1)\left(\sin^2\phi + \cos^2\phi\right)\mathbf k_1 = \mathbf k_1 \quad &\text{(first row; cofactor signs)} \\
> \mathbf j_1 &= \left(\mathbf j_1\cdot\mathbf e_r\right)\mathbf e_r + \left(\mathbf j_1\cdot\mathbf e_\phi\right)\mathbf e_\phi = \cos\phi\,\mathbf e_r - \sin\phi\,\mathbf e_\phi \quad &\text{(projections)} \\
> \mathbf i_1 &= \left(\mathbf i_1\cdot\mathbf e_r\right)\mathbf e_r + \left(\mathbf i_1\cdot\mathbf e_\phi\right)\mathbf e_\phi = -\sin\phi\,\mathbf e_r - \cos\phi\,\mathbf e_\phi \quad &\text{(projections)} \\
> \left.\frac{d\mathbf e_r}{dt}\right|_1 &= \frac{d\mathbf e_r}{d\phi}\,\frac{d\phi}{dt} = \dot\phi\,\mathbf e_\phi, \quad \left.\frac{d\mathbf e_\phi}{dt}\right|_1 = \frac{d\mathbf e_\phi}{d\phi}\,\frac{d\phi}{dt} = \dot\phi\left(\sin\phi\,\mathbf i_1 - \cos\phi\,\mathbf j_1\right) = -\dot\phi\,\mathbf e_r \quad &\text{(chain rule; $\mathbf i_1$, $\mathbf j_1$ constant in $S_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_\phi = -\cos\phi\,\mathbf i_1 - \sin\phi\,\mathbf j_1, \quad \mathbf e_r\times\mathbf e_\phi = \mathbf k_1, \quad \left.\frac{d\mathbf e_r}{dt}\right|_1 = \dot\phi\,\mathbf e_\phi, \quad \left.\frac{d\mathbf e_\phi}{dt}\right|_1 = -\dot\phi\,\mathbf e_r}$$
>
> **Units:** $[\mathbf e_r] = [\mathbf e_\phi] = [1]$; $[\dot\phi] = [\mathrm T^{-1}]$
> **Meaning:** $\{\mathbf e_r, \mathbf e_\phi, \mathbf k_1\}$ is a right-handed orthonormal basis attached to $Q$; $\mathbf e_\phi$ is the only direction in which the ring lets $Q$ move.

### Kinematics

> [!derivation] Motion of S1 and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \Omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \mathbf 0, \quad \mathbf v_0^O = \mathbf a_0^O = \mathbf 0 \quad &\text{(rotation about the fixed vertical; $\Omega$ constant; $O$ fixed)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \Omega\,\mathbf k_1\times\mathbf i_1 = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \Omega\,\mathbf k_1\times\mathbf j_1 = -\Omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(-\sin\Omega t\,\mathbf i_0 + \cos\Omega t\,\mathbf j_0\right) &= -\Omega\cos\Omega t\,\mathbf i_0 - \Omega\sin\Omega t\,\mathbf j_0 = -\Omega\,\mathbf i_1 \quad &\text{(check: chain rule on $\mathbf j_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\Omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0}$$
>
> **Units:** $[\Omega] = [\mathrm T^{-1}]$
> **Meaning:** in $S_1$ the three unit vectors are constant; in $S_0$ the two horizontal ones turn with the ring.

#### (b) Position, velocity and acceleration of P and Q in S1

> [!derivation] Relative kinematics of both particles
> **Law:** time derivatives in $S_1$; product rule and the derivatives of the ring basis
> **Source:** Notes.pdf, Eq. 3.16; Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Problems.pdf, p. 28
>
> $\overrightarrow{OD}$ is constant in $S_1$, so only $R\,\mathbf e_r$ changes for $Q$.
>
> $$\begin{aligned}
> \mathbf v_1^P &= \left.\frac{d}{dt}\left(\zeta\,\mathbf k_1\right)\right|_1 = \dot\zeta\,\mathbf k_1, \quad \mathbf a_1^P = \ddot\zeta\,\mathbf k_1 \quad &\text{($\mathbf k_1$ constant in $S_1$)} \\
> \mathbf v_1^Q &= \left.\frac{d}{dt}\left(\ell\,\mathbf j_1 + R\,\mathbf e_r\right)\right|_1 = R\dot\phi\,\mathbf e_\phi \quad &\text{(derivative of $\mathbf e_r$)} \\
> &= -R\dot\phi\cos\phi\,\mathbf i_1 - R\dot\phi\sin\phi\,\mathbf j_1 \quad &\text{($\mathbf e_\phi$ in $\mathcal B_1$)} \\
> \mathbf a_1^Q &= R\ddot\phi\,\mathbf e_\phi + R\dot\phi\left.\frac{d\mathbf e_\phi}{dt}\right|_1 = R\ddot\phi\,\mathbf e_\phi - R\dot\phi^2\,\mathbf e_r \quad &\text{(product rule; derivative of $\mathbf e_\phi$)} \\
> &= \left(-R\ddot\phi\cos\phi + R\dot\phi^2\sin\phi\right)\mathbf i_1 - \left(R\ddot\phi\sin\phi + R\dot\phi^2\cos\phi\right)\mathbf j_1 \quad &\text{($\mathbf e_r$, $\mathbf e_\phi$ in $\mathcal B_1$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_1^P = \zeta\,\mathbf k_1, \quad \mathbf v_1^P = \dot\zeta\,\mathbf k_1, \quad \mathbf a_1^P = \ddot\zeta\,\mathbf k_1, \cr \mathbf r_1^Q = \ell\,\mathbf j_1 + R\,\mathbf e_r, \quad \mathbf v_1^Q = R\dot\phi\,\mathbf e_\phi, \quad \mathbf a_1^Q = R\ddot\phi\,\mathbf e_\phi - R\dot\phi^2\,\mathbf e_r \end{gathered}}$$
>
> **Units:** $[\dot\zeta] = [R\dot\phi] = [\mathrm{L\,T^{-1}}]$; $[\ddot\zeta] = [R\ddot\phi] = [R\dot\phi^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** $P$ moves on a straight line and $Q$ on a circle of radius $R$, with tangential and centripetal parts about $D$.

> [!derivation] Absolute acceleration: transport and Coriolis terms as they arise
> **Law:** time derivative in $S_0$ of a position written in the turning basis; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> Write the position of a point in the plane of the ring as $x_1\,\mathbf i_1 + y_1\,\mathbf j_1$ (for $Q$, the components of $\mathbf r_1^Q$); the time derivatives of the components are the components of the relative velocity.
>
> $$\begin{aligned}
> \mathbf v_0 &= \dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + x_1\Omega\,\mathbf j_1 - y_1\Omega\,\mathbf i_1 = \mathbf v_1 + \Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right) \quad &\text{(product rule; derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> \left.\frac{d\mathbf v_1}{dt}\right|_0 &= \ddot x_1\,\mathbf i_1 + \ddot y_1\,\mathbf j_1 + \Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) = \mathbf a_1 + \Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) \quad &\text{(product rule; the basis turns inside $\mathbf v_1$)} \\
> \left.\frac{d}{dt}\right|_0\left[\Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right)\right] &= \Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) - \Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) \quad &\text{(product rule; $\Omega$ constant)} \\
> \mathbf a_0 &= \mathbf a_1 + 2\Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) - \Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) \quad &\text{(the two equal terms add: Coriolis; the last: centripetal)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^Q &= 2\Omega\,\mathbf k_1\times R\dot\phi\,\mathbf e_\phi = 2\Omega R\dot\phi\left(-\cos\phi\,\mathbf j_1 + \sin\phi\,\mathbf i_1\right) = -2\Omega R\dot\phi\,\mathbf e_r \quad &\text{($\mathbf k_1\times\mathbf i_1 = \mathbf j_1$, $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)} \\
> -\Omega^2\,\mathbf r_1^Q &= -\Omega^2\left(\ell\,\mathbf j_1 + R\,\mathbf e_r\right) = -\Omega^2\left(\ell\cos\phi + R\right)\mathbf e_r + \Omega^2\ell\sin\phi\,\mathbf e_\phi \quad &\text{($\mathbf j_1$ in the ring basis)} \\
> \mathbf a_0^P &= \left.\frac{d^2}{dt^2}\left(\zeta\,\mathbf k_1\right)\right|_0 = \ddot\zeta\,\mathbf k_1 \quad &\text{($\mathbf k_1$ does not turn)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^Q = \left(-R\dot\phi^2 - 2\Omega R\dot\phi - \Omega^2\left(\ell\cos\phi + R\right)\right)\mathbf e_r + \left(R\ddot\phi + \Omega^2\ell\sin\phi\right)\mathbf e_\phi, \qquad \mathbf a_0^P = \ddot\zeta\,\mathbf k_1}$$
>
> **Units:** $[\Omega R\dot\phi] = [\Omega^2\ell] = [R\dot\phi^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the Coriolis term collects two equal halves, one from the turning of the basis inside the relative velocity and one from the change of the transport velocity; $P$, on the axis, has neither a transport nor a Coriolis term.

### Forces and Equations of Motion

![[attachments/EM-SOL/p40-fbd.svg]]

#### (c) Forces acting on P and Q

> [!derivation] Actual and inertia forces on both particles
> **Law:** weight; smooth reactions normal to the allowed motion; linear spring; inertia forces of a non-inertial frame
> **Source:** Notes.pdf, Eq. 4.62; Notes.pdf, Eq. 6.13; [Lecture 5, Slide 28]; Problems.pdf, p. 28
>
> The axis lets $P$ move only along $\mathbf k_1$, so its smooth reaction has no $\mathbf k_1$ component; the ring lets $Q$ move only along $\mathbf e_\phi$, so its reaction has no $\mathbf e_\phi$ component. The spring vector is $\overrightarrow{PQ}$, the difference of the two positions.
>
> $$\begin{aligned}
> \overrightarrow{PQ} &= \mathbf r_1^Q - \mathbf r_1^P = -R\sin\phi\,\mathbf i_1 + \left(\ell + R\cos\phi\right)\mathbf j_1 - \zeta\,\mathbf k_1 \quad &\text{(positions of part (b))} \\
> \mathbf F_s^P &= k\,\overrightarrow{PQ}, \quad \mathbf F_s^Q = -k\,\overrightarrow{PQ} = -k\left(\ell\cos\phi\,\mathbf e_r - \ell\sin\phi\,\mathbf e_\phi + R\,\mathbf e_r\right) + k\zeta\,\mathbf k_1 \quad &\text{(spring of zero natural length; $\mathbf j_1$ in the ring basis)} \\
> \mathbf N_P &= N_1\,\mathbf i_1 + N_2\,\mathbf j_1, \quad \mathbf N_Q = N_3\,\mathbf e_r + N_4\,\mathbf k_1 = N_3\left(-\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1\right) + N_4\,\mathbf k_1 \quad &\text{(smooth axis; smooth ring)} \\
> \mathbf F_A &= -m\,\mathbf a_0^O = \mathbf 0, \quad \mathbf F_E = -m\,\boldsymbol\alpha_{10}\times\mathbf r_1 = \mathbf 0 \quad &\text{($O$ fixed; $\Omega$ constant)} \\
> \boldsymbol\omega_{10}\times\mathbf r_1^P &= \Omega\zeta\,\mathbf k_1\times\mathbf k_1 = \mathbf 0, \quad \boldsymbol\omega_{10}\times\mathbf v_1^P = \Omega\dot\zeta\,\mathbf k_1\times\mathbf k_1 = \mathbf 0 \quad &\text{($P$ on the axis: no centrifugal, no Coriolis force)} \\
> \mathbf F_C^Q &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^Q\right) = m\Omega^2\,\mathbf r_1^Q = m\Omega^2\left(\ell\cos\phi + R\right)\mathbf e_r - m\Omega^2\ell\sin\phi\,\mathbf e_\phi \quad &\text{(centripetal term of the composition box times $-m$)} \\
> \mathbf F_{COR}^Q &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^Q = 2m\Omega R\dot\phi\,\mathbf e_r \quad &\text{(Coriolis term of the composition box times $-m$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} P:\ -mg\,\mathbf k_1, \quad N_1\,\mathbf i_1 + N_2\,\mathbf j_1, \quad k\left[-R\sin\phi\,\mathbf i_1 + \left(\ell + R\cos\phi\right)\mathbf j_1 - \zeta\,\mathbf k_1\right], \quad \text{no inertia force} \cr Q:\ -mg\,\mathbf k_1, \quad N_3\,\mathbf e_r + N_4\,\mathbf k_1, \quad -k\left(\ell\cos\phi + R\right)\mathbf e_r + k\ell\sin\phi\,\mathbf e_\phi + k\zeta\,\mathbf k_1, \cr \mathbf F_C^Q = m\Omega^2\left(\ell\cos\phi + R\right)\mathbf e_r - m\Omega^2\ell\sin\phi\,\mathbf e_\phi, \quad \mathbf F_{COR}^Q = 2m\Omega R\dot\phi\,\mathbf e_r \end{gathered}}$$
>
> **Units:** $[mg] = [kR] = [m\Omega^2\ell] = [m\Omega R\dot\phi] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the spring pulls $Q$ towards $P$; the centrifugal force pushes $Q$ away from the axis, horizontally; the Coriolis force on $Q$ is radial in the ring and only loads the ring.

#### (d) Scalar equations of motion in S1

> [!derivation] Newton's second law in S1 projected on the bases of the constraints
> **Law:** $m\,\mathbf a_1 = \mathbf F + \mathbf F_i$ for each particle, projected on $\mathcal B_1$ for $P$ and on the ring basis for $Q$
> **Source:** Notes.pdf, Eq. 4.63; [Lecture 5, Slide 28]; Problems.pdf, p. 28
>
> $$\begin{aligned}
> P,\ \mathbf i_1:&\quad 0 = N_1 - kR\sin\phi \quad &\text{($\mathbf a_1^P$ has no $\mathbf i_1$ part)} \\
> P,\ \mathbf j_1:&\quad 0 = N_2 + k\left(\ell + R\cos\phi\right) \quad &\text{($\mathbf a_1^P$ has no $\mathbf j_1$ part)} \\
> P,\ \mathbf k_1:&\quad m\ddot\zeta = -mg - k\zeta \quad &\text{(weight and spring)} \\
> Q,\ \mathbf e_r:&\quad -mR\dot\phi^2 = N_3 - k\left(\ell\cos\phi + R\right) + m\Omega^2\left(\ell\cos\phi + R\right) + 2m\Omega R\dot\phi \quad &\text{(reaction, spring, centrifugal, Coriolis)} \\
> Q,\ \mathbf e_\phi:&\quad mR\ddot\phi = k\ell\sin\phi - m\Omega^2\ell\sin\phi \quad &\text{(spring and centrifugal)} \\
> Q,\ \mathbf k_1:&\quad 0 = -mg + N_4 + k\zeta \quad &\text{(weight, reaction, spring)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} N_1 = kR\sin\phi, \quad N_2 = -k\left(\ell + R\cos\phi\right), \quad m\ddot\zeta = -mg - k\zeta, \cr -mR\dot\phi^2 = N_3 + \left(m\Omega^2 - k\right)\left(\ell\cos\phi + R\right) + 2m\Omega R\dot\phi, \quad mR\ddot\phi = \left(k - m\Omega^2\right)\ell\sin\phi, \quad N_4 = mg - k\zeta \end{gathered}}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** six scalar equations for six unknowns, the two coordinates and the four reaction components.

#### (e) Two equations free of the other unknowns

> [!derivation] Projections along the allowed motions
> **Law:** the projections on $\mathbf k_1$ for $P$ and on $\mathbf e_\phi$ for $Q$ are normal to the reactions
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 28
>
> $$\begin{aligned}
> \ddot\zeta &= -g - \frac{k}{m}\,\zeta \quad &\text{($\mathbf k_1$ equation of $P$ divided by $m$)} \\
> \ddot\phi &= \frac{\ell}{R}\left(\frac{k}{m} - \Omega^2\right)\sin\phi \quad &\text{($\mathbf e_\phi$ equation of $Q$ divided by $mR$)} \\
> N_3 &= -mR\dot\phi^2 + \left(k - m\Omega^2\right)\left(\ell\cos\phi + R\right) - 2m\Omega R\dot\phi \quad &\text{($\mathbf e_r$ equation of $Q$ solved for $N_3$)}
> \end{aligned}$$
>
> $$\boxed{\ddot\zeta + \frac{k}{m}\,\zeta = -g, \qquad \ddot\phi = \frac{\ell}{R}\left(\frac{k}{m} - \Omega^2\right)\sin\phi}$$
>
> **Units:** $[k/m] = [\Omega^2] = [\mathrm T^{-2}]$; $[(k/m)\zeta] = [g] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the two equations are decoupled: the spring force is linear in $\overrightarrow{PQ}$, its vertical part acts only on the motion of $P$ along the axis and its horizontal part only on the motion of $Q$ in the horizontal plane. Once $\zeta$ and $\phi$ are known, the other four equations of part (d) give the reactions.

> [!derivation] Reading with a natural length L0 (alternative)
> **Law:** spring force proportional to the stretch, along $\overrightarrow{PQ}$
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 28
>
> With a natural length $L_0$ the force on $P$ is $k\left(|PQ| - L_0\right)$ times the unit vector of $\overrightarrow{PQ}$, so every spring term above gains the factor $1 - L_0/|PQ|$, with the squared length written out below.
>
> $$\begin{aligned}
> |PQ|^2 &= R^2\sin^2\phi + \left(\ell + R\cos\phi\right)^2 + \zeta^2 = \ell^2 + R^2 + 2\ell R\cos\phi + \zeta^2 \quad &\text{(components of $\overrightarrow{PQ}$)} \\
> \ddot\zeta &= -g - \frac{k}{m}\left(1 - \frac{L_0}{|PQ|}\right)\zeta, \quad \ddot\phi = \frac{\ell}{R}\left[\frac{k}{m}\left(1 - \frac{L_0}{|PQ|}\right) - \Omega^2\right]\sin\phi \quad &\text{(same projections)}
> \end{aligned}$$
>
> $$\boxed{L_0 \ne 0: \ \text{the two equations couple through } |PQ| = \sqrt{\ell^2 + R^2 + 2\ell R\cos\phi + \zeta^2}}$$
>
> **Units:** $[L_0/|PQ|] = [1]$
> **Meaning:** only the zero natural length makes the problem separate; the forms of the reactions do not change.

### Answers and Checks

#### (f) A conservation law in S1

> [!derivation] Energy of the relative motion
> **Law:** power of each force on the relative velocity; potentials of the weight, the spring and the centrifugal force
> **Source:** Notes.pdf, Eq. 4.14; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> Two reasons. First, the forces that do no work in $S_1$: the reactions (the axis and the ring are at rest in $S_1$ and smooth, so each reaction is normal to the relative velocity of its particle), the Coriolis force on $Q$ (normal to its relative velocity; the one on $P$ is zero), and the origin and Euler forces, which vanish. Second, the forces that work have potentials of the positions in $S_1$: the weights, constant in $S_1$ because $\mathbf k_1$ is the fixed vertical; the spring, which depends only on $\overrightarrow{PQ}$; and the centrifugal force on $Q$, because the rate is constant and the axis fixed. $Q$ moves in the plane through $O$ normal to the axis, so its distance to the axis is the length of $\mathbf r_1^Q$.
>
> $$\begin{aligned}
> \mathbf N_P\cdot\mathbf v_1^P &= \left(N_1\,\mathbf i_1 + N_2\,\mathbf j_1\right)\cdot\dot\zeta\,\mathbf k_1 = 0, \quad \mathbf N_Q\cdot\mathbf v_1^Q = \left(N_3\,\mathbf e_r + N_4\,\mathbf k_1\right)\cdot R\dot\phi\,\mathbf e_\phi = 0, \quad \mathbf F_{COR}^Q\cdot\mathbf v_1^Q = 2m\Omega R^2\dot\phi^2\,\mathbf e_r\cdot\mathbf e_\phi = 0 \quad &\text{(no power)} \\
> V_1 &= mg\zeta + mg\cdot 0 + \tfrac12 k\,|PQ|^2 - \tfrac12 m\Omega^2\left|\mathbf r_1^Q\right|^2 \quad &\text{(Eq. 4.14; Slide 30)} \\
> \left|\mathbf r_1^Q\right|^2 &= R^2\sin^2\phi + \left(\ell + R\cos\phi\right)^2 = \ell^2 + R^2 + 2\ell R\cos\phi \quad &\text{(components of part (b))} \\
> V_1 &= mg\zeta + \tfrac12 k\zeta^2 + \left(k - m\Omega^2\right)\ell R\cos\phi + \tfrac12\left(k - m\Omega^2\right)\left(\ell^2 + R^2\right) \quad &\text{(with $|PQ|^2$ of the previous box, $L_0$ zero)} \\
> T_1 &= \tfrac12 m\left|\mathbf v_1^P\right|^2 + \tfrac12 m\left|\mathbf v_1^Q\right|^2 = \tfrac12 m\left(\dot\zeta^2 + R^2\dot\phi^2\right) \quad &\text{(velocities of part (b))} \\
> \frac{d}{dt}\left(T_1 + V_1\right) &= m\dot\zeta\ddot\zeta + mR^2\dot\phi\ddot\phi + mg\dot\zeta + k\zeta\dot\zeta - \left(k - m\Omega^2\right)\ell R\sin\phi\,\dot\phi \quad &\text{(chain rule: $\tfrac{d}{dt}\cos\phi = -\sin\phi\,\dot\phi$, $\tfrac{d}{dt}\zeta^2 = 2\zeta\dot\zeta$)} \\
> &= m\dot\zeta\left(\ddot\zeta + g + \frac{k}{m}\zeta\right) + mR\dot\phi\left(R\ddot\phi - \left(\frac{k}{m} - \Omega^2\right)\ell\sin\phi\right) = 0 \quad &\text{(check with the two equations of part (e))}
> \end{aligned}$$
>
> $$\boxed{E_1 = \frac12 m\left(\dot\zeta^2 + R^2\dot\phi^2\right) + mg\zeta + \frac12 k\zeta^2 + \left(k - m\Omega^2\right)\ell R\cos\phi = \text{const}}$$
>
> **Units:** $[m\dot\zeta^2] = [mg\zeta] = [k\zeta^2] = [k\ell R] = [m\Omega^2\ell R] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the mechanical energy in $S_1$ is a first integral; the constant term of the potential is dropped and the constant is fixed by initial conditions, which the statement does not give. Since each bracket of the check vanishes on its own, the two parts, the one in $\zeta$ and the one in $\phi$, are also conserved separately.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Degrees of freedom; basis $\mathcal B_1$ | 2 ($\zeta$, $\phi$); $\mathbf i_1 = \cos\Omega t\,\mathbf i_0 + \sin\Omega t\,\mathbf j_0$, $\mathbf j_1 = -\sin\Omega t\,\mathbf i_0 + \cos\Omega t\,\mathbf j_0$, $\mathbf k_1 = \mathbf k_0$ |
| (b) Kinematics in $S_1$ | $\mathbf r_1^P = \zeta\,\mathbf k_1$, $\mathbf v_1^P = \dot\zeta\,\mathbf k_1$, $\mathbf a_1^P = \ddot\zeta\,\mathbf k_1$; $\mathbf r_1^Q = -R\sin\phi\,\mathbf i_1 + (\ell + R\cos\phi)\,\mathbf j_1$, $\mathbf v_1^Q = R\dot\phi\,\mathbf e_\phi$, $\mathbf a_1^Q = R\ddot\phi\,\mathbf e_\phi - R\dot\phi^2\,\mathbf e_r$, with $\mathbf e_r = -\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1$, $\mathbf e_\phi = -\cos\phi\,\mathbf i_1 - \sin\phi\,\mathbf j_1$ |
| (c) Forces | on $P$: $-mg\,\mathbf k_1$, $N_1\mathbf i_1 + N_2\mathbf j_1$, $k\,\overrightarrow{PQ}$, no inertia force; on $Q$: $-mg\,\mathbf k_1$, $N_3\,\mathbf e_r + N_4\,\mathbf k_1$, $-k\,\overrightarrow{PQ}$, $\mathbf F_C^Q = m\Omega^2\mathbf r_1^Q$, $\mathbf F_{COR}^Q = 2m\Omega R\dot\phi\,\mathbf e_r$; origin and Euler forces zero |
| (d) Scalar equations | $0 = N_1 - kR\sin\phi$; $0 = N_2 + k(\ell + R\cos\phi)$; $m\ddot\zeta = -mg - k\zeta$; $-mR\dot\phi^2 = N_3 + (m\Omega^2 - k)(\ell\cos\phi + R) + 2m\Omega R\dot\phi$; $mR\ddot\phi = (k - m\Omega^2)\ell\sin\phi$; $0 = N_4 - mg + k\zeta$ |
| (e) Two equations | $\ddot\zeta + (k/m)\zeta = -g$; $\ddot\phi = (\ell/R)(k/m - \Omega^2)\sin\phi$ (spring of zero natural length; with a natural length $L_0$ the factor $k$ becomes $k(1 - L_0/\lvert PQ\rvert)$ and they couple) |
| (f) First integral | $\frac12 m(\dot\zeta^2 + R^2\dot\phi^2) + mg\zeta + \frac12 k\zeta^2 + (k - m\Omega^2)\ell R\cos\phi = \text{const}$ (energy in $S_1$) |

**Check against the official key:** Problems.pdf, p. 76 prints only the reaction of the ring on $Q$, $N_3(-\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1) + N_4\,\mathbf k_1$; it coincides with the reaction of part (c), whose radial vector is the $\mathbf e_r$ of the position box. The other parts have no key; the energy is checked against the two equations in part (f), and the limiting cases follow.

> [!derivation] Limiting cases and equilibria
> **Law:** the equations of part (e) at extreme values of the data; Taylor expansion about an equilibrium and the harmonic oscillator
> **Source:** Notes.pdf, Eq. 5.6; Notes.pdf, Eq. 5.7; Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> \zeta_{eq} &= -\frac{mg}{k}, \quad \ddot\zeta + \frac{k}{m}\left(\zeta - \zeta_{eq}\right) = 0 \quad &\text{($P$: harmonic oscillator about $\zeta_{eq}$, frequency $\sqrt{k/m}$, Eq. 5.6)} \\
> \phi &= \pi + \varepsilon:\quad \sin\left(\pi + \varepsilon\right) = -\sin\varepsilon \approx -\varepsilon \;\Rightarrow\; \ddot\varepsilon + \frac{\ell}{R}\left(\frac{k}{m} - \Omega^2\right)\varepsilon = 0 \quad &\text{(first-order Taylor expansion about the near point)} \\
> \phi &= \varepsilon:\quad \sin\varepsilon \approx \varepsilon \;\Rightarrow\; \ddot\varepsilon - \frac{\ell}{R}\left(\frac{k}{m} - \Omega^2\right)\varepsilon = 0 \quad &\text{(first-order Taylor expansion about the far point)} \\
> \ell &\to 0:\quad \ddot\phi = 0 \quad &\text{(ring centred on the axis: every point at the same distance)} \\
> \Omega^2 &= \frac{k}{m}:\quad \ddot\phi = 0 \quad &\text{(spring and centrifugal forces cancel along the ring)}
> \end{aligned}$$
>
> $$\boxed{\Omega^2 \lt \frac{k}{m}: \ \phi = \pi \text{ oscillates with frequency } \sqrt{\frac{\ell}{R}\left(\frac{k}{m} - \Omega^2\right)}; \qquad \Omega^2 \gt \frac{k}{m}: \ \phi = 0 \text{ does}}$$
>
> **Units:** $[(\ell/R)(k/m - \Omega^2)] = [\mathrm T^{-2}]$; $[mg/k] = [\mathrm L]$
> **Meaning:** $P$ oscillates about the point below $O$ where the vertical pull of the spring balances its weight, unaffected by the rotation because it sits on the axis. For $Q$ the spring pulls towards the point of the ring nearest the axis and the centrifugal force pushes towards the farthest one: below the rate whose square is $k/m$ the near point is where small oscillations occur, above it the far one; the other point gives exponential departure.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Ring of Q, axis of P and the spring, drawn in S1 (Problem 40)", "intro": "The statement gives no numbers: sample values m = 1 kg, k = 20 N/m, R = 1 m, ℓ = 1.5 m, Ω = 4 rad/s (k/m above Ω², so φ = π is the stable position), g = 9.81 m/s², and P held at its equilibrium height −mg/k of part (e). The top view is the frame S1, at rest, seen from above, with its origin at the centre D of the ring: the archetype's axes there are parallel to i1, j1, k1, and its arrow r is DQ, so the dot that the archetype labels P is the particle Q. The blue arrow OD comes from the axis point O; the blue arrow P on the axis, seen end-on, is the position of P below O; the pink arrow is the spring PQ (Camera elevation or 3D Isometric shows its slope). The turn of S1 at Ω is not drawn; it enters the readouts. The slider is the polar angle of DQ in the archetype, so φ, measured from j1 towards −i1, is that angle minus 90°; the default is a sample φ = 90°. The archetype's speed assumes a uniform φ̇.", "params": {"curve": "circle", "R": 1.0, "rate": 1, "accel": 0, "umin": -90, "umax": 270, "extent": 2.7, "m": 1.0, "kk": 20.0, "l": 1.5, "Om": 4.0, "g": 9.81, "zeta0": -0.4905}, "defaults": {"u": 180}, "view": "top", "sliders": {"u": {"label": "Polar angle of DQ (φ + 90°)"}}, "readouts": [{"label": "Angle φ of DQ from j1", "expr": "deg((u - pi/2))", "unit": "deg", "digits": 1}, {"label": "(e) φ̈ = (ℓ/R)(k/m − Ω²) sin φ", "expr": "l/R*(kk/m - Om^2)*sin((u - pi/2))", "unit": "rad/s²", "digits": 4}, {"label": "(d) N1 = kR sin φ (axis on P)", "expr": "kk*R*sin((u - pi/2))", "unit": "N", "digits": 4}, {"label": "(d) N2 = −k(ℓ + R cos φ) (axis on P)", "expr": "-kk*(l + R*cos((u - pi/2)))", "unit": "N", "digits": 4}, {"label": "(d) N4 = mg − kζ (ring on Q, ζ at −mg/k)", "expr": "m*g - kk*zeta0", "unit": "N", "digits": 4}, {"label": "(e) Equilibrium height of P, −mg/k", "expr": "-m*g/kk", "unit": "m", "digits": 4}, {"label": "(e) Frequency of ζ, √(k/m)", "expr": "sqrt(kk/m)", "unit": "rad/s", "digits": 4}, {"label": "Small oscillations about φ = π, √((ℓ/R)(k/m − Ω²))", "expr": "sqrt(l/R*(kk/m - Om^2))", "unit": "rad/s", "digits": 4}, {"label": "(f) Term of E1 in φ, (k − mΩ²)ℓR cos φ", "expr": "(kk - m*Om^2)*l*R*cos((u - pi/2))", "unit": "J", "digits": 4}, {"label": "|PQ| = √(ℓ² + R² + 2ℓR cos φ + ζ²)", "expr": "sqrt(l^2 + R^2 + 2*l*R*cos((u - pi/2)) + zeta0^2)", "unit": "m", "digits": 4}, {"label": "|PQ| read from the drawing", "expr": "sqrt(x^2 + (y + l)^2 + zeta0^2)", "unit": "m", "digits": 4}], "vectors": [{"label": "OD", "at": ["0", "-l", "0"], "comp": ["0", "l", "0"], "scale": 1, "cls": "m3-b1 m3-mid"}, {"label": "P on the axis", "at": ["0", "-l", "0"], "comp": ["0", "0", "zeta0"], "scale": 1, "cls": "m3-b1"}, {"label": "spring PQ", "at": ["0", "-l", "zeta0"], "comp": ["x", "y + l", "-zeta0"], "scale": 1, "cls": "m3-w m3-mid"}]}

---

