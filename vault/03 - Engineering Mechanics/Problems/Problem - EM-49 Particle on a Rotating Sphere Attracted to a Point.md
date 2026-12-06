---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-49
title: "Problem 49: Particle on a Rotating Sphere Attracted to a Point"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 49: Particle on a Rotating Sphere Attracted to a Point"
heading_solution: "Problem 49: Particle on a Rotating Sphere Attracted to a Point"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 49: Particle on a Rotating Sphere Attracted to a Point

## Statement

A point particle $P$ of mass $m$ slides without friction on a sphere of radius $a$ centered at the origin of the inertial reference frame $S_0$ as shown in the figure. The particle is attracted by a point $A$ in the equatorial plane, located a distance $a$ from the surface of the sphere as shown. The force of attraction is linearly proportional [sic] the distance between this point and $P$, with known constant of proportionality $k \gt 0$. The sphere and the point $A$ rotate rigidly about the vertical with a known angular velocity $\Omega\mathbf{k}_0$. We define the auxiliary reference frame $S_1$ that rotates with the sphere and point $A$, with $\mathbf{k}_1 = \mathbf{k}_0$ and $\mathbf{i}_1$ pointing in the direction of $A$. We introduce the angles $\phi$ and $\theta$ as shown to locate $P$ on the sphere. Note that there is no gravity in this problem.

![[attachments/EM/T5-P49-figure.png]]
*Figure: Sphere of radius a centred at O, point A on the i1 axis outside the sphere in the equatorial plane, particle P located by the angles phi and theta, frame S1 rotated by Omega t about k0 = k1 Source: Problems.pdf, p. 34.*

* **(a)** Express the position, velocity, and acceleration of $P$ with respect to $S_1$ in terms of $\phi$, $\theta$ and their derivatives. Remember to define any unit vectors that you want to use in terms of $\mathbf{i}_0, \mathbf{j}_0, \mathbf{k}_0$ first.
* **(b)** Write down the (vector) equation of motion of $P$ in $S_1$, and derive from there a set of two scalar second-order differential equations for $\phi$, $\theta$ that do not depend on any other unknowns. To do so, first identify and write down all the forces needed in your analysis.
* **(c)** Is the mechanical energy of $P$ conserved in $S_1$? Explain. If so, write down the corresponding conservation law.
* **(d)** Identify all equilibrium configurations of the system, and discuss them as a function of the ratio $m\Omega^2/k$.
* **(e)** Assuming the functions of time $\phi(t)$ and $\theta(t)$ are known, write down the expression of the reaction of the sphere on $P$.

---


## Solution

### Reference Frames, Bases and Coordinates

A particle $P$ of mass $m$ slides without friction on a sphere of radius $a$ centred at the origin $O$ of the inertial frame $S_0$. A point $A$ of the equatorial plane, at the distance $a$ from the surface, attracts $P$ with a force equal to $k$ times their distance. The sphere and $A$ turn rigidly about the vertical with the angular velocity $\Omega\,\mathbf k_0$; there is no gravity (Problems.pdf, p. 34). The statement asks for the position, velocity and acceleration in $S_1$, the equation of motion and two scalar equations for the angles, the energy in $S_1$, the equilibria as functions of the ratio of $m\Omega^2$ to $k$, and the reaction. The sphere and $A$ are at rest in $S_1$, so the solution works there, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $\mathbf k_0$ along the axis of rotation |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$, turning with the sphere and $A$: $\mathbf k_1 = \mathbf k_0$, $\mathbf i_1$ towards $A$; it turns by $\Omega t$ from $\mathbf i_0$ towards $\mathbf j_0$ (figure) and coincides with $S_0$ at $t = 0$ |
| Point $A$ | on the $\mathbf i_1$ axis, at the distance $a$ from the surface, so $OA$ is $2a$ |
| Spherical basis at $P$ | $\{\mathbf e_r, \mathbf e_\phi, \mathbf e_\theta\}$ with the polar axis along $OA$ (deduced below); auxiliary unit vector $\mathbf u$ of the plane of $\mathbf j_1$ and $\mathbf k_1$; $P'$ the projection of $P$ on that plane |
| Coordinates | $\phi$, angle at $O$ between $\overrightarrow{OA}$ and $\overrightarrow{OP}$; $\theta$, angle about the axis $OA$ from the equatorial plane (side of $\mathbf j_1$) towards $\mathbf k_1$ |
| Data | $m$ [kg], $a$ [m], $k$ [N m$^{-1}$], $\Omega$ [rad s$^{-1}$]; ratio $\Lambda = m\Omega^2/k$ [1] |
| Unknowns | $\phi(t)$, $\theta(t)$ and the reaction $N\,\mathbf e_r$ |
| Applied force | attraction $k\,\overrightarrow{PA}$; no gravity |
| Inertia forces (in $S_1$) | centrifugal and Coriolis; no origin or Euler terms (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial; smooth sphere; $\Omega$ constant |
| Readings | (1) Read from the figure: $\phi$ is the angle $AOP$ and $\theta$ the angle, seen at the point where $OA$ crosses the sphere, between the equator and the great circle through that point and $P$; so $\phi$ is a polar angle about $OA$ and $\theta$ its azimuth. If instead $\phi$ were the azimuth in the equatorial plane from $\mathbf i_1$ and $\theta$ the latitude, the position would be $a(\cos\theta\cos\phi\,\mathbf i_1 + \cos\theta\sin\phi\,\mathbf j_1 + \sin\theta\,\mathbf k_1)$; the equilibria are the same points, with the coordinates given in the Answers table. (2) The contact is read as bilateral (the reaction may take either sign): the equilibrium $E_1$ always, and $E_2$ when $m\Omega^2$ exceeds $3k$, need the sphere to pull the particle in. With a one-sided contact on the outer face, the equilibria with a negative reaction are not admissible (Answers table) |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p49-top-view.svg]]

