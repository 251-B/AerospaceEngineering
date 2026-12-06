---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-37
title: "Problem 37: Particle on a Spinning Elliptic Cone"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 37: Particle on a Spinning Elliptic Cone"
heading_solution: "Problem 37: Particle on a Spinning Elliptic Cone"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 37: Particle on a Spinning Elliptic Cone

## Statement

A heavy point particle $P$ with mass $m$ moves without friction on a cone of elliptic cross-section as shown in the figure. We define an auxiliary reference frame $S_1 : \{O; \mathcal{B}_1\}$ attached to the cone. The cone is defined in term [sic] of two parameters $\zeta$, $\beta$ as

$$ \text{Elliptic cone:} \quad \begin{cases} x_1 = \zeta\cos\beta \\ y_1 = 2\zeta\sin\beta \\ z_1 = \zeta \end{cases} \qquad (5) $$

The cone spins about its $Oz_1$ axis at a constant angular rate $\Omega$ with respect to the inertial reference frame $S_0 : \{O; \mathcal{B}_0\}$. At time $t = 0$, the reference frame $S_1$ coincides with $S_0$, the particle $P$ is located at $\mathbf{r}^P_{1,0} = 2\mathbf{j}_1 + \mathbf{k}_1$, and has a velocity $\mathbf{v}^P_{1,0} = \mathbf{i}_1$.

![[attachments/EM/T5-P37-figure.png]]
*Figure: Elliptic cone with vertex O and vertical axis z0 = z1, frame S1 rotated by the angle Omega t about z0, particle P on the cone, gravity g downward Source: Problems.pdf, p. 25.*

