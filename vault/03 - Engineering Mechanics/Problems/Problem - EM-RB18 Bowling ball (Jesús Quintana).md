---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-18
title: "Problem RB-18: Bowling ball (Jesús Quintana)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-18: Bowling ball (Jesús Quintana)"
heading_solution: "Problem RB-18: Bowling ball (Jesús Quintana)"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-18: Bowling ball (Jesús Quintana)

## Statement

A bowling player, Jesús Quintana, is obsessed with the bowling league semifinals. In order to do the best possible throw, he decides to analyze the motion of the bowling ball along the lane. The bowling ball is modeled as a heavy sphere of mass $M$ and radius $a$. The inertial frame $S_0 : \{O, B_0\}$ with $B_0 : \{\mathbf{i}, \mathbf{j}, \mathbf{k}\}$ is defined as $Oxyz$ in the figure. The lane contains in the plane $Oxy$, with width $W$, length $l$, and friction coefficient $\mu$. The projection of the center of mass $G$ on $Oxy$ plane is given by the coordinates $x_G$ and $y_G$. The orientation of the ball is given by three Euler angles $\psi$, $\theta$, and $\phi$, with the order of rotation being $3-2-3$. After the second simple rotation, the $Gz_2$ axis of $S_2 : \{G, B_2\}$ is in the direction from $G$ to $A$ ($A$ is a point on the surface of the ball at which one of the holes is drilled, as shown in the figure).

![[attachments/EM/T8-RB18-figure.png]]
*Figure: Sphere with the three holes (point $A$ at one of them), body axes $x_2$, $y_2$, $z_2$ at $G$, and inertial axes $x$, $y$, $z$ at $O$ (left); top view of the lane with the ball at $O$ and the ten pins at the far end (right). Source: Problems.pdf, p. 48.*

* **(a)** For the condition of rolling with slip: determine the degree of freedom and the number of constraints; identify the necessary variables of the problem.
* **(b)** For the condition of rolling without slip: determine the degree of freedom and the number of constraints; identify the necessary variables of the problem.
* **(c)** Express the angular momentum of the ball about $G$, with respect to $S_0$, as function of the variables of the problem.
* **(d)** Express force and torque as function of the variables of the problem.
* **(e)** For rolling with slip, obtain the set of ordinary differential equations and algebraic equations to solve the motion.
* **(f)** For rolling without slip, reduce the problem to quadratures (i.e., integrals). What is the shape of the trajectory of $G$?
* **(g)** If Jesús Quintana throws the ball with the following initial conditions:

$$x_G(t = 0) = y_G(t = 0) = 0 ,$$

$$\dot x_G(t = 0) = \dot x_{G0} ,$$

$$\dot y_G(t = 0) = 0 ,$$

$$\psi(t = 0) = \theta(t = 0) = \phi(t = 0) = 0 ,$$

$$\dot\psi(t = 0) = \dot\phi(t = 0) = 0 ,$$

$$\dot\theta(t = 0) = \frac{\dot x_{G0}}{4a} ,$$

solve the whole motion of the ball along the lane and determine: 1) when and where the ball starts to slip; 2) for $l = \dot x_{G0}^2/(10\mu g)$, what are the velocity and angular velocity of the ball when it hits the pocket.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous solid sphere $b$ (the bowling ball, the holes being neglected in the mass distribution) of mass $M$, radius $a$ and centre $G$, moving on the horizontal lane, a plane strip of width $W$ and length $l$ with friction coefficient $\mu$. Gravity acts downwards. The contact with the lane is one point $P$.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$, $\mathcal B_0\{\mathbf i, \mathbf j, \mathbf k\}$, the frame $Oxyz$ of the figure: $O$ at the foul line, on the axis of the lane; $\mathbf i$ along the lane towards the pins; $\mathbf k$ vertical upwards; $\mathbf j$ across the lane (to the left of a player looking at the pins, read from the top view of the figure), so that the basis is right-handed. It is inertial.
* **Intermediate frames:** $S_1\{G; \mathbf i_1, \mathbf j_1, \mathbf k\}$, obtained by turning $\mathcal B_0$ by $\psi$ about $\mathbf k$; $S_2\{G; \mathbf i_2, \mathbf j_1, \mathbf k_2\}$, obtained by turning $\mathcal B_1$ by $\theta$ about $\mathbf j_1$; $\mathbf k_2$ points from $G$ to the hole $A$, as the statement says.
* **Body frame:** $S_b\{G; \mathbf i_b, \mathbf j_b, \mathbf k_2\}$, obtained by turning $\mathcal B_2$ by $\varphi$ about $\mathbf k_2$ (Euler angles in the order 3-2-3 of the statement).
* **Coordinates:** $x_G$, $y_G$ (projection of $G$ on the lane) and the three Euler angles $\psi$, $\theta$, $\varphi$. The rates of the coordinates of $G$ are written $\xi$ and $\eta$, as in the official key, and the angular velocity of the ball in $\mathcal B_0$ has components $\omega_x$, $\omega_y$, $\omega_z$.
* **Part (a), rolling with slip:** a free rigid body has six coordinates. No penetration of the lane (Notes.pdf, Eq. 13.1) is one holonomic constraint: the height of $G$ equals $a$. Five degrees of freedom remain, with the five coordinates above. Necessary variables: the five coordinates and the normal reaction $N$; the friction force is not an extra unknown, because with slip Coulomb's law gives it in terms of $N$ and of the slip velocity.
* **Part (b), rolling without slip:** the same holonomic constraint plus the two components of the no-slip condition (Notes.pdf, Eq. 13.5), which relate rates and cannot be integrated: three constraints in total. Three degrees of freedom remain (three independent velocities); the five coordinates are still needed to place the ball. Necessary variables: the five coordinates, $N$ and the two friction components $F_x$, $F_y$, which are now unknown reactions.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the ball, homogeneous sphere | $M$ | kg |
| Radius | $a$ | m |
| Width and length of the lane | $W$, $l$ | m |
| Friction coefficient | $\mu$ | - |
| Gravity | $g$, along $-\mathbf k$ | m/s$^2$ |
| Initial data, part (g) | $G$ above $O$; $\xi_0$ along $\mathbf i$; zero $\eta$; Euler angles zero; rate of $\theta$ equal to $\xi_0/(4a)$, other angle rates zero | m, m/s, rad/s |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb18-rot-psi.svg]]