> [!derivation] Basis of S1: rotation by Omega t about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf k_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf j_0$, the cross product of $\mathbf k_0$ and $\mathbf i_0$, points up the page. The figure measures $\Omega t$ from $\mathbf i_0$ towards $\mathbf j_0$, so $S_1$ turns counterclockwise in this view. $\mathbf i_1$ is $\mathbf i_0$ turned by $\Omega t$: hypotenuse 1, adjacent leg $\cos\Omega t$ along $\mathbf i_0$, opposite leg $\sin\Omega t$ along plus $\mathbf j_0$. $\mathbf j_1$ is $\mathbf j_0$ turned by the same angle; the counterclockwise turn carries its tip to the left, so its opposite leg $\sin\Omega t$ lies along minus $\mathbf i_0$ (the minus sign).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\Omega t\,\mathbf i_0 + \sin\Omega t\,\mathbf j_0, \quad \mathbf j_1 = -\sin\Omega t\,\mathbf i_0 + \cos\Omega t\,\mathbf j_0, \quad \mathbf k_1 = \mathbf k_0 \quad &\text{(the two right triangles; axis)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\Omega t\cos\Omega t - \left(-\sin\Omega t\right)\sin\Omega t\right) = 1 \quad &\text{(expansion along the third row, cofactor sign $(-1)^{3+3}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\Omega t + \sin^2\Omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = -\cos\Omega t\sin\Omega t + \sin\Omega t\cos\Omega t = 0 \quad &\text{(rows times rows)} \\
> \mathbf r_1^A &= 2a\,\mathbf i_1 \quad &\text{($A$ at the distance $a$ outside the surface)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\Omega t & -\sin\Omega t & 0 \cr \sin\Omega t & \cos\Omega t & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I, \quad \mathbf r_1^A = 2a\,\mathbf i_1}$$
>
> **Units:** $[\Omega t] = [1]$; $[a] = [\mathrm L]$
> **Meaning:** the vectors of $\mathcal B_1$ in terms of $\mathcal B_0$, which part (a) asks to define first; $A$ is at rest in $S_1$.

![[attachments/EM-SOL/p49-axis-view.svg]]

> [!derivation] The azimuth theta: view along OA
> **Law:** elementary rotation about $\mathbf i_1$; right triangle of the unit vector $\mathbf u$
> **Source:** Notes.pdf, Eq. 1.18; Notes.pdf, Eq. 2.5; Problems.pdf, p. 34
>
> View along $OA$, with $\mathbf i_1$ out of the paper (⊙). With $\mathbf j_1$ to the right, $\mathbf k_1$, the cross product of $\mathbf i_1$ and $\mathbf j_1$, points up the page. The azimuth starts at $\mathbf j_1$ (equatorial plane) and grows counterclockwise towards $\mathbf k_1$. The unit vector $\mathbf u$ of the plane of $\mathbf j_1$ and $\mathbf k_1$ in the direction $\theta$ is the hypotenuse of the shaded triangle: adjacent leg $\cos\theta$ along $\mathbf j_1$, opposite leg $\sin\theta$ along $\mathbf k_1$. $\mathbf e_\theta$ is $\mathbf u$ turned a further quarter turn counterclockwise; that carries its tip to the side of minus $\mathbf j_1$ (the minus sign).
>
> $$\begin{aligned}
> \mathbf u &= \cos\theta\,\mathbf j_1 + \sin\theta\,\mathbf k_1 \quad &\text{(shaded triangle)} \\
> \mathbf e_\theta &= \frac{d\mathbf u}{d\theta} = -\sin\theta\,\mathbf j_1 + \cos\theta\,\mathbf k_1 \quad &\text{($\tfrac{d}{d\theta}\cos\theta = -\sin\theta$, $\tfrac{d}{d\theta}\sin\theta = \cos\theta$)} \\
> \mathbf u\cdot\mathbf e_\theta &= -\cos\theta\sin\theta + \sin\theta\cos\theta = 0, \quad \frac{d\mathbf e_\theta}{d\theta} = -\cos\theta\,\mathbf j_1 - \sin\theta\,\mathbf k_1 = -\mathbf u \quad &\text{(orthogonal; second derivative)}
> \end{aligned}$$
>
> $$\boxed{\mathbf u = \cos\theta\,\mathbf j_1 + \sin\theta\,\mathbf k_1, \qquad \mathbf e_\theta = -\sin\theta\,\mathbf j_1 + \cos\theta\,\mathbf k_1}$$
>
> **Units:** $[\theta] = [1]$
> **Meaning:** $\mathbf u$ points from the axis $OA$ towards the projection $P'$ of the particle; $\mathbf e_\theta$ is the direction in which the particle moves when only $\theta$ grows.

![[attachments/EM-SOL/p49-meridian.svg]]

> [!derivation] The polar angle phi: meridian plane, position and spherical basis
> **Law:** right triangle of the radius; tangent vectors as derivatives of the radial unit vector; determinant by cofactors
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 3.16; Problems.pdf, p. 34
>
> The meridian plane of $P$ contains the axis $OA$ and $\mathbf u$; it is drawn with $\mathbf i_1$ to the right and $\mathbf u$ up, so $\mathbf e_\theta$ points out of the paper. In the shaded right triangle the hypotenuse is $OP$, of length $a$; the leg adjacent to $\phi$ is $a\cos\phi$ along $\mathbf i_1$ and the opposite leg is $a\sin\phi$ along $\mathbf u$, the distance $OP'$ of the axis view. This is the usual spherical system with its polar axis along $OA$: the usual roles of $\mathbf k$, $\mathbf i$, $\mathbf j$ are taken by $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$, a cyclic permutation, which keeps the triad right-handed. The determinant of the matrix whose columns are $\mathbf e_r$, $\mathbf e_\phi$, $\mathbf e_\theta$ is expanded along its first row, with the cofactor signs plus, minus, plus.
>
> $$\begin{aligned}
> \mathbf e_r &= \cos\phi\,\mathbf i_1 + \sin\phi\,\mathbf u = \cos\phi\,\mathbf i_1 + \sin\phi\cos\theta\,\mathbf j_1 + \sin\phi\sin\theta\,\mathbf k_1, \quad \mathbf r_1^P = a\,\mathbf e_r \quad &\text{(meridian triangle; Eq. 3.16)} \\
> \mathbf e_\phi &= \frac{\partial\mathbf e_r}{\partial\phi} = -\sin\phi\,\mathbf i_1 + \cos\phi\cos\theta\,\mathbf j_1 + \cos\phi\sin\theta\,\mathbf k_1 \quad &\text{(derivative in $\phi$; unit length)} \\
> \frac{\partial\mathbf e_r}{\partial\theta} &= \sin\phi\,\frac{d\mathbf u}{d\theta} = \sin\phi\,\mathbf e_\theta \quad &\text{(derivative in $\theta$; length $\sin\phi$)} \\
> \det\left[\mathbf e_r\ \mathbf e_\phi\ \mathbf e_\theta\right] &= (+1)\cos\phi\left(\cos\phi\cos^2\theta + \cos\phi\sin^2\theta\right) + (-1)\left(-\sin\phi\right)\left(\sin\phi\cos^2\theta + \sin\phi\sin^2\theta\right) + (+1)\cdot 0 = 1 \quad &\text{(first row; cofactor signs)} \\
> \mathbf e_r\cdot\mathbf e_\phi &= -\cos\phi\sin\phi + \sin\phi\cos\phi\left(\cos^2\theta + \sin^2\theta\right) = 0, \quad \mathbf e_r\cdot\mathbf e_\theta = \mathbf e_\phi\cdot\mathbf e_\theta = 0 \quad &\text{(orthogonality)} \\
> \mathbf i_1 &= \cos\phi\,\mathbf e_r - \sin\phi\,\mathbf e_\phi, \quad \mathbf k_1 = \sin\phi\sin\theta\,\mathbf e_r + \cos\phi\sin\theta\,\mathbf e_\phi + \cos\theta\,\mathbf e_\theta \quad &\text{(projections: third components of the three vectors)} \\
> \mathbf e_r &= \left(\cos\Omega t\cos\phi - \sin\Omega t\sin\phi\cos\theta\right)\mathbf i_0 + \left(\sin\Omega t\cos\phi + \cos\Omega t\sin\phi\cos\theta\right)\mathbf j_0 + \sin\phi\sin\theta\,\mathbf k_0 \quad &\text{($[{}_0R_1]$ times the components)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_1^P = a\,\mathbf e_r, \quad \mathbf e_r = \cos\phi\,\mathbf i_1 + \sin\phi\cos\theta\,\mathbf j_1 + \sin\phi\sin\theta\,\mathbf k_1, \cr \mathbf e_\phi = -\sin\phi\,\mathbf i_1 + \cos\phi\cos\theta\,\mathbf j_1 + \cos\phi\sin\theta\,\mathbf k_1, \quad \mathbf e_\theta = -\sin\theta\,\mathbf j_1 + \cos\theta\,\mathbf k_1 \end{gathered}}$$
>
> **Units:** $[\mathbf e_r] = [\mathbf e_\phi] = [\mathbf e_\theta] = [1]$
> **Meaning:** a right-handed orthonormal basis at $P$, written in $\mathcal B_1$ and, through $[{}_0R_1]$, in $\mathcal B_0$; with the polar axis along $OA$ the distance to $A$ depends on $\phi$ only.

### Kinematics

> [!derivation] Motion of S1 and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \Omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \mathbf 0, \quad \mathbf v_0^O = \mathbf a_0^O = \mathbf 0 \quad &\text{(rotation about the fixed vertical; $\Omega$ constant; $O$ fixed)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \Omega\,\mathbf k_1\times\mathbf i_1 = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \Omega\,\mathbf k_1\times\mathbf j_1 = -\Omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(\cos\Omega t\,\mathbf i_0 + \sin\Omega t\,\mathbf j_0\right) &= -\Omega\sin\Omega t\,\mathbf i_0 + \Omega\cos\Omega t\,\mathbf j_0 = \Omega\,\mathbf j_1 \quad &\text{(check: chain rule on $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\Omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0}$$
>
> **Units:** $[\Omega] = [\mathrm T^{-1}]$
> **Meaning:** in $S_1$ the three unit vectors are constant; in $S_0$ the two horizontal ones turn with the sphere.

#### (a) Position, velocity and acceleration of P in S1

> [!derivation] Derivatives of the spherical basis and relative kinematics
> **Law:** time derivatives in $S_1$; chain rule through $\phi(t)$ and $\theta(t)$; product rule
> **Source:** Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Problems.pdf, p. 34
>
> $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ are constant in $S_1$, so the spherical vectors change only through the two angles.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf e_r}{dt}\right|_1 &= \frac{\partial\mathbf e_r}{\partial\phi}\dot\phi + \frac{\partial\mathbf e_r}{\partial\theta}\dot\theta = \dot\phi\,\mathbf e_\phi + \sin\phi\,\dot\theta\,\mathbf e_\theta \quad &\text{(chain rule)} \\
> \left.\frac{d\mathbf e_\phi}{dt}\right|_1 &= \left(-\cos\phi\,\mathbf i_1 - \sin\phi\,\mathbf u\right)\dot\phi + \cos\phi\,\frac{d\mathbf u}{d\theta}\,\dot\theta = -\dot\phi\,\mathbf e_r + \cos\phi\,\dot\theta\,\mathbf e_\theta \quad &\text{(chain rule; $\mathbf e_\phi = -\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf u$)} \\
> \left.\frac{d\mathbf e_\theta}{dt}\right|_1 &= \frac{d\mathbf e_\theta}{d\theta}\,\dot\theta = -\dot\theta\,\mathbf u = -\sin\phi\,\dot\theta\,\mathbf e_r - \cos\phi\,\dot\theta\,\mathbf e_\phi \quad &\text{(chain rule; $\mathbf u = \sin\phi\,\mathbf e_r + \cos\phi\,\mathbf e_\phi$)} \\
> \mathbf v_1^P &= a\left.\frac{d\mathbf e_r}{dt}\right|_1 = a\dot\phi\,\mathbf e_\phi + a\sin\phi\,\dot\theta\,\mathbf e_\theta \quad &\text{($a$ constant)} \\
> \frac{d}{dt}\left(a\dot\phi\,\mathbf e_\phi\right) &= a\ddot\phi\,\mathbf e_\phi - a\dot\phi^2\,\mathbf e_r + a\cos\phi\,\dot\phi\dot\theta\,\mathbf e_\theta \quad &\text{(product rule)} \\
> \frac{d}{dt}\left(a\sin\phi\,\dot\theta\,\mathbf e_\theta\right) &= a\left(\cos\phi\,\dot\phi\dot\theta + \sin\phi\,\ddot\theta\right)\mathbf e_\theta - a\sin^2\phi\,\dot\theta^2\,\mathbf e_r - a\sin\phi\cos\phi\,\dot\theta^2\,\mathbf e_\phi \quad &\text{(product rule, chain rule on $\sin\phi$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_1^P = a\,\mathbf e_r, \qquad \mathbf v_1^P = a\dot\phi\,\mathbf e_\phi + a\sin\phi\,\dot\theta\,\mathbf e_\theta, \cr \mathbf a_1^P = -a\left(\dot\phi^2 + \sin^2\phi\,\dot\theta^2\right)\mathbf e_r + a\left(\ddot\phi - \sin\phi\cos\phi\,\dot\theta^2\right)\mathbf e_\phi + a\left(\sin\phi\,\ddot\theta + 2\cos\phi\,\dot\phi\dot\theta\right)\mathbf e_\theta \end{gathered}}$$
>
> **Units:** $[a\dot\phi] = [\mathrm{L\,T^{-1}}]$; $[a\dot\phi^2] = [a\ddot\phi] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the relative velocity is tangent to the sphere; the radial part of the relative acceleration is the centripetal one of the motion on the sphere.

> [!derivation] Absolute acceleration: transport and Coriolis terms as they arise
> **Law:** time derivative in $S_0$ of the position written in the turning basis; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> Write the position as $x_1\,\mathbf i_1 + y_1\,\mathbf j_1 + z_1\,\mathbf k_1$, the components of $a\,\mathbf e_r$; their time derivatives are the components of the relative velocity.
>
> $$\begin{aligned}
> \mathbf v_0^P &= \dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + \dot z_1\,\mathbf k_1 + x_1\Omega\,\mathbf j_1 - y_1\Omega\,\mathbf i_1 = \mathbf v_1^P + \Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right) \quad &\text{(product rule; derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> \left.\frac{d\mathbf v_1^P}{dt}\right|_0 &= \mathbf a_1^P + \Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) \quad &\text{(product rule; the basis turns inside $\mathbf v_1^P$)} \\
> \left.\frac{d}{dt}\right|_0\left[\Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right)\right] &= \Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) - \Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) \quad &\text{(product rule; $\Omega$ constant)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P &= 2\Omega\,\mathbf k_1\times\left(\dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + \dot z_1\,\mathbf k_1\right) = 2\Omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) \quad &\text{(the two equal terms: Coriolis)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \Omega\,\mathbf k_1\times\Omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right) = -\Omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) = -\Omega^2\left(\mathbf r_1^P - z_1\,\mathbf k_1\right) \quad &\text{(the last term: centripetal)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = \mathbf a_1^P - \Omega^2\left(\mathbf r_1^P - z_1\,\mathbf k_1\right) + 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P, \qquad z_1 = a\sin\phi\sin\theta}$$
>
> **Units:** $[\Omega^2 a] = [\Omega a\dot\phi] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the centripetal term points horizontally to the vertical axis; with $O$ fixed and the rate constant there are no origin or Euler terms.

