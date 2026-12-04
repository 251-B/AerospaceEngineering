---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-19
title: "Problem 19: Heavy Particle on a Paraboloid"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 19: Heavy Particle on a Paraboloid"
heading_solution: "Problem 19: Heavy Particle on a Paraboloid"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 19: Heavy Particle on a Paraboloid

## Statement

A heavy particle of mass $m$ is moving without friction on the paraboloid which is described as:

$$ az = r^2 $$

where $a$ is a positive constant and $r$ is the distance to the $Oz$ vertical axis. If $r = a$ initially, and the particle is released with a velocity $v_0$ tangent to the local parallel, reduce the problem to integrals of the form $\int [...] dr = \int [...] dt$. Determine the maximum and minimum of $r$ along the motion.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ slides without friction on the paraboloid of revolution of the statement, whose axis is the vertical $Oz$ and whose vertex is the origin. It starts on the parallel of radius $a$ with a velocity $v_0$ tangent to that parallel. The statement asks for the reduction to integrals of the form of an integral in $r$ equal to an integral in $t$, and for the extreme values of $r$ (Problems.pdf, p. 10). The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the vertex of the paraboloid (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$, $\mathbf k$ vertical **upward** (the paraboloid opens upwards since $a \gt 0$), right-handed |
| Cylindrical basis | $\mathcal B_1 = \{\mathbf e_r, \mathbf e_\theta, \mathbf k\}$, $\mathcal B_0$ turned by the azimuth $\theta$ about $\mathbf k$ (Notes.pdf, Eq. 2.24) |
| Surface basis | $\mathcal B_2 = \{\mathbf e_m, \mathbf e_\theta, \mathbf n\}$: $\mathbf e_m$ tangent to the meridian parabola (upward), $\mathbf n$ normal to the surface towards the axis; $\mathcal B_1$ turned about $\mathbf e_\theta$ by the slope angle $\varphi$ of the meridian |
| Cylindrical coordinates | $r$ (distance to the axis, the $r$ of the statement), $\theta$ (azimuth), $z$ (height) (Notes.pdf, Eq. 2.23) |
| Constraint | $f(x, y, z) = x^2 + y^2 - a z = 0$; in cylindrical coordinates $z = r^2/a$ |
| Classification | holonomic, stationary, smooth (ideal); the particle rides on the inner (upper) face, a unilateral contact checked by the sign of the reaction ([Lecture 3, Slide 21]) |
| Degrees of freedom | 3 minus 1 surface constraint: 2, namely $r(t)$ and $\theta(t)$ ([Lecture 3, Slide 4]) |
| Data | $m$ [kg], $g$ [m s$^{-2}$], $a$ [m], $v_0$ [m s$^{-1}$] |
| Applied force | weight $-mg\,\mathbf k$ |
| Reaction | $\mathbf N = N\,\mathbf n$, one unknown component (Notes.pdf, Sec. 6.3; Notes.pdf, Sec. 6.4) |
| Initial conditions | $r(0) = a$, $\theta(0) = 0$ (azimuth origin chosen at the start), $\dot r(0) = 0$ and $a\,\dot\theta(0) = v_0$ (velocity tangent to the parallel), $z(0) = a$ |
| Hypotheses | no friction (statement); $v_0 \gt 0$ (sense of the azimuth chosen along the initial velocity) |

![[attachments/EM-SOL/p19-meridian.svg]]

### Change of Basis and Position Vector

Seen from above, along $\mathbf k$, with $\mathbf i$ to the right and $\mathbf j$ up, $\mathbf k$ (the cross product of $\mathbf i$ and $\mathbf j$) points out of the paper (⊙) and a positive rotation about $\mathbf k$ is counterclockwise.

![[attachments/EM-SOL/p19-rotation-k.svg]]

> [!derivation] Cylindrical basis: rotation about k
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24
>
> View along $\mathbf k$ (⊙). $\mathbf e_r$ is $\mathbf i$ turned counterclockwise by $\theta$: hypotenuse 1, adjacent leg $\cos\theta$ on $\mathbf i$, opposite leg $\sin\theta$ on $\mathbf j$. $\mathbf e_\theta$ is $\mathbf j$ turned by the same angle: adjacent leg $\cos\theta$ on $\mathbf j$, opposite leg $\sin\theta$ on minus $\mathbf i$, since the upward vector turned counterclockwise leans to the left (the minus sign).
>
> $$\begin{aligned}
> \mathbf e_r &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \quad \mathbf e_\theta = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(the two right triangles)} \\
> \mathbf e_r\times\mathbf e_\theta &= \left(\cos^2\theta + \sin^2\theta\right)\mathbf k = \mathbf k \quad &\text{(right-handed)} \\
> \det[{}_0R_1] &= \cos\theta\cdot\cos\theta - \left(-\sin\theta\right)\sin\theta = 1 \quad &\text{(expansion along the third row, unit entry)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\theta + \sin^2\theta = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** the columns are $\mathbf e_r$, $\mathbf e_\theta$, $\mathbf k$ in $\mathcal B_0$; $\mathbf e_r$ points from the axis to the particle.

> [!derivation] Normal and meridian tangent of the paraboloid
> **Law:** the gradient of the implicit equation is normal to the surface; the meridian tangent completes the right-handed triad
> **Source:** Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 6.9; Notes.pdf, Eq. 6.10; Notes.pdf, Sec. 6.3
>
> Meridian section through $P$ (view with $\mathbf e_r$ to the right and $\mathbf k$ up, $\mathbf e_\theta$ into the paper ⊗, since $\mathbf e_\theta$ is the cross product of $\mathbf k$ and $\mathbf e_r$). The slope of the meridian $z = r^2/a$ is $2r/a$; the slope triangle has horizontal leg $a$, vertical leg $2r$ and hypotenuse $D = \sqrt{a^2 + 4r^2}$, so the slope angle $\varphi$ has $\cos\varphi = a/D$ (adjacent over hypotenuse) and $\sin\varphi = 2r/D$ (opposite over hypotenuse). The tangent $\mathbf e_m$ is $\mathbf e_r$ turned counterclockwise by $\varphi$; with the axis $\mathbf e_\theta$ into the paper a positive rotation is clockwise, so this is Notes.pdf, Eq. 1.19 with the angle $-\varphi$. The normal $\mathbf n$ is $\mathbf k$ turned by the same angle and leans towards the axis, minus $\mathbf e_r$: the minus sign.
>
> $$\begin{aligned}
> \nabla f &= 2x\,\mathbf i + 2y\,\mathbf j - a\,\mathbf k = 2r\,\mathbf e_r - a\,\mathbf k \quad &\text{(partial derivatives; $x = r\cos\theta$, $y = r\sin\theta$)} \\
> |\nabla f| &= \sqrt{4r^2 + a^2} = D \quad &\text{(orthogonal components)} \\
> \mathbf n &= -\frac{\nabla f}{D} = -\frac{2r}{D}\,\mathbf e_r + \frac{a}{D}\,\mathbf k = -\sin\varphi\,\mathbf e_r + \cos\varphi\,\mathbf k \quad &\text{(sign chosen upwards, towards the axis)} \\
> \mathbf e_m &= \cos\varphi\,\mathbf e_r + \sin\varphi\,\mathbf k = \frac{a}{D}\,\mathbf e_r + \frac{2r}{D}\,\mathbf k \quad &\text{(slope triangle: adjacent leg on $\mathbf e_r$, opposite on $\mathbf k$)} \\
> \mathbf e_m\times\mathbf e_\theta &= \cos\varphi\,\mathbf k + \sin\varphi\left(-\mathbf e_r\right) = \mathbf n \quad &\text{($\mathbf e_r\times\mathbf e_\theta = \mathbf k$, $\mathbf k\times\mathbf e_\theta = -\mathbf e_r$: right-handed)} \\
> \det[{}_1R_2] &= \cos\varphi\cos\varphi - 0 + \left(-\sin\varphi\right)\left(-\sin\varphi\right) = 1 \quad &\text{(expansion along the first row)} \\
> \left([{}_1R_2][{}_1R_2]^T\right)_{13} &= \cos\varphi\sin\varphi - \sin\varphi\cos\varphi = 0, \quad \left([{}_1R_2][{}_1R_2]^T\right)_{11} = 1 \quad &\text{(rows 1 and 3; row 2 is the unit row of $\mathbf e_\theta$)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_2] = \begin{pmatrix} \tfrac{a}{D} & 0 & -\tfrac{2r}{D} \cr 0 & 1 & 0 \cr \tfrac{2r}{D} & 0 & \tfrac{a}{D} \end{pmatrix}, \quad D = \sqrt{a^2 + 4r^2}, \quad \det[{}_1R_2] = 1}$$
>
> **Units:** $[\nabla f] = [\mathrm{L}]$; $[D] = [\mathrm{L}]$; the entries are ratios of lengths, dimensionless
> **Meaning:** $\mathbf e_m$ and $\mathbf e_\theta$ span the tangent plane $V_T$ at $P$ and $\mathbf n$ the normal line $V_N$; the basis turns with the particle and tilts more as it climbs.