> [!derivation] First rotation: psi about k
> **Law:** simple rotation about the third axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View from above with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right and $\mathbf j$ up; a positive $\psi$ turns counterclockwise. Triangle of $\mathbf i_1$: hypotenuse 1, adjacent leg along $\mathbf i$ (cosine), opposite leg along $\mathbf j$ (sine). Triangle of $\mathbf j_1$: hypotenuse 1, adjacent leg along $\mathbf j$ (cosine), opposite leg along minus $\mathbf i$ (sine): the counterclockwise turn about the outward axis carries the tip of $\mathbf j$ to the left.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\psi\,\mathbf i + \sin\psi\,\mathbf j, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i + \cos\psi\,\mathbf j \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi & 0 \cr \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{10} &= \dot\psi\,\mathbf k \quad &\text{(rotation about the fixed axis $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\psi\,\mathbf i + \sin\psi\,\mathbf j, \qquad \mathbf j_1 = -\sin\psi\,\mathbf i + \cos\psi\,\mathbf j, \qquad \boldsymbol\omega_{10} = \dot\psi\,\mathbf k}$$
>
> **Units:** dimensionless matrix; $[\mathrm{T^{-1}}]$
> **Meaning:** $\mathbf j_1$ is horizontal; it is the axis of the second rotation.

![[attachments/EM-SOL/rb18-rot-theta.svg]]

> [!derivation] Second rotation: theta about j1
> **Law:** simple rotation about the second axis; right-hand rule
> **Source:** Notes.pdf, Sec. 9.2; Notes.pdf, Eq. 9.17
>
> View with $\mathbf j_1$ pointing into the paper (⊗), $\mathbf i_1$ to the right and $\mathbf k$ up; this view is right-handed because the product of $\mathbf k$ and $\mathbf i_1$ is $\mathbf j_1$. A positive rotation about an axis that points into the paper is clockwise as seen. Triangle of $\mathbf i_2$: hypotenuse 1, adjacent leg along $\mathbf i_1$ (cosine of $\theta$), opposite leg along minus $\mathbf k$ (sine): the tip of $\mathbf i_1$, turned clockwise, drops. Triangle of $\mathbf k_2$: hypotenuse 1, adjacent leg along $\mathbf k$ (cosine), opposite leg along $\mathbf i_1$ (sine): the tip of $\mathbf k$ moves to the right.
>
> $$\begin{aligned}
> \mathbf i_2 &= \cos\theta\,\mathbf i_1 - \sin\theta\,\mathbf k, \qquad \mathbf k_2 = \sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf k \quad &\text{(legs of the two triangles)} \\
> [{}_1R_2] &= \begin{bmatrix} \cos\theta & 0 & \sin\theta \cr 0 & 1 & 0 \cr -\sin\theta & 0 & \cos\theta \end{bmatrix} \quad &\text{(columns: $\mathbf i_2$, $\mathbf j_1$, $\mathbf k_2$ in $\mathcal B_1$)} \\
> \det[{}_1R_2] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the second row)} \\
> [{}_1R_2][{}_1R_2]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & 0 & -\cos\theta\sin\theta + \sin\theta\cos\theta \cr 0 & 1 & 0 \cr -\sin\theta\cos\theta + \cos\theta\sin\theta & 0 & \sin^2\theta + \cos^2\theta \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf k &= -\sin\theta\,\mathbf i_2 + \cos\theta\,\mathbf k_2 \quad &\text{(third row: the inverse is the transpose)} \\
> \mathbf k_2 &= \sin\theta\cos\psi\,\mathbf i + \sin\theta\sin\psi\,\mathbf j + \cos\theta\,\mathbf k \quad &\text{($\mathbf i_1$ of the first rotation)} \\
> \boldsymbol\omega_{21} &= \dot\theta\,\mathbf j_1 \quad &\text{(rotation about $\mathbf j_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf k_2 = \sin\theta\cos\psi\,\mathbf i + \sin\theta\sin\psi\,\mathbf j + \cos\theta\,\mathbf k, \qquad \mathbf k = -\sin\theta\,\mathbf i_2 + \cos\theta\,\mathbf k_2, \qquad \boldsymbol\omega_{21} = \dot\theta\,\mathbf j_1}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** $\theta$ is the angle between the vertical and the line $GA$; with $\theta$ zero the hole $A$ is at the top of the ball.

![[attachments/EM-SOL/rb18-rot-phi.svg]]

> [!derivation] Third rotation: phi about k2
> **Law:** simple rotation about the third axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.18; Notes.pdf, Sec. 9.2
>
> View with $\mathbf k_2$ out of the paper (⊙), $\mathbf i_2$ to the right and $\mathbf j_1$ up; the triangles are those of the first rotation with $\varphi$ in place of $\psi$.
>
> $$\begin{aligned}
> \mathbf i_b &= \cos\varphi\,\mathbf i_2 + \sin\varphi\,\mathbf j_1, \qquad \mathbf j_b = -\sin\varphi\,\mathbf i_2 + \cos\varphi\,\mathbf j_1 \quad &\text{(adjacent legs along $\mathbf i_2$ and $\mathbf j_1$; tip of $\mathbf j_1$ towards minus $\mathbf i_2$)} \\
> [{}_2R_b] &= \begin{bmatrix} \cos\varphi & -\sin\varphi & 0 \cr \sin\varphi & \cos\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_2$ in $\mathcal B_2$)} \\
> \det[{}_2R_b] &= 1\cdot\left(\cos^2\varphi + \sin^2\varphi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_2R_b][{}_2R_b]^T &= \begin{bmatrix} \cos^2\varphi + \sin^2\varphi & \cos\varphi\sin\varphi - \sin\varphi\cos\varphi & 0 \cr \sin\varphi\cos\varphi - \cos\varphi\sin\varphi & \sin^2\varphi + \cos^2\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{b2} &= \dot\varphi\,\mathbf k_2 \quad &\text{(rotation about $\mathbf k_2$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_b = \cos\varphi\,\mathbf i_2 + \sin\varphi\,\mathbf j_1, \qquad \mathbf j_b = -\sin\varphi\,\mathbf i_2 + \cos\varphi\,\mathbf j_1, \qquad \boldsymbol\omega_{b2} = \dot\varphi\,\mathbf k_2}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** the spin $\varphi$ turns the ball about the line $GA$; it moves the other holes but not $A$.

> [!derivation] Angular velocity of the ball
> **Law:** composition of the angular velocities of the three simple rotations
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Sec. 15.1
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0} &= \boldsymbol\omega_{b2} + \boldsymbol\omega_{21} + \boldsymbol\omega_{10} = \dot\varphi\,\mathbf k_2 + \dot\theta\,\mathbf j_1 + \dot\psi\,\mathbf k \quad &\text{(composition, Eq. 9.21)} \\
> &= \dot\varphi\left(\sin\theta\cos\psi\,\mathbf i + \sin\theta\sin\psi\,\mathbf j + \cos\theta\,\mathbf k\right) + \dot\theta\left(-\sin\psi\,\mathbf i + \cos\psi\,\mathbf j\right) + \dot\psi\,\mathbf k \quad &\text{($\mathbf k_2$ and $\mathbf j_1$ in $\mathcal B_0$)} \\
> \omega_x &= -\dot\theta\sin\psi + \dot\varphi\sin\theta\cos\psi \quad &\text{(collect along $\mathbf i$)} \\
> \omega_y &= \dot\theta\cos\psi + \dot\varphi\sin\theta\sin\psi \quad &\text{(collect along $\mathbf j$)} \\
> \omega_z &= \dot\psi + \dot\varphi\cos\theta \quad &\text{(collect along $\mathbf k$)} \\
> \boldsymbol\omega_{b0} &= -\dot\psi\sin\theta\,\mathbf i_2 + \dot\theta\,\mathbf j_1 + \left(\dot\psi\cos\theta + \dot\varphi\right)\mathbf k_2 \quad &\text{(same vector in $\mathcal B_2$, with $\mathbf k$ of the second rotation)}
> \end{aligned}$$
>
> $$\boxed{\omega_x = -\dot\theta\sin\psi + \dot\varphi\sin\theta\cos\psi, \qquad \omega_y = \dot\theta\cos\psi + \dot\varphi\sin\theta\sin\psi, \qquad \omega_z = \dot\psi + \dot\varphi\cos\theta}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ in every term
> **Meaning:** these three relations are the kinematic equations that link the Euler angles to the angular velocity; the equations of motion below are simplest in the components of $\mathcal B_0$.

