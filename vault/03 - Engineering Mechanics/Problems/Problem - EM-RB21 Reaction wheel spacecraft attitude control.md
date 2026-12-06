---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-21
title: "Problem RB-21: Reaction wheel spacecraft attitude control"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-21: Reaction wheel spacecraft attitude control"
heading_solution: "Problem RB-21: Reaction wheel spacecraft attitude control"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-21: Reaction wheel spacecraft attitude control

## Statement

A reaction wheel is a type of flywheel used for attitude control of spacecraft. Consider a spacecraft $b$, modeled as a homogeneous rigid rod of mass $m^b = 6M$, and length $L$, and negligible diameter. Two reaction wheels $w_1$ and $w_2$ with radius $R$ and mass $m^{w_1} = m^{w_2} = M$ are located at the ends of the spacecraft. We define an inertial reference frame $S_0 = \{O; B_0\}$ (not shown in the figure), and a parallel reference frame $S_G = \{G; B_0\}$ that translates but does not rotate with the spacecraft. Observe that $G$ is the center of mass of of $b$ [sic] and also the center of mass of the whole assembly. Furthermore, we define a spacecraft-fixed reference frame $S_b = \{G; B_b\}$. This reference frame is defined with the axis $Gx_b$ along the spacecraft in the direction from wheel 2 to wheel 1. The direction of $Gx_b$ is defined with the angles $\theta$ and $\varphi$ as in spherical coordinates, as shown in the figure. The reaction wheels can rotate with respect to the spacecraft $b$ about the $Gx_b$ axis, with unknown angular rates $\dot\phi_1$ and $\dot\phi_2$ that may vary in time, respectively. The (degenerate) tensor of inertia of the spacecraft body $b$ alone (without the wheels) about its center of mass $G$, and the tensor of inertia of one wheel $w_i$ about its center of mass $G_i$, expressed in basis $B_b$, are:

$$\overline{\overline{I}}{}^{\,b}_{G} = \frac{1}{12} m^b L^2 \begin{bmatrix} 0 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 1 \end{bmatrix}_b , \qquad \overline{\overline{I}}{}^{\,w_i}_{G_i} = \frac{1}{4} m^{w_i} R^2 \begin{bmatrix} 2 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 1 \end{bmatrix}_b , \qquad i = 1, 2$$

We assume that the system is in deep space, so all the external forces and torques are negligible. Lastly, consider the following initial conditions ($\Omega$ is a known constant):

$$\mathbf r_0^G(t = 0) = \mathbf 0 , \qquad \mathbf v_0^G(t = 0) = \mathbf 0$$

$$\theta(t = 0) = 0 , \qquad \varphi(t = 0) = \pi/4$$

$$\phi_1(t = 0) = 0 , \qquad \phi_2(t = 0) = 0$$

$$\boldsymbol\omega_{b0}(t = 0) = \frac{\Omega}{\sqrt{2}} \left[ \frac{1}{\sqrt{2}}\mathbf i_B + \mathbf j_B + \frac{1}{\sqrt{2}}\mathbf k_B \right] , \qquad \dot\phi_1 = \dot\phi_2 = \frac{\Omega}{2}$$

![[attachments/EM/T8-RB21-figure.png]]
*Figure: Spacecraft with its two reaction wheels $D_1$ and $D_2$ at the ends, the axes $x_B$, $y_B$, $z_B$ at $G$, and the angles $\theta$ and $\varphi$. Source: Problems.pdf, p. 51.*

* **(a)** Express the angular velocities of the spacecraft and reaction wheels $\boldsymbol\omega_{b0}$, $\boldsymbol\omega_{10}$, and $\boldsymbol\omega_{20}$ as a function of $\theta$, $\varphi$, $\dot\theta$, $\dot\varphi$, $\dot\phi_1$, $\dot\phi_2$.
* **(b)** Express the absolute velocities of $G_1$ and $G_2$ as a function of the absolute velocity of $G$, $\theta$, $\varphi$, $\dot\theta$ and $\dot\varphi$.
* **(c)** Compute the angular momentum of each of the reaction wheels about their respective center of mass ($G_1$ and $G_2$).
* **(d)** Compute the angular momentum of the whole system about the center of mass of the whole system.
* **(e)** Compute the kinetic energy, $T$, of the whole assembly.
* **(f)** Pose the set of ordinary differential equations for the position of $G$ and for $\theta$, $\varphi$, $\phi_1$, $\phi_2$.
* **(g)** Write down the reaction forces and torques at the joints between the rod and the reaction wheels.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** three rigid bodies in deep space, with no external force or torque. The spacecraft $b$ is a homogeneous rod of mass $6M$, length $L$ and negligible diameter, with centre $G$. The reaction wheels $w_1$ and $w_2$ are thin homogeneous discs of radius $R$ and mass $M$ (the tensor of the statement is that of a thin disc), with centres $G_1$ and $G_2$ at the two ends of the rod and their axes along the rod; each turns relative to the rod about the rod axis, driven by its motor.
* **Inertial frame:** $S_0\{O; \mathcal B_0\}$, with $\mathcal B_0\{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$ along the axes $x$, $y$, $z$ of the figure ($z$ up). The frame $S_G\{G; \mathcal B_0\}$ translates with $G$ without rotating.
* **Intermediate basis:** $\mathcal B'\{\mathbf i', \mathbf j', \mathbf k_0\}$, turned by $\theta$ about $\mathbf k_0$; $\mathbf i'$ is the horizontal projection of the rod direction (the dashed line of the figure).
* **Spacecraft frame:** $S_b\{G; \mathcal B_b\}$, with $\mathbf i_b$ along the rod from wheel 2 to wheel 1, $\mathbf j_b$ equal to $\mathbf j'$ (horizontal) and $\mathbf k_b$ completing the right-handed basis (the axes $x_B$, $y_B$, $z_B$ of the figure; the statement writes $\mathbf i_B$ for $\mathbf i_b$).
* **Angles, read from the figure:** $\theta$ is the azimuth, from $\mathbf i_0$ to the projection $\mathbf i'$, about $\mathbf k_0$; $\varphi$ is the elevation of the rod above the horizontal plane $Gxy$ (its arc runs from the dashed projection up to $x_B$), about minus $\mathbf j'$. If $\varphi$ were read as the polar angle from $\mathbf k_0$, sine and cosine of $\varphi$ would swap in every formula below and the sign of its rate would flip, since the polar angle grows when the elevation falls: the $\mathbf j_b$ component of the spacecraft angular velocity would be plus the rate of the polar angle, and its initial value would be plus $\Omega/\sqrt2$. At the initial instant both readings give the same direction, since $\varphi$ is $\pi/4$. The wheel angles $\phi_1$ and $\phi_2$ are measured relative to $\mathcal B_b$ about $\mathbf i_b$.
* **The degenerate rod.** A rod of negligible diameter has no moment of inertia about its own axis, so a spin of the rod about that axis carries no momentum and no energy: the frame $\mathcal B_b$ is fixed to the direction of the rod by $\theta$ and $\varphi$ alone, and the wheel rates are measured from it. The initial angular velocity of the statement is consistent with this (checked in the next section).
* **Coordinates:** the position of $G$ (three), $\theta$, $\varphi$, $\phi_1$ and $\phi_2$. The momentum of the system is conserved and initially zero, so $G$ stays at the origin (shown below) and four coordinates remain.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass and length of the spacecraft rod | $6M$, $L$ | kg, m |
| Mass and radius of each wheel | $M$, $R$ | kg, m |
| Position of the wheel centres | $G_1$ and $G_2$ at $\pm(L/2)\,\mathbf i_b$ from $G$ | m |
| Tensor of the rod at $G$, in $\mathcal B_b$ | $\tfrac{1}{12}(6M)L^2\,\mathrm{diag}(0, 1, 1)$ | kg m$^2$ |
| Tensor of each wheel at its centre, in $\mathcal B_b$ | $\tfrac14 MR^2\,\mathrm{diag}(2, 1, 1)$ | kg m$^2$ |
| Initial state | $\mathbf r_0^G = \mathbf 0$, $\mathbf v_0^G = \mathbf 0$, $\theta = 0$, $\varphi = \pi/4$, $\phi_1 = \phi_2 = 0$, $\dot\phi_1 = \dot\phi_2 = \Omega/2$, $\boldsymbol\omega_{b0} = \tfrac{\Omega}{\sqrt2}\left[\tfrac{1}{\sqrt2}\mathbf i_b + \mathbf j_b + \tfrac{1}{\sqrt2}\mathbf k_b\right]$ | m, m/s, rad, rad/s |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb21-rot-theta.svg]]

