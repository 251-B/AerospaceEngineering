---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-39
title: "Problem RB-39: Yo-yo"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-39: Yo-yo"
heading_solution: "Problem RB-39: Yo-yo"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-39: Yo-yo

## Statement

The rigid body yo-yo in the figure consists of two heavy, homogeneous disks of radius $R$ and an inner cylinder of radius $a$, about which an ideally thin, infinitely long, massless, inextensible string winds up and down. The mass of the yo-yo is $m$, and its moment of inertia about its spin axis is $mR^2/2$. We denote the yo-yo with symbol $b$, and its center point as $C$. The other end of the string is attached to a fixed point on the ceiling, and we know that the string remains taut at all times. We introduce the generalized coordinates $\xi$, $\theta$ to determine the configuration of the system.

![[attachments/EM/T8-RB39-figure.png]]
*Figure: Yo-yo with the outer disks of radius $R$, the inner cylinder of radius $a$, the string attached to the ceiling at $O$, the generalized coordinates $\xi$ and $\theta$, the centre $C$, the gravity $\mathbf{g}$ and the axes $\mathbf{i}$, $\mathbf{j}$ Source: Problems.pdf, p. 68.*

* **(a)** Determine the position, velocity, and acceleration of the center point $C$ of the yo-yo, and its angular velocity and angular acceleration, as a function of the generalized coordinates and their time derivatives.
* **(b)** Identify all the forces/torques acting on the yo-yo $b$ and reduce them to a single resultant force and a single resultant torque at $C$.
* **(c)** Write down a system of (differential) equations that allows solving for the time evolution of all unknowns in the problem.
* **(d)** Find a first integral of motion (i.e., an equation that do not depend on second derivatives). Justify your procedure.

In the following, assume tat [sic] the yo-yo is further constrained to stay with $\theta = 0$:

* **(e)** If the yo-yo is initially at rest, determine the initial value of $\ddot{\xi}_0$. Sketch the graph of $\ddot{\xi}_0$ as a function of the ratio $R/a \in [1, \infty[$.
* **(f)** If initially $\xi_0 = 2R$, find the minimum value of $\Omega_0$, the magnitude of the initial angular velocity of the yo-yo, for it to be able to reach the origin (i.e., for $\xi$ to become equal to $0$ at a later instant of time). Assuming $a \ll R$, sketch the graph of $\Omega$ as a function of $R$.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** the yo-yo $b$ (two homogeneous disks of radius $R$ joined by an inner cylinder of radius $a$), of mass $m$ and centre $C$, hangs from the fixed point $O$ of the ceiling by a thin, massless, inextensible string that is wound on the inner cylinder and stays taut. The string, the centre $C$ and gravity lie in one vertical plane (the mid-plane of the yo-yo), so the motion is planar.
* **Fixed frame:** $S_0\{O; \mathbf i_0, \mathbf j_0, \mathbf k_0\}$, with $\mathbf i_0$ horizontal to the right, $\mathbf j_0$ up and $\mathbf k_0$ out of the paper (⊙). The ceiling is at rest, so the frame is inertial. Gravity is $g$ along minus $\mathbf j_0$.
* **Basis of the string:** $\mathcal B_1$, the basis $\{\mathbf i_1, \mathbf j_1, \mathbf k_0\}$ turned by $\theta$ about $\mathbf k_0$; minus $\mathbf j_1$ points along the straight part of the string, from $O$ towards the yo-yo, and $\mathbf i_1$ is normal to the string. Read from the figure: $\theta$ is measured from the downward vertical to the string, counterclockwise (the string leans to the right of $O$). The opposite reading (clockwise) would replace $\theta$ by its opposite in every formula below; the method is the same.
* **Generalized coordinates:** $\xi$, the length of the straight part of the string, from $O$ to the point $T$ where it leaves the inner cylinder, and $\theta$. Read from the figure: the string leaves the inner cylinder on its right-hand side, so the radius $CT$ points along $\mathbf i_1$ and $C$ lies at the distance $a$ on the left of the string.
* **Body angle:** $\varphi$, the angle from $\mathbf i_0$ to a line fixed in the yo-yo, counterclockwise. It is not a free coordinate: the string unwinds without slipping on the inner cylinder, and that relation is integrated below.
* **Degrees of freedom:** a plane body has three coordinates ($\xi$, $\theta$, $\varphi$ describe them: the first two fix $C$, the third the orientation). The taut, inextensible string wound without slip gives one relation among their rates, which integrates into a relation among the coordinates themselves: **two degrees of freedom**, $\xi$ and $\theta$, as the statement says.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the yo-yo | $m$ | kg |
| Radius of the outer disks | $R$ | m |
| Radius of the inner cylinder (string) | $a$ | m |
| Moment of inertia about the spin axis (statement) | $mR^2/2$ | kg m$^2$ |
| Length of the straight part of the string | $\xi$ | m |
| Angle of the string from the downward vertical | $\theta$ | rad |
| Tension of the string (unknown) | $F \ge 0$ | N |
| Gravity | $g$, along $-\mathbf j_0$ | m/s$^2$ |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb39-rot-theta.svg]]