### Forces and Equations of Motion

![[attachments/EM-SOL/p49-fbd.svg]]

#### (b) Forces, vector equation and two scalar equations

> [!derivation] Actual and inertia forces in the spherical basis
> **Law:** linear attraction towards $A$; smooth reaction along the normal; inertia forces of a non-inertial frame
> **Source:** Notes.pdf, Eq. 4.62; Notes.pdf, Eq. 6.11; [Lecture 5, Slide 28]; [Lecture 5, Slide 30]; Problems.pdf, p. 34
>
> The vector products with $\mathbf k_1$ are determinants in the right-handed basis $\{\mathbf e_r, \mathbf e_\phi, \mathbf e_\theta\}$, with the components of $\mathbf k_1$ in the second row, expanded along the first row with the cofactor signs plus, minus, plus.
>
> $$\begin{aligned}
> \mathbf F_k &= k\left(\mathbf r_1^A - \mathbf r_1^P\right) = k\left(2a\,\mathbf i_1 - a\,\mathbf e_r\right) = ka\left(2\cos\phi - 1\right)\mathbf e_r - 2ka\sin\phi\,\mathbf e_\phi \quad &\text{($\mathbf i_1$ in the spherical basis)} \\
> \mathbf N &= N\,\mathbf e_r, \quad \mathbf F_A = \mathbf 0, \quad \mathbf F_E = \mathbf 0 \quad &\text{(smooth sphere; $O$ fixed; $\Omega$ constant)} \\
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = m\Omega^2\left(a\,\mathbf e_r - a\sin\phi\sin\theta\,\mathbf k_1\right) \quad &\text{(centripetal term times $-m$)} \\
> &= m\Omega^2a\left[\left(1 - \sin^2\phi\sin^2\theta\right)\mathbf e_r - \sin\phi\cos\phi\sin^2\theta\,\mathbf e_\phi - \sin\phi\sin\theta\cos\theta\,\mathbf e_\theta\right] \quad &\text{($\mathbf k_1$ in the spherical basis)} \\
> \mathbf k_1\times\mathbf e_\phi &= \begin{vmatrix} \mathbf e_r & \mathbf e_\phi & \mathbf e_\theta \cr \sin\phi\sin\theta & \cos\phi\sin\theta & \cos\theta \cr 0 & 1 & 0 \end{vmatrix} = (+1)\left(-\cos\theta\right)\mathbf e_r + (-1)(0)\,\mathbf e_\phi + (+1)\sin\phi\sin\theta\,\mathbf e_\theta \quad &\text{(first row; cofactor signs)} \\
> \mathbf k_1\times\mathbf e_\theta &= \begin{vmatrix} \mathbf e_r & \mathbf e_\phi & \mathbf e_\theta \cr \sin\phi\sin\theta & \cos\phi\sin\theta & \cos\theta \cr 0 & 0 & 1 \end{vmatrix} = (+1)\cos\phi\sin\theta\,\mathbf e_r + (-1)\sin\phi\sin\theta\,\mathbf e_\phi + (+1)(0)\,\mathbf e_\theta \quad &\text{(first row; cofactor signs)} \\
> \mathbf F_{COR} &= -2m\Omega\,\mathbf k_1\times\left(a\dot\phi\,\mathbf e_\phi + a\sin\phi\,\dot\theta\,\mathbf e_\theta\right) \quad &\text{(Coriolis term times $-m$)} \\
> &= 2m\Omega a\left[\left(\cos\theta\,\dot\phi - \sin\phi\cos\phi\sin\theta\,\dot\theta\right)\mathbf e_r + \sin^2\phi\sin\theta\,\dot\theta\,\mathbf e_\phi - \sin\phi\sin\theta\,\dot\phi\,\mathbf e_\theta\right] \quad &\text{(the two products above)}
> \end{aligned}$$
>
> $$\boxed{m\,\mathbf a_1^P = k\left(2a\,\mathbf i_1 - a\,\mathbf e_r\right) + N\,\mathbf e_r - m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) - 2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P}$$
>
> **Units:** $[ka] = [m\Omega^2a] = [m\Omega a\dot\phi] = [N] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** one actual applied force, the reaction and two inertia forces; the attraction lies in the meridian plane, the centrifugal force is horizontal and away from the axis, the Coriolis force is normal to the relative velocity.