> [!derivation] Position vector of the particle
> **Law:** position vector in cylindrical coordinates with the constraint substituted
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.28
>
> $$\begin{aligned}
> \mathbf r_0^P &= r\,\mathbf e_r + z\,\mathbf k \quad &\text{(horizontal and vertical legs in the meridian plane)} \\
> &= r\,\mathbf e_r + \frac{r^2}{a}\,\mathbf k \quad &\text{(constraint substituted)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = r\,\mathbf e_r + \frac{r^2}{a}\,\mathbf k}$$
>
> **Units:** $[r^2/a] = [\mathrm{L^2}]/[\mathrm{L}] = [\mathrm{L}]$
> **Meaning:** the two coordinates $r$ and $\theta$ parametrise the paraboloid, so the constraint holds identically.

### Kinematics

> [!derivation] Velocity and acceleration of the particle
> **Law:** time derivatives in $S_0$; derivatives of the unit vectors of a basis that turns about $\mathbf k$; chain and product rules
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26; Notes.pdf, Eq. 2.29; Notes.pdf, Eq. 2.30
>
> $$\begin{aligned}
> \dot{\mathbf e}_r &= \dot\theta\,\mathbf k\times\mathbf e_r = \dot\theta\,\mathbf e_\theta, \quad \dot{\mathbf e}_\theta = \dot\theta\,\mathbf k\times\mathbf e_\theta = -\dot\theta\,\mathbf e_r \quad &\text{($\boldsymbol\omega_{10} = \dot\theta\,\mathbf k$)} \\
> \dot z &= \frac{d}{dt}\left(\frac{r^2}{a}\right) = \frac{2r}{a}\,\dot r \quad &\text{(chain rule)} \\
> \ddot z &= \frac{2}{a}\left(\dot r\,\dot r + r\,\ddot r\right) = \frac{2}{a}\left(\dot r^2 + r\ddot r\right) \quad &\text{(product rule on $r\dot r$)} \\
> \mathbf v_0^P &= \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta + \frac{2r\dot r}{a}\,\mathbf k \quad &\text{(product rule on $r\,\mathbf e_r$; $\mathbf k$ constant)} \\
> \mathbf a_0^P &= \ddot r\,\mathbf e_r + \dot r\dot\theta\,\mathbf e_\theta + \left(\dot r\dot\theta + r\ddot\theta\right)\mathbf e_\theta - r\dot\theta^2\,\mathbf e_r + \ddot z\,\mathbf k \quad &\text{(product rule on each term)} \\
> &= \left(\ddot r - r\dot\theta^2\right)\mathbf e_r + \left(2\dot r\dot\theta + r\ddot\theta\right)\mathbf e_\theta + \frac{2}{a}\left(\dot r^2 + r\ddot r\right)\mathbf k \quad &\text{(grouped)} \\
> |\mathbf v_0^P|^2 &= \dot r^2\left(1 + \frac{4r^2}{a^2}\right) + r^2\dot\theta^2 \quad &\text{(orthonormal components)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta + \frac{2r\dot r}{a}\,\mathbf k, \qquad \mathbf a_0^P = \left(\ddot r - r\dot\theta^2\right)\mathbf e_r + \left(2\dot r\dot\theta + r\ddot\theta\right)\mathbf e_\theta + \frac{2}{a}\left(\dot r^2 + r\ddot r\right)\mathbf k}$$
>
> **Units:** $[\dot r] = [r\dot\theta] = [r\dot r/a] = [\mathrm{L\,T^{-1}}]$; every acceleration term $[\mathrm{L\,T^{-2}}]$, e.g. $[\dot r^2/a] = [\mathrm{L^2\,T^{-2}}]/[\mathrm{L}]$
> **Meaning:** the velocity is tangent to the surface: its $\mathbf e_r$ and $\mathbf k$ components are in the ratio $a$ to $2r$, the direction of $\mathbf e_m$.