> [!derivation] Basis of the string: rotation by theta about k0
> **Law:** simple rotation about the third axis; right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> View of the plane of the figure with $\mathbf k_0$ out of the paper (⊙): a positive $\theta$ turns counterclockwise. $\mathbf i_1$ is $\mathbf i_0$ turned by $\theta$: its triangle has the hypotenuse 1, the adjacent leg along $\mathbf i_0$ (cosine of $\theta$) and the opposite leg along $\mathbf j_0$ (sine). $\mathbf j_1$ is $\mathbf j_0$ turned by $\theta$: adjacent leg along $\mathbf j_0$ (cosine), opposite leg along minus $\mathbf i_0$ (sine): the counterclockwise turn carries the tip of $\mathbf j_0$ to the left, which is the minus sign. The unit vector along the string, minus $\mathbf j_1$, then has the components sine of $\theta$ to the right and cosine of $\theta$ downwards, as in the figure.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_0$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf j_0 &= \sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1 \quad &\text{(second row: the inverse is the transpose)} \\
> \dot{\mathbf i}_1 &= \dot\theta\,\mathbf k_0\times\mathbf i_1 = \dot\theta\,\mathbf j_1, \qquad \dot{\mathbf j}_1 = \dot\theta\,\mathbf k_0\times\mathbf j_1 = -\dot\theta\,\mathbf i_1 \quad &\text{(Poisson, with $\boldsymbol\omega_{10} = \dot\theta\,\mathbf k_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0, \qquad \boldsymbol\omega_{10} = \dot\theta\,\mathbf k_0}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** with $\theta$ zero the string hangs vertically and $\mathcal B_1$ coincides with $\mathcal B_0$.

![[attachments/EM-SOL/rb39-position.svg]]

> [!derivation] Part (a): position, velocity and acceleration of C
> **Law:** position as a sum of segments; derivative of a vector written in a moving basis; Poisson's formula; product rule
> **Source:** Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 2.6; [Lecture 7, Slide 6]
>
> The straight string runs from $O$ to $T$ along minus $\mathbf j_1$ with length $\xi$; the radius from $T$ to $C$ is normal to the string (the string is tangent to the inner cylinder at $T$) and points along minus $\mathbf i_1$. The triangle $OTC$ has its right angle at $T$, legs $\xi$ and $a$, and hypotenuse $OC$.
>
> $$\begin{aligned}
> \mathbf r_0^C &= \overrightarrow{OT} + \overrightarrow{TC} = -\xi\,\mathbf j_1 - a\,\mathbf i_1 \quad &\text{(sum of segments)} \\
> &= \left(\xi\sin\theta - a\cos\theta\right)\mathbf i_0 + \left(-\xi\cos\theta - a\sin\theta\right)\mathbf j_0 \quad &\text{(substitute $\mathbf i_1$, $\mathbf j_1$ from the previous box)} \\
> \mathbf v_0^C &= -\dot\xi\,\mathbf j_1 - \xi\,\dot{\mathbf j}_1 - a\,\dot{\mathbf i}_1 = -\dot\xi\,\mathbf j_1 + \xi\dot\theta\,\mathbf i_1 - a\dot\theta\,\mathbf j_1 \quad &\text{(product rule; Poisson; $a$ constant)} \\
> &= \xi\dot\theta\,\mathbf i_1 - \left(\dot\xi + a\dot\theta\right)\mathbf j_1 \quad &\text{(collect)} \\
> \mathbf a_0^C &= \left(\dot\xi\dot\theta + \xi\ddot\theta\right)\mathbf i_1 + \xi\dot\theta\,\dot{\mathbf i}_1 - \left(\ddot\xi + a\ddot\theta\right)\mathbf j_1 - \left(\dot\xi + a\dot\theta\right)\dot{\mathbf j}_1 \quad &\text{(product rule on each term)} \\
> &= \left(\dot\xi\dot\theta + \xi\ddot\theta\right)\mathbf i_1 + \xi\dot\theta^2\,\mathbf j_1 - \left(\ddot\xi + a\ddot\theta\right)\mathbf j_1 + \left(\dot\xi + a\dot\theta\right)\dot\theta\,\mathbf i_1 \quad &\text{(Poisson)} \\
> &= \left(\xi\ddot\theta + 2\dot\xi\dot\theta + a\dot\theta^2\right)\mathbf i_1 + \left(\xi\dot\theta^2 - \ddot\xi - a\ddot\theta\right)\mathbf j_1 \quad &\text{(collect)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^C = -a\,\mathbf i_1 - \xi\,\mathbf j_1, \quad \mathbf v_0^C = \xi\dot\theta\,\mathbf i_1 - \left(\dot\xi + a\dot\theta\right)\mathbf j_1, \quad \mathbf a_0^C = \left(\xi\ddot\theta + 2\dot\xi\dot\theta + a\dot\theta^2\right)\mathbf i_1 + \left(\xi\dot\theta^2 - \ddot\xi - a\ddot\theta\right)\mathbf j_1}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm L][\mathrm{T^{-1}}]$; $[\mathrm L][\mathrm{T^{-2}}]$ in every term
> **Meaning:** along the string ($\mathbf j_1$) the term in the square of the rate of $\theta$ is the centripetal part (towards $O$) and the second rate of $\xi$ the unwinding; normal to it, the term in twice the product of the rates is the Coriolis-type term of a length that changes while it turns.

