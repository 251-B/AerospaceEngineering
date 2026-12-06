---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-28
title: "Problem 28: Spherical Pendulum with a Vertically Oscillating Suspension Point"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 28: Spherical Pendulum with a Vertically Oscillating Suspension Point"
heading_solution: "Problem 28: Spherical Pendulum with a Vertically Oscillating Suspension Point"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 28: Spherical Pendulum with a Vertically Oscillating Suspension Point

## Statement

A point particle $P$ of mass $m$ is attached with a massless cord of length $L$ to the point $A$, as shown in the figure. The point $A$ is oscillating vertically with respect to the fixed reference frame $Oxyz$ according to the law $z = a\sin\omega t$, where $a$ and $\omega$ are known constants. The position of the particle $P$ with respect to the moving reference frame $Ax'y'z'$ is completely specified by the angles $\varphi$ and $\theta$ shown in the figure.

![[attachments/EM/T5-P28-figure.png]]
*Figure: Point A oscillating vertically as a sin(ωt) above O; translating axes Ax'y'z'; particle P on a cord from A, located by the angle φ from Az' and the azimuth θ Source: Problems.pdf, p. 16.*

At $t = 0$ the relative position and relative velocity of the particle are defined by the values

$$ \theta_0 = 0, \qquad \varphi_0 = 30^\circ, \qquad \dot\theta_0 = \sqrt{\frac{2g}{\sqrt{3}L}}, \qquad \dot\varphi_0 = 0, $$

where $g$ is the gravitational acceleration. We define the following unit vectors that define a spherical coordinate system

$$ \mathbf{e}_r = \sin\varphi\cos\theta\,\mathbf{i} + \sin\varphi\sin\theta\,\mathbf{j} + \cos\varphi\,\mathbf{k}, \qquad \mathbf{e}_\varphi = \cos\varphi\cos\theta\,\mathbf{i} + \cos\varphi\sin\theta\,\mathbf{j} - \sin\varphi\,\mathbf{k}, \qquad \mathbf{e}_\theta = -\sin\theta\,\mathbf{i} + \cos\theta\,\mathbf{j}. $$

The partial derivatives of these vectors with respect to $\varphi$ and $\theta$ are

$$ \frac{\partial\mathbf{e}_r}{\partial\varphi} = \mathbf{e}_\varphi, \quad \frac{\partial\mathbf{e}_\varphi}{\partial\varphi} = -\mathbf{e}_r, \quad \frac{\partial\mathbf{e}_\theta}{\partial\varphi} = \mathbf{0}, \quad \frac{\partial\mathbf{e}_r}{\partial\theta} = \sin\varphi\,\mathbf{e}_\theta, \quad \frac{\partial\mathbf{e}_\varphi}{\partial\theta} = \cos\varphi\,\mathbf{e}_\theta, \quad \frac{\partial\mathbf{e}_\theta}{\partial\theta} = -\sin\varphi\,\mathbf{e}_r - \cos\varphi\,\mathbf{e}_\varphi. $$

* **(a)** Show that the relative acceleration of $P$ with respect to $Ax'y'z'$ can be expressed as $\mathbf{a}'_P = -L\left(\dot\varphi^2 + \dot\theta^2\sin^2\varphi\right)\mathbf{e}_r + L\left(\ddot\varphi - \dot\theta^2\sin\varphi\cos\varphi\right)\mathbf{e}_\varphi + L\left(\ddot\theta\sin\varphi + 2\dot\theta\dot\varphi\cos\varphi\right)\mathbf{e}_\theta$.
* **(b)** Write down a system of three ordinary differential equations that once solved would yield the angles $\theta$ and $\varphi$, and the tension on the cord as a function of time (you do not need to solve it).
* **(c)** At $t = 0$, determine the relative acceleration of $P$ with respect to $Ax'y'z'$.
* **(d)** At $t = 0$, determine the value of the tension on the cord.

---


## Solution

### Reference Frames, Bases and Coordinates

A particle $P$ of mass $m$ hangs from a massless cord of length $L$ fixed at the point $A$, which oscillates on the vertical axis of the fixed frame with the height $a\sin\omega t$; in the frame $Ax'y'z'$ the particle is located by the angles $\varphi$ and $\theta$ of the figure, and the statement gives the spherical unit vectors, their partial derivatives and the initial values of the angles and rates (Problems.pdf, p. 16). The statement asks to show the relative acceleration, to write the equations of motion with the tension, and to evaluate the relative acceleration and the tension at the start. The frame $Ax'y'z'$ translates without turning, so the composition of motions of Notes.pdf, Sec. 3.2 reduces to Eq. 3.28 and Eq. 3.29, and the only inertia force of Notes.pdf, Sec. 4.9 is the force of the origin.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, the frame $Oxyz$, $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$ of the statement, $\mathbf k$ vertical, up (Notes.pdf, Eq. 2.1) |
| Moving frame | $S_1 = \{A;\ \mathcal B_1\}$, the frame $Ax'y'z'$; its axes stay parallel to those of $Oxyz$ (figure of the statement), so $\mathcal B_1 = \mathcal B_0$ |
| Spherical basis | $\mathcal B_s = \{\mathbf e_r, \mathbf e_\varphi, \mathbf e_\theta\}$ of the statement, attached to $P$ |
| Coordinates | $\varphi$, the angle from the upward axis $Az'$ to the cord $AP$ (figure, and $\mathbf e_r\cdot\mathbf k = \cos\varphi$); $\theta$, the azimuth of the vertical plane of the cord, from $Ax'$, counterclockwise seen from above |
| Constraint | $P$ at the distance $L$ from $A$ (taut cord) |
| Degrees of freedom | 3 minus 1: 2, the angles $\varphi(t)$ and $\theta(t)$; the motion of $A$ is prescribed |
| Data | $m$ [kg], $L$ [m], $a$ [m], $\omega$ [rad s$^{-1}$] (the frequency of the oscillation of $A$, not a rotation of the frame), $g$ [m s$^{-2}$] |
| Initial state | $\theta_0 = 0$, $\varphi_0 = 30^\circ$, $\dot\theta_0 = \sqrt{2g/(\sqrt3 L)}$, $\dot\varphi_0 = 0$ (relative values) |
| Unknowns | $\varphi(t)$, $\theta(t)$ and the tension $T(t)$, positive when the cord pulls $P$ towards $A$ |
| Applied forces | weight $-mg\,\mathbf k$; cord $-T\,\mathbf e_r$ |
| Inertia force (in $S_1$) | of the origin only (Notes.pdf, Eq. 4.62 with zero angular velocity) |
| Hypotheses | $S_0$ inertial; uniform gravity; massless cord, taut as long as $T \ge 0$; no friction or drag |
| Reading | the statement as written ($\varphi$ from the upward vertical, $P$ above the horizontal plane of $A$ at the start). The other reading, $\varphi$ from the downward vertical (a conical pendulum hanging below $A$, for which the given $\dot\theta_0$ is the steady rate), is worked out in the Answers section and listed in the table |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p28-meridian.svg]]

