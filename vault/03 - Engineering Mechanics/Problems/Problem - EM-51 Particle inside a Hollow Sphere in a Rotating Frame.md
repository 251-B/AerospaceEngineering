---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-51
title: "Problem 51: Particle inside a Hollow Sphere in a Rotating Frame"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 51: Particle inside a Hollow Sphere in a Rotating Frame"
heading_solution: "Problem 51: Particle inside a Hollow Sphere in a Rotating Frame"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 51: Particle inside a Hollow Sphere in a Rotating Frame

## Statement

A heavy point particle $P$ of mass $m$ is constrained to move inside the surface of a hollow sphere of radius $R$ and center $C$ located at $\mathbf{r}_1^C = R(\mathbf{j}_1 + \mathbf{k}_1)$. The surface of the sphere is smooth. The reference frame $S_1$ shown in the figure is a non-inertial reference frame, because it rotates with a known angular velocity $\boldsymbol{\omega}_{10} = \Omega(t)\,\mathbf{k}_1$ with respect to inertial space. We introduce the two coordiantes [sic] $\theta$ and $\phi$ as shown in the figure, in order to characterize the configuration of $P$.

![[attachments/EM/T5-P51-figure.png]]
*Figure: Rotating frame S1 with axes i1, j1, k1, hollow sphere of centre C at R(j1+k1), particle P located by the angles theta and phi, angular velocity Omega(t) about k1 Source: Problems.pdf, p. 36.*

* **(a)** Give the expressions for the position, velocity, and acceleration vectors of $P$ with respect to $S_1$, as functions of $\theta$, $\phi$ and their derivatives. Remember that you may use any unit vectors in your solution, provided that you define them first.
* **(b)** Identify and write down all forces (actual and fictitious) on $P$ as seen from $S_1$.
* **(c)** Write down two differential equations for $\theta$ and $\phi$, free of any other unknowns.
* **(d)** Write down an expression for the reaction unknown. This expression may depend on $\theta, \dot{\theta}, \phi, \dot{\phi}$ and the known parameters of the problem. What is the mathematical condition for the particle to separate from the surface?
* **(e)** In the case that $\Omega = \text{const}$, determine and discuss the value of $\theta$, $\phi$ and the reaction unknown for the equilibrium configurations of $P$.


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ moves on the smooth inner surface of a hollow sphere of radius $R$ whose centre $C$ is at $R(\mathbf j_1 + \mathbf k_1)$ in the frame $S_1$. $S_1$ is not inertial: it turns with the known angular velocity $\Omega(t)\,\mathbf k_1$ (Problems.pdf, p. 36). The statement asks for the position, velocity and acceleration in $S_1$, all the forces seen from $S_1$, two equations for $\theta$ and $\phi$, the reaction and the condition for the particle to leave the surface, and the equilibria when the rate is constant. The sphere is at rest in $S_1$, so the solution works there, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9; since the rate may change, the Euler force appears.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{A;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, with $A$ the origin of $S_1$ (on the axis of rotation) and $\mathbf k_0 = \mathbf k_1$ |
| Moving frame | $S_1 = \{A;\ \mathcal B_1\}$ of the figure, $\mathbf k_1$ vertical, up; it has turned the angle $\Psi(t)$ about $\mathbf k_0$, from $\mathbf i_0$ towards $\mathbf j_0$, whose rate of change is $\Omega$; $S_1$ and $S_0$ coincide when $\Psi$ is zero |
| Sphere | centre $C$, $\mathbf r_1^C = R(\mathbf j_1 + \mathbf k_1)$, radius $R$, fixed in $S_1$; it touches the axis of rotation at $R\,\mathbf k_1$ and the plane $z_1 = 0$ at $R\,\mathbf j_1$ |
| Bases at $P$ | horizontal unit vector $\mathbf e_h$ from $C$ towards the projection $P'$ of $P$ on the horizontal plane through $C$; spherical basis $\{\mathbf u_r, \mathbf u_\theta, \mathbf u_\phi\}$ (deduced below) |
| Coordinates | $\theta$, azimuth of $CP'$ measured at $C$ from the direction of $\mathbf i_1$ towards $\mathbf j_1$; $\phi$, elevation of $CP$ above the horizontal plane through $C$ |
| Data | $m$ [kg], $R$ [m], $g$ [m s$^{-2}$], $\Omega(t)$ [rad s$^{-1}$] and its derivative $\dot\Omega(t)$ [rad s$^{-2}$] |
| Unknowns | $\theta(t)$, $\phi(t)$ and the reaction $-N\,\mathbf u_r$ |
| Applied force | weight $-mg\,\mathbf k_1$ |
| Inertia forces (in $S_1$) | Euler, centrifugal and Coriolis; no origin term (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial; uniform gravity; $A$ fixed; smooth surface; $\Omega(t)$ known |
| Readings | (1) Read from the figure: $\theta$ is drawn in the horizontal plane through $C$ from the direction of $\mathbf i_1$ towards the side of $\mathbf j_1$, and $\phi$ from that plane upwards. If $\phi$ were the colatitude $\phi_c$ (measured from $\mathbf k_1$ downwards, the complement of $\phi$), the cosine and the sine of the angle would swap in every result, and every term linear in the rate or in the second derivative of the angle would change sign, because those of $\phi_c$ are minus those of $\phi$ and $\mathbf u_\phi$ reverses; the converted equations are in the Answers table. (2) The particle is inside the sphere and the statement asks when it separates, so the contact is read as one-sided: the reaction points towards $C$, written $-N\,\mathbf u_r$ with $N$ non-negative while in contact. For a contact that holds on both sides, every solution of part (e) would be admissible |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p51-top-view.svg]]