* **(a)** How many degrees of freedom does the particle motion have?
* **(b)** Obtain the general expression for the position, velocity, and acceleration of $P$ **in reference frame $S_1$** as a function of $\zeta$, $\beta$ and their derivatives. Remember to define any unit vectors that you use in terms of the vectors of $\mathcal{B}_0$.
* **(c)** Identify and express mathematically all the forces acting on $P$ as seen from $S_1$.
* **(d)** Obtain two second-order differential equations for the evolution of $\zeta$, $\beta$ in time, which do not depend on any other unknowns in the problem.
* **(e)** Find, justify, and write down one conservation law in this problem, including the value of any constants there might be.
* **(f)** Find the equilibrium positions for $P$ in $S_1$ for $\zeta \gt 0$ as a function of the constants of the problem.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ moves without friction on a cone of elliptic cross-section, with vertex $O$ and vertical axis, described by the parameters $\zeta$ and $\beta$; the cone spins about its axis at the constant rate $\Omega$, and at the start the frames coincide, with the particle at $2\,\mathbf j_1 + \mathbf k_1$ and the velocity $\mathbf i_1$ (Problems.pdf, p. 25). The statement asks for the degrees of freedom, the position, velocity and acceleration in $S_1$, the forces seen from $S_1$, two equations of motion free of other unknowns, one conservation law with its constant, and the equilibria for positive $\zeta$. The cone is at rest in $S_1$, so the solution works there, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $O$ the vertex (fixed), $\mathbf k_0$ vertical, up |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$, attached to the cone: $\mathbf k_1 = \mathbf k_0$ along its axis, $\mathbf i_1$ and $\mathbf j_1$ along the axes of its elliptic sections; it turns by $\Omega t$ about $\mathbf k_0$, from $x_0$ towards $y_0$ (figure), and coincides with $S_0$ at $t = 0$ |
| Cone | $x_1 = \zeta\cos\beta$, $y_1 = 2\zeta\sin\beta$, $z_1 = \zeta$ (Eq. (5) of the statement), fixed in $S_1$ |
| Surface vectors at $P$ | $\mathbf e_\zeta$ and $\mathbf e_\beta$ (tangent, not unit; deduced below), unit normal $\mathbf n$ |
| Coordinates | $\zeta$ (height above the vertex), $\beta$ (angular parameter of the elliptic section, not the polar angle) |
| Data | $m$ [kg], $g$ [m s$^{-2}$], $\Omega$ [rad s$^{-1}$]; initial position $2\,\mathbf j_1 + \mathbf k_1$ and velocity $\mathbf i_1$ |
| Unknowns | $\zeta(t)$, $\beta(t)$ and the reaction $N\,\mathbf n$ |
| Applied forces | weight $-mg\,\mathbf k_1$ |
| Inertia forces (in $S_1$) | centrifugal and Coriolis; no origin or Euler terms (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial; uniform gravity; smooth contact; $\Omega$ constant |
| Readings | (1) The initial data carry no units; they are read in SI units (metres and metres per second); with another unit of length the numbers of the constant of part (e) change accordingly. (2) The contact is taken as bilateral (the normal reaction may take either sign); the particle is on the inner surface of the cone, and the equilibria of part (f) need a positive reaction along the inward normal, which is checked there |

#### (a) Degrees of freedom

> [!derivation] Equation of the cone and number of degrees of freedom
> **Law:** elimination of the parameters; a holonomic constraint removes one coordinate
> **Source:** Notes.pdf, Eq. 6.3; Problems.pdf, p. 25
>
> $$\begin{aligned}
> \cos\beta &= \frac{x_1}{\zeta}, \quad \sin\beta = \frac{y_1}{2\zeta}, \quad \zeta = z_1 \quad &\text{(Eq. (5) solved for the parameters)} \\
> \cos^2\beta + \sin^2\beta &= \frac{x_1^2}{z_1^2} + \frac{y_1^2}{4z_1^2} = 1 \;\Rightarrow\; x_1^2 + \frac{y_1^2}{4} - z_1^2 = 0 \quad &\text{(Pythagorean identity)} \\
> \text{degrees of freedom} &= 3 - 1 = 2 \quad &\text{(one holonomic constraint, fixed in $S_1$)}
> \end{aligned}$$
>
> $$\boxed{x_1^2 + \frac{y_1^2}{4} - z_1^2 = 0, \qquad \text{2 degrees of freedom: } \zeta,\ \beta}$$
>
> **Units:** $[x_1^2] = [y_1^2] = [z_1^2] = [\mathrm{L^2}]$
> **Meaning:** each horizontal section at the height $\zeta$ is an ellipse of semi-axes $\zeta$ along $\mathbf i_1$ and $2\zeta$ along $\mathbf j_1$.

### Change of Basis and Position Vector

![[attachments/EM-SOL/p37-top-view.svg]]

> [!derivation] Basis of the cone: rotation by Omega t about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf k_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf j_0$, the cross product of $\mathbf k_0$ and $\mathbf i_0$, points up the page. The figure measures $\Omega t$ from $x_0$ towards $y_0$, so the cone turns counterclockwise in this view. $\mathbf i_1$ is $\mathbf i_0$ turned by $\Omega t$: hypotenuse 1, adjacent leg $\cos\Omega t$ along $\mathbf i_0$, opposite leg $\sin\Omega t$ along plus $\mathbf j_0$. $\mathbf j_1$ is $\mathbf j_0$ turned by the same angle; the counterclockwise turn carries its tip to the left, so its opposite leg $\sin\Omega t$ lies along minus $\mathbf i_0$ (the minus sign).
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
> **Meaning:** these are the unit vectors of $\mathcal B_1$ in terms of $\mathcal B_0$, as the statement asks; at the start the matrix is the identity and the frames coincide.

![[attachments/EM-SOL/p37-section.svg]]

> [!derivation] Position vector of P: the elliptic section through P
> **Law:** position up the axis and across the horizontal section; auxiliary circle; stretch of the ellipse
> **Source:** Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 3.16; Problems.pdf, p. 25
>
> The section at the height $\zeta$ is seen from above. Draw the auxiliary circle of radius $\zeta$ and its point $B$ at the polar angle $\beta$: in the shaded right triangle with hypotenuse $OB$, of length $\zeta$, the leg adjacent to $\beta$ is $\zeta\cos\beta$ along $\mathbf i_1$ and the opposite leg is $\zeta\sin\beta$ along $\mathbf j_1$. The point $P$ of the ellipse has the same abscissa and twice the ordinate: the ellipse is the circle stretched by 2 along $\mathbf j_1$. So $\beta$ is the polar angle of $B$, not of $P$; the polar angle $\alpha$ of the horizontal projection of $P$ is related to it below.
>
> $$\begin{aligned}
> \mathbf r_0^O &= \mathbf 0, \quad \mathbf r_0^P = \mathbf r_1^P = \zeta\,\mathbf k_1 + \zeta\cos\beta\,\mathbf i_1 + 2\zeta\sin\beta\,\mathbf j_1 \quad &\text{(up the axis, then across the section; Eq. 3.16)} \\
> \tan\alpha &= \frac{y_1}{x_1} = \frac{2\zeta\sin\beta}{\zeta\cos\beta} = 2\tan\beta \quad &\text{(polar angle of the projection)} \\
> \zeta_0 &= 1, \quad \zeta_0\cos\beta_0 = 0, \quad 2\zeta_0\sin\beta_0 = 2 \;\Rightarrow\; \beta_0 = \tfrac{\pi}{2} \quad &\text{(initial position $2\,\mathbf j_1 + \mathbf k_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = \zeta\cos\beta\,\mathbf i_1 + 2\zeta\sin\beta\,\mathbf j_1 + \zeta\,\mathbf k_1, \qquad \zeta(0) = 1\ \mathrm{m}, \ \beta(0) = \tfrac{\pi}{2}}$$
>
> **Units:** $[\zeta] = [\mathrm{L}]$; $[\beta] = [1]$
> **Meaning:** the two angles coincide only on the axes of the ellipse; at the start the particle is at the end of the long axis of the section at height 1 m.

![[attachments/EM-SOL/p37-sections.svg]]

> [!derivation] Tangent vectors and unit normal of the cone
> **Law:** tangent vectors as partial derivatives of the position; normal as their vector product
> **Source:** Notes.pdf, Eq. 6.3; Notes.pdf, Eq. 6.9; Notes.pdf, Eq. 6.10; Problems.pdf, p. 25
>
> The determinant is expanded along its first row, with the cofactor signs plus, minus, plus.
>
> $$\begin{aligned}
> \mathbf e_\zeta &= \frac{\partial\mathbf r_1^P}{\partial\zeta} = \cos\beta\,\mathbf i_1 + 2\sin\beta\,\mathbf j_1 + \mathbf k_1 \quad &\text{(along the generator through $P$)} \\
> \frac{\partial\mathbf r_1^P}{\partial\beta} &= \zeta\,\mathbf e_\beta, \quad \mathbf e_\beta = -\sin\beta\,\mathbf i_1 + 2\cos\beta\,\mathbf j_1 \quad &\text{(tangent to the ellipse; $\tfrac{d}{d\beta}\cos\beta = -\sin\beta$)} \\
> \mathbf e_\zeta\times\mathbf e_\beta &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr \cos\beta & 2\sin\beta & 1 \cr -\sin\beta & 2\cos\beta & 0 \end{vmatrix} = (+1)\left(0 - 2\cos\beta\right)\mathbf i_1 + (-1)\left(0 + \sin\beta\right)\mathbf j_1 + (+1)\left(2\cos^2\beta + 2\sin^2\beta\right)\mathbf k_1 \quad &\text{(first row; cofactor signs)} \\
> \left|\mathbf e_\zeta\times\mathbf e_\beta\right|^2 &= 4\cos^2\beta + \sin^2\beta + 4 = 5 + 3\cos^2\beta \quad &\text{(squared length)} \\
> \nabla\left(x_1^2 + \tfrac14 y_1^2 - z_1^2\right) &= \left(2x_1,\ \tfrac12 y_1,\ -2z_1\right) = -\zeta\left(-2\cos\beta,\ -\sin\beta,\ 2\right) \quad &\text{(check: parallel to the normal)} \\
> \mathbf e_\zeta\cdot\mathbf e_\beta &= -\sin\beta\cos\beta + 4\sin\beta\cos\beta = 3\sin\beta\cos\beta \quad &\text{(the tangent vectors are not orthogonal in general)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_\zeta = \cos\beta\,\mathbf i_1 + 2\sin\beta\,\mathbf j_1 + \mathbf k_1, \quad \mathbf e_\beta = -\sin\beta\,\mathbf i_1 + 2\cos\beta\,\mathbf j_1, \quad \mathbf n = \frac{-2\cos\beta\,\mathbf i_1 - \sin\beta\,\mathbf j_1 + 2\,\mathbf k_1}{\sqrt{5 + 3\cos^2\beta}}}$$
>
> **Units:** $[\mathbf e_\zeta] = [\mathbf e_\beta] = [\mathbf n] = [1]$
> **Meaning:** the normal points into the cone and upwards. In the vertical plane $x_1z_1$ the generators make 45 degrees with the horizontal (legs $\zeta$ and $\zeta$, hypotenuse $\zeta\sqrt2$); in the plane $y_1z_1$ they rise one for two across (legs $2\zeta$ and $\zeta$, hypotenuse $\zeta\sqrt5$), as drawn.

### Kinematics

> [!derivation] Motion of the cone frame and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \Omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \mathbf 0, \quad \mathbf v_0^O = \mathbf a_0^O = \mathbf 0 \quad &\text{(rotation about the fixed vertical; $\Omega$ constant; vertex fixed)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \Omega\,\mathbf k_1\times\mathbf i_1 = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \Omega\,\mathbf k_1\times\mathbf j_1 = -\Omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(\cos\Omega t\,\mathbf i_0 + \sin\Omega t\,\mathbf j_0\right) &= -\Omega\sin\Omega t\,\mathbf i_0 + \Omega\cos\Omega t\,\mathbf j_0 = \Omega\,\mathbf j_1 \quad &\text{(check: chain rule)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\Omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0}$$
>
> **Units:** $[\Omega] = [\mathrm{T^{-1}}]$
> **Meaning:** in $S_1$ the unit vectors are constant; in $S_0$ the horizontal ones turn with the cone.

#### (b) Position, velocity and acceleration in S1

> [!derivation] Relative velocity and relative acceleration
> **Law:** time derivatives in $S_1$, where $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ are constant; chain rule and product rule
> **Source:** Notes.pdf, Eq. 3.7; Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Problems.pdf, p. 25
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\zeta\cos\beta\right) &= \dot\zeta\cos\beta - \zeta\sin\beta\,\dot\beta, \quad \frac{d}{dt}\left(2\zeta\sin\beta\right) = 2\dot\zeta\sin\beta + 2\zeta\cos\beta\,\dot\beta \quad &\text{(product rule; chain rule)} \\
> \mathbf v_1^P &= \left(\dot\zeta\cos\beta - \zeta\dot\beta\sin\beta\right)\mathbf i_1 + 2\left(\dot\zeta\sin\beta + \zeta\dot\beta\cos\beta\right)\mathbf j_1 + \dot\zeta\,\mathbf k_1 = \dot\zeta\,\mathbf e_\zeta + \zeta\dot\beta\,\mathbf e_\beta \quad &\text{(Eq. 3.19; tangent to the cone)} \\
> \frac{d}{dt}\left(\dot\zeta\cos\beta - \zeta\dot\beta\sin\beta\right) &= \ddot\zeta\cos\beta - \dot\zeta\dot\beta\sin\beta - \dot\zeta\dot\beta\sin\beta - \zeta\ddot\beta\sin\beta - \zeta\dot\beta^2\cos\beta \quad &\text{(product rule on each term)} \\
> \frac{d}{dt}\left(\dot\zeta\sin\beta + \zeta\dot\beta\cos\beta\right) &= \ddot\zeta\sin\beta + \dot\zeta\dot\beta\cos\beta + \dot\zeta\dot\beta\cos\beta + \zeta\ddot\beta\cos\beta - \zeta\dot\beta^2\sin\beta \quad &\text{(product rule on each term)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf v_1^P = \left(\dot\zeta\cos\beta - \zeta\dot\beta\sin\beta\right)\mathbf i_1 + 2\left(\dot\zeta\sin\beta + \zeta\dot\beta\cos\beta\right)\mathbf j_1 + \dot\zeta\,\mathbf k_1, \cr \mathbf a_1^P = \left[\left(\ddot\zeta - \zeta\dot\beta^2\right)\cos\beta - \left(2\dot\zeta\dot\beta + \zeta\ddot\beta\right)\sin\beta\right]\mathbf i_1 + 2\left[\left(\ddot\zeta - \zeta\dot\beta^2\right)\sin\beta + \left(2\dot\zeta\dot\beta + \zeta\ddot\beta\right)\cos\beta\right]\mathbf j_1 + \ddot\zeta\,\mathbf k_1 \end{gathered}}$$
>
> **Units:** $[\dot\zeta] = [\zeta\dot\beta] = [\mathrm{L\,T^{-1}}]$; $[\ddot\zeta] = [\zeta\dot\beta^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** with the unit vectors of $\mathcal B_1$ written in $\mathcal B_0$ in the rotation box, these are the vectors the statement asks for, as seen from $S_1$.

> [!derivation] Initial rates
> **Law:** the velocity of part (b) written at the start, matched with the datum
> **Source:** Problems.pdf, p. 25
>
> $$\begin{aligned}
> \mathbf v_1^P(0) &= \left(\dot\zeta_0\cdot 0 - 1\cdot\dot\beta_0\cdot 1\right)\mathbf i_1 + 2\left(\dot\zeta_0\cdot 1 + 1\cdot\dot\beta_0\cdot 0\right)\mathbf j_1 + \dot\zeta_0\,\mathbf k_1 = -\dot\beta_0\,\mathbf i_1 + 2\dot\zeta_0\,\mathbf j_1 + \dot\zeta_0\,\mathbf k_1 \quad &\text{($\zeta_0 = 1$, $\beta_0 = \pi/2$)} \\
> -\dot\beta_0\,\mathbf i_1 + 2\dot\zeta_0\,\mathbf j_1 + \dot\zeta_0\,\mathbf k_1 &= \mathbf i_1 \;\Rightarrow\; \dot\beta_0 = -1\ \mathrm{rad\,s^{-1}}, \quad \dot\zeta_0 = 0 \quad &\text{(three components; the second agrees with the third)}
> \end{aligned}$$
>
> $$\boxed{\dot\zeta(0) = 0, \qquad \dot\beta(0) = -1\ \mathrm{rad\,s^{-1}}}$$
>
> **Units:** $[\dot\beta] = [\mathrm{T^{-1}}]$
> **Meaning:** the initial velocity is horizontal and tangent to the section: the particle starts along the ellipse, towards decreasing $\beta$.

> [!derivation] Absolute acceleration: centripetal and Coriolis terms
> **Law:** time derivative in $S_0$ of the position written in the turning basis; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> Write the position as $x_1\,\mathbf i_1 + y_1\,\mathbf j_1 + z_1\,\mathbf k_1$ with the components of part (b); their time derivatives are the components of the relative velocity.
>
> $$\begin{aligned}
> \mathbf v_0^P &= \dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + \dot z_1\,\mathbf k_1 + x_1\Omega\,\mathbf j_1 - y_1\Omega\,\mathbf i_1 = \mathbf v_1^P + \Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right) \quad &\text{(product rule; derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> \left.\frac{d\mathbf v_1^P}{dt}\right|_0 &= \mathbf a_1^P + \Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) \quad &\text{(product rule; the turning of the basis inside $\mathbf v_1^P$)} \\
> \left.\frac{d}{dt}\right|_0\left[\Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right)\right] &= \Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) - \Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) \quad &\text{(product rule; derivatives of $\mathbf j_1$, $\mathbf i_1$)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P &= 2\Omega\,\mathbf k_1\times\left(\dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + \dot z_1\,\mathbf k_1\right) = 2\Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) \quad &\text{(the two equal terms: Coriolis)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \Omega\,\mathbf k_1\times\Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right) = -\Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) \quad &\text{(the last term: centripetal)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = \mathbf a_1^P - \Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) + 2\Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right)}$$
>
> **Units:** $[\Omega^2x_1] = [\Omega\dot x_1] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** both rotation terms are horizontal; with the vertex fixed and the rate constant there are no origin or Euler terms.

