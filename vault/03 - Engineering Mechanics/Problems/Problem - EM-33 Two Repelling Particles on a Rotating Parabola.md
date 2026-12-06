---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-33
title: "Problem 33: Two Repelling Particles on a Rotating Parabola"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 33: Two Repelling Particles on a Rotating Parabola"
heading_solution: "Problem 33: Two Repelling Particles on a Rotating Parabola"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 33: Two Repelling Particles on a Rotating Parabola

## Statement

Two heavy point particles, $P_1$ and $P_2$, of mass $m$ each, slide without friction along a rigid wire parabola given by the equation $z = x^2/(2L)$, where $L$ is a known length. The wire rotates about its axis with a fixed, known angular velocity $\omega$. The two particles repel each other electrically with a force of magnitude $F_E = k/d^2$, where $k$ is a known constant and $d$ is the distance between the particles. We define the rotating reference frame $Oxyz$ attached to the parabola as shown in the figure below.

![[attachments/EM/T5-P33-figure.png]]
*Figure: Parabola z = x²/(2L) in the plane Oxz rotating with angular velocity ω about Oz, particles P1 (left branch) and P2 (right branch) with the repulsive forces F_E along the line P1P2, gravity g downward Source: Problems.pdf, p. 21.*

* **(a)** Write down the position, velocity, and acceleration vectors of each particle relative to $Oxyz$ in a generic instant of time, as a function of $x_1$, $x_2$ (the position of $P_1$ and $P_2$ along the $Ox$ axis) and their derivatives.
* **(b)** Write down Newton's second law for each particle in the $Oxyz$ reference frame.
* **(c)** If the rotation of the wire is maintained by a motor, how much torque must it produce in the $Oz$ direction to keep $\omega$ constant as a function of the variables of the problem and their derivatives?
* **(d)** Find out the equilibrium configurations of the system in the reference frame $Oxyz$ as a function of the parameters $\gamma = g/(\omega^2L)$ and $\kappa = k/(m\omega^2L^3)$.

Consider now that $P_1$ and $P_2$ are constrained to move symmetrically on each branch of the parabola, and that $\gamma = \kappa = 2$. Initially, $x_1(0) = L$ and $v_1(0) = L\omega$ (with $\dot x_1(0) \gt 0$).

* **(e)** Write down the equation that gives the minimum and maximum values of $x_1$ occurring in this case. *Hint: this equation is a third-order polynomial in $x_1$.*

---


## Solution

### Reference Frames, Bases and Coordinates

Two heavy particles $P_1$ and $P_2$ of mass $m$ slide without friction on a parabolic wire in the vertical plane $Oxz$, which turns about its axis $Oz$ with the constant rate $\omega$; they repel each other with a force of magnitude $k$ over the square of their distance (Problems.pdf, p. 21). The statement asks for the relative position, velocity and acceleration of each particle, Newton's second law in the turning frame, the motor torque that keeps the rate constant, the equilibria in terms of $\gamma$ and $\kappa$, and the equation of the extreme values of $x_1$ in a symmetric motion. The wire is at rest in $Oxyz$, so the solution works there, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, origin at the vertex $O$ (on the axis, fixed), $\mathbf k_0$ vertical, up |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$, the frame $Oxyz$ of the statement, attached to the wire: $\mathbf i_1$ along $Ox$ in the plane of the wire, $\mathbf k_1 = \mathbf k_0$ along the axis, $\mathbf j_1 = \mathbf k_1\times\mathbf i_1$ normal to the plane; $\mathbf i_1 = \mathbf i_0$ at $t = 0$ |
| Wire | $z = x^2/(2L)$, $y = 0$, fixed in $S_1$ |
| Local basis of the wire at $P_i$ | unit tangent $\mathbf t_i$ (sense of growing $x$), in-plane unit normal $\mathbf n_i$ (towards the concave side), and $\mathbf j_1$ |
| Coordinates | $x_1$, $x_2$: abscissas of $P_1$ and $P_2$ along $Ox$ |
| Constraints | for each particle $y_i = 0$ and $z_i = x_i^2/(2L)$: four holonomic, smooth, bilateral constraints, fixed in $S_1$; in part (e) also $x_2 = -x_1$ |
| Degrees of freedom | 6 minus 4: 2, the coordinates $x_1(t)$, $x_2(t)$; 1 in part (e) |
| Data | $m$ [kg], $L$ [m], $\omega$ [rad s$^{-1}$], $g$ [m s$^{-2}$], $k$ [N m$^2$]; $\gamma = g/(\omega^2L)$ and $\kappa = k/(m\omega^2L^3)$ [1] |
| Auxiliary symbols | $u_i = x_i/L$; $\sigma_i = \sqrt{1 + x_i^2/L^2}$ [1]; $\Delta x = x_1 - x_2$; $d$ distance between the particles; $D = d/L$ |
| Unknowns | $x_1(t)$, $x_2(t)$; reactions $\mathbf N_i = N_{in}\,\mathbf n_i + N_{iy}\,\mathbf j_1$ (no tangential component: smooth wire); in part (c) the motor torque $M_m$ |
| Applied forces | weights $-mg\,\mathbf k_1$; electric repulsion, equal and opposite, along the line $P_1P_2$ |
| Inertia forces (in $S_1$) | centrifugal and Coriolis; no origin or Euler terms (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial; uniform gravity; smooth wire acting as a bead guide; $\omega$ constant (held by the motor); the wire is massless (see part (c)) |
| Readings | (1) In part (e) "$v_1(0) = L\omega$" is read as the speed of $P_1$ relative to $Oxyz$; the other reading, the rate of the abscissa equal to $L\omega$, is worked in the Answers table. (2) The initial abscissa of $P_2$ in part (e) is $-L$, by the symmetry stated |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p33-top-view.svg]]