> [!derivation] Part (a): string without slip on the inner cylinder; angular velocity and acceleration
> **Law:** velocity field of the rigid body; rolling without slip (equal velocities of the two points in contact); integration with Barrow's rule
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.2; Notes.pdf, Sec. 13.2
>
> The string point that touches the cylinder at $T$ is at the fixed arc length $\xi$ from $O$ along a straight string that turns about $O$ with $\boldsymbol\omega_{10}$; since the string is inextensible and fixed at $O$, that material point does not slide along the string, so its position is $\xi$ times minus $\mathbf j_1$ with $\xi$ frozen. The yo-yo point at $T$ is $C$ plus $a\,\mathbf i_1$. With no slip both velocities are equal. The angular velocity of $b$ is the rate of $\varphi$ times $\mathbf k_0$.
>
> $$\begin{aligned}
> \mathbf v_0^{T(\text{string})} &= -\xi\,\dot{\mathbf j}_1 = \xi\dot\theta\,\mathbf i_1 \quad &\text{(arc length of the material point frozen; Poisson)} \\
> \mathbf v_0^{T(b)} &= \mathbf v_0^C + \dot\varphi\,\mathbf k_0\times a\,\mathbf i_1 = \xi\dot\theta\,\mathbf i_1 - \left(\dot\xi + a\dot\theta\right)\mathbf j_1 + a\dot\varphi\,\mathbf j_1 \quad &\text{(velocity field from $C$, Eq. 9.3; $\mathbf k_0\times\mathbf i_1 = \mathbf j_1$)} \\
> \mathbf v_0^{T(b)} - \mathbf v_0^{T(\text{string})} &= \left(a\dot\varphi - \dot\xi - a\dot\theta\right)\mathbf j_1 = \mathbf 0 \quad &\text{(no slip, Eq. 13.2)} \\
> \dot\varphi &= \dot\theta + \frac{\dot\xi}{a} \quad &\text{(divide by $a$)} \\
> \int_{0}^{t}\dot\varphi\,dt' &= \int_0^t\dot\theta\,dt' + \frac1a\int_0^t\dot\xi\,dt' \;\Rightarrow\; \left[\varphi\right]_0^t = \left[\theta\right]_0^t + \frac1a\left[\xi\right]_0^t \quad &\text{(antiderivatives; Barrow's rule)} \\
> \varphi - \varphi_0 &= \theta - \theta_0 + \frac{\xi - \xi_0}{a} \quad &\text{(holonomic: a relation among coordinates)} \\
> \boldsymbol\alpha_{b0} &= \frac{d}{dt}\left[\left(\dot\theta + \frac{\dot\xi}{a}\right)\mathbf k_0\right] = \left(\ddot\theta + \frac{\ddot\xi}{a}\right)\mathbf k_0 \quad &\text{($\mathbf k_0$ constant)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0} = \left(\dot\theta + \frac{\dot\xi}{a}\right)\mathbf k_0, \qquad \boldsymbol\alpha_{b0} = \left(\ddot\theta + \frac{\ddot\xi}{a}\right)\mathbf k_0}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ and $[\mathrm L\,\mathrm T^{-1}]/[\mathrm L]$; $[\mathrm{T^{-2}}]$
> **Meaning:** with the string vertical and fixed ($\theta$ constant), a growing $\xi$ (the yo-yo falls) makes the rate of $\varphi$ positive: the yo-yo spins counterclockwise, as a reel unwinding a string held on its right-hand side does. The yo-yo point at $T$ is not at rest: it moves with the string, normal to it.