> [!derivation] Projections on the two tangent vectors
> **Law:** Newton's second law in a non-inertial frame projected on $\mathbf e_\phi$ and $\mathbf e_\theta$, which are normal to the reaction
> **Source:** Notes.pdf, Eq. 4.63; [Lecture 3, Slide 14]; [Lecture 5, Slide 28]
>
> $$\begin{aligned}
> \mathbf e_\phi:\quad ma\left(\ddot\phi - \sin\phi\cos\phi\,\dot\theta^2\right) &= -2ka\sin\phi - m\Omega^2a\sin\phi\cos\phi\sin^2\theta + 2m\Omega a\sin^2\phi\sin\theta\,\dot\theta \quad &\text{(attraction, centrifugal, Coriolis)} \\
> \mathbf e_\theta:\quad ma\left(\sin\phi\,\ddot\theta + 2\cos\phi\,\dot\phi\dot\theta\right) &= -m\Omega^2a\sin\phi\sin\theta\cos\theta - 2m\Omega a\sin\phi\sin\theta\,\dot\phi \quad &\text{(centrifugal, Coriolis)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \ddot\phi - \sin\phi\cos\phi\,\dot\theta^2 = -\frac{2k}{m}\sin\phi - \Omega^2\sin\phi\cos\phi\sin^2\theta + 2\Omega\sin^2\phi\sin\theta\,\dot\theta \cr \sin\phi\,\ddot\theta + 2\cos\phi\,\dot\phi\dot\theta = -\Omega^2\sin\phi\sin\theta\cos\theta - 2\Omega\sin\phi\sin\theta\,\dot\phi \end{gathered}}$$
>
> **Units:** $[k/m] = [\Omega^2] = [\Omega\dot\theta] = [\ddot\phi] = [\mathrm T^{-2}]$
> **Meaning:** two second-order equations for the two angles, free of the reaction; the projection on $\mathbf e_r$ gives the reaction in part (e). Away from the poles of the coordinates, where the sine of $\phi$ vanishes, the second equation may be divided by that sine.