> [!derivation] Basis of the wire frame: rotation by omega t about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf k_0$, which points out of the paper (⊙) at the vertex. With $\mathbf i_0$ to the right, $\mathbf j_0$, the cross product of $\mathbf k_0$ and $\mathbf i_0$, points up the page (thumb towards the reader, the fingers turn $\mathbf i_0$ counterclockwise by a quarter turn). A positive $\omega$ turns the wire counterclockwise. $\mathbf i_1$ is $\mathbf i_0$ turned by $\omega t$: hypotenuse 1, adjacent leg $\cos\omega t$ along $\mathbf i_0$, opposite leg $\sin\omega t$ along plus $\mathbf j_0$. $\mathbf j_1$ is $\mathbf j_0$ turned by the same angle: adjacent leg $\cos\omega t$ along $\mathbf j_0$; the counterclockwise turn carries its tip to the left, so the opposite leg $\sin\omega t$ lies along minus $\mathbf i_0$ (the minus sign). The plane of the wire is seen edge-on along $\mathbf i_1$.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0, \quad \mathbf j_1 = -\sin\omega t\,\mathbf i_0 + \cos\omega t\,\mathbf j_0, \quad \mathbf k_1 = \mathbf k_0 \quad &\text{(the two right triangles; axis)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\omega t\cos\omega t - \left(-\sin\omega t\right)\sin\omega t\right) = 1 \quad &\text{(expansion along the third row, cofactor sign $(-1)^{3+3}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\omega t + \sin^2\omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = -\cos\omega t\sin\omega t + \sin\omega t\cos\omega t = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\omega t & -\sin\omega t & 0 \cr \sin\omega t & \cos\omega t & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[\omega t] = [1]$
> **Meaning:** the matrix of Eq. 1.20 with the angle $\omega t$; heights and the weight have the same components in both frames.

![[attachments/EM-SOL/p33-wire-plane.svg]]

> [!derivation] Position vectors and local basis of the wire
> **Law:** position as the sum of its components; slope triangle; quarter turn in the plane; vector product
> **Source:** Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 2.9; Notes.pdf, Eq. 3.16; Problems.pdf, p. 21
>
> The plane $Oxz$, fixed in $S_1$, is drawn with $\mathbf i_1$ to the right and $\mathbf k_1$ up; out of the paper is the cross product of $\mathbf i_1$ and $\mathbf k_1$, which is minus $\mathbf j_1$, so $\mathbf j_1$ points into the paper (⊗). A particle at the abscissa $x_i$ is reached from $O$ by $x_i$ along $\mathbf i_1$ and the height of the wire along $\mathbf k_1$. In the slope triangle the horizontal leg is $dx$ and the vertical leg $dz$; the hypotenuse lies along the wire, with length $\sigma_i\,dx$. The normal is the tangent turned a quarter turn counterclockwise in the drawing (components $(a, b)$ become $(-b, a)$), towards the concave side.
>
> $$\begin{aligned}
> \mathbf r_0^O &= \mathbf 0, \quad \mathbf r_0^{P_i} = \mathbf r_1^{P_i} = x_i\,\mathbf i_1 + \frac{x_i^2}{2L}\,\mathbf k_1 \quad &\text{(Eq. 3.16 with $O$ fixed and shared)} \\
> dz &= \frac{d}{dx}\left(\frac{x^2}{2L}\right)dx = \frac{2x}{2L}\,dx = \frac{x}{L}\,dx \quad &\text{(vertical leg of the slope triangle)} \\
> \mathbf t_i &= \frac{dx\,\mathbf i_1 + \frac{x_i}{L}dx\,\mathbf k_1}{\sigma_i\,dx} = \frac{1}{\sigma_i}\left(\mathbf i_1 + \frac{x_i}{L}\,\mathbf k_1\right), \quad \sigma_i^2 = 1 + \frac{x_i^2}{L^2} \quad &\text{(sum of the legs over the hypotenuse; Pythagoras)} \\
> \mathbf n_i &= \frac{1}{\sigma_i}\left(-\frac{x_i}{L}\,\mathbf i_1 + \mathbf k_1\right), \quad \mathbf t_i\cdot\mathbf n_i = \frac{1}{\sigma_i^2}\left(-\frac{x_i}{L} + \frac{x_i}{L}\right) = 0 \quad &\text{(quarter turn; orthogonal)} \\
> \mathbf t_i\times\mathbf n_i &= \frac{1}{\sigma_i^2}\left(\mathbf i_1\times\mathbf k_1 - \frac{x_i^2}{L^2}\,\mathbf k_1\times\mathbf i_1\right) = \frac{1}{\sigma_i^2}\left(-\mathbf j_1 - \frac{x_i^2}{L^2}\,\mathbf j_1\right) = -\mathbf j_1 \quad &\text{($\mathbf i_1\times\mathbf k_1 = -\mathbf j_1$, $\mathbf k_1\times\mathbf i_1 = \mathbf j_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^{P_i} = x_i\,\mathbf i_1 + \frac{x_i^2}{2L}\,\mathbf k_1, \quad \mathbf t_i = \frac{\mathbf i_1 + (x_i/L)\,\mathbf k_1}{\sigma_i}, \quad \mathbf n_i = \frac{-(x_i/L)\,\mathbf i_1 + \mathbf k_1}{\sigma_i}, \quad \mathbf t_i\times\mathbf n_i = -\mathbf j_1}$$
>
> **Units:** $[x_i^2/L] = [\mathrm{L}]$; $[x_i/L] = [\sigma_i] = [1]$
> **Meaning:** $\{\mathbf t_i, \mathbf n_i, -\mathbf j_1\}$ is a right-handed orthonormal triad at each particle; the reaction of the smooth wire lies in the plane of $\mathbf n_i$ and $\mathbf j_1$.

![[attachments/EM-SOL/p33-chord.svg]]

> [!derivation] Chord between the particles
> **Law:** difference of position vectors; right triangle of the chord; difference of squares
> **Source:** Notes.pdf, Eq. 2.5; Problems.pdf, p. 21
>
> In the shaded right triangle of the chord the horizontal leg is $\Delta x$, the vertical leg is the difference of heights and the hypotenuse is the distance $d$.
>
> $$\begin{aligned}
> \overrightarrow{P_2P_1} &= \mathbf r_1^{P_1} - \mathbf r_1^{P_2} = \left(x_1 - x_2\right)\mathbf i_1 + \frac{x_1^2 - x_2^2}{2L}\,\mathbf k_1 \quad &\text{(difference of positions)} \\
> \frac{x_1^2 - x_2^2}{2L} &= \left(x_1 - x_2\right)\frac{x_1 + x_2}{2L} \quad &\text{(difference of squares)} \\
> d^2 &= \Delta x^2 + \Delta x^2\frac{\left(x_1 + x_2\right)^2}{4L^2} = \Delta x^2\left[1 + \frac{\left(x_1 + x_2\right)^2}{4L^2}\right] \quad &\text{(Pythagoras)}
> \end{aligned}$$
>
> $$\boxed{\overrightarrow{P_2P_1} = \Delta x\left[\mathbf i_1 + \frac{x_1 + x_2}{2L}\,\mathbf k_1\right], \qquad d = \left|\Delta x\right|\sqrt{1 + \frac{\left(x_1 + x_2\right)^2}{4L^2}}}$$
>
> **Units:** $[d] = [\Delta x] = [\mathrm{L}]$
> **Meaning:** the slope of the chord is the mean of the slopes of the wire at its two ends.

### Kinematics

> [!derivation] Motion of the wire frame and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \mathbf 0, \quad \mathbf v_0^O = \mathbf a_0^O = \mathbf 0 \quad &\text{(rotation about the fixed axis; $\omega$ constant; $O$ fixed)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \omega\,\mathbf k_1\times\mathbf i_1 = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \omega\,\mathbf k_1\times\mathbf j_1 = -\omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(\cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0\right) &= -\omega\sin\omega t\,\mathbf i_0 + \omega\cos\omega t\,\mathbf j_0 = \omega\,\mathbf j_1 \quad &\text{(check: chain rule on the components of $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \omega\,\mathbf k_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0}$$
>
> **Units:** $[\omega] = [\mathrm{T^{-1}}]$
> **Meaning:** seen from $S_1$ the unit vectors are constant; seen from $S_0$ the horizontal ones turn with the wire.

#### (a) Relative position, velocity and acceleration

> [!derivation] Relative velocity and relative acceleration of each particle
> **Law:** time derivatives in $S_1$, where $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ are constant; chain rule and product rule
> **Source:** Notes.pdf, Eq. 3.7; Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Problems.pdf, p. 21
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\frac{x_i^2}{2L}\right) &= \frac{2x_i}{2L}\,\dot x_i = \frac{x_i\dot x_i}{L} \quad &\text{(chain rule)} \\
> \mathbf v_1^{P_i} &= \dot x_i\,\mathbf i_1 + \frac{x_i\dot x_i}{L}\,\mathbf k_1 = \sigma_i\dot x_i\,\mathbf t_i \quad &\text{(components differentiated; Eq. 3.19)} \\
> \frac{d}{dt}\left(x_i\dot x_i\right) &= \dot x_i\dot x_i + x_i\ddot x_i \quad &\text{(product rule)} \\
> \mathbf a_1^{P_i} &= \ddot x_i\,\mathbf i_1 + \frac{\dot x_i^2 + x_i\ddot x_i}{L}\,\mathbf k_1 \quad &\text{(components differentiated again; Eq. 3.24)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^{P_i} = x_i\,\mathbf i_1 + \frac{x_i^2}{2L}\,\mathbf k_1, \quad \mathbf v_1^{P_i} = \dot x_i\,\mathbf i_1 + \frac{x_i\dot x_i}{L}\,\mathbf k_1, \quad \mathbf a_1^{P_i} = \ddot x_i\,\mathbf i_1 + \frac{\dot x_i^2 + x_i\ddot x_i}{L}\,\mathbf k_1 \quad (i = 1, 2)}$$
>
> **Units:** $[\dot x_i] = [\mathrm{L\,T^{-1}}]$; $[\ddot x_i] = [\dot x_i^2/L] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the relative velocity is tangent to the wire and the relative acceleration lies in the plane of the wire.

> [!derivation] Absolute acceleration: centripetal and Coriolis terms
> **Law:** time derivative in $S_0$ of the position written in the turning basis; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> $$\begin{aligned}
> \mathbf v_0^{P_i} &= \dot x_i\,\mathbf i_1 + x_i\,\omega\,\mathbf j_1 + \frac{x_i\dot x_i}{L}\,\mathbf k_1 = \mathbf v_1^{P_i} + \omega x_i\,\mathbf j_1 \quad &\text{(product rule; derivative of $\mathbf i_1$; $\mathbf k_1$ constant)} \\
> \left.\frac{d\mathbf v_1^{P_i}}{dt}\right|_0 &= \mathbf a_1^{P_i} + \dot x_i\,\omega\,\mathbf j_1 \quad &\text{(product rule; the turning of $\mathbf i_1$ inside $\mathbf v_1^{P_i}$)} \\
> \left.\frac{d}{dt}\right|_0\left(\omega x_i\,\mathbf j_1\right) &= \omega\dot x_i\,\mathbf j_1 + \omega x_i\left(-\omega\,\mathbf i_1\right) \quad &\text{(product rule; derivative of $\mathbf j_1$)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^{P_i} &= 2\omega\,\mathbf k_1\times\left(\dot x_i\,\mathbf i_1 + \frac{x_i\dot x_i}{L}\,\mathbf k_1\right) = 2\omega\dot x_i\,\mathbf j_1 \quad &\text{(the two $\mathbf j_1$ terms above)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^{P_i}\right) &= \omega\,\mathbf k_1\times\left(\omega x_i\,\mathbf j_1\right) = -\omega^2x_i\,\mathbf i_1 \quad &\text{(the $\mathbf i_1$ term above)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^{P_i} = \mathbf a_1^{P_i} - \omega^2x_i\,\mathbf i_1 + 2\omega\dot x_i\,\mathbf j_1}$$
>
> **Units:** $[\omega^2x_i] = [\omega\dot x_i] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the centripetal term points horizontally to the axis and the Coriolis term is normal to the plane of the wire; with $O$ fixed and the rate constant there are no origin or Euler terms.

### Forces and Equations of Motion

![[attachments/EM-SOL/p33-fbd.svg]]

#### (b) Newton's second law for each particle in Oxyz

> [!derivation] Actual and inertia forces on each particle
> **Law:** weight; repulsion along the line of the particles; smooth reaction; inertia forces of a non-inertial frame
> **Source:** Notes.pdf, Eq. 4.62; Notes.pdf, Eq. 6.16; [Lecture 5, Slide 28]; Problems.pdf, p. 21
>
> The force on $P_1$ has the magnitude $k$ over the square of $d$ and the direction from $P_2$ to $P_1$ (repulsion); the force on $P_2$ is opposite.
>
> $$\begin{aligned}
> \mathbf W_i &= -mg\,\mathbf k_1, \quad \mathbf N_i = N_{in}\,\mathbf n_i + N_{iy}\,\mathbf j_1 \quad &\text{(weight; smooth wire)} \\
> \mathbf F_{E1} &= \frac{k}{d^2}\,\frac{\overrightarrow{P_2P_1}}{d} = \frac{k\,\Delta x}{d^3}\left[\mathbf i_1 + \frac{x_1 + x_2}{2L}\,\mathbf k_1\right], \quad \mathbf F_{E2} = -\mathbf F_{E1} \quad &\text{(chord box; action and reaction)} \\
> \mathbf F_{A,i} &= \mathbf 0, \quad \mathbf F_{E\!u,i} = \mathbf 0 \quad &\text{($O$ fixed; $\boldsymbol\alpha_{10}$ zero)} \\
> \mathbf F_{C,i} &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^{P_i}\right) = m\omega^2x_i\,\mathbf i_1 \quad &\text{(centrifugal: composition box times $-m$)} \\
> \mathbf F_{COR,i} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^{P_i} = -2m\omega\dot x_i\,\mathbf j_1 \quad &\text{(Coriolis: composition box times $-m$)}
> \end{aligned}$$
>
> $$\boxed{m\,\mathbf a_1^{P_i} = -mg\,\mathbf k_1 + N_{in}\,\mathbf n_i + N_{iy}\,\mathbf j_1 + \mathbf F_{Ei} + m\omega^2x_i\,\mathbf i_1 - 2m\omega\dot x_i\,\mathbf j_1, \qquad i = 1, 2}$$
>
> **Units:** $[k/d^2] = [mg] = [m\omega^2x_i] = [m\omega\dot x_i] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** this is Newton's second law of each particle in $Oxyz$ (Eq. 4.63): six scalar equations for the six unknowns, two coordinates and four reaction components. The centrifugal force pushes each particle away from the axis.

> [!derivation] Projections: equations of motion and reactions
> **Law:** projection of Newton's second law on $\sigma_i\mathbf t_i$, $\mathbf j_1$ and $\sigma_i\mathbf n_i$
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.17; [Lecture 5, Slide 28]
>
> The projection on the tangent removes the reaction. The electric force on $P_2$ is the one on $P_1$ with the indices exchanged, because both the sign of $\Delta x$ and the direction of the force reverse.
>
> $$\begin{aligned}
> m\,\mathbf a_1^{P_1}\cdot\left(\mathbf i_1 + \tfrac{x_1}{L}\mathbf k_1\right) &= m\left[\ddot x_1 + \frac{x_1}{L}\cdot\frac{\dot x_1^2 + x_1\ddot x_1}{L}\right] = m\left[\left(1 + \frac{x_1^2}{L^2}\right)\ddot x_1 + \frac{x_1\dot x_1^2}{L^2}\right] \quad &\text{(left side, tangent)} \\
> \left(-mg\,\mathbf k_1 + m\omega^2x_1\,\mathbf i_1\right)\cdot\left(\mathbf i_1 + \tfrac{x_1}{L}\mathbf k_1\right) &= m\omega^2x_1 - mg\frac{x_1}{L} = m\left(\omega^2 - \frac{g}{L}\right)x_1 \quad &\text{(weight and centrifugal; Coriolis and reaction give 0)} \\
> \mathbf F_{E1}\cdot\left(\mathbf i_1 + \tfrac{x_1}{L}\mathbf k_1\right) &= \frac{k\,\Delta x}{d^3}\left[1 + \frac{x_1\left(x_1 + x_2\right)}{2L^2}\right] \quad &\text{(electric, tangent)} \\
> \mathbf j_1:\ 0 &= N_{iy} - 2m\omega\dot x_i \quad &\text{(binormal direction)} \\
> m\,\mathbf a_1^{P_i}\cdot\left(-\tfrac{x_i}{L}\mathbf i_1 + \mathbf k_1\right) &= m\left[-\frac{x_i\ddot x_i}{L} + \frac{\dot x_i^2 + x_i\ddot x_i}{L}\right] = \frac{m\dot x_i^2}{L} \quad &\text{(left side, normal)} \\
> \mathbf F_{E1}\cdot\left(-\tfrac{x_1}{L}\mathbf i_1 + \mathbf k_1\right) &= \frac{k\,\Delta x}{d^3}\left[-\frac{x_1}{L} + \frac{x_1 + x_2}{2L}\right] = -\frac{k\,\Delta x^2}{2Ld^3} \quad &\text{(electric, normal; the same value for $P_2$)} \\
> \frac{m\dot x_i^2}{L} &= \sigma_iN_{in} - mg - \frac{m\omega^2x_i^2}{L} - \frac{k\,\Delta x^2}{2Ld^3} \quad &\text{(normal component: $\mathbf n_i\cdot\sigma_i\mathbf n_i = \sigma_i$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} m\left[\left(1 + \frac{x_1^2}{L^2}\right)\ddot x_1 + \frac{x_1\dot x_1^2}{L^2}\right] = m\left(\omega^2 - \frac{g}{L}\right)x_1 + \frac{k\left(x_1 - x_2\right)}{d^3}\left[1 + \frac{x_1\left(x_1 + x_2\right)}{2L^2}\right] \cr m\left[\left(1 + \frac{x_2^2}{L^2}\right)\ddot x_2 + \frac{x_2\dot x_2^2}{L^2}\right] = m\left(\omega^2 - \frac{g}{L}\right)x_2 + \frac{k\left(x_2 - x_1\right)}{d^3}\left[1 + \frac{x_2\left(x_1 + x_2\right)}{2L^2}\right] \cr N_{iy} = 2m\omega\dot x_i, \qquad N_{in} = \frac{m}{\sigma_i}\left[\frac{\dot x_i^2}{L} + g + \frac{\omega^2x_i^2}{L}\right] + \frac{k\left(x_1 - x_2\right)^2}{2L\sigma_id^3} \end{gathered}}$$
>
> **Units:** every term of the equations of motion $[\mathrm{M\,L\,T^{-2}}]$; $[k\,\Delta x^2/(L d^3)] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** weight and centrifugal force combine along the wire into one linear term in the abscissa: restoring towards the vertex if gravity wins ($\gamma$ above 1), repelling if the rotation wins. The reaction normal to the plane cancels the Coriolis force.

### Answers and Checks

#### (c) Motor torque that keeps omega constant

> [!derivation] Balance of moments on the wire about Oz
> **Law:** action and reaction between wire and particles; moment of a force about an axis; massless guide
> **Source:** Notes.pdf, Eq. 4.48; Notes.pdf, Eq. 4.53; Problems.pdf, p. 21
>
> The particles push on the wire with minus the reactions. The wire is taken massless, so the moments about $Oz$ of all the actions on it add up to zero (a wire with mass, turning at a constant rate about its axis of symmetry, keeps its own angular momentum about the axis constant: rigid body result, **extension**; the torque is the same). The bearings act on the axis and have no moment about it. The component along $\mathbf k_1$ of the cross product of $x_i\,\mathbf i_1 + z_i\,\mathbf k_1$ with $N_{ix}\,\mathbf i_1 + N_{iy}\,\mathbf j_1 + N_{iz}\,\mathbf k_1$ is the first component of the first factor times the second of the second minus the second of the first times the first of the second.
>
> $$\begin{aligned}
> \left[\mathbf r_1^{P_i}\times\left(-\mathbf N_i\right)\right]\cdot\mathbf k_1 &= -\left(x_iN_{iy} - 0\cdot N_{ix}\right) = -x_iN_{iy} \quad &\text{(moment of the push of $P_i$)} \\
> M_m - x_1N_{1y} - x_2N_{2y} &= 0 \quad &\text{(massless wire)} \\
> M_m &= x_1\cdot 2m\omega\dot x_1 + x_2\cdot 2m\omega\dot x_2 \quad &\text{(part (b): $N_{iy} = 2m\omega\dot x_i$)}
> \end{aligned}$$
>
> $$\boxed{M_m = 2m\omega\left(x_1\dot x_1 + x_2\dot x_2\right)}$$
>
> **Units:** $[m\omega x\dot x] = [\mathrm{M\,L^2\,T^{-2}}]$, a torque
> **Meaning:** when the particles move away from the axis the motor must supply angular momentum (positive torque); when they move towards it, it must brake.

> [!derivation] Check: angular momentum of the particles about Oz
> **Law:** angular momentum about the fixed point $O$ and its rate, equal to the moment of the external forces on the particles
> **Source:** Notes.pdf, Eq. 3.26; Notes.pdf, Eq. 4.48; Notes.pdf, Eq. 4.53
>
> In $\mathcal B_1$ the position of $P_i$ has the components $(x_i, 0, z_i)$ and its absolute velocity $(\dot x_i, \omega x_i, \dot z_i)$ (composition box). The weights are parallel to the axis and the electric pair acts along the line of the particles, so its total moment is zero; only the reactions have an axial moment, the moment $M_m$ transmitted through the wire.
>
> $$\begin{aligned}
> \mathbf H_{O,0}\cdot\mathbf k_1 &= \sum_i m\left(x_i\cdot\omega x_i - 0\cdot\dot x_i\right) = m\omega\left(x_1^2 + x_2^2\right) \quad &\text{(Eq. 4.48, axial component)} \\
> \frac{d}{dt}\left[m\omega\left(x_1^2 + x_2^2\right)\right] &= m\omega\left(2x_1\dot x_1 + 2x_2\dot x_2\right) \quad &\text{(chain rule; $\omega$ constant)} \\
> \sum_i\left(\mathbf r_1^{P_i}\times\mathbf N_i\right)\cdot\mathbf k_1 &= x_1N_{1y} + x_2N_{2y} \quad &\text{(Eq. 4.53)}
> \end{aligned}$$
>
> $$\boxed{x_1N_{1y} + x_2N_{2y} = 2m\omega\left(x_1\dot x_1 + x_2\dot x_2\right) = M_m}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the same torque by a second route, without inertia forces.

#### (d) Equilibrium configurations in Oxyz

> [!derivation] Equilibrium equations in nondimensional form and their sum
> **Law:** relative equilibrium: the rates and accelerations vanish; scaling by $m\omega^2L$
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6; Problems.pdf, p. 21
>
> With the rates and accelerations zero, the equations of motion become algebraic. Divide by $m\omega^2L$ and write $\Sigma$ for the sum of the $u_i$.
>
> $$\begin{aligned}
> f_1 &\equiv \left(1 - \gamma\right)u_1 + \frac{\kappa}{D^3}\left(u_1 - u_2\right)\left[1 + \frac{u_1\Sigma}{2}\right] = 0 \quad &\text{(equation of $P_1$)} \\
> f_2 &\equiv \left(1 - \gamma\right)u_2 + \frac{\kappa}{D^3}\left(u_2 - u_1\right)\left[1 + \frac{u_2\Sigma}{2}\right] = 0 \quad &\text{(equation of $P_2$)} \\
> D &= \left|u_1 - u_2\right|\sqrt{1 + \frac{\Sigma^2}{4}} \quad &\text{(chord box divided by $L$)} \\
> f_1 + f_2 &= \left(1 - \gamma\right)\Sigma + \frac{\kappa}{D^3}\left(u_1 - u_2\right)\frac{\left(u_1 - u_2\right)\Sigma}{2} = \Sigma\left[\left(1 - \gamma\right) + \frac{\kappa\left(u_1 - u_2\right)^2}{2D^3}\right] = 0 \quad &\text{(the constant 1 cancels in the brackets)}
> \end{aligned}$$
>
> $$\boxed{\Sigma = 0 \ \text{(symmetric)} \qquad \text{or} \qquad \gamma - 1 = \frac{\kappa\left(u_1 - u_2\right)^2}{2D^3} \ \text{(only if } \gamma \gt 1\text{)}}$$
>
> **Units:** $[\gamma] = [\kappa] = [u_i] = [1]$
> **Meaning:** only the two nondimensional numbers matter: weight against centrifugal force, and repulsion against centrifugal force.

> [!derivation] Cases gamma below 1 and gamma equal to 1
> **Law:** sign of the terms of the equilibrium equations
> **Source:** Notes.pdf, Eq. 4.32; Problems.pdf, p. 21
>
> Two particles cannot occupy the same point, so the difference of the $u_i$ is not zero and the symmetric case has the first abscissa not zero.
>
> $$\begin{aligned}
> \Sigma = 0:\quad u_2 &= -u_1, \quad D = 2\left|u_1\right|, \quad f_1 = u_1\left[\left(1 - \gamma\right) + \frac{2\kappa}{8\left|u_1\right|^3}\right] \quad &\text{(symmetric case)} \\
> \gamma \lt 1:\quad \left(1 - \gamma\right) + \frac{\kappa}{4\left|u_1\right|^3} &\gt 0 \ \text{ and } \ \left(1 - \gamma\right) + \frac{\kappa\left(u_1 - u_2\right)^2}{2D^3} \gt 0 \quad &\text{(neither alternative can vanish)} \\
> \gamma = 1:\quad \frac{\kappa}{4\left|u_1\right|^3} &= 0 \ \text{ and } \ \frac{\kappa\left(u_1 - u_2\right)^2}{2D^3} = 0 \iff \kappa = 0 \quad &\text{(both alternatives need $\kappa = 0$)} \\
> \gamma = 1,\ \kappa = 0:\quad f_1 &= 0\cdot u_1 + 0 = 0, \quad f_2 = 0 \quad &\text{(every configuration)}
> \end{aligned}$$
>
> $$\boxed{\gamma \lt 1: \text{ no equilibrium}; \qquad \gamma = 1: \text{ equilibrium only if } \kappa = 0, \text{ and then every position is one}}$$
>
> **Units:** dimensionless
> **Meaning:** when the rotation beats gravity everywhere along the wire, nothing holds the particles, and the repulsion only pushes them further out; when they balance exactly, any repulsion breaks the balance.

> [!derivation] Case gamma above 1: symmetric and asymmetric equilibria
> **Law:** solution of the algebraic equilibrium equations
> **Source:** Notes.pdf, Eq. 4.32; Problems.pdf, p. 21
>
> In the asymmetric case the second alternative of the sum gives $\kappa$ over the cube of $D$, which is substituted in the equation of $P_1$; then $c$ denotes the fourth root of $4\kappa$ over $\gamma - 1$.
>
> $$\begin{aligned}
> \Sigma = 0:\quad \left(1 - \gamma\right) + \frac{\kappa}{4\left|u_1\right|^3} &= 0 \;\Rightarrow\; \left|u_1\right|^3 = \frac{\kappa}{4\left(\gamma - 1\right)} \;\Rightarrow\; x_1^2 = \left[\frac{\kappa L^3}{4\left(\gamma - 1\right)}\right]^{2/3} \quad &\text{(symmetric; $x_1 = Lu_1$)} \\
> \Sigma \ne 0:\quad \frac{\kappa}{D^3} &= \frac{2\left(\gamma - 1\right)}{\left(u_1 - u_2\right)^2} \quad &\text{(second alternative)} \\
> \left(1 - \gamma\right)u_1 + \frac{2\left(\gamma - 1\right)}{u_1 - u_2}\left[1 + \frac{u_1\left(u_1 + u_2\right)}{2}\right] &= 0 \;\Rightarrow\; u_1\left(u_1 - u_2\right) = 2 + u_1\left(u_1 + u_2\right) \quad &\text{(in $f_1$; divided by $\gamma - 1$, times $u_1 - u_2$)} \\
> -u_1u_2 &= 2 + u_1u_2 \;\Rightarrow\; u_1u_2 = -1, \ \ x_1x_2 = -L^2 \quad &\text{(opposite branches)} \\
> u_1 - u_2 &= u_1 + \frac{1}{u_1}, \quad 1 + \frac{\Sigma^2}{4} = \frac{\left(u_1 + 1/u_1\right)^2}{4}, \quad D^3 = \frac{\left|u_1 + 1/u_1\right|^6}{8} \quad &\text{($u_2 = -1/u_1$; $\left(u_1 - 1/u_1\right)^2 + 4 = \left(u_1 + 1/u_1\right)^2$)} \\
> \gamma - 1 &= \frac{\kappa\left(u_1 + 1/u_1\right)^2\cdot 8}{2\left(u_1 + 1/u_1\right)^6} = \frac{4\kappa}{\left(u_1 + 1/u_1\right)^4} \;\Rightarrow\; \left|u_1 + \frac{1}{u_1}\right| = c \quad &\text{(back in the sum condition)} \\
> u_1 + \frac{1}{u_1} = \pm c \;\Rightarrow\; u_1^2 \mp c\,u_1 + 1 &= 0 \;\Rightarrow\; u_1 = \pm\frac{c \pm \sqrt{c^2 - 4}}{2}, \quad u_2 = -\frac{1}{u_1} \quad &\text{(the absolute value opens with either sign; the outer sign is the branch of $P_1$; real only if $c \ge 2$)} \\
> \gamma = 2,\ \kappa = 8:\quad c &= 32^{1/4} = 2.3784, \quad u_1 = 1.8328, \quad u_2 = -0.5456, \quad \Sigma = 1.2872, \quad D = 2\sqrt2, \quad \frac{\kappa}{D^3} = 0.35355 \quad &\text{(example)} \\
> f_1 &= -1.8328 + 0.35355\cdot 2.3784\cdot\left(1 + \tfrac12\cdot 1.8328\cdot 1.2872\right) = -1.8328 + 0.35355\cdot 2.3784\cdot 2.1796 = -1.8328 + 1.8328 \simeq 0 \quad &\text{(first equation)} \\
> f_2 &= 0.5456 + 0.35355\cdot\left(-2.3784\right)\cdot\left(1 - \tfrac12\cdot 0.5456\cdot 1.2872\right) = 0.5456 - 0.35355\cdot 2.3784\cdot 0.6488 = 0.5456 - 0.5456 \simeq 0 \quad &\text{(second equation)} \\
> \left|u_1\right|^3 &= \frac{8}{4\cdot 1} = 2 \;\Rightarrow\; u_1 = 1.2599, \quad f_1 = -1.2599 + \frac{8}{4\cdot 2}\cdot 1.2599 = 0 \quad &\text{(symmetric root, same example)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \text{symmetric: } x_1 = -x_2,\quad x_1^2 = \left[\frac{\kappa L^3}{4\left(\gamma - 1\right)}\right]^{2/3}; \cr \text{asymmetric: } x_2 = -\frac{L^2}{x_1},\quad \frac{x_1}{L} = \pm\frac{c \pm \sqrt{c^2 - 4}}{2},\quad c = \left(\frac{4\kappa}{\gamma - 1}\right)^{1/4}, \ \text{ real and distinct only for } \kappa \gt 4\left(\gamma - 1\right) \end{gathered}}$$
>
> **Units:** $[x_1^2] = [L^2] = [\mathrm{L^2}]$
> **Meaning:** gravity, stronger than the rotation, acts along the wire as a spring towards the vertex that balances the repulsion. The asymmetric case gives four ordered equilibria. As sets of points they are two configurations, mirror images of each other in the axis $Oz$ (in the example, abscissas 1.833 and $-0.546$ in units of $L$, or $-1.833$ and $0.546$), and each configuration appears twice, once for each labelling of $P_1$ and $P_2$. Every one has its chord through the point at height one half of $L$ on the axis; at the limiting value of $\kappa$ they merge into the symmetric equilibrium at the abscissa $L$. In the example of the last three rows ($\gamma$ equal to 2, $\kappa$ equal to 8) the asymmetric pair 1.833 and $-0.546$ and the symmetric value 1.260 satisfy the equilibrium equations to round-off. No equilibrium has both particles on the same branch, because both alternatives give abscissas of opposite sign.

#### (e) Symmetric motion with gamma and kappa equal to 2: extreme values of x1

> [!derivation] Why the energy of the pair in Oxyz is conserved, and its potentials
> **Law:** power of each force on the relative velocities; potentials as minus the work, with Barrow's rule
> **Source:** Notes.pdf, Eq. 4.14; Notes.pdf, Eq. 4.24; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> A symmetric start stays symmetric: the equations of part (b) are unchanged when the abscissas change sign and the labels are exchanged, so the symmetry needs no extra force. Two reasons for the conservation. First, the forces that do no work in $S_1$: the reactions (wire at rest in $S_1$, smooth), the Coriolis forces (normal to the relative velocities), and the origin and Euler forces, which vanish. Second, the forces that work have potentials of the positions in $S_1$ only: the weights, the repulsion (central pair, a function of the distance) and the centrifugal forces (rate constant, axis fixed). Along the wire the displacement is $\mathbf i_1$ plus $x/L$ times $\mathbf k_1$, times $dx$.
>
> $$\begin{aligned}
> V_g(x_i) &= -\int_0^{x_i}\left(-mg\,\mathbf k_1\right)\cdot\left(\mathbf i_1 + \frac{x'}{L}\mathbf k_1\right)dx' = \frac{mg}{L}\left[\frac{x'^2}{2}\right]_0^{x_i} = \frac{mgx_i^2}{2L} \quad &\text{(Eq. 4.14; Barrow's rule)} \\
> V_C(x_i) &= -\int_0^{x_i}m\omega^2x'\,dx' = -m\omega^2\left[\frac{x'^2}{2}\right]_0^{x_i} = -\tfrac12 m\omega^2x_i^2 \quad &\text{(Eq. 4.14; Barrow's rule)} \\
> V_E(d) &= -\int_{\infty}^{d}\frac{k}{d'^2}\,dd' = -\left[-\frac{k}{d'}\right]_{\infty}^{d} = \frac{k}{d} \quad &\text{(repulsion along growing $d$; zero at infinity; Barrow's rule)} \\
> T_1 &= \sum_i\tfrac12 m\,\mathbf v_1^{P_i}\cdot\mathbf v_1^{P_i} = \sum_i\tfrac12 m\dot x_i^2\left(1 + \frac{x_i^2}{L^2}\right) \quad &\text{(kinetic energy of the pair in $S_1$)} \\
> x_1 = x \gt 0,\ x_2 = -x:\quad d &= 2x, \quad T_1 = m\dot x^2\left(1 + \frac{x^2}{L^2}\right) \quad &\text{(symmetric motion)} \\
> E_1 &= m\dot x^2\left(1 + \frac{x^2}{L^2}\right) + \frac{mgx^2}{L} - m\omega^2x^2 + \frac{k}{2x} \quad &\text{(two weights, two centrifugal terms, one pair)}
> \end{aligned}$$
>
> $$\boxed{E_1 = m\dot x^2\left(1 + \frac{x^2}{L^2}\right) + m\left(\frac{g}{L} - \omega^2\right)x^2 + \frac{k}{2x} = \text{const}}$$
>
> **Units:** $[m\dot x^2] = [mgx^2/L] = [m\omega^2x^2] = [k/x] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the abscissa stays positive: the repulsion potential grows without bound as the particles approach the vertex together.

> [!derivation] Initial energy and the cubic of the turning points
> **Law:** initial conditions in the energy integral; turning points where the kinetic energy vanishes; all three roots of the cubic
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28; Problems.pdf, p. 21
>
> At the start the relative velocity of part (a) is evaluated at the abscissa $L$ and its length is set to $L\omega$ (Reading 1). Then everything is divided by $m\omega^2L^2$ with $u$ equal to $x/L$. The roots of the cubic follow from the triple-angle identity with $u$ written as twice a cosine.
>
> $$\begin{aligned}
> \left|\mathbf v_1^{P_1}(0)\right|^2 &= \dot x(0)^2\left(1 + \frac{L^2}{L^2}\right) = 2\dot x(0)^2 = L^2\omega^2 \;\Rightarrow\; \dot x(0) = \frac{L\omega}{\sqrt2} \quad &\text{(part (a) at $t = 0$; $\dot x(0) \gt 0$)} \\
> \frac{E_1}{m\omega^2L^2} &= \frac{\dot x^2}{\omega^2L^2}\left(1 + u^2\right) + \left(\gamma - 1\right)u^2 + \frac{\kappa}{2u} \quad &\text{(scaled energy; $k/(2x) = m\omega^2L^2\,\kappa/(2u)$)} \\
> \frac{E_1(0)}{m\omega^2L^2} &= \frac12\cdot 2 + \left(2 - 1\right)\cdot 1 + \frac{2}{2} = 3 \quad &\text{($u = 1$, $\gamma = \kappa = 2$)} \\
> u^2 + \frac{1}{u} &= 3 \;\Rightarrow\; u^3 - 3u + 1 = 0 \quad &\text{(rate zero; times $u \gt 0$)} \\
> u = 2\cos\theta:\quad 8\cos^3\theta - 6\cos\theta + 1 &= 2\left(4\cos^3\theta - 3\cos\theta\right) + 1 = 2\cos 3\theta + 1 = 0 \quad &\text{(triple-angle identity)} \\
> \cos 3\theta = -\tfrac12 &\Rightarrow\; \theta = \tfrac{2\pi}{9},\ \tfrac{4\pi}{9},\ \tfrac{8\pi}{9} \;\Rightarrow\; u = 1.532,\ 0.347,\ -1.879 \quad &\text{(the three roots)} \\
> 3 - u^2 - \frac1u \ge 0 &\iff u^3 - 3u + 1 \le 0 \ \ (u \gt 0); \quad 1 - 3 + 1 = -1 \le 0 \text{ at } u = 1 \quad &\text{(allowed region contains the start)}
> \end{aligned}$$
>
> $$\boxed{\frac{x_1^3}{L^3} - 3\frac{x_1}{L} + 1 = 0: \qquad x_{1,max} = 2L\cos\frac{2\pi}{9} \simeq 1.532\,L, \qquad x_{1,min} = 2L\cos\frac{4\pi}{9} \simeq 0.347\,L}$$
>
> **Units:** $[u] = [1]$; $[x_1] = [\mathrm{L}]$
> **Meaning:** the negative root, $-1.879$, is rejected: the abscissa of $P_1$ stays positive. The start lies between the two positive roots, so $P_1$ first moves out to 1.532 times $L$ and then oscillates between the two extreme values, with $P_2$ as its mirror image.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Position, velocity, acceleration | $\mathbf r_1^{P_i} = x_i\,\mathbf i_1 + \frac{x_i^2}{2L}\mathbf k_1$, $\mathbf v_1^{P_i} = \dot x_i\,\mathbf i_1 + \frac{x_i\dot x_i}{L}\mathbf k_1$, $\mathbf a_1^{P_i} = \ddot x_i\,\mathbf i_1 + \frac{\dot x_i^2 + x_i\ddot x_i}{L}\mathbf k_1$ ($i = 1, 2$) |
| (b) Newton's second law | $m\,\mathbf a_1^{P_i} = -mg\,\mathbf k_1 + N_{in}\mathbf n_i + N_{iy}\mathbf j_1 + \mathbf F_{Ei} + m\omega^2x_i\,\mathbf i_1 - 2m\omega\dot x_i\,\mathbf j_1$, $\mathbf F_{E1} = -\mathbf F_{E2} = \frac{k\Delta x}{d^3}[\mathbf i_1 + \frac{x_1 + x_2}{2L}\mathbf k_1]$; tangential projections give the two equations of motion, $N_{iy} = 2m\omega\dot x_i$ and $N_{in}$ (box of part (b)) |
| (c) Motor torque | $M_m = 2m\omega(x_1\dot x_1 + x_2\dot x_2)$ along $\mathbf k$ |
| (d) Equilibria | $\gamma \lt 1$: none; $\gamma = 1$: only if $\kappa = 0$ (then every position); $\gamma \gt 1$: symmetric $x_1 = -x_2$, $x_1^2 = [\kappa L^3/(4(\gamma - 1))]^{2/3}$; asymmetric (four) $x_2 = -L^2/x_1$ with $x_1/L = \pm(c \pm \sqrt{c^2 - 4})/2$, $c = (4\kappa/(\gamma - 1))^{1/4}$, for $\kappa \gt 4(\gamma - 1)$ |
| (e) Extreme values of $x_1$ | $x_1^3/L^3 - 3x_1/L + 1 = 0$: $x_{1,min} = 2L\cos(4\pi/9) \simeq 0.347L$, $x_{1,max} = 2L\cos(2\pi/9) \simeq 1.532L$ |
| (e) Other reading of the initial velocity | if $\dot x_1(0) = L\omega$ instead of the speed: scaled energy 4, $x_1^3/L^3 - 4x_1/L + 1 = 0$, extreme values $0.254L$ and $1.861L$ |

**Check against the official key:** Problems.pdf, p. 75 prints the torque, the equilibria and the cubics of the extreme values for positive and negative $x_1$. The torque, the cases of $\gamma$ below and equal to 1, the symmetric equilibrium and the cubics coincide with parts (c), (d) and (e) (box below); the statement on the asymmetric equilibria differs (warning below). The cubic for negative $x_1$ is the mirror case of a start on the other branch, which does not apply to a start at $L$. The key's cubic confirms Reading 1 of the initial velocity (the speed); the other reading gives a different cubic.

> [!derivation] Comparison with the official key
> **Law:** term-by-term comparison
> **Source:** Problems.pdf, p. 75
>
> $$\begin{aligned}
> \text{key: } M &= 2m\omega\left(\dot x_1x_1 + \dot x_2x_2\right) = M_m \quad &\text{(part (c))} \\
> \text{key: } \gamma \lt 1 &: \text{none}; \quad \gamma = 1: \text{ only } \kappa = 0, \text{ all positions} \quad &\text{(part (d), first box of cases)} \\
> \text{key: } \gamma \gt 1 &: \ x_1 = -x_2,\ x_1^2 = \left[\frac{\kappa L^3}{4\left(\gamma - 1\right)}\right]^{2/3}, \text{ and "asymmetric ones also exist"} \quad &\text{(part (d); the key adds $x_1x_2 \lt 0$ for the symmetric one)} \\
> \text{key: } \frac{x_1^3}{L^3} - 3\frac{x_1}{L} &+ 1 = 0 \ (x_1 \gt 0), \quad \frac{x_1^3}{L^3} - 3\frac{x_1}{L} - 1 = 0 \ (x_1 \lt 0) \quad &\text{(part (e); the second is the first with $x_1 \to -x_1$)}
> \end{aligned}$$
>
> $$\boxed{\text{torque, symmetric equilibrium, cases } \gamma \le 1 \text{ and the cubic of the extreme values coincide with the key}}$$
>
> **Units:** $[M_m] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** every result printed by the key is recovered, except the statement on the asymmetric equilibria (warning below).

> [!warning] Discrepancy with the official solution
> The key says, for $\gamma$ above 1, that asymmetric equilibrium configurations also exist, with no condition. This solution finds that an asymmetric equilibrium must have $x_1x_2$ equal to $-L^2$ and $|x_1/L + L/x_1|$ equal to $c$, the fourth root of $4\kappa/(\gamma - 1)$; since $|u + 1/u|$ is never below 2, such configurations exist (distinct from the symmetric one) only for $\kappa$ above $4(\gamma - 1)$, the case in which the symmetric equilibrium lies beyond the abscissa $L$. For $\kappa$ at most $4(\gamma - 1)$ the only equilibrium is the symmetric one. Check: with $\gamma$ equal to 2 and $\kappa$ equal to 2, $c$ is the fourth root of 8, 1.68, below 2, so the quadratic for $u_1$ has no real root.

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Sec. 4.6
>
> $$\begin{aligned}
> \kappa \to 0:\quad x_1^2 &= \left[\frac{\kappa L^3}{4\left(\gamma - 1\right)}\right]^{2/3} \to 0 \quad &\text{(no repulsion: both particles at the vertex)} \\
> \gamma \to 1^+:\quad x_1^2 &\to \infty \quad &\text{(the restoring term vanishes: nothing balances the repulsion)} \\
> \omega \to 0:\quad N_{iy} &\to 0, \quad M_m \to 0 \quad &\text{(no Coriolis force and no torque without rotation)} \\
> x_i = 0:\quad \mathbf t_i &= \mathbf i_1, \quad \mathbf n_i = \mathbf k_1 \quad &\text{(at the vertex the wire is horizontal)}
> \end{aligned}$$
>
> $$\boxed{\kappa \to 0: \text{ equilibrium at the vertex}; \quad \gamma \to 1^+: \text{ equilibrium at infinity}; \quad \omega \to 0: \text{ no torque}}$$
>
> **Units:** dimensionless
> **Meaning:** each limit matches the physical picture: gravity pulls both particles to the vertex, the repulsion separates them and the rotation pushes them out.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Symmetric motion of the two particles on the parabola, γ = κ = 2 (Problem 33)", "intro": "Unit values L = 1 m, ω = 1 rad/s, m = 1 kg, and the data of part (e), γ = κ = 2, so g = 2 m/s² and k = 2 N m². The wire is the parabola z = x²/(2L) in the plane of i1 and k1, turning about its axis k0 with the frame slider ωt. The archetype has one particle: the dot P is P1, the slider q is its abscissa x1, and the blue arrow from O ends at P2, at −x1 by the symmetry of part (e). The default is the start of part (e), x1 = L, and the green arrow is the relative velocity, of speed Lω along the wire (reading 1 of the solution). The readouts follow the energy integral of part (e): ẋ1² is zero at the roots of the cubic, x_min and x_max, and has no value outside them.", "params": {"wire": "parabola", "k": 0.5, "Omega": 1.0, "qdot": 0.707106781, "qmin": 0.2, "qmax": 1.8, "extent": 1.15, "L": 1.0, "m": 1.0, "g": 2.0, "kq": 2.0}, "defaults": {"psi": 0, "q": 1}, "sliders": {"psi": {"label": "Angle of the wire ωt"}, "q": {"label": "Abscissa x1 of P1 (m)", "min": 0.2, "max": 1.8, "step": 0.01}}, "readouts": [{"label": "(e) E1 = mẋ1²(1 + x1²/L²) + m(g/L − ω²)x1² + k/(2x1), value at the start", "expr": "(m*L^2*Omega^2 + m*(g/L - Omega^2)*L^2 + kq/(2*L))", "unit": "J", "digits": 4}, {"label": "(e) ẋ1² from E1 at the drawn x1", "expr": "(((m*L^2*Omega^2 + m*(g/L - Omega^2)*L^2 + kq/(2*L)) - m*(g/L - Omega^2)*q^2 - kq/(2*q))/(m*(1 + q^2/L^2)))", "unit": "m²/s²", "digits": 4}, {"label": "(e) Cubic of the extreme values, u³ − 3u + 1 with u = x1/L", "expr": "(q/L)^3 - 3*q/L + 1", "unit": "", "digits": 4}, {"label": "(e) x_max = 2L cos(2π/9)", "expr": "2*L*cos(2*pi/9)", "unit": "m", "digits": 4}, {"label": "(e) x_min = 2L cos(4π/9)", "expr": "2*L*cos(4*pi/9)", "unit": "m", "digits": 4}, {"label": "(d) Symmetric equilibrium x1 = [κL³/(4(γ − 1))]^(1/3)", "expr": "((kq/(m*Omega^2*L^3))*L^3/(4*(g/(Omega^2*L) - 1)))^(1/3)", "unit": "m", "digits": 4}, {"label": "(c) Motor torque 2mω(x1ẋ1 + x2ẋ2), symmetric: 4mωx1ẋ1 (ẋ1 positive)", "expr": "4*m*Omega*q*sqrt((((m*L^2*Omega^2 + m*(g/L - Omega^2)*L^2 + kq/(2*L)) - m*(g/L - Omega^2)*q^2 - kq/(2*q))/(m*(1 + q^2/L^2))))", "unit": "N m", "digits": 4}, {"label": "(b) N_1y = 2mωẋ1", "expr": "2*m*Omega*sqrt((((m*L^2*Omega^2 + m*(g/L - Omega^2)*L^2 + kq/(2*L)) - m*(g/L - Omega^2)*q^2 - kq/(2*q))/(m*(1 + q^2/L^2))))", "unit": "N", "digits": 4}, {"label": "(b) N_1n = (m/σ1)[ẋ1²/L + g + ω²x1²/L] + k(x1 − x2)²/(2Lσ1 d³), d = 2x1", "expr": "(m/sqrt(1 + q^2/L^2))*((((m*L^2*Omega^2 + m*(g/L - Omega^2)*L^2 + kq/(2*L)) - m*(g/L - Omega^2)*q^2 - kq/(2*q))/(m*(1 + q^2/L^2)))/L + g + Omega^2*q^2/L) + kq*(2*q)^2/(2*L*sqrt(1 + q^2/L^2)*(2*q)^3)", "unit": "N", "digits": 4}], "vectors": [{"label": "P2", "at": ["0", "0", "0"], "comp": ["-x", "-y", "z"], "scale": 1, "cls": "m3-b1"}]}

---

