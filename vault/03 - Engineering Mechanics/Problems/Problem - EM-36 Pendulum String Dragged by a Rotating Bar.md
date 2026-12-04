---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-36
title: "Problem 36: Pendulum String Dragged by a Rotating Bar"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 36: Pendulum String Dragged by a Rotating Bar"
heading_solution: "Problem 36: Pendulum String Dragged by a Rotating Bar"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 36: Pendulum String Dragged by a Rotating Bar

## Statement

A heavy point particle $P$ with mass $m$ hanging from a fixed point $A$ on the ceiling with a massless string of constant length $L$. The particle is initially at rest. A bar $b$ rotates about its center $O$ in a horizontal plane at a distance $h$ from the ceiling, with a known, constant angular velocity $\omega$. The horizontal distance between $O$ and $A$ is $R$. At time $t = 0$, the bar collides with the string and drags it along its motion. The string slides over the bar without friction. We call $C$ the instantaneous point of contact of the string with the bar. We define a reference frame $S_1$ that rotates with the bar as shown in the figure. We call $\xi$ the distance between $O$ and $C$; $\ell$ the length of the string segment between $C$ and $P$; $\theta$ the angle between the vertical plane $Ox_1z_1$ and the plane defined by the bar and $P$; and $\varphi$ the angle formed between the string segment $CP$ and the bar. You are asked to study only the part of the motion in which the string remains tense and in contact with the bar.

![[attachments/EM/T5-P36-figure.png]]
*Figure: Left, before the impact (t negative): bar b rotating with ω about O in the horizontal plane x1y1, ceiling point A at height h above that plane and horizontal distance R from O, P hanging below A. Right, after the impact (t positive): frame S1 = Ox1y1z1 attached to the bar, contact point C at distance ξ from O, string A–C–P with segment CP of length ℓ at angle φ from the bar, θ the angle of the plane bar–P from the vertical; gravity g downward Source: Problems.pdf, p. 24.*

* **(a)** Write down the position and velocity of point $A$ in $S_1$ as a function of time.
* **(b)** Obtain a general expression for the position, velocity, and acceleration of $P$ in $S_1$ as a function of $\xi$, $\ell$, $\theta$, $\varphi$, their derivatives, and time.
* **(c)** Express $AC$, $\ell$, and $\varphi$ as a function of $\xi$ and time.
* **(d)** Identify and express all the forces acting on $P$.
* **(e)** Write down a set of second order differential equations for the evolution of the unknowns of the problem.
* **(f)** Compute the initial conditions for the previous equations at $t = 0$.
* **(g)** Is the mechanical energy of the particle conserved in time? Justify your answer.
* **(h)** If/when the string separates from the bar, express the geometric condition as a relation between $\theta$ and and [sic] time.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ hangs at rest from the ceiling point $A$ by a string of length $L$. A bar turning at the constant rate $\omega$ about the vertical through its centre $O$, in a horizontal plane a distance $h$ below the ceiling, hits the string at the start and drags it; the string slides on the bar without friction, over the contact point $C$ (Problems.pdf, p. 24). The statement asks for the position and velocity of $A$ in the bar frame $S_1$, the position, velocity and acceleration of $P$ there, the length $AC$, $\ell$ and $\varphi$ in terms of $\xi$ and time, the forces on $P$, the equations of motion, their initial conditions, whether the energy is conserved, and the condition of separation. The bar is at rest in $S_1$, so the solution works there, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $O$ the centre of the bar (fixed), $\mathbf k_0$ vertical, up, $\mathbf i_0$ horizontal from $O$ towards the point $A'$ of the plane of the bar directly below $A$ |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$, attached to the bar: $\mathbf i_1$ along the bar, $\mathbf k_1 = \mathbf k_0$, $\mathbf j_1 = \mathbf k_1\times\mathbf i_1$; at $t = 0$ the bar lies along $\mathbf i_0$ (it hits the string at that instant), so $S_1$ coincides with $S_0$ then |
| Sense of rotation | read from the left drawing: before the impact $A'$ lies at positive $x_1$ and positive $y_1$, so the bar turns from $\mathbf i_1$ towards $\mathbf j_1$: angular velocity $+\omega\,\mathbf k_1$ (the Coriolis force of the key implies the same sign) |
| String basis | $\mathcal B_2 = \{\mathbf e_{CP}, \mathbf e_\theta, \mathbf e_\varphi\}$, with $\mathbf e_{CP}$ from $C$ to $P$ (deduced below) |
| Coordinates | $\xi$ (distance $OC$ along the bar), $\ell$ (length $CP$), $\theta$ (angle between the vertical plane $Ox_1z_1$ and the plane bar–$P$, from the downward vertical; positive towards negative $y_1$, the sign of the key), $\varphi$ (angle between $\overrightarrow{CP}$ and the bar, in $(0, \pi)$) |
| Constraints | constant string length, $AC + \ell = L$; frictionless contact (equal angles of the two segments with the bar, part (c)); string tense and in contact with the bar (the stage studied) |
| Degrees of freedom | the particle moves in space with one constraint (the string), so 3 minus 1: 2, taken as $\xi(t)$ and $\theta(t)$; $\ell$ and $\varphi$ are functions of $\xi$ and $t$ (part (c)) |
| Data | $m$ [kg], $L$ [m], $h$ [m], $R$ [m] (horizontal distance $OA$), $\omega$ [rad s$^{-1}$], $g$ [m s$^{-2}$] |
| Auxiliary symbol | $D$, the length $AC$ [m] |
| Unknowns | $\xi(t)$, $\theta(t)$ and the tension $T(t) \gt 0$ |
| Applied forces | weight $-mg\,\mathbf k_1$; string pull $-T\,\mathbf e_{CP}$ (the bar touches the string, not $P$) |
| Inertia forces (in $S_1$) | centrifugal and Coriolis; no origin or Euler terms ($O$ fixed, $\omega$ constant) (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial; uniform gravity; massless inextensible string; thin bar, long enough for $C$ to stay on it; no friction at $C$; $\omega$ imposed whatever the string does; $L \gt h$ |
| Readings | (1) "Separates" (part (h)) is read as the string straightening, so that the bar no longer bends it; the other way to lose contact, $C$ sliding off the end of the bar, is the condition that $\xi$ reaches the half-length of the bar, not a relation between $\theta$ and time. (2) No impulse at the impact: the string is perpendicular to the bar there, so its path length changes only to second order (part (f)) |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p36-top-view.svg]]

> [!derivation] Basis of the bar: rotation by omega t about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf k_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf j_0$, the cross product of $\mathbf k_0$ and $\mathbf i_0$, points up the page (thumb towards the reader, the fingers turn $\mathbf i_0$ counterclockwise by a quarter turn). The bar turns counterclockwise. $\mathbf i_1$ is $\mathbf i_0$ turned by $\omega t$: hypotenuse 1, adjacent leg $\cos\omega t$ along $\mathbf i_0$, opposite leg $\sin\omega t$ along plus $\mathbf j_0$. $\mathbf j_1$ is $\mathbf j_0$ turned by the same angle; the counterclockwise turn carries its tip to the left, so its opposite leg $\sin\omega t$ lies along minus $\mathbf i_0$ (the minus sign).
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
> **Meaning:** the matrix of Eq. 1.20 with the angle $\omega t$; the vertical is common to both frames.

![[attachments/EM-SOL/p36-anchor-top.svg]]

