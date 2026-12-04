---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-18
title: "Problem 18: Heavy Particle on a Cone"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 18: Heavy Particle on a Cone"
heading_solution: "Problem 18: Heavy Particle on a Cone"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 18: Heavy Particle on a Cone

## Statement

A heavy particle of mass $m$ is moving without friction on a cone which is described as:

$$ z^2 = x^2 + y^2 $$

The frame of reference $Oxyz$ is inertial and $Oz$ is the ascending vertical. The initial coordinates of the particle are $(a, 0, a)$ and its velocity is $\sqrt{ag}\,\mathbf{j}$. Reduce the problem to integral equations and determine the maximum and minumum [sic] value of $z$ along the motion.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ slides without friction on the cone of the statement, whose vertex is the origin $O$ and whose axis is the ascending vertical $Oz$. The statement gives the initial position and velocity and asks for the reduction of the problem to integrals and for the extreme values of the height $z$ (Problems.pdf, p. 10). The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7: constraints and coordinates, frames, kinematics, forces, equations of motion, integration.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the vertex of the cone (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$, $\mathbf k$ vertical **upward** (ascending $Oz$), right-handed |
| Cylindrical basis | $\mathcal B_1 = \{\mathbf e_R, \mathbf e_\theta, \mathbf k\}$, $\mathcal B_0$ turned by the azimuth $\theta$ about $\mathbf k$ (Notes.pdf, Eq. 2.24) |
| Surface basis | $\mathcal B_2 = \{\mathbf e_g, \mathbf e_\theta, \mathbf n\}$: $\mathbf e_g$ along the generator through $P$ (upward), $\mathbf n$ normal to the cone towards its axis; $\mathcal B_1$ turned about $\mathbf e_\theta$ |
| Cylindrical coordinates | $R$ (distance to the axis), $\theta$ (azimuth from the plane $Oxz$), $z$ (height) (Notes.pdf, Eq. 2.23) |
| Constraint | $f(x, y, z) = x^2 + y^2 - z^2 = 0$ with $z \gt 0$ (upper nappe, the one that contains the initial point); in cylindrical coordinates $z = R$ |
| Classification | holonomic (an equation among the coordinates), stationary (no explicit time), smooth (ideal: the reaction is normal to the surface); the particle rides on the inner face of the cone, so the contact is unilateral and is checked by the sign of the reaction ([Lecture 3, Slide 21]) |
| Degrees of freedom | a free particle has 3; one surface constraint leaves 2: $R(t)$ and $\theta(t)$ ([Lecture 3, Slide 4]) |
| Data | $m$ [kg], $g$ [m s$^{-2}$], $a$ [m] |
| Applied force | weight $-mg\,\mathbf k$ |
| Reaction | $\mathbf N = N\,\mathbf n$, one unknown component, since the normal subspace of a surface has dimension 1 (Notes.pdf, Sec. 6.3; Notes.pdf, Sec. 6.4) |
| Initial conditions | $\mathbf r_0^P(0) = a\,\mathbf i + a\,\mathbf k$, $\mathbf v_0^P(0) = \sqrt{ag}\,\mathbf j$: $R(0) = a$, $\theta(0) = 0$, $\dot R(0) = 0$, $\dot\theta(0) = \sqrt{g/a}$ (from $a\dot\theta(0) = \sqrt{ag}$, see the kinematics) |
| Hypotheses | no friction (statement); the reaction may only push the particle away from the surface towards the axis; the result shows that it always does |

![[attachments/EM-SOL/p18-meridian.svg]]

### Change of Basis and Position Vector

The cylindrical basis is seen from above, along $\mathbf k$: with $\mathbf i$ to the right and $\mathbf j$ up, $\mathbf k$, the cross product of $\mathbf i$ and $\mathbf j$, points out of the paper (⊙), and a positive rotation about $\mathbf k$ is counterclockwise.

![[attachments/EM-SOL/p18-rotation-k.svg]]

> [!derivation] Cylindrical basis: rotation about k
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24
>
> View along $\mathbf k$ (⊙). The unit vector $\mathbf e_R$ is $\mathbf i$ turned counterclockwise by $\theta$: its right triangle has hypotenuse 1, adjacent leg $\cos\theta$ along $\mathbf i$ and opposite leg $\sin\theta$ along $\mathbf j$. The unit vector $\mathbf e_\theta$ is $\mathbf j$ turned by the same angle: its adjacent leg $\cos\theta$ lies along $\mathbf j$ and its opposite leg $\sin\theta$ along minus $\mathbf i$, because turning the upward vector counterclockwise leans it to the left; that is the origin of the minus sign.
>
> $$\begin{aligned}
> \mathbf e_R &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{(adjacent leg on $\mathbf i$, opposite leg on $\mathbf j$)} \\
> \mathbf e_\theta &= -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(adjacent leg on $\mathbf j$, opposite leg on $-\mathbf i$)} \\
> \mathbf e_R\times\mathbf e_\theta &= \cos^2\theta\,\mathbf i\times\mathbf j - \sin^2\theta\,\mathbf j\times\mathbf i = \left(\cos^2\theta + \sin^2\theta\right)\mathbf k = \mathbf k \quad &\text{(right-handed: $\mathbf j\times\mathbf i = -\mathbf k$)} \\
> \det[{}_0R_1] &= \cos\theta\left(\cos\theta\cdot 1 - 0\right) - \left(-\sin\theta\right)\left(\sin\theta\cdot 1 - 0\right) + 0 = 1 \quad &\text{(expansion along the first row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\theta + \sin^2\theta = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(row 1 times rows 1 and 2; row 3 is the unit row of $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** every entry is a direction cosine, dimensionless: $[1]$; $\theta$ in radians, dimensionless
> **Meaning:** the columns are $\mathbf e_R$, $\mathbf e_\theta$, $\mathbf k$ written in $\mathcal B_0$; $\mathbf e_R$ points horizontally away from the axis, towards the particle.

> [!derivation] Normal of the cone from the gradient
> **Law:** the gradient of the implicit equation is normal to the surface; unit normal by normalisation
> **Source:** Notes.pdf, Eq. 6.9; Notes.pdf, Eq. 6.10; Notes.pdf, Eq. 2.23
>
> $$\begin{aligned}
> \nabla f &= 2x\,\mathbf i + 2y\,\mathbf j - 2z\,\mathbf k \quad &\text{(partial derivatives of $x^2 + y^2 - z^2$)} \\
> &= 2R\left(\cos\theta\,\mathbf i + \sin\theta\,\mathbf j\right) - 2z\,\mathbf k = 2R\,\mathbf e_R - 2z\,\mathbf k \quad &\text{($x = R\cos\theta$, $y = R\sin\theta$)} \\
> &= 2R\left(\mathbf e_R - \mathbf k\right) \quad &\text{(on the cone $z = R$)} \\
> |\nabla f| &= 2R\sqrt{1 + 1} = 2\sqrt2\,R \quad &\text{($\mathbf e_R \perp \mathbf k$, both unit)} \\
> \mathbf n &= -\frac{\nabla f}{|\nabla f|} = \frac{1}{\sqrt2}\left(-\mathbf e_R + \mathbf k\right) \quad &\text{(sign chosen towards the axis and upwards, the side of the particle)}
> \end{aligned}$$
>
> $$\boxed{\mathbf n = \frac{1}{\sqrt2}\left(-\mathbf e_R + \mathbf k\right), \qquad V_N = \mathrm{span}\{\mathbf n\}}$$
>
> **Units:** $[\nabla f] = [\mathrm{L}]$; $\mathbf n$ is dimensionless
> **Meaning:** the normal lies in the meridian plane of $P$ and makes 45 degrees with the vertical; the reaction of the smooth cone can only act along it.

> [!derivation] Surface basis: rotation about e_theta in the meridian plane
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.16; Notes.pdf, Eq. 1.19
>
> View of the meridian plane of $P$ with $\mathbf e_R$ to the right and $\mathbf k$ up. Since $\mathbf e_\theta$ is the cross product of $\mathbf k$ and $\mathbf e_R$, it points into the paper (⊗) in this view, and a positive rotation about $\mathbf e_\theta$ (right-hand rule, thumb into the paper) is clockwise as seen. The generator $z = R$ rises at 45 degrees, so $\mathbf e_g$ is $\mathbf e_R$ turned counterclockwise by $\pi/4$: Notes.pdf, Eq. 1.19 with the negative angle $-\pi/4$. Its right triangle is the one of the generator itself: hypotenuse $R\sqrt2$ (the distance $OP$), adjacent leg $R$ (horizontal), opposite leg $z$, equal to $R$ (vertical); divided by the hypotenuse the legs give $\cos\frac{\pi}{4}$ and $\sin\frac{\pi}{4}$. The vector $\mathbf n$ is $\mathbf k$ turned by the same angle: adjacent leg along $\mathbf k$, opposite leg along minus $\mathbf e_R$ (turning the upward vector counterclockwise leans it to the left, towards the axis): that is the minus sign.
>
> $$\begin{aligned}
> \mathbf e_g &= \cos\tfrac{\pi}{4}\,\mathbf e_R + \sin\tfrac{\pi}{4}\,\mathbf k = \tfrac{1}{\sqrt2}\left(\mathbf e_R + \mathbf k\right) \quad &\text{(adjacent leg on $\mathbf e_R$, opposite leg on $\mathbf k$)} \\
> \mathbf n &= -\sin\tfrac{\pi}{4}\,\mathbf e_R + \cos\tfrac{\pi}{4}\,\mathbf k = \tfrac{1}{\sqrt2}\left(-\mathbf e_R + \mathbf k\right) \quad &\text{(same vector as from the gradient)} \\
> \mathbf e_g\times\mathbf e_\theta &= \tfrac{1}{\sqrt2}\left(\mathbf e_R\times\mathbf e_\theta + \mathbf k\times\mathbf e_\theta\right) = \tfrac{1}{\sqrt2}\left(\mathbf k - \mathbf e_R\right) = \mathbf n \quad &\text{($\mathbf e_R\times\mathbf e_\theta = \mathbf k$, $\mathbf k\times\mathbf e_\theta = -\mathbf e_R$: right-handed)} \\
> \det[{}_1R_2] &= \tfrac{1}{\sqrt2}\left(1\cdot\tfrac{1}{\sqrt2} - 0\right) - 0 + \left(-\tfrac{1}{\sqrt2}\right)\left(0 - 1\cdot\tfrac{1}{\sqrt2}\right) = \tfrac12 + \tfrac12 = 1 \quad &\text{(expansion along the first row)} \\
> \left([{}_1R_2][{}_1R_2]^T\right)_{11} &= \tfrac12 + \tfrac12 = 1, \quad \left([{}_1R_2][{}_1R_2]^T\right)_{13} = \tfrac12 - \tfrac12 = 0 \quad &\text{(row 1 times rows 1 and 3; row 2 is the unit row of $\mathbf e_\theta$)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_2] = \begin{pmatrix} \tfrac{1}{\sqrt2} & 0 & -\tfrac{1}{\sqrt2} \cr 0 & 1 & 0 \cr \tfrac{1}{\sqrt2} & 0 & \tfrac{1}{\sqrt2} \end{pmatrix}, \quad \det[{}_1R_2] = 1, \quad [{}_1R_2][{}_1R_2]^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** $\mathbf e_g$ and $\mathbf e_\theta$ span the tangent plane $V_T$ of the cone at $P$ and $\mathbf n$ spans the normal line $V_N$; the basis separates the directions where the particle may move from the one where the reaction acts.

> [!derivation] Position vector of the particle
> **Law:** position vector in cylindrical coordinates with the constraint substituted
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.28; [Lecture 3, Slide 4]
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} = R\,\mathbf e_R + z\,\mathbf k \quad &\text{(horizontal leg plus vertical leg of the meridian triangle)} \\
> &= R\,\mathbf e_R + R\,\mathbf k \quad &\text{(constraint $z = R$ substituted: only $R$ and $\theta$ remain)} \\
> \mathbf r_0^P(0) &= a\,\mathbf i + a\,\mathbf k \quad &\text{($R(0) = a$, $\theta(0) = 0$ so $\mathbf e_R(0) = \mathbf i$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = R\,\mathbf e_R + R\,\mathbf k}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** the two free coordinates parametrise the cone, so the constraint holds identically and never has to be imposed again.

### Kinematics

> [!derivation] Derivatives of the cylindrical unit vectors
> **Law:** derivative of a unit vector of a rotating basis, $\dot{\mathbf u} = \boldsymbol\omega\times\mathbf u$
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \dot\theta\,\mathbf k \quad &\text{($\mathcal B_1$ turns about $\mathbf k$ at the rate of $\theta$)} \\
> \dot{\mathbf e}_R &= \dot\theta\,\mathbf k\times\mathbf e_R = \dot\theta\,\mathbf e_\theta \quad &\text{($\mathbf k\times\mathbf e_R = \mathbf e_\theta$, right-handed $\mathcal B_1$)} \\
> \dot{\mathbf e}_\theta &= \dot\theta\,\mathbf k\times\mathbf e_\theta = -\dot\theta\,\mathbf e_R \quad &\text{($\mathbf k\times\mathbf e_\theta = -\mathbf e_R$)} \\
> \dot{\mathbf k} &= \mathbf 0 \quad &\text{($\mathbf k$ is the rotation axis and is fixed in $S_0$)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_R = \dot\theta\,\mathbf e_\theta, \qquad \dot{\mathbf e}_\theta = -\dot\theta\,\mathbf e_R, \qquad \dot{\mathbf k} = \mathbf 0}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** the horizontal unit vectors turn with the meridian plane of the particle.

> [!derivation] Velocity and acceleration of the particle
> **Law:** velocity and acceleration as time derivatives of the position vector in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Eq. 2.29; Notes.pdf, Eq. 2.30
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(R\,\mathbf e_R + R\,\mathbf k\right) = \dot R\,\mathbf e_R + R\,\dot{\mathbf e}_R + \dot R\,\mathbf k \quad &\text{(product rule; $\mathbf k$ constant)} \\
> &= \dot R\,\mathbf e_R + R\dot\theta\,\mathbf e_\theta + \dot R\,\mathbf k \quad &\text{(derivative of $\mathbf e_R$)} \\
> \mathbf a_0^P &= \ddot R\,\mathbf e_R + \dot R\dot\theta\,\mathbf e_\theta + \left(\dot R\dot\theta + R\ddot\theta\right)\mathbf e_\theta + R\dot\theta\,\dot{\mathbf e}_\theta + \ddot R\,\mathbf k \quad &\text{(product rule on each term)} \\
> &= \left(\ddot R - R\dot\theta^2\right)\mathbf e_R + \left(2\dot R\dot\theta + R\ddot\theta\right)\mathbf e_\theta + \ddot R\,\mathbf k \quad &\text{(derivative of $\mathbf e_\theta$; terms grouped)} \\
> |\mathbf v_0^P|^2 &= \dot R^2 + R^2\dot\theta^2 + \dot R^2 = 2\dot R^2 + R^2\dot\theta^2 \quad &\text{(orthonormal components)} \\
> \mathbf v_0^P(0) &= a\,\dot\theta(0)\,\mathbf j = \sqrt{ag}\,\mathbf j \Rightarrow \dot\theta(0) = \sqrt{g/a}, \quad \dot R(0) = 0 \quad &\text{(at $t = 0$, $\mathbf e_\theta = \mathbf j$; comparison with the data)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot R\,\mathbf e_R + R\dot\theta\,\mathbf e_\theta + \dot R\,\mathbf k, \qquad \mathbf a_0^P = \left(\ddot R - R\dot\theta^2\right)\mathbf e_R + \left(2\dot R\dot\theta + R\ddot\theta\right)\mathbf e_\theta + \ddot R\,\mathbf k}$$
>
> **Units:** velocity $[\mathrm{L\,T^{-1}}]$: $[\dot R] = [R\dot\theta] = [\mathrm{L\,T^{-1}}]$; acceleration $[\mathrm{L\,T^{-2}}]$: $[\ddot R] = [R\dot\theta^2] = [\dot R\dot\theta] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the velocity has no component along $\mathbf n$ (its $\mathbf e_R$ and $\mathbf k$ components are equal, so it lies in the tangent plane), as a stationary constraint requires; the initial velocity is horizontal, along the parallel.

### Forces and Equations of Motion

The free-body diagram, drawn in the meridian plane, shows the weight and the normal reaction. The frame $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p18-fbd.svg]]

> [!derivation] Newton's second law with the reaction, projected on the surface basis
> **Law:** Newton's second law in an inertial frame with the constraint force; projection on the tangent and normal directions
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 6.11; [Lecture 3, Slide 13]; [Lecture 3, Slide 14]
>
> The weight and the acceleration are written in $\mathcal B_2$ with the inverse relations of the surface basis, read from the rows of $[{}_1R_2]$.
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -mg\,\mathbf k + N\,\mathbf n \quad &\text{(weight plus normal reaction; 3 equations, unknowns $R$, $\theta$, $N$)} \\
> \mathbf e_R &= \tfrac{1}{\sqrt2}\left(\mathbf e_g - \mathbf n\right), \quad \mathbf k = \tfrac{1}{\sqrt2}\left(\mathbf e_g + \mathbf n\right) \quad &\text{(rows 1 and 3 of $[{}_1R_2]$)} \\
> \mathbf a_0^P\cdot\mathbf e_g &= \tfrac{1}{\sqrt2}\left(\ddot R - R\dot\theta^2 + \ddot R\right) = \tfrac{1}{\sqrt2}\left(2\ddot R - R\dot\theta^2\right) \quad &\text{(components on $\mathbf e_R$ and $\mathbf k$ projected)} \\
> \mathbf a_0^P\cdot\mathbf n &= \tfrac{1}{\sqrt2}\left(-\ddot R + R\dot\theta^2 + \ddot R\right) = \tfrac{1}{\sqrt2}\,R\dot\theta^2 \quad &\text{(same, on $\mathbf n$)} \\
> \mathbf e_g:\ \tfrac{m}{\sqrt2}\left(2\ddot R - R\dot\theta^2\right) &= -\tfrac{mg}{\sqrt2} \quad &\text{(tangent: $\mathbf n\cdot\mathbf e_g = 0$, the reaction drops out)} \\
> \mathbf e_\theta:\ m\left(2\dot R\dot\theta + R\ddot\theta\right) &= 0 \quad &\text{(tangent: neither the weight nor the reaction has an azimuthal part)} \\
> \mathbf n:\ \tfrac{m}{\sqrt2}\,R\dot\theta^2 &= -\tfrac{mg}{\sqrt2} + N \quad &\text{(normal: it holds the reaction)}
> \end{aligned}$$
>
> $$\boxed{2\ddot R - R\dot\theta^2 + g = 0, \qquad 2\dot R\dot\theta + R\ddot\theta = 0, \qquad N = \frac{m}{\sqrt2}\left(g + R\dot\theta^2\right)}$$
>
> **Units:** every term of the first two equations in $[\mathrm{L\,T^{-2}}]$; $[N] = [\mathrm{M}][\mathrm{L\,T^{-2}}] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the two tangent projections are the equations of motion of the two degrees of freedom, free of the reaction; the normal projection gives the reaction once the motion is known (dynamical decoupling). Since $N$ is a sum of positive terms, the cone always pushes the particle towards the axis: the unilateral contact never opens.

> [!derivation] First integral of the azimuthal equation
> **Law:** the azimuthal equation is an exact derivative; integration with Barrow's rule
> **Source:** Notes.pdf, Sec. 7.7; Notes.pdf, Eq. 2.30
>
> $$\begin{aligned}
> \frac{d}{dt}\left(R^2\dot\theta\right) &= 2R\dot R\,\dot\theta + R^2\ddot\theta = R\left(2\dot R\dot\theta + R\ddot\theta\right) \quad &\text{(product rule; chain rule on $R^2$)} \\
> \frac{d}{dt}\left(R^2\dot\theta\right) &= 0 \quad &\text{(azimuthal equation times $R$)} \\
> \int_0^t \frac{d}{dt'}\left(R^2\dot\theta\right)dt' &= \left[R^2\dot\theta\right]_0^t = R^2\dot\theta - R(0)^2\dot\theta(0) = 0 \quad &\text{(Barrow's rule between $0$ and $t$)} \\
> R^2\dot\theta &= a^2\sqrt{g/a} = a\sqrt{ag} \equiv h \quad &\text{(initial data)}
> \end{aligned}$$
>
> $$\boxed{R^2\dot\theta = h = a\sqrt{ag}, \qquad \dot\theta = \frac{a\sqrt{ag}}{R^2}}$$
>
> **Units:** $[R^2\dot\theta] = [\mathrm{L^2\,T^{-1}}]$; $[a\sqrt{ag}] = [\mathrm{L}][\mathrm{L\,T^{-1}}] = [\mathrm{L^2\,T^{-1}}]$
> **Meaning:** no force has a moment about the vertical axis (the weight is vertical and the reaction lies in the meridian plane), so this areal quantity is constant: the particle turns faster when it is closer to the axis.

> [!derivation] Energy integral derived from the meridian equation
> **Law:** the equation of motion multiplied by the rate of the coordinate is an exact derivative (chain rule); Barrow's rule
> **Source:** Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; Notes.pdf, Eq. 6.12
>
> $$\begin{aligned}
> R\dot\theta^2 &= R\,\frac{h^2}{R^4} = \frac{h^2}{R^3} \quad &\text{(first integral substituted)} \\
> 2\dot R\ddot R - \frac{h^2}{R^3}\,\dot R + g\dot R &= 0 \quad &\text{(meridian equation times $\dot R$)} \\
> \frac{d}{dt}\left(\dot R^2\right) &= 2\dot R\ddot R, \quad \frac{d}{dt}\left(\frac{h^2}{2R^2}\right) = -\frac{h^2}{R^3}\,\dot R, \quad \frac{d}{dt}\left(gR\right) = g\dot R \quad &\text{(chain rule on each term)} \\
> \frac{d}{dt}\left(\dot R^2 + \frac{h^2}{2R^2} + gR\right) &= 0 \quad &\text{(sum of the three derivatives)} \\
> \left[\dot R^2 + \frac{h^2}{2R^2} + gR\right]_0^t &= 0 \quad &\text{(Barrow's rule between $0$ and $t$)} \\
> \dot R^2 + \frac{h^2}{2R^2} + gR &= 0 + \frac{a^3 g}{2a^2} + ga = \tfrac32\,ga \quad &\text{($\dot R(0) = 0$, $R(0) = a$, $h^2 = a^3 g$)} \\
> \tfrac12 m|\mathbf v_0^P|^2 + mgz &= m\left(\dot R^2 + \frac{R^2\dot\theta^2}{2} + gR\right) = \tfrac32\,mga \quad &\text{(the same constant times $m$: kinetic plus potential energy)}
> \end{aligned}$$
>
> $$\boxed{\dot R^2 = \tfrac32\,ga - gR - \frac{a^3 g}{2R^2}}$$
>
> **Units:** every term in $[\mathrm{L^2\,T^{-2}}]$: $[ga] = [gR] = [\mathrm{L\,T^{-2}}][\mathrm{L}]$; $[a^3 g/R^2] = [\mathrm{L^3}][\mathrm{L\,T^{-2}}]/[\mathrm{L^2}]$; energy $[\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the mechanical energy is conserved: the weight derives from a potential and the reaction of the stationary smooth cone does no work, since it is normal to the velocity.

### Answers and Checks

#### Reduction to integrals

> [!derivation] Quadratures of the motion
> **Law:** separation of variables in the energy integral; Barrow's rule
> **Source:** Notes.pdf, Eq. 4.44; Notes.pdf, Sec. 7.7
>
> For any data of the same kind (energy constant $E$ per unit mass written as $e$, areal constant $h$, start at $R_0$), the two first integrals give the motion by two quadratures.
>
> $$\begin{aligned}
> \frac{dR}{dt} &= \pm\sqrt{\Phi(R)}, \quad \Phi(R) = e - gR - \frac{h^2}{2R^2} \quad &\text{(energy integral solved for $\dot R$)} \\
> \frac{dR'}{\pm\sqrt{\Phi(R')}} &= dt' \quad &\text{(separation of variables)} \\
> \int_{R_0}^{R}\frac{dR'}{\pm\sqrt{\Phi(R')}} &= \int_0^t dt' = \left[t'\right]_0^t = t \quad &\text{(integration; Barrow's rule on the right)} \\
> \theta(t) - \theta(0) &= \int_0^t \dot\theta\,dt' = \int_0^t \frac{h}{R(t')^2}\,dt' \quad &\text{(areal integral, Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{t = \int_{R_0}^{R}\frac{dR'}{\pm\sqrt{e - gR' - h^2/(2R'^2)}}, \qquad \theta(t) = \theta(0) + \int_0^t\frac{h\,dt'}{R(t')^2}, \qquad z(t) = R(t)}$$
>
> **Units:** $[\Phi] = [\mathrm{L^2\,T^{-2}}]$, so $[dR/\sqrt\Phi] = [\mathrm{L}]/[\mathrm{L\,T^{-1}}] = [\mathrm{T}]$; $[h/R^2] = [\mathrm{T^{-1}}]$
> **Meaning:** the radius, and with it the height, oscillates between the zeros of $\Phi$; the azimuth follows from the radius.

