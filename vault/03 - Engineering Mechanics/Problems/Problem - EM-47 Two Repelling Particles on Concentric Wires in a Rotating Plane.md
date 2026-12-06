---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-47
title: "Problem 47: Two Repelling Particles on Concentric Wires in a Rotating Plane"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 47: Two Repelling Particles on Concentric Wires in a Rotating Plane"
heading_solution: "Problem 47: Two Repelling Particles on Concentric Wires in a Rotating Plane"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 47: Two Repelling Particles on Concentric Wires in a Rotating Plane

## Statement

We consider a system of two heavy particles of equal mass $m$. The first particle $P$ is constrained to move without friction along a circular wire of radius $a$. The second particle $Q$ is constrained to move without friction along a circular wire of radius $2a$. Both wires are contained in a plane $Ox_1y_1$ that rotates at a constant, known angular rate $\Omega$ about the axis $Oy_1 \equiv Oy_0$ with respect to a fixed reference frame $S_0$ with axes $Ox_0y_0z_0$ (not shown in the figure). We also define a moving reference frame $S_1$ with axes $Ox_1y_1z_1$. The two particles repel each other with a force that is proportional to their distance, with constant of proportionality, $k$.

![[attachments/EM/T5-P47-figure.png]]
*Figure: Concentric circular wires of radii a and 2a centred at O in the plane Ox1y1, particle P at angle varphi and particle Q at angle theta from x1, the plane spins with rate Omega about the vertical axis y0 = y1, gravity g downward Source: Problems.pdf, p. 32.*

* **(a)** How many configuration degrees of freedom has this system?
* **(b)** How many independent components of the reaction forces on the particles need to be considered? Write down the reaction force on each particle.
* **(c)** Write down the relative accelerations of $P$ and $Q$ with respect to $S_1$ as a function of the coordinates of the problem and their derivatives.
* **(d)** Express the applied forces on the particles as a function of the coordinates of the problem.
* **(e)** Express the fictitious forces of inertia on the particles as seen from $S_1$, as a function of the coordinates of the problem and their derivatives.
* **(f)** Write down a system of ordinary differential equations to determine the evolution of the coordinates of the problem as a function of time, free of any other unknowns. You do not need to solve this system (since no initial conditions have been provided) but we assume that we know how to solve it, so that from this point we know the coordinates as a function of time.
* **(g)** Determine the values of the reaction forces from the wires as a function of time.
* **(h)** Is the mechanical energy of this system conserved in $S_1$? If so, write down the corresponding equation.
* **(i)** Determine the values of $\alpha = \dfrac{ka}{mg}$ and $\beta = \dfrac{a\Omega^2}{g}$ so that $\varphi = 30^\circ$, $\theta = -60^\circ$ is an equilibrium position of the system in the relative motion.

---


## Solution

### Reference Frames, Bases and Coordinates

