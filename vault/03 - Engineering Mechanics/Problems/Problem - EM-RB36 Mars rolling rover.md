---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-36
title: "Problem RB-36: Mars rolling rover"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-36: Mars rolling rover"
heading_solution: "Problem RB-36: Mars rolling rover"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-36: Mars rolling rover

## Statement

To prevent the effect of martian dust on internal mechanisms, a new concept of a hermetically-sealed rolling robot for the exploration of Mars is proposed, which consists of a homogeneous, heavy, rigid cylinder $b$ of mass $M$, radius $R$, and center of mass at its geometric center $C$. The moment of inertia of the cylinder about an axis through $C$ perpendicular to the plane of motion is $I_z$. The cylinder has an internal diametrical slot in it of total length $2\ell < 2R$ as shown in the figure. Inside this slot there is a heavy point particle $P$ of mass $m$, whose position $x_1^P$ in the slot is varied in time according to a prescribed law $x_1^P = x_1^P(t)$. The motion of $P$ is imposed by an internal motor (not shown) of negligible mass that is mounted on the cylinder $b$. We determine the configuration of the cylinder with the position $x_0^C$ of its center $C$ and its rotation angle $\varphi$. The angle of the ground is denoted $\gamma$, the instantaneous contact point of the robot with the ground is denoted $A$, and the friction coefficient is denoted $\mu$. The reference frame $S_0$ is inertial and the reference frame $S_1$ is fixed to the cylinder.

![[attachments/EM/T8-RB36-figure.png]]
*Figure: Rolling robot: cylinder $b$ with its diametrical slot, particle $P$, frames $S_0$ (axes $\mathbf{i}_0$, $\mathbf{j}_0$) and $S_1$ (axes $\mathbf{i}_1$, $\mathbf{j}_1$), angle $\varphi$, slope angle $\gamma$ and contact point $A$ Source: Problems.pdf, p. 65.*

* **(a)** Find the general expression for the position, velocity, and acceleration vectors of $P$ with respect to $S_0$ as a function of $x_0^C$, $\varphi$, $x_1^P$, and their derivatives.
* **(b)** Give the expression of the force $\mathbf{F}$ on the cylinder $b$ caused by the particle $P$ and its motion.

  **NOTE**: observe that as the motor pushes on $P$, an equal and opposite force appears on the cylinder along the same line of action.
* **(c)** Reduce the system of all forces and torques on the cylinder to a single resultant force and a single resultant torque about its geometric center $C$.
* **(d)** Consider now that we want keep the robot at rest, i.e., in equilibrium, on the slope. What is the maximum value of $\gamma$ that allows this condition if we have $\varphi = \gamma$ and $x_1^P$ can be set within the range $[-\ell, \ell]$?

In the following, assume that $\mu$ is sufficiently large to prevent slipping, that $\gamma = 0$, and that the control law $x_1^P(t) = \ell \sin(\Omega t)$ for the position of $P$ is prescribed, where $\Omega$ is a known constant and $\ell = R/2$.

* **(e)** Write down a closed system of equations for all unknowns in the problem, and identify which initial conditions would be needed to integrate it. Explain in what order you would solve this system.
* **(f)** Consider finally that at a particular instant of time $\dot{\varphi} = 0$ and $\ddot{\varphi} = 0$. What is the maximum value of $\Omega$ that we can have and still ensure that the robot never takes off the ground?

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** two bodies in the vertical plane of the figure. The cylinder $b$, of mass $M$, radius $R$, centre of mass at its centre $C$ and moment of inertia $I_z$ about the axis through $C$ normal to the plane, with a diametral slot of length $2\ell$; and the particle $P$, of mass $m$, which moves along the slot with the prescribed law $x_1^P(t)$, pushed by a motor of negligible mass mounted on the cylinder. The cylinder touches the slope at $A$, with friction coefficient $\mu$.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$, with $\mathbf i_0$ along the slope, upwards, $\mathbf j_0$ normal to the slope, away from it, and $\mathbf k_0$ out of the paper (⊙), as in the figure. The slope is at rest, so $S_0$ is inertial. $O$ is drawn above the slope in the figure; it is placed here on the line of the slope, so that $C$ is at the height $R$ along $\mathbf j_0$ (another position of $O$ only adds a constant to that coordinate).
* **Cylinder frame:** $S_1\{C; \mathcal B_1\}$, attached to the cylinder, with $\mathbf i_1$ along the slot (towards the end where $P$ is drawn) and $\mathbf j_1$ normal to it.
* **Angle, read from the figure:** $\varphi$ is drawn from the dashed line through $C$ parallel to $\mathbf j_0$ to $\mathbf j_1$, clockwise in the view with $\mathbf k_0$ out of the paper; it is taken positive in that sense, a positive rotation about minus $\mathbf k_0$. The opposite reading would change the sign of $\varphi$, of its rates and of the rolling relation in every formula, not the method.
* **Coordinates and degrees of freedom:** the contact with the slope fixes the height of $C$ (Notes.pdf, Eq. 13.1), so the cylinder keeps $x_0^C$ and $\varphi$: two degrees of freedom while it may slip; $x_1^P$ is not a degree of freedom, its law is prescribed. With rolling without slip (from part (e) on) one degree of freedom remains, $\varphi$.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass, radius and centre of the cylinder | $M$, $R$, $C$ | kg, m |
| Moment of inertia of the cylinder about the normal through $C$ | $I_z$ | kg m$^2$ |
| Half-length of the slot | $\ell$, with $\ell \lt R$ | m |
| Mass and position of the particle along the slot | $m$, $x_1^P(t)$ prescribed | kg, m |
| Slope angle; friction coefficient | $\gamma$; $\mu$ | rad; - |
| Coordinates of the cylinder | $x_0^C$, $\varphi$ | m, rad |
| Contact forces of the slope at $A$ | normal $N_A\,\mathbf j_0$, friction $f_A\,\mathbf i_0$ | N |
| From part (e) on | $\gamma = 0$, $x_1^P(t) = \ell\sin\Omega t$, $\ell = R/2$, no slip | rad, m |