### Forces and Equations of Motion

![[attachments/EM-SOL/p37-fbd.svg]]

#### (c) Forces acting on P as seen from S1

> [!derivation] Actual and inertia forces on the particle
> **Law:** weight; smooth reaction along the normal; inertia forces of a non-inertial frame
> **Source:** Notes.pdf, Eq. 4.62; Notes.pdf, Eq. 6.11; [Lecture 5, Slide 28]; [Lecture 5, Slide 30]
>
> $$\begin{aligned}
> \mathbf W &= -mg\,\mathbf k_1, \quad \mathbf N = N\,\mathbf n \quad &\text{(weight; smooth contact)} \\
> \mathbf F_A &= -m\,\mathbf a_0^O = \mathbf 0, \quad \mathbf F_E = -m\,\boldsymbol\alpha_{10}\times\mathbf r_1^P = \mathbf 0 \quad &\text{(vertex fixed; $\Omega$ constant)} \\
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = m\Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) = m\Omega^2\zeta\left(\cos\beta\,\mathbf i_1 + 2\sin\beta\,\mathbf j_1\right) \quad &\text{(composition box times $-m$)} \\
> \mathbf F_{COR} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = 2m\Omega\left(\dot y_1\,\mathbf i_1 - \dot x_1\,\mathbf j_1\right) \quad &\text{(composition box times $-m$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf W = -mg\,\mathbf k_1, \quad \mathbf N = N\,\frac{-2\cos\beta\,\mathbf i_1 - \sin\beta\,\mathbf j_1 + 2\,\mathbf k_1}{\sqrt{5 + 3\cos^2\beta}}, \quad \mathbf F_C = m\Omega^2\zeta\left(\cos\beta\,\mathbf i_1 + 2\sin\beta\,\mathbf j_1\right), \cr \mathbf F_{COR} = 4m\Omega\left(\dot\zeta\sin\beta + \zeta\dot\beta\cos\beta\right)\mathbf i_1 - 2m\Omega\left(\dot\zeta\cos\beta - \zeta\dot\beta\sin\beta\right)\mathbf j_1 \end{gathered}}$$
>
> **Units:** $[mg] = [m\Omega^2\zeta] = [m\Omega\dot\zeta] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** two actual forces and two inertia forces; the centrifugal force points horizontally away from the axis, the Coriolis force is horizontal and normal to the horizontal relative velocity. Newton's second law in $S_1$ is the sum of the four equal to the mass times the relative acceleration (Eq. 4.63).

#### (d) Two equations of motion free of the reaction

> [!derivation] Projections on the two tangent vectors
> **Law:** Newton's second law in a non-inertial frame projected on $\mathbf e_\zeta$ and $\mathbf e_\beta$, which are normal to the reaction
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.11; [Lecture 5, Slide 28]; Problems.pdf, p. 25
>
> Write $a$ for $\ddot\zeta - \zeta\dot\beta^2$ and $b$ for $2\dot\zeta\dot\beta + \zeta\ddot\beta$, the two brackets of the relative acceleration.
>
> $$\begin{aligned}
> \mathbf n\cdot\mathbf e_\zeta &\propto -2\cos^2\beta - 2\sin^2\beta + 2 = 0, \quad \mathbf n\cdot\mathbf e_\beta \propto 2\cos\beta\sin\beta - 2\sin\beta\cos\beta = 0 \quad &\text{(the reaction drops out)} \\
> \mathbf a_1^P\cdot\mathbf e_\zeta &= a\left(\cos^2\beta + 4\sin^2\beta\right) + b\left(-\sin\beta\cos\beta + 4\sin\beta\cos\beta\right) + \ddot\zeta = \ddot\zeta + a\left(1 + 3\sin^2\beta\right) + 3b\sin\beta\cos\beta \quad &\text{(components of part (b))} \\
> \mathbf W\cdot\mathbf e_\zeta &= -mg, \quad \mathbf F_C\cdot\mathbf e_\zeta = m\Omega^2\zeta\left(\cos^2\beta + 4\sin^2\beta\right) = m\Omega^2\zeta\left(1 + 3\sin^2\beta\right) \quad &\text{(weight; centrifugal)} \\
> \mathbf F_{COR}\cdot\mathbf e_\zeta &= 4m\Omega\left(\dot\zeta\sin\beta + \zeta\dot\beta\cos\beta\right)\cos\beta - 4m\Omega\left(\dot\zeta\cos\beta - \zeta\dot\beta\sin\beta\right)\sin\beta = 4m\Omega\zeta\dot\beta \quad &\text{(the $\dot\zeta$ terms cancel)} \\
> \mathbf a_1^P\cdot\mathbf e_\beta &= a\left(-\sin\beta\cos\beta + 4\sin\beta\cos\beta\right) + b\left(\sin^2\beta + 4\cos^2\beta\right) = 3a\sin\beta\cos\beta + b\left(1 + 3\cos^2\beta\right) \quad &\text{(components of part (b))} \\
> \mathbf W\cdot\mathbf e_\beta &= 0, \quad \mathbf F_C\cdot\mathbf e_\beta = m\Omega^2\zeta\left(-\cos\beta\sin\beta + 4\sin\beta\cos\beta\right) = 3m\Omega^2\zeta\sin\beta\cos\beta \quad &\text{(weight; centrifugal)} \\
> \mathbf F_{COR}\cdot\mathbf e_\beta &= -4m\Omega\left(\dot\zeta\sin\beta + \zeta\dot\beta\cos\beta\right)\sin\beta - 4m\Omega\left(\dot\zeta\cos\beta - \zeta\dot\beta\sin\beta\right)\cos\beta = -4m\Omega\dot\zeta \quad &\text{(the $\dot\beta$ terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \ddot\zeta + \left(\ddot\zeta - \zeta\dot\beta^2\right)\left(1 + 3\sin^2\beta\right) + 3\left(2\dot\zeta\dot\beta + \zeta\ddot\beta\right)\cos\beta\sin\beta = -g + \Omega^2\zeta\left(1 + 3\sin^2\beta\right) + 4\Omega\zeta\dot\beta \cr 3\left(\ddot\zeta - \zeta\dot\beta^2\right)\cos\beta\sin\beta + \left(2\dot\zeta\dot\beta + \zeta\ddot\beta\right)\left(1 + 3\cos^2\beta\right) = 3\Omega^2\zeta\cos\beta\sin\beta - 4\Omega\dot\zeta \end{gathered}}$$
>
> **Units:** every term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** two second-order equations for $\zeta$ and $\beta$ alone, with the initial conditions $\zeta$ equal to 1 m, $\beta$ a quarter turn, zero rate of $\zeta$ and minus 1 rad/s for the rate of $\beta$. The Coriolis terms couple them antisymmetrically. The third projection, on $\mathbf n$, would give the reaction.

### Answers and Checks

#### (e) A conservation law: the energy of the relative motion

> [!derivation] Why the energy in S1 is conserved, and its value
> **Law:** power of each force on the relative velocity; potentials of the weight and of the centrifugal force; initial conditions
> **Source:** Notes.pdf, Eq. 4.14; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> Two reasons. First, the forces that do no work in $S_1$: the reaction (the cone is at rest in $S_1$ and the relative velocity is tangent to it), the Coriolis force (normal to the relative velocity), and the origin and Euler forces, which vanish. Second, the forces that work have potentials of the position in $S_1$: the weight, constant in $S_1$ because $\mathbf k_1$ is the fixed vertical, and the centrifugal force, because the rate is constant and the axis fixed. The squared distance to the axis is the sum of the squares of $x_1$ and $y_1$.
>
> $$\begin{aligned}
> \mathbf N\cdot\mathbf v_1^P &= N\,\mathbf n\cdot\left(\dot\zeta\,\mathbf e_\zeta + \zeta\dot\beta\,\mathbf e_\beta\right) = 0, \quad \mathbf F_{COR}\cdot\mathbf v_1^P = 2m\Omega\left(\dot y_1\dot x_1 - \dot x_1\dot y_1\right) = 0 \quad &\text{(no power)} \\
> V_1 &= mgz_1 - \tfrac12 m\Omega^2\left(x_1^2 + y_1^2\right) = mg\zeta - \tfrac12 m\Omega^2\zeta^2\left(\cos^2\beta + 4\sin^2\beta\right) = mg\zeta - \tfrac12 m\Omega^2\zeta^2\left(1 + 3\sin^2\beta\right) \quad &\text{(Eq. 4.14; Slide 30)} \\
> \left|\mathbf v_1^P\right|^2 &= \left(\dot\zeta\cos\beta - \zeta\dot\beta\sin\beta\right)^2 + 4\left(\dot\zeta\sin\beta + \zeta\dot\beta\cos\beta\right)^2 + \dot\zeta^2 \quad &\text{(components of part (b))} \\
> &= \left(2 + 3\sin^2\beta\right)\dot\zeta^2 + \left(1 + 3\cos^2\beta\right)\zeta^2\dot\beta^2 + 6\zeta\dot\zeta\dot\beta\sin\beta\cos\beta \quad &\text{(squares expanded; cross terms $-2 + 8 = 6$)} \\
> \frac{dE_1^P}{dt} &= \dot\zeta\left(m\,\mathbf a_1^P - \mathbf W - \mathbf F_C\right)\cdot\mathbf e_\zeta + \zeta\dot\beta\left(m\,\mathbf a_1^P - \mathbf W - \mathbf F_C\right)\cdot\mathbf e_\beta = \dot\zeta\left(4m\Omega\zeta\dot\beta\right) + \zeta\dot\beta\left(-4m\Omega\dot\zeta\right) = 0 \quad &\text{(check with the two equations of part (d))} \\
> E_1^P(0) &= \tfrac12 m\left|\mathbf i_1\right|^2 + mg\cdot 1 - \tfrac12 m\Omega^2\cdot 1^2\left(1 + 3\cdot 1\right) = m\left(\tfrac12 + g - 2\Omega^2\right) \quad &\text{(initial data, SI units)}
> \end{aligned}$$
>
> $$\boxed{\frac{m}{2}\left[\left(2 + 3\sin^2\beta\right)\dot\zeta^2 + \left(1 + 3\cos^2\beta\right)\zeta^2\dot\beta^2 + 6\zeta\dot\zeta\dot\beta\sin\beta\cos\beta\right] + mg\zeta - \frac{m}{2}\Omega^2\zeta^2\left(1 + 3\sin^2\beta\right) = m\left(\tfrac12 + g - 2\Omega^2\right)}$$
>
> **Units:** $[m\dot\zeta^2] = [mg\zeta] = [m\Omega^2\zeta^2] = [\mathrm{M\,L^2\,T^{-2}}]$; the constant is $m(\tfrac12\ \mathrm{m^2\,s^{-2}} + g\cdot 1\ \mathrm{m} - 2\Omega^2\cdot 1\ \mathrm{m^2})$
> **Meaning:** the energy of the motion relative to the cone is constant. The angular momentum about the axis is not: the section is not circular, so the normal reaction has a moment about the axis (next box).

> [!derivation] Why the angular momentum about the axis is not conserved
> **Law:** moment of the reaction about the vertical axis
> **Source:** Notes.pdf, Eq. 4.48; Notes.pdf, Eq. 4.53
>
> The weight is parallel to the axis; the reaction is the only force with an axial moment. Its component along $\mathbf k_1$ is the first component of the position times the second of the force minus the second times the first.
>
> $$\begin{aligned}
> \left(\mathbf r_1^P\times\mathbf N\right)\cdot\mathbf k_1 &= \frac{N}{\sqrt{5 + 3\cos^2\beta}}\left[\zeta\cos\beta\left(-\sin\beta\right) - 2\zeta\sin\beta\left(-2\cos\beta\right)\right] = \frac{3N\zeta\sin\beta\cos\beta}{\sqrt{5 + 3\cos^2\beta}} \quad &\text{(components of the position and of the normal)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_O\cdot\mathbf k_1 = \frac{3N\zeta\sin\beta\cos\beta}{\sqrt{5 + 3\cos^2\beta}} \ne 0 \text{ in general}}$$
>
> **Units:** $[N\zeta] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** only on the principal planes of the cone, where the product of the sine and cosine vanishes, does the reaction pass through the axis; on a circular cone it always would.

#### (f) Equilibrium positions in S1 for positive zeta

> [!derivation] Equilibria and the reaction there
> **Law:** relative equilibrium: constant coordinates, so the rates and accelerations vanish in the two equations of part (d)
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6; Problems.pdf, p. 25
>
> $$\begin{aligned}
> \mathbf e_\beta:\ 0 &= 3\Omega^2\zeta\cos\beta\sin\beta = \tfrac32\Omega^2\zeta\sin 2\beta \;\Rightarrow\; \beta = 0,\ \tfrac{\pi}{2},\ \pi,\ \tfrac{3\pi}{2} \quad &\text{($\zeta \gt 0$, $\Omega \ne 0$)} \\
> \mathbf e_\zeta:\ 0 &= -g + \Omega^2\zeta\left(1 + 3\sin^2\beta\right) \;\Rightarrow\; \zeta_{eq} = \frac{g}{\Omega^2\left(1 + 3\sin^2\beta\right)} \quad &\text{(second equation)} \\
> \beta = 0, \pi:\quad \zeta_{eq} &= \frac{g}{\Omega^2}; \quad \beta = \tfrac{\pi}{2}, \tfrac{3\pi}{2}:\quad \zeta_{eq} = \frac{g}{4\Omega^2} \quad &\text{($\sin^2\beta$ equal to 0 or 1)} \\
> \beta = 0:\quad \mathbf 0 &= -mg\,\mathbf k_1 + m\Omega^2\zeta\,\mathbf i_1 + \frac{N}{\sqrt8}\left(-2\,\mathbf i_1 + 2\,\mathbf k_1\right) \;\Rightarrow\; N = \sqrt2\,mg \gt 0 \quad &\text{(check by the full balance, $\mathbf k_1$ component)} \\
> \beta = \tfrac{\pi}{2}:\quad \mathbf 0 &= -mg\,\mathbf k_1 + 2m\Omega^2\zeta\,\mathbf j_1 + \frac{N}{\sqrt5}\left(-\mathbf j_1 + 2\,\mathbf k_1\right) \;\Rightarrow\; N = \tfrac{\sqrt5}{2}mg \gt 0, \ \zeta = \frac{g}{4\Omega^2} \quad &\text{(check by the full balance)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_1^P = \frac{g}{\Omega^2}\left(\pm\mathbf i_1 + \mathbf k_1\right) \ \ (\beta = 0, \pi), \qquad \mathbf r_1^P = \pm\frac{g}{2\Omega^2}\,\mathbf j_1 + \frac{g}{4\Omega^2}\,\mathbf k_1 \ \ \left(\beta = \tfrac{\pi}{2}, \tfrac{3\pi}{2}\right) \end{gathered}}$$
>
> **Units:** $[g/\Omega^2] = [\mathrm{L}]$
> **Meaning:** the four equilibria lie on the generators of the two principal vertical planes, the only places where the normal lies in the vertical plane through the axis and can balance the weight and the horizontal centrifugal force with nothing left along the section. On the steeper generators (45 degrees) the particle sits four times higher than on the flatter ones. The reaction is positive along the inward normal at all four, so a particle on the inner surface stays in contact there.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Degrees of freedom | 2 ($\zeta$, $\beta$); the cone is $x_1^2 + y_1^2/4 - z_1^2 = 0$ |
| (b) Kinematics in $S_1$ | $\mathbf r_1^P = \zeta\cos\beta\,\mathbf i_1 + 2\zeta\sin\beta\,\mathbf j_1 + \zeta\,\mathbf k_1$; $\mathbf v_1^P$, $\mathbf a_1^P$ as boxed in part (b); $\mathbf i_1 = \cos\Omega t\,\mathbf i_0 + \sin\Omega t\,\mathbf j_0$, $\mathbf j_1 = -\sin\Omega t\,\mathbf i_0 + \cos\Omega t\,\mathbf j_0$, $\mathbf k_1 = \mathbf k_0$ |
| (c) Forces | $-mg\,\mathbf k_1$; $N\,\mathbf n$, $\mathbf n = (-2\cos\beta, -\sin\beta, 2)/\sqrt{5 + 3\cos^2\beta}$; $\mathbf F_C = m\Omega^2\zeta(\cos\beta\,\mathbf i_1 + 2\sin\beta\,\mathbf j_1)$; $\mathbf F_{COR} = 4m\Omega(\dot\zeta\sin\beta + \zeta\dot\beta\cos\beta)\,\mathbf i_1 - 2m\Omega(\dot\zeta\cos\beta - \zeta\dot\beta\sin\beta)\,\mathbf j_1$; origin and Euler forces zero |
| (d) Equations of motion | the two boxed equations of part (d); initial conditions $\zeta(0) = 1$ m, $\beta(0) = \pi/2$, $\dot\zeta(0) = 0$, $\dot\beta(0) = -1$ rad/s |
| (e) Conservation law | energy in $S_1$: $\frac m2[(2 + 3\sin^2\beta)\dot\zeta^2 + (1 + 3\cos^2\beta)\zeta^2\dot\beta^2 + 6\zeta\dot\zeta\dot\beta\sin\beta\cos\beta] + mg\zeta - \frac12 m\Omega^2\zeta^2(1 + 3\sin^2\beta) = m(\frac12 + g - 2\Omega^2)$ (SI units); in general units, with $z_0$ one unit of length and $v_0$ one unit of velocity, the constant is $m(\frac12 v_0^2 + gz_0 - 2\Omega^2z_0^2)$ |
| (f) Equilibria | $\beta = 0, \pi$: $\zeta = g/\Omega^2$; $\beta = \pi/2, 3\pi/2$: $\zeta = g/(4\Omega^2)$ |

**Check against the official key:** Problems.pdf, p. 75 prints the two equations of part (d); they coincide term by term (box below). The key prints nothing for the other parts; the energy is checked against the two equations, and the equilibria by the full force balance in part (f).

> [!derivation] Comparison with the official key
> **Law:** term-by-term comparison
> **Source:** Problems.pdf, p. 75
>
> $$\begin{aligned}
> \text{key, } \mathbf e_\zeta:\ \ddot\zeta + \left(\ddot\zeta - \zeta\dot\beta^2\right)\left(1 + 3\sin^2\beta\right) + 3\left(2\dot\zeta\dot\beta + \zeta\ddot\beta\right)\cos\beta\sin\beta &= -g + \Omega^2\zeta\left(1 + 3\sin^2\beta\right) + 4\Omega\zeta\dot\beta \quad &\text{(first equation of part (d))} \\
> \text{key, } \mathbf e_\beta:\ 3\left(\ddot\zeta - \zeta\dot\beta^2\right)\cos\beta\sin\beta + \left(2\dot\zeta\dot\beta + \zeta\ddot\beta\right)\left(1 + 3\cos^2\beta\right) &= 3\Omega^2\zeta\cos\beta\sin\beta - 4\Omega\dot\zeta \quad &\text{(second equation of part (d))}
> \end{aligned}$$
>
> $$\boxed{\text{both equations coincide with the key}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the signs of the Coriolis terms confirm the sense of rotation read from the figure.

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.31; Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> \Omega \to 0:\quad \zeta_{eq} &\to \infty \quad &\text{(a fixed smooth cone with its vertex down has no equilibrium above the vertex)} \\
> \Omega \to 0:\quad E_1^P &\to \tfrac12 m\left|\mathbf v_1^P\right|^2 + mg\zeta \quad &\text{(ordinary energy of a fixed cone)} \\
> \beta = \tfrac{\pi}{2}:\quad \mathbf e_\zeta &= 2\,\mathbf j_1 + \mathbf k_1, \quad \mathbf n = \frac{-\mathbf j_1 + 2\,\mathbf k_1}{\sqrt5}, \quad \mathbf e_\zeta\cdot\mathbf n = \frac{-2 + 2}{\sqrt5} = 0 \quad &\text{(generator of the plane $y_1z_1$)}
> \end{aligned}$$
>
> $$\boxed{\Omega \to 0: \ \text{no equilibrium for positive } \zeta, \text{ and the energy becomes the ordinary one}}$$
>
> **Units:** $[g/\Omega^2] = [\mathrm{L}]$
> **Meaning:** the rotation is what holds the particle up the wall of the cone.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Generator β = π/2 of the elliptic cone, through the initial point (Problem 37)", "intro": "Initial data of the statement, P at 2j1 + k1 with the relative velocity i1, read in SI units, and a sample rate Ω = 3 rad/s with g = 9.81 m/s² (the statement gives no values). No archetype draws the elliptic cone; the wire drawn is its generator through the initial point, the line β = π/2 rising at arctan(1/2) from the vertex O along j1 of the cone. The archetype lays its wire along its own i1, so its frame slider is Ωt + 90° and its blue i1 is the j1 of the cone (default 90°, the start, S1 coinciding with S0). The slider q is the distance OP along that generator (default √5 m, the initial point). The green arrow v_1 is the relative velocity i1 of the statement, normal to the generator; the archetype's own relative velocity, along the wire, is zero. The readouts give the energy integral of part (e) at the start, its potential on this generator at the drawn height and the equilibrium condition of part (f).", "params": {"wire": "line", "beta": 26.565051, "hgt": 0, "Omega": 3.0, "qdot": 0, "qmin": 0, "qmax": 3, "extent": 3, "g": 9.81, "m": 1}, "defaults": {"psi": 90, "q": 2.236068}, "sliders": {"psi": {"label": "Frame angle Ωt + 90°"}, "q": {"label": "Distance OP along the generator β = π/2 (m)", "min": 0, "max": 3, "step": 0.01}}, "readouts": [{"label": "Height ζ = OP/√5 on this generator", "expr": "(q/sqrt(5))", "unit": "m", "digits": 4}, {"label": "Height read from the drawing", "expr": "z", "unit": "m", "digits": 4}, {"label": "(e) Energy constant, m(½ + g − 2Ω²)", "expr": "m*(0.5 + g - 2*Omega^2)", "unit": "J", "digits": 4}, {"label": "(e) Potential part on β = π/2, mgζ − ½mΩ²ζ²(1 + 3 sin²β)", "expr": "m*g*(q/sqrt(5)) - 0.5*m*Omega^2*(q/sqrt(5))^2*4", "unit": "J", "digits": 4}, {"label": "(e) Kinetic part with ζ̇ = 0, β̇ = −1 rad/s, ½m(1 + 3 cos²β)ζ²β̇²", "expr": "0.5*m*(q/sqrt(5))^2", "unit": "J", "digits": 4}, {"label": "Sum of the two (equal to the constant at the start)", "expr": "m*g*(q/sqrt(5)) - 0.5*m*Omega^2*(q/sqrt(5))^2*4 + 0.5*m*(q/sqrt(5))^2", "unit": "J", "digits": 4}, {"label": "(d) First equation at rest on β = π/2: −g + 4Ω²ζ (zero at equilibrium)", "expr": "-g + 4*Omega^2*(q/sqrt(5))", "unit": "m/s²", "digits": 4}, {"label": "(f) Equilibrium height g/(4Ω²) on β = ±π/2", "expr": "g/(4*Omega^2)", "unit": "m", "digits": 4}, {"label": "(f) Equilibrium height g/Ω² on β = 0, π", "expr": "g/Omega^2", "unit": "m", "digits": 4}], "vectors": [{"label": "v_1", "at": ["x", "y", "z"], "comp": ["sin(psi)", "-cos(psi)", "0"], "scale": 0.7, "cls": "m3-v"}]}

---