### Forces and Equations of Motion

The free-body diagram in the meridian plane shows the weight and the normal reaction; $S_0$ is inertial, so there are no inertia forces.

![[attachments/EM-SOL/p19-fbd.svg]]

> [!derivation] Newton's second law with the reaction, projected on the surface basis
> **Law:** Newton's second law in an inertial frame with the constraint force; tangent projections free of the reaction, normal projection for the reaction
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 6.11; [Lecture 3, Slide 14]
>
> Write the acceleration components as $A_r$, $A_\theta$, $A_z$ (those of the kinematics box).
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -mg\,\mathbf k + N\,\mathbf n \quad &\text{(all forces: weight and reaction)} \\
> \mathbf a_0^P\cdot\mathbf e_m &= \frac{a A_r + 2r A_z}{D}, \quad \mathbf a_0^P\cdot\mathbf n = \frac{-2r A_r + a A_z}{D} \quad &\text{(components of $\mathbf e_m$, $\mathbf n$ in $\mathcal B_1$)} \\
> \mathbf e_m:\ m\left[a\left(\ddot r - r\dot\theta^2\right) + \frac{4r}{a}\left(\dot r^2 + r\ddot r\right)\right] &= -2mgr \quad &\text{($-mg\,\mathbf k\cdot\mathbf e_m = -2mgr/D$; times $D$)} \\
> \mathbf e_\theta:\ m\left(2\dot r\dot\theta + r\ddot\theta\right) &= 0 \quad &\text{(no azimuthal force)} \\
> -2r\left(\ddot r - r\dot\theta^2\right) + 2\left(\dot r^2 + r\ddot r\right) &= 2r^2\dot\theta^2 + 2\dot r^2 \quad &\text{(the $r\ddot r$ terms cancel in $D\,\mathbf a_0^P\cdot\mathbf n$)} \\
> \mathbf n:\ \frac{m}{D}\left(2r^2\dot\theta^2 + 2\dot r^2\right) &= -\frac{mga}{D} + N \quad &\text{($-mg\,\mathbf k\cdot\mathbf n = -mga/D$)}
> \end{aligned}$$
>
> $$\boxed{\ddot r\left(1 + \frac{4r^2}{a^2}\right) + \frac{4r\dot r^2}{a^2} - r\dot\theta^2 + \frac{2g}{a}\,r = 0, \quad 2\dot r\dot\theta + r\ddot\theta = 0, \quad N = \frac{m\left(ga + 2\dot r^2 + 2r^2\dot\theta^2\right)}{\sqrt{a^2 + 4r^2}}}$$
>
> **Units:** first equation divided by $a$: every term $[\mathrm{L\,T^{-2}}]$; $[N] = [\mathrm{M}][\mathrm{L^2\,T^{-2}}]/[\mathrm{L}] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** two equations of motion free of the reaction for the two degrees of freedom, and the reaction afterwards; $N$ is always positive, so the surface always pushes and the particle never leaves it.