#### Maximum and minimum of z

> [!derivation] Turning points of the radius for the data of the statement
> **Law:** the motion is possible only where the squared rate is not negative; factorisation of the cubic
> **Source:** Notes.pdf, Eq. 4.28; Problems.pdf, p. 10
>
> $$\begin{aligned}
> \Phi(R) &= \tfrac32\,ga - gR - \frac{a^3 g}{2R^2} = -\frac{g}{2R^2}\left(2R^3 - 3aR^2 + a^3\right) \quad &\text{(common denominator $2R^2$)} \\
> 2a^3 - 3a\cdot a^2 + a^3 &= 0 \quad &\text{($R = a$ is a root: the start)} \\
> \left(R - a\right)\left(2R^2 - aR - a^2\right) &= 2R^3 - aR^2 - a^2R - 2aR^2 + a^2R + a^3 = 2R^3 - 3aR^2 + a^3 \quad &\text{(division by $R - a$, checked by expansion)} \\
> 2R^2 - aR - a^2 &= \left(R - a\right)\left(2R + a\right) \quad &\text{(roots $a$ and $-a/2$ of the quadratic)} \\
> \Phi(R) &= -\frac{g\left(2R + a\right)}{2R^2}\left(R - a\right)^2 \quad &\text{(double root at $a$)} \\
> \Phi(R) &\le 0 \ \text{for } R \gt 0, \quad \Phi(R) = 0 \iff R = a \quad &\text{($2R + a \gt 0$, square not negative)} \\
> \dot R^2 = \Phi(R) \ge 0 &\Rightarrow R(t) \equiv a \Rightarrow \dot\theta = \frac{a\sqrt{ag}}{a^2} = \sqrt{g/a} \quad &\text{(only the double root is accessible)} \\
> \theta(t) &= \int_0^t\sqrt{g/a}\,dt' = \left[\sqrt{g/a}\,t'\right]_0^t = \sqrt{g/a}\,t \quad &\text{(Barrow's rule, $\theta(0) = 0$)}
> \end{aligned}$$
>
> $$\boxed{R(t) \equiv a, \quad z_{\max} = z_{\min} = a, \quad \theta(t) = \sqrt{g/a}\,t}$$
>
> **Units:** $[\Phi] = [\mathrm{L\,T^{-2}}][\mathrm{L^3}]/[\mathrm{L^2}] = [\mathrm{L^2\,T^{-2}}]$; $[\sqrt{g/a}] = [\mathrm{T^{-1}}]$
> **Meaning:** the data are exactly those of a steady circular orbit: the particle runs round the horizontal circle of radius $a$ at height $a$ with constant speed $\sqrt{ag}$; the height neither rises nor falls.

> [!derivation] Check of the circular motion and of the reaction
> **Law:** Newton's second law on the circular orbit; sign of the unilateral reaction
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 6.4
>
> $$\begin{aligned}
> \mathbf a_0^P &= -a\,\frac{g}{a}\,\mathbf e_R = -g\,\mathbf e_R \quad &\text{($R = a$, $\dot R = \ddot R = 0$, $\ddot\theta = 0$, $\dot\theta^2 = g/a$)} \\
> N &= \frac{m}{\sqrt2}\left(g + a\,\frac{g}{a}\right) = \sqrt2\,mg \quad &\text{(reaction formula)} \\
> -mg\,\mathbf k + N\,\mathbf n &= -mg\,\mathbf k + \sqrt2\,mg\,\tfrac{1}{\sqrt2}\left(-\mathbf e_R + \mathbf k\right) = -mg\,\mathbf e_R \quad &\text{(sum of the forces)} \\
> m\,\mathbf a_0^P &= -mg\,\mathbf e_R \quad &\text{(equal: Newton's law holds)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N = mg\left(-\mathbf e_R + \mathbf k\right), \qquad |\mathbf N| = \sqrt2\,mg \gt 0}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the vertical part of the reaction carries the weight and its horizontal part, pointing to the axis, supplies the centripetal force $m v^2/a$ with $v^2 = ag$; the cone pushes, so the contact holds.

> [!derivation] Limiting case: a slightly perturbed start
> **Law:** linearisation of the meridian equation about the circular orbit
> **Source:** Notes.pdf, Sec. 4.6; Notes.pdf, Eq. 5.6
>
> If the start radius is moved to $a$ plus a small $\rho$ with the same areal constant $h$, the meridian equation is linearised in $\rho$.
>
> $$\begin{aligned}
> 2\ddot\rho &= \frac{h^2}{\left(a + \rho\right)^3} - g \quad &\text{(meridian equation with $R\dot\theta^2 = h^2/R^3$)} \\
> \frac{h^2}{\left(a + \rho\right)^3} &\approx \frac{h^2}{a^3}\left(1 - \frac{3\rho}{a}\right) = g - \frac{3g}{a}\,\rho \quad &\text{(first-order Taylor expansion; $h^2 = a^3 g$)} \\
> \ddot\rho + \frac{3g}{2a}\,\rho &= 0 \quad &\text{(the constant terms cancel; division by 2)}
> \end{aligned}$$
>
> $$\boxed{\omega_\rho = \sqrt{\frac{3g}{2a}}}$$
>
> **Units:** $[\omega_\rho] = [\mathrm{T^{-1}}]$
> **Meaning:** the orbit is stable: a small disturbance makes the height oscillate about $a$ instead of drifting away, so the extreme values of $z$ stay close to $a$.

| Part of the statement | Answer |
| :--- | :--- |
| Equations of motion | $2\ddot R - R\dot\theta^2 + g = 0$, $2\dot R\dot\theta + R\ddot\theta = 0$; reaction $N = \frac{m}{\sqrt2}(g + R\dot\theta^2)$ along $\mathbf n = (-\mathbf e_R + \mathbf k)/\sqrt2$ |
| Integral equations | $R^2\dot\theta = a\sqrt{ag}$; $\dot R^2 = \frac32 ga - gR - \frac{a^3 g}{2R^2}$; $t = \int_a^R dR'/\pm\sqrt{\Phi(R')}$, $\theta = \int_0^t h\,dt'/R^2$ |
| Maximum and minimum of $z$ | $\Phi(R) = -\frac{g(2R + a)}{2R^2}(R - a)^2 \le 0$, so $R \equiv a$: $z_{\max} = z_{\min} = a$ (uniform circular motion, $\dot\theta = \sqrt{g/a}$, reaction $\sqrt2\,mg$) |

**Check against the official key:** Problems.pdf, p. 73 lists item 18 with no answer, so there is no key to compare with. Independent check: the box of the circular motion substitutes the result back into Newton's law, and the linearised meridian equation shows the orbit is stable.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Circular orbit on the cone z = R (Problem 18)", "intro": "Data a = 1 m, g = 9.81 m/s². The wire of the archetype is the generator of the cone through P, rising at 45° from the vertex O, and it turns about the vertical k0 with the azimuth θ: the frame slider is θ and its rate is the √(g/a) of the solution. The slider q is the distance OP along the generator, so R and z both equal q/√2. The default, q = a√2 and θ = 0, is the initial point (a, 0, a), and the drag velocity arrow is the initial velocity √(ag) j. The solution proves that R stays equal to a, so turning the frame slider at the default q draws the whole motion, a horizontal circle at height a; the relative velocity and Coriolis arrows are absent because the radial rate is zero. Moving q shows other radii with the same areal constant: Φ(R) is negative there, so they are never reached.", "params": {"wire": "line", "beta": 45, "hgt": 0, "Omega": 3.132092, "qdot": 0, "qmin": 0.141421356, "qmax": 2.545584412, "extent": 1.4, "g": 9.81, "a": 1.0}, "defaults": {"psi": 0, "q": 1.414213562}, "sliders": {"psi": {"label": "Azimuth θ"}, "q": {"label": "Distance OP along the generator (m)", "min": 0.141421356, "max": 2.545584412, "step": 0.0141421356}}, "readouts": [{"label": "Distance to the axis R = q/√2", "expr": "rho", "unit": "m", "digits": 4}, {"label": "Height z = R (constraint of the cone)", "expr": "z", "unit": "m", "digits": 4}, {"label": "Areal constant h = R²θ̇ = a√(ag)", "expr": "a*sqrt(a*g)", "unit": "m²/s", "digits": 4}, {"label": "Rate of the circular orbit θ̇ = √(g/a)", "expr": "sqrt(g/a)", "unit": "rad/s", "digits": 4}, {"label": "Time t = θ/√(g/a) (θ = 0 at the start)", "expr": "psi/sqrt(g/a)", "unit": "s", "digits": 4}, {"label": "Ṙ² = Φ(R) = 3ga/2 − gR − a³g/(2R²) (negative: R not reached)", "expr": "1.5*g*a - g*rho - a^3*g/(2*rho^2)", "unit": "m²/s²", "digits": 4}, {"label": "Φ(R) factored, −g(2R + a)(R − a)²/(2R²)", "expr": "-g*(2*rho + a)*(rho - a)^2/(2*rho^2)", "unit": "m²/s²", "digits": 4}, {"label": "Reaction N/(mg) = (g + Rθ̇²)/(√2 g), θ̇ = h/R²", "expr": "(g + a^3*g/rho^3)/(sqrt(2)*g)", "unit": "", "digits": 4}, {"label": "Small radial oscillation ω_ρ = √(3g/(2a))", "expr": "sqrt(3*g/(2*a))", "unit": "rad/s", "digits": 4}]}

---