### Answers and Checks

#### (c) Mechanical energy in S1

> [!derivation] Why the energy in S1 is conserved, and its expression
> **Law:** power of each force on the relative velocity; potentials of the attraction and of the centrifugal force
> **Source:** Notes.pdf, Eq. 4.14; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> Yes, for two reasons. First, the forces that do no work in $S_1$: the reaction (the sphere is at rest in $S_1$ and smooth, so the reaction is normal to the relative velocity), the Coriolis force (normal to the relative velocity), and the origin and Euler forces, which vanish. Second, the forces that work have potentials of the position in $S_1$: the attraction, because $A$ is at rest in $S_1$, and the centrifugal force, because the rate is constant and the axis fixed. The squared distance to the vertical axis is the squared radius minus the square of $z_1$.
>
> $$\begin{aligned}
> \mathbf N\cdot\mathbf v_1^P &= N\,\mathbf e_r\cdot\left(a\dot\phi\,\mathbf e_\phi + a\sin\phi\,\dot\theta\,\mathbf e_\theta\right) = 0 \quad &\text{(no power)} \\
> \mathbf F_{COR}\cdot\mathbf v_1^P &= 2m\Omega a^2\left(\sin^2\phi\sin\theta\,\dot\theta\,\dot\phi - \sin\phi\sin\theta\,\dot\phi\,\sin\phi\,\dot\theta\right) = 0 \quad &\text{(components of the two boxes)} \\
> \left|\mathbf r_1^P - \mathbf r_1^A\right|^2 &= a^2 - 4a^2\,\mathbf e_r\cdot\mathbf i_1 + 4a^2 = 5a^2 - 4a^2\cos\phi \quad &\text{(square of the difference)} \\
> V_1 &= \tfrac12 k\left(5a^2 - 4a^2\cos\phi\right) - \tfrac12 m\Omega^2\left(a^2 - a^2\sin^2\phi\sin^2\theta\right) \quad &\text{(Eq. 4.14; Slide 30)} \\
> T_1 &= \tfrac12 m\left|\mathbf v_1^P\right|^2 = \tfrac12 ma^2\left(\dot\phi^2 + \sin^2\phi\,\dot\theta^2\right) \quad &\text{(orthonormal components)} \\
> \frac{d}{dt}\left(T_1 + V_1\right) &= ma^2\dot\phi\left(\ddot\phi - \sin\phi\cos\phi\,\dot\theta^2\right) + ma^2\sin\phi\,\dot\theta\left(\sin\phi\,\ddot\theta + 2\cos\phi\,\dot\phi\dot\theta\right) + 2ka^2\sin\phi\,\dot\phi + m\Omega^2a^2\left(\sin\phi\cos\phi\sin^2\theta\,\dot\phi + \sin^2\phi\sin\theta\cos\theta\,\dot\theta\right) \quad &\text{(chain rule; terms regrouped)} \\
> &= a\dot\phi\left(2m\Omega a\sin^2\phi\sin\theta\,\dot\theta\right) + a\sin\phi\,\dot\theta\left(-2m\Omega a\sin\phi\sin\theta\,\dot\phi\right) = 0 \quad &\text{(the two equations of part (b))}
> \end{aligned}$$
>
> $$\boxed{\mathcal E_1 = \frac12 ma^2\left(\dot\phi^2 + \sin^2\phi\,\dot\theta^2\right) - 2ka^2\cos\phi + \frac12 m\Omega^2a^2\sin^2\phi\sin^2\theta = \text{const}}$$
>
> **Units:** $[ma^2\dot\phi^2] = [ka^2] = [m\Omega^2a^2] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the constant terms of the potential are dropped; the constant is fixed by initial conditions, which the statement does not give. What is left of the check is exactly the power of the Coriolis force, which vanishes.