![[attachments/EM-SOL/rb36-gravity.svg]]

> [!derivation] Gravity in the basis of the slope
> **Law:** components of a vector in a rotated basis; right triangle of the slope
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 12.34; Problems.pdf, p. 65
>
> View with $\mathbf k_0$ out of the paper (⊙). Write $\mathbf e_h$ for the horizontal unit vector to the right and $\mathbf e_v$ for the upward vertical. The slope rises to the right by $\gamma$, so $\mathbf i_0$ is $\mathbf e_h$ turned counterclockwise by $\gamma$: adjacent leg along $\mathbf e_h$ (cosine), opposite leg along $\mathbf e_v$ (sine); $\mathbf j_0$ has its adjacent leg along $\mathbf e_v$ (cosine) and its opposite leg along minus $\mathbf e_h$ (sine), because the counterclockwise turn carries the tip of $\mathbf e_v$ to the left. The inverse relation is the transpose.
>
> $$\begin{aligned}
> \mathbf i_0 &= \cos\gamma\,\mathbf e_h + \sin\gamma\,\mathbf e_v, \qquad \mathbf j_0 = -\sin\gamma\,\mathbf e_h + \cos\gamma\,\mathbf e_v \quad &\text{(legs of the two triangles)} \\
> \mathbf e_v &= \sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0, \qquad \mathbf e_h = \cos\gamma\,\mathbf i_0 - \sin\gamma\,\mathbf j_0 \quad &\text{(transpose of the rotation)} \\
> \mathbf g &= -g\,\mathbf e_v \quad &\text{(gravity points down)}
> \end{aligned}$$
>
> $$\boxed{\mathbf g = -g\left(\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the component along the slope points down the slope, minus $\mathbf i_0$, with the sine of $\gamma$; the component normal to the slope presses the cylinder on it, with the cosine.

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb36-rot-phi.svg]]

> [!derivation] Cylinder basis: rotation by phi about minus k0
> **Law:** simple rotation about the third axis; right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 12]
>
> View with $\mathbf k_0$ out of the paper (⊙); a positive $\varphi$ turns clockwise. Triangle of $\mathbf i_1$: hypotenuse 1, adjacent leg along $\mathbf i_0$ (cosine of $\varphi$), opposite leg along minus $\mathbf j_0$ (sine), because the clockwise turn carries the tip of $\mathbf i_0$ downwards. Triangle of $\mathbf j_1$: adjacent leg along $\mathbf j_0$ (cosine), opposite leg along plus $\mathbf i_0$ (sine), because the clockwise turn carries the tip of $\mathbf j_0$ to the right, as $\mathbf j_1$ is drawn.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\varphi\,\mathbf i_0 - \sin\varphi\,\mathbf j_0, \qquad \mathbf j_1 = \sin\varphi\,\mathbf i_0 + \cos\varphi\,\mathbf j_0, \qquad \mathbf k_1 = \mathbf k_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\varphi & \sin\varphi & 0 \cr -\sin\varphi & \cos\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\varphi + \sin^2\varphi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\varphi + \sin^2\varphi & -\cos\varphi\sin\varphi + \sin\varphi\cos\varphi & 0 \cr -\sin\varphi\cos\varphi + \cos\varphi\sin\varphi & \sin^2\varphi + \cos^2\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{10} &= -\dot\varphi\,\mathbf k_0 \quad &\text{(rotation about minus $\mathbf k_0$)} \\
> \dot{\mathbf i}_1 &= -\dot\varphi\,\mathbf k_0\times\mathbf i_1 = -\dot\varphi\,\mathbf j_1, \qquad \dot{\mathbf j}_1 = -\dot\varphi\,\mathbf k_0\times\mathbf j_1 = \dot\varphi\,\mathbf i_1 \quad &\text{(Poisson; $\mathbf k_0\times\mathbf i_1 = \mathbf j_1$, $\mathbf k_0\times\mathbf j_1 = -\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \cos\varphi\,\mathbf i_0 - \sin\varphi\,\mathbf j_0, \quad \mathbf j_1 = \sin\varphi\,\mathbf i_0 + \cos\varphi\,\mathbf j_0, \quad \boldsymbol\omega_{10} = -\dot\varphi\,\mathbf k_0, \quad \dot{\mathbf i}_1 = -\dot\varphi\,\mathbf j_1, \quad \dot{\mathbf j}_1 = \dot\varphi\,\mathbf i_1}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** a positive rate of $\varphi$ turns the cylinder clockwise, the sense in which it rolls up the slope; $\mathbf i_1$ is the direction of the slot.

> [!derivation] Part (a): position, velocity and acceleration of P
> **Law:** sum of segments; derivative of a vector written in a moving basis (product rule, Poisson)
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 9.4; Notes.pdf, Eq. 3.8
>
> $C$ is at the height $R$ above the slope, so its position has the constant component $R$ along $\mathbf j_0$ and its velocity has none.
>
> $$\begin{aligned}
> \mathbf r_0^P &= \mathbf r_0^C + \overrightarrow{CP} = x_0^C\,\mathbf i_0 + R\,\mathbf j_0 + x_1^P\,\mathbf i_1 \quad &\text{(sum of segments)} \\
> \mathbf v_0^P &= \dot x_0^C\,\mathbf i_0 + \dot x_1^P\,\mathbf i_1 + x_1^P\,\dot{\mathbf i}_1 = \dot x_0^C\,\mathbf i_0 + \dot x_1^P\,\mathbf i_1 - x_1^P\dot\varphi\,\mathbf j_1 \quad &\text{(product rule; Poisson)} \\
> \mathbf a_0^P &= \ddot x_0^C\,\mathbf i_0 + \ddot x_1^P\,\mathbf i_1 + \dot x_1^P\,\dot{\mathbf i}_1 - \left(\dot x_1^P\dot\varphi + x_1^P\ddot\varphi\right)\mathbf j_1 - x_1^P\dot\varphi\,\dot{\mathbf j}_1 \quad &\text{(product rule on each term)} \\
> &= \ddot x_0^C\,\mathbf i_0 + \ddot x_1^P\,\mathbf i_1 - \dot x_1^P\dot\varphi\,\mathbf j_1 - \left(\dot x_1^P\dot\varphi + x_1^P\ddot\varphi\right)\mathbf j_1 - x_1^P\dot\varphi^2\,\mathbf i_1 \quad &\text{(Poisson)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_0^P = x_0^C\,\mathbf i_0 + R\,\mathbf j_0 + x_1^P\,\mathbf i_1, \qquad \mathbf v_0^P = \dot x_0^C\,\mathbf i_0 + \dot x_1^P\,\mathbf i_1 - x_1^P\dot\varphi\,\mathbf j_1 \\ \mathbf a_0^P = \ddot x_0^C\,\mathbf i_0 + \left(\ddot x_1^P - x_1^P\dot\varphi^2\right)\mathbf i_1 - \left(2\dot x_1^P\dot\varphi + x_1^P\ddot\varphi\right)\mathbf j_1 \end{gathered}}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm{L\,T^{-1}}]$; $[\mathrm{L\,T^{-2}}]$ in every term
> **Meaning:** the acceleration of $P$ is that of $C$ plus the relative acceleration along the slot, the centripetal term towards $C$, and the Coriolis and angular acceleration terms normal to the slot; $\mathbf i_1$ and $\mathbf j_1$ are those of the previous box.