> [!derivation] Translation of the moving frame
> **Law:** a frame whose axes stay parallel to the fixed ones: identity change of basis, zero angular velocity; position, velocity and acceleration of its origin
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 3.16; Notes.pdf, Eq. 3.28; Notes.pdf, Eq. 3.29; Problems.pdf, p. 16
>
> $$\begin{aligned}
> [{}_0R_1] &= I, \quad \det I = 1, \quad I\,I^T = I, \quad \boldsymbol\omega_{10} = \mathbf 0, \quad \boldsymbol\alpha_{10} = \mathbf 0 \quad &\text{($\mathcal B_1 = \mathcal B_0$)} \\
> \mathbf r_0^A &= \overrightarrow{OA} = a\sin\omega t\,\mathbf k \quad &\text{($A$ on the fixed vertical axis)} \\
> \mathbf v_0^A &= a\omega\cos\omega t\,\mathbf k \quad &\text{(chain rule: $\tfrac{d}{dt}\sin\omega t = \omega\cos\omega t$)} \\
> \mathbf a_0^A &= -a\omega^2\sin\omega t\,\mathbf k \quad &\text{(chain rule: $\tfrac{d}{dt}\cos\omega t = -\omega\sin\omega t$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = I, \quad \boldsymbol\omega_{10} = \mathbf 0, \quad \mathbf r_0^A = a\sin\omega t\,\mathbf k, \quad \mathbf a_0^A = -a\omega^2\sin\omega t\,\mathbf k}$$
>
> **Units:** $[a\omega^2] = [\mathrm{L\,T^{-2}}]$; $[\omega t] = [1]$
> **Meaning:** the frame of $A$ only translates up and down; at the start $A$ passes through $O$ with zero acceleration.

> [!derivation] Position of the particle: meridian triangle and azimuth
> **Law:** right triangle of the cord in its vertical plane; right triangle of the horizontal projection; relation with the standard polar angle; position as a sum of segments
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 3.16; Problems.pdf, p. 16
>
> First figure: the vertical plane through $Az'$ and the cord, with $\mathbf u$ its horizontal unit vector from the axis towards $P$. In the shaded right triangle the hypotenuse is the cord $L$; the angle $\varphi$ is at $A$, measured from the upward vertical, so the adjacent leg is vertical, $L\cos\varphi$ along $\mathbf k$, and the opposite leg is horizontal, $L\sin\varphi$ along $\mathbf u$. The standard polar angle of $P$ in that plane, measured from $\mathbf u$, is $\pi/2 - \varphi$: the latitude, which is the angle called $\varphi$ in the spherical coordinates of Notes.pdf, Eq. 2.31, while the $\varphi$ of the statement is the colatitude, measured from the vertical. Second figure (below): the view from above, $\mathbf k$ out of the paper (⊙), $Ax'$ to the right and $Ay'$ up; the horizontal projection, of length $L\sin\varphi$, makes the azimuth $\theta$ with $Ax'$: adjacent leg along $\mathbf i$, opposite leg along $\mathbf j$.
>
> $$\begin{aligned}
> \overrightarrow{AP} &= L\sin\varphi\,\mathbf u + L\cos\varphi\,\mathbf k \quad &\text{(legs of the meridian triangle)} \\
> \cos\left(\tfrac{\pi}{2} - \varphi\right) &= \cos\tfrac{\pi}{2}\cos\varphi + \sin\tfrac{\pi}{2}\sin\varphi = \sin\varphi, \quad \sin\left(\tfrac{\pi}{2} - \varphi\right) = \sin\tfrac{\pi}{2}\cos\varphi - \cos\tfrac{\pi}{2}\sin\varphi = \cos\varphi \quad &\text{(difference formulas: the polar form gives the same legs)} \\
> \mathbf u &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{(legs of the projection divided by $L\sin\varphi$)} \\
> \mathbf r_1^P &= L\left(\sin\varphi\cos\theta\,\mathbf i + \sin\varphi\sin\theta\,\mathbf j + \cos\varphi\,\mathbf k\right) = L\,\mathbf e_r \quad &\text{($\mathbf u$ substituted; the $\mathbf e_r$ of the statement)} \\
> \mathbf r_0^P &= \mathbf r_0^A + \mathbf r_1^P = a\sin\omega t\,\mathbf k + L\,\mathbf e_r \quad &\text{(Eq. 3.16)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = L\,\mathbf e_r = L\left(\sin\varphi\cos\theta\,\mathbf i + \sin\varphi\sin\theta\,\mathbf j + \cos\varphi\,\mathbf k\right), \qquad \mathbf r_0^P = a\sin\omega t\,\mathbf k + L\,\mathbf e_r}$$
>
> **Units:** $[L] = [a] = [\mathrm{L}]$; angles dimensionless
> **Meaning:** with $\varphi$ below a right angle the vertical component $\cos\varphi$ is positive: at the start, with $\varphi$ equal to 30 degrees, the particle is above the horizontal plane through $A$, as drawn in the figure of the statement.

![[attachments/EM-SOL/p28-azimuth.svg]]

> [!derivation] Spherical basis: matrix, orthonormality and partial derivatives
> **Law:** unit vectors as normalised partial derivatives of the position; change of basis matrix, its determinant by cofactors, orthonormality; partial derivatives of each component
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 2.32; Notes.pdf, Eq. 2.34; Problems.pdf, p. 16
>
> $\mathbf e_\varphi$ is the direction in which $P$ moves when $\varphi$ grows: in the meridian plane, perpendicular to the cord, pointing down and away from the axis (the minus sign of its $\mathbf k$ component: $\varphi$ is measured from the upward vertical, so a growing $\varphi$ lowers the particle). Because the Notes measure the latitude, the unit vector of their Eq. 2.32 to Eq. 2.34 for that angle is minus the $\mathbf e_\varphi$ of the statement; $\mathbf e_r$ and $\mathbf e_\theta$ are the same. $\mathbf e_\theta$ is $\mathbf u$ turned by a quarter turn counterclockwise about $\mathbf k$ in the view from above (⊙): the horizontal part $\cos\theta\,\mathbf i$ turns into $\cos\theta\,\mathbf j$, and $\sin\theta\,\mathbf j$ turns into minus $\sin\theta\,\mathbf i$ (the minus sign).
>
> $$\begin{aligned}
> \mathbf e_\varphi &= \frac{\partial\mathbf e_r}{\partial\varphi} = \cos\varphi\cos\theta\,\mathbf i + \cos\varphi\sin\theta\,\mathbf j - \sin\varphi\,\mathbf k \quad &\text{($\tfrac{\partial}{\partial\varphi}\sin\varphi = \cos\varphi$, $\tfrac{\partial}{\partial\varphi}\cos\varphi = -\sin\varphi$; length 1)} \\
> \frac{\partial\mathbf e_r}{\partial\theta} &= \sin\varphi\left(-\sin\theta\,\mathbf i + \cos\theta\,\mathbf j\right) = \sin\varphi\,\mathbf e_\theta \quad &\text{(length $\sin\varphi$; $\mathbf e_\theta$ its direction)} \\
> \det[{}_1R_s] &= \cos\varphi\cdot(+1)\left(\cos\varphi\cos^2\theta + \cos\varphi\sin^2\theta\right) + \left(-\sin\varphi\right)\cdot(-1)\left(\sin\varphi\cos^2\theta + \sin\varphi\sin^2\theta\right) + 0 = 1 \quad &\text{(expansion along the third row, cofactor signs $+$, $-$, $+$)} \\
> \mathbf e_r\cdot\mathbf e_\varphi &= \sin\varphi\cos\varphi\left(\cos^2\theta + \sin^2\theta\right) - \cos\varphi\sin\varphi = 0, \quad \mathbf e_r\cdot\mathbf e_\theta = \sin\varphi\left(-\cos\theta\sin\theta + \sin\theta\cos\theta\right) = 0 \quad &\text{(columns orthogonal; $\mathbf e_\varphi\cdot\mathbf e_\theta$ likewise)} \\
> \frac{\partial\mathbf e_\varphi}{\partial\varphi} &= -\sin\varphi\cos\theta\,\mathbf i - \sin\varphi\sin\theta\,\mathbf j - \cos\varphi\,\mathbf k = -\mathbf e_r, \quad \frac{\partial\mathbf e_\varphi}{\partial\theta} = \cos\varphi\,\mathbf e_\theta \quad &\text{(component by component)} \\
> \frac{\partial\mathbf e_\theta}{\partial\theta} &= -\cos\theta\,\mathbf i - \sin\theta\,\mathbf j = -\left(\sin\varphi\,\mathbf e_r + \cos\varphi\,\mathbf e_\varphi\right), \quad \frac{\partial\mathbf e_\theta}{\partial\varphi} = \mathbf 0 \quad &\text{($\sin\varphi\,\mathbf e_r + \cos\varphi\,\mathbf e_\varphi = \mathbf u$)} \\
> \mathbf k &= \cos\varphi\,\mathbf e_r - \sin\varphi\,\mathbf e_\varphi \quad &\text{(third row of the matrix: the vertical in the spherical basis)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_s] = \begin{pmatrix} \sin\varphi\cos\theta & \cos\varphi\cos\theta & -\sin\theta \cr \sin\varphi\sin\theta & \cos\varphi\sin\theta & \cos\theta \cr \cos\varphi & -\sin\varphi & 0 \end{pmatrix}, \quad \det[{}_1R_s] = 1, \quad \mathbf k = \cos\varphi\,\mathbf e_r - \sin\varphi\,\mathbf e_\varphi}$$
>
> **Units:** dimensionless: $[1]$
> **Meaning:** these are the vectors and the six partial derivatives given in the statement; the last row writes the vertical along the cord and across it, the two legs of the meridian triangle.