> [!derivation] Position of the anchor A in S1
> **Law:** right triangle in the plane of the bar; components through the transposed matrix
> **Source:** Notes.pdf, Eq. 1.12; Notes.pdf, Eq. 1.14; Problems.pdf, p. 24
>
> In the same view, $A'$ is at the distance $R$ from $O$ along $\mathbf i_0$, that is, the angle $\omega t$ behind the bar (clockwise from $\mathbf i_1$). Let $F$ be the foot of the perpendicular from $A'$ to the line of the bar: in the right triangle $OFA'$ (right angle at $F$) the hypotenuse is $OA'$, of length $R$; the leg adjacent to $\omega t$, $OF$, has length $R\cos\omega t$ along plus $\mathbf i_1$; the opposite leg $FA'$ has length $R\sin\omega t$ along minus $\mathbf j_1$, because $A'$ lies on the clockwise side of the bar. $A$ is a height $h$ above $A'$.
>
> $$\begin{aligned}
> \mathbf r_1^A &= \overrightarrow{OF} + \overrightarrow{FA'} + \overrightarrow{A'A} = R\cos\omega t\,\mathbf i_1 - R\sin\omega t\,\mathbf j_1 + h\,\mathbf k_1 \quad &\text{(the legs, with their directions)} \\
> [{}_0R_1]^T\begin{pmatrix} R \cr 0 \cr h \end{pmatrix} &= \begin{pmatrix} \cos\omega t\cdot R + \sin\omega t\cdot 0 + 0\cdot h \cr -\sin\omega t\cdot R + \cos\omega t\cdot 0 + 0\cdot h \cr 0 + 0 + 1\cdot h \end{pmatrix} = \begin{pmatrix} R\cos\omega t \cr -R\sin\omega t \cr h \end{pmatrix} \quad &\text{(check: Eq. 1.14, rows of the transpose times $\mathbf r_0^A$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^A = R\cos\omega t\,\mathbf i_1 - R\sin\omega t\,\mathbf j_1 + h\,\mathbf k_1}$$
>
> **Units:** $[R\cos\omega t] = [h] = [\mathrm{L}]$
> **Meaning:** seen from the bar, the anchor turns backwards on a circle of radius $R$ at the height $h$.

![[attachments/EM-SOL/p36-bar-view.svg]]

> [!derivation] Plane bar–P: rotation by theta about the bar
> **Law:** right triangle in the view along the bar; derivative of a unit vector with respect to its angle; relation with the standard azimuth
> **Source:** Notes.pdf, Eq. 1.18; Notes.pdf, Eq. 2.24; Problems.pdf, p. 24
>
> View along the bar, with $\mathbf i_1$ out of the paper (⊙) at $C$ and $\mathbf k_1$ up; then $\mathbf j_1$, the cross product of $\mathbf k_1$ and $\mathbf i_1$, points to the right (fingers from $\mathbf k_1$, up, towards $\mathbf i_1$, towards the reader; the thumb points right). The plane bar–$P$ contains the line of sight, so it is seen as a line through $C$, at the angle $\theta$ from the downward vertical, towards the left (negative $y_1$) for positive $\theta$. Its unit vector $\mathbf u$, from $C$ towards the side of $P$, is the hypotenuse of the shaded right triangle: adjacent leg $\cos\theta$ along minus $\mathbf k_1$, opposite leg $\sin\theta$ along minus $\mathbf j_1$ (both minus signs: down and to the left). The standard azimuth $\chi$ about $\mathbf i_1$ is measured from $\mathbf j_1$ towards $\mathbf k_1$; $\theta$ is measured from minus $\mathbf k_1$ in the opposite sense, so $\chi$ is minus the sum of $\theta$ and a quarter turn.
>
> $$\begin{aligned}
> \mathbf u &= -\sin\theta\,\mathbf j_1 - \cos\theta\,\mathbf k_1 \quad &\text{(the two legs)} \\
> \mathbf e_\theta &= \frac{d\mathbf u}{d\theta} = -\cos\theta\,\mathbf j_1 + \sin\theta\,\mathbf k_1, \quad \mathbf u\cdot\mathbf e_\theta = \sin\theta\cos\theta - \cos\theta\sin\theta = 0 \quad &\text{(derivative of each component; orthogonal, unit)} \\
> \cos\chi &= \cos\left(\theta + \tfrac{\pi}{2}\right) = \cos\theta\cos\tfrac{\pi}{2} - \sin\theta\sin\tfrac{\pi}{2} = -\sin\theta \quad &\text{($\chi = -\theta - \pi/2$; cosine even)} \\
> \sin\chi &= -\sin\left(\theta + \tfrac{\pi}{2}\right) = -\left(\sin\theta\cos\tfrac{\pi}{2} + \cos\theta\sin\tfrac{\pi}{2}\right) = -\cos\theta \quad &\text{(sine odd)}
> \end{aligned}$$
>
> $$\boxed{\mathbf u = -\sin\theta\,\mathbf j_1 - \cos\theta\,\mathbf k_1 = \cos\chi\,\mathbf j_1 + \sin\chi\,\mathbf k_1, \qquad \mathbf e_\theta = -\cos\theta\,\mathbf j_1 + \sin\theta\,\mathbf k_1}$$
>
> **Units:** dimensionless
> **Meaning:** at zero $\theta$ the plane bar–$P$ is the vertical plane $Ox_1z_1$ and $\mathbf u$ points straight down: the hanging position.

![[attachments/EM-SOL/p36-string-plane.svg]]

> [!derivation] String basis and position of P
> **Law:** right triangle in the true view of the plane bar–$P$; partial derivatives of a unit vector; vector product; position through the contact point
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 3.16; Problems.pdf, p. 24
>
> True view of the plane bar–$P$: the bar to the right, $\mathbf u$ down the page. Let $E$ be the foot of the perpendicular from $P$ to the bar: in the shaded right triangle $CEP$ (right angle at $E$) the hypotenuse is $CP$, of length $\ell$, the leg adjacent to $\varphi$ is $CE$, of length $\ell\cos\varphi$, along $\mathbf i_1$, and the opposite leg $EP$, of length $\ell\sin\varphi$, is along $\mathbf u$. The determinant is expanded along its first row, with the cofactor signs plus, minus, plus.
>
> $$\begin{aligned}
> \mathbf e_{CP} &= \cos\varphi\,\mathbf i_1 + \sin\varphi\,\mathbf u = \cos\varphi\,\mathbf i_1 - \sin\varphi\sin\theta\,\mathbf j_1 - \sin\varphi\cos\theta\,\mathbf k_1 \quad &\text{(the two legs over $\ell$)} \\
> \mathbf e_\varphi &= \frac{\partial\mathbf e_{CP}}{\partial\varphi} = -\sin\varphi\,\mathbf i_1 + \cos\varphi\,\mathbf u = -\sin\varphi\,\mathbf i_1 - \cos\varphi\sin\theta\,\mathbf j_1 - \cos\varphi\cos\theta\,\mathbf k_1 \quad &\text{(derivative in $\varphi$)} \\
> \frac{\partial\mathbf e_{CP}}{\partial\theta} &= \sin\varphi\,\frac{d\mathbf u}{d\theta} = \sin\varphi\,\mathbf e_\theta \quad &\text{(only $\mathbf u$ depends on $\theta$)} \\
> \det[{}_1R_2] &= (+1)\cos\varphi\left(\cos\varphi\cos^2\theta + \cos\varphi\sin^2\theta\right) - 0 + (+1)\left(-\sin\varphi\right)\left(-\sin\varphi\sin^2\theta - \sin\varphi\cos^2\theta\right) = 1 \quad &\text{(columns $\mathbf e_{CP}, \mathbf e_\theta, \mathbf e_\varphi$; first row)} \\
> \mathbf e_{CP}\cdot\mathbf e_\varphi &= -\cos\varphi\sin\varphi + \sin\varphi\cos\varphi\left(\sin^2\theta + \cos^2\theta\right) = 0, \quad \mathbf e_{CP}\cdot\mathbf e_\theta = \sin\varphi\sin\theta\cos\theta - \sin\varphi\cos\theta\sin\theta = 0 \quad &\text{(orthogonal)} \\
> \mathbf r_1^P &= \overrightarrow{OC} + \overrightarrow{CP} = \xi\,\mathbf i_1 + \ell\,\mathbf e_{CP} \quad &\text{(through the contact point)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} [{}_1R_2] = \begin{pmatrix} \cos\varphi & 0 & -\sin\varphi \cr -\sin\varphi\sin\theta & -\cos\theta & -\cos\varphi\sin\theta \cr -\sin\varphi\cos\theta & \sin\theta & -\cos\varphi\cos\theta \end{pmatrix}, \quad \det[{}_1R_2] = 1, \quad \mathbf e_{CP}\times\mathbf e_\theta = \mathbf e_\varphi \cr \mathbf r_1^P = \left(\xi + \ell\cos\varphi\right)\mathbf i_1 - \ell\sin\varphi\sin\theta\,\mathbf j_1 - \ell\sin\varphi\cos\theta\,\mathbf k_1 \end{gathered}}$$
>
> **Units:** $[\xi] = [\ell] = [\mathrm{L}]$; the unit vectors are dimensionless
> **Meaning:** $C$ plays the role of a moving centre of spherical coordinates: $\ell$ is the radius, $\varphi$ the angle from the bar and $\theta$ the azimuth about the bar.