> [!derivation] Rolling without slip at A (used from part (e) on)
> **Law:** velocity field of the cylinder; rolling without slipping on a body at rest
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.5; Notes.pdf, Eq. 13.4
>
> $$\begin{aligned}
> \mathbf v_0^{A(b)} &= \mathbf v_0^C + \boldsymbol\omega_{10}\times\overrightarrow{CA} = \dot x_0^C\,\mathbf i_0 - \dot\varphi\,\mathbf k_0\times\left(-R\,\mathbf j_0\right) \quad &\text{(Eq. 9.3 from $C$)} \\
> &= \dot x_0^C\,\mathbf i_0 + R\dot\varphi\,\mathbf k_0\times\mathbf j_0 = \left(\dot x_0^C - R\dot\varphi\right)\mathbf i_0 \quad &\text{($\mathbf k_0\times\mathbf j_0 = -\mathbf i_0$)} \\
> \mathbf v_0^{A(b)} &= \mathbf 0 \;\Rightarrow\; \dot x_0^C = R\dot\varphi \quad &\text{(no slip on the slope at rest, Eq. 13.5)} \\
> \left[x_0^C\right]_0^t &= R\left[\varphi\right]_0^t \;\Rightarrow\; x_0^C(t) - x_0^C(0) = R\left(\varphi(t) - \varphi(0)\right) \quad &\text{(integrate from 0 to $t$; Barrow's rule)} \\
> \ddot x_0^C &= R\ddot\varphi \quad &\text{(derivative of the first relation)}
> \end{aligned}$$
>
> $$\boxed{\dot x_0^C = R\dot\varphi, \qquad x_0^C = x_0^C(0) + R\left(\varphi - \varphi(0)\right), \qquad \ddot x_0^C = R\ddot\varphi}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$; $[\mathrm L]$; $[\mathrm{L\,T^{-2}}]$
> **Meaning:** a clockwise turn (positive rate of $\varphi$) rolls the cylinder up the slope; the constraint is integrable, so with no slip $\varphi$ alone fixes the configuration.

### Center of Mass and Inertia Tensor

> [!derivation] Inertia data and centre of mass of the system
> **Law:** centre of mass of a system of bodies; principal axis normal to a plane of symmetry
> **Source:** Notes.pdf, Eq. 13.11; Notes.pdf, Eq. 10.5; Notes.pdf, Eq. 10.15
>
> The statement gives the centre of mass $C$ of the slotted cylinder and its moment $I_z$ about the normal through $C$ (the slot is diametral and centred, so $C$ stays at the geometric centre; with the slot, $I_z$ is not that of a full cylinder, so it is kept as the datum). The mid-plane of the cylinder is a plane of symmetry, so the products of inertia with $\mathbf k_0$ vanish and $\mathbf k_0$ is a principal axis. The particle is a point mass.
>
> $$\begin{aligned}
> \left(M + m\right)\mathbf r_0^{G} &= M\,\mathbf r_0^C + m\,\mathbf r_0^P \quad &\text{(Eq. 13.11)} \\
> \left(M + m\right)\mathbf a_0^{G} &= M\,\mathbf a_0^C + m\,\mathbf a_0^P = M\ddot x_0^C\,\mathbf i_0 + m\,\mathbf a_0^P \quad &\text{(second derivative; $C$ at constant height)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{C,0}^b\cdot\mathbf k_0 = I_z\,\boldsymbol\omega_{10}\cdot\mathbf k_0, \qquad \left(M + m\right)\mathbf a_0^{G} = M\ddot x_0^C\,\mathbf i_0 + m\,\mathbf a_0^P}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$; $[\mathrm M][\mathrm{L\,T^{-2}}]$
> **Meaning:** $G$ is the centre of mass of cylinder and particle together; it moves with $P$ along the slot even when $C$ is at rest.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momenta of the cylinder and of the particle
> **Law:** linear momentum; angular momentum of a rigid body about its centre of mass
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 12.20
>
> $$\begin{aligned}
> \mathbf p_0^b &= M\,\mathbf v_0^C = M\dot x_0^C\,\mathbf i_0, \qquad \mathbf p_0^P = m\,\mathbf v_0^P \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{C,0}^b &= \bar{\bar I}_C\cdot\boldsymbol\omega_{10} = -I_z\dot\varphi\,\mathbf k_0 \quad &\text{(Eq. 11.12; $\mathbf k_0$ principal)} \\
> \left.\frac{d\mathbf H_{C,0}^b}{dt}\right|_0 &= -I_z\ddot\varphi\,\mathbf k_0 \quad &\text{($\mathbf k_0$ fixed)}
> \end{aligned}$$
>
> $$\boxed{\mathbf p_0^b = M\dot x_0^C\,\mathbf i_0, \qquad \mathbf H_{C,0}^b = -I_z\dot\varphi\,\mathbf k_0, \qquad \left.\frac{d\mathbf H_{C,0}^b}{dt}\right|_0 = -I_z\ddot\varphi\,\mathbf k_0}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-1}}]$; $[\mathrm{M\,L^2\,T^{-1}}]$; N m
> **Meaning:** the angular momentum of the cylinder is along minus $\mathbf k_0$ when it turns clockwise. The kinetic energy is not used: the pair of forces between particle and cylinder acts at two points whose velocities differ by the rate of $x_1^P$ along $\mathbf i_1$, so its total power is minus $F_1$ times that rate, not zero while the motor moves $P$, and the energy of the system is not constant.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb36-exploded.svg]]

