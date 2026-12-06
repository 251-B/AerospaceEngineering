---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-23
title: "Problem RB-23: Rectangle with a hole on knob"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-23: Rectangle with a hole on knob"
heading_solution: "Problem RB-23: Rectangle with a hole on knob"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-23: Rectangle with a hole on knob

## Statement

A heavy rectangular piece of wood of mass $m$ with a circular hole of radius $a_2$ is positioned on a fixed cylindrical knob of radius $a_1$ as shown below. We want to study the motion of the piece as a rigid body with respect to the inertial reference frame $Ox_1y_1z_1$ of the figure, assuming that the internal surface of the hole is always in contact with the knob at one point $I$ and that the piece rolls without slip over the knob. We call $\theta$ the angle between the longitudinal symmetry axis of the piece and the vertical, and we call $\phi$ the angle between the vector $OI$ and the vertical. Note that the two angles, $\theta$ and $\phi$, do not need to coincide in general. The dimensions of the problem satisfy $h = 2w$, $a_2 = w/\sqrt{2\pi}$, $a_1 = a_2/3$.

![[attachments/EM/T8-RB23-figure.png]]
*Figure: Front view of the rectangular piece of width $h$ and height $w$, with the circular hole of radius $a_2$ centred at $G$, and the axes $x_B$ and $y_B$. Source: Problems.pdf, p. 53.*

![[attachments/EM/T8-RB23-figure-b.png]]
*Figure: Piece on the knob of radius $a_1$ with the centre $O$, the contact point $I$, the inertial axes $x_1$, $y_1$, the body axes $x_B$, $y_B$, the centre $G$, the angles $\phi$ and $\theta$, and the gravity $g$. Source: Problems.pdf, p. 53.*

* **(a)** Compute $I_z$, the moment of inertia of the piece along $z_1$ at $G$, as a function of $m$ and $w$.
* **(b)** Write down the expressions of the velocity and acceleration of point $G$ as a function of $\phi$, $\theta$ and their time derivatives.
* **(c)** Find the relation between $\dot\phi$ and $\dot\theta$ imposing the no-slip condition at $I$.
* **(d)** Write down the equations of motion that yield $\phi$ and the reaction forces as functions of time. Note that you do not need to solve these equations.
* **(e)** From these equations, find the second-order differential equation for the evolution of $\phi$ that does not depend on the reaction forces.
* **(f)** If initially the wood piece is placed such that $G$ and $O$ are along the same vertical with $\theta_0 = 0$, the speed of $G$ is $|\mathbf v_{G0}| = 2wA/3$ [sic] and the piece is rotating counterclockwise, find the initial conditions that should be imposed to integrate the equation from the previous question for $\phi$.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous rectangular plate $b$ of mass $m$, sides $h$ (along its longitudinal symmetry axis) and $w$, with a circular hole of radius $a_2$ centred at the centre of the rectangle. The hole hangs on a fixed cylindrical knob of radius $a_1$ and centre $O$; the inner surface of the hole touches the knob at the single point $I$ and rolls on it without slipping. Gravity acts downwards. The motion is planar, in the plane of the figure.
* **Fixed frame:** $S_1\{O; \mathbf i_1, \mathbf j_1, \mathbf k_1\}$, the frame $Ox_1y_1z_1$ of the statement: $\mathbf i_1$ horizontal to the right, $\mathbf j_1$ vertical upwards and $\mathbf k_1$ out of the paper (⊙). The knob is at rest, so this frame is inertial. The subscript 0 in $\boldsymbol\omega_{B0}$, $\mathbf v_0^G$ and similar symbols denotes this fixed frame.
* **Body frame:** $S_B\{G; \mathbf i_B, \mathbf j_B, \mathbf k_1\}$, with $\mathbf j_B$ along the longitudinal axis $y_B$ (the side $h$) and $\mathbf i_B$ along the short axis $x_B$ (the side $w$), turned by $\theta$ with respect to $S_1$. Read from the figure: $\mathbf j_B$ points up and to the left when $\theta$ is positive, so $\theta$ is counterclockwise about $\mathbf k_1$.
* **Contact basis:** $\mathcal B_c\{\mathbf u_1, \mathbf u_2, \mathbf k_1\}$, with $\mathbf u_2$ along $OI$, turned by $\phi$ with respect to $\mathcal B_1$. Read from the figure: $I$ lies up and to the left of $O$ when $\phi$ is positive, so $\phi$ is also counterclockwise about $\mathbf k_1$.
* **Degrees of freedom:** a plate moving in its plane has three coordinates (two for $G$ and the angle $\theta$). Contact with the knob (Notes.pdf, Eq. 13.1) fixes the distance from $O$ to $G$: two coordinates remain, $\phi$ and $\theta$. Rolling without slip adds one relation between their rates (part (c)), which can be integrated: the plate has **one degree of freedom**.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the plate (with the hole), homogeneous | $m$ | kg |
| Width along $x_B$ | $w$ | m |
| Length along $y_B$ | $h = 2w$ | m |
| Radius of the hole | $a_2 = w/\sqrt{2\pi}$ | m |
| Radius of the knob | $a_1 = a_2/3$ | m |
| Angle of the axis $y_B$ with the vertical | $\theta$, counterclockwise | rad |
| Angle of $OI$ with the vertical | $\phi$, counterclockwise | rad |
| Gravity | $g$, along $-\mathbf j_1$ | m/s$^2$ |
| Initial state, part (f) | $\theta_0 = 0$, $G$ below $O$, speed of $G$ equal to $2wA/3$ [sic], counterclockwise rotation | rad, m/s |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb23-rot-theta.svg]]