> [!derivation] Basis of S1: rotation by Psi about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf k_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf j_0$, the cross product of $\mathbf k_0$ and $\mathbf i_0$, points up the page; a positive rate turns $S_1$ counterclockwise in this view. $\mathbf i_1$ is $\mathbf i_0$ turned by $\Psi$: hypotenuse 1, adjacent leg $\cos\Psi$ along $\mathbf i_0$, opposite leg $\sin\Psi$ along plus $\mathbf j_0$. $\mathbf j_1$ is $\mathbf j_0$ turned by the same angle; the counterclockwise turn carries its tip to the left, so its opposite leg $\sin\Psi$ lies along minus $\mathbf i_0$ (the minus sign).
>
> $$\begin{aligned}
> \dot\Psi &= \Omega(t) \quad &\text{(definition of the angle turned: $\Psi$ is an antiderivative of the known rate)} \\
> \mathbf i_1 &= \cos\Psi\,\mathbf i_0 + \sin\Psi\,\mathbf j_0, \quad \mathbf j_1 = -\sin\Psi\,\mathbf i_0 + \cos\Psi\,\mathbf j_0, \quad \mathbf k_1 = \mathbf k_0 \quad &\text{(the two right triangles; axis)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\Psi\cos\Psi - \left(-\sin\Psi\right)\sin\Psi\right) = 1 \quad &\text{(expansion along the third row, cofactor sign $(-1)^{3+3}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\Psi + \sin^2\Psi = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = -\cos\Psi\sin\Psi + \sin\Psi\cos\Psi = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\Psi & -\sin\Psi & 0 \cr \sin\Psi & \cos\Psi & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[\Psi] = [1]$; $[\Omega] = [\mathrm{T^{-1}}]$
> **Meaning:** the orientation of $S_1$ is known at every instant because the rate is known; the rate of change of the angle is the given rate.

![[attachments/EM-SOL/p51-horizontal.svg]]

> [!derivation] The azimuth theta: horizontal plane through C
> **Law:** right triangle of the horizontal unit vector; tangent vector as its derivative
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.5; Problems.pdf, p. 36
>
> Seen from above ($\mathbf k_1$ out of the paper, ⊙), with $\mathbf i_1$ to the right and $\mathbf j_1$ up, the centre $C$ is at the distance $R$ from the axis of rotation, on the side of $\mathbf j_1$. The horizontal unit vector $\mathbf e_h$ at the azimuth $\theta$ is the hypotenuse of the shaded triangle: adjacent leg $\cos\theta$ along $\mathbf i_1$, opposite leg $\sin\theta$ along $\mathbf j_1$. $\mathbf u_\theta$ is $\mathbf e_h$ turned a further quarter turn counterclockwise, which carries its tip to the side of minus $\mathbf i_1$ (the minus sign).
>
> $$\begin{aligned}
> \mathbf e_h &= \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1 \quad &\text{(shaded triangle)} \\
> \mathbf u_\theta &= \frac{d\mathbf e_h}{d\theta} = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1 \quad &\text{($\tfrac{d}{d\theta}\cos\theta = -\sin\theta$, $\tfrac{d}{d\theta}\sin\theta = \cos\theta$)} \\
> \mathbf k_1\times\mathbf e_h &= \cos\theta\,\mathbf j_1 - \sin\theta\,\mathbf i_1 = \mathbf u_\theta, \quad \mathbf k_1\times\mathbf u_\theta = -\sin\theta\,\mathbf j_1 - \cos\theta\,\mathbf i_1 = -\mathbf e_h \quad &\text{($\mathbf k_1\times\mathbf i_1 = \mathbf j_1$, $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)} \\
> \mathbf i_1 &= \cos\theta\,\mathbf e_h - \sin\theta\,\mathbf u_\theta, \quad \mathbf j_1 = \sin\theta\,\mathbf e_h + \cos\theta\,\mathbf u_\theta \quad &\text{(projections)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_h = \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1, \qquad \mathbf u_\theta = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1}$$
>
> **Units:** $[\theta] = [1]$
> **Meaning:** $\mathbf e_h$ points from $C$ towards the projection $P'$; $\mathbf u_\theta$ is the horizontal direction in which $P$ moves when only $\theta$ grows.

![[attachments/EM-SOL/p51-vertical.svg]]

> [!derivation] The elevation phi: vertical plane through C and P, position and spherical basis
> **Law:** right triangle of the radius $CP$; vector sum of positions; determinant by cofactors
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 3.16; Problems.pdf, p. 36
>
> The vertical plane through $C$ that contains $\mathbf e_h$ is drawn with $\mathbf e_h$ to the right and $\mathbf k_1$ up; the cross product of $\mathbf e_h$ and $\mathbf k_1$ is minus $\mathbf u_\theta$, so $\mathbf u_\theta$ points into the paper (⊗). In the shaded right triangle the hypotenuse is $CP$, of length $R$; the leg adjacent to $\phi$ is $R\cos\phi$ along $\mathbf e_h$ (the distance $CP'$ of the horizontal view) and the opposite leg is $R\sin\phi$ along $\mathbf k_1$. $\mathbf u_\phi$ is $\mathbf u_r$ turned a quarter turn counterclockwise in this view, which carries its tip to the side of minus $\mathbf e_h$ (the minus sign). The usual spherical polar angle is measured from $\mathbf k_1$ downwards and equals a quarter turn minus $\phi$, so its sine is $\cos\phi$ and its cosine $\sin\phi$ (difference formulas). The distance that stays constant is $CP$, so the path goes from $A$ to $C$ and then to $P$. The determinant of the matrix whose columns are $\mathbf u_r$, $\mathbf u_\theta$, $\mathbf u_\phi$ is expanded along the third row, with the cofactor signs plus, minus, plus.
>
> $$\begin{aligned}
> \mathbf u_r &= \cos\phi\,\mathbf e_h + \sin\phi\,\mathbf k_1 = \cos\phi\cos\theta\,\mathbf i_1 + \cos\phi\sin\theta\,\mathbf j_1 + \sin\phi\,\mathbf k_1 \quad &\text{(shaded triangle; $\mathbf e_h$ in $\mathcal B_1$)} \\
> \mathbf u_\phi &= \frac{\partial\mathbf u_r}{\partial\phi} = -\sin\phi\,\mathbf e_h + \cos\phi\,\mathbf k_1 = -\sin\phi\cos\theta\,\mathbf i_1 - \sin\phi\sin\theta\,\mathbf j_1 + \cos\phi\,\mathbf k_1 \quad &\text{(derivative in $\phi$)} \\
> \frac{\partial\mathbf u_r}{\partial\theta} &= \cos\phi\,\frac{d\mathbf e_h}{d\theta} = \cos\phi\,\mathbf u_\theta \quad &\text{(derivative in $\theta$; length $\cos\phi$)} \\
> \det\left[\mathbf u_r\ \mathbf u_\theta\ \mathbf u_\phi\right] &= (+1)\sin\phi\left(\sin\phi\sin^2\theta + \sin\phi\cos^2\theta\right) + (-1)\cdot 0 + (+1)\cos\phi\left(\cos\phi\cos^2\theta + \cos\phi\sin^2\theta\right) = 1 \quad &\text{(third row; cofactor signs)} \\
> \mathbf u_r\cdot\mathbf u_\phi &= -\cos\phi\sin\phi + \sin\phi\cos\phi = 0, \quad \mathbf u_r\cdot\mathbf u_\theta = \mathbf u_\phi\cdot\mathbf u_\theta = 0 \quad &\text{(orthogonality)} \\
> \mathbf e_h &= \cos\phi\,\mathbf u_r - \sin\phi\,\mathbf u_\phi, \quad \mathbf k_1 = \sin\phi\,\mathbf u_r + \cos\phi\,\mathbf u_\phi \quad &\text{(projections)} \\
> \mathbf r_1^P &= \overrightarrow{AC} + \overrightarrow{CP} = R\left(\mathbf j_1 + \mathbf k_1\right) + R\,\mathbf u_r \quad &\text{(Eq. 3.16 with the origin $A$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_1^P = R\cos\phi\cos\theta\,\mathbf i_1 + R\left(1 + \cos\phi\sin\theta\right)\mathbf j_1 + R\left(1 + \sin\phi\right)\mathbf k_1, \cr \mathbf u_r = \cos\phi\cos\theta\,\mathbf i_1 + \cos\phi\sin\theta\,\mathbf j_1 + \sin\phi\,\mathbf k_1, \quad \mathbf u_\theta = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1, \quad \mathbf u_\phi = -\sin\phi\cos\theta\,\mathbf i_1 - \sin\phi\sin\theta\,\mathbf j_1 + \cos\phi\,\mathbf k_1 \end{gathered}}$$
>
> **Units:** $[R] = [\mathrm L]$; the unit vectors $[1]$
> **Meaning:** a right-handed orthonormal basis at $P$; $\mathbf u_r$ points from $C$ to $P$, the outward normal of the sphere. The poles of the coordinates, where the cosine of $\phi$ vanishes, are the top and bottom points of the sphere.

### Kinematics

> [!derivation] Motion of S1 and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; angular acceleration; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \Omega(t)\,\mathbf k_1, \quad \mathbf v_0^A = \mathbf a_0^A = \mathbf 0 \quad &\text{(rotation about the fixed vertical; $A$ fixed)} \\
> \boldsymbol\alpha_{10} &= \left.\frac{d\boldsymbol\omega_{10}}{dt}\right|_0 = \dot\Omega\,\mathbf k_1 + \Omega\left.\frac{d\mathbf k_1}{dt}\right|_0 = \dot\Omega\,\mathbf k_1 \quad &\text{(product rule; $\mathbf k_1$ does not turn)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \Omega\,\mathbf k_1\times\mathbf i_1 = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \Omega\,\mathbf k_1\times\mathbf j_1 = -\Omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(\cos\Psi\,\mathbf i_0 + \sin\Psi\,\mathbf j_0\right) &= \frac{d\Psi}{dt}\left(-\sin\Psi\,\mathbf i_0 + \cos\Psi\,\mathbf j_0\right) = \Omega\,\mathbf j_1 \quad &\text{(check: chain rule on $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \Omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \dot\Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\Omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0}$$
>
> **Units:** $[\Omega] = [\mathrm T^{-1}]$; $[\dot\Omega] = [\mathrm T^{-2}]$
> **Meaning:** the angular acceleration is along the fixed axis and vanishes only when the rate is constant.

#### (a) Position, velocity and acceleration of P in S1

> [!derivation] Derivatives of the spherical basis and relative kinematics
> **Law:** time derivatives in $S_1$; chain rule through $\theta(t)$ and $\phi(t)$; product rule
> **Source:** Notes.pdf, Eq. 3.16; Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Problems.pdf, p. 36
>
> $\mathbf r_1^C$ and $\mathbf k_1$ are constant in $S_1$; $\mathbf e_h$ and the spherical vectors change only through the two angles.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf u_r}{dt}\right|_1 &= \frac{\partial\mathbf u_r}{\partial\theta}\dot\theta + \frac{\partial\mathbf u_r}{\partial\phi}\dot\phi = \dot\theta\cos\phi\,\mathbf u_\theta + \dot\phi\,\mathbf u_\phi \quad &\text{(chain rule)} \\
> \left.\frac{d\mathbf u_\theta}{dt}\right|_1 &= \frac{d\mathbf u_\theta}{d\theta}\dot\theta = -\dot\theta\,\mathbf e_h = -\dot\theta\cos\phi\,\mathbf u_r + \dot\theta\sin\phi\,\mathbf u_\phi \quad &\text{(chain rule; $\mathbf e_h$ in the spherical basis)} \\
> \left.\frac{d\mathbf u_\phi}{dt}\right|_1 &= -\dot\phi\cos\phi\,\mathbf e_h - \sin\phi\,\dot\theta\,\mathbf u_\theta - \dot\phi\sin\phi\,\mathbf k_1 = -\dot\phi\,\mathbf u_r - \dot\theta\sin\phi\,\mathbf u_\theta \quad &\text{(product and chain rules on $-\sin\phi\,\mathbf e_h + \cos\phi\,\mathbf k_1$)} \\
> \mathbf v_1^P &= R\left.\frac{d\mathbf u_r}{dt}\right|_1 = R\dot\theta\cos\phi\,\mathbf u_\theta + R\dot\phi\,\mathbf u_\phi \quad &\text{($\mathbf r_1^C$ constant)} \\
> \frac{d}{dt}\left(R\dot\theta\cos\phi\,\mathbf u_\theta\right) &= R\left(\ddot\theta\cos\phi - \dot\theta\dot\phi\sin\phi\right)\mathbf u_\theta - R\dot\theta^2\cos^2\phi\,\mathbf u_r + R\dot\theta^2\sin\phi\cos\phi\,\mathbf u_\phi \quad &\text{(product rule; chain rule on $\cos\phi$)} \\
> \frac{d}{dt}\left(R\dot\phi\,\mathbf u_\phi\right) &= R\ddot\phi\,\mathbf u_\phi - R\dot\phi^2\,\mathbf u_r - R\dot\phi\dot\theta\sin\phi\,\mathbf u_\theta \quad &\text{(product rule)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_1^P = R\left(\mathbf j_1 + \mathbf k_1\right) + R\,\mathbf u_r, \qquad \mathbf v_1^P = R\dot\theta\cos\phi\,\mathbf u_\theta + R\dot\phi\,\mathbf u_\phi, \cr \mathbf a_1^P = -R\left(\dot\phi^2 + \dot\theta^2\cos^2\phi\right)\mathbf u_r + R\left(\ddot\theta\cos\phi - 2\dot\theta\dot\phi\sin\phi\right)\mathbf u_\theta + R\left(\ddot\phi + \dot\theta^2\sin\phi\cos\phi\right)\mathbf u_\phi \end{gathered}}$$
>
> **Units:** $[R\dot\theta] = [\mathrm{L\,T^{-1}}]$; $[R\dot\phi^2] = [R\ddot\theta] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the relative velocity is tangent to the sphere; the radial part of the relative acceleration points to the centre $C$.

> [!derivation] Absolute acceleration: Euler, transport and Coriolis terms as they arise
> **Law:** time derivative in $S_0$ of the position written in the turning basis; product rule with a variable rate
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> Write the position as $x_1\,\mathbf i_1 + y_1\,\mathbf j_1 + z_1\,\mathbf k_1$, with the components of the position box; their time derivatives are the components of the relative velocity.
>
> $$\begin{aligned}
> \mathbf v_0^P &= \dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + \dot z_1\,\mathbf k_1 + x_1\Omega\,\mathbf j_1 - y_1\Omega\,\mathbf i_1 = \mathbf v_1^P + \Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right) \quad &\text{(product rule; derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> \left.\frac{d\mathbf v_1^P}{dt}\right|_0 &= \mathbf a_1^P + \Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) \quad &\text{(product rule; the basis turns inside $\mathbf v_1^P$)} \\
> \left.\frac{d}{dt}\right|_0\left[\Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right)\right] &= \dot\Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right) + \Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) - \Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) \quad &\text{(product rule; the rate changes)} \\
> \boldsymbol\alpha_{10}\times\mathbf r_1^P &= \dot\Omega\,\mathbf k_1\times\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1 + z_1\,\mathbf k_1\right) = \dot\Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right) \quad &\text{(the new term: Euler)} \\
> \mathbf a_0^P &= \mathbf a_1^P + \dot\Omega\,\mathbf k_1\times\mathbf r_1^P - \Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) + 2\Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) \quad &\text{(Euler; centripetal; Coriolis, the two equal terms)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = \mathbf a_1^P + \boldsymbol\alpha_{10}\times\mathbf r_1^P + \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) + 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P, \qquad \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = -\Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right)}$$
>
> **Units:** $[\dot\Omega R] = [\Omega^2R] = [\Omega R\dot\theta] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** a changing rate adds the Euler term, horizontal and normal to the horizontal part of the position; the origin $A$ is fixed, so there is no origin term.

