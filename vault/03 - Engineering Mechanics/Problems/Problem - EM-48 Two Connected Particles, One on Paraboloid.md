---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-48
title: "Problem 48: Two Connected Particles, One on Paraboloid"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 48: Two Connected Particles, One on Paraboloid"
heading_solution: "Problem 48: Two Connected Particles, One on Paraboloid"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 48: Two Connected Particles, One on Paraboloid

## Statement

Two heavy particles $P$ and $Q$, each of mass $m$, are connected with an inextensible, massless string of length $\ell$ as shown in the figure. Particle $P$ is constrained to stay on a paraboloid, given implicitly by equation $z = cR^2$, where $c$ is a known constant and we have introduced the usual cylindrical coordinates $\{R, \theta, z\}$. The string passes through a small hole at the origin $O$, and particle $Q$ is restricted to hang along the vertical axis. The reference frame $S_0 = \{O; \mathbf{i}_0, \mathbf{j}_0, \mathbf{k}_0\}$ is inertial. There is no friction in this problem. Assume that the string is long enough so that $Q$ never reaches $O$ and that it is always tense.

![[attachments/EM/T3-P48-figure.png]]
*Figure: Paraboloid with P on its surface, string through the hole at O and Q hanging along the vertical axis k0 Source: Problems.pdf, p. 33.*

* **(a)** How many effective degrees of freedom does the system have? justify your answer.
* **(b)** Give the expressions for the position, velocity, and acceleration of $P$ and $Q$ with respect to $S_0$ as a function of $R, \theta$ and their derivatives. If you use any vector basis other than $\{\mathbf{i}_0, \mathbf{j}_0, \mathbf{k}_0\}$ to write your solution, define it first.
* **(c)** Find a normal vector and two linearly independent tangent vectors to the paraboloid as a function of $R, \theta$. They do not need to be unitary.
* **(d)** Identify and write down the general expression of all the forces acting on $P$ and $Q$, introducing new unknowns as needed.
* **(e)** Find the condition that the solution $R(t)$ must satisfy so that the string is indeed always in tension.
* **(f)** Using $S_0$ for your analysis, write down two second-order differential equations for $R$ and $\theta$, that do not depend on any other unknowns.
* **(g)** Find two scalar conservation laws (i.e., first integrals).
* **(h)** Assuming that initially $R = 1/c, \theta = 0, \dot{R} = 0, \dot{\theta} = d$, where $d \neq 0$ is a given value, write down an equation in the form $f(R) = 0$ whose roots determine the minimum and maximum values of $R$ in the subsequent motion. You do not need to solve this equation.

---


## Solution

### Reference Frames, Bases and Coordinates