The exploded view separates the particle and the cylinder. On the particle act its weight and the force of the cylinder, $-\mathbf F$: the push of the motor along the slot and the push of the slot walls normal to it, both at $P$. On the cylinder act the opposite force $\mathbf F$ at its point $P$ (third law of Newton; the statement notes that the reaction of the motor acts on the line of action of the push, through $P$), its weight at $C$, and the contact force of the slope at $A$.

| Load | Body | Point | Expression in $\mathcal B_0$ or $\mathcal B_1$ | Kind |
| :--- | :--- | :--- | :--- | :--- |
| Weight of the particle | $P$ | $P$ | $-mg(\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0)$ | applied |
| Cylinder (slot and motor) on the particle | $P$ | $P$ | $-\mathbf F = -F_1\,\mathbf i_1 - F_2\,\mathbf j_1$ | internal (pair) |
| Particle on the cylinder | $b$ | $P$ | $\mathbf F = F_1\,\mathbf i_1 + F_2\,\mathbf j_1$ | internal (pair) |
| Weight of the cylinder | $b$ | $C$ | $-Mg(\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0)$ | applied |
| Slope on the cylinder | $b$ | $A$ | $f_A\,\mathbf i_0 + N_A\,\mathbf j_0$ | constraint |

> [!derivation] Part (b): force of the particle on the cylinder
> **Law:** Newton's second law for the particle; Newton's third law
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 13.9; Problems.pdf, p. 65
>
> $\mathbf F$ is the force of the particle on the cylinder: $F_1$, its component along the slot, is the reaction of the particle on the motor (the push of the motor on $P$ is $-F_1\,\mathbf i_1$), and $F_2$, normal to the slot, is the reaction of the particle on the slot walls. The projections use the dot products of the bases: $\mathbf i_0\cdot\mathbf i_1$ is the cosine of $\varphi$, $\mathbf j_0\cdot\mathbf i_1$ minus its sine, $\mathbf i_0\cdot\mathbf j_1$ its sine and $\mathbf j_0\cdot\mathbf j_1$ its cosine.
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -mg\left(\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0\right) - \mathbf F \quad &\text{(Eq. 12.8 for $P$)} \\
> \mathbf F &= -mg\left(\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0\right) - m\,\mathbf a_0^P \quad &\text{(solve for the force)} \\
> F_1 &= \mathbf F\cdot\mathbf i_1 = -mg\left(\sin\gamma\cos\varphi - \cos\gamma\sin\varphi\right) - m\left(\ddot x_0^C\cos\varphi + \ddot x_1^P - x_1^P\dot\varphi^2\right) \quad &\text{(project on $\mathbf i_1$; part (a))} \\
> F_2 &= \mathbf F\cdot\mathbf j_1 = -mg\left(\sin\gamma\sin\varphi + \cos\gamma\cos\varphi\right) - m\left(\ddot x_0^C\sin\varphi - 2\dot x_1^P\dot\varphi - x_1^P\ddot\varphi\right) \quad &\text{(project on $\mathbf j_1$; part (a))}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = -mg\left(\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0\right) - m\,\mathbf a_0^P, \quad F_1 = mg\sin\left(\varphi - \gamma\right) - m\left(\ddot x_0^C\cos\varphi + \ddot x_1^P - x_1^P\dot\varphi^2\right), \quad F_2 = -mg\cos\left(\varphi - \gamma\right) - m\left(\ddot x_0^C\sin\varphi - 2\dot x_1^P\dot\varphi - x_1^P\ddot\varphi\right)}$$
>
> **Units:** N in every term
> **Meaning:** at rest the particle loads the cylinder with its weight only; in motion the cylinder must also supply the force that accelerates the particle, and feels the opposite of it. The sine and cosine of the difference of $\varphi$ and $\gamma$ come from the subtraction and addition formulas.