> [!derivation] Intermediate basis: rotation by theta about k0
> **Law:** simple rotation about the third axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.16; [Lecture 7, Slide 12]
>
> View from above, $\mathbf k_0$ out of the paper (⊙): a positive $\theta$ turns counterclockwise. $\mathbf i'$: hypotenuse 1, adjacent leg along $\mathbf i_0$ (cosine), opposite leg along $\mathbf j_0$ (sine). $\mathbf j'$: adjacent leg along $\mathbf j_0$ (cosine); the counterclockwise turn carries the tip of $\mathbf j_0$ towards minus $\mathbf i_0$, which is the minus sign.
>
> $$\begin{aligned}
> \mathbf i' &= \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0, \qquad \mathbf j' = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_{'}] &= \begin{bmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i'$, $\mathbf j'$, $\mathbf k_0$ in $\mathcal B_0$)} \\
> \det[{}_0R_{'}] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_{'}][{}_0R_{'}]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{'0} &= \dot\theta\,\mathbf k_0 \quad &\text{(rate of the angle along its axis)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i' = \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0, \qquad \mathbf j' = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0, \qquad \boldsymbol\omega_{'0} = \dot\theta\,\mathbf k_0}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** $\mathbf i'$ is the horizontal direction under the rod; $\mathbf j'$ is horizontal and normal to the vertical plane of the rod.

![[attachments/EM-SOL/rb21-rot-phi.svg]]

> [!derivation] Spacecraft basis: rotation by phi (elevation) about minus j'
> **Law:** simple rotation about the second axis; right-hand rule; product of rotation matrices
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.19; [Lecture 7, Slide 12]
>
> View of the vertical plane of the rod with $\mathbf i'$ to the right and $\mathbf k_0$ up; then $\mathbf j'$ points into the paper (⊗), because the cross product of $\mathbf i'$ and $\mathbf k_0$ is minus $\mathbf j'$, out of the paper. Raising the rod by $\varphi$ is a counterclockwise turn as seen, that is a positive rotation about the axis out of the paper, minus $\mathbf j'$. $\mathbf i_b$: adjacent leg along $\mathbf i'$ (cosine of $\varphi$), opposite leg along $\mathbf k_0$ (sine). $\mathbf k_b$: adjacent leg along $\mathbf k_0$ (cosine); the counterclockwise turn carries the tip of $\mathbf k_0$ to the left, towards minus $\mathbf i'$, which is the minus sign.
>
> $$\begin{aligned}
> \mathbf i_b &= \cos\varphi\,\mathbf i' + \sin\varphi\,\mathbf k_0, \qquad \mathbf j_b = \mathbf j', \qquad \mathbf k_b = -\sin\varphi\,\mathbf i' + \cos\varphi\,\mathbf k_0 \quad &\text{(legs of the two triangles)} \\
> [{}_{'}R_b] &= \begin{bmatrix} \cos\varphi & 0 & -\sin\varphi \cr 0 & 1 & 0 \cr \sin\varphi & 0 & \cos\varphi \end{bmatrix} \quad &\text{(columns: $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_b$ in $\mathcal B'$)} \\
> \det[{}_{'}R_b] &= 1\cdot\left(\cos^2\varphi + \sin^2\varphi\right) = 1 \quad &\text{(expand along the second row)} \\
> [{}_{'}R_b][{}_{'}R_b]^T &= \begin{bmatrix} \cos^2\varphi + \sin^2\varphi & 0 & \cos\varphi\sin\varphi - \sin\varphi\cos\varphi \cr 0 & 1 & 0 \cr \sin\varphi\cos\varphi - \cos\varphi\sin\varphi & 0 & \sin^2\varphi + \cos^2\varphi \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> [{}_0R_b] &= [{}_0R_{'}][{}_{'}R_b] = \begin{bmatrix} \cos\theta\cos\varphi & -\sin\theta & -\cos\theta\sin\varphi \cr \sin\theta\cos\varphi & \cos\theta & -\sin\theta\sin\varphi \cr \sin\varphi & 0 & \cos\varphi \end{bmatrix} \quad &\text{(row of the first times column of the second)} \\
> \mathbf k_0 &= \sin\varphi\,\mathbf i_b + \cos\varphi\,\mathbf k_b \quad &\text{(third row: the inverse is the transpose)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_b = \cos\theta\cos\varphi\,\mathbf i_0 + \sin\theta\cos\varphi\,\mathbf j_0 + \sin\varphi\,\mathbf k_0, \quad \mathbf j_b = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0, \quad \mathbf k_b = -\cos\theta\sin\varphi\,\mathbf i_0 - \sin\theta\sin\varphi\,\mathbf j_0 + \cos\varphi\,\mathbf k_0}$$
>
> **Units:** dimensionless
> **Meaning:** the first column is the unit vector of spherical coordinates with azimuth $\theta$ and elevation $\varphi$; $\mathbf k_b$ leans away from the vertical, backwards from the rod, as $z_B$ in the figure.

> [!derivation] Part (a): angular velocities of the spacecraft and of the wheels
> **Law:** additivity of angular velocities; rate of each angle along its own axis
> **Source:** Notes.pdf, Eq. 3.14; Notes.pdf, Eq. 9.21; [Lecture 7, Slide 12]
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0} &= \boldsymbol\omega_{b'} + \boldsymbol\omega_{'0} = -\dot\varphi\,\mathbf j_b + \dot\theta\,\mathbf k_0 \quad &\text{(Eq. 3.14; elevation about minus $\mathbf j'$)} \\
> &= \dot\theta\sin\varphi\,\mathbf i_b - \dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b \quad &\text{($\mathbf k_0$ in $\mathcal B_b$, previous box)} \\
> \boldsymbol\omega_{10} &= \boldsymbol\omega_{1b} + \boldsymbol\omega_{b0} = \left(\dot\theta\sin\varphi + \dot\phi_1\right)\mathbf i_b - \dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b \quad &\text{(Eq. 3.14; wheel 1 turns about $\mathbf i_b$ relative to $b$)} \\
> \boldsymbol\omega_{20} &= \left(\dot\theta\sin\varphi + \dot\phi_2\right)\mathbf i_b - \dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b \quad &\text{(same for wheel 2)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0} = \dot\theta\sin\varphi\,\mathbf i_b - \dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b, \qquad \boldsymbol\omega_{i0} = \left(\dot\theta\sin\varphi + \dot\phi_i\right)\mathbf i_b - \dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b \quad (i = 1, 2)}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ in every component
> **Meaning:** the wheels share the transverse components of the spacecraft and differ from it only along the rod, by their own rates.

> [!derivation] Initial angular velocity: values of the rates of theta and phi
> **Law:** comparison of components in $\mathcal B_b$
> **Source:** Notes.pdf, Eq. 3.14
>
> At the initial instant the elevation is $\pi/4$, so the sine and the cosine of $\varphi$ are both $1/\sqrt2$.
>
> $$\begin{aligned}
> \frac{\dot\theta(0)}{\sqrt2}\,\mathbf i_b - \dot\varphi(0)\,\mathbf j_b + \frac{\dot\theta(0)}{\sqrt2}\,\mathbf k_b &= \frac{\Omega}{2}\,\mathbf i_b + \frac{\Omega}{\sqrt2}\,\mathbf j_b + \frac{\Omega}{2}\,\mathbf k_b \quad &\text{(part (a) against the statement)} \\
> \dot\theta(0) &= \frac{\Omega}{\sqrt2}, \qquad \dot\varphi(0) = -\frac{\Omega}{\sqrt2} \quad &\text{(components along $\mathbf i_b$ or $\mathbf k_b$, and along $\mathbf j_b$)}
> \end{aligned}$$
>
> $$\boxed{\dot\theta(0) = \frac{\Omega}{\sqrt2}, \qquad \dot\varphi(0) = -\frac{\Omega}{\sqrt2}}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** three components fix two rates, and the statement's components along $\mathbf i_b$ and $\mathbf k_b$ are equal, as part (a) requires at this elevation: the data are consistent with a frame that has no own spin about the rod (an own spin would change the $\mathbf i_b$ component only). Initially the azimuth grows and the elevation decreases: the rod turns counterclockwise seen from above while tilting down towards the horizontal plane.

> [!derivation] Part (b): positions and absolute velocities of G1 and G2
> **Law:** velocity field of the rigid body $b$ (the wheel centres are points of the rod); vector product by a determinant expanded along the first row
> **Source:** Notes.pdf, Eq. 9.3; [Lecture 7, Slide 6]
>
> $$\begin{aligned}
> \mathbf r_0^{G_1} &= \mathbf r_0^G + \frac L2\,\mathbf i_b, \qquad \mathbf r_0^{G_2} = \mathbf r_0^G - \frac L2\,\mathbf i_b \quad &\text{(wheels at the ends of the rod)} \\
> \boldsymbol\omega_{b0}\times\frac L2\,\mathbf i_b &= \frac L2\begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_b \cr \dot\theta\sin\varphi & -\dot\varphi & \dot\theta\cos\varphi \cr 1 & 0 & 0 \end{vmatrix} = \frac L2\left(\dot\theta\cos\varphi\,\mathbf j_b + \dot\varphi\,\mathbf k_b\right) \quad &\text{(expand along the first row)} \\
> \mathbf v_0^{G_1} &= \mathbf v_0^G + \frac L2\left(\dot\theta\cos\varphi\,\mathbf j_b + \dot\varphi\,\mathbf k_b\right), \qquad \mathbf v_0^{G_2} = \mathbf v_0^G - \frac L2\left(\dot\theta\cos\varphi\,\mathbf j_b + \dot\varphi\,\mathbf k_b\right) \quad &\text{(Eq. 9.3 from $G$)} \\
> \frac{d\mathbf i_b}{dt} &= \left(-\dot\theta\sin\theta\cos\varphi - \dot\varphi\cos\theta\sin\varphi\right)\mathbf i_0 + \left(\dot\theta\cos\theta\cos\varphi - \dot\varphi\sin\theta\sin\varphi\right)\mathbf j_0 + \dot\varphi\cos\varphi\,\mathbf k_0 \quad &\text{(second route: chain and product rules on the components of $\mathbf i_b$)} \\
> &= \dot\theta\cos\varphi\left(-\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0\right) + \dot\varphi\left(-\cos\theta\sin\varphi\,\mathbf i_0 - \sin\theta\sin\varphi\,\mathbf j_0 + \cos\varphi\,\mathbf k_0\right) = \dot\theta\cos\varphi\,\mathbf j_b + \dot\varphi\,\mathbf k_b \quad &\text{(group; $\mathbf j_b$ and $\mathbf k_b$ in $\mathcal B_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^{G_{1,2}} = \mathbf v_0^G \pm \frac L2\left[\dot\theta\cos\varphi\left(-\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0\right) + \dot\varphi\left(-\cos\theta\sin\varphi\,\mathbf i_0 - \sin\theta\sin\varphi\,\mathbf j_0 + \cos\varphi\,\mathbf k_0\right)\right]}$$
>
> **Units:** $[\mathrm L][\mathrm{T^{-1}}]$ in every term
> **Meaning:** relative to $G$ the wheel centres move on a sphere of radius $L/2$, along the azimuthal direction (rate of $\theta$, scaled by the cosine of the elevation: the radius of the parallel) and the meridian direction (rate of $\varphi$); the two velocities are opposite, so their mean is the velocity of $G$.

### Center of Mass and Inertia Tensor

> [!derivation] Centre of mass of the assembly
> **Law:** centre of mass of a system of bodies
> **Source:** Notes.pdf, Eq. 13.11
>
> $$\begin{aligned}
> 8M\,\mathbf r_0^{C} &= 6M\,\mathbf r_0^G + M\left(\mathbf r_0^G + \frac L2\,\mathbf i_b\right) + M\left(\mathbf r_0^G - \frac L2\,\mathbf i_b\right) \quad &\text{(Eq. 13.11 with the three bodies)} \\
> \mathbf r_0^{C} &= \mathbf r_0^G \quad &\text{(the terms in $\mathbf i_b$ cancel; divide by $8M$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^{C} = \mathbf r_0^G}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** as the statement says, $G$ is the centre of mass of the rod and of the whole assembly.

> [!derivation] Tensor of the rod at G
> **Law:** moments of inertia of a thin rod as a line integral; Barrow's rule
> **Source:** Notes.pdf, Eq. 10.9; Notes.pdf, Eq. 10.11; [Lecture 8, Slide 10]
>
> The rod lies on the axis $\mathbf i_b$, from minus $L/2$ to $L/2$, with linear density $\lambda$ equal to $6M/L$; a point at the abscissa $x$ is at the distance $x$ from the axes $\mathbf j_b$ and $\mathbf k_b$ and at zero distance from $\mathbf i_b$ (negligible diameter); the products of inertia contain a zero coordinate.
>
> $$\begin{aligned}
> I^b_{yy} &= \int_{-L/2}^{L/2}x^2\,\lambda\,dx = \lambda\left[\frac{x^3}{3}\right]_{-L/2}^{L/2} = \lambda\left(\frac{L^3}{24} + \frac{L^3}{24}\right) = \frac{\lambda L^3}{12} \quad &\text{(antiderivative; Barrow's rule)} \\
> &= \frac{6M}{L}\cdot\frac{L^3}{12} = \frac{6ML^2}{12} = \frac{ML^2}{2}, \qquad I^b_{zz} = I^b_{yy}, \qquad I^b_{xx} = 0 \quad &\text{(value of $\lambda$; same distance; zero distance)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}{}^b_G = \frac{ML^2}{2}\begin{bmatrix} 0 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{bmatrix}_b}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the datum of the statement, one twelfth of $6ML^2$; the rod resists turning about any transverse axis, not about its own axis.

> [!derivation] Tensor of each wheel at its centre, and of the two wheels at G
> **Law:** moments of inertia of a thin disc as area integrals (jacobian $\rho$); symmetry of revolution; Steiner's theorem
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.35; Notes.pdf, Eq. 10.48; [Lecture 8, Slide 15]
>
> Surface density $\sigma$ equal to $M/(\pi R^2)$; a point of the wheel is at $\rho\cos\chi\,\mathbf j + \rho\sin\chi\,\mathbf k$ from its centre, in the plane normal to $\mathbf i_b$.
>
> $$\begin{aligned}
> I^w_{xx} &= \sigma\int_0^{2\pi}\!\!\int_0^R\rho^2\,\rho\,d\rho\,d\chi = \sigma\left[\chi\right]_0^{2\pi}\left[\frac{\rho^4}{4}\right]_0^R = \frac{M}{\pi R^2}\cdot\frac{2\pi R^4}{4} = \frac{MR^2}{2} \quad &\text{(antiderivatives; Barrow's rule)} \\
> I^w_{yy} &= \sigma\int_0^{2\pi}\!\!\sin^2\chi\,d\chi\int_0^R\rho^3\,d\rho = \sigma\left[\frac\chi2 - \frac{\sin2\chi}{4}\right]_0^{2\pi}\frac{R^4}{4} = \frac{M}{\pi R^2}\cdot\pi\cdot\frac{R^4}{4} = \frac{MR^2}{4} \quad &\text{(squared distance to the diameter $\mathbf j_b$; Barrow's rule)} \\
> I^w_{zz} &= \frac{MR^2}{4}, \qquad P_{yz} = \sigma\left[\frac{\sin^2\chi}{2}\right]_0^{2\pi}\frac{R^4}{4} = 0 \quad &\text{(cosine in place of the sine; antiderivative and Barrow's rule)} \\
> \bar{\bar I}{}^{w}_{G}\Big|_{\text{position}} &= M\left[\left(\frac L2\right)^2\mathcal U - \left(\frac L2\right)^2\mathbf i_b\otimes\mathbf i_b\right] = \frac{ML^2}{4}\,\mathrm{diag}\left(0, 1, 1\right) \quad &\text{(Steiner, Eq. 10.48, term of a mass $M$ at $\pm\frac L2\,\mathbf i_b$)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}{}^{w_i}_{G_i} = \frac{MR^2}{4}\begin{bmatrix} 2 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{bmatrix}_b, \qquad \bar{\bar I}{}^{w_1 + w_2}_G = \begin{bmatrix} MR^2 & 0 & 0 \cr 0 & \frac{MR^2}{2} + \frac{ML^2}{2} & 0 \cr 0 & 0 & \frac{MR^2}{2} + \frac{ML^2}{2} \end{bmatrix}_b}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the datum of the statement. The wheel is symmetric about $\mathbf i_b$, so its tensor keeps these components in $\mathcal B_b$ although it spins relative to the rod; this is why $\mathcal B_b$ is used for the wheels below. With the rod, the whole assembly has the moment $MR^2$ about the rod and $ML^2$ plus $MR^2/2$ about any transverse axis.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Part (c): angular momentum of each wheel about its centre
> **Law:** angular momentum about the centre of mass
> **Source:** Notes.pdf, Eq. 11.12; [Lecture 9, Slide 5]
>
> $$\begin{aligned}
> \mathbf H_{G_1}^{w_1} &= \bar{\bar I}{}^{w_1}_{G_1}\cdot\boldsymbol\omega_{10} = \frac{MR^2}{4}\begin{bmatrix} 2 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{bmatrix}\begin{bmatrix} \dot\theta\sin\varphi + \dot\phi_1 \cr -\dot\varphi \cr \dot\theta\cos\varphi \end{bmatrix} \quad &\text{(Eq. 11.12; components in $\mathcal B_b$)} \\
> &= \frac{MR^2}{4}\left[2\left(\dot\theta\sin\varphi + \dot\phi_1\right)\mathbf i_b - \dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b\right] \quad &\text{(matrix product)} \\
> \mathbf H_{G_2}^{w_2} &= \frac{MR^2}{4}\left[2\left(\dot\theta\sin\varphi + \dot\phi_2\right)\mathbf i_b - \dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b\right] \quad &\text{(same with $\boldsymbol\omega_{20}$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G_i}^{w_i} = \frac{MR^2}{2}\left(\dot\theta\sin\varphi + \dot\phi_i\right)\mathbf i_b - \frac{MR^2}{4}\dot\varphi\,\mathbf j_b + \frac{MR^2}{4}\dot\theta\cos\varphi\,\mathbf k_b \quad (i = 1, 2)}$$
>
> **Units:** $[\mathrm{M\,L^2}][\mathrm{T^{-1}}]$, kg m$^2$/s
> **Meaning:** the spin of each wheel relative to the rod enters only the axial component, with the axial moment; the transverse components are those of a disc turning with the spacecraft.

> [!derivation] Parts (d) and (e): linear momentum, total angular momentum about G and kinetic energy
> **Law:** linear momentum of a system; change of pole from the centre of each body (Eq. 11.21); Koenig's theorem for each body
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.21; Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 13.12
>
> Write $\mathbf u$ for the bracket of part (b), the velocity of $G_1$ relative to $G$ divided by $L/2$: its components in $\mathcal B_b$ are zero, the rate of $\theta$ times the cosine of $\varphi$, and the rate of $\varphi$.
>
> $$\begin{aligned}
> \mathbf p_0 &= 6M\,\mathbf v_0^G + M\,\mathbf v_0^{G_1} + M\,\mathbf v_0^{G_2} = 8M\,\mathbf v_0^G \quad &\text{(Eq. 11.3 per body; part (b): the relative terms cancel)} \\
> \mathbf H_G^{b} &= \bar{\bar I}{}^b_G\cdot\boldsymbol\omega_{b0} = \frac{ML^2}{2}\left(-\dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b\right) \quad &\text{(Eq. 11.12 for the rod)} \\
> \sum_i M\,\mathbf r_G^{G_i}\times\mathbf v_0^{G_i} &= 2M\,\frac L2\,\mathbf i_b\times\frac L2\,\mathbf u + M\left(\frac L2\,\mathbf i_b - \frac L2\,\mathbf i_b\right)\times\mathbf v_0^G = \frac{ML^2}{2}\begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_b \cr 1 & 0 & 0 \cr 0 & \dot\theta\cos\varphi & \dot\varphi \end{vmatrix} \quad &\text{(Eq. 11.21; the terms in the velocity of $G$ cancel, the relative terms add)} \\
> &= \frac{ML^2}{2}\left(-\dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b\right) \quad &\text{(expand along the first row)} \\
> \mathbf H_G &= \mathbf H_G^b + \sum_i\left(\mathbf H_{G_i}^{w_i} + M\,\mathbf r_G^{G_i}\times\mathbf v_0^{G_i}\right) \quad &\text{(sum over the three bodies)} \\
> &= \frac{MR^2}{2}\left(2\dot\theta\sin\varphi + \dot\phi_1 + \dot\phi_2\right)\mathbf i_b + \left(ML^2 + \frac{MR^2}{2}\right)\left(-\dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b\right) \quad &\text{(part (c); collect)} \\
> T^b &= \frac12\,6M\left(v_0^G\right)^2 + \frac12\,\frac{ML^2}{2}\left(\dot\varphi^2 + \dot\theta^2\cos^2\varphi\right) \quad &\text{(Koenig for the rod: no spin term, its axial moment is zero)} \\
> T^{w_i} &= \frac12\,M\left|\mathbf v_0^G \pm \frac L2\,\mathbf u\right|^2 + \frac12\,\frac{MR^2}{4}\left(\dot\varphi^2 + \dot\theta^2\cos^2\varphi\right) + \frac12\,\frac{MR^2}{2}\left(\dot\theta\sin\varphi + \dot\phi_i\right)^2 \quad &\text{(Koenig for wheel $i$; plus sign for $G_1$, minus for $G_2$)} \\
> T^{w_1} + T^{w_2} &= M\left(v_0^G\right)^2 + \frac{ML^2}{4}\left(\dot\varphi^2 + \dot\theta^2\cos^2\varphi\right) + \frac{MR^2}{4}\left(\dot\varphi^2 + \dot\theta^2\cos^2\varphi\right) + \frac{MR^2}{4}\sum_i\left(\dot\theta\sin\varphi + \dot\phi_i\right)^2 \quad &\text{(expand the squares; the cross terms $\pm\tfrac L2\,\mathbf v_0^G\cdot\mathbf u$ cancel; $\mathbf u\cdot\mathbf u$ from its components)} \\
> T_0 = T^b + T^{w_1} + T^{w_2} &= \frac12\,8M\left(v_0^G\right)^2 + \left(\frac{ML^2}{2} + \frac{MR^2}{4}\right)\left(\dot\varphi^2 + \dot\theta^2\cos^2\varphi\right) + \frac{MR^2}{4}\sum_i\left(\dot\theta\sin\varphi + \dot\phi_i\right)^2 \quad &\text{(sum of the three partial energies, Eq. 11.31)}
> \end{aligned}$$
>
> $$\boxed{\mathbf p_0 = 8M\,\mathbf v_0^G, \quad \mathbf H_G = \frac{MR^2}{2}\left(2\dot\theta\sin\varphi + \dot\phi_1 + \dot\phi_2\right)\mathbf i_b + \left(ML^2 + \frac{MR^2}{2}\right)\left(-\dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b\right), \quad T_0 = 4M\left(v_0^G\right)^2 + \left(\frac{ML^2}{2} + \frac{MR^2}{4}\right)\left(\dot\varphi^2 + \dot\theta^2\cos^2\varphi\right) + \frac{MR^2}{4}\left[\left(\dot\theta\sin\varphi + \dot\phi_1\right)^2 + \left(\dot\theta\sin\varphi + \dot\phi_2\right)^2\right]}$$
>
> **Units:** kg m/s; kg m$^2$/s; J
> **Meaning:** the angular momentum along the rod is held only by the wheels; the transverse part is that of the whole assembly turning with the rod.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb21-exploded.svg]]

No external load acts. The exploded view cuts each wheel from the rod at its axle: the rod acts on wheel $i$ at $G_i$ with the force $\mathbf F_i$ and the torque $\mathbf Q_i$ (bearing reactions normal to the axle plus the motor torque along $\mathbf i_b$), and the wheel acts on the rod with $-\mathbf F_i$ and $-\mathbf Q_i$ (third law of Newton).

| Load | Body | Point | Expression | Kind |
| :--- | :--- | :--- | :--- | :--- |
| Axle 1 | $w_1$ | $G_1$ | $\mathbf F_1$, $\mathbf Q_1$ (its $\mathbf i_b$ component is the motor torque) | internal (pair) |
| Axle 2 | $w_2$ | $G_2$ | $\mathbf F_2$, $\mathbf Q_2$ | internal (pair) |
| Wheels on the rod | $b$ | $G_1$, $G_2$ | $-\mathbf F_1$, $-\mathbf Q_1$; $-\mathbf F_2$, $-\mathbf Q_2$ | internal (pair) |
| Gravity and other external loads | all | - | negligible (deep space) | - |

> [!derivation] Equations of each body
> **Law:** Newton's second law for each centre of mass; moment equation about each centre of mass
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.9; Notes.pdf, Eq. 13.10
>
> Each moment equation is taken about the centre of mass of its own body, so the pole term of Eq. 12.13 is a velocity crossed with itself, zero. The axle force on a wheel acts at its centre and has no moment about it.
>
> $$\begin{aligned}
> M\,\mathbf a_0^{G_i} &= \mathbf F_i, \qquad \frac{d\mathbf H_{G_i}^{w_i}}{dt}\bigg|_0 = \mathbf Q_i \quad (i = 1, 2) \quad &\text{(wheel $i$)} \\
> 6M\,\mathbf a_0^{G} &= -\mathbf F_1 - \mathbf F_2 \quad &\text{(rod, force)} \\
> \frac{d\mathbf H_{G}^{b}}{dt}\bigg|_0 &= \frac L2\,\mathbf i_b\times\left(-\mathbf F_1\right) - \frac L2\,\mathbf i_b\times\left(-\mathbf F_2\right) - \mathbf Q_1 - \mathbf Q_2 \quad &\text{(rod, moment about $G$; arms of $G_1$ and $G_2$)}
> \end{aligned}$$
>
> $$\boxed{M\mathbf a_0^{G_i} = \mathbf F_i, \quad \dot{\mathbf H}_{G_i}^{w_i} = \mathbf Q_i, \quad 6M\mathbf a_0^G = -\mathbf F_1 - \mathbf F_2, \quad \dot{\mathbf H}_G^b = -\frac L2\,\mathbf i_b\times\left(\mathbf F_1 - \mathbf F_2\right) - \mathbf Q_1 - \mathbf Q_2}$$
>
> **Units:** N; N m
> **Meaning:** eighteen scalar equations of the three bodies; their combinations below contain no axle load, and the axle loads of part (g) follow from the equations of the wheels.

> [!derivation] Combination: the centre of mass stays at rest and the total angular momentum is constant
> **Law:** sum of the equations of the parts; derivative of the moment of momentum; Barrow's rule
> **Source:** Notes.pdf, Eq. 13.12; Notes.pdf, Sec. 13.4; Notes.pdf, Eq. 15.6; Notes.pdf, Eq. 15.7
>
> From part (b), the mean of the velocities of $G_1$ and $G_2$ is the velocity of $G$, and so is the mean of their accelerations (time derivative).
>
> $$\begin{aligned}
> 6M\,\mathbf a_0^G + M\,\mathbf a_0^{G_1} + M\,\mathbf a_0^{G_2} &= \mathbf 0 \;\Rightarrow\; 8M\,\mathbf a_0^G = \mathbf 0 \quad &\text{(sum of the force equations; the pairs cancel)} \\
> \left[\mathbf v_0^G\right]_0^t &= \mathbf 0 \;\Rightarrow\; \mathbf v_0^G = \mathbf 0, \qquad \left[\mathbf r_0^G\right]_0^t = \mathbf 0 \;\Rightarrow\; \mathbf r_0^G = \mathbf 0 \quad &\text{(integrate twice; Barrow's rule; initial values zero)} \\
> \frac{d}{dt}\left(\mathbf r_G^{G_i}\times M\,\mathbf v_0^{G_i}\right) &= \mathbf v_0^{G_i}\times M\,\mathbf v_0^{G_i} + \mathbf r_G^{G_i}\times M\,\mathbf a_0^{G_i} = \mathbf r_G^{G_i}\times\mathbf F_i \quad &\text{(product rule; $G$ at rest, so the rate of the arm is the velocity of $G_i$)} \\
> \frac{d\mathbf H_G}{dt}\bigg|_0 &= \dot{\mathbf H}_G^b + \sum_i\left(\mathbf Q_i + \mathbf r_G^{G_i}\times\mathbf F_i\right) = -\frac L2\,\mathbf i_b\times\left(\mathbf F_1 - \mathbf F_2\right) - \mathbf Q_1 - \mathbf Q_2 + \mathbf Q_1 + \mathbf Q_2 + \frac L2\,\mathbf i_b\times\left(\mathbf F_1 - \mathbf F_2\right) = \mathbf 0 \quad &\text{(sum of the moment equations)} \\
> \left[\mathbf H_G\right]_0^t &= \mathbf 0 \;\Rightarrow\; \mathbf H_G(t) = \mathbf H_G(0) \quad &\text{(integrate; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G(t) = \mathbf 0, \qquad \mathbf v_0^G(t) = \mathbf 0, \qquad \mathbf H_G(t) = \mathbf H_G(0)}$$
>
> **Units:** m; m/s; kg m$^2$/s
> **Meaning:** the axle loads are internal, so the total angular momentum about the fixed centre of mass is a constant vector of $S_0$. What this allows the motors to do is worked out in part (f): with the wheels on the axis of a rod that has no axial inertia, they cannot change the direction of the rod.

> [!derivation] Initial values: the conserved angular momentum and the initial kinetic energy
> **Law:** the expressions of the previous section at the initial instant; change of basis
> **Source:** Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 13.12
>
> At the initial instant the sine and cosine of $\varphi$ are $1/\sqrt2$, $\theta$ is zero, the rates are those found above and each wheel rate is $\Omega/2$; the products of the rate of $\theta$ with the sine and with the cosine of $\varphi$ are both $\Omega/2$.
>
> $$\begin{aligned}
> \mathbf H_G(0) &= \frac{MR^2}{2}\left(\Omega + \Omega\right)\mathbf i_b + \left(ML^2 + \frac{MR^2}{2}\right)\left(\frac{\Omega}{\sqrt2}\,\mathbf j_b + \frac{\Omega}{2}\,\mathbf k_b\right) \quad &\text{(previous section at $t$ zero)} \\
> \mathbf i_b(0) &= \frac{\mathbf i_0 + \mathbf k_0}{\sqrt2}, \qquad \mathbf j_b(0) = \mathbf j_0, \qquad \mathbf k_b(0) = \frac{-\mathbf i_0 + \mathbf k_0}{\sqrt2} \quad &\text{(columns of $[{}_0R_b]$ at $\theta$ zero, $\varphi$ equal to $\pi/4$)} \\
> \mathbf H_G(0) &= \frac{M\Omega}{2\sqrt2}\left[\left(2R^2 - L^2 - \frac{R^2}{2}\right)\mathbf i_0 + \left(2L^2 + R^2\right)\mathbf j_0 + \left(2R^2 + L^2 + \frac{R^2}{2}\right)\mathbf k_0\right] \quad &\text{(substitute; collect)} \\
> T_0(0) &= \left(\frac{ML^2}{2} + \frac{MR^2}{4}\right)\left(\frac{\Omega^2}{2} + \frac{\Omega^2}{4}\right) + \frac{MR^2}{4}\left(\Omega^2 + \Omega^2\right) = \frac{3ML^2\Omega^2}{8} + \frac{11MR^2\Omega^2}{16} \quad &\text{(kinetic energy at $t$ zero; $G$ at rest)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_G = \frac{\sqrt2\,M\Omega}{8}\left[\left(3R^2 - 2L^2\right)\mathbf i_0 + 2\left(2L^2 + R^2\right)\mathbf j_0 + \left(2L^2 + 5R^2\right)\mathbf k_0\right] \ \text{(constant)}, \qquad T_0(0) = \frac{M\Omega^2\left(6L^2 + 11R^2\right)}{16}}$$
>
> **Units:** $[\mathrm M][\mathrm{T^{-1}}][\mathrm{L^2}]$; $[\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the angular momentum keeps this value for all time (combination box); the kinetic energy is only its initial value, since the motors can do work (part (f)). The boxed form of the angular momentum takes a factor one half out of each bracket of the previous line, and its components are called $h_x$, $h_y$, $h_z$ below.

> [!derivation] Part (f): what the constant angular momentum imposes on the rod
> **Law:** conservation of the total angular momentum; derivative of a scalar product (product rule); scalar triple product with a repeated vector
> **Source:** Notes.pdf, Eq. 15.6; Notes.pdf, Eq. 15.7; Notes.pdf, Eq. 9.4
>
> Write $J$ for the transverse moment of the assembly, $ML^2$ plus $MR^2/2$, $\mathbf h$ for the constant value of $\mathbf H_G$ and $A$ for its component along the rod. The rate of $\mathbf i_b$ is the bracket of part (b).
>
> $$\begin{aligned}
> \mathbf h &= A\,\mathbf i_b + J\left(-\dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b\right), \qquad A = \frac{MR^2}{2}\left(2\dot\theta\sin\varphi + \dot\phi_1 + \dot\phi_2\right) \quad &\text{(part (d))} \\
> \mathbf h\times\mathbf i_b &= \begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_b \cr A & -J\dot\varphi & J\dot\theta\cos\varphi \cr 1 & 0 & 0 \end{vmatrix} = J\left(\dot\theta\cos\varphi\,\mathbf j_b + \dot\varphi\,\mathbf k_b\right) = J\,\dot{\mathbf i}_b \quad &\text{(expand along the first row; part (b))} \\
> \dot{\mathbf i}_b &= \frac{\mathbf h}{J}\times\mathbf i_b \quad &\text{(divide by $J$)} \\
> \frac{d}{dt}\left(\mathbf h\cdot\mathbf i_b\right) &= \dot{\mathbf h}\cdot\mathbf i_b + \mathbf h\cdot\dot{\mathbf i}_b = 0 + \frac1J\,\mathbf h\cdot\left(\mathbf h\times\mathbf i_b\right) = 0 \quad &\text{(product rule; no external moment; triple product with $\mathbf h$ twice)} \\
> A(t) &= A(0) = \frac{MR^2}{2}\left(\Omega + \Omega\right) = MR^2\,\Omega \;\Rightarrow\; 2\dot\theta\sin\varphi + \dot\phi_1 + \dot\phi_2 = 2\Omega \quad &\text{(initial values; divide by $MR^2/2$)} \\
> \left|\mathbf h\right|^2 &= A^2 + J^2\left(\dot\varphi^2 + \dot\theta^2\cos^2\varphi\right) = M^2R^4\Omega^2 + \frac34\,J^2\Omega^2 = \frac{M^2\Omega^2\left(12L^4 + 12L^2R^2 + 19R^4\right)}{16} \quad &\text{(orthonormal components at $t$ zero; value of $J$)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf i}_b = \frac{\mathbf H_G}{J}\times\mathbf i_b, \qquad 2\dot\theta\sin\varphi + \dot\phi_1 + \dot\phi_2 = 2\Omega, \qquad J = ML^2 + \frac{MR^2}{2}, \qquad \left|\mathbf H_G\right| = \frac{M\Omega}{4}\sqrt{12L^4 + 12L^2R^2 + 19R^4}}$$
>
> **Units:** $[\mathrm{T^{-1}}]$; $[\mathrm{M\,L^2\,T^{-1}}]$
> **Meaning:** the component of the angular momentum along the moving rod is constant for two reasons: the angular momentum itself does not change (no external moment) and the rate of $\mathbf i_b$ is normal to it. The direction of the rod turns about the fixed direction of $\mathbf H_G$ at the constant rate $|\mathbf H_G|/J$, keeping a constant angle to it, and the wheel rates do not appear in that equation: a rod with no inertia about its own axis, carrying the wheels on that axis, cannot be steered by them. The motors only exchange axial spin between the two wheels; the sum in the boxed relation is fixed and only the difference of the wheel rates is free.

> [!derivation] Part (g): axle force on each wheel
> **Law:** Newton's second law for the centre of each wheel; second derivative of the unit vector of the rod (product rule, Poisson's formula)
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 13.9
>
> With $G$ at rest, the acceleration of $G_1$ is $L/2$ times the second rate of $\mathbf i_b$, and that of $G_2$ is its opposite. The rates of $\mathbf j_b$ and $\mathbf k_b$ come from Poisson's formula with $\boldsymbol\omega_{b0}$ of part (a); $s$ and $c$ stand for the sine and cosine of $\varphi$.
>
> $$\begin{aligned}
> \dot{\mathbf j}_b &= \boldsymbol\omega_{b0}\times\mathbf j_b = \begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_b \cr \dot\theta s & -\dot\varphi & \dot\theta c \cr 0 & 1 & 0 \end{vmatrix} = -\dot\theta c\,\mathbf i_b + \dot\theta s\,\mathbf k_b \quad &\text{(Poisson; expand along the first row)} \\
> \dot{\mathbf k}_b &= \boldsymbol\omega_{b0}\times\mathbf k_b = \begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_b \cr \dot\theta s & -\dot\varphi & \dot\theta c \cr 0 & 0 & 1 \end{vmatrix} = -\dot\varphi\,\mathbf i_b - \dot\theta s\,\mathbf j_b \quad &\text{(Poisson; expand along the first row)} \\
> \ddot{\mathbf i}_b &= \frac{d}{dt}\left(\dot\theta c\,\mathbf j_b + \dot\varphi\,\mathbf k_b\right) = \left(\ddot\theta c - \dot\theta\dot\varphi s\right)\mathbf j_b + \dot\theta c\,\dot{\mathbf j}_b + \ddot\varphi\,\mathbf k_b + \dot\varphi\,\dot{\mathbf k}_b \quad &\text{(product rule; chain rule on the cosine)} \\
> &= -\left(\dot\varphi^2 + \dot\theta^2 c^2\right)\mathbf i_b + \left(\ddot\theta c - 2\dot\theta\dot\varphi s\right)\mathbf j_b + \left(\ddot\varphi + \dot\theta^2 s c\right)\mathbf k_b \quad &\text{(substitute the two rates; collect)} \\
> \mathbf F_1 &= M\,\mathbf a_0^{G_1} = M\,\frac L2\,\ddot{\mathbf i}_b, \qquad \mathbf F_2 = M\,\mathbf a_0^{G_2} = -M\,\frac L2\,\ddot{\mathbf i}_b \quad &\text{(Eq. 12.8 for each wheel)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_1 = -\mathbf F_2 = \frac{ML}{2}\left[-\left(\dot\varphi^2 + \dot\theta^2\cos^2\varphi\right)\mathbf i_b + \left(\ddot\theta\cos\varphi - 2\dot\theta\dot\varphi\sin\varphi\right)\mathbf j_b + \left(\ddot\varphi + \dot\theta^2\sin\varphi\cos\varphi\right)\mathbf k_b\right]}$$
>
> **Units:** $[\mathrm M][\mathrm L][\mathrm{T^{-2}}]$, N
> **Meaning:** the $\mathbf i_b$ part is the centripetal force that keeps each wheel on the sphere of radius $L/2$ about $G$, pointing from the wheel towards $G$; the other two are the tangential parts. The rod receives minus these forces, which cancel each other, in agreement with $G$ at rest; the two forces form a couple on the rod.

> [!derivation] Part (g): axle torque on each wheel
> **Law:** moment equation about the centre of each wheel; derivative in the rotating basis of the rod
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 13.9
>
> The tensor of the wheel has constant components in $\mathcal B_b$ (symmetry about $\mathbf i_b$), so the components of part (c) are differentiated and the turning of $\mathcal B_b$ is added (Eq. 3.8 with $\boldsymbol\omega_{b0}$). Write $a_i$, $b$, $c_3$ for the components of $\mathbf H_{G_i}$ of part (c): $a_i$ is $MR^2/2$ times the axial rate of the wheel, $b$ is minus $MR^2/4$ times the rate of $\varphi$, and $c_3$ is $MR^2/4$ times the rate of $\theta$ times the cosine of $\varphi$.
>
> $$\begin{aligned}
> \mathbf Q_i &= \frac{d\mathbf H_{G_i}}{dt}\bigg|_b + \boldsymbol\omega_{b0}\times\mathbf H_{G_i} \quad &\text{(Eq. 12.13 about $G_i$; Eq. 3.8)} \\
> \frac{d\mathbf H_{G_i}}{dt}\bigg|_b &= \frac{MR^2}{2}\left(\ddot\theta s + \dot\theta\dot\varphi c + \ddot\phi_i\right)\mathbf i_b - \frac{MR^2}{4}\ddot\varphi\,\mathbf j_b + \frac{MR^2}{4}\left(\ddot\theta c - \dot\theta\dot\varphi s\right)\mathbf k_b \quad &\text{(product and chain rules on each component)} \\
> \boldsymbol\omega_{b0}\times\mathbf H_{G_i} &= \begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_b \cr \dot\theta s & -\dot\varphi & \dot\theta c \cr a_i & b & c_3 \end{vmatrix} = \left(-\dot\varphi c_3 - \dot\theta c\,b\right)\mathbf i_b + \left(\dot\theta c\,a_i - \dot\theta s\,c_3\right)\mathbf j_b + \left(\dot\theta s\,b + \dot\varphi\,a_i\right)\mathbf k_b \quad &\text{(expand along the first row)} \\
> &= 0\,\mathbf i_b + \left[\frac{MR^2}{2}\dot\theta c\left(\dot\theta s + \dot\phi_i\right) - \frac{MR^2}{4}\dot\theta^2 s c\right]\mathbf j_b + \left[-\frac{MR^2}{4}\dot\theta\dot\varphi s + \frac{MR^2}{2}\dot\varphi\left(\dot\theta s + \dot\phi_i\right)\right]\mathbf k_b \quad &\text{(values of $a_i$, $b$, $c_3$)} \\
> \mathbf Q_i &= \frac{MR^2}{2}\frac{d}{dt}\left(\dot\theta s + \dot\phi_i\right)\mathbf i_b + \frac{MR^2}{4}\left(-\ddot\varphi + \dot\theta^2 s c + 2\dot\theta c\,\dot\phi_i\right)\mathbf j_b + \frac{MR^2}{4}\left(\ddot\theta c + 2\dot\varphi\,\dot\phi_i\right)\mathbf k_b \quad &\text{(sum; collect)}
> \end{aligned}$$
>
> $$\boxed{\mathbf Q_i = \frac{MR^2}{2}\frac{d}{dt}\left(\dot\theta\sin\varphi + \dot\phi_i\right)\mathbf i_b + \frac{MR^2}{4}\left(-\ddot\varphi + \dot\theta^2\sin\varphi\cos\varphi + 2\dot\theta\cos\varphi\,\dot\phi_i\right)\mathbf j_b + \frac{MR^2}{4}\left(\ddot\theta\cos\varphi + 2\dot\varphi\,\dot\phi_i\right)\mathbf k_b \quad (i = 1, 2)}$$
>
> **Units:** $[\mathrm{M\,L^2}][\mathrm{T^{-2}}]$, N m
> **Meaning:** the $\mathbf i_b$ component is the motor torque $\tau_i$; the two transverse components are the bearing torques, which turn the axis of the wheel with the rod and contain the gyroscopic terms in the product of the wheel rate and the rates of the rod. The rod receives minus these torques.

> [!derivation] Part (f): the set of ordinary differential equations and the count
> **Law:** force equation of the system; components of the precession equation; axial moment equations of the rod and of the wheels; power of the motor pair
> **Source:** Notes.pdf, Eq. 13.12; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.29; Notes.pdf, Sec. 13.4
>
> The rod has no angular momentum along $\mathbf i_b$, and the rates of $\mathbf j_b$ and $\mathbf k_b$ along $\mathbf i_b$ are minus the rate of $\theta$ times the cosine of $\varphi$ and minus the rate of $\varphi$ (previous boxes). The components of $\mathbf h$ in $\mathcal B_0$ are $h_x$, $h_y$, $h_z$ (initial-values box). The moments of the axle forces about $G$ have no $\mathbf i_b$ component, since their arms lie along $\mathbf i_b$.
>
> $$\begin{aligned}
> \ddot{\mathbf r}_0^G &= \mathbf 0, \quad \mathbf r_0^G(0) = \mathbf 0, \quad \dot{\mathbf r}_0^G(0) = \mathbf 0 \;\Rightarrow\; \mathbf r_0^G(t) = \mathbf 0 \quad &\text{(combination box)} \\
> \dot{\mathbf i}_b\cdot\mathbf j_b &= \dot\theta\cos\varphi = \frac1J\left(\mathbf h\times\mathbf i_b\right)\cdot\mathbf j_b = \frac1J\,\mathbf h\cdot\left(\mathbf i_b\times\mathbf j_b\right) = \frac{\mathbf h\cdot\mathbf k_b}{J} \quad &\text{(precession box; cyclic triple product)} \\
> \dot{\mathbf i}_b\cdot\mathbf k_b &= \dot\varphi = \frac1J\,\mathbf h\cdot\left(\mathbf i_b\times\mathbf k_b\right) = -\frac{\mathbf h\cdot\mathbf j_b}{J} \quad &\text{(same; the cross product of $\mathbf i_b$ and $\mathbf k_b$ is minus $\mathbf j_b$)} \\
> \dot\theta\cos\varphi &= \frac{-h_x\cos\theta\sin\varphi - h_y\sin\theta\sin\varphi + h_z\cos\varphi}{J}, \qquad \dot\varphi = \frac{h_x\sin\theta - h_y\cos\theta}{J} \quad &\text{($\mathbf j_b$, $\mathbf k_b$ in $\mathcal B_0$)} \\
> \frac{d\mathbf H^b_G}{dt}\cdot\mathbf i_b &= \frac{ML^2}{2}\left[-\dot\varphi\,\dot{\mathbf j}_b\cdot\mathbf i_b + \dot\theta\cos\varphi\,\dot{\mathbf k}_b\cdot\mathbf i_b\right] = \frac{ML^2}{2}\left(\dot\varphi\dot\theta\cos\varphi - \dot\theta\cos\varphi\,\dot\varphi\right) = 0 = -\tau_1 - \tau_2 \quad &\text{(rod, moment along $\mathbf i_b$)} \\
> \frac{MR^2}{2}\frac{d}{dt}\left(\dot\theta\sin\varphi + \dot\phi_1\right) &= \tau_1, \qquad \frac{MR^2}{2}\frac{d}{dt}\left(\dot\theta\sin\varphi + \dot\phi_2\right) = \tau_2 = -\tau_1 \quad &\text{(wheels along $\mathbf i_b$, torque box)} \\
> \dot W^{\text{motors}} &= \mathbf Q_1\cdot\left(\boldsymbol\omega_{10} - \boldsymbol\omega_{b0}\right) + \mathbf Q_2\cdot\left(\boldsymbol\omega_{20} - \boldsymbol\omega_{b0}\right) = \tau_1\dot\phi_1 + \tau_2\dot\phi_2 = \tau_1\left(\dot\phi_1 - \dot\phi_2\right) \quad &\text{(power of the axle pairs, Eq. 12.29; relative rates along $\mathbf i_b$)} \\
> \dot\theta(0)\cos\frac{\pi}{4} &= \frac{h_z - h_x}{\sqrt2\,J} = \frac{\sqrt2\,M\Omega\left(4L^2 + 2R^2\right)}{8\sqrt2\,J} = \frac{\Omega}{2}, \qquad \dot\varphi(0) = -\frac{h_y}{J} = -\frac{\sqrt2\,M\Omega\left(2L^2 + R^2\right)}{4J} = -\frac{\Omega}{\sqrt2} \quad &\text{(check at $t$ zero; $J$ equal to $M(2L^2 + R^2)/2$)} \\
> n_{\text{unknowns}} &= 3 + 4 + 3 + 3 + 3 + 3 = 19, \qquad n_{\text{eq}} = 6 + 6 + 6 = 18 \quad &\text{($\mathbf r_0^G$, four angles, $\mathbf F_1$, $\mathbf F_2$, $\mathbf Q_1$, $\mathbf Q_2$; three bodies)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \ddot{\mathbf r}_0^G = \mathbf 0 \ (\mathbf r_0^G = \mathbf 0), \qquad \dot\theta\cos\varphi = \frac{\mathbf H_G\cdot\mathbf k_b}{J}, \qquad \dot\varphi = -\frac{\mathbf H_G\cdot\mathbf j_b}{J}, \\ \frac{MR^2}{2}\frac{d}{dt}\left(\dot\theta\sin\varphi + \dot\phi_1\right) = \tau_1, \qquad \frac{MR^2}{2}\frac{d}{dt}\left(\dot\theta\sin\varphi + \dot\phi_2\right) = -\tau_1, \qquad \tau_1(t) \text{ free (motor law)} \end{gathered}}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ in the attitude equations; N m in the wheel equations
> **Meaning:** nineteen unknowns and eighteen equations: the problem is underdetermined by one, the law of one motor, which must be given (for example the torque or the difference of the wheel rates). The attitude equations are first-order and closed in $\theta$ and $\varphi$; the wheel equations, given the motor law, fix the two wheel rates, whose sum with twice the axial rate of the rod stays equal to twice $\Omega$. At the initial instant the attitude equations return the rates found from the data (row before the count). The kinetic energy changes only through the motor power, the motor torque times the difference of the wheel rates.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Angular velocities, in $\mathcal B_b$ | $\boldsymbol\omega_{b0} = \dot\theta\sin\varphi\,\mathbf i_b - \dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b$; $\boldsymbol\omega_{10} = \boldsymbol\omega_{b0} + \dot\phi_1\,\mathbf i_b$; $\boldsymbol\omega_{20} = \boldsymbol\omega_{b0} + \dot\phi_2\,\mathbf i_b$ |
| (b) Velocities of $G_1$, $G_2$ | $\mathbf v^{G_{1,2}} = \mathbf v^G \pm \tfrac L2(\dot\theta\cos\varphi\,\mathbf j_b + \dot\varphi\,\mathbf k_b)$, with $\mathbf j_b = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0$, $\mathbf k_b = -\cos\theta\sin\varphi\,\mathbf i_0 - \sin\theta\sin\varphi\,\mathbf j_0 + \cos\varphi\,\mathbf k_0$ (and $\mathbf v^G = \mathbf 0$ for the given data) |
| (c) Angular momentum of each wheel about its centre | $\mathbf H_{G_i} = \tfrac{MR^2}{2}(\dot\theta\sin\varphi + \dot\phi_i)\,\mathbf i_b - \tfrac{MR^2}{4}\dot\varphi\,\mathbf j_b + \tfrac{MR^2}{4}\dot\theta\cos\varphi\,\mathbf k_b$ |
| (d) Angular momentum of the system about $G$ | $\mathbf H_G = \tfrac{MR^2}{2}(2\dot\theta\sin\varphi + \dot\phi_1 + \dot\phi_2)\,\mathbf i_b + (ML^2 + \tfrac{MR^2}{2})(-\dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b)$, constant |
| (e) Kinetic energy | $T = 4M(v^G)^2 + (\tfrac{ML^2}{2} + \tfrac{MR^2}{4})(\dot\varphi^2 + \dot\theta^2\cos^2\varphi) + \tfrac{MR^2}{4}[(\dot\theta\sin\varphi + \dot\phi_1)^2 + (\dot\theta\sin\varphi + \dot\phi_2)^2]$; $T(0) = M\Omega^2(6L^2 + 11R^2)/16$ |
| (f) Equations of motion | $\ddot{\mathbf r}^G = \mathbf 0$ ($\mathbf r^G = \mathbf 0$); $\dot\theta\cos\varphi = \mathbf H_G\cdot\mathbf k_b/J$, $\dot\varphi = -\mathbf H_G\cdot\mathbf j_b/J$ with $J = ML^2 + MR^2/2$ (the rod precesses about $\mathbf H_G$ at the rate $\lvert\mathbf H_G\rvert/J$); $\tfrac{MR^2}{2}\tfrac{d}{dt}(\dot\theta\sin\varphi + \dot\phi_{1,2}) = \pm\tau_1$; $2\dot\theta\sin\varphi + \dot\phi_1 + \dot\phi_2 = 2\Omega$; 19 unknowns, 18 equations: one motor law free |
| (g) Axle loads on the wheels | $\mathbf F_1 = -\mathbf F_2 = \tfrac{ML}{2}[-(\dot\varphi^2 + \dot\theta^2\cos^2\varphi)\,\mathbf i_b + (\ddot\theta\cos\varphi - 2\dot\theta\dot\varphi\sin\varphi)\,\mathbf j_b + (\ddot\varphi + \dot\theta^2\sin\varphi\cos\varphi)\,\mathbf k_b]$; $\mathbf Q_i = \tfrac{MR^2}{2}\tfrac{d}{dt}(\dot\theta\sin\varphi + \dot\phi_i)\,\mathbf i_b + \tfrac{MR^2}{4}(-\ddot\varphi + \dot\theta^2\sin\varphi\cos\varphi + 2\dot\theta\cos\varphi\,\dot\phi_i)\,\mathbf j_b + \tfrac{MR^2}{4}(\ddot\theta\cos\varphi + 2\dot\varphi\dot\phi_i)\,\mathbf k_b$; on the rod, the opposites |
| Initial rates (from the data) | $\dot\theta(0) = \Omega/\sqrt2$, $\dot\varphi(0) = -\Omega/\sqrt2$ |
| Value of the conserved angular momentum | $\mathbf H_G = \tfrac{\sqrt2 M\Omega}{8}[(3R^2 - 2L^2)\,\mathbf i_0 + 2(2L^2 + R^2)\,\mathbf j_0 + (2L^2 + 5R^2)\,\mathbf k_0]$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with a second route and limiting cases.

> [!derivation] Check: total angular momentum with the wheels locked
> **Law:** angular momentum of one rigid body about its centre of mass, with the tensor of the assembly
> **Source:** Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 10.48
>
> With the wheel rates zero the assembly is one rigid body turning with the spacecraft; its tensor at $G$ is the rod tensor plus the two wheel tensors plus their Steiner terms (Center of Mass and Inertia Tensor).
>
> $$\begin{aligned}
> \bar{\bar I}{}^S_G &= \mathrm{diag}\left(MR^2,\ \frac{ML^2}{2} + \frac{ML^2}{2} + \frac{MR^2}{2},\ ML^2 + \frac{MR^2}{2}\right) \quad &\text{(sum of the boxed tensors)} \\
> \bar{\bar I}{}^S_G\cdot\boldsymbol\omega_{b0} &= MR^2\dot\theta\sin\varphi\,\mathbf i_b + \left(ML^2 + \frac{MR^2}{2}\right)\left(-\dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b\right) \quad &\text{(matrix product)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_G\big|_{\text{locked}} = MR^2\dot\theta\sin\varphi\,\mathbf i_b + \left(ML^2 + \frac{MR^2}{2}\right)\left(-\dot\varphi\,\mathbf j_b + \dot\theta\cos\varphi\,\mathbf k_b\right)}$$
>
> **Units:** kg m$^2$/s
> **Meaning:** the same as the total of the momentum section with the wheel rates set to zero: the change of pole and the Steiner route agree.

**Limiting cases and consistency:**

* **Rod at rest in attitude.** With the rates of $\theta$ and $\varphi$ zero, the wheel centres move with $G$ and each wheel's angular momentum is only its axial spin term, along the rod.
* **Point wheels.** With $R$ tending to zero the wheels hold no angular momentum about their centres and only their positions count: the transverse moment of the assembly tends to $ML^2$.
* **Horizontal rod.** With $\varphi$ zero the rod is horizontal, $\mathbf k_b$ is vertical and the azimuth rate appears only in the $\mathbf k_b$ component, as a rotation about the vertical should.
* **Orthonormality.** The matrix $[{}_0R_b]$ is the product of two rotations, each checked above, so its determinant is one and its transpose is its inverse.
* **Dimensions.** Every angular velocity component is a rate; every velocity term is a length times a rate; every angular momentum term is a mass times a squared length times a rate.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Spacecraft with two reaction wheels at the initial instant (RB-21)", "intro": "Sample values: M = 1 kg, L = 1 m, R = 0.25 m, Ω = 1 rad/s (the statement leaves them symbolic). The default is the initial state of the statement: θ = 0, φ = 45°, with the rates found from the initial angular velocity, θ̇ = Ω/√2 and φ̇ = −Ω/√2, so at the default angles the drawn ω is Ω/√2 (i_b/√2 + j_b + k_b/√2). The archetype uses 3-2-1 angles: the yaw is the azimuth θ, the pitch is minus the elevation φ (the rotation is about −j′) and the roll is zero, because the thin rod does not spin about its axis. G is at the origin and the bar is the rod, from wheel 2 to wheel 1 along i_b; Q is the centre G1 of wheel 1. The wheels are not drawn; their spin rates are the data φ̇1 = φ̇2 = Ω/2. The orange arrow is the conserved angular momentum H_G.", "params": {"sequence": "321", "shape": "rod", "L": 1.0, "psidot": 0.70710678, "thetadot": 0.70710678, "phidot": 0, "px": 0.5, "py": 0, "pz": 0, "extent": 1.0, "M": 1.0, "R": 0.25, "Om": 1.0, "p1": 0.5, "p2": 0.5}, "defaults": {"psi": 0, "theta": -45, "phi": 0}, "sliders": {"psi": {"label": "Azimuth θ (as yaw ψ)"}, "theta": {"label": "Minus the elevation, −φ (as pitch θ)"}, "phi": {"label": "Roll, zero for the rod"}}, "readouts": [{"label": "Elevation φ of the statement", "expr": "deg(-theta)", "unit": "deg", "digits": 1}, {"label": "(a) ω_b0 · i_b = θ̇ sin φ", "expr": "psidot*sin(-theta)", "unit": "rad/s", "digits": 4}, {"label": "(a) ω_b0 · j_b = −φ̇", "expr": "thetadot", "unit": "rad/s", "digits": 4}, {"label": "(a) ω_b0 · k_b = θ̇ cos φ", "expr": "psidot*cos(-theta)", "unit": "rad/s", "digits": 4}, {"label": "(b) |v_G1 − v_G| = (L/2) √(φ̇² + θ̇² cos²φ)", "expr": "L/2*sqrt(thetadot^2 + psidot^2*cos(-theta)^2)", "unit": "m/s", "digits": 4}, {"label": "(c) H_G1 · i_b = (MR²/2)(θ̇ sin φ + φ̇1)", "expr": "M*R^2/2*(psidot*sin(-theta) + p1)", "unit": "kg m²/s", "digits": 5}, {"label": "(d) H_G · i_b = (MR²/2)(2 θ̇ sin φ + φ̇1 + φ̇2)", "expr": "M*R^2/2*(2*psidot*sin(-theta) + p1 + p2)", "unit": "kg m²/s", "digits": 5}, {"label": "(d) H_G · j_b = −(ML² + MR²/2) φ̇", "expr": "(M*L^2 + M*R^2/2)*thetadot", "unit": "kg m²/s", "digits": 4}, {"label": "(d) H_G · k_b = (ML² + MR²/2) θ̇ cos φ", "expr": "(M*L^2 + M*R^2/2)*psidot*cos(-theta)", "unit": "kg m²/s", "digits": 4}, {"label": "(e) T(0) = M Ω² (6L² + 11R²) / 16", "expr": "M*Om^2*(6*L^2 + 11*R^2)/16", "unit": "J", "digits": 4}, {"label": "(e) T from the rates", "expr": "(M*L^2/2 + M*R^2/4)*(thetadot^2 + psidot^2*cos(-theta)^2) + M*R^2/4*((psidot*sin(-theta) + p1)^2 + (psidot*sin(-theta) + p2)^2)", "unit": "J", "digits": 4}, {"label": "(f) 2 θ̇ sin φ + φ̇1 + φ̇2 = 2Ω", "expr": "2*psidot*sin(-theta) + p1 + p2", "unit": "rad/s", "digits": 4}, {"label": "H_G · i0 = (√2 M Ω/8)(3R² − 2L²)", "expr": "sqrt(2)*M*Om/8*(3*R^2 - 2*L^2)", "unit": "kg m²/s", "digits": 4}, {"label": "H_G · j0 = (√2 M Ω/8) 2(2L² + R²)", "expr": "sqrt(2)*M*Om/8*2*(2*L^2 + R^2)", "unit": "kg m²/s", "digits": 4}, {"label": "H_G · k0 = (√2 M Ω/8)(2L² + 5R²)", "expr": "sqrt(2)*M*Om/8*(2*L^2 + 5*R^2)", "unit": "kg m²/s", "digits": 4}, {"label": "Precession rate of the rod about H_G, |H_G| / (ML² + MR²/2)", "expr": "sqrt((3*R^2 - 2*L^2)^2 + 4*(2*L^2 + R^2)^2 + (2*L^2 + 5*R^2)^2)*sqrt(2)*M*Om/8/(M*L^2 + M*R^2/2)", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "H_G", "at": ["0", "0", "0"], "comp": ["sqrt(2)*M*Om/8*(3*R^2 - 2*L^2)", "sqrt(2)*M*Om/8*2*(2*L^2 + R^2)", "sqrt(2)*M*Om/8*(2*L^2 + 5*R^2)"], "scale": 1, "cls": "m3-acc"}]}

---

---