### Forces and Equations of Motion

![[attachments/EM-SOL/p51-fbd.svg]]

#### (b) Forces on P seen from S1

> [!derivation] Actual and inertia forces in the spherical basis
> **Law:** weight; one-sided smooth reaction towards the centre; inertia forces of a non-inertial frame
> **Source:** Notes.pdf, Eq. 4.62; Notes.pdf, Eq. 6.11; [Lecture 5, Slide 28]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> Only the horizontal part of the position, $x_1\,\mathbf i_1 + y_1\,\mathbf j_1$, enters the products with $\mathbf k_1$; call it $\mathbf r_\perp$. It is written in $\{\mathbf e_h, \mathbf u_\theta\}$ with the projections of the azimuth box, and then $\mathbf e_h$ in the spherical basis.
>
> $$\begin{aligned}
> \mathbf r_\perp &= R\cos\phi\cos\theta\left(\cos\theta\,\mathbf e_h - \sin\theta\,\mathbf u_\theta\right) + R\left(1 + \cos\phi\sin\theta\right)\left(\sin\theta\,\mathbf e_h + \cos\theta\,\mathbf u_\theta\right) = R\left(\cos\phi + \sin\theta\right)\mathbf e_h + R\cos\theta\,\mathbf u_\theta \quad &\text{(components collected)} \\
> \mathbf W &= -mg\,\mathbf k_1 = -mg\sin\phi\,\mathbf u_r - mg\cos\phi\,\mathbf u_\phi, \quad \mathbf N = -N\,\mathbf u_r \quad &\text{(weight; reaction towards $C$)} \\
> \mathbf F_A &= -m\,\mathbf a_0^A = \mathbf 0 \quad &\text{($A$ fixed)} \\
> \mathbf F_E &= -m\dot\Omega\,\mathbf k_1\times\mathbf r_\perp = -m\dot\Omega R\left[\left(\cos\phi + \sin\theta\right)\mathbf u_\theta - \cos\theta\,\mathbf e_h\right] \quad &\text{($\mathbf k_1\times\mathbf e_h = \mathbf u_\theta$, $\mathbf k_1\times\mathbf u_\theta = -\mathbf e_h$)} \\
> &= m\dot\Omega R\left[\cos\theta\cos\phi\,\mathbf u_r - \left(\cos\phi + \sin\theta\right)\mathbf u_\theta - \cos\theta\sin\phi\,\mathbf u_\phi\right] \quad &\text{($\mathbf e_h$ in the spherical basis)} \\
> \mathbf F_C &= m\Omega^2\,\mathbf r_\perp = m\Omega^2R\left[\left(\cos\phi + \sin\theta\right)\cos\phi\,\mathbf u_r + \cos\theta\,\mathbf u_\theta - \left(\cos\phi + \sin\theta\right)\sin\phi\,\mathbf u_\phi\right] \quad &\text{(centripetal term times $-m$)} \\
> \mathbf k_1\times\mathbf u_\phi &= -\sin\phi\,\mathbf k_1\times\mathbf e_h + \cos\phi\,\mathbf k_1\times\mathbf k_1 = -\sin\phi\,\mathbf u_\theta \quad &\text{($\mathbf u_\phi$ through $\mathbf e_h$ and $\mathbf k_1$)} \\
> \mathbf F_{COR} &= -2m\Omega\,\mathbf k_1\times\left(R\dot\theta\cos\phi\,\mathbf u_\theta + R\dot\phi\,\mathbf u_\phi\right) = 2m\Omega R\left(\dot\theta\cos\phi\,\mathbf e_h + \dot\phi\sin\phi\,\mathbf u_\theta\right) \quad &\text{(Coriolis term times $-m$)} \\
> &= 2m\Omega R\left[\dot\theta\cos^2\phi\,\mathbf u_r + \dot\phi\sin\phi\,\mathbf u_\theta - \dot\theta\sin\phi\cos\phi\,\mathbf u_\phi\right] \quad &\text{($\mathbf e_h$ in the spherical basis)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf W = -mg\,\mathbf k_1, \quad \mathbf N = -N\,\mathbf u_r, \quad \mathbf F_A = \mathbf 0, \quad \mathbf F_E = -m\dot\Omega\,\mathbf k_1\times\mathbf r_1^P, \quad \mathbf F_C = m\Omega^2\,\mathbf r_\perp, \quad \mathbf F_{COR} = -2m\Omega\,\mathbf k_1\times\mathbf v_1^P \cr \text{with the spherical components written above} \end{gathered}}$$
>
> **Units:** $[mg] = [m\dot\Omega R] = [m\Omega^2R] = [m\Omega R\dot\theta] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** two actual forces and three inertia forces. The centrifugal force pushes $P$ horizontally away from the axis; the Euler force acts only while the rate changes, horizontally and against the sense of the angular acceleration; the Coriolis force is normal to the relative velocity.