> [!derivation] Euler angle rates from the angular velocity
> **Law:** scalar products of the composition with unit vectors of the intermediate bases
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Sec. 15.1
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0}\cdot\mathbf j_1 &= \dot\theta \quad &\text{($\mathbf k_2$ and $\mathbf k$ are normal to $\mathbf j_1$)} \\
> \boldsymbol\omega_{b0}\cdot\mathbf j_1 &= -\omega_x\sin\psi + \omega_y\cos\psi \quad &\text{($\mathbf j_1$ in $\mathcal B_0$)} \\
> \boldsymbol\omega_{b0}\cdot\mathbf i_1 &= \dot\varphi\,\mathbf k_2\cdot\mathbf i_1 = \dot\varphi\sin\theta \quad &\text{($\mathbf j_1$ and $\mathbf k$ are normal to $\mathbf i_1$)} \\
> \boldsymbol\omega_{b0}\cdot\mathbf i_1 &= \omega_x\cos\psi + \omega_y\sin\psi \quad &\text{($\mathbf i_1$ in $\mathcal B_0$)} \\
> \dot\psi &= \omega_z - \dot\varphi\cos\theta \quad &\text{(third component of the previous box)} \\
> \psi &= \varphi = 0,\ \omega_x = \omega_z = 0 \;\Rightarrow\; \dot\theta = \omega_y,\ \boldsymbol\omega_{b0} = \dot\theta\,\mathbf j \quad &\text{(regular branch at $\theta = 0$ with $\psi = \varphi = 0$ and $\dot\psi = \dot\varphi = 0$, avoiding $0/0$ in $\dot\varphi$)}
> \end{aligned}$$
>
> $$\boxed{\dot\theta = -\omega_x\sin\psi + \omega_y\cos\psi, \qquad \dot\varphi = \frac{\omega_x\cos\psi + \omega_y\sin\psi}{\sin\theta}, \qquad \dot\psi = \omega_z - \dot\varphi\cos\theta}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** once the angular velocity is known in time, these three first-order equations give the Euler angles; they are singular when the sine of $\theta$ is zero (hole on the vertical through $G$), where $\psi$ and $\varphi$ turn about the same axis.

![[attachments/EM-SOL/rb18-slip.svg]]