> [!derivation] Derivatives of the string basis in S1
> **Law:** chain rule on unit vectors that depend on two angles; $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ constant in $S_1$
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.7
>
> $$\begin{aligned}
> \frac{\partial\mathbf e_\varphi}{\partial\varphi} &= -\cos\varphi\,\mathbf i_1 - \sin\varphi\,\mathbf u = -\mathbf e_{CP}, \quad \frac{\partial\mathbf e_\varphi}{\partial\theta} = \cos\varphi\,\mathbf e_\theta \quad &\text{(component by component)} \\
> \frac{d\mathbf e_\theta}{d\theta} &= \sin\theta\,\mathbf j_1 + \cos\theta\,\mathbf k_1 = -\mathbf u = -\left(\sin\varphi\,\mathbf e_{CP} + \cos\varphi\,\mathbf e_\varphi\right) \quad &\text{($\sin\varphi\,\mathbf e_{CP} + \cos\varphi\,\mathbf e_\varphi = \mathbf u$)} \\
> \left.\frac{d\mathbf e_{CP}}{dt}\right|_1 &= \frac{\partial\mathbf e_{CP}}{\partial\varphi}\dot\varphi + \frac{\partial\mathbf e_{CP}}{\partial\theta}\dot\theta = \dot\varphi\,\mathbf e_\varphi + \dot\theta\sin\varphi\,\mathbf e_\theta \quad &\text{(chain rule)} \\
> \left.\frac{d\mathbf e_\varphi}{dt}\right|_1 &= -\dot\varphi\,\mathbf e_{CP} + \dot\theta\cos\varphi\,\mathbf e_\theta, \quad \left.\frac{d\mathbf e_\theta}{dt}\right|_1 = -\dot\theta\left(\sin\varphi\,\mathbf e_{CP} + \cos\varphi\,\mathbf e_\varphi\right) \quad &\text{(chain rule)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_{CP} = \dot\varphi\,\mathbf e_\varphi + \dot\theta\sin\varphi\,\mathbf e_\theta, \quad \dot{\mathbf e}_\varphi = -\dot\varphi\,\mathbf e_{CP} + \dot\theta\cos\varphi\,\mathbf e_\theta, \quad \dot{\mathbf e}_\theta = -\dot\theta\left(\sin\varphi\,\mathbf e_{CP} + \cos\varphi\,\mathbf e_\varphi\right) \quad (\text{in } S_1)}$$
>
> **Units:** $[\dot\varphi] = [\dot\theta] = [\mathrm{T^{-1}}]$
> **Meaning:** the string basis turns with the rates of the two angles, as a spherical basis does.

### Kinematics