#### (c) Two differential equations for theta and phi

> [!derivation] Projections on the two tangent vectors
> **Law:** Newton's second law in a non-inertial frame projected on $\mathbf u_\theta$ and $\mathbf u_\phi$, which are normal to the reaction
> **Source:** Notes.pdf, Eq. 4.63; [Lecture 3, Slide 14]; [Lecture 5, Slide 28]
>
> $$\begin{aligned}
> \mathbf u_\theta:\quad mR\left(\ddot\theta\cos\phi - 2\dot\theta\dot\phi\sin\phi\right) &= m\Omega^2R\cos\theta - m\dot\Omega R\left(\cos\phi + \sin\theta\right) + 2m\Omega R\dot\phi\sin\phi \quad &\text{(centrifugal, Euler, Coriolis; no weight, no reaction)} \\
> \mathbf u_\phi:\quad mR\left(\ddot\phi + \dot\theta^2\sin\phi\cos\phi\right) &= -mg\cos\phi - m\Omega^2R\left(\cos\phi + \sin\theta\right)\sin\phi - m\dot\Omega R\cos\theta\sin\phi - 2m\Omega R\dot\theta\sin\phi\cos\phi \quad &\text{(weight, centrifugal, Euler, Coriolis)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \ddot\theta\cos\phi - 2\dot\phi\sin\phi\left(\dot\theta + \Omega\right) = \Omega^2\cos\theta - \dot\Omega\left(\cos\phi + \sin\theta\right) \cr \ddot\phi + \dot\theta\left(\dot\theta + 2\Omega\right)\sin\phi\cos\phi + \frac{g}{R}\cos\phi + \Omega^2\sin\phi\left(\cos\phi + \sin\theta\right) + \dot\Omega\cos\theta\sin\phi = 0 \end{gathered}}$$
>
> **Units:** $[\ddot\theta] = [\Omega^2] = [\dot\Omega] = [\Omega\dot\phi] = [g/R] = [\mathrm T^{-2}]$
> **Meaning:** two coupled non-linear equations, forced through the known functions $\Omega(t)$ and its derivative; with initial conditions they give the two angles. Each was divided by $mR$, and the Coriolis terms were grouped with the relative ones.