> [!derivation] Part (c): resultant force and moment about C on the cylinder
> **Law:** sum of forces; moment of a force about a point; vector products by determinants
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 12.15
>
> Arms from $C$: to $A$, minus $R\,\mathbf j_0$; to $P$, $x_1^P\,\mathbf i_1$; the weight acts at $C$.
>
> $$\begin{aligned}
> \mathbf F^b &= -Mg\left(\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0\right) + f_A\,\mathbf i_0 + N_A\,\mathbf j_0 + \mathbf F \quad &\text{(sum of the three loads)} \\
> \overrightarrow{CA}\times\left(f_A\,\mathbf i_0 + N_A\,\mathbf j_0\right) &= \begin{vmatrix} \mathbf i_0 & \mathbf j_0 & \mathbf k_0 \cr 0 & -R & 0 \cr f_A & N_A & 0 \end{vmatrix} = \mathbf k_0\left(0 + R f_A\right) = R f_A\,\mathbf k_0 \quad &\text{(expand along the first row)} \\
> \overrightarrow{CP}\times\mathbf F &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_0 \cr x_1^P & 0 & 0 \cr F_1 & F_2 & 0 \end{vmatrix} = x_1^P F_2\,\mathbf k_0 \quad &\text{(expand along the first row; the component $F_1$ along the slot has no arm)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F^b = \left(f_A - Mg\sin\gamma\right)\mathbf i_0 + \left(N_A - Mg\cos\gamma\right)\mathbf j_0 + \mathbf F, \qquad \mathbf M_C^b = \left(R f_A + x_1^P F_2\right)\mathbf k_0}$$
>
> **Units:** N; N m
> **Meaning:** with $\mathbf F$ and $F_2$ of part (b). The friction at $A$ turns the cylinder counterclockwise about $C$ when it is positive (up the slope); the force of the particle turns it only through the part normal to the slot, since the reaction of the motor acts along the slot through $C$.

> [!derivation] Part (d): equilibrium on the slope and the largest slope angle
> **Law:** equilibrium of the cylinder (Eq. 12.24, Eq. 12.25); Coulomb's law of friction without slip
> **Source:** Notes.pdf, Eq. 12.24; Notes.pdf, Eq. 12.25; Notes.pdf, Sec. 6.6; Notes.pdf, Sec. 13.2
>
> At rest every rate is zero, the particle is held at a constant $x_1^P$ and $\varphi$ equals $\gamma$, so the acceleration of $P$ is zero and part (b) gives $F_2$ equal to minus $mg\cos 0$, that is minus $mg$, and $\mathbf F\cdot\mathbf i_0$ equal to minus $mg\sin\gamma$. The slot is then horizontal: $\mathbf i_1$ is $\cos\gamma\,\mathbf i_0 - \sin\gamma\,\mathbf j_0$, the vector $\mathbf e_h$ of the gravity box.
>
> $$\begin{aligned}
> 0 &= f_A - Mg\sin\gamma - mg\sin\gamma \;\Rightarrow\; f_A = \left(M + m\right)g\sin\gamma \quad &\text{(resultant along $\mathbf i_0$)} \\
> 0 &= N_A - Mg\cos\gamma - mg\cos\gamma \;\Rightarrow\; N_A = \left(M + m\right)g\cos\gamma \quad &\text{(resultant along $\mathbf j_0$)} \\
> 0 &= R f_A - x_1^P mg \;\Rightarrow\; x_1^P = \frac{\left(M + m\right)R\sin\gamma}{m} \quad &\text{(moment about $C$, part (c))} \\
> \left|x_1^P\right| \le \ell &\;\Rightarrow\; \sin\gamma \le \frac{m\,\ell}{\left(M + m\right)R} \quad &\text{(the particle must fit in the slot)} \\
> \left|f_A\right| \le \mu N_A &\;\Rightarrow\; \tan\gamma \le \mu \quad &\text{(no slip; divide by $(M + m)g\cos\gamma$)}
> \end{aligned}$$
>
> $$\boxed{\gamma_{\max} = \min\left\{\arcsin\frac{m\,\ell}{\left(M + m\right)R},\ \arctan\mu\right\}}$$
>
> **Units:** dimensionless ratios: $[\mathrm M][\mathrm L]/([\mathrm M][\mathrm L])$
> **Meaning:** a positive $x_1^P$ puts $P$ along plus $\mathbf e_h$, on the uphill side of $C$: its weight there balances the moment of the friction that holds the cylinder on the slope. The first bound is the geometric one (the particle cannot go beyond the end of the slot), the second the friction one; the argument of the arcsine is below 1 because $\ell$ is below $R$ and $m$ below $M + m$.

#### Part (e): closed system with rolling, horizontal ground and the prescribed law