> [!derivation] Motion of the bar frame and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \mathbf 0, \quad \mathbf v_0^O = \mathbf a_0^O = \mathbf 0 \quad &\text{(rotation about the fixed vertical through $O$; $\omega$ constant)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \omega\,\mathbf k_1\times\mathbf i_1 = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \omega\,\mathbf k_1\times\mathbf j_1 = -\omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(\cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0\right) &= -\omega\sin\omega t\,\mathbf i_0 + \omega\cos\omega t\,\mathbf j_0 = \omega\,\mathbf j_1 \quad &\text{(check: chain rule)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \omega\,\mathbf k_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0}$$
>
> **Units:** $[\omega] = [\mathrm{T^{-1}}]$
> **Meaning:** in $S_1$ the bar is a fixed line; in $S_0$ its basis turns at the constant rate.

#### (a) Position and velocity of A in S1

> [!derivation] Velocity of the anchor seen from the bar
> **Law:** time derivative in $S_1$; check with the composition of velocities for a point fixed in $S_0$
> **Source:** Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.26; Problems.pdf, p. 24
>
> $$\begin{aligned}
> \mathbf v_1^A &= \left.\frac{d\mathbf r_1^A}{dt}\right|_1 = -R\omega\sin\omega t\,\mathbf i_1 - R\omega\cos\omega t\,\mathbf j_1 \quad &\text{(chain rule on $\cos\omega t$ and $\sin\omega t$; $h$ constant)} \\
> \boldsymbol\omega_{10}\times\mathbf r_1^A &= \omega\,\mathbf k_1\times\left(R\cos\omega t\,\mathbf i_1 - R\sin\omega t\,\mathbf j_1 + h\,\mathbf k_1\right) = R\omega\cos\omega t\,\mathbf j_1 + R\omega\sin\omega t\,\mathbf i_1 \quad &\text{($\mathbf k_1\times\mathbf i_1 = \mathbf j_1$, $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)} \\
> \mathbf v_0^A &= \mathbf v_0^O + \mathbf v_1^A + \boldsymbol\omega_{10}\times\mathbf r_1^A = \mathbf 0 \quad &\text{(Eq. 3.26: $A$ is fixed in $S_0$, as it must be)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^A = R\cos\omega t\,\mathbf i_1 - R\sin\omega t\,\mathbf j_1 + h\,\mathbf k_1, \qquad \mathbf v_1^A = -R\omega\sin\omega t\,\mathbf i_1 - R\omega\cos\omega t\,\mathbf j_1}$$
>
> **Units:** $[R\omega] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** in $S_1$ the anchor goes round its circle with the angular velocity minus $\omega$ about the vertical: the end of the string moves in the frame of the bar.

#### (b) Position, velocity and acceleration of P in S1

> [!derivation] Relative velocity and relative acceleration of P
> **Law:** time derivatives in $S_1$; product rule; derivatives of the string basis
> **Source:** Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Problems.pdf, p. 24
>
> $$\begin{aligned}
> \mathbf v_1^P &= \dot\xi\,\mathbf i_1 + \dot\ell\,\mathbf e_{CP} + \ell\left(\dot\varphi\,\mathbf e_\varphi + \dot\theta\sin\varphi\,\mathbf e_\theta\right) \quad &\text{(product rule on $\ell\,\mathbf e_{CP}$)} \\
> \frac{d}{dt}\left(\dot\ell\,\mathbf e_{CP}\right) &= \ddot\ell\,\mathbf e_{CP} + \dot\ell\dot\varphi\,\mathbf e_\varphi + \dot\ell\dot\theta\sin\varphi\,\mathbf e_\theta \quad &\text{(product rule)} \\
> \frac{d}{dt}\left(\ell\dot\varphi\,\mathbf e_\varphi\right) &= \left(\dot\ell\dot\varphi + \ell\ddot\varphi\right)\mathbf e_\varphi - \ell\dot\varphi^2\,\mathbf e_{CP} + \ell\dot\varphi\dot\theta\cos\varphi\,\mathbf e_\theta \quad &\text{(product rule)} \\
> \frac{d}{dt}\left(\ell\dot\theta\sin\varphi\,\mathbf e_\theta\right) &= \left(\dot\ell\dot\theta\sin\varphi + \ell\ddot\theta\sin\varphi + \ell\dot\theta\dot\varphi\cos\varphi\right)\mathbf e_\theta - \ell\dot\theta^2\sin\varphi\left(\sin\varphi\,\mathbf e_{CP} + \cos\varphi\,\mathbf e_\varphi\right) \quad &\text{(product rule on three factors)} \\
> \mathbf a_1^P &= \ddot\xi\,\mathbf i_1 + \text{the three lines above, collected along } \mathbf e_{CP},\ \mathbf e_\varphi,\ \mathbf e_\theta \quad &\text{(sum)} \\
> v_x &= \dot\xi + \dot\ell\cos\varphi - \ell\dot\varphi\sin\varphi \quad &\text{(derivative of the first component of $\mathbf r_1^P$; product and chain rules)} \\
> v_y &= -\left(\dot\ell\sin\varphi\sin\theta + \ell\dot\varphi\cos\varphi\sin\theta + \ell\dot\theta\sin\varphi\cos\theta\right) \quad &\text{(second component)} \\
> v_z &= -\left(\dot\ell\sin\varphi\cos\theta + \ell\dot\varphi\cos\varphi\cos\theta - \ell\dot\theta\sin\varphi\sin\theta\right) \quad &\text{(third component)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_1^P = \xi\,\mathbf i_1 + \ell\,\mathbf e_{CP}, \qquad \mathbf v_1^P = \dot\xi\,\mathbf i_1 + \dot\ell\,\mathbf e_{CP} + \ell\dot\varphi\,\mathbf e_\varphi + \ell\dot\theta\sin\varphi\,\mathbf e_\theta, \cr \mathbf a_1^P = \ddot\xi\,\mathbf i_1 + \left(\ddot\ell - \ell\dot\varphi^2 - \ell\dot\theta^2\sin^2\varphi\right)\mathbf e_{CP} + \left(\ell\ddot\varphi + 2\dot\ell\dot\varphi - \ell\dot\theta^2\sin\varphi\cos\varphi\right)\mathbf e_\varphi + \left(\ell\ddot\theta\sin\varphi + 2\dot\ell\dot\theta\sin\varphi + 2\ell\dot\theta\dot\varphi\cos\varphi\right)\mathbf e_\theta \end{gathered}}$$
>
> **Units:** $[\dot\xi] = [\ell\dot\varphi] = [\mathrm{L\,T^{-1}}]$; $[\ddot\xi] = [\ell\dot\theta^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the acceleration along the bar of the moving centre $C$ plus the spherical acceleration about it; the components of the velocity in $\mathcal B_1$ are listed in the last three rows.

> [!derivation] Absolute acceleration of P: centripetal and Coriolis terms
> **Law:** time derivative in $S_0$ of a vector written in the turning basis; product rule
> **Source:** Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> Write the position in $\mathcal B_1$ as $x\,\mathbf i_1 + y\,\mathbf j_1 + z\,\mathbf k_1$, with the components of the boxed position; their time derivatives are $v_x$, $v_y$, $v_z$.
>
> $$\begin{aligned}
> \mathbf v_0^P &= \dot x\,\mathbf i_1 + \dot y\,\mathbf j_1 + \dot z\,\mathbf k_1 + x\,\omega\,\mathbf j_1 - y\,\omega\,\mathbf i_1 = \mathbf v_1^P + \omega\left(x\,\mathbf j_1 - y\,\mathbf i_1\right) \quad &\text{(product rule; derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> \left.\frac{d\mathbf v_1^P}{dt}\right|_0 &= \mathbf a_1^P + \omega\left(v_x\,\mathbf j_1 - v_y\,\mathbf i_1\right) \quad &\text{(product rule; the turning of $\mathbf i_1$, $\mathbf j_1$ inside $\mathbf v_1^P$)} \\
> \left.\frac{d}{dt}\right|_0\left[\omega\left(x\,\mathbf j_1 - y\,\mathbf i_1\right)\right] &= \omega\left(v_x\,\mathbf j_1 - v_y\,\mathbf i_1\right) + \omega^2\left(-x\,\mathbf i_1 - y\,\mathbf j_1\right) \quad &\text{(product rule; derivatives of $\mathbf j_1$, $\mathbf i_1$)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P &= 2\omega\,\mathbf k_1\times\left(v_x\,\mathbf i_1 + v_y\,\mathbf j_1 + v_z\,\mathbf k_1\right) = 2\omega\left(v_x\,\mathbf j_1 - v_y\,\mathbf i_1\right) \quad &\text{(the two equal terms: Coriolis)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \omega\,\mathbf k_1\times\omega\left(x\,\mathbf j_1 - y\,\mathbf i_1\right) = -\omega^2\left(x\,\mathbf i_1 + y\,\mathbf j_1\right) \quad &\text{(the last term: centripetal)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = \mathbf a_1^P - \omega^2\left(x\,\mathbf i_1 + y\,\mathbf j_1\right) + 2\omega\left(v_x\,\mathbf j_1 - v_y\,\mathbf i_1\right)}$$
>
> **Units:** $[\omega^2x] = [\omega v_x] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the centripetal term points horizontally to the axis of the bar; the Coriolis term is horizontal and normal to the horizontal part of the relative velocity.

#### (c) AC, l and phi as functions of xi and time

> [!derivation] Length AC and length l
> **Law:** distance between two points; constant length of the string
> **Source:** Notes.pdf, Eq. 2.5; Problems.pdf, p. 24
>
> $$\begin{aligned}
> \overrightarrow{AC} &= \mathbf r_1^C - \mathbf r_1^A = \left(\xi - R\cos\omega t\right)\mathbf i_1 + R\sin\omega t\,\mathbf j_1 - h\,\mathbf k_1 \quad &\text{($\mathbf r_1^C = \xi\,\mathbf i_1$; part (a))} \\
> D^2 &= \left(\xi - R\cos\omega t\right)^2 + R^2\sin^2\omega t + h^2 = \xi^2 - 2R\xi\cos\omega t + R^2\left(\cos^2\omega t + \sin^2\omega t\right) + h^2 \quad &\text{(square expanded)} \\
> \ell &= L - D \quad &\text{(string of constant length)}
> \end{aligned}$$
>
> $$\boxed{AC = D = \sqrt{\xi^2 - 2R\xi\cos\omega t + R^2 + h^2}, \qquad \ell = L - \sqrt{\xi^2 - 2R\xi\cos\omega t + R^2 + h^2}}$$
>
> **Units:** $[D] = [\ell] = [\mathrm{L}]$
> **Meaning:** the cosine law in the triangle $OA'C$ plus the height: as the anchor falls behind the bar, $AC$ grows and the hanging part shortens.

![[attachments/EM-SOL/p36-contact.svg]]

> [!derivation] Angle phi from the frictionless contact
> **Law:** equilibrium of the massless piece of string at $C$; smooth contact: the bar pushes normal to itself
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Eq. 6.16; Problems.pdf, p. 24
>
> Without friction the tension is the same on both sides of $C$. The piece of string at $C$ is massless, so the two pulls and the push $\mathbf N_b$ of the bar add up to zero, and $\mathbf N_b$ has no component along the bar.
>
> $$\begin{aligned}
> T\,\mathbf e_{CA} + T\,\mathbf e_{CP} + \mathbf N_b &= \mathbf 0, \quad \mathbf N_b\cdot\mathbf i_1 = 0 \quad &\text{(equilibrium; smooth bar)} \\
> \mathbf e_{CP}\cdot\mathbf i_1 &= -\mathbf e_{CA}\cdot\mathbf i_1 = \frac{\overrightarrow{AC}\cdot\mathbf i_1}{D} \quad &\text{(projection on $\mathbf i_1$; $\mathbf e_{CA} = -\overrightarrow{AC}/D$)} \\
> \cos\varphi &= \frac{\xi - R\cos\omega t}{D}, \quad \sin\varphi = \sqrt{1 - \cos^2\varphi} = \frac{\sqrt{R^2\sin^2\omega t + h^2}}{D} \quad &\text{($\varphi$ in $(0, \pi)$: positive sine; $D^2$ of the box above)}
> \end{aligned}$$
>
> $$\boxed{\varphi = \arccos\frac{\xi - R\cos\omega t}{\sqrt{\xi^2 - 2R\xi\cos\omega t + R^2 + h^2}}}$$
>
> **Units:** $[\cos\varphi] = [\mathrm{L}]/[\mathrm{L}] = [1]$
> **Meaning:** the two segments make equal angles with the bar, on opposite sides of the plane normal to it: the string passes over the bar like a light ray reflected by a mirror. The bar pushes the string only across itself.

> [!derivation] Partial derivatives of l and phi with respect to xi and t
> **Law:** implicit differentiation of the two relations of part (c); chain rule
> **Source:** Problems.pdf, p. 24
>
> $$\begin{aligned}
> 2D\frac{\partial D}{\partial\xi} &= 2\xi - 2R\cos\omega t \;\Rightarrow\; \frac{\partial D}{\partial\xi} = \cos\varphi, \quad \frac{\partial\ell}{\partial\xi} = -\cos\varphi \quad &\text{(derivative of $D^2$)} \\
> 2D\frac{\partial D}{\partial t} &= 2R\xi\omega\sin\omega t \;\Rightarrow\; \frac{\partial\ell}{\partial t} = -\frac{R\omega\xi\sin\omega t}{D} \quad &\text{(chain rule on $\cos\omega t$)} \\
> \dot\ell &= \frac{\partial\ell}{\partial\xi}\dot\xi + \frac{\partial\ell}{\partial t} = -\dot\xi\cos\varphi - \frac{R\omega\xi\sin\omega t}{D} \quad &\text{(chain rule)} \\
> -\sin\varphi\,\frac{\partial\varphi}{\partial\xi} &= \frac{\partial}{\partial\xi}\left(\frac{\xi - R\cos\omega t}{D}\right) = \frac{D - \left(\xi - R\cos\omega t\right)\cos\varphi}{D^2} = \frac{1 - \cos^2\varphi}{D} \quad &\text{(quotient rule)} \\
> \frac{\partial\varphi}{\partial\xi} &= -\frac{\sin\varphi}{D}, \quad \ddot\varphi = \frac{\partial\varphi}{\partial\xi}\ddot\xi + \left(\text{terms in } \xi,\ \dot\xi,\ t\right) \quad &\text{(chain rule twice: $\ddot\xi$ appears only through the first factor)}
> \end{aligned}$$
>
> $$\boxed{\dot\ell + \dot\xi\cos\varphi = -\frac{R\omega\xi\sin\omega t}{D}, \qquad \frac{\partial\ell}{\partial\xi} = -\cos\varphi, \qquad \frac{\partial\varphi}{\partial\xi} = -\frac{\sin\varphi}{D}}$$
>
> **Units:** $[R\omega\xi/D] = [\mathrm{L\,T^{-1}}]$; $[\partial\varphi/\partial\xi] = [\mathrm{L^{-1}}]$
> **Meaning:** the string pays out along $CP$ (the left side is the rate of the projection of the relative velocity on $\mathbf e_{CP}$) only because the anchor moves; with the anchor fixed in $S_1$ the right side would vanish.

### Forces and Equations of Motion

![[attachments/EM-SOL/p36-fbd.svg]]

#### (d) Forces acting on P

> [!derivation] Actual and inertia forces on P
> **Law:** weight; string pull along the string; inertia forces of a non-inertial frame
> **Source:** Notes.pdf, Eq. 4.62; [Lecture 5, Slide 28]; [Lecture 5, Slide 30]; Problems.pdf, p. 24
>
> $$\begin{aligned}
> \mathbf W &= -mg\,\mathbf k_1, \quad \mathbf T = -T\,\mathbf e_{CP} = -T\cos\varphi\,\mathbf i_1 + T\sin\varphi\sin\theta\,\mathbf j_1 + T\sin\varphi\cos\theta\,\mathbf k_1 \quad &\text{(weight; pull towards $C$, $T \gt 0$)} \\
> \mathbf F_A &= -m\,\mathbf a_0^O = \mathbf 0, \quad \mathbf F_E = -m\,\boldsymbol\alpha_{10}\times\mathbf r_1^P = \mathbf 0 \quad &\text{($O$ fixed; $\omega$ constant)} \\
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = m\omega^2\left(x\,\mathbf i_1 + y\,\mathbf j_1\right) \quad &\text{(composition box times $-m$)} \\
> \mathbf F_{COR} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = 2m\omega v_y\,\mathbf i_1 - 2m\omega v_x\,\mathbf j_1 \quad &\text{(composition box times $-m$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf W = -mg\,\mathbf k_1, \quad \mathbf T = -T\,\mathbf e_{CP}, \quad \mathbf F_C = m\omega^2\left(\xi + \ell\cos\varphi\right)\mathbf i_1 - m\omega^2\ell\sin\varphi\sin\theta\,\mathbf j_1, \cr \mathbf F_{COR} = -2m\omega\left(\dot\ell\sin\varphi\sin\theta + \ell\dot\varphi\cos\varphi\sin\theta + \ell\dot\theta\sin\varphi\cos\theta\right)\mathbf i_1 - 2m\omega\left(\dot\xi + \dot\ell\cos\varphi - \ell\dot\varphi\sin\varphi\right)\mathbf j_1 \end{gathered}}$$
>
> **Units:** $[mg] = [m\omega^2\xi] = [m\omega\dot\xi] = [T] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** two actual forces (weight and string) and two inertia forces, both horizontal: the centrifugal force away from the axis, the Coriolis force normal to the horizontal relative velocity.

#### (e) Equations of motion

> [!derivation] Projections of each force on the string basis
> **Law:** scalar products with the columns of $[{}_1R_2]$
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 4.63
>
> From the columns of $[{}_1R_2]$: the projections of $\mathbf i_1$ on $\mathbf e_{CP}$, $\mathbf e_\varphi$, $\mathbf e_\theta$ are the cosine, minus the sine and 0; those of $\mathbf j_1$ are $-\sin\varphi\sin\theta$, $-\cos\varphi\sin\theta$ and $-\cos\theta$; those of $\mathbf k_1$ are $-\sin\varphi\cos\theta$, $-\cos\varphi\cos\theta$ and $\sin\theta$. In the Coriolis projections the terms in $\dot\varphi$ cancel along $\mathbf e_\varphi$ and the terms in $\dot\ell$ cancel along $\mathbf e_{CP}$.
>
> $$\begin{aligned}
> \mathbf W\cdot\mathbf e_\theta &= -mg\sin\theta, \quad \mathbf W\cdot\mathbf e_\varphi = mg\cos\varphi\cos\theta, \quad \mathbf W\cdot\mathbf e_{CP} = mg\sin\varphi\cos\theta \quad &\text{(third row of $[{}_1R_2]$ times $-mg$)} \\
> \mathbf F_C\cdot\mathbf e_\theta &= m\omega^2\left(-y\cos\theta\right) = m\omega^2\ell\sin\varphi\sin\theta\cos\theta \quad &\text{($\mathbf i_1\cdot\mathbf e_\theta = 0$)} \\
> \mathbf F_C\cdot\mathbf e_\varphi &= m\omega^2\left(-x\sin\varphi - y\cos\varphi\sin\theta\right) = -m\omega^2\sin\varphi\left(\xi + \ell\cos\varphi - \ell\cos\varphi\sin^2\theta\right) = -m\omega^2\sin\varphi\left(\xi + \ell\cos\varphi\cos^2\theta\right) \quad &\text{($1 - \sin^2\theta = \cos^2\theta$)} \\
> \mathbf F_C\cdot\mathbf e_{CP} &= m\omega^2\left(x\cos\varphi - y\sin\varphi\sin\theta\right) = m\omega^2\left[\left(\xi + \ell\cos\varphi\right)\cos\varphi + \ell\sin^2\varphi\sin^2\theta\right] \quad &\text{(first column)} \\
> \mathbf F_{COR}\cdot\mathbf e_\theta &= -2m\omega v_x\left(-\cos\theta\right) = 2m\omega\cos\theta\left(\dot\xi + \dot\ell\cos\varphi - \ell\dot\varphi\sin\varphi\right) \quad &\text{(second column)} \\
> \mathbf F_{COR}\cdot\mathbf e_\varphi &= 2m\omega\left(-v_y\sin\varphi + v_x\cos\varphi\sin\theta\right) = 2m\omega\left[\sin\theta\left(\dot\ell + \dot\xi\cos\varphi\right) + \ell\dot\theta\sin^2\varphi\cos\theta\right] \quad &\text{($\sin^2\varphi + \cos^2\varphi = 1$)} \\
> \mathbf F_{COR}\cdot\mathbf e_{CP} &= 2m\omega\left(v_y\cos\varphi + v_x\sin\varphi\sin\theta\right) = 2m\omega\left[\sin\theta\left(\dot\xi\sin\varphi - \ell\dot\varphi\right) - \ell\dot\theta\sin\varphi\cos\varphi\cos\theta\right] \quad &\text{(first column)} \\
> \mathbf T\cdot\mathbf e_\theta &= \mathbf T\cdot\mathbf e_\varphi = 0, \quad \mathbf T\cdot\mathbf e_{CP} = -T \quad &\text{(string along $\mathbf e_{CP}$)} \\
> m\,\mathbf a_1^P\cdot\mathbf e_\varphi &= m\left(\ell\ddot\varphi + 2\dot\ell\dot\varphi - \ell\dot\theta^2\sin\varphi\cos\varphi - \ddot\xi\sin\varphi\right), \quad m\,\mathbf a_1^P\cdot\mathbf e_{CP} = m\left(\ddot\ell - \ell\dot\varphi^2 - \ell\dot\theta^2\sin^2\varphi + \ddot\xi\cos\varphi\right) \quad &\text{($\ddot\xi\,\mathbf i_1$ projected)}
> \end{aligned}$$
>
> $$\boxed{\text{every projection of } \mathbf W,\ \mathbf T,\ \mathbf F_C,\ \mathbf F_{COR} \text{ and } m\,\mathbf a_1^P \text{ on } \mathbf e_\theta,\ \mathbf e_\varphi,\ \mathbf e_{CP} \text{ as listed}}$$
>
> **Units:** every projection $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the tension appears only along $\mathbf e_{CP}$, so the two other projections are free of it.

> [!derivation] Two equations of motion and the tension
> **Law:** Newton's second law in a non-inertial frame projected on $\mathcal B_2$; elimination of $\ell$ and $\varphi$ through part (c)
> **Source:** Notes.pdf, Eq. 4.63; [Lecture 5, Slide 28]; Problems.pdf, p. 24
>
> Three scalar equations for the three unknowns $\xi$, $\theta$ and $T$. In the $\mathbf e_\varphi$ equation the second derivative of $\xi$ appears in $-\ddot\xi\sin\varphi$ and, through the chain rule of part (c), in $\ell\ddot\varphi$; their sum has a coefficient that does not vanish while the string is bent.
>
> $$\begin{aligned}
> \mathbf e_\theta:\ \ell\sin\varphi\,\ddot\theta + 2\dot\ell\dot\theta\sin\varphi + 2\ell\dot\theta\dot\varphi\cos\varphi &= -g\sin\theta + \omega^2\ell\sin\varphi\sin\theta\cos\theta + 2\omega\cos\theta\left(\dot\xi + \dot\ell\cos\varphi - \ell\dot\varphi\sin\varphi\right) \quad &\text{(divided by $m$)} \\
> \mathbf e_\varphi:\ \ell\ddot\varphi + 2\dot\ell\dot\varphi - \ddot\xi\sin\varphi - \ell\dot\theta^2\sin\varphi\cos\varphi &= g\cos\varphi\cos\theta - \omega^2\sin\varphi\left(\xi + \ell\cos\varphi\cos^2\theta\right) + 2\omega\left[\sin\theta\left(\dot\ell + \dot\xi\cos\varphi\right) + \ell\dot\theta\sin^2\varphi\cos\theta\right] \quad &\text{(divided by $m$)} \\
> \mathbf e_{CP}:\ m\left(\ddot\xi\cos\varphi + \ddot\ell - \ell\dot\varphi^2 - \ell\dot\theta^2\sin^2\varphi\right) &= -T + mg\sin\varphi\cos\theta + \mathbf F_C\cdot\mathbf e_{CP} + \mathbf F_{COR}\cdot\mathbf e_{CP} \quad &\text{(gives $T$)} \\
> \ell\,\frac{\partial\varphi}{\partial\xi}\ddot\xi - \sin\varphi\,\ddot\xi &= -\left(\frac{\ell}{D} + 1\right)\sin\varphi\,\ddot\xi = -\frac{L}{D}\sin\varphi\,\ddot\xi \quad &\text{(coefficient of $\ddot\xi$ in the $\mathbf e_\varphi$ equation; $\ell + D = L$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \ell\sin\varphi\,\ddot\theta + 2\dot\ell\dot\theta\sin\varphi + 2\ell\dot\theta\dot\varphi\cos\varphi = -g\sin\theta + \omega^2\ell\sin\varphi\sin\theta\cos\theta + 2\omega\cos\theta\left(\dot\xi + \dot\ell\cos\varphi - \ell\dot\varphi\sin\varphi\right) \cr \ell\ddot\varphi + 2\dot\ell\dot\varphi - \ddot\xi\sin\varphi - \ell\dot\theta^2\sin\varphi\cos\varphi = g\cos\varphi\cos\theta - \omega^2\sin\varphi\left(\xi + \ell\cos\varphi\cos^2\theta\right) + 2\omega\left[\sin\theta\left(\dot\ell + \dot\xi\cos\varphi\right) + \ell\dot\theta\sin^2\varphi\cos\theta\right] \cr T = -m\left(\ddot\xi\cos\varphi + \ddot\ell - \ell\dot\varphi^2 - \ell\dot\theta^2\sin^2\varphi\right) + mg\sin\varphi\cos\theta + m\omega^2\left[\left(\xi + \ell\cos\varphi\right)\cos\varphi + \ell\sin^2\varphi\sin^2\theta\right] + 2m\omega\left[\sin\theta\left(\dot\xi\sin\varphi - \ell\dot\varphi\right) - \ell\dot\theta\sin\varphi\cos\varphi\cos\theta\right] \end{gathered}}$$
>
> **Units:** every term of the first two lines $[\mathrm{L\,T^{-2}}]$; $[T] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** with $\ell$, $\varphi$ and their derivatives replaced by the functions of $\xi$, its rate and time of part (c), the first two lines are two second-order equations for $\xi$ and $\theta$ (the coefficients of their second derivatives, $\ell\sin\varphi$ and minus $L$ over $D$ times the sine, are not zero while the string is bent), with time present explicitly through the motion of the anchor. The third gives the tension; the solution holds while it stays positive.

### Answers and Checks

#### (f) Initial conditions at t equal to zero

> [!derivation] Initial position
> **Law:** geometry at the instant of the impact
> **Source:** Problems.pdf, p. 24
>
> At the start the bar lies along $\mathbf i_0$ and meets the vertical string at $A'$, directly below $A$; the particle hangs in the vertical plane $Ox_1z_1$.
>
> $$\begin{aligned}
> \xi(0) &= R, \quad D(0) = \sqrt{R^2 - 2R^2 + R^2 + h^2} = h, \quad \ell(0) = L - h \quad &\text{(part (c) at $t = 0$)} \\
> \cos\varphi(0) &= \frac{R - R}{h} = 0 \;\Rightarrow\; \varphi(0) = \tfrac{\pi}{2}, \quad \theta(0) = 0 \quad &\text{(string normal to the bar, hanging)} \\
> \mathbf e_{CP}(0) &= -\mathbf k_1, \quad \mathbf e_\varphi(0) = -\mathbf i_1, \quad \mathbf e_\theta(0) = -\mathbf j_1, \quad \mathbf r_1^P(0) = R\,\mathbf i_1 - \left(L - h\right)\mathbf k_1 \quad &\text{(columns of $[{}_1R_2]$ at these angles)}
> \end{aligned}$$
>
> $$\boxed{\xi(0) = R, \quad \theta(0) = 0 \qquad \left(\ell(0) = L - h,\ \varphi(0) = \tfrac{\pi}{2}\right)}$$
>
> **Units:** $[\xi] = [\ell] = [\mathrm{L}]$
> **Meaning:** the particle is a depth $L - h$ below the bar, that is $L$ below the anchor.

> [!derivation] Initial rates
> **Law:** continuity of the absolute velocity (no impulse); composition of velocities; the velocity of part (b) at the start
> **Source:** Notes.pdf, Eq. 3.26; Problems.pdf, p. 24
>
> The particle is at rest in $S_0$ just before the impact. The string meets the bar at a right angle, so its path length grows only to second order in time ($\dot\ell(0)$ is zero below) and no impulsive tension acts: the absolute velocity stays zero. The velocity of part (b) is written at the start before the components are matched.
>
> $$\begin{aligned}
> \mathbf v_1^P(0) &= \mathbf v_0^P(0) - \boldsymbol\omega_{10}\times\mathbf r_1^P(0) = \mathbf 0 - \omega\,\mathbf k_1\times\left[R\,\mathbf i_1 - \left(L - h\right)\mathbf k_1\right] = -\omega R\,\mathbf j_1 \quad &\text{(Eq. 3.26 with $\mathbf v_0^O$ zero)} \\
> \mathbf v_1^P(0) &= \dot\xi\,\mathbf i_1 + \dot\ell\left(-\mathbf k_1\right) + \left(L - h\right)\dot\varphi\left(-\mathbf i_1\right) + \left(L - h\right)\dot\theta\left(-\mathbf j_1\right) \quad &\text{(part (b) at $\varphi = \pi/2$, $\theta = 0$)} \\
> \mathbf k_1:\ \dot\ell(0) &= 0, \quad \text{and part (c): } \dot\ell(0) = -\dot\xi(0)\cos\tfrac{\pi}{2} - \frac{R\omega R\sin 0}{h} = 0 \quad &\text{(consistent)} \\
> \mathbf j_1:\ \left(L - h\right)\dot\theta(0) &= \omega R \;\Rightarrow\; \dot\theta(0) = \frac{\omega R}{L - h} \quad &\text{(sideways component)} \\
> \dot\varphi(0) &= \frac{\partial\varphi}{\partial\xi}\dot\xi + \frac{\partial\varphi}{\partial t} = -\frac{\sin\tfrac{\pi}{2}}{h}\dot\xi(0) + 0 = -\frac{\dot\xi(0)}{h} \quad &\text{(chain rule; $\partial\varphi/\partial t$ is zero at $t = 0$, from $\cos\varphi\,D = \xi - R\cos\omega t$)} \\
> \mathbf i_1:\ \dot\xi(0) - \left(L - h\right)\dot\varphi(0) &= \dot\xi(0)\left(1 + \frac{L - h}{h}\right) = \frac{L}{h}\dot\xi(0) = 0 \;\Rightarrow\; \dot\xi(0) = 0,\ \dot\varphi(0) = 0 \quad &\text{(component along the bar)}
> \end{aligned}$$
>
> $$\boxed{\xi(0) = R, \quad \dot\xi(0) = 0, \quad \theta(0) = 0, \quad \dot\theta(0) = \frac{\omega R}{L - h} \qquad \left(\dot\ell(0) = 0,\ \dot\varphi(0) = 0\right)}$$
>
> **Units:** $[\dot\theta(0)] = [\omega R/(L - h)] = [\mathrm{T^{-1}}]$
> **Meaning:** seen from the bar, the particle starts moving backwards with the speed of the point of the bar that hits the string, swinging about $C$ as a pendulum of length $L - h$; $\theta$ grows from zero towards the side of the anchor. The time derivative of $\varphi$ at fixed $\xi$ vanishes at the start because the derivative of the cosine of $\omega t$ is zero there.

#### (g) Is the mechanical energy of the particle conserved?

> [!derivation] Rate of the energy in S0 and in S1
> **Law:** power of the forces on the absolute and on the relative velocity; potentials of the weight and of the centrifugal force
> **Source:** Notes.pdf, Eq. 3.26; Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> In $S_0$ the weight has the potential $mgz$ and the only other force is the string pull. In $S_1$ the weight and the centrifugal force (constant rate, fixed axis) have potentials, the Coriolis force does no work, and again only the string pull is left. Let $E_0^P$ be one half of $m$ times the squared absolute speed plus $mgz$, and $E_1^P$ one half of $m$ times the squared relative speed plus $mgz$ minus one half of $m\omega^2(x^2 + y^2)$. The projection of the relative velocity on $\mathbf e_{CP}$ is $\dot\xi\cos\varphi + \dot\ell$.
>
> $$\begin{aligned}
> \frac{dE_1^P}{dt} &= \mathbf T\cdot\mathbf v_1^P = -T\left(\dot\xi\cos\varphi + \dot\ell\right) = \frac{TR\omega\xi\sin\omega t}{D} \quad &\text{(Eq. 4.29 in $S_1$; part (c))} \\
> \mathbf e_{CP}\cdot\omega\left(x\,\mathbf j_1 - y\,\mathbf i_1\right) &= \omega\left[-\left(\xi + \ell\cos\varphi\right)\sin\varphi\sin\theta + \ell\sin\varphi\sin\theta\cos\varphi\right] = -\omega\xi\sin\varphi\sin\theta \quad &\text{(the transport velocity of the composition box on $\mathbf e_{CP}$)} \\
> \frac{dE_0^P}{dt} &= \mathbf T\cdot\mathbf v_0^P = \mathbf T\cdot\mathbf v_1^P - T\,\mathbf e_{CP}\cdot\omega\left(x\,\mathbf j_1 - y\,\mathbf i_1\right) = T\omega\xi\left(\frac{R\sin\omega t}{D} + \sin\varphi\sin\theta\right) \quad &\text{(Eq. 4.29 in $S_0$)}
> \end{aligned}$$
>
> $$\boxed{\frac{dE_0^P}{dt} = T\omega\xi\left(\frac{R\sin\omega t}{D} + \sin\varphi\sin\theta\right) \ne 0, \qquad \frac{dE_1^P}{dt} = \frac{TR\omega\xi\sin\omega t}{D} \ne 0: \ \text{not conserved}}$$
>
> **Units:** $[T\omega\xi] = [\mathrm{M\,L^2\,T^{-3}}]$, a power
> **Meaning:** no. The string is a moving constraint: in $S_0$ the bar drags the bend of the string, in $S_1$ the anchor moves, and in both frames the tension works on the particle. While the anchor is behind the bar (the sine of $\omega t$ positive) and the string is tense, the energy in $S_1$ grows. The energy comes from the motor that keeps the rate of the bar constant (check box below).

#### (h) Separation of the string from the bar

> [!derivation] Geometric condition of separation
> **Law:** the bar pushes the string only while the string is bent at $C$; straight string: $A$, $C$ and $P$ collinear
> **Source:** Notes.pdf, Eq. 4.32; Problems.pdf, p. 24
>
> The push of the bar is minus $T$ times the sum of $\mathbf e_{CA}$ and $\mathbf e_{CP}$ (contact box); it vanishes when the string is straight, and beyond that instant the bend would have to reverse, which a bar pushing from one side cannot impose. The components along $\mathbf i_1$ of $\mathbf e_{CP}$ and of minus $\mathbf e_{CA}$ are already equal (contact box); the other two components are equated, with the sine of $\varphi$ from part (c).
>
> $$\begin{aligned}
> \mathbf e_{CP} &= -\mathbf e_{CA} = \frac{\overrightarrow{AC}}{D} \quad &\text{(straight string)} \\
> \mathbf j_1:\ -\sin\varphi\sin\theta &= \frac{R\sin\omega t}{D} \;\Rightarrow\; \sin\theta = -\frac{R\sin\omega t}{\sqrt{R^2\sin^2\omega t + h^2}} \quad &\text{($\sin\varphi\,D = \sqrt{R^2\sin^2\omega t + h^2}$)} \\
> \mathbf k_1:\ -\sin\varphi\cos\theta &= -\frac{h}{D} \;\Rightarrow\; \cos\theta = \frac{h}{\sqrt{R^2\sin^2\omega t + h^2}} \gt 0 \quad &\text{(vertical component)} \\
> \tan\theta &= \frac{\sin\theta}{\cos\theta} = -\frac{R\sin\omega t}{h} \quad &\text{(quotient)}
> \end{aligned}$$
>
> $$\boxed{\tan\theta = -\frac{R\sin\omega t}{h}, \qquad \theta_{sep}(t) = -\arctan\frac{R\sin\omega t}{h}}$$
>
> **Units:** $[R\sin\omega t/h] = [1]$
> **Meaning:** the string leaves the bar at the first instant at which the angle obtained from the equations of part (e) reaches this value. For the sine of $\omega t$ positive the value is negative: the particle must have swung forward, past the vertical plane of the bar, to the side opposite to the anchor, so that the straight line from $A$ through $C$ reaches it.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Anchor in $S_1$ | $\mathbf r_1^A = R\cos\omega t\,\mathbf i_1 - R\sin\omega t\,\mathbf j_1 + h\,\mathbf k_1$, $\mathbf v_1^A = -R\omega\sin\omega t\,\mathbf i_1 - R\omega\cos\omega t\,\mathbf j_1$ |
| (b) $P$ in $S_1$ | $\mathbf r_1^P = \xi\,\mathbf i_1 + \ell\,\mathbf e_{CP}$; $\mathbf v_1^P = \dot\xi\,\mathbf i_1 + \dot\ell\,\mathbf e_{CP} + \ell\dot\varphi\,\mathbf e_\varphi + \ell\dot\theta\sin\varphi\,\mathbf e_\theta$; $\mathbf a_1^P$ as boxed in part (b), with $\mathbf e_{CP}, \mathbf e_\theta, \mathbf e_\varphi$ the columns of $[{}_1R_2]$ |
| (c) $AC$, $\ell$, $\varphi$ | $AC = \sqrt{\xi^2 - 2R\xi\cos\omega t + R^2 + h^2}$, $\ell = L - AC$, $\cos\varphi = (\xi - R\cos\omega t)/AC$ |
| (d) Forces | $\mathbf W = -mg\,\mathbf k_1$, $\mathbf T = -T\,\mathbf e_{CP}$, $\mathbf F_C = m\omega^2(\xi + \ell\cos\varphi)\,\mathbf i_1 - m\omega^2\ell\sin\varphi\sin\theta\,\mathbf j_1$, $\mathbf F_{COR} = -2m\omega(\dot\ell\sin\varphi\sin\theta + \ell\dot\varphi\cos\varphi\sin\theta + \ell\dot\theta\sin\varphi\cos\theta)\,\mathbf i_1 - 2m\omega(\dot\xi + \dot\ell\cos\varphi - \ell\dot\varphi\sin\varphi)\,\mathbf j_1$; origin and Euler forces zero |
| (e) Equations | the $\mathbf e_\theta$ and $\mathbf e_\varphi$ equations of part (e), closed with part (c): two second-order equations for $\xi(t)$, $\theta(t)$; the $\mathbf e_{CP}$ equation gives $T$ |
| (f) Initial conditions | $\xi(0) = R$, $\dot\xi(0) = 0$, $\theta(0) = 0$, $\dot\theta(0) = \omega R/(L - h)$ (and $\ell(0) = L - h$, $\varphi(0) = \pi/2$, $\dot\ell(0) = \dot\varphi(0) = 0$) |
| (g) Energy | not conserved in $S_0$ nor in $S_1$: $dE_0^P/dt = T\omega\xi(R\sin\omega t/AC + \sin\varphi\sin\theta)$, $dE_1^P/dt = TR\omega\xi\sin\omega t/AC$ |
| (h) Separation | $\tan\theta = -R\sin\omega t/h$ (string straight); the other way to lose contact, $C$ reaching the end of the bar, is $\xi$ equal to the half-length of the bar |

**Check against the official key:** Problems.pdf, p. 75 prints only the centrifugal and the Coriolis forces; both coincide term by term with part (d) (box below). The rest is checked independently with the power of the bar on the string and with limiting cases.

> [!derivation] Comparison with the official key
> **Law:** term-by-term comparison
> **Source:** Problems.pdf, p. 75
>
> $$\begin{aligned}
> \text{key: } \mathbf F_{cent} &= m\omega^2\left(\xi + \ell\cos\varphi\right)\mathbf i_1 - m\omega^2\ell\sin\varphi\sin\theta\,\mathbf j_1 = \mathbf F_C \quad &\text{(part (d))} \\
> \text{key: } \mathbf F_{Cori} &= -2m\omega\left(\dot\ell\sin\varphi\sin\theta + \ell\dot\varphi\cos\varphi\sin\theta + \ell\dot\theta\sin\varphi\cos\theta\right)\mathbf i_1 - 2m\omega\left(\dot\xi + \dot\ell\cos\varphi - \ell\dot\varphi\sin\varphi\right)\mathbf j_1 = \mathbf F_{COR} \quad &\text{(part (d))}
> \end{aligned}$$
>
> $$\boxed{\text{both inertia forces coincide with the key}}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the agreement also confirms the reading of the sense of rotation and of the sign of $\theta$.

> [!derivation] Independent check: the energy comes from the bar
> **Law:** power of the push of the bar on the string at the moving contact point; the massless string transmits it to the particle
> **Source:** Notes.pdf, Eq. 3.26; Notes.pdf, Eq. 4.29
>
> The contact point moves in $S_0$ with the velocity of part (b) for a point at $\xi$ on the bar, $\dot\xi\,\mathbf i_1 + \omega\xi\,\mathbf j_1$; the push of the bar has no component along $\mathbf i_1$. The anchor is fixed, so the string receives power only at $C$, and a massless string passes it on to the particle.
>
> $$\begin{aligned}
> \mathbf N_b &= -T\left(\mathbf e_{CA} + \mathbf e_{CP}\right), \quad \mathbf e_{CA}\cdot\mathbf j_1 = -\frac{R\sin\omega t}{D}, \quad \mathbf e_{CP}\cdot\mathbf j_1 = -\sin\varphi\sin\theta \quad &\text{(contact box; part (c))} \\
> \mathbf N_b\cdot\left(\dot\xi\,\mathbf i_1 + \omega\xi\,\mathbf j_1\right) &= 0 - T\omega\xi\left(-\frac{R\sin\omega t}{D} - \sin\varphi\sin\theta\right) = T\omega\xi\left(\frac{R\sin\omega t}{D} + \sin\varphi\sin\theta\right) \quad &\text{(power of the bar)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N_b\cdot\mathbf v_0^C = \frac{dE_0^P}{dt}}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-3}}]$
> **Meaning:** the rate of the energy found in part (g) is exactly the power the bar puts into the string.

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]
>
> $$\begin{aligned}
> R \to 0:\quad \frac{dE_1^P}{dt} &\to 0 \quad &\text{(anchor on the axis, fixed in $S_1$: the energy in $S_1$ becomes a first integral)} \\
> h \to \infty:\quad \theta_{sep} &\to 0 \quad &\text{(very high ceiling: the string separates near the vertical plane of the bar)} \\
> \omega t = \pi:\quad \theta_{sep} &= 0 \quad &\text{(anchor straight across the bar)} \\
> \theta = 0,\ \varphi = \tfrac{\pi}{2}:\quad \mathbf e_{CP} &= \mathbf u = -\mathbf k_1 \quad &\text{(the hanging string)}
> \end{aligned}$$
>
> $$\boxed{R \to 0: \ E_1^P \text{ conserved}; \qquad h \to \infty \text{ or } \omega t = \pi: \ \theta_{sep} = 0}$$
>
> **Units:** dimensionless
> **Meaning:** each limit matches the picture of an anchor that moves in the frame of the bar and feeds energy into the pendulum.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Bar dragging the string: contact point C, the segment to A and the segment to P (Problem 36)", "intro": "The statement gives no numbers: sample values R = 1 m, h = 1 m, L = 2.2 m, ω = 1 rad/s, g = 9.81 m/s². The wire of the archetype is the bar, a horizontal arm through O turning about the vertical k0 with the frame slider ωt (zero at the impact); the dot P of the archetype is the contact point C and the slider q is its distance ξ from O. The first blue arrow goes from C to the ceiling point A, fixed at (R, 0, h) in S0; the second is the segment CP, drawn with θ held at zero (P in the vertical plane of the bar): θ is a second unknown that the archetype cannot carry. The default is the impact, ξ = R at ωt = 0, with the string vertical. The readouts are the geometric relations of part (c), the initial rate of part (f) and the separation angle of part (h) at the drawn ξ and ωt.", "params": {"wire": "horizontal", "hgt": 0, "Omega": 1.0, "qdot": 0, "qmin": 0, "qmax": 2, "extent": 1.2, "R": 1.0, "h": 1.0, "Ls": 2.2, "m": 1, "g": 9.81}, "defaults": {"psi": 0, "q": 1}, "sliders": {"psi": {"label": "Bar angle ωt", "min": 0, "max": 180}, "q": {"label": "Distance ξ of the contact point C from O (m)", "min": 0, "max": 2, "step": 0.01}}, "readouts": [{"label": "(a) A in S1 along i1, R cos ωt", "expr": "R*cos(psi)", "unit": "m", "digits": 4}, {"label": "(a) A in S1 along j1, −R sin ωt", "expr": "-R*sin(psi)", "unit": "m", "digits": 4}, {"label": "(c) AC = √(ξ² − 2Rξ cos ωt + R² + h²)", "expr": "sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2)", "unit": "m", "digits": 4}, {"label": "(c) ℓ = L − AC", "expr": "Ls - sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2)", "unit": "m", "digits": 4}, {"label": "(c) φ = arccos((ξ − R cos ωt)/AC)", "expr": "deg(acos(((q - R*cos(psi))/sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2))))", "unit": "deg", "digits": 2}, {"label": "(c) ℓ̇ + ξ̇ cos φ = −Rωξ sin ωt/AC", "expr": "-R*Omega*q*sin(psi)/sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2)", "unit": "m/s", "digits": 4}, {"label": "(c) ∂φ/∂ξ = −sin φ/AC", "expr": "-sin(acos(((q - R*cos(psi))/sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2))))/sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2)", "unit": "1/m", "digits": 4}, {"label": "(f) Initial rate θ̇(0) = ωR/(L − h)", "expr": "Omega*R/(Ls - h)", "unit": "rad/s", "digits": 4}, {"label": "(h) Separation at θ_sep = −arctan(R sin ωt/h)", "expr": "deg(-atan(R*sin(psi)/h))", "unit": "deg", "digits": 2}], "vectors": [{"label": "CA", "at": ["x", "y", "z"], "comp": ["R - x", "-y", "h"], "scale": 1, "cls": "m3-b1"}, {"label": "CP (θ = 0)", "at": ["x", "y", "z"], "comp": ["(Ls - sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2))*((q - R*cos(psi))/sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2))*cos(psi)", "(Ls - sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2))*((q - R*cos(psi))/sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2))*sin(psi)", "-(Ls - sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2))*sin(acos(((q - R*cos(psi))/sqrt(q^2 - 2*R*q*cos(psi) + R^2 + h^2))))"], "scale": 1, "cls": "m3-b1 m3-mid"}]}

---