> [!derivation] Areal first integral
> **Law:** the azimuthal equation is an exact derivative; Barrow's rule
> **Source:** Notes.pdf, Sec. 7.7; Notes.pdf, Eq. 2.30
>
> $$\begin{aligned}
> \frac{d}{dt}\left(r^2\dot\theta\right) &= 2r\dot r\dot\theta + r^2\ddot\theta = r\left(2\dot r\dot\theta + r\ddot\theta\right) = 0 \quad &\text{(product and chain rules; azimuthal equation)} \\
> \left[r^2\dot\theta\right]_0^t &= r^2\dot\theta - a^2\,\frac{v_0}{a} = 0 \quad &\text{(Barrow's rule; $\dot\theta(0) = v_0/a$)}
> \end{aligned}$$
>
> $$\boxed{r^2\dot\theta = a v_0}$$
>
> **Units:** $[\mathrm{L^2\,T^{-1}}]$ on both sides
> **Meaning:** no force has a moment about the axis $Oz$, so the azimuthal rate grows as the particle approaches the axis.

> [!derivation] Energy integral derived from the meridian equation
> **Law:** the equation of motion multiplied by the rate of the coordinate is an exact derivative (chain rule); Barrow's rule
> **Source:** Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; Notes.pdf, Eq. 6.12
>
> $$\begin{aligned}
> \frac{d}{dt}\left[\dot r^2\left(1 + \frac{4r^2}{a^2}\right)\right] &= 2\dot r\ddot r\left(1 + \frac{4r^2}{a^2}\right) + \frac{8r\dot r^3}{a^2} \quad &\text{(product rule; chain rule on $r^2$)} \\
> \frac{d}{dt}\left(\frac{a^2 v_0^2}{r^2}\right) &= -\frac{2a^2v_0^2}{r^3}\,\dot r = -2r\dot\theta^2\,\dot r \quad &\text{(chain rule; $\dot\theta = a v_0/r^2$)} \\
> \frac{d}{dt}\left(\frac{2g}{a}\,r^2\right) &= \frac{4g}{a}\,r\dot r \quad &\text{(chain rule)} \\
> 2\dot r\times\left[\text{meridian equation}\right] &= \frac{d}{dt}\left[\dot r^2\left(1 + \frac{4r^2}{a^2}\right) + \frac{a^2v_0^2}{r^2} + \frac{2g}{a}\,r^2\right] = 0 \quad &\text{(sum of the three derivatives)} \\
> \left[\dot r^2\left(1 + \frac{4r^2}{a^2}\right) + r^2\dot\theta^2 + \frac{2g}{a}\,r^2\right]_0^t &= 0 \quad &\text{(Barrow's rule; $a^2v_0^2/r^2 = r^2\dot\theta^2$)} \\
> \dot r^2\left(1 + \frac{4r^2}{a^2}\right) + r^2\dot\theta^2 + \frac{2g}{a}\,r^2 &= 0 + v_0^2 + 2ga \quad &\text{(initial data)}
> \end{aligned}$$
>
> $$\boxed{\dot r^2\left(1 + \frac{4r^2}{a^2}\right) + r^2\left(\dot\theta^2 + \frac{2g}{a}\right) = v_0^2 + 2ga}$$
>
> **Units:** every term $[\mathrm{L^2\,T^{-2}}]$: $[g r^2/a] = [\mathrm{L\,T^{-2}}][\mathrm{L}]$
> **Meaning:** it is twice the mechanical energy per unit mass, $|\mathbf v_0^P|^2 + 2gz$: the reaction of the stationary smooth surface does no work and the weight derives from the potential $mgz$.

### Answers and Checks

#### Reduction to quadratures

> [!derivation] Integral in r equal to an integral in t
> **Law:** elimination of the azimuthal rate with the areal integral; factorisation; separation of variables and Barrow's rule
> **Source:** Notes.pdf, Eq. 4.44; Problems.pdf, p. 10
>
> Call $r_\ast$ the length with $r_\ast^2 = a v_0^2/(2g)$.
>
> $$\begin{aligned}
> \dot r^2\left(1 + \frac{4r^2}{a^2}\right) &= v_0^2 + 2ga - \frac{a^2v_0^2}{r^2} - \frac{2g}{a}\,r^2 \quad &\text{(areal integral substituted)} \\
> &= -\frac{2g}{a r^2}\left[r^4 - \left(a^2 + \frac{a v_0^2}{2g}\right)r^2 + \frac{a^3v_0^2}{2g}\right] \quad &\text{(common factor $-2g/(a r^2)$)} \\
> &= \frac{2g}{a r^2}\left(a^2 - r^2\right)\left(r^2 - r_\ast^2\right) \quad &\text{(quadratic in $r^2$: roots $a^2$ and $r_\ast^2$, sum and product checked)} \\
> \dot r^2 &= \frac{2ga\left(a^2 - r^2\right)\left(r^2 - r_\ast^2\right)}{r^2\left(a^2 + 4r^2\right)} \quad &\text{(division by $1 + 4r^2/a^2$)} \\
> \int_a^{r}\frac{r'\sqrt{a^2 + 4r'^2}}{\sqrt{2ga\left(a^2 - r'^2\right)\left(r'^2 - r_\ast^2\right)}}\,dr' &= \pm\int_0^t dt' = \pm t \quad &\text{(separation of variables; Barrow's rule from $r(0) = a$)} \\
> \theta(t) &= \int_0^t \frac{a v_0}{r(t')^2}\,dt' \quad &\text{(areal integral; Barrow's rule, $\theta(0) = 0$)}
> \end{aligned}$$
>
> $$\boxed{\int_a^{r}\frac{r'\sqrt{a^2 + 4r'^2}\,dr'}{\sqrt{2ga\left(a^2 - r'^2\right)\left(r'^2 - r_\ast^2\right)}} = \pm t, \qquad \theta = \int_0^t\frac{a v_0\,dt'}{r^2}, \qquad r_\ast = v_0\sqrt{\frac{a}{2g}}}$$
>
> **Units:** $[r\sqrt{a^2 + 4r^2}\,dr] = [\mathrm{L^3}]$; $[\sqrt{ga\,\mathrm{L^4}}] = [\mathrm{L^3\,T^{-1}}]$; the ratio is $[\mathrm{T}]$; $[r_\ast] = [\mathrm{L\,T^{-1}}][\mathrm{T}] = [\mathrm{L}]$
> **Meaning:** the radicand is positive only between $a$ and $r_\ast$: the radius oscillates between these two values, which are the turning points.

#### Maximum and minimum of r

> [!derivation] Turning points in the three cases
> **Law:** the motion is confined where the squared rate is not negative
> **Source:** Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> \left(a^2 - r^2\right)\left(r^2 - r_\ast^2\right) &\ge 0 \iff \min(a, r_\ast) \le r \le \max(a, r_\ast) \quad &\text{(both factors must have the same sign)} \\
> r_\ast \lt a &\iff v_0^2 \lt 2ga \quad &\text{($r_\ast^2 = a v_0^2/(2g)$ compared with $a^2$)}
> \end{aligned}$$
>
> $$\boxed{v_0 \lt \sqrt{2ga}:\ r_{\max} = a,\ r_{\min} = v_0\sqrt{\tfrac{a}{2g}}; \quad v_0 = \sqrt{2ga}:\ r \equiv a; \quad v_0 \gt \sqrt{2ga}:\ r_{\min} = a,\ r_{\max} = v_0\sqrt{\tfrac{a}{2g}}}$$
>
> **Units:** $[\sqrt{ga}] = [\mathrm{L\,T^{-1}}]$, a speed, as $v_0$
> **Meaning:** slower than the circular speed the particle slides down from the start parallel and comes back; faster, it climbs; at exactly $\sqrt{2ga}$ it stays on the parallel of radius $a$.

> [!derivation] Check: the circular orbit and its reaction
> **Law:** Newton's second law on the parallel of radius a
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 6.4
>
> $$\begin{aligned}
> -a\dot\theta^2 + \frac{2g}{a}\,a &= 0 \Rightarrow a^2\dot\theta^2 = 2ga \quad &\text{(meridian equation with $r = a$, $\dot r = \ddot r = 0$)} \\
> N &= \frac{m\left(ga + 0 + 2\cdot 2ga\right)}{\sqrt{a^2 + 4a^2}} = \frac{5mga}{\sqrt5\,a} = \sqrt5\,mg \quad &\text{(reaction formula with $a^2\dot\theta^2 = 2ga$)} \\
> N\,\mathbf n\cdot\mathbf k &= \sqrt5\,mg\,\frac{a}{\sqrt5\,a} = mg, \quad N\,\mathbf n\cdot\left(-\mathbf e_r\right) = \sqrt5\,mg\,\frac{2a}{\sqrt5\,a} = 2mg \quad &\text{(components of the reaction)}
> \end{aligned}$$
>
> $$\boxed{v_0^2 = 2ga, \qquad N = \sqrt5\,mg: \ \text{vertical part } mg,\ \text{inward part } 2mg = \frac{m v_0^2}{a}}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the vertical part of the reaction carries the weight and its inward part is the centripetal force; this agrees with the double root of the quadrature.

> [!derivation] Limiting case: no initial velocity
> **Law:** behaviour of the turning points when the speed vanishes
> **Source:** Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> r_\ast &= v_0\sqrt{\frac{a}{2g}} \to 0 \quad &\text{($v_0 \to 0$)} \\
> r^2\dot\theta &= a v_0 \to 0 \quad &\text{(the areal constant vanishes)}
> \end{aligned}$$
>
> $$\boxed{v_0 = 0:\ \dot\theta \equiv 0,\ 0 \le r \le a,\ \text{oscillation through the vertex in a fixed meridian plane}}$$
>
> **Units:** lengths $[\mathrm{L}]$
> **Meaning:** without azimuthal speed nothing keeps the particle away from the axis, so it slides through the vertex in a vertical plane, like a bead on the meridian parabola; for small $v_0 \gt 0$ the rate at the inner turning radius, $a v_0/r_\ast^2 = 2g/v_0$, is large, so the particle swings round the axis by nearly $\pi$ each time it passes close to it.

| Part of the statement | Answer |
| :--- | :--- |
| Equations of motion | $\ddot r(1 + 4r^2/a^2) + 4r\dot r^2/a^2 - r\dot\theta^2 + 2gr/a = 0$; $2\dot r\dot\theta + r\ddot\theta = 0$; $N = m(ga + 2\dot r^2 + 2r^2\dot\theta^2)/\sqrt{a^2 + 4r^2}$ along $\mathbf n$ |
| First integrals | $r^2\dot\theta = a v_0$; $\dot r^2(1 + 4r^2/a^2) + r^2(\dot\theta^2 + 2g/a) = v_0^2 + 2ga$ |
| Quadrature | $\int_a^r \frac{r'\sqrt{a^2 + 4r'^2}\,dr'}{\sqrt{2ga(a^2 - r'^2)(r'^2 - r_\ast^2)}} = \pm t$, with $r_\ast = v_0\sqrt{a/(2g)}$; $\theta = \int_0^t a v_0\,dt'/r^2$ |
| Maximum and minimum of $r$ | $v_0 \lt \sqrt{2ga}$: $r_{\max} = a$, $r_{\min} = r_\ast$; $v_0 = \sqrt{2ga}$: $r \equiv a$; $v_0 \gt \sqrt{2ga}$: $r_{\min} = a$, $r_{\max} = r_\ast$ |

**Check against the official key:** Problems.pdf, p. 73, item 19, prints the energy quadrature and the areal integral of the boxes above, identical term by term, and the same three cases for the extreme radii: **match**. The key prints the second turning radius as $v_0\sqrt{a/2g}$, the same value.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Particle released along the parallel r = a of the paraboloid a z = r² (Problem 19)", "intro": "The statement gives no numbers: sample values a = 1 m, g = 9.81 m/s² and v0 = 3 m/s, below the circular speed √(2ga), so the radius moves between r* and a. The wire of the archetype is the meridian parabola z = r²/a through P, turning about the vertical k0 with the azimuth θ (frame slider); its rate, 3 rad/s, is the initial rate v0/a. The slider q is the distance r to the axis; the default r = a, θ = 0 is the start, and the drag velocity arrow is the initial velocity v0 along the parallel. The readouts follow the first integrals: at any r they give the azimuthal rate and ṙ² of the motion that starts from the statement, and the reaction there. The frame rate is fixed by the archetype, so the arrows are exact only at the start.", "params": {"wire": "parabola", "k": 1.0, "Omega": 3.0, "qdot": 0, "qmin": 0.3, "qmax": 1.3, "extent": 1.4, "g": 9.81, "a": 1.0, "v0": 3.0}, "defaults": {"psi": 0, "q": 1}, "sliders": {"psi": {"label": "Azimuth θ"}, "q": {"label": "Distance to the axis r (m)", "min": 0.3, "max": 1.3, "step": 0.01}}, "readouts": [{"label": "Height z = r²/a", "expr": "q^2/a", "unit": "m", "digits": 4}, {"label": "Areal constant r²θ̇ = a v0", "expr": "a*v0", "unit": "m²/s", "digits": 4}, {"label": "Azimuthal rate θ̇ = a v0/r²", "expr": "a*v0/q^2", "unit": "rad/s", "digits": 4}, {"label": "Other turning radius r* = v0√(a/(2g))", "expr": "v0*sqrt(a/(2*g))", "unit": "m", "digits": 4}, {"label": "Circular speed √(2ga) (v0 below it: r between r* and a)", "expr": "sqrt(2*g*a)", "unit": "m/s", "digits": 4}, {"label": "ṙ² = 2ga(a² − r²)(r² − r*²)/(r²(a² + 4r²))", "expr": "2*g*a*(a^2 - q^2)*(q^2 - a*v0^2/(2*g))/(q^2*(a^2 + 4*q^2))", "unit": "m²/s²", "digits": 4}, {"label": "Reaction N/(mg) = (ga + 2ṙ² + 2r²θ̇²)/(g√(a² + 4r²))", "expr": "(g*a + 2*(2*g*a*(a^2 - q^2)*(q^2 - a*v0^2/(2*g))/(q^2*(a^2 + 4*q^2))) + 2*q^2*(a*v0/q^2)^2)/(g*sqrt(a^2 + 4*q^2))", "unit": "", "digits": 4}]}

---