#### (d) Equilibrium configurations

> [!derivation] Relative equilibria away from the poles of the coordinates
> **Law:** constant coordinates, so the rates and accelerations vanish in the two equations of part (b)
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6; Problems.pdf, p. 34
>
> With $\Lambda$ the ratio of $m\Omega^2$ to $k$, and the sine of $\phi$ not zero:
>
> $$\begin{aligned}
> \mathbf e_\theta:\quad 0 &= -\Omega^2\sin\phi\sin\theta\cos\theta \;\Rightarrow\; \sin\theta = 0 \ \text{ or } \ \cos\theta = 0 \quad &\text{($\Omega \ne 0$, $\sin\phi \ne 0$)} \\
> \mathbf e_\phi:\quad 0 &= -\sin\phi\left(2k + m\Omega^2\cos\phi\sin^2\theta\right) \;\Rightarrow\; 2 + \Lambda\cos\phi\sin^2\theta = 0 \quad &\text{(divided by $-k\sin\phi$)} \\
> \sin\theta = 0:\quad 2 &= 0 \quad &\text{(impossible: no equilibrium off the axis in the equatorial plane)} \\
> \cos\theta = 0,\ \sin^2\theta = 1:\quad \cos\phi^* &= -\frac{2}{\Lambda} = -\frac{2k}{m\Omega^2} \quad &\text{(needs $\Lambda \gt 2$ for $\sin\phi^* \ne 0$)} \\
> \mathbf r_1^P &= a\cos\phi^*\,\mathbf i_1 \pm a\sin\phi^*\,\mathbf k_1 = -\frac{2a}{\Lambda}\,\mathbf i_1 \pm a\sqrt{1 - \frac{4}{\Lambda^2}}\,\mathbf k_1 \quad &\text{($\theta = \pm\tfrac{\pi}{2}$, $\sin\phi^* \gt 0$)}
> \end{aligned}$$
>
> $$\boxed{E_3, E_4:\ \theta = \pm\frac{\pi}{2}, \ \cos\phi^* = -\frac{2k}{m\Omega^2}, \ \text{only for } \frac{m\Omega^2}{k} \gt 2}$$
>
> **Units:** $[2k/(m\Omega^2)] = [1]$
> **Meaning:** these two equilibria lie in the meridian plane through $A$ and the axis, on the half of the sphere away from $A$, one above and one below the equator.

> [!derivation] The poles of the coordinates and the reaction at each equilibrium
> **Law:** full vector balance of the forces at rest (the angle $\theta$ is undefined at the poles of the coordinates)
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Sec. 4.6
>
> At rest the Coriolis force vanishes; the applied force and the centrifugal force must be balanced by the radial reaction alone. At the equilibria of the previous box the centrifugal force is the product of $m\Omega^2$, which is $\Lambda k$, and the horizontal part $x_1\,\mathbf i_1$ of the position, with $x_1$ equal to $-2a/\Lambda$.
>
> $$\begin{aligned}
> E_1,\ \mathbf r_1^P = a\,\mathbf i_1:\quad \mathbf F_k + \mathbf F_C &= k\left(2a - a\right)\mathbf i_1 + m\Omega^2a\,\mathbf i_1 = \left(k + m\Omega^2\right)a\,\mathbf e_r \;\Rightarrow\; N = -\left(k + m\Omega^2\right)a \quad &\text{(both forces radial, along $\mathbf e_r = \mathbf i_1$)} \\
> E_2,\ \mathbf r_1^P = -a\,\mathbf i_1:\quad \mathbf F_k + \mathbf F_C &= k\left(2a + a\right)\mathbf i_1 - m\Omega^2a\,\mathbf i_1 = -\left(3k - m\Omega^2\right)a\,\mathbf e_r \;\Rightarrow\; N = \left(3k - m\Omega^2\right)a \quad &\text{(radial, along $\mathbf e_r = -\mathbf i_1$)} \\
> E_3, E_4:\quad \mathbf F_k + \mathbf F_C &= k\left(2a\,\mathbf i_1 - \mathbf r_1^P\right) + \Lambda k\left(-\frac{2a}{\Lambda}\right)\mathbf i_1 = -k\,\mathbf r_1^P = -ka\,\mathbf e_r \;\Rightarrow\; N = ka \quad &\text{(the horizontal pulls cancel)}
> \end{aligned}$$
>
> $$\boxed{E_1:\ N = -\left(k + m\Omega^2\right)a, \qquad E_2:\ N = \left(3k - m\Omega^2\right)a, \qquad E_3, E_4:\ N = ka}$$
>
> **Units:** $[ka] = [m\Omega^2a] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** $E_1$ (the point nearest $A$) and $E_2$ (the farthest) exist for every rate, because there both forces are radial. At $E_1$ the reaction points inwards: the sphere must pull the particle in, which needs the bilateral contact of the readings. At $E_2$ it points outwards while $m\Omega^2$ is below $3k$, vanishes when they are equal and points inwards beyond. At $E_3$ and $E_4$ the reaction points outwards.