> [!derivation] Part (e): equations of the cylinder and elimination of the friction
> **Law:** Newton's second law and moment equation about the centre of mass of the cylinder; rolling relation; part (b) for the force of the particle
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.10; Notes.pdf, Eq. 13.5
>
> With $\gamma$ zero, gravity is minus $g\,\mathbf j_0$ and the second rate of $x_0^C$ is $R$ times that of $\varphi$. The pole of the moment equation is $C$, the centre of mass of the cylinder, so the pole term vanishes. The projections of the acceleration of $P$ on $\mathbf i_0$ and $\mathbf j_0$ use the rows of $[{}_0R_1]$.
>
> $$\begin{aligned}
> \mathbf a_0^P\cdot\mathbf i_0 &= R\ddot\varphi + \left(\ddot x_1^P - x_1^P\dot\varphi^2\right)\cos\varphi - \left(2\dot x_1^P\dot\varphi + x_1^P\ddot\varphi\right)\sin\varphi \quad &\text{(part (a); rolling)} \\
> \mathbf a_0^P\cdot\mathbf j_0 &= -\left(\ddot x_1^P - x_1^P\dot\varphi^2\right)\sin\varphi - \left(2\dot x_1^P\dot\varphi + x_1^P\ddot\varphi\right)\cos\varphi \quad &\text{(part (a))} \\
> MR\ddot\varphi &= f_A + \mathbf F\cdot\mathbf i_0 = f_A - m\,\mathbf a_0^P\cdot\mathbf i_0 \quad &\text{(cylinder, $\mathbf i_0$; part (b) with $\gamma$ zero)} \\
> 0 &= N_A - Mg + \mathbf F\cdot\mathbf j_0 = N_A - Mg - mg - m\,\mathbf a_0^P\cdot\mathbf j_0 \quad &\text{(cylinder, $\mathbf j_0$; $C$ at constant height)} \\
> -I_z\ddot\varphi &= R f_A + x_1^P F_2 \quad &\text{(cylinder, moment about $C$; parts (c) and the momenta)} \\
> F_2 &= -mg\cos\varphi - mR\ddot\varphi\sin\varphi + m\left(2\dot x_1^P\dot\varphi + x_1^P\ddot\varphi\right) \quad &\text{(part (b) with $\gamma$ zero; rolling)} \\
> 0 &= \left(I_z + MR^2\right)\ddot\varphi + mR\,\mathbf a_0^P\cdot\mathbf i_0 + x_1^P F_2 \quad &\text{(friction of the first equation into the moment equation)} \\
> mR\,\mathbf a_0^P\cdot\mathbf i_0 &= mR^2\ddot\varphi - mR\,x_1^P\sin\varphi\,\ddot\varphi + mR\left(\ddot x_1^P - x_1^P\dot\varphi^2\right)\cos\varphi - 2mR\,\dot x_1^P\dot\varphi\sin\varphi \quad &\text{(first row times $mR$; distribute)} \\
> x_1^P F_2 &= m\left(x_1^P\right)^2\ddot\varphi - mR\,x_1^P\sin\varphi\,\ddot\varphi + 2m\,x_1^P\dot x_1^P\dot\varphi - mg\,x_1^P\cos\varphi \quad &\text{(sixth row times $x_1^P$; distribute)} \\
> 0 &= \left[I_z + MR^2 + m\left(R^2 - 2R\,x_1^P\sin\varphi + \left(x_1^P\right)^2\right)\right]\ddot\varphi + mR\left(\ddot x_1^P - x_1^P\dot\varphi^2\right)\cos\varphi - 2mR\,\dot x_1^P\dot\varphi\sin\varphi + 2m\,x_1^P\dot x_1^P\dot\varphi - mg\,x_1^P\cos\varphi \quad &\text{(add both rows to the last one; collect the terms in the second rate of $\varphi$)}
> \end{aligned}$$
>
> Expanding the last row with the first and the sixth, and collecting the terms in the second rate of $\varphi$:
>
> $$\boxed{\begin{gathered} \left[I_z + MR^2 + m\left(R^2 - 2R\,x_1^P\sin\varphi + \left(x_1^P\right)^2\right)\right]\ddot\varphi + mR\left(\ddot x_1^P - x_1^P\dot\varphi^2\right)\cos\varphi - 2mR\,\dot x_1^P\dot\varphi\sin\varphi + 2m\,x_1^P\dot x_1^P\dot\varphi - mg\,x_1^P\cos\varphi = 0 \\ f_A = MR\ddot\varphi + m\,\mathbf a_0^P\cdot\mathbf i_0, \qquad N_A = \left(M + m\right)g + m\,\mathbf a_0^P\cdot\mathbf j_0, \qquad x_1^P = \frac R2\sin\Omega t \end{gathered}}$$
>
> **Units:** N m in every term of the first equation ($[\mathrm M][\mathrm L^2][\mathrm{T^{-2}}]$); N in the others
> **Meaning:** the bracket is $I_z + MR^2$ plus $m$ times the squared distance from $A$ to $P$ (the vector from $A$ to $P$ is $R\,\mathbf j_0$ plus $x_1^P\,\mathbf i_1$, and the dot product of $\mathbf j_0$ and $\mathbf i_1$ is minus the sine of $\varphi$). Three equations for the three unknowns $\varphi(t)$, $f_A$, $N_A$; the law of $x_1^P$ is known, and part (b) then gives the push of the motor and the force of the slot walls.

> [!derivation] Part (e): initial conditions and order of solution
> **Law:** second-order differential equation; rolling relation integrated with Barrow's rule; Coulomb's law to check the hypotheses
> **Source:** Notes.pdf, Sec. 14.1; Notes.pdf, Sec. 13.2; Notes.pdf, Sec. 6.6
>
> The law of $x_1^P$ fixes its value and its rates at every instant, by the chain rule: the first rate is $\ell\Omega\cos\Omega t$, the second minus $\ell\Omega^2\sin\Omega t$. The equation of the previous box is of second order in $\varphi$.
>
> $$\begin{aligned}
> \dot x_1^P &= \frac{d}{dt}\left(\ell\sin\Omega t\right) = \ell\Omega\cos\Omega t, \qquad \ddot x_1^P = \frac{d}{dt}\left(\ell\Omega\cos\Omega t\right) = -\ell\Omega^2\sin\Omega t \quad &\text{(chain rule)} \\
> \text{data} &: \varphi(0),\ \dot\varphi(0),\ x_0^C(0) \quad &\text{(two for the second order equation, one for the position along the ground)} \\
> \text{step 1} &: \varphi(t) \ \text{from the equation of motion (numerically)} \quad &\text{(only unknown of that equation)} \\
> \text{step 2} &: x_0^C(t) = x_0^C(0) + R\left(\varphi(t) - \varphi(0)\right) \quad &\text{(rolling relation)} \\
> \text{step 3} &: \mathbf a_0^P,\ F_1,\ F_2 \quad &\text{(parts (a) and (b))} \\
> \text{step 4} &: f_A,\ N_A \quad &\text{(the two force equations)} \\
> \text{step 5} &: N_A \ge 0,\ \left|f_A\right| \le \mu N_A \quad &\text{(the hypotheses: contact and no slip)}
> \end{aligned}$$
>
> $$\boxed{\text{initial conditions } \varphi(0),\ \dot\varphi(0) \text{ (and } x_0^C(0)\text{)}; \quad \varphi \to x_0^C \to \mathbf F \to f_A, N_A \to \text{checks}}$$
>
> **Units:** rad and rad/s for the initial data of $\varphi$; m for $x_0^C(0)$
> **Meaning:** the motion of $P$ needs no initial condition, it is imposed; the reactions are algebraic once $\varphi$ is known, and if a check fails (contact lost or slip) the hypotheses of part (e) stop holding from that instant on.