> [!derivation] Body basis: rotation by theta about k1
> **Law:** simple rotation about the third axis, positive by the right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View of the plane of the plate with $\mathbf k_1$ out of the paper (⊙), $\mathbf i_1$ to the right and $\mathbf j_1$ up; a positive $\theta$ turns counterclockwise. Triangle of $\mathbf i_B$: hypotenuse 1, adjacent leg along $\mathbf i_1$ (cosine of $\theta$), opposite leg along $\mathbf j_1$ (sine). Triangle of $\mathbf j_B$: hypotenuse 1, adjacent leg along $\mathbf j_1$ (cosine), opposite leg along minus $\mathbf i_1$ (sine), because the counterclockwise turn carries the tip of $\mathbf j_1$ to the left.
>
> $$\begin{aligned}
> \mathbf i_B &= \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1, \qquad \mathbf j_B = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1 \quad &\text{(legs of the two triangles)} \\
> [{}_1R_B] &= \begin{bmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k_1$ in $\mathcal B_1$)} \\
> \det[{}_1R_B] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_1R_B][{}_1R_B]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{B0} &= \dot\theta\,\mathbf k_1, \qquad \boldsymbol\alpha_{B0} = \ddot\theta\,\mathbf k_1 \quad &\text{(rotation about the fixed axis $\mathbf k_1$; $\mathbf k_1$ constant)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1, \qquad \mathbf j_B = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1, \qquad \boldsymbol\omega_{B0} = \dot\theta\,\mathbf k_1, \qquad \boldsymbol\alpha_{B0} = \ddot\theta\,\mathbf k_1}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$; $[\mathrm{T^{-2}}]$
> **Meaning:** the plate is a plane body, so its angular velocity is always normal to the plane; $\theta$ is the angle that the plate itself has turned.

![[attachments/EM-SOL/rb23-contact.svg]]