### Center of Mass and Inertia Tensor

> [!derivation] Centre of mass and moment of inertia about the spin axis
> **Law:** symmetry of a homogeneous body of revolution; moment of inertia as an area integral in polar coordinates (jacobian $\rho$)
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.5; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 16]
>
> The two equal disks and the inner cylinder are coaxial and symmetric about the mid-plane, so $C$ is the centre of mass and $\mathbf k_0$ (the spin axis) is a principal axis: the products of inertia with $\mathbf k_0$ vanish. The statement gives the moment about the spin axis; the value is the one of the two disks alone (inner cylinder of negligible mass), each of mass one half of $m$ and surface density $\sigma$ equal to $m/(2\pi R^2)$, which the integral checks.
>
> $$\begin{aligned}
> I_{\text{one disk}} &= \sigma\int_0^{2\pi}\int_0^R\rho^2\,\rho\,d\rho\,d\chi = \sigma\left[\chi\right]_0^{2\pi}\left[\frac{\rho^4}{4}\right]_0^R \quad &\text{(Eq. 10.11; separable integral; antiderivatives)} \\
> &= \sigma\cdot 2\pi\cdot\frac{R^4}{4} = \frac{m}{2\pi R^2}\cdot\frac{\pi R^4}{2} = \frac{mR^2}{4} \quad &\text{(Barrow's rule; value of $\sigma$)} \\
> I &= 2\,I_{\text{one disk}} = \frac{mR^2}{2} \quad &\text{(the two disks share the axis)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = \mathbf r_0^C, \qquad I = \frac{mR^2}{2}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the datum of the statement; a massive inner cylinder would lower the value, since its mass sits closer to the axis.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about C and energies
> **Law:** linear momentum from the centre of mass; angular momentum about $G$ of a body turning about a principal axis; kinetic energy about $G$; potential of the weight
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 12.34
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^C = m\xi\dot\theta\,\mathbf i_1 - m\left(\dot\xi + a\dot\theta\right)\mathbf j_1 \quad &\text{(Eq. 11.3)} \\
> \mathbf H_C &= I\,\dot\varphi\,\mathbf k_0 = \frac{mR^2}{2}\left(\dot\theta + \frac{\dot\xi}{a}\right)\mathbf k_0 \quad &\text{(Eq. 11.12; principal axis $\mathbf k_0$)} \\
> T_0 &= \frac12\,m\left(v_0^C\right)^2 + \frac12\,I\dot\varphi^2 = \frac m2\left[\xi^2\dot\theta^2 + \left(\dot\xi + a\dot\theta\right)^2\right] + \frac{mR^2}{4}\left(\dot\theta + \frac{\dot\xi}{a}\right)^2 \quad &\text{(Eq. 11.31; $\mathbf i_1$ and $\mathbf j_1$ orthonormal)} \\
> V_0 &= m\,g\,\mathbf r_0^C\cdot\mathbf j_0 = -m\,g\left(\xi\cos\theta + a\sin\theta\right) \quad &\text{(Eq. 12.34; height of $C$ from the position box)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_C = \frac{mR^2}{2}\left(\dot\theta + \frac{\dot\xi}{a}\right)\mathbf k_0, \qquad T_0 = \frac m2\left[\xi^2\dot\theta^2 + \left(\dot\xi + a\dot\theta\right)^2\right] + \frac{mR^2}{4}\left(\dot\theta + \frac{\dot\xi}{a}\right)^2, \qquad V_0 = -mg\left(\xi\cos\theta + a\sin\theta\right)}$$
>
> **Units:** kg m$^2$/s; J in every term of $T_0$ and $V_0$
> **Meaning:** the rotational part grows with the square of the ratio $R/a$: for a thin axle most of the energy of a falling yo-yo goes into its spin.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb39-fbd.svg]]

| Force on the yo-yo | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $C$ | $-mg\,\mathbf j_0 = -mg(\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1)$ | applied |
| Tension of the string | $T$ (at $a\,\mathbf i_1$ from $C$) | $F\,\mathbf j_1$, along the string towards $O$, with $F \ge 0$ (taut string) | constraint |

> [!derivation] Part (b): resultant force and resultant torque at C
> **Law:** sum of forces; moment of a force about $C$ by a determinant expanded along the first row
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 2.6
>
> The weight acts at $C$ and has no moment about it. The arm of the tension is $a\,\mathbf i_1$.
>
> $$\begin{aligned}
> \mathbf F &= F\,\mathbf j_1 - mg\left(\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1\right) = -mg\sin\theta\,\mathbf i_1 + \left(F - mg\cos\theta\right)\mathbf j_1 \quad &\text{(sum by components; $\mathbf j_0$ in $\mathcal B_1$)} \\
> \mathbf M_C &= a\,\mathbf i_1\times F\,\mathbf j_1 = \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_0 \cr a & 0 & 0 \cr 0 & F & 0 \end{vmatrix} = a\,F\,\mathbf k_0 \quad &\text{(expand along the first row)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = -mg\sin\theta\,\mathbf i_1 + \left(F - mg\cos\theta\right)\mathbf j_1 \ \text{ at } C, \qquad \mathbf M_C = aF\,\mathbf k_0}$$
>
> **Units:** N; m N
> **Meaning:** the tension pulls up on the right-hand side of the axle: its torque is counterclockwise, the sense in which the yo-yo spins while it falls.

> [!derivation] Part (c): equations of motion
> **Law:** Newton's second law for the centre of mass; moment equation about the centre of mass
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 4]; [Lecture 10, Slide 5]
>
> The pole $C$ is the centre of mass, so Eq. 12.13 has no term in the velocity of the pole; the derivative of the angular momentum is $I$ times the angular acceleration, because $\mathbf k_0$ is fixed.
>
> $$\begin{aligned}
> m\left(\xi\ddot\theta + 2\dot\xi\dot\theta + a\dot\theta^2\right) &= -mg\sin\theta \quad &\text{(force along $\mathbf i_1$)} \\
> m\left(\xi\dot\theta^2 - \ddot\xi - a\ddot\theta\right) &= F - mg\cos\theta \quad &\text{(force along $\mathbf j_1$)} \\
> \frac{mR^2}{2}\left(\ddot\theta + \frac{\ddot\xi}{a}\right) &= aF \quad &\text{(moment along $\mathbf k_0$)}
> \end{aligned}$$
>
> $$\boxed{\xi\ddot\theta + 2\dot\xi\dot\theta + a\dot\theta^2 + g\sin\theta = 0, \qquad m\left(\ddot\xi + a\ddot\theta - \xi\dot\theta^2\right) = mg\cos\theta - F, \qquad \frac{mR^2}{2a}\left(\ddot\theta + \frac{\ddot\xi}{a}\right) = F}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$ in the first line; N in the second and third
> **Meaning:** three equations for three unknown functions of time, $\xi$, $\theta$ and the tension $F$ (the rotation is already eliminated by the no-slip relation). Substituting the third into the second leaves two equations for the two coordinates; the motion is valid while $F$ stays non-negative.