#### (d) Reaction and separation condition

> [!derivation] Projection on the normal
> **Law:** Newton's second law in $S_1$ projected on $\mathbf u_r$, the only projection that contains $N$; one-sided contact
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.11; [Lecture 3, Slide 14]; [Lecture 3, Slide 21]
>
> $$\begin{aligned}
> \mathbf u_r:\quad -mR\left(\dot\phi^2 + \dot\theta^2\cos^2\phi\right) &= -N - mg\sin\phi + m\Omega^2R\cos\phi\left(\cos\phi + \sin\theta\right) + m\dot\Omega R\cos\theta\cos\phi + 2m\Omega R\dot\theta\cos^2\phi \quad &\text{(radial components of part (b))} \\
> N &= mR\dot\phi^2 + mR\cos^2\phi\left(\dot\theta^2 + 2\Omega\dot\theta + \Omega^2\right) + m\Omega^2R\cos\phi\sin\theta + m\dot\Omega R\cos\phi\cos\theta - mg\sin\phi \quad &\text{(solved for $N$; the $\cos^2\phi$ terms grouped)} \\
> \dot\theta^2 + 2\Omega\dot\theta + \Omega^2 &= \left(\dot\theta + \Omega\right)^2 \quad &\text{(perfect square)}
> \end{aligned}$$
>
> $$\boxed{N = mR\dot\phi^2 + mR\cos^2\phi\left(\dot\theta + \Omega\right)^2 + m\Omega^2R\cos\phi\sin\theta + m\dot\Omega R\cos\phi\cos\theta - mg\sin\phi; \qquad \text{separation when } N = 0 \text{ and it would become negative}}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the reaction depends only on the two angles, their rates and the known data. The inner surface can only push towards $C$, so the solution of part (c) holds while $N$ stays non-negative; the particle leaves the surface at the first instant at which $N$ reaches zero with a negative rate of change.