> [!derivation] Contact basis: rotation by phi about k1
> **Law:** simple rotation about the third axis; Poisson's formula for a basis turning at the rate of $\phi$
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; Notes.pdf, Sec. 9.2
>
> Same view, $\mathbf k_1$ out of the paper (⊙). The unit vector $\mathbf u_2$ is $\mathbf j_1$ turned counterclockwise by $\phi$: hypotenuse 1, adjacent leg along $\mathbf j_1$ (cosine of $\phi$), opposite leg along minus $\mathbf i_1$ (sine). The unit vector $\mathbf u_1$ is $\mathbf i_1$ turned by $\phi$: adjacent leg along $\mathbf i_1$ (cosine), opposite leg along $\mathbf j_1$ (sine). The basis is not attached to the plate: it follows the contact point.
>
> $$\begin{aligned}
> \mathbf u_1 &= \cos\phi\,\mathbf i_1 + \sin\phi\,\mathbf j_1, \qquad \mathbf u_2 = -\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1 \quad &\text{(legs of the two triangles)} \\
> [{}_1R_c] &= \begin{bmatrix} \cos\phi & -\sin\phi & 0 \cr \sin\phi & \cos\phi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf u_1$, $\mathbf u_2$, $\mathbf k_1$ in $\mathcal B_1$)} \\
> \det[{}_1R_c] &= 1\cdot\left(\cos^2\phi + \sin^2\phi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_1R_c][{}_1R_c]^T &= \begin{bmatrix} \cos^2\phi + \sin^2\phi & \cos\phi\sin\phi - \sin\phi\cos\phi & 0 \cr \sin\phi\cos\phi - \cos\phi\sin\phi & \sin^2\phi + \cos^2\phi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf j_1 &= \sin\phi\,\mathbf u_1 + \cos\phi\,\mathbf u_2 \quad &\text{(second row: the inverse is the transpose)} \\
> \dot{\mathbf u}_1 &= \dot\phi\,\mathbf k_1\times\mathbf u_1 = \dot\phi\,\mathbf u_2, \qquad \dot{\mathbf u}_2 = \dot\phi\,\mathbf k_1\times\mathbf u_2 = -\dot\phi\,\mathbf u_1 \quad &\text{(Poisson; $\mathbf k_1\times\mathbf u_1 = \mathbf u_2$, $\mathbf k_1\times\mathbf u_2 = -\mathbf u_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf u_1 = \cos\phi\,\mathbf i_1 + \sin\phi\,\mathbf j_1, \qquad \mathbf u_2 = -\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1, \qquad \dot{\mathbf u}_1 = \dot\phi\,\mathbf u_2, \qquad \dot{\mathbf u}_2 = -\dot\phi\,\mathbf u_1}$$
>
> **Units:** dimensionless; the derivatives in $[\mathrm{T^{-1}}]$
> **Meaning:** $\mathbf u_2$ is the common normal of the knob and the hole at $I$; $\mathbf u_1$ is their common tangent.

> [!derivation] Part (b): position, velocity and acceleration of G
> **Law:** internal tangency of two circles (the centres and the contact point are aligned); derivative of a vector written in a moving basis; product rule
> **Source:** Notes.pdf, Eq. 13.1; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 6]
>
> The knob touches the inside of the hole at $I$, so the centre $O$ of the knob, the centre $G$ of the hole and $I$ lie on the common normal $\mathbf u_2$; $I$ is at $a_1$ from $O$ and at $a_2$ from $G$, on the same side, so $G$ is at $a_2 - a_1$ from $O$ on the side opposite to $I$.
>
> $$\begin{aligned}
> \mathbf r_1^I &= a_1\,\mathbf u_2, \qquad \mathbf r_1^G = \mathbf r_1^I - a_2\,\mathbf u_2 = -\left(a_2 - a_1\right)\mathbf u_2 \quad &\text{(sum of segments along the common normal)} \\
> \mathbf v_1^G &= -\left(a_2 - a_1\right)\dot{\mathbf u}_2 = \left(a_2 - a_1\right)\dot\phi\,\mathbf u_1 \quad &\text{($a_2 - a_1$ constant; Poisson)} \\
> \mathbf a_1^G &= \left(a_2 - a_1\right)\left(\ddot\phi\,\mathbf u_1 + \dot\phi\,\dot{\mathbf u}_1\right) = \left(a_2 - a_1\right)\left(\ddot\phi\,\mathbf u_1 + \dot\phi^2\,\mathbf u_2\right) \quad &\text{(product rule; Poisson)} \\
> a_2 - a_1 &= a_2 - \frac{a_2}{3} = \frac23\,a_2 = \frac{2w}{3\sqrt{2\pi}} \quad &\text{(data)} \\
> \mathbf v_1^G &= \left(a_2 - a_1\right)\dot\phi\left(\cos\phi\,\mathbf i_1 + \sin\phi\,\mathbf j_1\right) \quad &\text{($\mathbf u_1$ in $\mathcal B_1$)} \\
> \mathbf a_1^G &= \left(a_2 - a_1\right)\left[\left(\ddot\phi\cos\phi - \dot\phi^2\sin\phi\right)\mathbf i_1 + \left(\ddot\phi\sin\phi + \dot\phi^2\cos\phi\right)\mathbf j_1\right] \quad &\text{($\mathbf u_1$ and $\mathbf u_2$ in $\mathcal B_1$; collect)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^G = -\frac{2w}{3\sqrt{2\pi}}\,\mathbf u_2, \qquad \mathbf v_1^G = \frac{2w}{3\sqrt{2\pi}}\,\dot\phi\,\mathbf u_1, \qquad \mathbf a_1^G = \frac{2w}{3\sqrt{2\pi}}\left(\ddot\phi\,\mathbf u_1 + \dot\phi^2\,\mathbf u_2\right)}$$
>
> **Units:** $[\mathrm L]$, $[\mathrm{L\,T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$
> **Meaning:** $G$ moves on a circle of radius $a_2 - a_1$ about $O$, about 0.266 times $w$; its position depends on $\phi$ only, because the hole is centred at $G$: the angle $\theta$ of the plate does not change where $G$ is. The term in the square of the rate of $\phi$ points along $\mathbf u_2$, from $G$ towards $O$: it is the centripetal acceleration.

> [!derivation] Part (c): rolling without slip at I
> **Law:** velocity field of the rigid body; rolling without slipping on a body at rest; integration with Barrow's rule
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.5; Notes.pdf, Eq. 13.4; Notes.pdf, Sec. 13.2
>
> The body point of the plate at $I$ must have the velocity of the knob point at $I$, which is zero.
>
> $$\begin{aligned}
> \mathbf v_1^{I(B)} &= \mathbf v_1^G + \boldsymbol\omega_{B0}\times\overrightarrow{GI} = \left(a_2 - a_1\right)\dot\phi\,\mathbf u_1 + \dot\theta\,\mathbf k_1\times\left(a_2\,\mathbf u_2\right) \quad &\text{(velocity field from $G$, Eq. 9.3; $\overrightarrow{GI} = a_2\,\mathbf u_2$)} \\
> &= \left(a_2 - a_1\right)\dot\phi\,\mathbf u_1 - a_2\,\dot\theta\,\mathbf u_1 \quad &\text{($\mathbf k_1\times\mathbf u_2 = -\mathbf u_1$)} \\
> \left(a_2 - a_1\right)\dot\phi - a_2\,\dot\theta &= 0 \quad &\text{(no slip, Eq. 13.5; the normal component is already zero)} \\
> \dot\theta &= \frac{a_2 - a_1}{a_2}\,\dot\phi = \frac23\,\dot\phi \quad &\text{(divide by $a_2$; $a_1 = a_2/3$)} \\
> \int_{\theta_0}^{\theta} d\theta' &= \frac23\int_{\phi_0}^{\phi} d\phi' \quad &\text{(separate and integrate from the initial instant)} \\
> \left[\theta'\right]_{\theta_0}^{\theta} &= \frac23\left[\phi'\right]_{\phi_0}^{\phi} \;\Rightarrow\; \theta - \theta_0 = \frac23\left(\phi - \phi_0\right) \quad &\text{(antiderivative; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\dot\theta = \frac23\,\dot\phi, \qquad \ddot\theta = \frac23\,\ddot\phi, \qquad \theta - \theta_0 = \frac23\left(\phi - \phi_0\right)}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ on both sides; the integrated form in rad
> **Meaning:** the plate turns in the same sense as the contact point travels round the knob, but more slowly: while $I$ goes once round the knob ($\phi$ grows by $2\pi$) the plate turns by two thirds of a turn. The constraint is integrable (holonomic), as for the planar disk of Notes.pdf, Eq. 13.4.

### Center of Mass and Inertia Tensor

![[attachments/EM-SOL/rb23-composite.svg]]

> [!derivation] Part (a): mass distribution and centre of mass
> **Law:** homogeneous plate: mass proportional to area; additivity, the hole entering with negative mass; symmetry
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.8; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 17]
>
> Surface density $\sigma$. The full rectangle $Q$ and the hole $H$ have their centres at the same point, the centre of the rectangle, and both are symmetric about it.
>
> $$\begin{aligned}
> A_Q &= h\,w = 2w^2, \qquad A_H = \pi a_2^2 = \pi\,\frac{w^2}{2\pi} = \frac{w^2}{2} \quad &\text{(areas; data)} \\
> \sigma &= \frac{m}{A_Q - A_H} = \frac{m}{2w^2 - w^2/2} = \frac{2m}{3w^2} \quad &\text{(mass over net area)} \\
> m_Q &= \sigma\,A_Q = \frac{4m}{3}, \qquad m_H = \sigma\,A_H = \frac{m}{3} \quad &\text{(masses of the full rectangle and of the hole)} \\
> m\,\mathbf r^G &= m_Q\,\mathbf 0 - m_H\,\mathbf 0 = \mathbf 0 \quad &\text{(additivity, positions from the common centre)}
> \end{aligned}$$
>
> $$\boxed{\sigma = \frac{2m}{3w^2}, \qquad m_Q = \frac43\,m, \qquad m_H = \frac13\,m, \qquad G \text{ at the centre of the rectangle and of the hole}}$$
>
> **Units:** kg/m$^2$; kg
> **Meaning:** the data are chosen so that the hole takes exactly one quarter of the rectangle; the plate keeps its two axes of symmetry, so $G$ is the common centre.

> [!derivation] Part (a): moment of inertia about the axis through G normal to the plate
> **Law:** moment of inertia as an area integral, in Cartesian coordinates for the rectangle and in polar coordinates (jacobian $\rho$) for the hole; additivity
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.5; Notes.pdf, Sec. 10.8.1; [Lecture 8, Slide 16]
>
> Body coordinates $x$ along $\mathbf i_B$ from minus $w/2$ to $w/2$ and $y$ along $\mathbf j_B$ from minus $w$ to $w$ (half of $h$); the squared distance to the axis $\mathbf k_1$ through $G$ is the sum of their squares. For the hole, polar coordinates $(\rho, \chi)$ about $G$, area element $\rho\,d\rho\,d\chi$.
>
> $$\begin{aligned}
> I_{Q} &= \sigma\int_{-w}^{w}\int_{-w/2}^{w/2}\left(x^2 + y^2\right)dx\,dy = \sigma\int_{-w}^{w}\left[\frac{x^3}{3} + y^2 x\right]_{-w/2}^{w/2}dy \quad &\text{(Eq. 10.11; antiderivative in $x$)} \\
> &= \sigma\int_{-w}^{w}\left(\frac{w^3}{12} + w\,y^2\right)dy = \sigma\left[\frac{w^3}{12}\,y + \frac{w\,y^3}{3}\right]_{-w}^{w} \quad &\text{(Barrow's rule in $x$; antiderivative in $y$)} \\
> &= \sigma\left(\frac{w^4}{6} + \frac{2w^4}{3}\right) = \frac56\,\sigma\,w^4 \quad &\text{(Barrow's rule in $y$; common denominator)} \\
> I_{H} &= \sigma\int_0^{2\pi}\int_0^{a_2}\rho^2\,\rho\,d\rho\,d\chi = \sigma\left[\chi\right]_0^{2\pi}\left[\frac{\rho^4}{4}\right]_0^{a_2} = \sigma\cdot 2\pi\cdot\frac{a_2^4}{4} \quad &\text{(separable integral; antiderivatives; Barrow's rule)} \\
> &= \frac{\pi\sigma}{2}\cdot\frac{w^4}{4\pi^2} = \frac{\sigma\,w^4}{8\pi} \quad &\text{($a_2^4 = w^4/(4\pi^2)$)} \\
> I_z &= I_Q - I_H = \sigma\,w^4\left(\frac56 - \frac{1}{8\pi}\right) = \frac{2m}{3w^2}\,w^4\,\frac{20\pi - 3}{24\pi} \quad &\text{(additivity: the hole is subtracted; value of $\sigma$)} \\
> &= \frac{20\pi - 3}{36\pi}\,m\,w^2 \quad &\text{(simplify)}
> \end{aligned}$$
>
> $$\boxed{I_z = \frac{20\pi - 3}{36\pi}\,m\,w^2 \approx 0.529\,m\,w^2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the full rectangle alone would give $\tfrac43 m$ times $(h^2 + w^2)/12$, that is $\tfrac59 mw^2 \approx 0.556\,mw^2$; the hole, near the axis, removes only $mw^2/(12\pi) \approx 0.027\,mw^2$. The plane motion needs only this component of the tensor; both symmetry axes make the products of inertia with $\mathbf k_1$ zero.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and energies
> **Law:** linear momentum from $G$; angular momentum of a plane body about $G$; Koenig's decomposition; potential of the weight
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 12.34; [Lecture 9, Slide 5]
>
> $$\begin{aligned}
> \mathbf p_1 &= m\,\mathbf v_1^G = m\left(a_2 - a_1\right)\dot\phi\,\mathbf u_1 \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{G} &= I_z\,\dot\theta\,\mathbf k_1, \qquad \left.\frac{d\mathbf H_G}{dt}\right|_1 = I_z\,\ddot\theta\,\mathbf k_1 \quad &\text{(Eq. 11.12; products of inertia with $\mathbf k_1$ zero; $\mathbf k_1$ constant)} \\
> T_1 &= \frac12\,m\left(a_2 - a_1\right)^2\dot\phi^2 + \frac12\,I_z\,\dot\theta^2 \quad &\text{(Eq. 11.31)} \\
> V &= m\,g\,\mathbf r_1^G\cdot\mathbf j_1 = -m\,g\left(a_2 - a_1\right)\cos\phi \quad &\text{(Eq. 12.34; $\mathbf u_2\cdot\mathbf j_1 = \cos\phi$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_G = I_z\,\dot\theta\,\mathbf k_1, \qquad T_1 = \frac12\,m\left(a_2 - a_1\right)^2\dot\phi^2 + \frac12\,I_z\,\dot\theta^2, \qquad V = -mg\left(a_2 - a_1\right)\cos\phi}$$
>
> **Units:** kg m/s; kg m$^2$/s; J
> **Meaning:** the potential is lowest at $\phi$ equal to zero, with $G$ straight below $O$: the hanging position.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb23-fbd.svg]]

| Force on the plate | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf j_1 = -mg(\sin\phi\,\mathbf u_1 + \cos\phi\,\mathbf u_2)$ | applied |
| Normal reaction of the knob | $I$ | $N\,\mathbf u_2$, with $N \ge 0$ (the knob pushes the edge of the hole away from $O$) | constraint |
| Friction of the knob | $I$ | $F\,\mathbf u_1$ (unknown: rolling without slip) | constraint |

> [!derivation] Part (d): equations of motion
> **Law:** Newton's second law for the centre of mass; moment equation about $G$ with the vector product by its determinant
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.14; [Lecture 10, Slide 4]; [Lecture 10, Slide 5]
>
> The pole $G$ is the centre of mass, so the moment equation has no term in the velocity of the pole. The weight acts at $G$ and has no moment about it; the contact force acts at $I$, with the arm $a_2\,\mathbf u_2$.
>
> $$\begin{aligned}
> m\left(a_2 - a_1\right)\left(\ddot\phi\,\mathbf u_1 + \dot\phi^2\,\mathbf u_2\right) &= N\,\mathbf u_2 + F\,\mathbf u_1 - mg\left(\sin\phi\,\mathbf u_1 + \cos\phi\,\mathbf u_2\right) \quad &\text{(Eq. 12.8 with the acceleration of part (b))} \\
> m\left(a_2 - a_1\right)\ddot\phi &= F - mg\sin\phi \quad &\text{(component along $\mathbf u_1$)} \\
> m\left(a_2 - a_1\right)\dot\phi^2 &= N - mg\cos\phi \quad &\text{(component along $\mathbf u_2$)} \\
> \mathbf M_G &= \begin{vmatrix} \mathbf u_1 & \mathbf u_2 & \mathbf k_1 \cr 0 & a_2 & 0 \cr F & N & 0 \end{vmatrix} = \mathbf k_1\left(0\cdot N - a_2\,F\right) = -a_2\,F\,\mathbf k_1 \quad &\text{(expand along the first row)} \\
> I_z\,\ddot\theta &= -a_2\,F \quad &\text{(Eq. 12.13 with the pole at $G$, component along $\mathbf k_1$)} \\
> a_2\,\dot\theta &= \left(a_2 - a_1\right)\dot\phi \quad &\text{(rolling, part (c))}
> \end{aligned}$$
>
> $$\boxed{m\left(a_2 - a_1\right)\ddot\phi = F - mg\sin\phi, \qquad m\left(a_2 - a_1\right)\dot\phi^2 = N - mg\cos\phi, \qquad I_z\,\ddot\theta = -a_2\,F, \qquad a_2\,\dot\theta = \left(a_2 - a_1\right)\dot\phi}$$
>
> **Units:** N for the force equations; N m for the moment equation; m/s for the rolling condition
> **Meaning:** four equations for the four unknowns $\phi$, $\theta$, $N$ and $F$, as functions of time. A positive $F$ (along $\mathbf u_1$) has a clockwise moment about $G$.

> [!derivation] Part (e): equation of motion for phi alone
> **Law:** elimination of the reactions between the equations of part (d)
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.5
>
> $$\begin{aligned}
> F &= -\frac{I_z\,\ddot\theta}{a_2} = -\frac{I_z\left(a_2 - a_1\right)}{a_2^2}\,\ddot\phi \quad &\text{(moment equation; rolling differentiated once)} \\
> m\left(a_2 - a_1\right)\ddot\phi + \frac{I_z\left(a_2 - a_1\right)}{a_2^2}\,\ddot\phi + mg\sin\phi &= 0 \quad &\text{(substitute in the force along $\mathbf u_1$)} \\
> \frac{I_z}{m\,a_2^2} &= \frac{20\pi - 3}{36\pi}\,w^2\cdot\frac{2\pi}{w^2} = \frac{20\pi - 3}{18} \quad &\text{($a_2^2 = w^2/(2\pi)$)} \\
> 1 + \frac{I_z}{m\,a_2^2} &= \frac{18 + 20\pi - 3}{18} = \frac{5\left(4\pi + 3\right)}{18} \quad &\text{(common denominator)} \\
> \ddot\phi &= -\frac{g\sin\phi}{\left(a_2 - a_1\right)\left(1 + I_z/(m a_2^2)\right)} = -\frac{g\sin\phi\cdot 3\sqrt{2\pi}\cdot 18}{2w\cdot 5\left(4\pi + 3\right)} \quad &\text{(divide by $m(a_2 - a_1)$ times the bracket)} \\
> &= -\frac{27\sqrt{2\pi}}{5\left(4\pi + 3\right)}\,\frac gw\,\sin\phi \quad &\text{(simplify)} \\
> F &= mg\sin\phi + m\left(a_2 - a_1\right)\ddot\phi = mg\sin\phi\left(1 - \frac{18}{5(4\pi + 3)}\right) = \frac{20\pi - 3}{5\left(4\pi + 3\right)}\,mg\sin\phi \quad &\text{(force along $\mathbf u_1$)} \\
> N &= mg\cos\phi + m\left(a_2 - a_1\right)\dot\phi^2 = mg\cos\phi + \frac{2\,m\,w}{3\sqrt{2\pi}}\,\dot\phi^2 \quad &\text{(force along $\mathbf u_2$)}
> \end{aligned}$$
>
> $$\boxed{\ddot\phi + \frac{27\sqrt{2\pi}}{5\left(4\pi + 3\right)}\,\frac gw\,\sin\phi = 0, \qquad \frac{27\sqrt{2\pi}}{5\left(4\pi + 3\right)} \approx 0.870}$$
>
> **Units:** the coefficient of the sine is $[\mathrm{L\,T^{-2}}]/[\mathrm L] = [\mathrm{T^{-2}}]$; $F$ and $N$ in N
> **Meaning:** the plate swings like a pendulum about the knob. Rolling adds the rotational inertia of the plate to the inertia of the translation of $G$ and slows the swing; the friction needed is about 0.769 times $mg\sin\phi$, and the normal reaction carries the radial part of the weight plus the centripetal force.

> [!derivation] Part (f): initial conditions
> **Law:** geometry of the initial position; speed of $G$ from part (b); rolling relation of part (c)
> **Source:** Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 13.5; Problems.pdf, p. 53
>
> $G$ and $O$ on the same vertical: read from the figure, the plate hangs, with $G$ below $O$, so $\mathbf u_2$ is $\mathbf j_1$ and $I$ is at the top of the knob. A counterclockwise rotation of the plate is a positive rate of $\theta$, hence (part (c)) a positive rate of $\phi$. The constant $A$ of the statement is not defined elsewhere; it is kept as a datum with units of $[\mathrm{T^{-1}}]$, so that $2wA/3$ is a speed.
>
> $$\begin{aligned}
> \mathbf r_1^G(0) &= -\left(a_2 - a_1\right)\mathbf u_2(0) = -\left(a_2 - a_1\right)\mathbf j_1 \;\Rightarrow\; \phi_0 = 0 \quad &\text{($G$ straight below $O$)} \\
> \left|\mathbf v_1^G(0)\right| &= \left(a_2 - a_1\right)\left|\dot\phi_0\right| = \frac{2w}{3\sqrt{2\pi}}\left|\dot\phi_0\right| = \frac{2wA}{3} \quad &\text{(part (b))} \\
> \dot\phi_0 &= +\sqrt{2\pi}\,A \quad &\text{(solve; positive sign: counterclockwise rotation)} \\
> \theta - 0 &= \frac23\left(\phi - 0\right), \qquad \dot\theta_0 = \frac23\,\dot\phi_0 = \frac{2\sqrt{2\pi}}{3}\,A \quad &\text{(part (c) with $\theta_0 = 0$, $\phi_0 = 0$)}
> \end{aligned}$$
>
> $$\boxed{\phi(0) = 0, \qquad \dot\phi(0) = \sqrt{2\pi}\,A \approx 2.507\,A, \qquad \text{and along the motion } \theta = \frac23\,\phi}$$
>
> **Units:** rad; rad/s
> **Meaning:** the plate starts from the bottom of its swing with $G$ moving to the right (along $\mathbf u_1 = \mathbf i_1$) and the plate turning counterclockwise. If $G$ were placed above $O$ instead, the initial angle would be $\pi$, an unstable equilibrium of the equation of part (e).

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Moment of inertia | $I_z = \dfrac{20\pi - 3}{36\pi}\,mw^2 \approx 0.529\,mw^2$ |
| (b) Kinematics of $G$ | $\mathbf r^G = -(a_2 - a_1)\,\mathbf u_2$, $\mathbf v^G = (a_2 - a_1)\dot\phi\,(\cos\phi\,\mathbf i_1 + \sin\phi\,\mathbf j_1)$, $\mathbf a^G = (a_2 - a_1)[(\ddot\phi\cos\phi - \dot\phi^2\sin\phi)\,\mathbf i_1 + (\ddot\phi\sin\phi + \dot\phi^2\cos\phi)\,\mathbf j_1]$, with $a_2 - a_1 = 2w/(3\sqrt{2\pi})$; independent of $\theta$ |
| (c) Rolling | $a_2\dot\theta = (a_2 - a_1)\dot\phi$, so $\dot\theta = \tfrac23\dot\phi$ |
| (d) Equations | $m(a_2 - a_1)\ddot\phi = F - mg\sin\phi$; $m(a_2 - a_1)\dot\phi^2 = N - mg\cos\phi$; $I_z\ddot\theta = -a_2F$; plus rolling |
| (e) Equation for $\phi$ | $\ddot\phi + \dfrac{27\sqrt{2\pi}}{5(4\pi + 3)}\dfrac gw\sin\phi = 0$ |
| (f) Initial conditions | $\phi(0) = 0$, $\dot\phi(0) = \sqrt{2\pi}\,A$ (and $\theta = \tfrac23\phi$) |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with an independent derivation and limiting cases.

> [!derivation] Check: energy of the rolling plate
> **Law:** conservation of the mechanical energy (the contact force acts on a body point at rest); chain rule
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 11.31
>
> $$\begin{aligned}
> T_1 &= \frac12\left(a_2 - a_1\right)^2\dot\phi^2\left(m + \frac{I_z}{a_2^2}\right) \quad &\text{(rolling: $\dot\theta = (a_2 - a_1)\dot\phi/a_2$)} \\
> \frac{d}{dt}\left(T_1 + V\right) &= \left(a_2 - a_1\right)^2\left(m + \frac{I_z}{a_2^2}\right)\dot\phi\,\ddot\phi + mg\left(a_2 - a_1\right)\sin\phi\,\dot\phi \quad &\text{(chain rule on both terms)} \\
> &= \left(a_2 - a_1\right)\dot\phi\left[\left(a_2 - a_1\right)\left(m + \frac{I_z}{a_2^2}\right)\ddot\phi + mg\sin\phi\right] \quad &\text{(factor)}
> \end{aligned}$$
>
> $$\boxed{\frac{d}{dt}\left(T_1 + V\right) = 0 \iff \text{the equation of part (e)}}$$
>
> **Units:** W in every term
> **Meaning:** the bracket is the equation of part (e) multiplied by $m(a_2 - a_1)$ times the bracket of that box; the energy method, with no reaction in sight, gives the same equation of motion.

**Limiting cases and consistency:**

* **Pin instead of knob.** For a knob of vanishing radius ($a_1$ tending to zero) the rolling condition gives equal rates of $\theta$ and $\phi$: the plate turns rigidly about the fixed point $I$ of the rim of the hole, and the general coefficient of the sine, $g$ divided by $(a_2 - a_1)(1 + I_z/(ma_2^2))$, becomes $mg\,a_2/(I_z + m a_2^2)$: the compound pendulum with the pivot at the distance $a_2$ from $G$ (parallel axis theorem). This is the expected limit.
* **Small oscillations.** For small $\phi$ the sine is replaced by $\phi$ (Notes.pdf, Eq. 5.6) and the plate oscillates with the angular frequency $\sqrt{0.870\,g/w}$; for $w$ equal to 0.1 m this is about 9.2 rad/s.
* **Sign check.** For a small positive $\phi$ the second rate of $\phi$ is negative: $G$ swings back below $O$, the stable position.
* **Dimensions.** $I_z$ is a mass times a squared length; the friction is a pure number times $mg$; every term of the equation of part (e) is in $[\mathrm{T^{-2}}]$.

> [!example] Interactive simulator
> sim: {"archetype": "rb-planar-dynamics", "title": "Plate with a hole rolling on the knob (RB-23)", "intro": "Unit values: m = 1 kg, w = 1 m (so h = 2 m, a2 = w/√(2π), a1 = a2/3), A = 1 rad/s, g = 9.81 m/s². The default is the initial state of part (f): G straight below O, θ0 = 0, φ0 = 0, turning counterclockwise with φ̇0 = √(2π) A. The slider is the angle φ of OI with the vertical; the point labelled A is the centre O of the knob, and G is at the distance a2 − a1 from it, on the side opposite to I. The archetype turns the plate with the angle φ, whereas rolling turns it only by θ = (2/3) φ: the drawn rectangle is exact at φ = 0, and the blue arrow y_B gives the true direction of the long axis for any φ. The hole and the knob are not drawn. The rates and forces follow the energy integral of the equation of part (e) from the initial state.", "params": {"shape": "rect", "a": 1.0, "b": 2.0, "px": 0, "py": 0.26596152, "zero": "down", "thetadot": 2.50662827, "extent": 1.6, "w": 1.0, "m": 1.0, "g": 9.81, "Ad": 1.0}, "defaults": {"theta": 0}, "sliders": {"theta": {"label": "Angle φ of OI with the vertical (as θ)"}}, "readouts": [{"label": "a2 − a1 = 2w / (3√(2π)) (equal to d)", "expr": "(2*w/(3*sqrt(2*pi)))", "unit": "m", "digits": 4}, {"label": "(a) I_z = (20π − 3) / (36π) m w²", "expr": "(20*pi - 3)/(36*pi)*m*w^2", "unit": "kg m²", "digits": 4}, {"label": "(c) θ = (2/3) φ", "expr": "deg(2/3*theta)", "unit": "deg", "digits": 2}, {"label": "(f) φ̇0 = √(2π) A", "expr": "sqrt(2*pi)*Ad", "unit": "rad/s", "digits": 4}, {"label": "(f) |v_G0| = (a2 − a1) φ̇0 = 2wA/3", "expr": "(2*w/(3*sqrt(2*pi)))*sqrt(2*pi)*Ad", "unit": "m/s", "digits": 4}, {"label": "(e) Coefficient 27√(2π) / (5(4π + 3)) · g/w", "expr": "(27*sqrt(2*pi)/(5*(4*pi + 3)))*g/w", "unit": "1/s²", "digits": 4}, {"label": "Small oscillations √(0.870 g/w)", "expr": "sqrt((27*sqrt(2*pi)/(5*(4*pi + 3)))*g/w)", "unit": "rad/s", "digits": 4}, {"label": "φ̇ at the angle of the slider (energy integral of (e))", "expr": "sqrt((Ad^2*2*pi - 2*(27*sqrt(2*pi)/(5*(4*pi + 3)))*g/w*(1 - cos(theta))))", "unit": "rad/s", "digits": 4}, {"label": "(d) N = m g cos φ + m (a2 − a1) φ̇²", "expr": "m*g*cos(theta) + m*(2*w/(3*sqrt(2*pi)))*(Ad^2*2*pi - 2*(27*sqrt(2*pi)/(5*(4*pi + 3)))*g/w*(1 - cos(theta)))", "unit": "N", "digits": 4}, {"label": "(d) F = m (a2 − a1) φ̈ + m g sin φ", "expr": "-m*(2*w/(3*sqrt(2*pi)))*(27*sqrt(2*pi)/(5*(4*pi + 3)))*g/w*sin(theta) + m*g*sin(theta)", "unit": "N", "digits": 4}, {"label": "V = −m g (a2 − a1) cos φ", "expr": "-m*g*(2*w/(3*sqrt(2*pi)))*cos(theta)", "unit": "J", "digits": 4}], "vectors": [{"label": "y_B", "at": ["xG", "yG", "0"], "comp": ["-w*sin(2/3*theta)", "w*cos(2/3*theta)", "0"], "scale": 1, "cls": "m3-b1"}]}

---