#### (e) Reaction of the sphere

> [!derivation] Projection on the normal
> **Law:** Newton's second law in $S_1$ projected on $\mathbf e_r$, the only projection that contains $N$
> **Source:** Notes.pdf, Eq. 4.63; [Lecture 3, Slide 14]
>
> $$\begin{aligned}
> \mathbf e_r:\quad -ma\left(\dot\phi^2 + \sin^2\phi\,\dot\theta^2\right) &= N + ka\left(2\cos\phi - 1\right) + m\Omega^2a\left(1 - \sin^2\phi\sin^2\theta\right) + 2m\Omega a\left(\cos\theta\,\dot\phi - \sin\phi\cos\phi\sin\theta\,\dot\theta\right) \quad &\text{(radial components of part (b))} \\
> \phi = 0, \ \dot\phi = \dot\theta = 0:\quad N &= -ka - m\Omega^2a \quad &\text{(check: equals the value at $E_1$)} \\
> \phi = \pi, \ \dot\phi = \dot\theta = 0:\quad N &= -\left[ka\left(-2 - 1\right) + m\Omega^2a\right] = \left(3k - m\Omega^2\right)a \quad &\text{(check: equals the value at $E_2$)} \\
> E_3, E_4:\quad N &= -\left[ka\left(-\frac{4}{\Lambda} - 1\right) + m\Omega^2a\,\frac{4}{\Lambda^2}\right] = ka + \frac{4ka}{\Lambda} - \frac{4ka}{\Lambda} = ka \quad &\text{(check: $\sin^2\theta = 1$, $1 - \sin^2\phi^* = \cos^2\phi^*$, $m\Omega^2 = \Lambda k$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N = -\left[ma\left(\dot\phi^2 + \sin^2\phi\,\dot\theta^2\right) + ka\left(2\cos\phi - 1\right) + m\Omega^2a\left(1 - \sin^2\phi\sin^2\theta\right) + 2m\Omega a\left(\cos\theta\,\dot\phi - \sin\phi\cos\phi\sin\theta\,\dot\theta\right)\right]\mathbf e_r}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** once the two angles are known as functions of time, the reaction follows; $\mathbf e_r$ in terms of $\mathbf i_0$, $\mathbf j_0$, $\mathbf k_0$ is in the meridian box.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Kinematics in $S_1$ | $\mathbf r_1^P = a\,\mathbf e_r$, $\mathbf v_1^P = a\dot\phi\,\mathbf e_\phi + a\sin\phi\,\dot\theta\,\mathbf e_\theta$, $\mathbf a_1^P = -a(\dot\phi^2 + \sin^2\phi\,\dot\theta^2)\,\mathbf e_r + a(\ddot\phi - \sin\phi\cos\phi\,\dot\theta^2)\,\mathbf e_\phi + a(\sin\phi\,\ddot\theta + 2\cos\phi\,\dot\phi\dot\theta)\,\mathbf e_\theta$; $\mathbf i_1 = \cos\Omega t\,\mathbf i_0 + \sin\Omega t\,\mathbf j_0$, $\mathbf j_1 = -\sin\Omega t\,\mathbf i_0 + \cos\Omega t\,\mathbf j_0$, $\mathbf k_1 = \mathbf k_0$, spherical vectors as boxed |
| (b) Forces and equations | $\mathbf F_k = k(2a\,\mathbf i_1 - a\,\mathbf e_r)$, $\mathbf N = N\,\mathbf e_r$, $\mathbf F_C = m\Omega^2(\mathbf r_1^P - z_1\mathbf k_1)$, $\mathbf F_{COR} = -2m\Omega\,\mathbf k_1\times\mathbf v_1^P$; the two boxed scalar equations of part (b) |
| (c) Energy in $S_1$ | conserved: $\frac12 ma^2(\dot\phi^2 + \sin^2\phi\,\dot\theta^2) - 2ka^2\cos\phi + \frac12 m\Omega^2a^2\sin^2\phi\sin^2\theta = \text{const}$ |
| (d) Equilibria | $E_1$: $\phi = 0$ (point nearest $A$), $E_2$: $\phi = \pi$ (farthest point), for every $m\Omega^2/k$; $E_3$, $E_4$: $\theta = \pm\pi/2$, $\cos\phi = -2k/(m\Omega^2)$, only when $m\Omega^2/k \gt 2$; they branch off $E_2$ at the value 2 and tend to the top and bottom of the sphere as the ratio grows. In the other reading of the angles (azimuth $\phi$ in the equator, latitude $\theta$): $E_1$ at $(0, 0)$, $E_2$ at $(\pi, 0)$, $E_3$, $E_4$ at $\phi = \pi$, $\theta = \pm\arccos(2k/(m\Omega^2))$. With a one-sided contact on the outer face (reaction outwards only), $E_1$ is not admissible, and $E_2$ only when $m\Omega^2 \le 3k$ |
| (e) Reaction | $\mathbf N = -[ma(\dot\phi^2 + \sin^2\phi\,\dot\theta^2) + ka(2\cos\phi - 1) + m\Omega^2a(1 - \sin^2\phi\sin^2\theta) + 2m\Omega a(\cos\theta\,\dot\phi - \sin\phi\cos\phi\sin\theta\,\dot\theta)]\,\mathbf e_r$ |

**Check against the official key:** Problems.pdf, p. 76 prints no answer for problem 49. Independent checks: the energy of part (c) is constant along the equations of part (b), the reaction of part (e) gives at rest the values of the vector balance at the equilibria, and the limiting cases follow.

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.31; Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> \Omega \to 0:\quad \mathcal E_1 &= \tfrac12 ma^2\left(\dot\phi^2 + \sin^2\phi\,\dot\theta^2\right) - 2ka^2\cos\phi \quad &\text{(fixed sphere: only the attraction works)} \\
> \Omega = 0:\quad -2k\sin\phi &= 0 \;\Rightarrow\; \phi = 0 \text{ or } \phi = \pi \quad &\text{(non-rotating sphere: $\mathbf e_\theta$ equation holds identically; only $E_1$ and $E_2$ exist)} \\
> \Lambda \to 2^+:\quad \cos\phi^* &= -\frac{2}{\Lambda} \to -1 \quad &\text{($E_3$ and $E_4$ merge with $E_2$)} \\
> \Lambda \to \infty:\quad \cos\phi^* &\to 0, \quad \mathbf r_1^P \to \pm a\,\mathbf k_1 \quad &\text{($E_3$, $E_4$ tend to the top and bottom of the sphere)} \\
> E_3:\quad \left|\mathbf r_1^P\right|^2 &= \frac{4a^2}{\Lambda^2} + a^2\left(1 - \frac{4}{\Lambda^2}\right) = a^2 \quad &\text{(check: on the sphere)}
> \end{aligned}$$
>
> $$\boxed{\frac{m\Omega^2}{k} \le 2: \ E_1, E_2 \text{ only}; \qquad \frac{m\Omega^2}{k} \gt 2: \ E_1, E_2, E_3, E_4}$$
>
> **Units:** $[\Lambda] = [1]$
> **Meaning:** the rotation must be fast enough, compared with the stiffness of the attraction, for the centrifugal push away from the axis to balance the attraction off the line $OA$. The statement does not ask for stability, which is not discussed here.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Meridian circle of the sphere through A and the axis, θ = ±90° (Problem 49)", "intro": "The statement gives no numbers: unit values a = 1 m, k = 1 N/m, m = 1 kg and Ω = 2 rad/s, so mΩ²/k = 4, above 2, and the equilibria E3 and E4 of part (d) exist. The hoop is the great circle of the sphere in the plane of i1 (towards A) and k1, the circle θ = ±90° on which E3 and E4 lie, turning about k0 with the frame slider Ωt; the rest of the sphere is not drawn. The slider q is measured from the lowest point, so cos φ is sin q. The blue arrow from O ends at A, at 2a on i1, and the pink arrow is the attraction k PA, scaled by 0.3. The default is the lower equilibrium, φ = 120° on θ = −90°, at relative rest. The readouts are those of relative rest on this circle; the archetype's drag velocity uses the frame rate Ω.", "params": {"wire": "hoop", "R": 1.0, "e": 0, "hgt": 0, "Omega": 2.0, "qdot": 0, "extent": 2.4, "a": 1.0, "kk": 1.0, "m": 1.0}, "defaults": {"psi": 0, "q": -30}, "sliders": {"psi": {"label": "Angle of the frame Ωt"}, "q": {"label": "Hoop angle q from the lowest point"}}, "readouts": [{"label": "cos φ = x1/a", "expr": "x1/a", "unit": "", "digits": 4}, {"label": "(d) E3, E4: cos φ* = −2k/(mΩ²)", "expr": "-2*kk/(m*Omega^2)", "unit": "", "digits": 4}, {"label": "(c) Potential part of E1 at rest, −2ka² cos φ + ½mΩ²a² sin²φ sin²θ", "expr": "-2*kk*a*x1 + 0.5*m*Omega^2*z1^2", "unit": "J", "digits": 4}, {"label": "(e) N at relative rest, −[ka(2 cos φ − 1) + mΩ²a(1 − sin²φ sin²θ)]", "expr": "-(kk*a*(2*x1/a - 1) + m*Omega^2*a*(1 - z1^2/a^2))", "unit": "N", "digits": 4}, {"label": "(b) φ̈ at relative rest on θ = ±90°, −(2k/m) sin φ − Ω² sin φ cos φ", "expr": "-(2*kk/m)*sqrt(1 - (x1/a)^2) - Omega^2*sqrt(1 - (x1/a)^2)*x1/a", "unit": "rad/s²", "digits": 4}, {"label": "(d) Reaction at E1, −(k + mΩ²)a", "expr": "-(kk + m*Omega^2)*a", "unit": "N", "digits": 4}, {"label": "(d) Reaction at E2, (3k − mΩ²)a", "expr": "(3*kk - m*Omega^2)*a", "unit": "N", "digits": 4}, {"label": "(d) Reaction at E3, E4, ka", "expr": "kk*a", "unit": "N", "digits": 4}, {"label": "Ratio mΩ²/k", "expr": "m*Omega^2/kk", "unit": "", "digits": 3}], "vectors": [{"label": "A", "at": ["0", "0", "0"], "comp": ["2*a*cos(psi)", "2*a*sin(psi)", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "k PA", "at": ["x", "y", "z"], "comp": ["kk*(2*a*cos(psi) - x)", "kk*(2*a*sin(psi) - y)", "-kk*z"], "scale": 0.3, "cls": "m3-w"}]}

---