### Answers and Checks

#### (e) Equilibria for a constant rate

> [!derivation] Relative equilibria: theta first
> **Law:** constant coordinates and constant rate, so the rates, accelerations, Euler and Coriolis terms vanish in the equations of part (c)
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6; Problems.pdf, p. 36
>
> Take a non-zero rate (the case of zero rate is in the limiting cases) and write $\lambda$ for the ratio of $\Omega^2R$ to $g$. At the poles of the coordinates (top and bottom of the sphere) the tangent plane is horizontal and the centrifugal force there, $m\Omega^2R\,\mathbf j_1$, is horizontal and not zero, so no pole is an equilibrium; away from the poles the cosine of $\phi$ is positive.
>
> $$\begin{aligned}
> \mathbf u_\theta:\quad 0 &= \Omega^2\cos\theta \;\Rightarrow\; \theta = \frac{\pi}{2} \ \text{ or } \ \theta = -\frac{\pi}{2} \quad &\text{($\Omega \ne 0$)} \\
> \mathbf u_\phi:\quad 0 &= \frac{g}{R}\cos\phi + \Omega^2\sin\phi\left(\cos\phi + \sin\theta\right) \quad &\text{(rates and $\dot\Omega$ zero)} \\
> \theta = \frac{\pi}{2}:\quad 0 &= 1 + \lambda\,\frac{\sin\phi\left(\cos\phi + 1\right)}{\cos\phi} = 1 + \lambda\left(\tan\phi + \sin\phi\right) \quad &\text{(divided by $g\cos\phi/R$)} \\
> \theta = -\frac{\pi}{2}:\quad 0 &= 1 + \lambda\,\frac{\sin\phi\left(\cos\phi - 1\right)}{\cos\phi} = 1 - \lambda\left(\tan\phi - \sin\phi\right) \quad &\text{(divided by $g\cos\phi/R$)} \\
> f(\phi) &= \tan\phi + \sin\phi, \quad f'(\phi) = \frac{1}{\cos^2\phi} + \cos\phi \gt 0 \quad &\text{(on $(-\tfrac{\pi}{2}, \tfrac{\pi}{2})$: increasing, from $-\infty$ to $+\infty$, zero at $0$)} \\
> h(\phi) &= \tan\phi - \sin\phi, \quad h'(\phi) = \frac{1}{\cos^2\phi} - \cos\phi \ge 0 \quad &\text{(zero only at $\phi = 0$; $h(0) = 0$, $h \to +\infty$ at the top)}
> \end{aligned}$$
>
> $$\boxed{\theta_1 = \frac{\pi}{2}: \ \tan\phi_1 + \sin\phi_1 = -\frac{g}{\Omega^2R}, \ \phi_1 \in \left(-\tfrac{\pi}{2}, 0\right); \qquad \theta_2 = -\frac{\pi}{2}: \ \tan\phi_2 - \sin\phi_2 = \frac{g}{\Omega^2R}, \ \phi_2 \in \left(0, \tfrac{\pi}{2}\right)}$$
>
> **Units:** $[g/(\Omega^2R)] = [1]$
> **Meaning:** exactly one root on each branch, both in the vertical plane through the axis and $C$; the first lies below the horizontal plane of $C$ on the side away from the axis, the second above it on the side of the axis.

