---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-27
title: "Problem 27: Bead on a Rotating Sine-Shaped Wire with a Spring"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 27: Bead on a Rotating Sine-Shaped Wire with a Spring"
heading_solution: "Problem 27: Bead on a Rotating Sine-Shaped Wire with a Spring"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 27: Bead on a Rotating Sine-Shaped Wire with a Spring

## Statement

A heavy bead $P$ of mass $m$ slides without friction along a thin wire with shape given by the following equation:

$$ y_1(x_1) = \sin x_1. $$

Moreover, the bead is joined to a straight rail located at $y_1 = 2$ by a spring of stiffness $k$. The connection of the spring with the rail can move freely along the rail, so that the spring is always vertical. The whole setup rotates with respect to the $y_1$ axis with a constant angular velocity $\omega$. A sketch of the setup and the definition of the right-handed, rotating $Ox_1y_1z_1$ reference frame is given below.

![[attachments/EM/T5-P27-figure.png]]
*Figure: Sine-shaped wire y1 = sin x1 rotating about the vertical axis Oy1 with angular velocity ω; bead P joined by a vertical spring k to the rail y1 = 2 Source: Problems.pdf, p. 15.*

* **(a)** Write down the general expression for the components of the relative velocity and acceleration of $P$ in the reference frame $Ox_1y_1z_1$ as functions of the axial position of the bead, $x_1$, and its time derivatives $\dot x_1$ and $\ddot x_1$.
* **(b)** Identify all forces acting on the bead and then write down the three components of Newton's second law in the $Ox_1y_1z_1$ reference frame. From these equations, obtain an explicit expression of the components of the reaction force on the wire as a function of $x_1$, $\dot x_1$ and the parameters of the problem only, and a second order differential equation for $x_1$ that does not depend on the reaction force.
* **(c)** Is it possible to use the equation of conservation of mechanical energy of the relative motion of $P$? If so, write it down in terms of $x_1$, $\dot x_1$ and the parameters of the problem. What is the relation of this equation with the differential equation for $x_1$ in the previous point?
* **(d)** For $\omega = 0$ and $x_1 \in [0, 2\pi]$, discuss the existence of equilibrium positions as a function of the parameter $\lambda = mg/k$. Are these equilibrium positions stable?
* **(e)** Consider now that $\omega \neq 0$, and $k = 0$. We drop the bead $P$ at $x_1 = \pi$ with no initial velocity. Sketch the shape of the potential and discuss qualitatively the motion of $P$ if the parameter $\beta = \omega^2/g$ is small or large. Write down the system of equations that would allow to solve for the critical value of $\beta$ that divides between the two behaviors.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy bead $P$ of mass $m$ slides without friction on a plane wire of sine shape; a vertical spring of stiffness $k$ joins it to a horizontal rail along which its upper end slides freely, and the whole setup turns about the vertical axis $Oy_1$ with the constant rate $\omega$ (Problems.pdf, p. 15). The statement asks for the relative velocity and acceleration, the three components of Newton's second law with the reaction and the equation of motion, the energy equation of the relative motion, the equilibria without rotation, and the motion without spring after a release at $x_1$ equal to $\pi$. The wire, rail and spring are at rest in the turning frame, so the solution works there, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Wire and rail | wire $y_1 = \sin x_1$, rail $y_1 = 2$, both in the plane $Ox_1y_1$, fixed in $S_1$ |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $\mathbf j_0$ vertical, up, along the axis of rotation, $\mathbf k_0 = \mathbf i_0\times\mathbf j_0$ (Notes.pdf, Eq. 2.1) |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$, the frame $Ox_1y_1z_1$ of the statement: $\mathbf i_1$ along $Ox_1$ in the plane of the wire, $\mathbf j_1 = \mathbf j_0$, $\mathbf k_1 = \mathbf i_1\times\mathbf j_1$ normal to the plane; it coincides with $S_0$ at $t = 0$ and turns by $\omega t$ about $\mathbf j_0$ |
| Wire directions | $\mathbf t = \mathbf i_1 + \cos x_1\,\mathbf j_1$ (tangent, in the sense of growing $x_1$) and $\mathbf n = -\cos x_1\,\mathbf i_1 + \mathbf j_1$ (in-plane normal), both of length $\sqrt{1 + \cos^2 x_1}$ |
| Coordinate | $x_1$, the axial position of the bead |
| Constraints | $z_1 = 0$ and $y_1 = \sin x_1$: two holonomic, smooth, bilateral constraints, fixed in $S_1$ |
| Degrees of freedom | 3 minus 2: 1, the coordinate $x_1(t)$ |
| Data | $m$ [kg], $k$ [N m$^{-1}$], $g$ [m s$^{-2}$], $\omega$ [rad s$^{-1}$]; $\lambda = mg/k$ [m] (part (d)); $\beta = \omega^2/g$ [m$^{-1}$] (part (e)) |
| Unknowns | $x_1(t)$; the reaction $\mathbf N = N_x\,\mathbf i_1 + N_y\,\mathbf j_1 + N_z\,\mathbf k_1$ with $\mathbf N\cdot\mathbf t$ zero (smooth wire) |
| Applied forces | weight $-mg\,\mathbf j_1$; spring, vertical, towards the rail |
| Inertia forces (in $S_1$) | of the origin, Euler, centrifugal and Coriolis (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial; uniform gravity; smooth wire; massless spring with its upper end free on a smooth rail, so it stays vertical; $\omega$ constant |
| Readings | the wire equation is numerical, with $x_1$ and $y_1$ in metres (the rail at 2 m); the natural length of the spring is taken as zero, as the energy integral of the key implies (with a natural length $\ell_0$, replace 2 by $2 - \ell_0$ in the spring terms; the bounds on $\lambda$ in part (d) then shift by $\ell_0$) |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p27-top-view.svg]]