#### Part (f): no take-off

> [!derivation] Part (f): normal force when the cylinder is momentarily at rest
> **Law:** the equations of part (e) at an instant with zero rate and zero second rate of $\varphi$; unilateral contact
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 13.1; Notes.pdf, Sec. 13.2
>
> At that instant the equation of motion keeps only the terms without the rates of $\varphi$; with the law of $x_1^P$ it fixes which configurations are possible.
>
> $$\begin{aligned}
> 0 &= mR\,\ddot x_1^P\cos\varphi - mg\,x_1^P\cos\varphi = m\cos\varphi\left(-R\ell\Omega^2 - g\ell\right)\sin\Omega t \quad &\text{(equation of motion with both rates of $\varphi$ zero)} \\
> 0 &= -m\ell\left(R\Omega^2 + g\right)\cos\varphi\,\sin\Omega t \;\Rightarrow\; \cos\varphi = 0 \ \text{or}\ \sin\Omega t = 0 \quad &\text{(the bracket is positive)} \\
> \mathbf a_0^P\cdot\mathbf j_0 &= -\ddot x_1^P\sin\varphi = \ell\Omega^2\sin\Omega t\,\sin\varphi \quad &\text{(part (e) with both rates of $\varphi$ zero)} \\
> N_A &= \left(M + m\right)g + m\ell\Omega^2\sin\Omega t\,\sin\varphi \quad &\text{(force equation along $\mathbf j_0$)} \\
> f_A &= m\,\ddot x_1^P\cos\varphi = -m\ell\Omega^2\sin\Omega t\cos\varphi = 0 \quad &\text{(force equation along $\mathbf i_0$; either case above)} \\
> N_A\big|_{\min} &= \left(M + m\right)g - m\ell\Omega^2 \quad &\text{(case of the cosine zero: $\sin\varphi = \pm1$ and $\sin\Omega t = \mp1$)} \\
> \left(M + m\right)g - m\,\frac R2\,\Omega^2 &\ge 0 \;\Rightarrow\; \Omega^2 \le \frac{2\left(M + m\right)g}{mR} \quad &\text{(contact kept; $\ell$ equal to $R/2$)}
> \end{aligned}$$
>
> $$\boxed{\Omega_{\max} = \sqrt{\frac{2\left(M + m\right)g}{mR}}}$$
>
> **Units:** $\sqrt{[\mathrm M][\mathrm{L\,T^{-2}}]/([\mathrm M][\mathrm L])} = [\mathrm{T^{-1}}]$
> **Meaning:** read from the statement: the contact must hold at every instant of that kind, whatever the orientation and the point of the cycle compatible with the equation of motion. With the cosine of $\varphi$ zero the slot is vertical; the worst case is the particle at the upper end of its stroke, where its acceleration, of size $\ell$ times the square of $\Omega$, points down: the cylinder must pull it down and is itself pulled up. With the sine of $\Omega t$ zero, $P$ passes through $C$ with no acceleration and the normal force is the full weight. In both cases no friction is needed at that instant.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Kinematics of $P$ | $\mathbf r_0^P = x_0^C\mathbf i_0 + R\,\mathbf j_0 + x_1^P\mathbf i_1$; $\mathbf v_0^P = \dot x_0^C\mathbf i_0 + \dot x_1^P\mathbf i_1 - x_1^P\dot\varphi\,\mathbf j_1$; $\mathbf a_0^P = \ddot x_0^C\mathbf i_0 + (\ddot x_1^P - x_1^P\dot\varphi^2)\mathbf i_1 - (2\dot x_1^P\dot\varphi + x_1^P\ddot\varphi)\mathbf j_1$; $\mathbf i_1 = \cos\varphi\,\mathbf i_0 - \sin\varphi\,\mathbf j_0$, $\mathbf j_1 = \sin\varphi\,\mathbf i_0 + \cos\varphi\,\mathbf j_0$ |
| (b) Force of $P$ on the cylinder | $\mathbf F = -mg(\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0) - m\,\mathbf a_0^P$, applied at $P$ |
| (c) Reduction at $C$ | $\mathbf F^b = (f_A - Mg\sin\gamma)\mathbf i_0 + (N_A - Mg\cos\gamma)\mathbf j_0 + \mathbf F$; $\mathbf M_C^b = (R f_A + x_1^P\,\mathbf F\cdot\mathbf j_1)\mathbf k_0$ |
| (d) Largest slope at rest | $\gamma_{\max} = \min\{\arcsin[m\ell/((M+m)R)],\ \arctan\mu\}$, with $x_1^P = (M+m)R\sin\gamma/m$ |
| (e) Closed system | $[I_z + MR^2 + m(R^2 - 2Rx_1^P\sin\varphi + (x_1^P)^2)]\ddot\varphi + mR(\ddot x_1^P - x_1^P\dot\varphi^2)\cos\varphi - 2mR\dot x_1^P\dot\varphi\sin\varphi + 2mx_1^P\dot x_1^P\dot\varphi - mgx_1^P\cos\varphi = 0$; $x_0^C = x_0^C(0) + R(\varphi - \varphi(0))$; $f_A = MR\ddot\varphi + m\,\mathbf a_0^P\cdot\mathbf i_0$; $N_A = (M+m)g + m\,\mathbf a_0^P\cdot\mathbf j_0$; initial data $\varphi(0)$, $\dot\varphi(0)$ (and $x_0^C(0)$); order $\varphi \to x_0^C \to \mathbf F \to f_A, N_A$ |
| (f) No take-off | $\Omega_{\max} = \sqrt{2(M+m)g/(mR)}$ |