Two heavy particles $P$ and $Q$ of mass $m$ are joined by an inextensible massless string of length $\ell$ that passes through a small hole at the vertex $O$ of a paraboloid; $P$ moves without friction on the paraboloid of height $cR^2$ at the radius $R$ and $Q$ hangs on the vertical axis below $O$ (Problems.pdf, p. 33). The statement asks for the degrees of freedom, the kinematics, a normal and two tangent vectors of the paraboloid, the forces, the condition for a tense string, the equations of motion for $R$ and $\theta$, two first integrals and the equation of the extreme radii. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the vertex of the paraboloid and the hole (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $\mathbf k_0$ vertical **upward**, along the axis of the paraboloid |
| Cylindrical basis | $\mathcal B_1 = \{\mathbf e_R, \mathbf e_\theta, \mathbf k_0\}$, $\mathcal B_0$ turned by $\theta$ about $\mathbf k_0$; $\mathbf e_R$ horizontal, towards the meridian plane of $P$ (Notes.pdf, Eq. 2.24) |
| Coordinates | $R$, distance from $P$ to the axis, and $\theta$, azimuth of $P$ from $\mathbf i_0$ (statement) |
| Hypotheses | $c \gt 0$ (the paraboloid opens upwards, figure); the string is straight from $O$ to $P$ (the bowl is convex, so the chord $OP$ does not touch the surface), always tense, and $Q$ never reaches $O$ (statement); no friction anywhere |
| Constraints | $P$ on the paraboloid, $z_P = cR^2$ (1 equation, holonomic, stationary, smooth, bilateral: $P$ is constrained to stay on it); $Q$ on the axis, $x_Q = y_Q = 0$ (2 equations, holonomic, stationary, smooth, bilateral); string, $|OP| + |OQ| = \ell$ (1 equation joining the particles, holonomic, stationary, **unilateral**) ([Lecture 3, Slide 17]; [Lecture 3, Slide 21]) |
| Degrees of freedom (a) | 6 coordinates of two particles minus 4 constraint equations: 2 effective degrees of freedom, $R(t)$ and $\theta(t)$ ([Lecture 3, Slide 4]) |
| Data | $m$ [kg], $\ell$ [m], $c$ [m$^{-1}$], $g$ [m s$^{-2}$]; for part (h), $R(0) = 1/c$, $\theta(0) = 0$, $\dot R(0) = 0$, $\dot\theta(0) = d$ [s$^{-1}$], $d \ne 0$ |
| Applied forces | weights $-mg\,\mathbf k_0$ on each particle |
| Constraint forces | on $P$: tension towards $O$ and normal reaction of the paraboloid; on $Q$: tension along $\mathbf k_0$ and the reaction of the guide, normal to the axis; the same tension $T$ at both ends (massless string, small smooth hole, [Lecture 3, Slide 17]) |

![[attachments/EM-SOL/p48-meridian.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p48-rotation-k.svg]]

> [!derivation] Cylindrical basis: rotation about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24
>
> View from above along $\mathbf k_0$, which points out of the paper (⊙) with $\mathbf i_0$ to the right and $\mathbf j_0$ up; positive angles are counterclockwise. $\mathbf e_R$ is $\mathbf i_0$ turned by $\theta$: hypotenuse 1, adjacent leg $\cos\theta$ along $\mathbf i_0$, opposite leg $\sin\theta$ along $\mathbf j_0$. $\mathbf e_\theta$ is $\mathbf j_0$ turned by $\theta$: adjacent leg $\cos\theta$ along $\mathbf j_0$, opposite leg $\sin\theta$ along minus $\mathbf i_0$ (the upward vector turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf e_R &= \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0 \quad &\text{(right triangle of $\mathbf e_R$)} \\
> \mathbf e_\theta &= -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0 \quad &\text{(right triangle of $\mathbf e_\theta$: opposite leg on $-\mathbf i_0$)} \\
> \mathbf e_R\times\mathbf e_\theta &= \left(\cos^2\theta + \sin^2\theta\right)\mathbf k_0 = \mathbf k_0 \quad &\text{(right-handed)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{12} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(row 1 times row 2; row 3 is the unit row of $\mathbf k_0$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** $\mathbf e_R$ and $\mathbf k_0$ span the meridian plane of $P$, where the string, the weight and the normal reaction all lie.

> [!derivation] Position vectors and the length of string on each side
> **Law:** position vectors with the constraints substituted; Pythagoras in the meridian triangle; inextensible string
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.28; [Lecture 3, Slide 17]
>
> In the meridian plane the segment $OP$ is the hypotenuse of the right triangle with the horizontal leg $R$ (along $\mathbf e_R$) and the vertical leg $cR^2$ (along $\mathbf k_0$).
>
> $$\begin{aligned}
> \mathbf r_0^P &= R\,\mathbf e_R + cR^2\,\mathbf k_0 \quad &\text{(cylindrical position with $z = cR^2$)} \\
> \rho &= |OP| = \sqrt{R^2 + c^2R^4} = R\sqrt{1 + c^2R^2} \quad &\text{(hypotenuse of the meridian triangle; $R \ge 0$)} \\
> |OQ| &= \ell - \rho \quad &\text{(inextensible string)} \\
> \mathbf r_0^Q &= -\left(\ell - \rho\right)\mathbf k_0 \quad &\text{(on the axis, below $O$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = R\,\mathbf e_R + cR^2\,\mathbf k_0, \qquad \mathbf r_0^Q = -\left(\ell - R\sqrt{1 + c^2R^2}\right)\mathbf k_0}$$
>
> **Units:** $[cR^2] = [\mathrm{L^{-1}}][\mathrm{L^2}] = [\mathrm{L}]$; $cR$ is dimensionless
> **Meaning:** when $P$ climbs the bowl (larger $R$), the string on its side lengthens and $Q$ rises by the same amount.

> [!derivation] Derivatives of the length of string on the side of P
> **Law:** chain rule; quotient rule
> **Source:** Notes.pdf, Eq. 2.3
>
> Write $w$ for the square root of $1 + c^2R^2$, so that $\rho = Rw$ and $\rho'$, $\rho''$ denote derivatives with respect to $R$.
>
> $$\begin{aligned}
> w' &= \frac{1}{2w}\cdot 2c^2R = \frac{c^2R}{w} \quad &\text{(chain rule on the square root)} \\
> \rho' &= w + Rw' = w + \frac{c^2R^2}{w} = \frac{1 + 2c^2R^2}{w} \quad &\text{(product rule; common denominator $w$)} \\
> \rho'' &= \frac{4c^2R\,w - \left(1 + 2c^2R^2\right)w'}{w^2} = \frac{4c^2R\,w^2 - \left(1 + 2c^2R^2\right)c^2R}{w^3} \quad &\text{(quotient rule; $w'$ substituted, times $w/w$)} \\
> &= \frac{c^2R\left[4 + 4c^2R^2 - 1 - 2c^2R^2\right]}{w^3} = \frac{c^2R\left(3 + 2c^2R^2\right)}{w^3} \quad &\text{($w^2 = 1 + c^2R^2$)} \\
> \dot\rho &= \rho'\dot R \quad &\text{(chain rule)} \\
> \ddot\rho &= \rho''\dot R\cdot\dot R + \rho'\ddot R \quad &\text{(product rule; chain rule on $\rho'(R)$)}
> \end{aligned}$$
>
> $$\boxed{\rho' = \frac{1 + 2c^2R^2}{\sqrt{1 + c^2R^2}}, \qquad \rho'' = \frac{c^2R\left(3 + 2c^2R^2\right)}{\left(1 + c^2R^2\right)^{3/2}}}$$
>
> **Units:** $\rho'$ dimensionless; $[\rho''] = [c^2R] = [\mathrm{L^{-1}}]$
> **Meaning:** $\rho'$ is at least 1: the string on the side of $P$ grows at least as fast as the radius.

### Kinematics

> [!derivation] (b) Position, velocity and acceleration of both particles
> **Law:** time derivatives in $S_0$; derivatives of the cylindrical unit vectors; product rule
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26; Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4
>
> $$\begin{aligned}
> \dot{\mathbf e}_R &= \dot\theta\,\mathbf k_0\times\mathbf e_R = \dot\theta\,\mathbf e_\theta \quad &\text{($\mathcal B_1$ turns about $\mathbf k_0$ with $\theta$; $\mathbf k_0\times\mathbf e_R = \mathbf e_\theta$)} \\
> \dot{\mathbf e}_\theta &= \dot\theta\,\mathbf k_0\times\mathbf e_\theta = -\dot\theta\,\mathbf e_R \quad &\text{($\mathbf k_0\times\mathbf e_\theta = -\mathbf e_R$)} \\
> \mathbf v_0^P &= \dot R\,\mathbf e_R + R\dot\theta\,\mathbf e_\theta + 2cR\dot R\,\mathbf k_0 \quad &\text{(product rule; chain rule on $cR^2$)} \\
> \mathbf a_0^P &= \ddot R\,\mathbf e_R + \dot R\dot\theta\,\mathbf e_\theta + \left(\dot R\dot\theta + R\ddot\theta\right)\mathbf e_\theta - R\dot\theta^2\,\mathbf e_R + 2c\left(\dot R^2 + R\ddot R\right)\mathbf k_0 \quad &\text{(product rule on each term)} \\
> &= \left(\ddot R - R\dot\theta^2\right)\mathbf e_R + \left(R\ddot\theta + 2\dot R\dot\theta\right)\mathbf e_\theta + 2c\left(\dot R^2 + R\ddot R\right)\mathbf k_0 \quad &\text{(grouped)} \\
> \mathbf v_0^Q &= \dot\rho\,\mathbf k_0 = \rho'\dot R\,\mathbf k_0 \quad &\text{($\ell$ constant; chain rule on $\rho$)} \\
> \mathbf a_0^Q &= \ddot\rho\,\mathbf k_0 = \left(\rho'\ddot R + \rho''\dot R^2\right)\mathbf k_0 \quad &\text{(product and chain rules)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \mathbf r_0^P = R\,\mathbf e_R + cR^2\,\mathbf k_0, \quad \mathbf v_0^P = \dot R\,\mathbf e_R + R\dot\theta\,\mathbf e_\theta + 2cR\dot R\,\mathbf k_0 \cr \mathbf a_0^P = \left(\ddot R - R\dot\theta^2\right)\mathbf e_R + \left(R\ddot\theta + 2\dot R\dot\theta\right)\mathbf e_\theta + 2c\left(\dot R^2 + R\ddot R\right)\mathbf k_0 \cr \mathbf r_0^Q = -\left(\ell - \rho\right)\mathbf k_0, \quad \mathbf v_0^Q = \rho'\dot R\,\mathbf k_0, \quad \mathbf a_0^Q = \left(\rho'\ddot R + \rho''\dot R^2\right)\mathbf k_0 \end{array}}$$
>
> **Units:** $[\dot R] = [R\dot\theta] = [cR\dot R] = [\mathrm{L\,T^{-1}}]$; every acceleration term $[\mathrm{L\,T^{-2}}]$, e.g. $[\rho''\dot R^2] = [\mathrm{L^{-1}}][\mathrm{L^2\,T^{-2}}]$
> **Meaning:** these are the derivatives of the cylindrical position with $z = cR^2$; $Q$ moves only along the axis, at the rate at which the string on the side of $P$ changes.

> [!derivation] (c) Tangent and normal vectors of the paraboloid
> **Law:** tangent vectors as partial derivatives of the parametric form; normal as their cross product
> **Source:** [Lecture 3, Slide 9]; Notes.pdf, Sec. 6.3
>
> $$\begin{aligned}
> \mathbf t_R &= \frac{\partial\mathbf r_0^P}{\partial R} = \mathbf e_R + 2cR\,\mathbf k_0 \quad &\text{(derivative at constant $\theta$)} \\
> \mathbf t_\theta &= \frac{\partial\mathbf r_0^P}{\partial\theta} = R\,\frac{\partial\mathbf e_R}{\partial\theta} = R\,\mathbf e_\theta \quad &\text{(derivative at constant $R$)} \\
> \mathbf t_R\times\mathbf t_\theta &= R\,\mathbf e_R\times\mathbf e_\theta + 2cR^2\,\mathbf k_0\times\mathbf e_\theta = R\,\mathbf k_0 - 2cR^2\,\mathbf e_R \quad &\text{($\mathbf k_0\times\mathbf e_\theta = -\mathbf e_R$)} \\
> \hat{\mathbf n} &= \frac{-2cR\,\mathbf e_R + \mathbf k_0}{\sqrt{1 + 4c^2R^2}} \quad &\text{(normalised; it points into the bowl)}
> \end{aligned}$$
>
> $$\boxed{\mathbf t_R = \mathbf e_R + 2cR\,\mathbf k_0, \qquad \mathbf t_\theta = R\,\mathbf e_\theta, \qquad \mathbf n = R\left(-2cR\,\mathbf e_R + \mathbf k_0\right)}$$
>
> **Units:** $\mathbf t_R$ dimensionless; $[\mathbf t_\theta] = [\mathbf n] = [\mathrm{L}]$
> **Meaning:** the meridian tangent rises with the slope $2cR$ (right triangle of legs 1 and $2cR$ in the meridian figure); the normal is perpendicular to both tangents, and only along it can the smooth paraboloid push.

### Forces and Equations of Motion

The free-body diagrams show on $P$ its weight, the tension towards the hole and the normal reaction; on $Q$ its weight, the tension upwards and the reaction of the guide. $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p48-fbd.svg]]

> [!derivation] (d) Forces on both particles
> **Law:** weight; tension of a massless string through a smooth hole; reactions in the normal subspaces
> **Source:** Notes.pdf, Sec. 6.4; Notes.pdf, Sec. 7.5; [Lecture 3, Slide 13]; [Lecture 3, Slide 17]
>
> In the meridian triangle of $OP$ the cosine of the angle of the string with the horizontal is $R/\rho$ (adjacent leg over hypotenuse) and its sine is $cR^2/\rho$ (opposite leg over hypotenuse).
>
> $$\begin{aligned}
> -\frac{\mathbf r_0^P}{\rho} &= -\frac{R}{\rho}\,\mathbf e_R - \frac{cR^2}{\rho}\,\mathbf k_0 \quad &\text{(unit vector from $P$ towards $O$)} \\
> \mathbf F^P &= -mg\,\mathbf k_0 - \frac{T}{\rho}\left(R\,\mathbf e_R + cR^2\,\mathbf k_0\right) + N\,\hat{\mathbf n} \quad &\text{(weight, tension $T \ge 0$, normal reaction $N$)} \\
> \mathbf F^Q &= -mg\,\mathbf k_0 + T\,\mathbf k_0 + R_x\,\mathbf i_0 + R_y\,\mathbf j_0 \quad &\text{(weight, tension towards $O$, guide reaction normal to the axis)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F^P = -mg\,\mathbf k_0 - \frac{T}{\sqrt{1 + c^2R^2}}\left(\mathbf e_R + cR\,\mathbf k_0\right) + N\,\frac{-2cR\,\mathbf e_R + \mathbf k_0}{\sqrt{1 + 4c^2R^2}}, \qquad \mathbf F^Q = \left(T - mg\right)\mathbf k_0 + R_x\,\mathbf i_0 + R_y\,\mathbf j_0}$$
>
> **Units:** every force $[\mathrm{M\,L\,T^{-2}}]$; the fractions are dimensionless
> **Meaning:** four new unknowns, $T$, $N$, $R_x$, $R_y$; none of the forces on $P$ has a component along $\mathbf e_\theta$.

> [!derivation] Newton's second law for each particle
> **Law:** Newton's second law in an inertial frame; projections on the tangent vectors (free of $N$) and on the axis
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 7.6; [Lecture 3, Slide 14]
>
> $$\begin{aligned}
> \mathbf a_0^P\cdot\mathbf t_R &= \ddot R - R\dot\theta^2 + 4c^2R\left(\dot R^2 + R\ddot R\right) \quad &\text{(components on $\mathbf e_R$ and $\mathbf k_0$ times 1 and $2cR$)} \\
> -\frac{\mathbf r_0^P}{\rho}\cdot\mathbf t_R &= -\frac{R + 2c^2R^3}{R\sqrt{1 + c^2R^2}} = -\rho' \quad &\text{(tension direction on the meridian tangent)} \\
> P,\ \mathbf t_R:\ m\left[\left(1 + 4c^2R^2\right)\ddot R + 4c^2R\dot R^2 - R\dot\theta^2\right] &= -2mgcR - T\rho' \quad &\text{($-mg\,\mathbf k_0\cdot\mathbf t_R = -2mgcR$; $\hat{\mathbf n}\cdot\mathbf t_R = 0$)} \\
> P,\ \mathbf e_\theta:\ m\left(R\ddot\theta + 2\dot R\dot\theta\right) &= 0 \quad &\text{(no force along $\mathbf e_\theta$)} \\
> Q,\ \mathbf k_0:\ m\left(\rho'\ddot R + \rho''\dot R^2\right) &= T - mg \quad &\text{(along the axis)} \\
> Q,\ \mathbf i_0,\ \mathbf j_0:\ 0 &= R_x, \quad 0 = R_y \quad &\text{($\mathbf a_0^Q$ has no horizontal part)}
> \end{aligned}$$
>
> $$\boxed{T = m\left(g + \rho'\ddot R + \rho''\dot R^2\right), \qquad R_x = R_y = 0}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** five of the six scalar equations; the sixth, along $\hat{\mathbf n}$, gives $N$ afterwards. The equation of $Q$ gives the tension in terms of the motion of $R$.

> [!derivation] (f) Equations of motion for R and theta, free of other unknowns
> **Law:** elimination of the tension between the equations of P and Q
> **Source:** Notes.pdf, Sec. 7.6; Notes.pdf, Sec. 7.7
>
> $$\begin{aligned}
> m\left[\left(1 + 4c^2R^2\right)\ddot R + 4c^2R\dot R^2 - R\dot\theta^2\right] &= -2mgcR - m\rho'\left(g + \rho'\ddot R + \rho''\dot R^2\right) \quad &\text{(tension of $Q$ substituted)} \\
> \left(1 + 4c^2R^2 + \rho'^2\right)\ddot R + \left(4c^2R + \rho'\rho''\right)\dot R^2 - R\dot\theta^2 + 2gcR + g\rho' &= 0 \quad &\text{(divided by $m$; all terms on the left)} \\
> \rho'^2 &= \frac{\left(1 + 2c^2R^2\right)^2}{1 + c^2R^2} \quad &\text{(square of $\rho'$)} \\
> \rho'\rho'' &= \frac{1 + 2c^2R^2}{\left(1 + c^2R^2\right)^{1/2}}\cdot\frac{c^2R\left(3 + 2c^2R^2\right)}{\left(1 + c^2R^2\right)^{3/2}} = \frac{c^2R\left(1 + 2c^2R^2\right)\left(3 + 2c^2R^2\right)}{\left(1 + c^2R^2\right)^2} \quad &\text{(product of the two derivatives)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \left(1 + 4c^2R^2 + \rho'^2\right)\ddot R + \left(4c^2R + \rho'\rho''\right)\dot R^2 - R\dot\theta^2 + 2gcR + g\rho' = 0 \cr R\ddot\theta + 2\dot R\dot\theta = 0 \end{array}}$$
>
> **Units:** $[\ddot R] = [R\dot\theta^2] = [gcR] = [g\rho'] = [\mathrm{L\,T^{-2}}]$; $[c^2R\dot R^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** two second-order equations in $R$ and $\theta$ only; the coefficient of the radial acceleration is the effective inertia of the pair: $1 + 4c^2R^2$ from $P$ moving along the meridian and $\rho'^2$ from $Q$ moving along the axis.

> [!derivation] Normal reaction of the paraboloid
> **Law:** projection of Newton's second law for P on the unit normal
> **Source:** Notes.pdf, Eq. 4.4; [Lecture 3, Slide 14]
>
> $$\begin{aligned}
> \mathbf a_0^P\cdot\hat{\mathbf n} &= \frac{-2cR\left(\ddot R - R\dot\theta^2\right) + 2c\left(\dot R^2 + R\ddot R\right)}{\sqrt{1 + 4c^2R^2}} = \frac{2c\left(\dot R^2 + R^2\dot\theta^2\right)}{\sqrt{1 + 4c^2R^2}} \quad &\text{(the terms in $\ddot R$ cancel)} \\
> \mathbf F^P\cdot\hat{\mathbf n} &= \frac{-mg}{\sqrt{1 + 4c^2R^2}} - \frac{T}{\rho}\,\frac{-2cR^2 + cR^2}{\sqrt{1 + 4c^2R^2}} + N \quad &\text{(weight, tension, reaction)}
> \end{aligned}$$
>
> $$\boxed{N = \frac{2mc\left(\dot R^2 + R^2\dot\theta^2\right) + mg - \dfrac{TcR}{\sqrt{1 + c^2R^2}}}{\sqrt{1 + 4c^2R^2}}}$$
>
> **Units:** $[mc\dot R^2] = [\mathrm{M\,L^{-1}\,L^2\,T^{-2}}] = [mg] = [T] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the bowl carries the weight and supplies the normal part of the acceleration; the string, which pulls $P$ partly away from the surface, reduces the reaction.

### Answers and Checks

#### (e) Tense string

> [!derivation] Condition for the string to stay tense
> **Law:** a string can only pull: positive tension (unilateral constraint)
> **Source:** Notes.pdf, Sec. 6.4; [Lecture 3, Slide 21]
>
> $$\begin{aligned}
> T &= m\left(g + \rho'\ddot R + \rho''\dot R^2\right) \gt 0 \quad &\text{(equation of $Q$)} \\
> \ddot z_Q &= \frac{d^2\rho}{dt^2} = \rho'\ddot R + \rho''\dot R^2 \gt -g \quad &\text{(the bracket is the vertical acceleration of $Q$)}
> \end{aligned}$$
>
> $$\boxed{\frac{1 + 2c^2R^2}{\sqrt{1 + c^2R^2}}\,\ddot R + \frac{c^2R\left(3 + 2c^2R^2\right)}{\left(1 + c^2R^2\right)^{3/2}}\,\dot R^2 \gt -g \quad \text{for all } t}$$
>
> **Units:** every term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the solution $R(t)$ must never make $Q$ accelerate downwards faster than free fall; if it did, the string would go slack and $Q$ would fall freely.

#### (g) Two first integrals

> [!derivation] Areal integral and energy integral derived from the equations of motion
> **Law:** exact derivatives (product and chain rules); Barrow's rule
> **Source:** Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; [Lecture 3, Slide 17]
>
> $$\begin{aligned}
> \frac{d}{dt}\left(R^2\dot\theta\right) &= 2R\dot R\dot\theta + R^2\ddot\theta = R\left(R\ddot\theta + 2\dot R\dot\theta\right) = 0 \quad &\text{(product and chain rules; equation of $\theta$)} \\
> \left[R^2\dot\theta\right]_0^t &= 0 \Rightarrow R^2\dot\theta = h \quad &\text{(Barrow's rule; $h$ constant)} \\
> \frac{d}{dt}\left[\tfrac12\left(1 + 4c^2R^2 + \rho'^2\right)\dot R^2\right] &= \left(1 + 4c^2R^2 + \rho'^2\right)\dot R\ddot R + \left(4c^2R + \rho'\rho''\right)\dot R^3 \quad &\text{(product rule; chain rule on the coefficient)} \\
> -R\dot\theta^2\,\dot R &= -\frac{h^2}{R^3}\,\dot R = \frac{d}{dt}\left(\frac{h^2}{2R^2}\right) \quad &\text{($\dot\theta = h/R^2$; chain rule)} \\
> \left(2gcR + g\rho'\right)\dot R &= \frac{d}{dt}\left[g\left(cR^2 + \rho\right)\right] \quad &\text{(chain rule)} \\
> \left[\tfrac12\left(1 + 4c^2R^2 + \rho'^2\right)\dot R^2 + \frac{h^2}{2R^2} + g\left(cR^2 + \rho\right)\right]_0^t &= 0 \quad &\text{(equation of $R$ times $\dot R$: a sum of exact derivatives; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{R^2\dot\theta = h, \qquad E = \tfrac12 m\left[\left(1 + 4c^2R^2 + \rho'^2\right)\dot R^2 + R^2\dot\theta^2\right] + mg\left(cR^2 + R\sqrt{1 + c^2R^2}\right) - mg\ell = \text{const}}$$
>
> **Units:** $[h] = [\mathrm{L^2\,T^{-1}}]$; every term of $E$ $[\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the first is the angular momentum of $P$ about the axis divided by $m$, constant because no force on $P$ has a moment about the axis; the second is the mechanical energy of the pair (kinetic energy of $P$ and $Q$ plus the potential $mg\,z_P + mg\,z_Q$, with $z_Q = \rho - \ell$): the smooth stationary constraints do no work and the string only transfers energy between the particles.

#### (h) Extreme values of R

> [!derivation] Equation of the turning radii
> **Law:** at an extreme of R its rate vanishes; the two first integrals with the initial data
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28; Problems.pdf, p. 33
>
> $$\begin{aligned}
> h &= R(0)^2\,\dot\theta(0) = \frac{d}{c^2} \quad &\text{($R(0) = 1/c$, $\dot\theta(0) = d$)} \\
> \rho(0) &= \frac{1}{c}\sqrt{1 + 1} = \frac{\sqrt2}{c} \quad &\text{(string on the side of $P$ at $t = 0$)} \\
> \frac{E}{m} + g\ell &= 0 + \frac{h^2c^2}{2} + g\left(\frac{1}{c} + \frac{\sqrt2}{c}\right) = \frac{d^2}{2c^2} + \frac{\left(1 + \sqrt2\right)g}{c} \quad &\text{($\dot R(0) = 0$; $R^2\dot\theta^2 = h^2/R^2$)} \\
> \frac{h^2}{2R^2} + g\left(cR^2 + R\sqrt{1 + c^2R^2}\right) &= \frac{d^2}{2c^2} + \frac{\left(1 + \sqrt2\right)g}{c} \quad &\text{(energy integral at a radius where $\dot R = 0$)}
> \end{aligned}$$
>
> $$\boxed{f(R) = \frac{d^2}{2c^4R^2} + g\left(cR^2 + R\sqrt{1 + c^2R^2}\right) - \frac{d^2}{2c^2} - \frac{\left(1 + \sqrt2\right)g}{c} = 0}$$
>
> **Units:** $[d^2/(c^4R^2)] = [\mathrm{T^{-2}}][\mathrm{L^4}][\mathrm{L^{-2}}] = [\mathrm{L^2\,T^{-2}}]$; $[gcR^2] = [g/c] = [\mathrm{L^2\,T^{-2}}]$
> **Meaning:** the energy integral gives one half of the effective inertia times the square of the radial rate equal to minus $f(R)$, so the motion is confined to the radii where $f$ is negative or zero; $R = 1/c$ is always a root (the start), and the next box proves that there is at most one other root, which is then the other turning radius.

> [!derivation] At most two turning radii
> **Law:** a strictly convex function that tends to plus infinity at both ends of its interval has at most two roots
> **Source:** Notes.pdf, Eq. 4.28; Problems.pdf, p. 33
>
> The function $f$ of the previous box is differentiated twice with respect to $R$ on the interval of positive radii, with $\rho'$ and $\rho''$ from the box of the derivatives of the length of string; the initial azimuthal rate $d$ is taken as nonzero, as in the statement.
>
> $$\begin{aligned}
> f'(R) &= -\frac{d^2}{c^4R^3} + g\left(2cR + \rho'\right) \quad &\text{(derivative term by term; $\frac{d}{dR}R^{-2} = -2R^{-3}$; constants drop out)} \\
> f''(R) &= \frac{3d^2}{c^4R^4} + g\left(2c + \rho''\right) \quad &\text{(derivative again; $\frac{d}{dR}R^{-3} = -3R^{-4}$)} \\
> \rho'' &= \frac{c^2R\left(3 + 2c^2R^2\right)}{\left(1 + c^2R^2\right)^{3/2}} \gt 0 \quad &\text{(box of the derivatives, with $R \gt 0$ and $c \gt 0$)} \\
> f''(R) &\gt 0 \quad &\text{(each of the three terms is positive: $f$ is strictly convex)} \\
> \lim_{R\to 0^+} f(R) &= +\infty, \qquad \lim_{R\to\infty} f(R) = +\infty \quad &\text{(the terms $\frac{d^2}{2c^4R^2}$ and $gcR^2$ dominate)}
> \end{aligned}$$
>
> $$\boxed{f'' \gt 0 \ \text{on}\ R \gt 0 \ \text{and}\ f \to +\infty \ \text{at both ends:}\ f \ \text{has at most two roots; one is}\ R = 1/c, \ \text{the other (if}\ f'(1/c) \ne 0\text{) is the other turning radius}}$$
>
> **Units:** $[f''] = [3d^2/(c^4R^4)] = [\mathrm{T^{-2}}][\mathrm{L^4}][\mathrm{L^{-4}}] = [gc] = [\mathrm{T^{-2}}]$
> **Meaning:** a strictly convex function crosses zero at most twice; since $f$ is positive near the axis and far away, it is negative only between its two roots, the band of radii in which $P$ moves. If the derivative of $f$ vanished at the start the two roots would merge and $P$ would stay on its initial parallel (circular motion).

| Part of the statement | Answer |
| :--- | :--- |
| (a) Degrees of freedom | 2 effective ($R$, $\theta$): 6 coordinates minus 4 constraint equations (paraboloid, axis of $Q$ twice, string) |
| (b) Kinematics | $\mathbf r_0^P = R\,\mathbf e_R + cR^2\,\mathbf k_0$, $\mathbf v_0^P = \dot R\,\mathbf e_R + R\dot\theta\,\mathbf e_\theta + 2cR\dot R\,\mathbf k_0$, $\mathbf a_0^P = (\ddot R - R\dot\theta^2)\,\mathbf e_R + (R\ddot\theta + 2\dot R\dot\theta)\,\mathbf e_\theta + 2c(\dot R^2 + R\ddot R)\,\mathbf k_0$; $\mathbf r_0^Q = -(\ell - \rho)\,\mathbf k_0$, $\mathbf v_0^Q = \rho'\dot R\,\mathbf k_0$, $\mathbf a_0^Q = (\rho'\ddot R + \rho''\dot R^2)\,\mathbf k_0$, with $\rho = R\sqrt{1 + c^2R^2}$, $\mathbf e_R = \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0$, $\mathbf e_\theta = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0$ |
| (c) Tangent and normal | $\mathbf t_R = \mathbf e_R + 2cR\,\mathbf k_0$, $\mathbf t_\theta = R\,\mathbf e_\theta$, $\mathbf n = R(-2cR\,\mathbf e_R + \mathbf k_0)$ |
| (d) Forces | $P$: $-mg\,\mathbf k_0$, $-T\,\mathbf r_0^P/\rho$, $N\,\hat{\mathbf n}$; $Q$: $-mg\,\mathbf k_0$, $T\,\mathbf k_0$, $R_x\,\mathbf i_0 + R_y\,\mathbf j_0$ (zero) |
| (e) Tense string | $\rho'\ddot R + \rho''\dot R^2 \gt -g$ at all times |
| (f) Equations of motion | $(1 + 4c^2R^2 + \rho'^2)\ddot R + (4c^2R + \rho'\rho'')\dot R^2 - R\dot\theta^2 + 2gcR + g\rho' = 0$; $R\ddot\theta + 2\dot R\dot\theta = 0$ |
| (g) First integrals | $R^2\dot\theta = h$; $\frac12[(1 + 4c^2R^2 + \rho'^2)\dot R^2 + R^2\dot\theta^2] + g(cR^2 + \rho) = \text{const}$ |
| (h) Extreme radii | $f(R) = \frac{d^2}{2c^4R^2} + g(cR^2 + R\sqrt{1 + c^2R^2}) - \frac{d^2}{2c^2} - \frac{(1 + \sqrt2)g}{c} = 0$ |

**Check against the official key:** Problems.pdf, p. 76 lists item 48 with no answer, so there is no key to compare with. Independent checks: the energy integral was obtained from the equation of motion itself (box of part (g)), so the two are consistent by construction; the turning radii are checked numerically below, and the flat limit reproduces the classical problem of the table with a hole.

> [!derivation] Numerical check of the turning radii
> **Law:** roots of the equation of part (h) with unit data, located by the change of sign of f
> **Source:** Notes.pdf, Eq. 4.28
>
> Unit data: $c$ of 1 m$^{-1}$, $d$ of 1 s$^{-1}$, $g$ of 1 m s$^{-2}$ (so that every term is of order one).
>
> $$\begin{aligned}
> f(1) &= \tfrac12 + \left(1 + \sqrt2\right) - \tfrac12 - \left(1 + \sqrt2\right) = 0 \quad &\text{(the start is a root)} \\
> f(0.7) &= \frac{1}{0.98} + 0.49 + 0.7\sqrt{1.49} - 0.5 - 2.4142 = 1.0204 + 0.49 + 0.8545 - 2.9142 = -0.5493 \quad &\text{(negative: allowed radius)} \\
> f(0.4828) &\simeq 0 \quad &\text{(second root, by bisection of the change of sign)}
> \end{aligned}$$
>
> $$\boxed{c = d = g = 1:\quad 0.4828 \le R \le 1}$$
>
> **Units:** in these units $f$ is in m$^2$ s$^{-2}$
> **Meaning:** with these data the start $R = 1/c$ is the largest radius: the initial azimuthal speed is too small to hold $P$ on that parallel, so $P$ slides down the bowl to the radius 0.4828 and back, precessing round the axis.

> [!derivation] Limiting case: flat table with a hole
> **Law:** the equation of motion of R with the curvature c set to zero
> **Source:** Notes.pdf, Eq. 4.4
>
> $$\begin{aligned}
> c &\to 0:\quad \rho = R, \quad \rho' = 1, \quad \rho'' = 0 \quad &\text{(the bowl becomes the horizontal plane through $O$)} \\
> \left(1 + 0 + 1\right)\ddot R + 0 - R\dot\theta^2 + 0 + g &= 0 \quad &\text{(equation of $R$)} \\
> T &= m\left(g + \ddot R\right) \quad &\text{(tension)}
> \end{aligned}$$
>
> $$\boxed{c \to 0:\quad 2\ddot R - R\dot\theta^2 + g = 0, \qquad \text{circular motion when } R\dot\theta^2 = g}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the classical pair on a table with a hole: both particles move with the rate of $R$ (effective mass $2m$), and on a circle the weight of $Q$, carried by the string, is the centripetal force of $P$.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "P on the paraboloid z = cR², Q hanging through the vertex (Problem 48)", "intro": "Unit data of the solution's numerical check: c = 1 1/m, d = 1 rad/s, g = 1 m/s², and a sample string length ℓ = 3 m. The wire of the archetype is the meridian parabola through P, turning about the vertical k0 with the azimuth θ (frame slider) at the initial rate d. The slider q is the radius R of P; the default R = 1/c, θ = 0 is the initial state of part (h), where the drag velocity arrow is the initial velocity. The blue arrow from O down the axis ends at Q. The readouts follow the two first integrals: f(R) of part (h) is negative where P can be, and zero at the turning radii (1/c and 0.4828 m with these data); the radial rate squared is −2f divided by the effective inertia.", "params": {"wire": "parabola", "k": 1.0, "Omega": 1.0, "qdot": 0, "qmin": 0.05, "qmax": 1.4, "extent": 1.4, "c": 1.0, "d": 1.0, "g": 1.0, "ell": 3.0}, "defaults": {"psi": 0, "q": 1}, "sliders": {"psi": {"label": "Azimuth θ"}, "q": {"label": "Radius R of P (m)", "min": 0.05, "max": 1.4, "step": 0.01}}, "readouts": [{"label": "Height of P, z = cR²", "expr": "c*q^2", "unit": "m", "digits": 4}, {"label": "String on the side of P, ρ = R√(1 + c²R²)", "expr": "q*sqrt(1 + c^2*q^2)", "unit": "m", "digits": 4}, {"label": "Depth of Q below O, ℓ − ρ", "expr": "ell - q*sqrt(1 + c^2*q^2)", "unit": "m", "digits": 4}, {"label": "(g) Areal constant h = R²θ̇ = d/c²", "expr": "d/c^2", "unit": "m²/s", "digits": 4}, {"label": "Azimuthal rate θ̇ = h/R²", "expr": "d/(c^2*q^2)", "unit": "rad/s", "digits": 4}, {"label": "(h) f(R) (P moves where f is negative or zero)", "expr": "(d^2/(2*c^4*q^2) + g*(c*q^2 + q*sqrt(1 + c^2*q^2)) - d^2/(2*c^2) - (1 + sqrt(2))*g/c)", "unit": "m²/s²", "digits": 4}, {"label": "Ṙ² = −2f(R)/(1 + 4c²R² + ρ'²), ρ' = (1 + 2c²R²)/√(1 + c²R²)", "expr": "-2*(d^2/(2*c^4*q^2) + g*(c*q^2 + q*sqrt(1 + c^2*q^2)) - d^2/(2*c^2) - (1 + sqrt(2))*g/c)/(1 + 4*c^2*q^2 + ((1 + 2*c^2*q^2)/sqrt(1 + c^2*q^2))^2)", "unit": "m²/s²", "digits": 4}], "vectors": [{"label": "Q", "at": ["0", "0", "0"], "comp": ["0", "0", "-(ell - q*sqrt(1 + c^2*q^2))"], "scale": 1, "cls": "m3-b1"}]}

---