### Kinematics

#### (a) Relative acceleration

> [!derivation] Relative velocity and relative acceleration in the translating frame
> **Law:** time derivatives in $S_1$; multivariable chain rule through $\varphi(t)$ and $\theta(t)$; product rule
> **Source:** Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Notes.pdf, Eq. 2.33; Problems.pdf, p. 16
>
> Eq. 2.33 is written with the latitude of the Notes; with the colatitude of the statement its angle is replaced by $\pi/2 - \varphi$ and its polar unit vector by minus $\mathbf e_\varphi$, which is what the rows below do directly from the partial derivatives.
>
> The vectors $\mathbf i$, $\mathbf j$, $\mathbf k$ are constant in $S_1$; each spherical vector depends on time through the two angles, so its rate is the partial derivative with respect to $\varphi$ times the rate of $\varphi$ plus the one with respect to $\theta$ times the rate of $\theta$.
>
> $$\begin{aligned}
> \dot{\mathbf e}_r &= \frac{\partial\mathbf e_r}{\partial\varphi}\dot\varphi + \frac{\partial\mathbf e_r}{\partial\theta}\dot\theta = \dot\varphi\,\mathbf e_\varphi + \dot\theta\sin\varphi\,\mathbf e_\theta \quad &\text{(chain rule)} \\
> \dot{\mathbf e}_\varphi &= -\dot\varphi\,\mathbf e_r + \dot\theta\cos\varphi\,\mathbf e_\theta, \quad \dot{\mathbf e}_\theta = -\dot\theta\left(\sin\varphi\,\mathbf e_r + \cos\varphi\,\mathbf e_\varphi\right) \quad &\text{(chain rule)} \\
> \mathbf v_1^P &= L\,\dot{\mathbf e}_r = L\dot\varphi\,\mathbf e_\varphi + L\dot\theta\sin\varphi\,\mathbf e_\theta \quad &\text{($L$ constant)} \\
> \frac{d}{dt}\left(L\dot\varphi\,\mathbf e_\varphi\right) &= L\ddot\varphi\,\mathbf e_\varphi - L\dot\varphi^2\,\mathbf e_r + L\dot\varphi\dot\theta\cos\varphi\,\mathbf e_\theta \quad &\text{(product rule)} \\
> \frac{d}{dt}\left(L\dot\theta\sin\varphi\,\mathbf e_\theta\right) &= L\ddot\theta\sin\varphi\,\mathbf e_\theta + L\dot\theta\cos\varphi\,\dot\varphi\,\mathbf e_\theta - L\dot\theta^2\sin\varphi\left(\sin\varphi\,\mathbf e_r + \cos\varphi\,\mathbf e_\varphi\right) \quad &\text{(product rule on three factors; $\tfrac{d}{dt}\sin\varphi = \cos\varphi\,\dot\varphi$)} \\
> \mathbf a_1^P &= -L\left(\dot\varphi^2 + \dot\theta^2\sin^2\varphi\right)\mathbf e_r + L\left(\ddot\varphi - \dot\theta^2\sin\varphi\cos\varphi\right)\mathbf e_\varphi + L\left(\ddot\theta\sin\varphi + 2\dot\theta\dot\varphi\cos\varphi\right)\mathbf e_\theta \quad &\text{(sum, collected by unit vector)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a'_P \equiv \mathbf a_1^P = -L\left(\dot\varphi^2 + \dot\theta^2\sin^2\varphi\right)\mathbf e_r + L\left(\ddot\varphi - \dot\theta^2\sin\varphi\cos\varphi\right)\mathbf e_\varphi + L\left(\ddot\theta\sin\varphi + 2\dot\theta\dot\varphi\cos\varphi\right)\mathbf e_\theta}$$
>
> **Units:** every term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** this is the expression of the statement: along the cord the centripetal part of the motion on the sphere; across it, the angular accelerations with the centrifugal and the Coriolis-like terms of the spherical coordinates.

> [!derivation] Absolute acceleration in a translating frame
> **Law:** time derivative in $S_0$ of the position; the basis of $S_1$ is constant in $S_0$
> **Source:** Notes.pdf, Eq. 3.28; Notes.pdf, Eq. 3.29; Notes.pdf, Eq. 3.27
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(a\sin\omega t\,\mathbf k\right) + \frac{d}{dt}\left(L\,\mathbf e_r\right) = \mathbf v_0^A + \mathbf v_1^P \quad &\text{(the derivative of $L\,\mathbf e_r$ is the same in $S_0$ and $S_1$: $\mathcal B_1 = \mathcal B_0$)} \\
> \mathbf a_0^P &= \mathbf a_0^A + \mathbf a_1^P \quad &\text{(once more; Eq. 3.27 with zero $\boldsymbol\omega_{10}$ and $\boldsymbol\alpha_{10}$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = -a\omega^2\sin\omega t\,\mathbf k + \mathbf a_1^P}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** no Euler, centrifugal or Coriolis terms: the frame does not turn.

### Forces and Equations of Motion

The free-body diagram of $P$ in $S_1$ shows the pull of the cord towards $A$, the weight and the inertia force of the origin, both vertical. Weight and inertia force add up to an effective weight with a gravity that changes in time.

![[attachments/EM-SOL/p28-fbd.svg]]

> [!derivation] Forces in the translating frame and effective gravity
> **Law:** inertia force of the origin of a translating frame
> **Source:** Notes.pdf, Eq. 4.62; [Lecture 5, Slide 28]
>
> $$\begin{aligned}
> \mathbf F_A &= -m\,\mathbf a_0^A = ma\omega^2\sin\omega t\,\mathbf k, \quad \mathbf F_E = \mathbf F_C = \mathbf F_{COR} = \mathbf 0 \quad &\text{(Eq. 4.62 with zero $\boldsymbol\omega_{10}$)} \\
> -mg\,\mathbf k + ma\omega^2\sin\omega t\,\mathbf k &= -m\left(g - a\omega^2\sin\omega t\right)\mathbf k = -mg_e\,\mathbf k \quad &\text{(weight plus inertia force)} \\
> -mg_e\,\mathbf k &= -mg_e\cos\varphi\,\mathbf e_r + mg_e\sin\varphi\,\mathbf e_\varphi \quad &\text{($\mathbf k$ in the spherical basis)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_A = ma\omega^2\sin\omega t\,\mathbf k, \qquad g_e(t) = g - a\omega^2\sin\omega t}$$
>
> **Units:** $[a\omega^2] = [g] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** in the frame of $A$ the oscillation of the support only changes the strength of gravity: weaker while $A$ is above $O$, stronger while it is below, and reversed whenever the product $a\omega^2\sin\omega t$ exceeds $g$.

#### (b) Equations of motion and tension

> [!derivation] Newton's second law in the translating frame, projected on the spherical basis
> **Law:** Newton's second law in a non-inertial frame with the inertia force of the origin
> **Source:** Notes.pdf, Eq. 4.63; [Lecture 5, Slide 28]; Problems.pdf, p. 16
>
> $$\begin{aligned}
> m\,\mathbf a_1^P &= -T\,\mathbf e_r - mg\,\mathbf k + \mathbf F_A = -T\,\mathbf e_r - mg_e\,\mathbf k \quad &\text{(Eq. 4.63)} \\
> \mathbf e_r:\ -mL\left(\dot\varphi^2 + \dot\theta^2\sin^2\varphi\right) &= -T - mg_e\cos\varphi \quad &\text{(along the cord)} \\
> \mathbf e_\varphi:\ mL\left(\ddot\varphi - \dot\theta^2\sin\varphi\cos\varphi\right) &= mg_e\sin\varphi \quad &\text{(in the meridian plane, across the cord)} \\
> \mathbf e_\theta:\ mL\left(\ddot\theta\sin\varphi + 2\dot\theta\dot\varphi\cos\varphi\right) &= 0 \quad &\text{(horizontal, normal to the meridian plane)}
> \end{aligned}$$
>
> $$\boxed{\begin{cases} \ddot\varphi = \dot\theta^2\sin\varphi\cos\varphi + \dfrac{g - a\omega^2\sin\omega t}{L}\sin\varphi \cr \ddot\theta\sin\varphi + 2\dot\theta\dot\varphi\cos\varphi = 0 \cr T = mL\left(\dot\varphi^2 + \dot\theta^2\sin^2\varphi\right) - m\left(g - a\omega^2\sin\omega t\right)\cos\varphi \end{cases}}$$
>
> **Units:** $[\dot\theta^2] = [g/L] = [\mathrm{T^{-2}}]$; $[mL\dot\theta^2] = [mg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** three equations for the three unknowns: the first two, with the initial values, give the two angles; the third then gives the tension.

> [!derivation] First integral of the azimuth equation
> **Law:** the azimuth equation times $\sin\varphi$ is an exact derivative (product rule); Barrow's rule
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 4.48
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\dot\theta\sin^2\varphi\right) &= \ddot\theta\sin^2\varphi + \dot\theta\cdot 2\sin\varphi\cos\varphi\,\dot\varphi \quad &\text{(product rule; chain rule on $\sin^2\varphi$)} \\
> &= \sin\varphi\left(\ddot\theta\sin\varphi + 2\dot\theta\dot\varphi\cos\varphi\right) = 0 \quad &\text{(second equation of the system)} \\
> \left[\dot\theta\sin^2\varphi\right]_0^t &= 0 \Rightarrow \dot\theta\sin^2\varphi = \dot\theta_0\sin^2\varphi_0 \quad &\text{(Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{mL^2\dot\theta\sin^2\varphi = mL^2\dot\theta_0\sin^2\varphi_0}$$
>
> **Units:** $[mL^2\dot\theta] = [\mathrm{M\,L^2\,T^{-1}}]$, an angular momentum
> **Meaning:** the quantity is the vertical component of the angular momentum about $A$ computed with the relative velocity (Eq. 4.48). Its conservation comes from the $\mathbf e_\theta$ equation of $S_1$, which contains no force: the tension lies along $\mathbf e_r$, and the weight plus the inertia force of the moving support form a vertical effective weight with no $\mathbf e_\theta$ component. It is not taken from the theorem of a fixed point, because $A$ accelerates.

### Answers and Checks

#### (c) Relative acceleration at the start

> [!derivation] Angular accelerations and relative acceleration at t equal to zero
> **Law:** the system of part (b) and the expression of part (a) evaluated at the initial instant
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 16
>
> $$\begin{aligned}
> g_e(0) &= g - a\omega^2\sin 0 = g, \quad \sin\varphi_0 = \tfrac12, \quad \cos\varphi_0 = \tfrac{\sqrt3}{2}, \quad \dot\theta_0^2 = \frac{2g}{\sqrt3 L} \quad &\text{(data)} \\
> \ddot\varphi_0 &= \frac{2g}{\sqrt3 L}\cdot\frac12\cdot\frac{\sqrt3}{2} + \frac{g}{L}\cdot\frac12 = \frac{g}{2L} + \frac{g}{2L} = \frac{g}{L} \quad &\text{(first equation)} \\
> \ddot\theta_0\cdot\tfrac12 &= -2\dot\theta_0\cdot 0\cdot\tfrac{\sqrt3}{2} = 0 \Rightarrow \ddot\theta_0 = 0 \quad &\text{(second equation; $\dot\varphi_0 = 0$)} \\
> \dot\theta_0^2\sin^2\varphi_0 &= \frac{2g}{\sqrt3 L}\cdot\frac14 = \frac{g}{2\sqrt3 L}, \quad \dot\theta_0^2\sin\varphi_0\cos\varphi_0 = \frac{2g}{\sqrt3 L}\cdot\frac{\sqrt3}{4} = \frac{g}{2L} \quad &\text{(products of the data)} \\
> \mathbf a_1^P(0) &= -\frac{g}{2\sqrt3}\,\mathbf e_r + L\left(\frac{g}{L} - \frac{g}{2L}\right)\mathbf e_\varphi + 0\,\mathbf e_\theta = -\frac{g}{2\sqrt3}\,\mathbf e_r + \frac{g}{2}\,\mathbf e_\varphi \quad &\text{(part (a))} \\
> \mathbf e_r(0) &= \tfrac12\,\mathbf i + \tfrac{\sqrt3}{2}\,\mathbf k, \quad \mathbf e_\varphi(0) = \tfrac{\sqrt3}{2}\,\mathbf i - \tfrac12\,\mathbf k \quad &\text{($\theta = 0$, $\varphi = 30^\circ$)} \\
> \mathbf a_1^P(0) &= \left(-\frac{g}{4\sqrt3} + \frac{\sqrt3 g}{4}\right)\mathbf i + \left(-\frac{g}{4} - \frac{g}{4}\right)\mathbf k = \frac{g}{2\sqrt3}\,\mathbf i - \frac{g}{2}\,\mathbf k \quad &\text{($\tfrac{\sqrt3}{4} - \tfrac{1}{4\sqrt3} = \tfrac{3 - 1}{4\sqrt3}$)} \\
> \left|\mathbf a_1^P(0)\right| &= g\sqrt{\frac{1}{12} + \frac14} = g\sqrt{\frac{4}{12}} = \frac{g}{\sqrt3} \quad &\text{(modulus)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_1^P(0) = -\frac{g}{2\sqrt3}\,\mathbf e_r + \frac{g}{2}\,\mathbf e_\varphi = \frac{g}{2\sqrt3}\,\mathbf i - \frac{g}{2}\,\mathbf k \quad \text{(taut-cord model)}}$$
>
> **Units:** $[g] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** this is the value the equations of the taut cord give; part (d) shows that the cord cannot actually be taut at that instant, and the box after it gives the acceleration of the real, slack start.

#### (d) Tension at the start

> [!derivation] Tension at t equal to zero, and what a negative value means
> **Law:** projection along the cord; a cord can only pull; Newton's second law of the free particle in the translating frame
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Sec. 6.4; Problems.pdf, p. 16
>
> $$\begin{aligned}
> T(0) &= mL\left(0 + \frac{g}{2\sqrt3 L}\right) - mg\,\frac{\sqrt3}{2} \quad &\text{(third equation of the system with the data)} \\
> &= mg\left(\frac{1}{2\sqrt3} - \frac{3}{2\sqrt3}\right) = -\frac{mg}{\sqrt3} \quad &\text{($\tfrac{\sqrt3}{2} = \tfrac{3}{2\sqrt3}$)} \\
> m\,\mathbf a_1^P(0) &= -mg\,\mathbf k + ma\omega^2\sin 0\,\mathbf k = -mg\,\mathbf k \quad &\text{(cord slack: Eq. 4.63 without the cord)}
> \end{aligned}$$
>
> $$\boxed{T(0) = -\frac{mg}{\sqrt3} \lt 0: \ \text{the cord cannot hold; a slack start has } \mathbf a_1^P(0) = -g\,\mathbf k}$$
>
> **Units:** $[mg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the given rate is too small to keep a particle above the plane of $A$ on a taut cord: the cord would have to push with the force $mg/\sqrt3$, which only a massless rigid rod could do. With a cord, the particle starts in free fall in the frame of $A$ and the taut-cord equations do not apply at the start.

> [!derivation] Other reading: the angle measured from the downward vertical
> **Law:** the same method with the polar axis pointing down
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 16
>
> If $\varphi$ is measured from the downward vertical (the particle below $A$, as in a hanging pendulum), the radial vector has the vertical component minus $\cos\varphi$, the derivative relations of the basis are the same, so the relative acceleration keeps the form of part (a), and the vertical in the new basis is minus $\cos\varphi$ times the radial vector plus $\sin\varphi$ times the new $\mathbf e_\varphi$. Note that the orthonormal triad $\{\mathbf e_r', \mathbf e_\varphi', \mathbf e_\theta\}$ is left-handed, because the polar axis points along $-\mathbf k$ while $\theta$ keeps its sense about $+\mathbf k$; only projections onto its orthonormal unit vectors are used below (no cross product).
>
> $$\begin{aligned}
> \mathbf e_r' &= \sin\varphi\cos\theta\,\mathbf i + \sin\varphi\sin\theta\,\mathbf j - \cos\varphi\,\mathbf k, \quad \mathbf e_\varphi' = \frac{\partial\mathbf e_r'}{\partial\varphi} = \cos\varphi\cos\theta\,\mathbf i + \cos\varphi\sin\theta\,\mathbf j + \sin\varphi\,\mathbf k \quad &\text{(polar axis along $-\mathbf k$)} \\
> \mathbf k &= -\cos\varphi\,\mathbf e_r' + \sin\varphi\,\mathbf e_\varphi' \quad &\text{(vertical components $-\cos\varphi$ and $\sin\varphi$)} \\
> \mathbf e_r':\ -mL\left(\dot\varphi^2 + \dot\theta^2\sin^2\varphi\right) &= -T + mg_e\cos\varphi, \quad \mathbf e_\varphi':\ mL\left(\ddot\varphi - \dot\theta^2\sin\varphi\cos\varphi\right) = -mg_e\sin\varphi \quad &\text{(projections)} \\
> \ddot\varphi_0 &= \frac{g}{2L} - \frac{g}{2L} = 0, \quad T(0) = \frac{mg}{2\sqrt3} + \frac{\sqrt3 mg}{2} = \frac{2mg}{\sqrt3} \quad &\text{(data at $t = 0$)} \\
> \mathbf a_1^P(0) &= -\frac{g}{2\sqrt3}\,\mathbf e_r' - \frac{g}{2}\,\mathbf e_\varphi' = \left(-\frac{g}{4\sqrt3} - \frac{\sqrt3 g}{4}\right)\mathbf i + \left(\frac{g}{4} - \frac{g}{4}\right)\mathbf k = -\frac{g}{\sqrt3}\,\mathbf i \quad &\text{($\mathbf e_r'(0) = \tfrac12\mathbf i - \tfrac{\sqrt3}{2}\mathbf k$, $\mathbf e_\varphi'(0) = \tfrac{\sqrt3}{2}\mathbf i + \tfrac12\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\text{hanging reading: } \ddot\varphi_0 = 0, \quad \mathbf a_1^P(0) = -\frac{g}{\sqrt3}\,\mathbf i, \quad T(0) = \frac{2mg}{\sqrt3}}$$
>
> **Units:** $[g] = [\mathrm{L\,T^{-2}}]$; $[mg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** in this reading the given rate is exactly the one of a steady conical pendulum at 30 degrees from the downward vertical: the angle has no acceleration at the start, the relative acceleration points horizontally to the axis, and the cord pulls with twice the weight divided by the square root of 3.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Relative acceleration | $\mathbf a'_P = -L(\dot\varphi^2 + \dot\theta^2\sin^2\varphi)\,\mathbf e_r + L(\ddot\varphi - \dot\theta^2\sin\varphi\cos\varphi)\,\mathbf e_\varphi + L(\ddot\theta\sin\varphi + 2\dot\theta\dot\varphi\cos\varphi)\,\mathbf e_\theta$, derived |
| (b) System of equations | $\ddot\varphi = \dot\theta^2\sin\varphi\cos\varphi + (g - a\omega^2\sin\omega t)\sin\varphi/L$; $\ddot\theta\sin\varphi + 2\dot\theta\dot\varphi\cos\varphi = 0$; $T = mL(\dot\varphi^2 + \dot\theta^2\sin^2\varphi) - m(g - a\omega^2\sin\omega t)\cos\varphi$ |
| (c) Relative acceleration at $t = 0$ | taut-cord model: $\mathbf a_1^P(0) = -\frac{g}{2\sqrt3}\,\mathbf e_r + \frac{g}{2}\,\mathbf e_\varphi = \frac{g}{2\sqrt3}\,\mathbf i - \frac{g}{2}\,\mathbf k$, modulus $g/\sqrt3$; actual cord (slack at the start): $-g\,\mathbf k$ |
| (d) Tension at $t = 0$ | $T(0) = -mg/\sqrt3$: impossible for a cord, which goes slack at the start (a rod would push with $mg/\sqrt3$) |
| Other reading ($\varphi$ from the downward vertical) | $\ddot\varphi_0 = 0$, $\mathbf a_1^P(0) = -\frac{g}{\sqrt3}\,\mathbf i$, $T(0) = 2mg/\sqrt3$ |

**Check against the official key:** Problems.pdf, p. 74 lists item 28 with no answer, so there is no key to compare with. Independent checks: the relative acceleration of part (a) is also the second derivative of the Cartesian components of $L\,\mathbf e_r$ (box below), and the limiting cases close the results.

> [!warning] Data inconsistency in the statement
> With $\varphi$ measured from the upward axis $Az'$ (figure and the given $\mathbf e_r$), the given initial azimuthal rate cannot keep the cord taut: the tension at the start is minus $mg/\sqrt3$ (part (d)). The given value is exactly the rate of a steady conical pendulum hanging below $A$ at 30 degrees, which suggests that the statement intends the hanging reading; that reading contradicts the figure and the given unit vectors, so the answers follow the statement as written and the hanging reading is given beside them.

> [!derivation] Independent check: Cartesian components of the relative acceleration at the start
> **Law:** second time derivative of each component of $L\,\mathbf e_r$; chain rule and product rule
> **Source:** Notes.pdf, Eq. 2.7; Problems.pdf, p. 16
>
> $$\begin{aligned}
> \frac{d^2}{dt^2}\left(L\sin\varphi\cos\theta\right) &= L\left(\ddot\varphi\cos\varphi - \dot\varphi^2\sin\varphi\right)\cos\theta - 2L\dot\varphi\dot\theta\cos\varphi\sin\theta - L\sin\varphi\left(\ddot\theta\sin\theta + \dot\theta^2\cos\theta\right) \quad &\text{(product rule; chain rule on each factor)} \\
> &= L\left(\frac{g}{L}\cdot\frac{\sqrt3}{2} - 0\right)\cdot 1 - 0 - L\cdot\frac12\left(0 + \frac{2g}{\sqrt3 L}\right) = \frac{\sqrt3 g}{2} - \frac{g}{\sqrt3} = \frac{g}{2\sqrt3} \quad &\text{(data at $t = 0$, $\ddot\varphi_0 = g/L$)} \\
> \frac{d^2}{dt^2}\left(L\cos\varphi\right) &= -L\left(\ddot\varphi\sin\varphi + \dot\varphi^2\cos\varphi\right) = -L\cdot\frac{g}{L}\cdot\frac12 = -\frac{g}{2} \quad &\text{(chain rule twice)} \\
> \frac{d^2}{dt^2}\left(L\sin\varphi\sin\theta\right) &= L\left(\ddot\varphi\cos\varphi - \dot\varphi^2\sin\varphi\right)\cdot 0 + 2L\dot\varphi\dot\theta\cos\varphi\cdot 1 + L\sin\varphi\left(\ddot\theta\cos\theta - \dot\theta^2\sin\theta\right) = 0 \quad &\text{($\sin 0 = 0$, $\dot\varphi_0 = 0$, $\ddot\theta_0 = 0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_1^P(0) = \frac{g}{2\sqrt3}\,\mathbf i + 0\,\mathbf j - \frac{g}{2}\,\mathbf k}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the Cartesian route, which never uses the spherical basis, gives the same vector as part (c).

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.38; Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> a \to 0 \ \text{or}\ \omega \to 0:\quad g_e &\to g \quad &\text{(spherical pendulum with a fixed support)} \\
> \dot\theta \equiv 0:\quad \ddot\varphi &= \frac{g_e}{L}\sin\varphi \quad &\text{(planar pendulum written from the upward vertical: Eq. 4.38 with $\varphi = \pi - $ the hanging angle)} \\
> \varphi = \pi,\ \dot\varphi = \dot\theta = 0:\quad T &= -mg_e\cos\pi = mg_e \quad &\text{(particle hanging at rest below $A$)}
> \end{aligned}$$
>
> $$\boxed{a\omega^2 \to 0: \ g_e \to g; \qquad \text{hanging at rest: } T = m\left(g - a\omega^2\sin\omega t\right)}$$
>
> **Units:** $[mg_e] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** with a still support the problem is the ordinary spherical pendulum; a particle hanging at rest below the oscillating support feels the weight changed by the inertia force of the support, and the cord stays taut only while $g$ exceeds the product $a\omega^2\sin\omega t$.

> [!example] Interactive simulator
> sim: {"archetype": "rb-gyro-multibody", "title": "Spherical pendulum: the cord AP at the start (Problem 28)", "intro": "Initial data of the statement, φ0 = 30°, θ0 = 0, θ̇0 = √(2g/(√3 L)), φ̇0 = 0, with sample values L = 1 m, m = 1 kg, g = 9.81 m/s², a = 0.1 m and ω = 5 rad/s for the support. No particle archetype draws a spherical pendulum, so the rotor archetype stands for it: its axle is the cord AP from the suspension point A (labelled O) and its small disk, labelled G, is the particle P. The nutation slider is the angle φ of the cord from the upward vertical, the reading of the solution (P above A at the start), and the precession slider is the azimuth θ plus 90°; the spin slider has no meaning here and stays at zero. The default is the start. The oscillation of A is not drawn (A stays at the origin), and the ω and H arrows of the archetype belong to the rotor, not to the problem. The readouts are taken at t = 0 with φ̇ = 0 and θ̇ from the conservation box; φ = 150° gives the hanging reading.", "params": {"L": 1.0, "a": 0.06, "arm": 0, "floor": 0, "psidot": 3.365652, "thetadot": 0, "phidot": 0, "I3": 0.5, "I1": 0.25, "extent": 1.1, "g": 9.81, "m": 1, "thd0": 3.365651836, "ph0": 0.523598776, "aA": 0.1, "wA": 5.0}, "defaults": {"psi": 90, "theta": 30, "phi": 0}, "sliders": {"psi": {"label": "Azimuth θ + 90°"}, "theta": {"label": "Angle φ of the cord from the upward vertical"}, "phi": {"label": "Spin (no meaning here, keep at 0)"}}, "readouts": [{"label": "Azimuth θ of the statement, ψ − 90°", "expr": "deg(psi) - 90", "unit": "deg", "digits": 1}, {"label": "θ̇ from L²θ̇ sin²φ = L²θ̇0 sin²φ0", "expr": "(thd0*sin(ph0)^2/sin(theta)^2)", "unit": "rad/s", "digits": 4}, {"label": "(b) φ̈ at t = 0 and φ̇ = 0, θ̇² sin φ cos φ + (g/L) sin φ", "expr": "((thd0*sin(ph0)^2/sin(theta)^2)^2*sin(theta)*cos(theta) + g*sin(theta)/L)", "unit": "rad/s²", "digits": 4}, {"label": "(c) Relative acceleration along e_r, −L(φ̇² + θ̇² sin²φ)", "expr": "-L*(thd0*sin(ph0)^2/sin(theta)^2)^2*sin(theta)^2", "unit": "m/s²", "digits": 4}, {"label": "(c) Relative acceleration along e_φ, L(φ̈ − θ̇² sin φ cos φ)", "expr": "L*(((thd0*sin(ph0)^2/sin(theta)^2)^2*sin(theta)*cos(theta) + g*sin(theta)/L) - (thd0*sin(ph0)^2/sin(theta)^2)^2*sin(theta)*cos(theta))", "unit": "m/s²", "digits": 4}, {"label": "(d) T = mL(φ̇² + θ̇² sin²φ) − mg cos φ at t = 0 (negative: the cord is slack)", "expr": "m*L*(thd0*sin(ph0)^2/sin(theta)^2)^2*sin(theta)^2 - m*g*cos(theta)", "unit": "N", "digits": 4}, {"label": "Height of P above A, L cos φ, read from the drawing", "expr": "zG", "unit": "m", "digits": 4}, {"label": "(a) Least effective gravity g − aω² (g_e = g − aω² sin ωt)", "expr": "g - aA*wA^2", "unit": "m/s²", "digits": 4}, {"label": "Hanging reading, T(0) = 2mg/√3", "expr": "2*m*g/sqrt(3)", "unit": "N", "digits": 4}]}

---