Two heavy particles of mass $m$ move without friction, $P$ on a circular wire of radius $a$ and $Q$ on a concentric circular wire of radius $2a$, both centred at $O$ in the plane $Ox_1y_1$. The plane turns at the constant rate $\Omega$ about the vertical axis $Oy_1$, which coincides with $Oy_0$; the particles repel each other with a force equal to $k$ times their distance (Problems.pdf, p. 32). The statement asks for the degrees of freedom, the reactions, the relative accelerations, the applied and the inertia forces, the equations of motion, the reactions as functions of time, the energy in $S_1$, and the values of two parameters that make one configuration an equilibrium. The wires are at rest in $S_1$, so the solution works there, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $\mathbf j_0$ vertical, up; gravity $-g\,\mathbf j_0$ |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$, attached to the plane of the wires; $\mathbf j_1 = \mathbf j_0$; it turns by $\Omega t$ about $\mathbf j_0$ and coincides with $S_0$ at $t = 0$ |
| Polar bases | at $P$: $\{\mathbf e_r^P, \mathbf e_\varphi, \mathbf k_1\}$; at $Q$: $\{\mathbf e_r^Q, \mathbf e_\theta, \mathbf k_1\}$ (deduced below) |
| Coordinates | $\varphi$ and $\theta$, angles of $OP$ and $OQ$ measured from $Ox_1$, positive from $\mathbf i_1$ towards $\mathbf j_1$ |
| Data | $m$ [kg], $a$ [m], $k$ [N m$^{-1}$], $\Omega$ [rad s$^{-1}$], $g$ [m s$^{-2}$]; dimensionless $\alpha = ka/(mg)$, $\beta = a\Omega^2/g$ |
| Unknowns | $\varphi(t)$, $\theta(t)$ and the reaction components $N_1, N_2$ (on $P$), $N_3, N_4$ (on $Q$) |
| Applied forces | weights $-mg\,\mathbf j_1$; repulsion $k\,\overrightarrow{QP}$ on $P$ and $k\,\overrightarrow{PQ}$ on $Q$ |
| Inertia forces (in $S_1$) | centrifugal and Coriolis; no origin or Euler terms (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial; uniform gravity; smooth bilateral wires; $\Omega$ constant |
| Readings | (1) The curved arrow of the figure is read as a turn in the positive sense about $+\mathbf j_0$ (counterclockwise seen from above), so the angular velocity is $\Omega\,\mathbf j_1$ with $\Omega$ positive. The opposite sense changes the sign of $\Omega$, hence the matrix $[{}_0R_1]$ and the derivatives of $\mathbf i_1$ and $\mathbf k_1$ (their signs); among the dynamic results it changes only the Coriolis forces and the reactions $N_2$, $N_4$ (they change sign); the equations of motion, the energy and part (i) contain only the square of $\Omega$ and do not change. (2) $\mathbf k_1$, the cross product of $\mathbf i_1$ and $\mathbf j_1$, points out of the paper in the figure |

#### (a) Configuration degrees of freedom

> [!derivation] Coordinates minus independent constraints
> **Law:** each holonomic constraint removes one coordinate; the motion of the plane is prescribed
> **Source:** Notes.pdf, Ch. 6; Notes.pdf, Sec. 6.2; Problems.pdf, p. 32
>
> $$\begin{aligned}
> P:&\quad z_1^P = 0, \quad \left(x_1^P\right)^2 + \left(y_1^P\right)^2 - a^2 = 0 \quad &\text{(plane and circle of radius $a$)} \\
> Q:&\quad z_1^Q = 0, \quad \left(x_1^Q\right)^2 + \left(y_1^Q\right)^2 - 4a^2 = 0 \quad &\text{(plane and circle of radius $2a$)} \\
> \text{degrees of freedom} &= 3 + 3 - 4 = 2 \quad &\text{(six coordinates, four constraints)}
> \end{aligned}$$
>
> $$\boxed{\text{2 configuration degrees of freedom: } \varphi,\ \theta}$$
>
> **Units:** $[\varphi] = [\theta] = [1]$
> **Meaning:** one angle per particle; the four constraints become the four reaction components of part (b).

### Change of Basis and Position Vector

![[attachments/EM-SOL/p47-top-view.svg]]

> [!derivation] Basis of S1: rotation by Omega t about the vertical j0
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf j_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf k_0$, the cross product of $\mathbf i_0$ and $\mathbf j_0$, points down the page (fingers from $\mathbf i_0$ to the reader, thumb down). The plane turns counterclockwise in this view. $\mathbf i_1$ is $\mathbf i_0$ turned by $\Omega t$: hypotenuse 1, adjacent leg $\cos\Omega t$ along $\mathbf i_0$, opposite leg $\sin\Omega t$ up the page, which is the direction of minus $\mathbf k_0$ (the minus sign). $\mathbf k_1$ is $\mathbf k_0$ turned by the same angle; the counterclockwise turn of a vector pointing down carries its tip to the right, so its opposite leg $\sin\Omega t$ lies along plus $\mathbf i_0$.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\Omega t\,\mathbf i_0 - \sin\Omega t\,\mathbf k_0, \quad \mathbf j_1 = \mathbf j_0, \quad \mathbf k_1 = \sin\Omega t\,\mathbf i_0 + \cos\Omega t\,\mathbf k_0 \quad &\text{(the two right triangles; axis)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\Omega t\cos\Omega t - \sin\Omega t\left(-\sin\Omega t\right)\right) = 1 \quad &\text{(expansion along the second row, cofactor sign $(-1)^{2+2}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\Omega t + \sin^2\Omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{13} = -\cos\Omega t\sin\Omega t + \sin\Omega t\cos\Omega t = 0 \quad &\text{(rows times rows)} \\
> \mathbf i_1\times\mathbf j_1 &= \cos\Omega t\,\mathbf i_0\times\mathbf j_0 - \sin\Omega t\,\mathbf k_0\times\mathbf j_0 = \cos\Omega t\,\mathbf k_0 + \sin\Omega t\,\mathbf i_0 = \mathbf k_1 \quad &\text{(right-handed)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\Omega t & 0 & \sin\Omega t \cr 0 & 1 & 0 \cr -\sin\Omega t & 0 & \cos\Omega t \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[\Omega t] = [1]$
> **Meaning:** the columns are the vectors of the plane frame in the fixed basis; the vertical is shared by both frames.

![[attachments/EM-SOL/p47-wire-plane.svg]]

> [!derivation] Positions and polar bases in the plane of the wires
> **Law:** right triangles of the radii; tangent vector as the derivative of the radial unit vector
> **Source:** Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 3.16; Problems.pdf, p. 32
>
> The plane $Ox_1y_1$ is drawn with $\mathbf i_1$ to the right, $\mathbf j_1$ up and $\mathbf k_1$ out of the paper (⊙). For $P$ the shaded right triangle has the hypotenuse $OP$, of length $a$; the leg adjacent to $\varphi$ is $a\cos\varphi$ along $\mathbf i_1$ and the opposite leg $a\sin\varphi$ along $\mathbf j_1$. For $Q$ the same triangle has the hypotenuse $2a$; with $\theta$ negative, as drawn, its leg $2a\sin\theta$ is negative and $Q$ lies below $Ox_1$. Both angles are the standard polar angles of the plane, so no conversion is needed.
>
> $$\begin{aligned}
> \mathbf e_r^P &= \cos\varphi\,\mathbf i_1 + \sin\varphi\,\mathbf j_1, \quad \mathbf e_\varphi = \frac{d\mathbf e_r^P}{d\varphi} = -\sin\varphi\,\mathbf i_1 + \cos\varphi\,\mathbf j_1 \quad &\text{(triangle of $P$; $\tfrac{d}{d\varphi}\cos\varphi = -\sin\varphi$)} \\
> \mathbf e_r^Q &= \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1, \quad \mathbf e_\theta = \frac{d\mathbf e_r^Q}{d\theta} = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1 \quad &\text{(triangle of $Q$)} \\
> \mathbf r_1^P &= a\,\mathbf e_r^P, \quad \mathbf r_1^Q = 2a\,\mathbf e_r^Q \quad &\text{(Eq. 3.16 with the common origin $O$)} \\
> \mathbf e_r^P\times\mathbf e_\varphi &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr \cos\varphi & \sin\varphi & 0 \cr -\sin\varphi & \cos\varphi & 0 \end{vmatrix} = (+1)(0)\,\mathbf i_1 + (-1)(0)\,\mathbf j_1 + (+1)\left(\cos^2\varphi + \sin^2\varphi\right)\mathbf k_1 = \mathbf k_1 \quad &\text{(first row; cofactor signs plus, minus, plus)} \\
> \mathbf e_r^P\cdot\mathbf e_r^Q &= \cos\varphi\cos\theta + \sin\varphi\sin\theta = \cos\left(\varphi - \theta\right) \quad &\text{(difference formula)} \\
> \mathbf e_r^Q\cdot\mathbf e_\varphi &= -\sin\varphi\cos\theta + \cos\varphi\sin\theta = -\sin\left(\varphi - \theta\right), \quad \mathbf e_r^P\cdot\mathbf e_\theta = -\sin\theta\cos\varphi + \cos\theta\sin\varphi = \sin\left(\varphi - \theta\right) \quad &\text{(difference formula)} \\
> \mathbf i_1 &= \cos\varphi\,\mathbf e_r^P - \sin\varphi\,\mathbf e_\varphi, \quad \mathbf j_1 = \sin\varphi\,\mathbf e_r^P + \cos\varphi\,\mathbf e_\varphi \quad &\text{(projections; the same with $\theta$ at $Q$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = a\cos\varphi\,\mathbf i_1 + a\sin\varphi\,\mathbf j_1, \qquad \mathbf r_1^Q = 2a\cos\theta\,\mathbf i_1 + 2a\sin\theta\,\mathbf j_1}$$
>
> **Units:** $[a] = [\mathrm L]$
> **Meaning:** each polar triad is right-handed and orthonormal; the dot products between the two triads depend only on the difference of the angles.

### Kinematics

> [!derivation] Motion of S1 and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \Omega\,\mathbf j_1, \quad \boldsymbol\alpha_{10} = \mathbf 0, \quad \mathbf v_0^O = \mathbf a_0^O = \mathbf 0 \quad &\text{(rotation about the fixed vertical; $\Omega$ constant; $O$ fixed)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \Omega\,\mathbf j_1\times\mathbf i_1 = -\Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \mathbf 0, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \Omega\,\mathbf j_1\times\mathbf k_1 = \Omega\,\mathbf i_1 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(\cos\Omega t\,\mathbf i_0 - \sin\Omega t\,\mathbf k_0\right) &= -\Omega\sin\Omega t\,\mathbf i_0 - \Omega\cos\Omega t\,\mathbf k_0 = -\Omega\,\mathbf k_1 \quad &\text{(check: chain rule on $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = -\Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \mathbf 0, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \Omega\,\mathbf i_1}$$
>
> **Units:** $[\Omega] = [\mathrm T^{-1}]$
> **Meaning:** the horizontal axes of the plane frame turn; the vertical does not.

#### (c) Relative accelerations

> [!derivation] Relative velocity and acceleration of P and Q
> **Law:** time derivatives in $S_1$; chain rule on the polar vectors; product rule
> **Source:** Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Problems.pdf, p. 32
>
> $$\begin{aligned}
> \left.\frac{d\mathbf e_r^P}{dt}\right|_1 &= \frac{d\mathbf e_r^P}{d\varphi}\,\frac{d\varphi}{dt} = \dot\varphi\,\mathbf e_\varphi, \quad \left.\frac{d\mathbf e_\varphi}{dt}\right|_1 = \frac{d\mathbf e_\varphi}{d\varphi}\,\frac{d\varphi}{dt} = \dot\varphi\left(-\cos\varphi\,\mathbf i_1 - \sin\varphi\,\mathbf j_1\right) = -\dot\varphi\,\mathbf e_r^P \quad &\text{(chain rule; $\mathbf i_1$, $\mathbf j_1$ constant in $S_1$)} \\
> \mathbf v_1^P &= a\dot\varphi\,\mathbf e_\varphi, \quad \mathbf a_1^P = a\ddot\varphi\,\mathbf e_\varphi + a\dot\varphi\left(-\dot\varphi\,\mathbf e_r^P\right) = a\ddot\varphi\,\mathbf e_\varphi - a\dot\varphi^2\,\mathbf e_r^P \quad &\text{(product rule)} \\
> \mathbf v_1^Q &= 2a\dot\theta\,\mathbf e_\theta, \quad \mathbf a_1^Q = 2a\ddot\theta\,\mathbf e_\theta - 2a\dot\theta^2\,\mathbf e_r^Q \quad &\text{(the same with $2a$ and $\theta$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_1^P = -a\dot\varphi^2\,\mathbf e_r^P + a\ddot\varphi\,\mathbf e_\varphi, \qquad \mathbf a_1^Q = -2a\dot\theta^2\,\mathbf e_r^Q + 2a\ddot\theta\,\mathbf e_\theta}$$
>
> **Units:** $[a\dot\varphi^2] = [a\ddot\varphi] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** circular motions about $O$ in the plane: a centripetal part towards $O$ and a tangential part along each wire.

> [!derivation] Absolute acceleration: transport and Coriolis terms as they arise
> **Law:** time derivative in $S_0$ of a position written in the turning basis; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> Both particles stay in the plane of the wires, so their positions are $x_1\,\mathbf i_1 + y_1\,\mathbf j_1$; the time derivatives of the components are the components of the relative velocity.
>
> $$\begin{aligned}
> \mathbf v_0 &= \dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + x_1\left(-\Omega\,\mathbf k_1\right) = \mathbf v_1 - \Omega x_1\,\mathbf k_1 \quad &\text{(product rule; derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> \left.\frac{d\mathbf v_1}{dt}\right|_0 &= \ddot x_1\,\mathbf i_1 + \ddot y_1\,\mathbf j_1 + \dot x_1\left(-\Omega\,\mathbf k_1\right) = \mathbf a_1 - \Omega\dot x_1\,\mathbf k_1 \quad &\text{(product rule; the basis turns inside $\mathbf v_1$)} \\
> \left.\frac{d}{dt}\right|_0\left(-\Omega x_1\,\mathbf k_1\right) &= -\Omega\dot x_1\,\mathbf k_1 - \Omega x_1\,\Omega\,\mathbf i_1 \quad &\text{(product rule; derivative of $\mathbf k_1$)} \\
> \mathbf a_0 &= \mathbf a_1 - 2\Omega\dot x_1\,\mathbf k_1 - \Omega^2x_1\,\mathbf i_1 \quad &\text{(Coriolis: the two equal terms; centripetal: the last)} \\
> P:&\quad x_1 = a\cos\varphi, \ \dot x_1 = -a\dot\varphi\sin\varphi \;\Rightarrow\; -2\Omega\dot x_1\,\mathbf k_1 = 2\Omega a\dot\varphi\sin\varphi\,\mathbf k_1, \ -\Omega^2x_1\,\mathbf i_1 = -\Omega^2a\cos\varphi\,\mathbf i_1 \quad &\text{(chain rule)} \\
> Q:&\quad x_1 = 2a\cos\theta, \ \dot x_1 = -2a\dot\theta\sin\theta \;\Rightarrow\; -2\Omega\dot x_1\,\mathbf k_1 = 4\Omega a\dot\theta\sin\theta\,\mathbf k_1, \ -\Omega^2x_1\,\mathbf i_1 = -2\Omega^2a\cos\theta\,\mathbf i_1 \quad &\text{(chain rule)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = \mathbf a_1^P - \Omega^2a\cos\varphi\,\mathbf i_1 + 2\Omega a\dot\varphi\sin\varphi\,\mathbf k_1, \qquad \mathbf a_0^Q = \mathbf a_1^Q - 2\Omega^2a\cos\theta\,\mathbf i_1 + 4\Omega a\dot\theta\sin\theta\,\mathbf k_1}$$
>
> **Units:** $[\Omega^2a] = [\Omega a\dot\varphi] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the centripetal term points horizontally towards the axis, along minus $\mathbf i_1$ for a particle on the side of positive $x_1$; the Coriolis term is normal to the plane of the wires.

### Forces and Equations of Motion

![[attachments/EM-SOL/p47-fbd.svg]]

#### (b) Reaction forces

> [!derivation] Components of the reactions
> **Law:** a smooth wire exerts no force along its tangent; one reaction component per constraint
> **Source:** Notes.pdf, Eq. 6.13; [Lecture 3, Slide 14]; Problems.pdf, p. 32
>
> The tangent of the wire of $P$ is $\mathbf e_\varphi$ and that of $Q$ is $\mathbf e_\theta$; the plane normal to each tangent is spanned by the radial vector and $\mathbf k_1$.
>
> $$\begin{aligned}
> \mathbf N^P\cdot\mathbf e_\varphi &= 0 \;\Rightarrow\; \mathbf N^P = N_1\,\mathbf e_r^P + N_2\,\mathbf k_1 \quad &\text{(smooth wire of radius $a$)} \\
> \mathbf N^Q\cdot\mathbf e_\theta &= 0 \;\Rightarrow\; \mathbf N^Q = N_3\,\mathbf e_r^Q + N_4\,\mathbf k_1 \quad &\text{(smooth wire of radius $2a$)}
> \end{aligned}$$
>
> $$\boxed{4 \text{ independent components: } \mathbf N^P = N_1\,\mathbf e_r^P + N_2\,\mathbf k_1, \quad \mathbf N^Q = N_3\,\mathbf e_r^Q + N_4\,\mathbf k_1}$$
>
> **Units:** $[N_i] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** as many unknown components as constraints; each reaction lies in the plane normal to its wire.

#### (d) Applied forces

> [!derivation] Weights and mutual repulsion in the polar bases
> **Law:** uniform weight; repulsion along the line of the particles, proportional to the distance, action and reaction
> **Source:** Problems.pdf, p. 32
>
> $$\begin{aligned}
> \mathbf W^P &= -mg\,\mathbf j_1 = -mg\sin\varphi\,\mathbf e_r^P - mg\cos\varphi\,\mathbf e_\varphi, \quad \mathbf W^Q = -mg\sin\theta\,\mathbf e_r^Q - mg\cos\theta\,\mathbf e_\theta \quad &\text{($\mathbf j_1$ in each polar basis)} \\
> \overrightarrow{QP} &= a\,\mathbf e_r^P - 2a\,\mathbf e_r^Q = a\left(\cos\varphi - 2\cos\theta\right)\mathbf i_1 + a\left(\sin\varphi - 2\sin\theta\right)\mathbf j_1 \quad &\text{(positions)} \\
> \mathbf F_k^P &= k\,\overrightarrow{QP} = ka\left[1 - 2\cos\left(\varphi - \theta\right)\right]\mathbf e_r^P + 2ka\sin\left(\varphi - \theta\right)\mathbf e_\varphi \quad &\text{(dot products with $\mathbf e_r^P$, $\mathbf e_\varphi$)} \\
> \mathbf F_k^Q &= k\,\overrightarrow{PQ} = ka\left[2 - \cos\left(\varphi - \theta\right)\right]\mathbf e_r^Q - ka\sin\left(\varphi - \theta\right)\mathbf e_\theta \quad &\text{(dot products with $\mathbf e_r^Q$, $\mathbf e_\theta$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf F^P = -mg\,\mathbf j_1 + k\left(\mathbf r_1^P - \mathbf r_1^Q\right) = \left[-mg\sin\varphi + ka\left(1 - 2\cos\left(\varphi - \theta\right)\right)\right]\mathbf e_r^P + \left[-mg\cos\varphi + 2ka\sin\left(\varphi - \theta\right)\right]\mathbf e_\varphi \cr \mathbf F^Q = -mg\,\mathbf j_1 + k\left(\mathbf r_1^Q - \mathbf r_1^P\right) = \left[-mg\sin\theta + ka\left(2 - \cos\left(\varphi - \theta\right)\right)\right]\mathbf e_r^Q + \left[-mg\cos\theta - ka\sin\left(\varphi - \theta\right)\right]\mathbf e_\theta \end{gathered}}$$
>
> **Units:** $[mg] = [ka] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the applied forces lie in the plane of the wires; the tangential part of the repulsion on $P$ is largest when the two radii are perpendicular, and its radial part is then $ka$, outwards; the radial part vanishes and changes sign where the cosine of the angle between the radii is one half.

#### (e) Inertia forces seen from S1

> [!derivation] Centrifugal and Coriolis forces
> **Law:** inertia forces of a non-inertial frame, the terms of the composition box times minus the mass
> **Source:** Notes.pdf, Eq. 4.62; [Lecture 5, Slide 28]; [Lecture 5, Slide 30]
>
> $$\begin{aligned}
> \mathbf F_A &= -m\,\mathbf a_0^O = \mathbf 0, \quad \mathbf F_E = -m\,\boldsymbol\alpha_{10}\times\mathbf r_1 = \mathbf 0 \quad &\text{($O$ fixed; $\Omega$ constant)} \\
> \mathbf F_C^P &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = m\Omega^2a\cos\varphi\,\mathbf i_1 = m\Omega^2a\cos\varphi\left(\cos\varphi\,\mathbf e_r^P - \sin\varphi\,\mathbf e_\varphi\right) \quad &\text{(centripetal term times $-m$; $\mathbf i_1$ in the polar basis)} \\
> \mathbf F_C^Q &= 2m\Omega^2a\cos\theta\,\mathbf i_1 = 2m\Omega^2a\cos\theta\left(\cos\theta\,\mathbf e_r^Q - \sin\theta\,\mathbf e_\theta\right) \quad &\text{(the same for $Q$)} \\
> \mathbf F_{COR}^P &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = -2m\Omega a\dot\varphi\sin\varphi\,\mathbf k_1, \quad \mathbf F_{COR}^Q = -4m\Omega a\dot\theta\sin\theta\,\mathbf k_1 \quad &\text{(Coriolis term times $-m$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf F_C^P = m\Omega^2a\cos\varphi\,\mathbf i_1, \quad \mathbf F_C^Q = 2m\Omega^2a\cos\theta\,\mathbf i_1, \cr \mathbf F_{COR}^P = -2m\Omega a\dot\varphi\sin\varphi\,\mathbf k_1, \quad \mathbf F_{COR}^Q = -4m\Omega a\dot\theta\sin\theta\,\mathbf k_1 \end{gathered}}$$
>
> **Units:** $[m\Omega^2a] = [m\Omega a\dot\varphi] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the centrifugal force pushes each particle horizontally away from the vertical axis; the Coriolis force is normal to the plane of the wires, so only the reactions $N_2$ and $N_4$ can balance it.

#### (f) Equations of motion free of other unknowns

> [!derivation] Newton's second law in S1 projected on the polar bases
> **Law:** $m\,\mathbf a_1 = \mathbf F + \mathbf N + \mathbf F_i$ for each particle; the tangential projections are free of the reactions and of the Coriolis forces
> **Source:** Notes.pdf, Eq. 4.63; [Lecture 5, Slide 28]; Problems.pdf, p. 32
>
> $$\begin{aligned}
> P,\ \mathbf e_\varphi:&\quad ma\ddot\varphi = -mg\cos\varphi + 2ka\sin\left(\varphi - \theta\right) - m\Omega^2a\sin\varphi\cos\varphi \quad &\text{(weight, repulsion, centrifugal)} \\
> Q,\ \mathbf e_\theta:&\quad 2ma\ddot\theta = -mg\cos\theta - ka\sin\left(\varphi - \theta\right) - 2m\Omega^2a\sin\theta\cos\theta \quad &\text{(weight, repulsion, centrifugal)} \\
> P,\ \mathbf e_r^P:&\quad -ma\dot\varphi^2 = N_1 - mg\sin\varphi + ka\left[1 - 2\cos\left(\varphi - \theta\right)\right] + m\Omega^2a\cos^2\varphi \quad &\text{(with the reaction $N_1$)} \\
> P,\ \mathbf k_1:&\quad 0 = N_2 - 2m\Omega a\dot\varphi\sin\varphi \quad &\text{(reaction and Coriolis)} \\
> Q,\ \mathbf e_r^Q:&\quad -2ma\dot\theta^2 = N_3 - mg\sin\theta + ka\left[2 - \cos\left(\varphi - \theta\right)\right] + 2m\Omega^2a\cos^2\theta \quad &\text{(with the reaction $N_3$)} \\
> Q,\ \mathbf k_1:&\quad 0 = N_4 - 4m\Omega a\dot\theta\sin\theta \quad &\text{(reaction and Coriolis)}
> \end{aligned}$$
>
> $$\boxed{\ddot\varphi = -\frac{g}{a}\cos\varphi + \frac{2k}{m}\sin\left(\varphi - \theta\right) - \Omega^2\sin\varphi\cos\varphi, \qquad \ddot\theta = -\frac{g}{2a}\cos\theta - \frac{k}{2m}\sin\left(\varphi - \theta\right) - \Omega^2\sin\theta\cos\theta}$$
>
> **Units:** $[g/a] = [k/m] = [\Omega^2] = [\ddot\varphi] = [\mathrm T^{-2}]$
> **Meaning:** six scalar equations for six unknowns; the two tangential ones are a closed system for the two angles, coupled through the repulsion.

#### (g) Reactions as functions of time

> [!derivation] The four remaining projections solved for the reactions
> **Law:** the radial and normal projections of part (f), with the angles known
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 32
>
> $$\begin{aligned}
> N_1 &= -ma\dot\varphi^2 + mg\sin\varphi - ka\left[1 - 2\cos\left(\varphi - \theta\right)\right] - m\Omega^2a\cos^2\varphi \quad &\text{($\mathbf e_r^P$ equation)} \\
> N_2 &= 2m\Omega a\dot\varphi\sin\varphi \quad &\text{($\mathbf k_1$ equation of $P$)} \\
> N_3 &= -2ma\dot\theta^2 + mg\sin\theta - ka\left[2 - \cos\left(\varphi - \theta\right)\right] - 2m\Omega^2a\cos^2\theta \quad &\text{($\mathbf e_r^Q$ equation)} \\
> N_4 &= 4m\Omega a\dot\theta\sin\theta \quad &\text{($\mathbf k_1$ equation of $Q$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf N^P(t) = \left\{-ma\dot\varphi^2 + mg\sin\varphi - ka\left[1 - 2\cos\left(\varphi - \theta\right)\right] - m\Omega^2a\cos^2\varphi\right\}\mathbf e_r^P + 2m\Omega a\dot\varphi\sin\varphi\,\mathbf k_1 \cr \mathbf N^Q(t) = \left\{-2ma\dot\theta^2 + mg\sin\theta - ka\left[2 - \cos\left(\varphi - \theta\right)\right] - 2m\Omega^2a\cos^2\theta\right\}\mathbf e_r^Q + 4m\Omega a\dot\theta\sin\theta\,\mathbf k_1 \end{gathered}}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** with the solution of part (f) substituted, each reaction is an explicit function of time; the components normal to the plane come only from the Coriolis forces. Each out-of-plane component changes sign if the rotation sense of $\Omega$ is reversed, and also changes sign with the angular rate or the sine of the angle; in particular, for $\theta$ in $(-\pi, 0)$ with positive $\Omega$ and positive rate of $\theta$, $N_4$ is negative and points along minus $\mathbf k_1$.

### Answers and Checks

#### (h) Mechanical energy in S1

> [!derivation] Why the energy in S1 is conserved, and its expression
> **Law:** power of each force on the relative velocity; potentials of the weights, the repulsion and the centrifugal forces
> **Source:** Notes.pdf, Eq. 4.14; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> Two reasons. First, the forces that do no work in $S_1$: the reactions (the wires are at rest in $S_1$ and smooth, so each reaction is normal to the relative velocity), the Coriolis forces (normal to the relative velocities), and the origin and Euler forces, which vanish. Second, the forces that work have potentials of the positions in $S_1$: the weights, constant in $S_1$ because $\mathbf j_1$ is the fixed vertical; the repulsion, which depends only on $\overrightarrow{PQ}$ (its potential has a minus sign because the force pushes the particles apart); and the centrifugal forces, because the rate is constant and the axis fixed. A point of the plane is at the distance of its $x_1$ coordinate from the axis $Oy_1$.
>
> $$\begin{aligned}
> \mathbf N^P\cdot\mathbf v_1^P &= \left(N_1\,\mathbf e_r^P + N_2\,\mathbf k_1\right)\cdot a\dot\varphi\,\mathbf e_\varphi = 0, \quad \mathbf F_{COR}^P\cdot\mathbf v_1^P = -2m\Omega a^2\dot\varphi^2\sin\varphi\,\mathbf k_1\cdot\mathbf e_\varphi = 0 \quad &\text{(no power; the same for $Q$)} \\
> \left|\overrightarrow{PQ}\right|^2 &= a^2 + 4a^2 - 4a^2\,\mathbf e_r^P\cdot\mathbf e_r^Q = 5a^2 - 4a^2\cos\left(\varphi - \theta\right) \quad &\text{(square of the difference)} \\
> V_1 &= mga\sin\varphi + 2mga\sin\theta - \tfrac12 k\left|\overrightarrow{PQ}\right|^2 - \tfrac12 m\Omega^2a^2\cos^2\varphi - \tfrac12 m\Omega^2\left(2a\cos\theta\right)^2 \quad &\text{(Eq. 4.14; Slide 30)} \\
> &= mga\left(\sin\varphi + 2\sin\theta\right) + 2ka^2\cos\left(\varphi - \theta\right) - \tfrac12 m\Omega^2a^2\left(\cos^2\varphi + 4\cos^2\theta\right) - \tfrac52 ka^2 \quad &\text{(expanded)} \\
> T_1 &= \tfrac12 m\left(a\dot\varphi\right)^2 + \tfrac12 m\left(2a\dot\theta\right)^2 = \tfrac12 ma^2\left(\dot\varphi^2 + 4\dot\theta^2\right) \quad &\text{(relative velocities)} \\
> \frac{d}{dt}\left(T_1 + V_1\right) &= ma^2\dot\varphi\ddot\varphi + 4ma^2\dot\theta\ddot\theta + mga\left(\cos\varphi\,\dot\varphi + 2\cos\theta\,\dot\theta\right) - 2ka^2\sin\left(\varphi - \theta\right)\left(\dot\varphi - \dot\theta\right) + m\Omega^2a^2\left(\cos\varphi\sin\varphi\,\dot\varphi + 4\cos\theta\sin\theta\,\dot\theta\right) \quad &\text{(chain rule on each term)} \\
> &= a\dot\varphi\left[ma\ddot\varphi + mg\cos\varphi - 2ka\sin\left(\varphi - \theta\right) + m\Omega^2a\sin\varphi\cos\varphi\right] + 2a\dot\theta\left[2ma\ddot\theta + mg\cos\theta + ka\sin\left(\varphi - \theta\right) + 2m\Omega^2a\sin\theta\cos\theta\right] = 0 \quad &\text{(grouped; both brackets vanish by part (f))}
> \end{aligned}$$
>
> $$\boxed{\text{yes:}\quad \frac12 ma^2\left(\dot\varphi^2 + 4\dot\theta^2\right) + mga\left(\sin\varphi + 2\sin\theta\right) + 2ka^2\cos\left(\varphi - \theta\right) - \frac12 m\Omega^2a^2\left(\cos^2\varphi + 4\cos^2\theta\right) = E_1 = \text{const}}$$
>
> **Units:** $[ma^2\dot\varphi^2] = [mga] = [ka^2] = [m\Omega^2a^2] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the energy of the relative motion is a first integral; the constant term of the repulsion potential is dropped, and the constant is fixed by initial conditions, which the statement does not give.

#### (i) Parameters for the equilibrium at 30 and minus 60 degrees

> [!derivation] Relative equilibrium conditions
> **Law:** constant coordinates in $S_1$, so the rates and accelerations vanish in the two equations of part (f)
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6; Problems.pdf, p. 32
>
> The first equation of part (f) is multiplied by $a/g$ and the second by $2a/g$, which brings in the two parameters.
>
> $$\begin{aligned}
> 0 &= -\cos\varphi + 2\alpha\sin\left(\varphi - \theta\right) - \beta\sin\varphi\cos\varphi, \quad 0 = -\cos\theta - \alpha\sin\left(\varphi - \theta\right) - 2\beta\sin\theta\cos\theta \quad &\text{(rates zero; $\alpha = ka/(mg)$, $\beta = a\Omega^2/g$)} \\
> \varphi - \theta &= 30^\circ - \left(-60^\circ\right) = 90^\circ, \quad \sin 90^\circ = 1 \quad &\text{(the two radii are perpendicular)} \\
> 0 &= -\frac{\sqrt3}{2} + 2\alpha - \frac{\sqrt3}{4}\,\beta \quad &\text{($\cos 30^\circ = \tfrac{\sqrt3}{2}$, $\sin 30^\circ = \tfrac12$)} \\
> 0 &= -\frac12 - \alpha + \frac{\sqrt3}{2}\,\beta \quad &\text{($\cos(-60^\circ) = \tfrac12$, $\sin(-60^\circ) = -\tfrac{\sqrt3}{2}$, so $-2\beta\sin\theta\cos\theta = \tfrac{\sqrt3}{2}\beta$)} \\
> \alpha &= \frac{\sqrt3}{2}\,\beta - \frac12 \quad &\text{(second equation)} \\
> 0 &= -\frac{\sqrt3}{2} + \sqrt3\,\beta - 1 - \frac{\sqrt3}{4}\,\beta \;\Rightarrow\; \frac{3\sqrt3}{4}\,\beta = \frac{2 + \sqrt3}{2} \quad &\text{(substituted in the first)} \\
> \beta &= \frac{2\left(2 + \sqrt3\right)}{3\sqrt3} = \frac{6 + 4\sqrt3}{9} = 1.43647 \quad &\text{(rationalised: times $\sqrt3/\sqrt3$)} \\
> \alpha &= \frac{\sqrt3}{2}\cdot\frac{6 + 4\sqrt3}{9} - \frac12 = \frac{6\sqrt3 + 12 - 9}{18} = \frac{1 + 2\sqrt3}{6} = 0.74402 \quad &\text{(back-substituted)} \\
> -\frac{\sqrt3}{2} + 2\left(0.74402\right) - \frac{\sqrt3}{4}\left(1.43647\right) &= -0.86603 + 1.48804 - 0.62201 = 0.00000 \quad &\text{(numerical check of the first equation)}
> \end{aligned}$$
>
> $$\boxed{\alpha = \frac{ka}{mg} = \frac{1 + 2\sqrt3}{6} \approx 0.744, \qquad \beta = \frac{a\Omega^2}{g} = \frac{6 + 4\sqrt3}{9} \approx 1.4365}$$
>
> **Units:** $[ka/(mg)] = [a\Omega^2/g] = [1]$
> **Meaning:** both values are positive, so the configuration can be an equilibrium. Along the wire of $P$ the repulsion pushes it towards larger angles, while its weight and the centrifugal force (towards the horizontal, away from the axis) push it back; along the wire of $Q$ the weight and the repulsion push it towards more negative angles and the centrifugal force pulls it back towards the horizontal.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Degrees of freedom | 2 ($\varphi$, $\theta$) |
| (b) Reactions | answered under Forces and Equations of Motion, after part (c): 4 independent components: $\mathbf N^P = N_1\,\mathbf e_r^P + N_2\,\mathbf k_1$, $\mathbf N^Q = N_3\,\mathbf e_r^Q + N_4\,\mathbf k_1$ |
| (c) Relative accelerations | answered under Kinematics, before part (b): $\mathbf a_1^P = a\ddot\varphi\,\mathbf e_\varphi - a\dot\varphi^2\,\mathbf e_r^P$, $\mathbf a_1^Q = 2a\ddot\theta\,\mathbf e_\theta - 2a\dot\theta^2\,\mathbf e_r^Q$, with $\mathbf e_r^P = \cos\varphi\,\mathbf i_1 + \sin\varphi\,\mathbf j_1$, $\mathbf e_\varphi = -\sin\varphi\,\mathbf i_1 + \cos\varphi\,\mathbf j_1$ (same with $\theta$) |
| (d) Applied forces | $-mg\,\mathbf j_1 + k(\mathbf r_1^P - \mathbf r_1^Q)$ on $P$ and $-mg\,\mathbf j_1 + k(\mathbf r_1^Q - \mathbf r_1^P)$ on $Q$, in polar components as boxed in part (d) |
| (e) Inertia forces | $\mathbf F_C^P = m\Omega^2a\cos\varphi\,\mathbf i_1$, $\mathbf F_C^Q = 2m\Omega^2a\cos\theta\,\mathbf i_1$, $\mathbf F_{COR}^P = -2m\Omega a\dot\varphi\sin\varphi\,\mathbf k_1$, $\mathbf F_{COR}^Q = -4m\Omega a\dot\theta\sin\theta\,\mathbf k_1$; origin and Euler forces zero (opposite sense of rotation: Coriolis forces change sign) |
| (f) Equations of motion | $\ddot\varphi = -(g/a)\cos\varphi + (2k/m)\sin(\varphi - \theta) - \Omega^2\sin\varphi\cos\varphi$; $\ddot\theta = -(g/2a)\cos\theta - (k/2m)\sin(\varphi - \theta) - \Omega^2\sin\theta\cos\theta$ |
| (g) Reactions | $N_1$, $N_3$ as boxed in part (g); $N_2 = 2m\Omega a\dot\varphi\sin\varphi$, $N_4 = 4m\Omega a\dot\theta\sin\theta$ (opposite sense of rotation: $N_2$, $N_4$ change sign) |
| (h) Energy in $S_1$ | conserved: $\frac12 ma^2(\dot\varphi^2 + 4\dot\theta^2) + mga(\sin\varphi + 2\sin\theta) + 2ka^2\cos(\varphi - \theta) - \frac12 m\Omega^2a^2(\cos^2\varphi + 4\cos^2\theta) = \text{const}$ |
| (i) Parameters | $\alpha = (1 + 2\sqrt3)/6 \approx 0.744$, $\beta = (6 + 4\sqrt3)/9 \approx 1.4365$ |

**Check against the official key:** Problems.pdf, p. 76 prints only the final quantities of part (i), 0.744 and 1.4365; the exact values of the box, 0.74402 and 1.43647, round to them. The other parts have no key; the energy is checked against the equations of motion in part (h), and the limiting cases follow.

> [!derivation] Limiting cases
> **Law:** the equations of part (f) and the reactions of part (g) at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> \Omega \to 0:\quad N_2 &= N_4 = 0, \quad \ddot\varphi = -\frac{g}{a}\cos\varphi + \frac{2k}{m}\sin\left(\varphi - \theta\right) \quad &\text{(fixed vertical wires)} \\
> k \to 0:\quad \ddot\varphi &= -\frac{g}{a}\cos\varphi - \Omega^2\sin\varphi\cos\varphi \quad &\text{(two independent beads on spinning circles)} \\
> k \to 0, \ \varphi = -\tfrac{\pi}{2}:\quad \ddot\varphi &= -\frac{g}{a}\cdot 0 - \Omega^2\left(-1\right)\cdot 0 = 0 \quad &\text{(the lowest point is an equilibrium)}
> \end{aligned}$$
>
> $$\boxed{\text{with no rotation the wires carry no load normal to the plane; with no repulsion the particles move independently}}$$
>
> **Units:** $[\mathrm T^{-2}]$
> **Meaning:** the Coriolis forces only load the wires; they never enter the equations of motion or the energy.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Relative equilibrium φ = 30°, θ = −60° of the two particles (Problem 47)", "intro": "Unit values a = 1 m, m = 1 kg, g = 9.81 m/s², with the parameters of part (i), α = (1 + 2√3)/6 and β = (6 + 4√3)/9, so k = 7.299 N/m and Ω = 3.754 rad/s. The vertical k0 of the view is the axis Oy0 = Oy1 of the statement, and the plane of the wires is the plane of i1 and k1, turning with the frame slider Ωt. The hoop is the inner wire of radius a and the dot P is P; the slider q is φ + 90° (q is measured from the lowest point). The outer wire of radius 2a is not drawn; the blue arrow from O ends at Q, held at θ = −60°. The default is the equilibrium of part (i), φ = 30°, where both relative accelerations vanish; moving q shows the unbalanced φ̈ and θ̈ with Q held.", "params": {"wire": "hoop", "R": 1.0, "e": 0, "hgt": 0, "Omega": 3.753896845, "qdot": 0, "extent": 2.4, "g": 9.81, "m": 1.0, "a": 1.0, "kk": 7.298806141, "th": -1.047197551197}, "defaults": {"psi": 0, "q": 120}, "sliders": {"psi": {"label": "Angle of the plane Ωt"}, "q": {"label": "Hoop angle q = φ + 90°"}}, "readouts": [{"label": "Angle φ of P, q − 90°", "expr": "deg((q - pi/2))", "unit": "deg", "digits": 1}, {"label": "(f) φ̈ at relative rest, −(g/a) cos φ + (2k/m) sin(φ − θ) − Ω² sin φ cos φ", "expr": "-(g/a)*cos((q - pi/2)) + (2*kk/m)*sin((q - pi/2) - th) - Omega^2*sin((q - pi/2))*cos((q - pi/2))", "unit": "rad/s²", "digits": 4}, {"label": "(f) θ̈ at relative rest, −(g/2a) cos θ − (k/2m) sin(φ − θ) − Ω² sin θ cos θ", "expr": "-(g/(2*a))*cos(th) - (kk/(2*m))*sin((q - pi/2) - th) - Omega^2*sin(th)*cos(th)", "unit": "rad/s²", "digits": 4}, {"label": "(i) α = ka/(mg) = (1 + 2√3)/6", "expr": "kk*a/(m*g)", "unit": "", "digits": 5}, {"label": "(i) β = aΩ²/g = (6 + 4√3)/9", "expr": "a*Omega^2/g", "unit": "", "digits": 5}, {"label": "(g) N1 at relative rest, mg sin φ − ka[1 − 2 cos(φ − θ)] − mΩ²a cos²φ", "expr": "m*g*sin((q - pi/2)) - kk*a*(1 - 2*cos((q - pi/2) - th)) - m*Omega^2*a*cos((q - pi/2))^2", "unit": "N", "digits": 4}, {"label": "(g) N3 at relative rest, mg sin θ − ka[2 − cos(φ − θ)] − 2mΩ²a cos²θ", "expr": "m*g*sin(th) - kk*a*(2 - cos((q - pi/2) - th)) - 2*m*Omega^2*a*cos(th)^2", "unit": "N", "digits": 4}, {"label": "(h) Potential part of E1, mga(sin φ + 2 sin θ) + 2ka² cos(φ − θ) − ½mΩ²a²(cos²φ + 4 cos²θ)", "expr": "m*g*a*(sin((q - pi/2)) + 2*sin(th)) + 2*kk*a^2*cos((q - pi/2) - th) - 0.5*m*Omega^2*a^2*(cos((q - pi/2))^2 + 4*cos(th)^2)", "unit": "J", "digits": 4}], "vectors": [{"label": "Q", "at": ["0", "0", "0"], "comp": ["2*a*cos(th)*cos(psi)", "2*a*cos(th)*sin(psi)", "2*a*sin(th)"], "scale": 1, "cls": "m3-b1"}]}

---