> [!derivation] Position and velocity of G and slip velocity of the contact point
> **Law:** no penetration of the lane; velocity field of the rigid body; vector product by its determinant
> **Source:** Notes.pdf, Eq. 13.1; Notes.pdf, Eq. 9.3; Notes.pdf, Sec. 13.2
>
> The lane is tangent to the ball at $P$ and the normal of a sphere passes through its centre, so $P$ is straight below $G$.
>
> $$\begin{aligned}
> \mathbf r_0^G &= x_G\,\mathbf i + y_G\,\mathbf j + a\,\mathbf k, \qquad \mathbf r_G^P = -a\,\mathbf k \quad &\text{(height $a$: no penetration)} \\
> \mathbf v_0^G &= \xi\,\mathbf i + \eta\,\mathbf j, \qquad \mathbf a_0^G = \dot\xi\,\mathbf i + \dot\eta\,\mathbf j \quad &\text{(derivatives in the fixed basis; $\xi$, $\eta$ the rates of $x_G$, $y_G$)} \\
> \boldsymbol\omega_{b0}\times\mathbf r_G^P &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr \omega_x & \omega_y & \omega_z \cr 0 & 0 & -a \end{vmatrix} = \mathbf i\left(-a\,\omega_y\right) - \mathbf j\left(-a\,\omega_x\right) + \mathbf k\,(0) \quad &\text{(expand along the first row)} \\
> \mathbf v_0^{P(b)} &= \mathbf v_0^G + \boldsymbol\omega_{b0}\times\mathbf r_G^P \quad &\text{(velocity field, Eq. 9.3)} \\
> &= \left(\xi - a\,\omega_y\right)\mathbf i + \left(\eta + a\,\omega_x\right)\mathbf j \quad &\text{(collect)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_{\mathrm{slip}} = \mathbf v_0^{P(b)} = \left(\xi - a\,\omega_y\right)\mathbf i + \left(\eta + a\,\omega_x\right)\mathbf j, \qquad s = \sqrt{\left(\xi - a\,\omega_y\right)^2 + \left(\eta + a\,\omega_x\right)^2}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the slip velocity has no vertical component (no penetration holds). Rolling without slip makes both components zero: the two constraints of part (b).

### Center of Mass and Inertia Tensor

> [!derivation] Centre of mass and inertia tensor of the ball
> **Law:** mass, centre of mass and moments of inertia as volume integrals in spherical coordinates (jacobian $r^2\sin\chi$); relation between the three axial moments and the polar integral
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.13; Notes.pdf, Eq. 10.15; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 21]
>
> Spherical coordinates about $G$: distance $r$ from 0 to $a$, colatitude $\chi$ from 0 to $\pi$, longitude $\lambda$ from 0 to $2\pi$; volume element $r^2\sin\chi\,dr\,d\chi\,d\lambda$; density $\rho$.
>
> $$\begin{aligned}
> V &= \int_0^{2\pi}d\lambda\int_0^{\pi}\sin\chi\,d\chi\int_0^a r^2\,dr = 2\pi\left[-\cos\chi\right]_0^{\pi}\left[\frac{r^3}{3}\right]_0^a \quad &\text{(separable integral; antiderivatives)} \\
> &= 2\pi\left(-\cos\pi + \cos 0\right)\left(\frac{a^3}{3} - 0\right) = \frac{4\pi a^3}{3} \quad &\text{(Barrow's rule)} \\
> \rho &= \frac{3M}{4\pi a^3}, \qquad \mathbf r_G^G = \mathbf 0 \quad &\text{(homogeneous; every plane through the centre is a plane of symmetry)} \\
> I_x + I_y + I_z &= 2\int r^2\,dm = 2\rho\cdot 2\pi\cdot 2\cdot\left[\frac{r^5}{5}\right]_0^a = \frac{8\pi\rho a^5}{5} \quad &\text{(Eq. 10.13; same angular factors; Barrow's rule)} \\
> &= \frac{8\pi a^5}{5}\cdot\frac{3M}{4\pi a^3} = \frac65\,Ma^2 \quad &\text{(value of $\rho$)} \\
> I_x &= I_y = I_z = \frac25\,Ma^2 \quad &\text{(the three axes are equivalent for a sphere)} \\
> \left[\frac{\sin^2\lambda}{2}\right]_0^{2\pi} &= 0, \quad \left[\sin\lambda\right]_0^{2\pi} = 0, \quad \left[-\cos\lambda\right]_0^{2\pi} = 0 \quad &\text{(longitude integrals of $\cos\lambda\sin\lambda$, $\cos\lambda$, $\sin\lambda$: products of inertia zero, Eq. 10.15)} \\
> [R]\left(\tfrac25 Ma^2[U]\right)[R]^T &= \tfrac25 Ma^2\,[U] \quad &\text{(any change of basis, Eq. 10.41)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G = \frac25\,Ma^2\begin{bmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{bmatrix} \ \text{in every basis}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the tensor is isotropic, so it is the same in $\mathcal B_0$, $\mathcal B_2$ and the body basis: the orientation of the holes does not enter the dynamics of the model.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Part (c): momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum from the tensor; Koenig's decomposition
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]; [Lecture 9, Slide 10]
>
> $$\begin{aligned}
> \mathbf p_0 &= M\,\mathbf v_0^G = M\left(\xi\,\mathbf i + \eta\,\mathbf j\right) \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{G,0} &= \bar{\bar I}_G\cdot\boldsymbol\omega_{b0} = \frac25\,Ma^2\left(\omega_x\,\mathbf i + \omega_y\,\mathbf j + \omega_z\,\mathbf k\right) \quad &\text{(Eq. 11.12; isotropic tensor)} \\
> &= \frac25\,Ma^2\left[\left(-\dot\theta\sin\psi + \dot\varphi\sin\theta\cos\psi\right)\mathbf i + \left(\dot\theta\cos\psi + \dot\varphi\sin\theta\sin\psi\right)\mathbf j + \left(\dot\psi + \dot\varphi\cos\theta\right)\mathbf k\right] \quad &\text{(components of the angular velocity)} \\
> T_0 &= \frac12\,M\left(\xi^2 + \eta^2\right) + \frac15\,Ma^2\left(\dot\psi^2 + \dot\theta^2 + \dot\varphi^2 + 2\dot\psi\dot\varphi\cos\theta\right) \quad &\text{(Eq. 11.31; squared magnitude of the angular velocity in $\mathcal B_2$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G,0} = \frac25\,Ma^2\left[\left(-\dot\theta\sin\psi + \dot\varphi\sin\theta\cos\psi\right)\mathbf i + \left(\dot\theta\cos\psi + \dot\varphi\sin\theta\sin\psi\right)\mathbf j + \left(\dot\psi + \dot\varphi\cos\theta\right)\mathbf k\right]}$$
>
> **Units:** kg m$^2$/s; J
> **Meaning:** the angular momentum about $G$ is parallel to the angular velocity. The squared magnitude in $\mathcal B_2$ is the sum of the rate of $\psi$ squared times the sine of $\theta$ squared, the rate of $\theta$ squared and the third component squared; expanding the last square and using the identity of sine and cosine gives the bracket of the kinetic energy.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb18-fbd.svg]]

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-Mg\,\mathbf k$ | applied |
| Normal reaction | $P$ | $N\,\mathbf k$ | constraint |
| Friction, with slip | $P$ | $-\mu N$ times the unit vector of the slip velocity | constraint, known law |
| Friction, without slip | $P$ | $F_x\,\mathbf i + F_y\,\mathbf j$, unknown, with magnitude at most $\mu N$ | constraint |

> [!derivation] Part (d): resultant force and torque about G
> **Law:** resultant of the forces; moment about $G$ by a determinant; Coulomb's law of friction
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Sec. 13.2; Notes.pdf, Sec. 6.6
>
> $$\begin{aligned}
> \mathbf F &= F_x\,\mathbf i + F_y\,\mathbf j + \left(N - Mg\right)\mathbf k \quad &\text{(sum of the three forces)} \\
> \mathbf M_G &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr 0 & 0 & -a \cr F_x & F_y & N \end{vmatrix} = \mathbf i\left(0 + a\,F_y\right) - \mathbf j\left(0 + a\,F_x\right) + \mathbf k\,(0 - 0) \quad &\text{(arm $\mathbf r_G^P$; the weight acts at $G$)} \\
> F_x\,\mathbf i + F_y\,\mathbf j &= -\mu N\,\frac{\mathbf v_{\mathrm{slip}}}{s} = -\frac{\mu N}{s}\left[\left(\xi - a\,\omega_y\right)\mathbf i + \left(\eta + a\,\omega_x\right)\mathbf j\right] \quad &\text{(with slip: maximum magnitude, opposite to the slip)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = F_x\,\mathbf i + F_y\,\mathbf j + \left(N - Mg\right)\mathbf k, \qquad \mathbf M_G = a\,F_y\,\mathbf i - a\,F_x\,\mathbf j}$$
>
> **Units:** N; N m
> **Meaning:** only the friction has a moment about $G$, and that moment is horizontal: nothing can change the spin about the vertical, $\omega_z$.

> [!derivation] Part (e): equations of motion with slip
> **Law:** Newton's second law for the centre of mass; moment equation about $G$ with the isotropic tensor
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 4]; [Lecture 10, Slide 5]
>
> The pole $G$ is allowed in Eq. 12.13 because the term in the velocity of the pole vanishes for the centre of mass. The tensor coefficient is constant and $\mathcal B_0$ is fixed, so the derivative of the angular momentum is the tensor coefficient times the derivatives of the three components.
>
> $$\begin{aligned}
> 0 &= N - Mg \quad &\text{(vertical component of Eq. 12.8: $G$ stays at height $a$)} \\
> M\,\dot\xi &= -\frac{\mu Mg}{s}\left(\xi - a\,\omega_y\right), \qquad M\,\dot\eta = -\frac{\mu Mg}{s}\left(\eta + a\,\omega_x\right) \quad &\text{(horizontal components, with $N$ equal to $Mg$)} \\
> \frac25\,Ma^2\,\dot\omega_x &= a\,F_y = a\,M\,\dot\eta \quad &\text{(component along $\mathbf i$ of Eq. 12.13; $F_y$ from the force equation)} \\
> \frac25\,Ma^2\,\dot\omega_y &= -a\,F_x = -a\,M\,\dot\xi \quad &\text{(component along $\mathbf j$)} \\
> \frac25\,Ma^2\,\dot\omega_z &= 0 \quad &\text{(component along $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\dot\xi = -\frac{\mu g\left(\xi - a\omega_y\right)}{s}, \quad \dot\eta = -\frac{\mu g\left(\eta + a\omega_x\right)}{s}, \quad 2a\,\dot\omega_x = 5\,\dot\eta, \quad 2a\,\dot\omega_y = -5\,\dot\xi, \quad \dot\omega_z = 0}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$ in the force equations; $[\mathrm{L\,T^{-2}}]$ after multiplying the angular accelerations by $a$
> **Meaning:** five first-order equations for the five rates, completed by the algebraic relations for $N$ and $s$ and by five kinematic equations: the rates of $x_G$ and $y_G$ equal $\xi$ and $\eta$, and the Euler angle rates follow from the components of the angular velocity (kinematics section). Ten first-order equations in all, for the five degrees of freedom.

> [!derivation] Evolution of the slip velocity
> **Law:** time derivative of the slip velocity with the equations of motion; Barrow's rule
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 13.2
>
> Write the slip velocity as the components $u$ along $\mathbf i$ and $w$ along $\mathbf j$.
>
> $$\begin{aligned}
> \dot u &= \dot\xi - a\,\dot\omega_y = \dot\xi + \frac52\,\dot\xi = \frac72\,\dot\xi = -\frac72\,\mu g\,\frac us \quad &\text{(derivative of $\xi - a\omega_y$; previous box)} \\
> \dot w &= \dot\eta + a\,\dot\omega_x = \dot\eta + \frac52\,\dot\eta = \frac72\,\dot\eta = -\frac72\,\mu g\,\frac ws \quad &\text{(derivative of $\eta + a\omega_x$)} \\
> \frac{d}{dt}\left(\frac us\right) &= \frac{\dot u\,s - u\,\dot s}{s^2}, \qquad \dot s = \frac{u\dot u + w\dot w}{s} = -\frac72\,\mu g \quad &\text{(quotient rule; chain rule on the square root)} \\
> \frac{d}{dt}\left(\frac us\right) &= \frac{-\tfrac72\mu g\,u + \tfrac72\mu g\,u}{s^2} = 0 \quad &\text{(substitute)} \\
> s(t) - s(0) &= \int_0^t\dot s\,dt' = -\frac72\,\mu g\,t \quad &\text{(Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\frac{\mathbf v_{\mathrm{slip}}}{s} \ \text{constant}, \qquad s(t) = s_0 - \frac72\,\mu g\,t, \qquad t^{*} = \frac{2\,s_0}{7\,\mu g}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$; $t^{*}$ in $[\mathrm{L\,T^{-1}}]/[\mathrm{L\,T^{-2}}] = [\mathrm T]$
> **Meaning:** while the ball slips, the friction keeps a fixed direction and the slip speed falls linearly; at the time $t^{*}$ the slip vanishes and the motion continues as rolling without slip (part (f)). The centre of mass therefore has a constant acceleration of magnitude $\mu g$ during the slip: its path is a parabola, or a straight line when the initial velocity of $G$ is parallel to the slip.

> [!derivation] Part (f): rolling without slip reduced to quadratures
> **Law:** no-slip conditions; force and moment equations with unknown friction; Barrow's rule
> **Source:** Notes.pdf, Eq. 13.5; Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 13.2
>
> $$\begin{aligned}
> \xi &= a\,\omega_y, \qquad \eta = -a\,\omega_x \quad &\text{(slip velocity equal to zero, Eq. 13.5)} \\
> M\,\dot\xi &= F_x, \qquad \frac25\,Ma^2\,\dot\omega_y = -a\,F_x \quad &\text{(force along $\mathbf i$; moment along $\mathbf j$)} \\
> \frac25\,Ma^2\,\frac{\dot\xi}{a} &= -a\,M\,\dot\xi \quad &\text{(rate of $\omega_y$ equal to the rate of $\xi$ over $a$; eliminate $F_x$)} \\
> \frac75\,M\,\dot\xi &= 0, \qquad \frac75\,M\,\dot\eta = 0, \qquad \dot\omega_z = 0 \quad &\text{(divide by $a$ and collect; same steps for $\eta$ with the moment along $\mathbf i$)} \\
> F_x &= F_y = 0 \quad &\text{(force equations)} \\
> x_G(t) - x_G(t_1) &= \int_{t_1}^t\xi\,dt' = C_1\left(t - t_1\right), \qquad y_G(t) - y_G(t_1) = C_2\left(t - t_1\right) \quad &\text{(Barrow's rule, from the start $t_1$ of the rolling)}
> \end{aligned}$$
>
> $$\boxed{\xi = a\,\omega_y = C_1, \qquad \eta = -a\,\omega_x = C_2, \qquad \omega_z = C_3, \qquad x_G = x_{G1} + C_1\left(t - t_1\right), \qquad y_G = y_{G1} + C_2\left(t - t_1\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ for $C_1$, $C_2$; $[\mathrm{T^{-1}}]$ for $C_3$
> **Meaning:** a sphere rolling without slip on a horizontal plane needs no friction: $G$ moves on a straight line at constant speed. The angular velocity is constant in $S_0$, so the ball turns uniformly about a fixed direction; the Euler angles follow by integrating the three rate equations of the kinematics section with these constant components, and $C_1$, $C_2$, $C_3$ are fixed by the state at the start of the rolling.

#### Part (g): the throw of Jesús Quintana

> [!derivation] Initial angular velocity and slip velocity
> **Law:** components of the angular velocity at the initial instant; slip velocity
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Eq. 9.3; Problems.pdf, p. 48
>
> $$\begin{aligned}
> \omega_x(0) &= -\frac{\xi_0}{4a}\sin 0 + 0 = 0 \quad &\text{(rates of $\psi$ and $\varphi$ zero; $\psi$ zero)} \\
> \omega_y(0) &= \frac{\xi_0}{4a}\cos 0 + 0 = \frac{\xi_0}{4a} \quad &\text{(rate of $\theta$ given)} \\
> \omega_z(0) &= 0 + 0 = 0 \quad &\text{(rates of $\psi$ and $\varphi$ zero)} \\
> u(0) &= \xi_0 - a\,\frac{\xi_0}{4a} = \frac34\,\xi_0, \qquad w(0) = 0 + 0 = 0 \quad &\text{(slip velocity components)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0}(0) = \frac{\xi_0}{4a}\,\mathbf j, \qquad \mathbf v_{\mathrm{slip}}(0) = \frac34\,\xi_0\,\mathbf i \ne \mathbf 0}$$
>
> **Units:** $[\mathrm{T^{-1}}]$; $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the ball turns forwards only a quarter as fast as rolling would require, so it slides forwards from the very first instant, at the foul line: the friction points backwards, along minus $\mathbf i$.

![[attachments/EM-SOL/rb18-velocities.svg]]

> [!derivation] Motion during the slip
> **Law:** equations of motion with slip; Barrow's rule twice
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 13.2
>
> The slip is along plus $\mathbf i$ with zero component along $\mathbf j$, and its direction is constant (box on the slip velocity), so the ratio $u/s$ is 1 and $w/s$ is 0 until the slip ends.
>
> $$\begin{aligned}
> \dot\xi &= -\mu g, \qquad \dot\eta = 0, \qquad \dot\omega_x = 0, \qquad \dot\omega_y = \frac{5\mu g}{2a}, \qquad \dot\omega_z = 0 \quad &\text{(part (e) with $u/s$ equal to 1)} \\
> \xi(t) &= \xi_0 - \mu g\,t, \qquad x_G(t) = \int_0^t\left(\xi_0 - \mu g\,t'\right)dt' = \left[\xi_0 t' - \frac{\mu g\,t'^2}{2}\right]_0^t = \xi_0 t - \frac{\mu g\,t^2}{2} \quad &\text{(Barrow's rule twice)} \\
> \omega_y(t) &= \frac{\xi_0}{4a} + \frac{5\mu g}{2a}\,t, \qquad \eta = \omega_x = \omega_z = 0, \qquad y_G = 0 \quad &\text{(Barrow's rule; zero initial values)} \\
> \dot\theta &= \omega_y, \qquad \dot\psi = \dot\varphi = 0 \quad &\text{(Euler rates with $\psi$ and $\varphi$ zero; consistent with zero initial rates)} \\
> \theta(t) &= \int_0^t\left(\frac{\xi_0}{4a} + \frac{5\mu g}{2a}\,t'\right)dt' = \frac{\xi_0}{4a}\,t + \frac{5\mu g}{4a}\,t^2 \quad &\text{(antiderivative; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{x_G = \xi_0 t - \frac12\mu g t^2, \quad y_G = 0, \quad \xi = \xi_0 - \mu g t, \quad \omega_y = \frac{\xi_0}{4a} + \frac{5\mu g}{2a}\,t, \quad \psi = \varphi = 0, \quad \theta = \frac{\xi_0 t}{4a} + \frac{5\mu g\,t^2}{4a}}$$
>
> **Units:** m; m/s; rad/s; rad
> **Meaning:** the ball moves along the axis of the lane; friction slows the centre down and spins the ball up about the horizontal axis $\mathbf j$, so the hole $A$ turns forwards in the vertical plane of the lane.

> [!derivation] Part (g)1: end of the slip
> **Law:** zero slip velocity; previous box
> **Source:** Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2
>
> $$\begin{aligned}
> u(t) &= \frac34\,\xi_0 - \frac72\,\mu g\,t \quad &\text{(box on the slip velocity with $s_0$ equal to three quarters of $\xi_0$)} \\
> t^{*} &= \frac{3\xi_0/4}{7\mu g/2} = \frac{3\,\xi_0}{14\,\mu g} \quad &\text{(set $u$ to zero)} \\
> x^{*} &= \xi_0\,\frac{3\xi_0}{14\mu g} - \frac{\mu g}{2}\,\frac{9\xi_0^2}{196\,\mu^2g^2} = \frac{84\,\xi_0^2 - 9\,\xi_0^2}{392\,\mu g} = \frac{75\,\xi_0^2}{392\,\mu g} \quad &\text{(position of the previous box at $t^{*}$; common denominator 392)} \\
> \xi^{*} &= \xi_0 - \mu g\,\frac{3\xi_0}{14\mu g} = \frac{11}{14}\,\xi_0 \quad &\text{(velocity at $t^{*}$)}
> \end{aligned}$$
>
> $$\boxed{\text{slip from } t = 0 \text{ at } x_G = 0 \text{ until } t^{*} = \frac{3\xi_0}{14\mu g}, \ x^{*} = \frac{75\,\xi_0^2}{392\,\mu g}; \ \text{then rolling with } \xi = \frac{11}{14}\,\xi_0 = a\,\omega_y}$$
>
> **Units:** $t^{*}$ in s; $x^{*}$ in $[\mathrm{L^2\,T^{-2}}]/[\mathrm{L\,T^{-2}}] = [\mathrm L]$
> **Meaning:** read literally, the ball slips from the moment it is released, at the foul line. The transition the question is aiming at is the end of the slip: after the time $t^{*}$, about 0.214 times the ratio of the initial speed to the product of the friction coefficient and $g$, the ball would roll without slip at eleven fourteenths of its initial speed, if the lane were long enough.

> [!derivation] Part (g)2: arrival at the pins for the given length
> **Law:** position during the slip; roots of a quadratic equation
> **Source:** Notes.pdf, Eq. 12.8; Problems.pdf, p. 48
>
> $$\begin{aligned}
> l &= \frac{\xi_0^2}{10\,\mu g} \lt x^{*} = \frac{75\,\xi_0^2}{392\,\mu g} \quad &\text{(39.2 is smaller than 75 in units of $\xi_0^2/(392\mu g)$)} \\
> \xi_0 t_l - \frac{\mu g}{2}\,t_l^2 &= \frac{\xi_0^2}{10\,\mu g} \quad &\text{(the ball is still slipping at the pins)} \\
> \tau^2 - 2\tau + \frac15 &= 0, \qquad \tau = \frac{\mu g\,t_l}{\xi_0} \quad &\text{(multiply by $2\mu g/\xi_0^2$)} \\
> \tau &= 1 - \sqrt{1 - \frac15} = 1 - \frac{2}{\sqrt5} \quad &\text{(first arrival: smaller root)} \\
> \xi(t_l) &= \xi_0\left(1 - \tau\right) = \frac{2\,\xi_0}{\sqrt5} \quad &\text{(velocity during the slip)} \\
> \omega_y(t_l) &= \frac{\xi_0}{4a} + \frac{5}{2a}\,\xi_0\,\tau = \frac{\xi_0}{a}\left(\frac14 + \frac52 - \sqrt5\right) = \frac{\xi_0}{a}\left(\frac{11}{4} - \sqrt5\right) \quad &\text{(angular velocity during the slip; $\tfrac52\cdot\tfrac{2}{\sqrt5} = \sqrt5$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G = \frac{2\,\xi_0}{\sqrt5}\,\mathbf i, \qquad \boldsymbol\omega_{b0} = \frac{\xi_0}{a}\left(\frac{11}{4} - \sqrt5\right)\mathbf j, \qquad t_l = \left(1 - \frac{2}{\sqrt5}\right)\frac{\xi_0}{\mu g}}$$
>
> **Units:** m/s; rad/s; s
> **Meaning:** the ball reaches the pins at about 0.894 of its initial speed and is still slipping there: $a$ times its angular velocity is about 0.514 of the initial speed, below the speed of $G$, and the slip ($u$ about 0.380 of the initial speed) has not run out.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) With slip | 1 constraint (height of $G$); 5 degrees of freedom; variables $x_G$, $y_G$, $\psi$, $\theta$, $\varphi$ and $N$ |
| (b) Without slip | 3 constraints (height of $G$ and two non-integrable no-slip conditions); 3 degrees of freedom; variables $x_G$, $y_G$, $\psi$, $\theta$, $\varphi$, $N$, $F_x$, $F_y$ |
| (c) Angular momentum about $G$ | $\tfrac25 Ma^2\left[(-\dot\theta\sin\psi + \dot\varphi\sin\theta\cos\psi)\,\mathbf i + (\dot\theta\cos\psi + \dot\varphi\sin\theta\sin\psi)\,\mathbf j + (\dot\psi + \dot\varphi\cos\theta)\,\mathbf k\right]$ |
| (d) Force and torque | $\mathbf F = F_x\mathbf i + F_y\mathbf j + (N - Mg)\mathbf k$, $\mathbf M_G = aF_y\,\mathbf i - aF_x\,\mathbf j$; with slip $F_x\mathbf i + F_y\mathbf j = -\mu N\,\mathbf v_{\mathrm{slip}}/s$ |
| (e) Equations with slip | $\dot\xi = -\mu g(\xi - a\omega_y)/s$, $\dot\eta = -\mu g(\eta + a\omega_x)/s$, $2a\dot\omega_x = 5\dot\eta$, $2a\dot\omega_y = -5\dot\xi$, $\dot\omega_z = 0$, $N = Mg$, plus the five kinematic equations |
| (f) Without slip | $\xi = a\omega_y = C_1$, $\eta = -a\omega_x = C_2$, $\omega_z = C_3$; $G$ moves on a straight line at constant speed |
| (g)1 | slip from the release, $t = 0$ at $x_G = 0$; the slip would end at $t^{*} = 3\xi_0/(14\mu g)$, $x^{*} = 75\xi_0^2/(392\mu g)$ |
| (g)2 | with $l = \xi_0^2/(10\mu g)$ the ball is still slipping: $\mathbf v_0^G = (2\xi_0/\sqrt5)\,\mathbf i$, $\boldsymbol\omega_{b0} = (\xi_0/a)(11/4 - \sqrt5)\,\mathbf j$ |

**Check against the official key:** the key (Problems.pdf, p. 79) prints 5 degrees of freedom with slip and 3 without, the equations of motion with slip in exactly the form of part (e), with the same symbols, the quadratures of part (f) and, at the pins, the velocity $2\xi_0/\sqrt5$ along $\mathbf i$ and the angular velocity $(\xi_0/a)(11/4 - \sqrt5)$ along $\mathbf j$. Match on every printed item. The key prints no time or position for question (g)1; the interpretation used here (slip from the release, end of the slip at $t^{*}$) is stated in its box.

**Limiting cases and consistency:**

* **Launch already rolling.** If the initial rate of $\theta$ were $\xi_0/a$, the slip velocity would start at zero and part (f) would apply from the start: constant velocity, no friction.
* **Energy.** During the slip the friction does the negative power $-\mu Mg\,s$, and the kinetic energy computed with the boxed solution decreases at exactly that rate; once the ball rolls, the energy is constant.
* **Independent derivation.** The time of the end of the slip and the state at the pins were recomputed symbolically from the boxed formulas; the quadratic root, the velocity and the angular velocity coincide with the values above.
* **Dimensions.** The time scale is the ratio of a speed to an acceleration; lengths are squared speeds over accelerations; the angular velocity is a speed over $a$.

> [!example] Interactive simulator
> sim: {"archetype": "rb-rolling-contact", "title": "Bowling ball slipping along the lane (RB-18)", "intro": "Sample values: M = 1 kg, a = 0.1 m, ẋ_G0 = 2 m/s, μ = 0.2, g = 9.81 m/s² (the statement leaves them symbolic). The view is the vertical plane of the lane, x towards the pins to the right and z up, so j points into the paper. The default is the release of part (g): G above O, all Euler angles zero. The slider is the abscissa x_G; the readouts follow the slipping phase of the boxed solution (valid up to x*), with the time t found from x_G. The spin is free (with slip), so the second slider only turns the mark of the ball; a forward roll is a negative angle in this view.", "params": {"surface": "plane", "beta": 0, "shape": "sphere", "r": 0.1, "e": 0, "sdot": 2.0, "slip": 1, "smin": 0, "smax": 0.4, "extent": 0.3, "M": 1.0, "a": 0.1, "xi0": 2.0, "mu": 0.2, "g": 9.81}, "defaults": {"s": 0, "phi": 0}, "sliders": {"s": {"label": "Abscissa x_G (m)"}}, "readouts": [{"label": "Time from the release, t = (ẋ_G0 − √(ẋ_G0² − 2μg x_G)) / (μ g)", "expr": "((xi0 - sqrt(xi0^2 - 2*mu*g*s))/(mu*g))", "unit": "s", "digits": 4}, {"label": "ξ = ẋ_G0 − μ g t", "expr": "sqrt(xi0^2 - 2*mu*g*s)", "unit": "m/s", "digits": 4}, {"label": "ω_y = ẋ_G0/(4a) + (5/2) μ g t / a", "expr": "xi0/(4*a) + 2.5*mu*g*((xi0 - sqrt(xi0^2 - 2*mu*g*s))/(mu*g))/a", "unit": "rad/s", "digits": 4}, {"label": "Slip speed ξ − a ω_y", "expr": "sqrt(xi0^2 - 2*mu*g*s) - a*(xi0/(4*a) + 2.5*mu*g*((xi0 - sqrt(xi0^2 - 2*mu*g*s))/(mu*g))/a)", "unit": "m/s", "digits": 4}, {"label": "(g)1 End of the slip t* = 3 ẋ_G0 / (14 μ g)", "expr": "3*xi0/(14*mu*g)", "unit": "s", "digits": 4}, {"label": "(g)1 x* = 75 ẋ_G0² / (392 μ g)", "expr": "75*xi0^2/(392*mu*g)", "unit": "m", "digits": 4}, {"label": "Lane length l = ẋ_G0² / (10 μ g)", "expr": "xi0^2/(10*mu*g)", "unit": "m", "digits": 4}, {"label": "(g)2 Speed at the pins 2 ẋ_G0 / √5", "expr": "2*xi0/sqrt(5)", "unit": "m/s", "digits": 4}, {"label": "(g)2 ω_y at the pins (ẋ_G0/a)(11/4 − √5)", "expr": "xi0/a*(11/4 - sqrt(5))", "unit": "rad/s", "digits": 4}, {"label": "Normal reaction N = M g", "expr": "M*g", "unit": "N", "digits": 4}, {"label": "Friction μ N, against the slip", "expr": "mu*M*g", "unit": "N", "digits": 4}, {"label": "(c) H_G · j = (2/5) M a² ω_y (ψ = 0, θ̇ = ω_y)", "expr": "0.4*M*a^2*(xi0/(4*a) + 2.5*mu*g*((xi0 - sqrt(xi0^2 - 2*mu*g*s))/(mu*g))/a)", "unit": "kg m²/s", "digits": 5}]}

---