> [!derivation] Basis of the turning setup: rotation by omega t about j0
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf j_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf k_0$, the cross product of $\mathbf i_0$ and $\mathbf j_0$, points down the page (right-hand rule: fingers from $\mathbf i_0$, to the right, towards $\mathbf j_0$, towards the reader; the thumb goes down the page), so minus $\mathbf k_0$ points up the page. A positive $\omega$ turns the setup counterclockwise in this view. $\mathbf i_1$ is $\mathbf i_0$ turned by $\omega t$: hypotenuse 1, adjacent leg $\cos\omega t$ along $\mathbf i_0$, opposite leg $\sin\omega t$ up the page, along minus $\mathbf k_0$ (the minus sign). $\mathbf k_1$ is $\mathbf k_0$ turned by the same angle: adjacent leg $\cos\omega t$ along $\mathbf k_0$, opposite leg $\sin\omega t$ along plus $\mathbf i_0$.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\omega t\,\mathbf i_0 - \sin\omega t\,\mathbf k_0, \quad \mathbf j_1 = \mathbf j_0, \quad \mathbf k_1 = \sin\omega t\,\mathbf i_0 + \cos\omega t\,\mathbf k_0 \quad &\text{(the two right triangles; axis)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\omega t\cos\omega t - \sin\omega t\left(-\sin\omega t\right)\right) = 1 \quad &\text{(expansion along the second row, cofactor sign $(-1)^{2+2}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\omega t + \sin^2\omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{13} = -\cos\omega t\sin\omega t + \sin\omega t\cos\omega t = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\omega t & 0 & \sin\omega t \cr 0 & 1 & 0 \cr -\sin\omega t & 0 & \cos\omega t \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[\omega t] = [1]$
> **Meaning:** it is the matrix of Eq. 1.19 with the angle $\omega t$; the vertical keeps its direction, so the weight has the same components in both frames.

![[attachments/EM-SOL/p27-wire-plane.svg]]

> [!derivation] Position vector, spring length and wire directions
> **Law:** position as the sum of its components; chain rule; slope triangle; quarter turn in the plane
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.19; Notes.pdf, Eq. 3.16; Problems.pdf, p. 15
>
> The plane of the wire, fixed in $S_1$, is drawn with $\mathbf i_1$ to the right and $\mathbf j_1$ up, so $\mathbf k_1$ points out of the paper (⊙) and a quarter turn about it is counterclockwise. The bead is at the abscissa $x_1$ and at the height of the wire; the spring goes vertically from $P$ up to the rail. In the slope triangle the horizontal leg is $dx_1$ and the vertical leg $dy_1$; the hypotenuse lies along the wire, so the vector sum of the two legs divided by $dx_1$ is a tangent vector.
>
> $$\begin{aligned}
> \mathbf r_0^O &= \mathbf 0, \quad \mathbf r_0^P = \mathbf r_1^P = x_1\,\mathbf i_1 + \sin x_1\,\mathbf j_1 \quad &\text{(Eq. 3.16 with $O$ fixed; components of $P$)} \\
> \ell_s &= 2 - \sin x_1 \gt 0 \quad &\text{(spring length: difference of heights; $\sin x_1 \le 1$)} \\
> dy_1 &= \frac{d}{dx_1}\left(\sin x_1\right)dx_1 = \cos x_1\,dx_1 \quad &\text{(vertical leg of the slope triangle)} \\
> \mathbf t &= \frac{dx_1\,\mathbf i_1 + \cos x_1\,dx_1\,\mathbf j_1}{dx_1} = \mathbf i_1 + \cos x_1\,\mathbf j_1, \quad |\mathbf t|^2 = 1 + \cos^2 x_1 \quad &\text{(sum of the legs; Pythagoras)} \\
> \mathbf n &= \mathbf k_1\times\mathbf t = \mathbf k_1\times\mathbf i_1 + \cos x_1\,\mathbf k_1\times\mathbf j_1 = \mathbf j_1 - \cos x_1\,\mathbf i_1 \quad &\text{($\mathbf k_1\times\mathbf i_1 = \mathbf j_1$, $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)} \\
> \mathbf t\cdot\mathbf n &= -\cos x_1 + \cos x_1 = 0 \quad &\text{(orthogonal)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = x_1\,\mathbf i_1 + \sin x_1\,\mathbf j_1, \quad \ell_s = 2 - \sin x_1, \quad \mathbf t = \mathbf i_1 + \cos x_1\,\mathbf j_1, \quad \mathbf n = -\cos x_1\,\mathbf i_1 + \mathbf j_1}$$
>
> **Units:** $[x_1] = [y_1] = [\ell_s] = [\mathrm{L}]$
> **Meaning:** the minus sign of $\mathbf n$: the tangent turned a quarter turn counterclockwise sends its horizontal part up and its vertical part to the left. The spring is never compressed below zero length, because the wire stays below the rail.

### Kinematics

> [!derivation] Motion of the turning frame and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \omega\,\mathbf j_1, \quad \boldsymbol\alpha_{10} = \mathbf 0, \quad \mathbf a_0^O = \mathbf 0 \quad &\text{(simple rotation about the fixed vertical; $\omega$ constant; $O$ fixed)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \omega\,\mathbf j_1\times\mathbf i_1 = -\omega\,\mathbf k_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \mathbf 0, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \omega\,\mathbf j_1\times\mathbf k_1 = \omega\,\mathbf i_1 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(\cos\omega t\,\mathbf i_0 - \sin\omega t\,\mathbf k_0\right) &= -\omega\sin\omega t\,\mathbf i_0 - \omega\cos\omega t\,\mathbf k_0 = -\omega\,\mathbf k_1 \quad &\text{(check: chain rule on the components of $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = -\omega\,\mathbf k_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \mathbf 0, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \omega\,\mathbf i_1}$$
>
> **Units:** $[\omega] = [\mathrm{T^{-1}}]$
> **Meaning:** seen from $S_1$ the three unit vectors are constant; seen from $S_0$ the horizontal ones turn with the setup.

#### (a) Relative velocity and acceleration

> [!derivation] Relative velocity and relative acceleration
> **Law:** time derivatives in $S_1$, where $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ are constant; chain rule and product rule
> **Source:** Notes.pdf, Eq. 3.7; Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Problems.pdf, p. 15
>
> $$\begin{aligned}
> \frac{d}{dt}\sin x_1 &= \cos x_1\,\dot x_1 \quad &\text{(chain rule)} \\
> \mathbf v_1^P &= \dot x_1\,\mathbf i_1 + \cos x_1\,\dot x_1\,\mathbf j_1 + 0\,\mathbf k_1 = \dot x_1\,\mathbf t \quad &\text{(components differentiated)} \\
> \frac{d}{dt}\left(\cos x_1\,\dot x_1\right) &= -\sin x_1\,\dot x_1\cdot\dot x_1 + \cos x_1\,\ddot x_1 \quad &\text{(product rule; chain rule on the cosine)} \\
> \mathbf a_1^P &= \ddot x_1\,\mathbf i_1 + \left(\cos x_1\,\ddot x_1 - \sin x_1\,\dot x_1^2\right)\mathbf j_1 + 0\,\mathbf k_1 \quad &\text{(components differentiated again)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_1^P = \left(\dot x_1,\ \cos x_1\,\dot x_1,\ 0\right), \qquad \mathbf a_1^P = \left(\ddot x_1,\ \cos x_1\,\ddot x_1 - \sin x_1\,\dot x_1^2,\ 0\right) \quad \text{in } \mathcal B_1}$$
>
> **Units:** $[\dot x_1] = [\mathrm{L\,T^{-1}}]$; $[\ddot x_1] = [\dot x_1^2] = [\mathrm{L\,T^{-2}}]$ (the arguments of sine and cosine in metres, numerically)
> **Meaning:** the relative velocity is tangent to the wire; the relative acceleration has no component normal to the plane of the wire.

> [!derivation] Absolute acceleration: transport, Coriolis and centripetal terms
> **Law:** time derivative in $S_0$ of the position written in the turning basis; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> $$\begin{aligned}
> \mathbf v_0^P &= \dot x_1\,\mathbf i_1 + \cos x_1\,\dot x_1\,\mathbf j_1 + x_1\left(-\omega\,\mathbf k_1\right) = \mathbf v_1^P - \omega x_1\,\mathbf k_1 \quad &\text{(product rule; derivative of $\mathbf i_1$; $\mathbf j_1$ constant)} \\
> \left.\frac{d\mathbf v_1^P}{dt}\right|_0 &= \mathbf a_1^P + \dot x_1\left(-\omega\,\mathbf k_1\right) \quad &\text{(product rule; the turning of $\mathbf i_1$ inside $\mathbf v_1^P$)} \\
> \left.\frac{d}{dt}\right|_0\left(-\omega x_1\,\mathbf k_1\right) &= -\omega\dot x_1\,\mathbf k_1 - \omega x_1\,\omega\,\mathbf i_1 \quad &\text{(product rule; derivative of $\mathbf k_1$)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P &= 2\omega\,\mathbf j_1\times\left(\dot x_1\,\mathbf i_1 + \cos x_1\,\dot x_1\,\mathbf j_1\right) = -2\omega\dot x_1\,\mathbf k_1 \quad &\text{(the two $\mathbf k_1$ terms above)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \omega\,\mathbf j_1\times\left(-\omega x_1\,\mathbf k_1\right) = -\omega^2x_1\,\mathbf i_1 \quad &\text{(the $\mathbf i_1$ term above)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = \mathbf a_1^P - 2\omega\dot x_1\,\mathbf k_1 - \omega^2x_1\,\mathbf i_1}$$
>
> **Units:** $[\omega\dot x_1] = [\omega^2x_1] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the Coriolis term is normal to the plane of the wire and the centripetal term points horizontally to the axis; with $O$ fixed and $\omega$ constant there are no origin or Euler terms.

### Forces and Equations of Motion

The free-body diagram of the bead in $S_1$ shows, in the plane of the wire, the weight, the spring force (vertical, up to the rail), the in-plane reaction along $\mathbf n$ and the centrifugal force (horizontal, away from the axis); normal to the plane, the reaction along $\mathbf k_1$ and the Coriolis force.

![[attachments/EM-SOL/p27-fbd.svg]]

#### (b) Forces, Newton's second law, reaction and equation of motion

> [!derivation] Actual and inertia forces on the bead
> **Law:** linear spring along its length; smooth reaction normal to the tangent; inertia forces of a non-inertial frame
> **Source:** Notes.pdf, Eq. 5.1; Notes.pdf, Eq. 4.62; Notes.pdf, Eq. 6.16; [Lecture 5, Slide 28]
>
> $$\begin{aligned}
> \mathbf W &= -mg\,\mathbf j_1 \quad &\text{(weight; $\mathbf j_1$ is the vertical)} \\
> \mathbf F_s &= k\,\ell_s\,\mathbf j_1 = k\left(2 - \sin x_1\right)\mathbf j_1 \quad &\text{(spring stretched by its whole length, pulling $P$ up to the rail)} \\
> \mathbf N\cdot\mathbf t &= N_x + N_y\cos x_1 = 0 \quad &\text{(smooth wire)} \\
> \mathbf F_A &= \mathbf 0, \quad \mathbf F_E = \mathbf 0 \quad &\text{($O$ fixed; $\boldsymbol\alpha_{10}$ zero)} \\
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = m\omega^2x_1\,\mathbf i_1, \quad \mathbf F_{COR} = -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = 2m\omega\dot x_1\,\mathbf k_1 \quad &\text{(composition box times $-m$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf W = -mg\,\mathbf j_1, \quad \mathbf F_s = k\left(2 - \sin x_1\right)\mathbf j_1, \quad \mathbf N = N_x\,\mathbf i_1 + N_y\,\mathbf j_1 + N_z\,\mathbf k_1, \quad \mathbf F_C = m\omega^2x_1\,\mathbf i_1, \quad \mathbf F_{COR} = 2m\omega\dot x_1\,\mathbf k_1}$$
>
> **Units:** $[k\,\ell_s] = [mg] = [m\omega^2x_1] = [m\omega\dot x_1] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** four actual forces (weight, spring, two reaction components in the plane tied by the smooth condition, one normal to it) and two inertia forces.

> [!derivation] Three components of Newton's second law and their solution
> **Law:** Newton's second law in a non-inertial frame, projected on $\mathcal B_1$; elimination of the reaction
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.17; [Lecture 5, Slide 28]; Problems.pdf, p. 15
>
> $$\begin{aligned}
> \mathbf i_1:\ m\ddot x_1 &= N_x + m\omega^2x_1 \quad &\text{(horizontal, in the plane)} \\
> \mathbf j_1:\ m\left(\cos x_1\,\ddot x_1 - \sin x_1\,\dot x_1^2\right) &= N_y - mg + k\left(2 - \sin x_1\right) \quad &\text{(vertical)} \\
> \mathbf k_1:\ 0 &= N_z + 2m\omega\dot x_1 \quad &\text{(normal to the plane)} \\
> m\cos x_1\,\ddot x_1 &= -N_y\cos^2 x_1 + m\omega^2x_1\cos x_1 \quad &\text{($\mathbf i_1$ equation with $N_x = -N_y\cos x_1$, times $\cos x_1$)} \\
> -N_y\cos^2 x_1 + m\omega^2x_1\cos x_1 - m\sin x_1\,\dot x_1^2 &= N_y - mg + k\left(2 - \sin x_1\right) \quad &\text{(substituted in the $\mathbf j_1$ equation)} \\
> N_y\left(1 + \cos^2 x_1\right) &= m\left(\omega^2x_1\cos x_1 - \dot x_1^2\sin x_1\right) + mg - k\left(2 - \sin x_1\right) \quad &\text{(terms in $N_y$ collected)} \\
> m\left(1 + \cos^2 x_1\right)\ddot x_1 - m\sin x_1\cos x_1\,\dot x_1^2 &= m\omega^2x_1 - mg\cos x_1 + k\cos x_1\left(2 - \sin x_1\right) \quad &\text{($\mathbf i_1$ equation plus $\cos x_1$ times the $\mathbf j_1$ equation: the reaction cancels)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} N_y = \frac{m\left(\omega^2x_1\cos x_1 - \dot x_1^2\sin x_1\right) + mg - k\left(2 - \sin x_1\right)}{1 + \cos^2 x_1}, \quad N_x = -N_y\cos x_1, \quad N_z = -2m\omega\dot x_1 \cr m\left(1 + \cos^2 x_1\right)\ddot x_1 - m\sin x_1\cos x_1\,\dot x_1^2 = m\omega^2x_1 - mg\cos x_1 + k\cos x_1\left(2 - \sin x_1\right) \end{gathered}}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** three scalar equations plus the smooth condition for the four unknowns $x_1$, $N_x$, $N_y$, $N_z$. The in-plane reaction is $N_y$ times $\mathbf n$, normal to the wire; the reaction normal to the plane cancels the Coriolis force.

### Answers and Checks

#### (c) Energy of the relative motion

> [!derivation] Energy integral in the turning frame
> **Law:** power of each force on the relative velocity; potentials as minus the work along the wire, with Barrow's rule; chain rule
> **Source:** Notes.pdf, Eq. 4.14; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> Yes, it can be used, for two reasons. First, the forces that do no work in $S_1$: the reaction (smooth wire at rest in $S_1$, normal to the relative velocity), the Coriolis force (normal to the relative velocity), and the force of the origin and the Euler force, which vanish. Second, the forces that do work have potentials that depend on the position only: the weight, the spring (its upper end slides freely, so only its length matters) and the centrifugal force ($\omega$ constant). Along the wire the displacement is $\mathbf t\,dx'$.
>
> $$\begin{aligned}
> \mathbf N\cdot\mathbf v_1^P &= \dot x_1\left(N_x + N_y\cos x_1\right) = 0, \quad \mathbf F_{COR}\cdot\mathbf v_1^P = 2m\omega\dot x_1\,\mathbf k_1\cdot\dot x_1\,\mathbf t = 0 \quad &\text{(no power in $S_1$)} \\
> V_s - V_s(0) &= -\int_0^{x_1}k\left(2 - \sin x'\right)\cos x'\,dx' = \left[\tfrac12 k\left(2 - \sin x'\right)^2\right]_0^{x_1} \quad &\text{(Eq. 4.14 with $\mathbf j_1\cdot\mathbf t = \cos x'$; antiderivative by the chain rule; Barrow's rule)} \\
> V_g - V_g(0) &= -\int_0^{x_1}\left(-mg\cos x'\right)dx' = mg\left[\sin x'\right]_0^{x_1} = mg\sin x_1 \quad &\text{(Eq. 4.14; Barrow's rule)} \\
> V_C - V_C(0) &= -\int_0^{x_1}m\omega^2x'\,dx' = -\tfrac12 m\omega^2\left[x'^2\right]_0^{x_1} = -\tfrac12 m\omega^2x_1^2 \quad &\text{(Eq. 4.14 with $\mathbf i_1\cdot\mathbf t = 1$; Barrow's rule)} \\
> T_1^P &= \tfrac12 m\,\mathbf v_1^P\cdot\mathbf v_1^P = \tfrac12 m\dot x_1^2\left(1 + \cos^2 x_1\right) \quad &\text{(kinetic energy in $S_1$)}
> \end{aligned}$$
>
> $$\boxed{E_1^P = \tfrac12 m\dot x_1^2\left(1 + \cos^2 x_1\right) + mg\sin x_1 + \tfrac12 k\left(2 - \sin x_1\right)^2 - \tfrac12 m\omega^2x_1^2 = \text{const}}$$
>
> **Units:** $[m\dot x_1^2] = [mg\,x_1] = [k\,\ell_s^2] = [m\omega^2x_1^2] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the constant is fixed by the initial position and rate. The centrifugal potential is lowest far from the axis: the rotation pushes the bead outwards.

> [!derivation] Relation of the energy equation with the equation of motion
> **Law:** time derivative of the energy along a motion; product rule and chain rule
> **Source:** Notes.pdf, Eq. 4.22; Notes.pdf, Eq. 4.29
>
> $$\begin{aligned}
> \frac{d}{dt}\left[\tfrac12 m\dot x_1^2\left(1 + \cos^2 x_1\right)\right] &= m\dot x_1\ddot x_1\left(1 + \cos^2 x_1\right) - m\dot x_1^3\sin x_1\cos x_1 \quad &\text{(product rule; $\tfrac{d}{dt}\cos^2 x_1 = -2\cos x_1\sin x_1\,\dot x_1$)} \\
> \frac{d}{dt}\left[mg\sin x_1 + \tfrac12 k\left(2 - \sin x_1\right)^2 - \tfrac12 m\omega^2x_1^2\right] &= \dot x_1\left[mg\cos x_1 - k\left(2 - \sin x_1\right)\cos x_1 - m\omega^2x_1\right] \quad &\text{(chain rule on each term)} \\
> \frac{dE_1^P}{dt} &= \dot x_1\left[m\left(1 + \cos^2 x_1\right)\ddot x_1 - m\sin x_1\cos x_1\,\dot x_1^2 - m\omega^2x_1 + mg\cos x_1 - k\cos x_1\left(2 - \sin x_1\right)\right] \quad &\text{(sum, factor $\dot x_1$)}
> \end{aligned}$$
>
> $$\boxed{\frac{dE_1^P}{dt} = \dot x_1\times\left(\text{equation of motion of part (b), all terms on the left}\right) = 0}$$
>
> **Units:** $[\dot x_1][\mathrm{M\,L\,T^{-2}}] = [\mathrm{M\,L^2\,T^{-3}}]$, a power
> **Meaning:** the energy equation is a first integral of the equation of motion: it is that equation multiplied by the rate and integrated once, and differentiating it gives the equation of motion back wherever the rate is not zero.

#### (d) Equilibria without rotation

> [!derivation] Equilibrium positions for omega equal to zero
> **Law:** equilibria of a conservative system are the critical points of the potential energy
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6
>
> With $\omega$ zero the potential is the weight term plus the spring term, and the equation of motion has minus its derivative on the right-hand side.
>
> $$\begin{aligned}
> V(x_1) &= mg\sin x_1 + \tfrac12 k\left(2 - \sin x_1\right)^2 \quad &\text{(potential with $\omega = 0$)} \\
> V'(x_1) &= mg\cos x_1 - k\left(2 - \sin x_1\right)\cos x_1 = k\cos x_1\left(\lambda - 2 + \sin x_1\right) \quad &\text{(chain rule; $mg = k\lambda$)} \\
> \cos x_1 = 0 &\Rightarrow x_1 = \frac{\pi}{2},\ \frac{3\pi}{2} \quad &\text{(first factor, for every $\lambda$)} \\
> \sin x_1 = 2 - \lambda, \quad -1 \le 2 - \lambda \le 1 &\iff 1 \le \lambda \le 3 \quad &\text{(second factor, only where the sine reaches the value)} \\
> 1 \lt \lambda \lt 2:\quad x_1 &= \arcsin(2 - \lambda),\ \ \pi - \arcsin(2 - \lambda) \quad &\text{(two points on both sides of the crest)} \\
> \lambda = 2:\quad x_1 &= 0,\ \pi,\ 2\pi \quad &\text{($\sin x_1 = 0$)} \\
> 2 \lt \lambda \lt 3:\quad x_1 &= \pi + \arcsin(\lambda - 2),\ \ 2\pi - \arcsin(\lambda - 2) \quad &\text{(two points on both sides of the trough)}
> \end{aligned}$$
>
> $$\boxed{x_1 = \frac{\pi}{2} \text{ and } \frac{3\pi}{2} \text{ for every } \lambda; \qquad \sin x_1 = 2 - \lambda \text{ for } 1 \le \lambda \le 3 \ \ \left(\lambda = \frac{mg}{k}\right)}$$
>
> **Units:** $[\lambda] = [mg/k] = [\mathrm{L}]$, compared with the heights $2$ and $\sin x_1$ in metres
> **Meaning:** at the crest and at the trough the wire is horizontal, so the vertical forces need no balance along the wire; at the other points the weight and the spring force balance each other exactly, which needs a spring length equal to $\lambda$.

> [!derivation] Stability of the equilibria without rotation
> **Law:** an equilibrium is stable if and only if it is a minimum of the potential energy; second derivative, and Taylor expansion where it vanishes
> **Source:** Notes.pdf, Sec. 4.6
>
> $$\begin{aligned}
> V''(x_1) &= -k\sin x_1\left(\lambda - 2 + \sin x_1\right) + k\cos^2 x_1 \quad &\text{(product rule on $V'$)} \\
> V''\left(\tfrac{\pi}{2}\right) &= -k\left(\lambda - 1\right) + 0 = k\left(1 - \lambda\right) \quad &\text{($\sin = 1$, $\cos = 0$)} \\
> V''\left(\tfrac{3\pi}{2}\right) &= k\left(\lambda - 3\right) \quad &\text{($\sin = -1$, $\cos = 0$)} \\
> \sin x_1 = 2 - \lambda:\quad V'' &= 0 + k\cos^2 x_1 \gt 0 \quad &\text{(bracket zero; $\cos x_1 \ne 0$ for $1 \lt \lambda \lt 3$)} \\
> \lambda = 1,\ u = x_1 - \tfrac{\pi}{2}:\quad V' &= k\left(-\sin u\right)\left(\cos u - 1\right) \simeq k\left(-u\right)\left(-\tfrac{u^2}{2}\right) = \tfrac12 ku^3 \quad &\text{($\cos x_1 = -\sin u$, $\sin x_1 = \cos u$; Taylor)} \\
> \lambda = 3,\ u = x_1 - \tfrac{3\pi}{2}:\quad V' &= k\sin u\left(1 - \cos u\right) \simeq k\,u\,\tfrac{u^2}{2} = \tfrac12 ku^3 \quad &\text{($\cos x_1 = \sin u$, $\sin x_1 = -\cos u$; Taylor)}
> \end{aligned}$$
>
> $$\boxed{\tfrac{\pi}{2}: \text{ stable for } \lambda \le 1,\ \text{unstable for } \lambda \gt 1; \quad \tfrac{3\pi}{2}: \text{ stable for } \lambda \ge 3,\ \text{unstable for } \lambda \lt 3; \quad \sin x_1 = 2 - \lambda: \text{ stable } (1 \lt \lambda \lt 3)}$$
>
> **Units:** $[V''] = [k] = [\mathrm{M\,T^{-2}}]$
> **Meaning:** a stiff spring (small $\lambda$) holds the bead on the crest; a heavy bead (large $\lambda$) sits in the trough; in between the bead rests on the flank where weight and spring balance. At the two limiting values the derivative grows like the cube of the distance, a minimum of fourth order: stable, with no linear restoring force.

#### (e) Motion without spring after a release at pi

> [!derivation] Scaled potential and allowed region
> **Law:** energy integral of part (c) with $k = 0$; the bead can only be where the potential does not exceed its initial value
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28; [Lecture 5, Slide 30]
>
> $$\begin{aligned}
> V(x_1) &= mg\sin x_1 - \tfrac12 m\omega^2x_1^2 \quad &\text{(potential of part (c) with $k = 0$)} \\
> \tilde V(x_1) &= \frac{2V}{mg} = 2\sin x_1 - \beta x_1^2, \quad \tilde V(\pi) = -\beta\pi^2 \quad &\text{(scaled by $2/(mg)$; $\beta = \omega^2/g$)} \\
> \tfrac12 m\dot x_1^2\left(1 + \cos^2 x_1\right) &= V(\pi) - V(x_1) \quad &\text{(energy integral; released at rest at $\pi$)} \\
> \frac{\dot x_1^2}{g}\left(1 + \cos^2 x_1\right) &= \tilde V(\pi) - \tilde V(x_1) \quad &\text{(divided by $mg/2$)} \\
> \tilde V'(\pi) &= 2\cos\pi - 2\beta\pi = -2\left(1 + \beta\pi\right) \lt 0 \quad &\text{(the generalized force minus $V'$ is positive at the start)}
> \end{aligned}$$
>
> $$\boxed{\tilde V(x_1) = 2\sin x_1 - \beta x_1^2, \qquad \frac{\dot x_1^2}{g}\left(1 + \cos^2 x_1\right) = \tilde V(\pi) - \tilde V(x_1)}$$
>
> **Units:** $[\tilde V] = [\beta x_1^2] = [\mathrm{L}]$
> **Meaning:** the bead starts towards larger $x_1$, down the wire into the trough near three halves of $\pi$; it moves only where the scaled potential lies below its starting value.

![[attachments/EM-SOL/p27-potential.svg]]

> [!derivation] Small and large beta: oscillation or escape
> **Law:** comparison of the potential beyond the start with its starting value; sign of its derivative
> **Source:** Notes.pdf, Eq. 4.28; Notes.pdf, Sec. 4.6
>
> The scaled potential is a sine of amplitude 2 riding on the downward parabola of the centrifugal term: wells near the troughs, humps near the crests, and it tends to minus infinity far from the axis. The bead is trapped if some point beyond $\pi$ has a potential at least equal to the starting value; it escapes if the potential decreases all the way.
>
> $$\begin{aligned}
> \tilde V\left(\tfrac{5\pi}{2}\right) - \tilde V(\pi) &= 2 - \beta\frac{25\pi^2}{4} + \beta\pi^2 = 2 - \frac{21\pi^2}{4}\beta \quad &\text{($\sin(5\pi/2) = 1$)} \\
> \beta \lt \frac{8}{21\pi^2} = 0.0386\ \mathrm{m^{-1}} &\Rightarrow \tilde V\left(\tfrac{5\pi}{2}\right) \gt \tilde V(\pi) \quad &\text{(the hump near the next crest is higher than the start: a turning point before it)} \\
> \beta\pi \ge 1,\ x_1 \gt \pi:\quad \tilde V'(x_1) &= 2\left(\cos x_1 - \beta x_1\right) \lt 2\left(1 - \beta\pi\right) \le 0 \quad &\text{($\cos x_1 \le 1$, $\beta x_1 \gt \beta\pi$)} \\
> \beta = 0.02\ \mathrm{m^{-1}}:\quad \tilde V(\pi) &= -0.197\ \mathrm{m}, \quad \tilde V\left(\tfrac{3\pi}{2}\right) = -2.444\ \mathrm{m}, \quad \tilde V\left(\tfrac{5\pi}{2}\right) = 0.766\ \mathrm{m} \quad &\text{(example of a small value)} \\
> \beta = 0.1\ \mathrm{m^{-1}}:\quad \tilde V(\pi) &= -0.987\ \mathrm{m}, \quad \tilde V\left(\tfrac{3\pi}{2}\right) = -4.221\ \mathrm{m}, \quad \tilde V\left(\tfrac{5\pi}{2}\right) = -4.169\ \mathrm{m} \quad &\text{(example of a larger value)}
> \end{aligned}$$
>
> $$\boxed{\beta \text{ small: periodic oscillation between } \pi \text{ and a turning point beyond the trough}; \qquad \beta \text{ large: } x_1 \to \infty}$$
>
> **Units:** $[\beta] = [\mathrm{L^{-1}}]$; $[\tilde V] = [\mathrm{L}]$
> **Meaning:** slow rotation: gravity keeps the bead in the well of the trough, and it swings back to the release point, where it stops and starts again. Fast rotation: the centrifugal term lowers every hump below the start and throws the bead outwards along the wire. For the larger example the next hump, at 7.069 m, has the value $-3.582$ m, below the start: escape.

> [!derivation] System for the critical value of beta
> **Law:** the separating case has a maximum of the potential exactly at the starting level
> **Source:** Notes.pdf, Eq. 4.28; Notes.pdf, Sec. 4.6; Problems.pdf, p. 15
>
> At the critical value the bead creeps towards the top $x_c$ of the first hump beyond $\pi$, where the potential is stationary and equal to its starting value.
>
> $$\begin{aligned}
> \tilde V(x_c) &= 2\sin x_c - \beta_c x_c^2 = -\beta_c\pi^2 \quad &\text{(the top at the starting level)} \\
> \tilde V'(x_c) &= 2\cos x_c - 2\beta_c x_c = 0 \quad &\text{(stationary)} \\
> \tilde V''(x_c) &= -2\sin x_c - 2\beta_c \lt 0 \quad &\text{(a maximum: it needs $\sin x_c \gt 0$, so $x_c$ lies between $2\pi$ and $5\pi/2$, beyond the trough; a stationary point between $\pi$ and $2\pi$, where the sine is negative, is a minimum)} \\
> x_c &= 7.5436\ \mathrm{m} = 2.4012\pi, \quad \beta_c = 0.040489\ \mathrm{m^{-1}}, \quad \tilde V''(x_c) = -1.985\ \mathrm{m^{-1}} \quad &\text{(numerical solution: Newton's method from the starting values 7.5 and 0.04)} \\
> \beta = 0.95\beta_c:\ \max\tilde V &= -0.284\ \mathrm{m} \gt \tilde V(\pi) = -0.380\ \mathrm{m}; \quad \beta = 1.05\beta_c:\ \max\tilde V = -0.515\ \mathrm{m} \lt \tilde V(\pi) = -0.420\ \mathrm{m} \quad &\text{(top of the hump against the start, on both sides)}
> \end{aligned}$$
>
> $$\boxed{\begin{cases} 2\sin x_c - \beta_c x_c^2 = -\beta_c\pi^2 \cr \cos x_c - \beta_c x_c = 0 \end{cases} \quad x_c \simeq 7.544\ \mathrm{m}, \ \ \beta_c \simeq 0.0405\ \mathrm{m^{-1}}: \ \ \beta \lt \beta_c \text{ oscillation}, \ \beta \gt \beta_c \text{ escape}}$$
>
> **Units:** $[\beta_c x_c^2] = [\mathrm{L}]$; $[\beta_c x_c] = [1]$
> **Meaning:** just below the critical value the hump still stands above the start and the bead turns back; just above it the hump is below the start and the bead passes over it.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Relative velocity and acceleration | $\mathbf v_1^P = (\dot x_1,\ \cos x_1\,\dot x_1,\ 0)$, $\mathbf a_1^P = (\ddot x_1,\ \cos x_1\,\ddot x_1 - \sin x_1\,\dot x_1^2,\ 0)$ in $\mathcal B_1$ |
| (b) Forces | weight $-mg\,\mathbf j_1$, spring $k(2 - \sin x_1)\,\mathbf j_1$, reaction $(N_x, N_y, N_z)$ with $N_x + N_y\cos x_1 = 0$, centrifugal $m\omega^2x_1\,\mathbf i_1$, Coriolis $2m\omega\dot x_1\,\mathbf k_1$ |
| (b) Newton, three components | $m\ddot x_1 = N_x + m\omega^2x_1$; $m(\cos x_1\,\ddot x_1 - \sin x_1\,\dot x_1^2) = N_y - mg + k(2 - \sin x_1)$; $0 = N_z + 2m\omega\dot x_1$ |
| (b) Reaction | $N_y = [m(\omega^2x_1\cos x_1 - \dot x_1^2\sin x_1) + mg - k(2 - \sin x_1)]/(1 + \cos^2 x_1)$, $N_x = -N_y\cos x_1$, $N_z = -2m\omega\dot x_1$ |
| (b) Equation of motion | $m(1 + \cos^2 x_1)\ddot x_1 - m\sin x_1\cos x_1\,\dot x_1^2 = m\omega^2x_1 - mg\cos x_1 + k\cos x_1(2 - \sin x_1)$ |
| (c) Energy | yes: $\frac12 m\dot x_1^2(1 + \cos^2 x_1) + mg\sin x_1 + \frac12 k(2 - \sin x_1)^2 - \frac12 m\omega^2x_1^2 = $ const; it is the first integral of the equation of motion (its time derivative is the rate times that equation) |
| (d) Equilibria, $\omega = 0$ | $\pi/2$ (stable for $\lambda \le 1$), $3\pi/2$ (stable for $\lambda \ge 3$), $\sin x_1 = 2 - \lambda$ for $1 \lt \lambda \lt 3$ (stable) |
| (e) Motion, $k = 0$ | $\tilde V = 2\sin x_1 - \beta x_1^2$; small $\beta$: oscillation; large $\beta$: escape to infinity; critical value from $2\sin x_c - \beta_c x_c^2 = -\beta_c\pi^2$, $\cos x_c = \beta_c x_c$ ($x_c \simeq 7.544$ m, $\beta_c \simeq 0.0405$ m$^{-1}$) |
| Reading of the spring | natural length zero; with a natural length $\ell_0$, replace 2 by $2 - \ell_0$ in the spring terms |

**Check against the official key:** Problems.pdf, p. 74 prints the energy integral, the reaction, the equilibria for zero rotation and the system for the critical value. The energy integral and the reaction coincide (box below). The equilibria coincide after a change of parameter: the key writes them with a parameter $\alpha$ that the statement does not define, and its statements match these results exactly when $\alpha$ is the reciprocal of $\lambda$ (box below). The system for the critical value coincides, but the key assigns the two behaviours the other way round: see the warning.

> [!derivation] Comparison with the official key
> **Law:** term-by-term comparison; expansion of the spring potential; change of parameter
> **Source:** Problems.pdf, p. 74
>
> $$\begin{aligned}
> \tfrac12 k\left(2 - \sin x_1\right)^2 &= 2k - 2k\sin x_1 + \tfrac12 k\sin^2 x_1 \quad &\text{(square expanded)} \\
> \text{key: } \tfrac12 m\dot x_1^2\left(1 + \cos^2 x_1\right) + \sin x_1\left(mg - 2k\right) + \tfrac12 k\sin^2 x_1 - \tfrac12 m\omega^2x_1^2 &= C \quad &\text{(part (c) with the constant $2k$ moved into $C$)} \\
> \text{key: } \mathbf N_1 &= \frac{m\left(\omega^2x_1\cos x_1 - \dot x_1^2\sin x_1\right) - k\left(2 - \sin x_1\right) + mg}{1 + \cos^2 x_1}\left(-\cos x_1\,\mathbf i_1 + \mathbf j_1\right), \quad \mathbf N_2 = -2m\omega\dot x_1\,\mathbf k_1 \quad &\text{(part (b); the key prints $\cos x$ for $\cos x_1$ in the direction)} \\
> \alpha &= \frac{1}{\lambda} = \frac{k}{mg} \quad &\text{(reading of the parameter of the key)} \\
> \alpha \gt 1 \iff \lambda \lt 1, \quad \alpha \lt \tfrac13 &\iff \lambda \gt 3, \quad 2 - \tfrac{1}{\alpha} = 2 - \lambda, \quad \tfrac13 \lt \alpha \lt 1 \iff 1 \lt \lambda \lt 3 \quad &\text{(the three statements of the key converted)} \\
> \text{key: } \alpha = 0 &\iff k = 0 \quad &\text{(the case of part (e), consistent with the same reading)}
> \end{aligned}$$
>
> $$\boxed{\text{energy integral, reaction and equilibria coincide, with } \alpha = k/(mg) = 1/\lambda}$$
>
> **Units:** $[\alpha] = [\mathrm{L^{-1}}]$
> **Meaning:** the key's stability statements are the ones of part (d) written with the reciprocal parameter; at the limiting values $\lambda$ equal to 1 and 3 this solution also finds stability (fourth-order minimum), which the key, with strict inequalities, leaves out.

> [!warning] Discrepancy with the official solution
> The key states "$\beta \gt \beta_c$, the bead oscillates; $\beta \lt \beta_c$, the bead moves towards infinity", with the same system of equations for $x_c$ and $\beta_c$. This solution obtains the opposite assignment: the bead oscillates for $\beta \lt \beta_c$ and escapes for $\beta \gt \beta_c$. Proof, from the boxes above: for any $\beta$ with $\beta\pi \ge 1$ the scaled potential decreases for every $x_1$ beyond $\pi$, so the bead escapes; for $\beta$ below $8/(21\pi^2)$ the potential at five halves of $\pi$ is above the start, so the bead turns back. At $0.95\beta_c$ the top of the hump is $-0.284$ m, above the start, $-0.380$ m; at $1.05\beta_c$ it is $-0.515$ m, below the start, $-0.420$ m. The centrifugal term is the only one that pushes the bead outwards, so a faster spin cannot be the one that keeps it.

> [!derivation] Independent check: angular momentum about the vertical axis
> **Law:** angular momentum about the fixed point $O$ and its rate, equal to the moment of the forces
> **Source:** Notes.pdf, Eq. 4.48; Notes.pdf, Eq. 4.53
>
> In $\mathcal B_1$ the position has the components $(x_1, \sin x_1, 0)$ and the absolute velocity $(\dot x_1, \cos x_1\,\dot x_1, -\omega x_1)$. The component along $\mathbf j_1$ of a vector product is the third component of the first factor times the first of the second, minus the first of the first times the third of the second.
>
> $$\begin{aligned}
> \mathbf H_{O,0}\cdot\mathbf j_1 &= m\left(0\cdot\dot x_1 - x_1\left(-\omega x_1\right)\right) = m\omega x_1^2 \quad &\text{(Eq. 4.48)} \\
> \mathbf M_O\cdot\mathbf j_1 &= 0\cdot N_x - x_1N_z = -x_1N_z \quad &\text{(weight and spring along $\mathbf j_1$; in-plane reaction in the plane: no axial moment)} \\
> 2m\omega x_1\dot x_1 &= -x_1N_z \quad &\text{(Eq. 4.53, axial component; chain rule)}
> \end{aligned}$$
>
> $$\boxed{N_z = -2m\omega\dot x_1 \quad (x_1 \ne 0)}$$
>
> **Units:** $[x_1N_z] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the reaction normal to the plane is the one that keeps the bead turning with the wire while its distance to the axis changes: the same value as the Coriolis balance of part (b).

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Sec. 4.6
>
> $$\begin{aligned}
> \omega \to 0:\quad N_z &\to 0, \quad m\left(1 + \cos^2 x_1\right)\ddot x_1 - m\sin x_1\cos x_1\,\dot x_1^2 = -mg\cos x_1 + k\cos x_1\left(2 - \sin x_1\right) \quad &\text{(bead on a fixed wire)} \\
> k \to 0\ (\lambda \to \infty):\quad \lambda - 3 &\gt 0, \quad 1 - \lambda \lt 0 \quad &\text{(stability boxes: the trough stable, the crest unstable)} \\
> k \to \infty\ (\lambda \to 0):\quad 1 - \lambda &\gt 0, \quad \lambda - 3 \lt 0 \quad &\text{(the crest stable, the trough unstable)}
> \end{aligned}$$
>
> $$\boxed{\omega \to 0: \ N_z \to 0; \qquad k \to 0: \text{ trough stable}; \qquad k \to \infty: \text{ crest stable}}$$
>
> **Units:** $[\lambda] = [\mathrm{L}]$
> **Meaning:** without spring the bead rests in the trough like any heavy bead; with a very stiff spring it is held on the crest, nearest to the rail.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Bead on the wire y1 = sin x1, release at π without spring (Problem 27)", "intro": "The statement gives no numbers: sample values m = 1 kg, g = 9.81 m/s² and, for the release of part (e), k = 0 and β = ω²/g = 0.03 1/m, below the critical value 0.0405 1/m, so this solution predicts an oscillation (the key swaps the two behaviours: see the discrepancy above; the readouts follow this solution). The front view is the plane of the wire in S1, x1 to the right and y1 up; the turn of the setup about the vertical y1 is not drawn, ω enters the readouts. The blue arrow is the vertical spring up to the rail y1 = 2, drawn for parts (b) to (d) (it carries no force at k = 0). The slider is x1; the default is the release point π. The readouts give ẋ1² of the release at the drawn x1, the reaction there, and the two equations of the critical system evaluated at x1 with β_c (both near zero at x1 = 7.54 m). The archetype's speed and accelerations assume a uniform ẋ1.", "params": {"curve": "sine", "a": 1, "k": 1, "rate": 1, "accel": 0, "umin": 0, "umax": 9, "extent": 5, "m": 1, "g": 9.81, "w": 0.54249424, "bet": 0.03, "betc": 0.0405, "lam": 2.0}, "defaults": {"u": 3.141593}, "view": "front", "sliders": {"u": {"label": "Axial position x1 (m)", "step": 0.01}}, "readouts": [{"label": "(e) Ṽ(x1) = 2 sin x1 − βx1², β = 0.03 1/m", "expr": "(2*sin(u) - bet*u^2)", "unit": "m", "digits": 4}, {"label": "(e) ẋ1² = g[Ṽ(π) − Ṽ(x1)]/(1 + cos²x1)", "expr": "(g*((2*sin(pi) - bet*pi^2) - (2*sin(u) - bet*u^2))/(1 + cos(u)^2))", "unit": "m²/s²", "digits": 4}, {"label": "(e) Critical system: 2 sin x − β_c x² + β_c π²", "expr": "2*sin(u) - betc*u^2 + betc*pi^2", "unit": "m", "digits": 4}, {"label": "(e) Critical system: cos x − β_c x", "expr": "cos(u) - betc*u", "unit": "", "digits": 4}, {"label": "(b) N_z = −2mωẋ1 (k = 0, ẋ1 positive)", "expr": "-2*m*w*sqrt((g*((2*sin(pi) - bet*pi^2) - (2*sin(u) - bet*u^2))/(1 + cos(u)^2)))", "unit": "N", "digits": 4}, {"label": "(b) N_y with k = 0, [m(ω²x1 cos x1 − ẋ1² sin x1) + mg]/(1 + cos²x1)", "expr": "((m*(w^2*u*cos(u) - (g*((2*sin(pi) - bet*pi^2) - (2*sin(u) - bet*u^2))/(1 + cos(u)^2))*sin(u)) + m*g)/(1 + cos(u)^2))", "unit": "N", "digits": 4}, {"label": "(b) N_x = −N_y cos x1", "expr": "-((m*(w^2*u*cos(u) - (g*((2*sin(pi) - bet*pi^2) - (2*sin(u) - bet*u^2))/(1 + cos(u)^2))*sin(u)) + m*g)/(1 + cos(u)^2))*cos(u)", "unit": "N", "digits": 4}, {"label": "(d) ω = 0, sample λ = mg/k = 2: sin x1 = 2 − λ at x1 = π − arcsin(2 − λ)", "expr": "pi - asin(2 - lam)", "unit": "m", "digits": 4}, {"label": "(e) Rate of the setup, ω = √(βg)", "expr": "sqrt(bet*g)", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "spring to the rail", "at": ["x", "y", "z"], "comp": ["0", "0", "2 - z"], "scale": 1, "cls": "m3-b1"}]}

---