> [!derivation] Reaction at the equilibria and admissibility
> **Law:** the reaction of part (d) at rest, with the equilibrium relation substituted; vertical balance
> **Source:** Notes.pdf, Eq. 4.63; [Lecture 3, Slide 21]
>
> At both roots the sine of $\phi$ is not zero, so the $\mathbf u_\phi$ condition gives the product of $\Omega^2R$ and the sum of $\cos\phi$ and $\sin\theta$ as minus $g\cos\phi/\sin\phi$.
>
> $$\begin{aligned}
> N &= m\Omega^2R\cos\phi\left(\cos\phi + \sin\theta\right) - mg\sin\phi \quad &\text{(part (d) at rest, $\dot\Omega$ zero)} \\
> &= -\frac{mg\cos^2\phi}{\sin\phi} - mg\sin\phi = -\frac{mg\left(\cos^2\phi + \sin^2\phi\right)}{\sin\phi} = -\frac{mg}{\sin\phi} \quad &\text{(equilibrium relation substituted)} \\
> \mathbf k_1\cdot\left(\mathbf W - N\,\mathbf u_r\right) &= -mg - N\sin\phi = 0 \quad &\text{(check: the centrifugal force is horizontal, so the vertical balance gives the same)} \\
> \Omega = 3\ \mathrm{rad\,s^{-1}},\ R = 1\ \mathrm m:\quad \tan\phi_1 + \sin\phi_1 &= -0.5850 - 0.5050 = -1.0900 = -\frac{9.81}{9}, \quad \phi_1 = -30.33^\circ, \quad N_1 = \frac{mg}{0.5050} = 1.98\,mg \quad &\text{(numerical example)} \\
> \tan\phi_2 - \sin\phi_2 &= 1.9829 - 0.8929 = 1.0900, \quad \phi_2 = 63.24^\circ, \quad N_2 = -\frac{mg}{0.8929} = -1.12\,mg \quad &\text{(numerical example)}
> \end{aligned}$$
>
> $$\boxed{N = -\frac{mg}{\sin\phi}: \quad \text{branch 1 } (\phi_1 \lt 0): \ N_1 \gt 0, \ \text{admissible}; \qquad \text{branch 2 } (\phi_2 \gt 0): \ N_2 \lt 0, \ \text{not admissible}}$$
>
> **Units:** $[mg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** on branch 1 the particle sits in the lower half, on the side away from the axis, where the inward normal points up and towards the axis and balances the weight and the centrifugal force. On branch 2 the surface would have to pull the particle away from $C$, which the inner face cannot do; it would be an equilibrium only for a contact that holds on both sides.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Kinematics in $S_1$ | $\mathbf r_1^P = R(\mathbf j_1 + \mathbf k_1) + R\,\mathbf u_r$, $\mathbf v_1^P = R\dot\theta\cos\phi\,\mathbf u_\theta + R\dot\phi\,\mathbf u_\phi$, $\mathbf a_1^P = -R(\dot\phi^2 + \dot\theta^2\cos^2\phi)\,\mathbf u_r + R(\ddot\theta\cos\phi - 2\dot\theta\dot\phi\sin\phi)\,\mathbf u_\theta + R(\ddot\phi + \dot\theta^2\sin\phi\cos\phi)\,\mathbf u_\phi$; unit vectors as boxed |
| (b) Forces in $S_1$ | $-mg\,\mathbf k_1$; $-N\,\mathbf u_r$; origin force zero; Euler $-m\dot\Omega\,\mathbf k_1\times\mathbf r_1^P$; centrifugal $m\Omega^2\mathbf r_\perp$ with $\mathbf r_\perp = R(\cos\phi + \sin\theta)\,\mathbf e_h + R\cos\theta\,\mathbf u_\theta$; Coriolis $2m\Omega R(\dot\theta\cos\phi\,\mathbf e_h + \dot\phi\sin\phi\,\mathbf u_\theta)$ |
| (c) Equations | $\ddot\theta\cos\phi - 2\dot\phi\sin\phi(\dot\theta + \Omega) = \Omega^2\cos\theta - \dot\Omega(\cos\phi + \sin\theta)$; $\ddot\phi + \dot\theta(\dot\theta + 2\Omega)\sin\phi\cos\phi + (g/R)\cos\phi + \Omega^2\sin\phi(\cos\phi + \sin\theta) + \dot\Omega\cos\theta\sin\phi = 0$ |
| (d) Reaction and separation | $N = mR\dot\phi^2 + mR\cos^2\phi(\dot\theta + \Omega)^2 + m\Omega^2R\cos\phi\sin\theta + m\dot\Omega R\cos\phi\cos\theta - mg\sin\phi$; separation when $N$ reaches zero and would become negative |
| (c), (d) with the colatitude $\phi_c = \pi/2 - \phi$ | $\ddot\theta\sin\phi_c + 2\dot\phi_c\cos\phi_c(\dot\theta + \Omega) = \Omega^2\cos\theta - \dot\Omega(\sin\phi_c + \sin\theta)$; $-\ddot\phi_c + \dot\theta(\dot\theta + 2\Omega)\sin\phi_c\cos\phi_c + (g/R)\sin\phi_c + \Omega^2\cos\phi_c(\sin\phi_c + \sin\theta) + \dot\Omega\cos\theta\cos\phi_c = 0$; $N = mR\dot\phi_c^2 + mR\sin^2\phi_c(\dot\theta + \Omega)^2 + m\Omega^2R\sin\phi_c\sin\theta + m\dot\Omega R\sin\phi_c\cos\theta - mg\cos\phi_c$ |
| (e) Equilibria, constant $\Omega$ | $\theta = \pi/2$ with $\tan\phi_1 + \sin\phi_1 = -g/(\Omega^2R)$, $\phi_1 \in (-\pi/2, 0)$, $N = mg/\lvert\sin\phi_1\rvert \gt 0$: the only admissible equilibrium; $\theta = -\pi/2$ with $\tan\phi_2 - \sin\phi_2 = g/(\Omega^2R)$, $\phi_2 \in (0, \pi/2)$, $N = -mg/\sin\phi_2 \lt 0$: not admissible for the one-sided contact (admissible for a two-sided one); with zero rate: the bottom point, $N = mg$ |

**Check against the official key:** Problems.pdf, p. 76 prints no answer for problem 51. Independent checks: the reaction at the equilibria agrees with the vertical balance (box above), and the limiting cases follow.

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data; first-order Taylor expansion
> **Source:** Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> \Omega = 0:\quad \ddot\theta\cos\phi - 2\dot\theta\dot\phi\sin\phi &= 0, \quad \ddot\phi + \dot\theta^2\sin\phi\cos\phi + \frac{g}{R}\cos\phi = 0 \quad &\text{(spherical pendulum in a fixed sphere)} \\
> \Omega = 0,\ \text{rest}:\quad \cos\phi &= 0, \quad \phi = -\frac{\pi}{2}: \ N = -mg\sin\left(-\tfrac{\pi}{2}\right) = mg \quad &\text{(bottom point; the top would need $N = -mg$)} \\
> \lambda \gg 1:\quad \tan\phi + \sin\phi &\approx \phi + \phi = 2\phi \;\Rightarrow\; \phi_1 \approx -\frac{g}{2\Omega^2R}, \quad N_1 \approx \frac{mg}{\left|\phi_1\right|} = 2m\Omega^2R \quad &\text{(first-order Taylor expansion about zero)} \\
> \lambda \to 0:\quad \tan\phi_1 + \sin\phi_1 &\to -\infty \;\Rightarrow\; \phi_1 \to -\frac{\pi}{2}, \quad N_1 \to mg \quad &\text{(slow rotation: back to the bottom)}
> \end{aligned}$$
>
> $$\boxed{\Omega \to 0: \ \phi_1 \to -\tfrac{\pi}{2}, \ N_1 \to mg; \qquad \Omega \to \infty: \ \phi_1 \to 0^-, \ N_1 \approx 2m\Omega^2R}$$
>
> **Units:** $[m\Omega^2R] = [mg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** as the rate grows the particle climbs towards the horizontal plane of $C$, at the distance $2R$ from the axis, and the reaction becomes the centripetal force of a circle of radius $2R$. The statement does not ask for stability, which is not discussed here.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Great circle of the hollow sphere through the axis, θ = π/2 side (Problem 51)", "intro": "The statement gives no numbers: sample values R = 1 m, m = 1 kg, g = 9.81 m/s² and a constant rate Ω = 3 rad/s (part (e)). The hoop is the great circle of the sphere in the vertical plane through the axis and the centre C, which is at R from the axis and at the height R; the rest of the sphere is not drawn. The archetype lays this plane along its own i1, so its frame slider is the angle of S1 plus 90° and its blue i1 is the j1 of the statement. The slider q is the elevation φ plus 90° on the side θ = π/2, away from the axis. The default is the admissible equilibrium of part (e), branch 1, φ1 = -30.33°, at relative rest; the drag velocity is that of the frame rate Ω. The readouts are those of relative rest on this circle.", "params": {"wire": "hoop", "R": 1.0, "e": 1.0, "hgt": 1.0, "Omega": 3.0, "qdot": 0, "extent": 2.6, "g": 9.81, "m": 1.0}, "defaults": {"psi": 90, "q": 59.670911}, "sliders": {"psi": {"label": "Frame angle Ψ + 90°"}, "q": {"label": "Hoop angle q = φ + 90°", "min": 1, "max": 179, "step": 0.01}}, "readouts": [{"label": "Elevation φ above the plane of C, q − 90°", "expr": "deg((q - pi/2))", "unit": "deg", "digits": 2}, {"label": "(e) Branch 1 test, tan φ + sin φ + g/(Ω²R) (zero at equilibrium)", "expr": "tan((q - pi/2)) + sin((q - pi/2)) + g/(Omega^2*R)", "unit": "", "digits": 4}, {"label": "(c) φ̈ at relative rest on θ = π/2, −(g/R) cos φ − Ω² sin φ(cos φ + 1)", "expr": "-(g/R)*cos((q - pi/2)) - Omega^2*sin((q - pi/2))*(cos((q - pi/2)) + 1)", "unit": "rad/s²", "digits": 4}, {"label": "(d) N at relative rest, mRΩ² cos²φ + mΩ²R cos φ − mg sin φ", "expr": "m*R*Omega^2*cos((q - pi/2))^2 + m*Omega^2*R*cos((q - pi/2)) - m*g*sin((q - pi/2))", "unit": "N", "digits": 4}, {"label": "(e) N at the equilibrium, −mg/sin φ", "expr": "-m*g/sin((q - pi/2))", "unit": "N", "digits": 4}, {"label": "Distance to the axis R(1 + cos φ)", "expr": "R*(1 + cos((q - pi/2)))", "unit": "m", "digits": 4}, {"label": "Distance to the axis read from the drawing", "expr": "rho", "unit": "m", "digits": 4}, {"label": "Limit of a fast rate, N ≈ 2mΩ²R", "expr": "2*m*Omega^2*R", "unit": "N", "digits": 4}]}