> [!derivation] Part (d): first integral of the energy
> **Law:** power of the forces reduced at $C$; energy theorem; conservation of the mechanical energy
> **Source:** Notes.pdf, Eq. 12.29; Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34
>
> Justification: the tension acts on the yo-yo point $T$, whose velocity is $\xi$ times the rate of $\theta$ along $\mathbf i_1$ (previous box), normal to the tension: its power is zero, because the string is fixed at $O$ and does not slip. The weight is conservative. The power is computed below with the resultant at $C$ and the equations of part (c) are not needed for it, so the integral holds for any motion with taut string.
>
> $$\begin{aligned}
> \dot W_0 &= \mathbf F\cdot\mathbf v_0^C + \mathbf M_C\cdot\boldsymbol\omega_{b0} \quad &\text{(power reduced at $C$, Eq. 12.29)} \\
> &= \left(F\,\mathbf j_1 - mg\,\mathbf j_0\right)\cdot\mathbf v_0^C + aF\left(\dot\theta + \frac{\dot\xi}{a}\right) \quad &\text{(part (b); angular velocity)} \\
> &= -F\left(\dot\xi + a\dot\theta\right) - mg\,\mathbf j_0\cdot\mathbf v_0^C + aF\dot\theta + F\dot\xi \quad &\text{($\mathbf j_1\cdot\mathbf v_0^C$ from part (a))} \\
> &= -mg\,\frac{d}{dt}\left(\mathbf r_0^C\cdot\mathbf j_0\right) = -\frac{dV_0}{dt} \quad &\text{(the tension terms cancel; $\mathbf j_0$ constant)} \\
> \frac{dT_0}{dt} &= -\frac{dV_0}{dt} \;\Rightarrow\; \int_0^t\frac{d}{dt'}\left(T_0 + V_0\right)dt' = \left[T_0 + V_0\right]_0^t = 0 \quad &\text{(energy theorem, Eq. 12.30; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\frac m2\left[\xi^2\dot\theta^2 + \left(\dot\xi + a\dot\theta\right)^2\right] + \frac{mR^2}{4}\left(\dot\theta + \frac{\dot\xi}{a}\right)^2 - mg\left(\xi\cos\theta + a\sin\theta\right) = E_0}$$
>
> **Units:** J in every term
> **Meaning:** $E_0$ is fixed by the initial values of $\xi$, $\theta$ and their rates; the equation holds no second derivatives. The angular momentum about $O$ is not conserved: the tension passes through $O$, but the weight has a moment about it.

#### The yo-yo kept on the vertical (theta fixed at zero)

> [!derivation] Part (e): initial acceleration from rest
> **Law:** equations of part (c) with the extra constraint; reaction of the ideal guide
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 13.1
>
> The extra constraint (a guide that keeps the string vertical) adds a horizontal reaction $H\,\mathbf i_1$ at $C$; with $\theta$ and its rates zero, $\mathcal B_1$ is $\mathcal B_0$. Write $\rho$ for the ratio $R/a$.
>
> $$\begin{aligned}
> 0 &= -mg\cdot 0 + H \;\Rightarrow\; H = 0 \quad &\text{(force along $\mathbf i_1$ with $\theta$ zero: the guide does not act)} \\
> m\ddot\xi &= mg - F, \qquad F = \frac{mR^2}{2a^2}\,\ddot\xi \quad &\text{(the other two equations with $\theta$ zero)} \\
> m\ddot\xi\left(1 + \frac{R^2}{2a^2}\right) &= mg \quad &\text{(eliminate $F$)} \\
> \ddot\xi &= \frac{2a^2 g}{2a^2 + R^2} = \frac{2g}{2 + \rho^2} \quad &\text{(solve; divide numerator and denominator by $a^2$)} \\
> F &= \frac{mR^2}{2a^2}\cdot\frac{2a^2 g}{2a^2 + R^2} = \frac{mgR^2}{2a^2 + R^2} \quad &\text{(back into the moment equation)}
> \end{aligned}$$
>
> $$\boxed{\ddot\xi_0 = \frac{2g}{2 + (R/a)^2}, \qquad F = \frac{mg\,(R/a)^2}{2 + (R/a)^2}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$; N
> **Meaning:** the acceleration does not depend on the velocity, so it is the same at every instant, at rest or not. It is two thirds of $g$ (0.667 g) for $R$ equal to $a$, one third of $g$ for $R$ twice $a$, one ninth for four times $a$, and decays like twice $g$ over the square of $R/a$ for a large ratio (graph below). The tension stays between one third of $mg$ and $mg$: positive, so the string is indeed taut.

![[attachments/EM-SOL/rb39-graph-accel.svg]]

> [!derivation] Part (f): minimum initial spin to climb back to the origin
> **Law:** first integral of part (d) with $\theta$ zero; condition of a real rate at the target position
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 13.2
>
> With $\theta$ zero, the no-slip relation gives the rate of $\xi$ as $a$ times the rate of $\varphi$; $\xi$ can only decrease if the yo-yo spins clockwise (rate of $\varphi$ negative): it winds the string up. Initially $\xi$ is $2R$ and the spin has magnitude $\Omega_0$; at a later instant the spin has magnitude $\Omega$.
>
> $$\begin{aligned}
> T_0 &= \frac m2\,a^2\dot\varphi^2 + \frac{mR^2}{4}\,\dot\varphi^2 = \frac m4\left(2a^2 + R^2\right)\dot\varphi^2, \qquad V_0 = -mg\,\xi \quad &\text{(part (d) with $\theta$ zero; rate of $\xi$ equal to $a$ times the rate of $\varphi$)} \\
> \frac m4\left(2a^2 + R^2\right)\Omega^2 - mg\,\xi &= \frac m4\left(2a^2 + R^2\right)\Omega_0^2 - 2mgR \quad &\text{(energy at a later instant and at the start)} \\
> \Omega^2 &= \Omega_0^2 - \frac{4g\left(2R - \xi\right)}{2a^2 + R^2} \quad &\text{(solve for the square of the spin)} \\
> \Omega^2\big|_{\xi = 0} &= \Omega_0^2 - \frac{8gR}{2a^2 + R^2} \ge 0 \quad &\text{(the origin is reached only with a real rate there)} \\
> \Omega_{0,\min} &= \sqrt{\frac{8gR}{R^2 + 2a^2}} \;\approx\; \sqrt{\frac{8g}{R}} \quad &\text{(equality; for $a$ much smaller than $R$, drop $2a^2$ next to $R^2$)}
> \end{aligned}$$
>
> $$\boxed{\Omega_{0,\min} = \sqrt{\frac{8gR}{R^2 + 2a^2}} \approx 2\sqrt{\frac{2g}{R}} \quad (a \ll R), \ \text{clockwise}}$$
>
> **Units:** $\sqrt{[\mathrm{L\,T^{-2}}][\mathrm L]/[\mathrm L^2]} = [\mathrm{T^{-1}}]$
> **Meaning:** the weight takes away the same kinetic energy for every metre of climb, so the height of the climb is set by the initial spin, the square of $\Omega_0$ times the sum of $R^2$ and $2a^2$ divided by $4g$ (previous rows). The symbol $\Omega$ of the statement is read here as the initial spin $\Omega_0$, and the graph shows its minimum value against $R$. With $a$ much smaller than $R$, the minimum spin falls like one over the square root of $R$ (graph below): a large yo-yo stores more rotational energy per unit of spin. With the minimum value the yo-yo arrives at the origin with zero spin and then falls again.

![[attachments/EM-SOL/rb39-graph-omega.svg]]

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Kinematics | $\mathbf r^C = -a\,\mathbf i_1 - \xi\,\mathbf j_1$; $\mathbf v^C = \xi\dot\theta\,\mathbf i_1 - (\dot\xi + a\dot\theta)\,\mathbf j_1$; $\mathbf a^C = (\xi\ddot\theta + 2\dot\xi\dot\theta + a\dot\theta^2)\,\mathbf i_1 + (\xi\dot\theta^2 - \ddot\xi - a\ddot\theta)\,\mathbf j_1$; $\boldsymbol\omega = (\dot\theta + \dot\xi/a)\,\mathbf k_0$; $\boldsymbol\alpha = (\ddot\theta + \ddot\xi/a)\,\mathbf k_0$, with $\mathbf i_1 = \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0$, $\mathbf j_1 = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0$ |
| (b) Forces and reduction at $C$ | weight $-mg\,\mathbf j_0$ at $C$; tension $F\,\mathbf j_1$ at $T$; $\mathbf F = -mg\sin\theta\,\mathbf i_1 + (F - mg\cos\theta)\,\mathbf j_1$, $\mathbf M_C = aF\,\mathbf k_0$ |
| (c) Equations of motion | $\xi\ddot\theta + 2\dot\xi\dot\theta + a\dot\theta^2 + g\sin\theta = 0$; $m(\ddot\xi + a\ddot\theta - \xi\dot\theta^2) = mg\cos\theta - F$; $\tfrac{mR^2}{2a}(\ddot\theta + \ddot\xi/a) = F$ (unknowns $\xi$, $\theta$, $F$) |
| (d) First integral | $\tfrac m2[\xi^2\dot\theta^2 + (\dot\xi + a\dot\theta)^2] + \tfrac{mR^2}{4}(\dot\theta + \dot\xi/a)^2 - mg(\xi\cos\theta + a\sin\theta) = E_0$ (the tension does no work) |
| (e) Initial acceleration with $\theta = 0$ | $\ddot\xi_0 = 2g/(2 + (R/a)^2)$: $2g/3$ at $R/a = 1$, decreasing to zero like $2g\,a^2/R^2$ |
| (f) Minimum initial spin from $\xi_0 = 2R$ | $\Omega_{0,\min} = \sqrt{8gR/(R^2 + 2a^2)} \approx \sqrt{8g/R}$ for $a \ll R$, clockwise (winding up) |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with a second route and limiting cases.

> [!derivation] Check: part (f) from the constant acceleration of part (e)
> **Law:** integration of a constant acceleration (multiply by the rate and integrate); Barrow's rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 12.8
>
> With $\theta$ zero the second rate of $\xi$ is the constant $c$ of part (e), whatever the velocity. The product of the rate of $\xi$ and its second rate is the derivative of one half of its square (chain rule).
>
> $$\begin{aligned}
> \int_0^t\ddot\xi\,\dot\xi\,dt' &= \int_0^t c\,\dot\xi\,dt' \;\Rightarrow\; \left[\frac{\dot\xi^2}{2}\right]_0^t = c\left[\xi\right]_0^t \quad &\text{(antiderivatives; Barrow's rule)} \\
> \dot\xi^2 &= a^2\Omega_0^2 + 2c\left(\xi - 2R\right) \quad &\text{(initial rate of $\xi$ of magnitude $a\Omega_0$; initial $\xi$ equal to $2R$)} \\
> 0 &\le a^2\Omega_0^2 - 4cR = a^2\Omega_0^2 - \frac{8a^2gR}{2a^2 + R^2} \quad &\text{(at $\xi$ zero; value of $c$)}
> \end{aligned}$$
>
> $$\boxed{\Omega_0^2 \ge \frac{8gR}{R^2 + 2a^2}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$
> **Meaning:** the same bound as from the energy: the climbing yo-yo decelerates uniformly, at the rate $c$, and the bound says that it stops exactly at the origin.

**Limiting cases and consistency:**

* **Thin string on the rim.** With $a$ equal to $R$ the acceleration of part (e) is two thirds of $g$, the known value for a uniform disk unwinding from its rim; with $a$ tending to zero it tends to zero: all the work of the weight goes into the spin.
* **Pendulum limit.** With $\xi$ held constant (no unwinding) and $a$ tending to zero, the first equation of part (c) becomes the simple pendulum of length $\xi$, with $g$ times the sine of $\theta$.
* **Ceiling.** The model of the statement treats the ceiling as no obstacle. A real yo-yo touches the ceiling when $\xi$ reaches $R$ (top of the disks at $O$); the energy of part (f) shows that this needs only half of the energy, a squared initial spin of $4gR$ over the sum of the square of $R$ and twice the square of $a$.
* **Dimensions.** Every term of part (c) is an acceleration or a force; every term of the first integral is an energy.

> [!example] Interactive simulator
> sim: {"archetype": "rb-rolling-contact", "title": "Yo-yo kept on the vertical, winding on its string (RB-39)", "intro": "Sample values: m = 1 kg, R = 1 m, a = 0.5 m (R/a = 2), g = 9.81 m/s². The view is the plane of the yo-yo with the ceiling point O at the origin and θ = 0, as in parts (e) and (f); the default is the initial position of part (f), ξ0 = 2R. The string is the vertical line through O (drawn also above O), and the yo-yo rolls on it: the drawn circle is the inner cylinder of radius a, centred at C (on the left of the string, as in the figure), and K is the point T where the string leaves it. The outer disks of radius R are not drawn. The slider is the abscissa along the string, upwards, so ξ = −s; the archetype turns the yo-yo by −s/a, which is the rolling relation of part (f), ξ̇ = a φ̇. The blue arrow is the straight string from O to T and the pink arrow the weight (scaled by 0.05).", "params": {"surface": "plane", "beta": -90, "shape": "disk", "r": 0.5, "e": 0, "sdot": 0, "smin": -2.4, "smax": -0.3, "extent": 2.5, "a": 0.5, "R": 1.0, "m": 1.0, "g": 9.81}, "defaults": {"s": -2.0}, "sliders": {"s": {"label": "Position of T along the string, upwards, s = −ξ (m)"}}, "readouts": [{"label": "ξ = −s", "expr": "-s", "unit": "m", "digits": 3}, {"label": "I = m R² / 2", "expr": "m*R^2/2", "unit": "kg m²", "digits": 4}, {"label": "(e) ξ̈0 = 2g / (2 + (R/a)²)", "expr": "2*g/(2 + (R/a)^2)", "unit": "m/s²", "digits": 4}, {"label": "(e) Tension F = m g (R/a)² / (2 + (R/a)²)", "expr": "m*g*(R/a)^2/(2 + (R/a)^2)", "unit": "N", "digits": 4}, {"label": "(f) Ω0,min = √(8 g R / (R² + 2a²))", "expr": "sqrt(8*g*R/(R^2 + 2*a^2))", "unit": "rad/s", "digits": 4}, {"label": "(f) Spin Ω at this ξ, started with Ω0,min: √(Ω0² − 4g(2R − ξ)/(2a² + R²))", "expr": "sqrt(8*g*R/(R^2 + 2*a^2) - 4*g*(2*R + s)/(2*a^2 + R^2))", "unit": "rad/s", "digits": 4}, {"label": "(f) a ≪ R: Ω0,min ≈ √(8g/R)", "expr": "sqrt(8*g/R)", "unit": "rad/s", "digits": 4}, {"label": "(d) Potential V0 = −m g ξ (θ = 0)", "expr": "m*g*s", "unit": "J", "digits": 4}, {"label": "Ceiling reached (ξ = R): Ω0² = 4gR / (R² + 2a²)", "expr": "sqrt(4*g*R/(R^2 + 2*a^2))", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "", "at": ["0", "0", "0"], "comp": ["xK", "yK", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "mg", "at": ["xC", "yC", "0"], "comp": ["0", "-m*g", "0"], "scale": 0.05, "cls": "m3-w"}]}

---