**Check against the official key:** the key (Problems.pdf, p. 81) answers part (b) only, with the equation of motion of the particle written as $m\mathbf a_0^P$ equal to the weight minus $\mathbf F$, and $\mathbf F$ equal to minus $mg(\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0)$ minus $m\mathbf a_0^P$: the same expression as part (b), in the same basis and with the same sign convention. The other parts have no printed answer.

* **No particle.** With $m$ zero the equation of part (e) reduces to $(I_z + MR^2)$ times the second rate of $\varphi$ equal to zero: a cylinder rolling at constant rate on horizontal ground, as it must with no horizontal force.
* **Particle held at the centre.** With $x_1^P$ always zero the bracket becomes $I_z + (M + m)R^2$ and the other terms vanish: the particle at $C$ only adds its mass to the rolling cylinder.
* **Equilibrium on flat ground.** With every rate zero and $x_1^P$ constant, the equation of part (e) leaves $mg\,x_1^P\cos\varphi$ equal to zero: $P$ at the centre or the slot vertical, which is part (d) with $\gamma$ zero (a zero friction and $x_1^P$ zero for a horizontal slot).
* **Part (d) for a small particle.** With $m$ much smaller than $M$ the largest angle tends to zero: a light particle cannot shift the centre of mass far enough to hold the cylinder on a slope.
* **Dimensions.** Every term of the equation of motion is a mass times a squared length times a squared rate, or a mass times $g$ times a length.

> [!example] Interactive simulator
> sim: {"archetype": "rb-rolling-contact", "title": "Rolling rover on the slope, particle in the slot (RB-36)", "intro": "Angles read from the figure: slope γ = 10°, φ = 40°, and the particle at x_1^P = 0.75 ℓ; sample values M = 10 kg, m = 2 kg, R = 0.5 m, ℓ = R/2, I_z = MR²/2, μ = 0.5, g = 9.81 m/s², at rest. The slope rises to the right as in the figure, and the slider is x_0^C up the slope, with its origin placed where φ equals γ, so that rolling gives φ = γ + x_0^C/R (any other origin only adds a constant). The point labelled C is the centre C and K the contact point A. The blue mark is the slot direction i1 and the blue arrow ends at the particle P; the pink arrow is the weight of P (scaled by 0.01). The readouts of part (b) are the force of P at rest; part (d) is the largest slope for equilibrium, here smaller than the drawn γ.", "params": {"surface": "plane", "beta": -10.0, "shape": "disk", "r": 0.5, "e": 0, "sdot": 0, "smin": -0.8, "smax": 1.2, "extent": 1.2, "Rc": 0.5, "M": 10.0, "m": 2.0, "l": 0.25, "x1": 0.1875, "Iz": 1.25, "mu": 0.5, "gam": 10.0, "g": 9.81}, "defaults": {"s": 0.26179939}, "sliders": {"s": {"label": "Position x_0^C up the slope, from φ = γ (m)", "step": 0.001}}, "readouts": [{"label": "φ = γ + x_0^C / R (rolling)", "expr": "deg(s/Rc + rad(gam))", "unit": "deg", "digits": 2}, {"label": "(a) r_P · i0 = x_0^C + x_1^P cos φ", "expr": "s + x1*cos(s/Rc + rad(gam))", "unit": "m", "digits": 4}, {"label": "(a) r_P · j0 = R − x_1^P sin φ", "expr": "Rc - x1*sin(s/Rc + rad(gam))", "unit": "m", "digits": 4}, {"label": "(b) F · i1 at rest = m g sin(φ − γ)", "expr": "m*g*sin((s/Rc + rad(gam)) - rad(gam))", "unit": "N", "digits": 4}, {"label": "(b) F · j1 at rest = −m g cos(φ − γ)", "expr": "-m*g*cos((s/Rc + rad(gam)) - rad(gam))", "unit": "N", "digits": 4}, {"label": "(c) Moment of F about C, x_1^P F · j1", "expr": "-x1*m*g*cos((s/Rc + rad(gam)) - rad(gam))", "unit": "N m", "digits": 4}, {"label": "(e) J = I_z + M R² + m (R² − 2R x_1^P sin φ + (x_1^P)²)", "expr": "Iz + M*Rc^2 + m*(Rc^2 - 2*Rc*x1*sin(s/Rc + rad(gam)) + x1^2)", "unit": "kg m²", "digits": 4}, {"label": "(d) γ_max = min{arcsin(m ℓ / ((M + m) R)), arctan μ}", "expr": "deg(min(asin(m*l/((M + m)*Rc)), atan(mu)))", "unit": "deg", "digits": 3}, {"label": "(d) x_1^P needed for equilibrium at γ, (M + m) R sin γ / m", "expr": "(M + m)*Rc*sin(rad(gam))/m", "unit": "m", "digits": 4}, {"label": "(f) Ω_max = √(2 (M + m) g / (m R))", "expr": "sqrt(2*(M + m)*g/(m*Rc))", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "P", "at": ["xC", "yC", "0"], "comp": ["x1*cos(phi)", "x1*sin(phi)", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "mg", "at": ["xC + x1*cos(phi)", "yC + x1*sin(phi)", "0"], "comp": ["0", "-m*g", "0"], "scale": 0.01, "cls": "m3-w"}]}

---

