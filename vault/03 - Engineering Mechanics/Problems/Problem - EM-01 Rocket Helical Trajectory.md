---
type: problem
subject: Engineering Mechanics
unit: 1
id: prob-01
title: "Problem 01: Rocket Helical Trajectory"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 01: Rocket Helical Trajectory (MIT OCW)"
heading_solution: "Problem 01: Rocket Helical Trajectory"
tags: [engineering-mechanics, problem, topic-1]
---
# Problem 01: Rocket Helical Trajectory

## Statement

An out-of-control rocket traces an upward helical trajectory described in Cartesian coordinates for $t > 0$ by:

$$ x = a\cos(\omega t) \tag{1} $$
$$ y = a\sin(\omega t) \tag{2} $$
$$ z = v_z t \tag{3} $$

where $a$, $v_z$, and $\omega$ are constants.

![[attachments/EM/T1-P01-figure.png]]
*Figure: Helical trajectory with position r(t), the Cartesian basis i, j, k, the cylindrical basis e_R, e_theta, e_z and the intrinsic basis e_t, e_n, e_b (taken from MIT OCW) Source: Problems.pdf, p. 6.*

* **(a)** Express the position, velocity, and acceleration vectors in the Cartesian $x, y, z$ system using unit vectors $\mathbf{i}, \mathbf{j}, \mathbf{k}$.
* **(b)** Express the position, velocity, and acceleration vectors in the cylindrical coordinate system using unit vectors $\mathbf{e}_R, \mathbf{e}_\theta, \mathbf{e}_z$.
* **(c)** Express the velocity and acceleration vectors using $s, \rho$ and the vector basis $\mathbf{e}_t, \mathbf{e}_n, \mathbf{e}_b$.
* **(d)** Compute the modulus of the velocity vector.
* **(e)** Express the evolution of the arc-length coordinate as a function of time.
* **(f)** Write down the trajectory as a function of the arc-length coordinate.
* **(g)** Where is the center of curvature for this curve when the particle is located at $(x, y, z) = (a, 0, 0)$?

---


## Solution

### Reference Frames, Bases and Coordinates

The rocket is modelled as a point particle $P$. Its three Cartesian coordinates are given as functions of time, so the motion is prescribed: the problem is purely kinematic and has no forces section.

| Item | Definition |
| :--- | :--- |
| Fixed frame | $S_0 = \{O;\ \mathbf i_0, \mathbf j_0, \mathbf k_0\}$, origin at the launch point, $\mathbf k_0$ vertical, along the axis of the helix |
| Fixed basis | $B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$ (Notes.pdf, Eq. 1.1) |
| Cylindrical basis | $B_C = \{\mathbf e_R, \mathbf e_\theta, \mathbf e_z\}$, obtained from $B_0$ by a rotation of angle $\theta$ about $\mathbf k_0$ |
| Intrinsic basis | $B_F = \{\mathbf e_t, \mathbf e_n, \mathbf e_b\}$ (tangent, principal normal, binormal; Notes.pdf, Eq. 2.13) |
| Cartesian coordinates | $x = a\cos(\omega t)$, $y = a\sin(\omega t)$, $z = v_z t$ (statement) |
| Cylindrical coordinates | $R = \sqrt{x^2+y^2}$, $\theta = \arctan(y/x)$, $z$ (Notes.pdf, Eq. 2.23) |
| Arc length | $s$, measured along the helix from the point reached at $t = 0$ |
| Data | $a$ [m] radius of the helix, $\omega$ [rad/s] angular frequency, $v_z$ [m/s] vertical speed, $t$ [s] time |
| Hypotheses | $a \gt 0$, $\omega \gt 0$, $v_z \gt 0$ constant; the law of the statement is taken to hold for $t \ge 0$ so that part (g), at $t = 0$, is the limit $t \to 0^+$ |
| Degrees of freedom | 3 Cartesian coordinates minus 2 relations of the helix ($x = a\cos(\omega z/v_z)$, $y = a\sin(\omega z/v_z)$) leave 1; it is fixed by the time law |

The position vector is first written in $B_0$, then in $B_C$; the intrinsic basis is built from the velocity in the kinematics section.

### Change of Basis and Position Vector

The view along $\mathbf k_0$ (out of the paper) shows the rotation that takes $B_0$ into $B_C$; the right triangle of $\mathbf e_R$ gives its components.

![[attachments/EM-SOL/p01-top-view.svg]]

> [!derivation] Cylindrical radius and azimuth of the helix
> **Law:** coordinate transformation of cylindrical coordinates
> **Source:** Notes.pdf, Eq. 2.23; [Lecture 1, Slide 17]
>
> $$\begin{aligned}
> R &= \sqrt{x^2 + y^2} \quad &\text{(definition of the cylindrical radius)} \\
> &= \sqrt{a^2\cos^2(\omega t) + a^2\sin^2(\omega t)} \quad &\text{(statement, Eqs. (1) and (2))} \\
> &= a\sqrt{\cos^2(\omega t) + \sin^2(\omega t)} \quad &\text{(common factor $a^2$, with $a \gt 0$)} \\
> &= a \quad &\text{(Pythagorean identity)} \\
> \tan\theta &= \frac{y}{x} = \frac{a\sin(\omega t)}{a\cos(\omega t)} = \tan(\omega t) \quad &\text{(definition of the azimuth)} \\
> \theta &= \omega t \quad &\text{($x$ and $\cos\theta$ have the same sign, so the branch is the one of $\omega t$)}
> \end{aligned}$$
>
> $$\boxed{R = a, \qquad \theta = \omega t, \qquad z = v_z t}$$
>
> **Units:** $[R] = [a] = [\mathrm{L}]$; $[\theta] = [\omega][t] = [\mathrm{T^{-1}}][\mathrm{T}] = 1$; $[z] = [\mathrm{L\,T^{-1}}][\mathrm{T}] = [\mathrm{L}]$
> **Meaning:** the rocket stays on a cylinder of radius $a$ about $\mathbf k_0$, turns about it at the constant rate $\omega$ and climbs at the constant rate $v_z$.

> [!derivation] Unit vectors of the cylindrical basis and the change of basis matrix
> **Law:** components of a unit vector with a known angle; simple rotation about the third axis
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24; [Lecture 1, Slide 7]
>
> In the view of the figure $\mathbf k_0$ points out of the paper (⊙), $\mathbf i_0$ to the right and $\mathbf j_0$ up. A positive $\theta$ turns $\mathbf i_0$ towards $\mathbf j_0$, counterclockwise, as the right-hand rule about $\mathbf k_0$ requires.
>
> - $\mathbf e_R$ is the hypotenuse (length 1) of the right triangle whose adjacent leg lies along $\mathbf i_0$ and whose opposite leg lies along $\mathbf j_0$; the angle at $O$ is $\theta$.
> - $\mathbf e_\theta$ is $\mathbf e_R$ turned a further right angle counterclockwise. Its triangle has the angle $\theta$ between $\mathbf e_\theta$ and $\mathbf j_0$: the adjacent leg lies along $\mathbf j_0$, the opposite leg along the negative $\mathbf i_0$ direction, which is the origin of the minus sign.
>
> $$\begin{aligned}
> \mathbf e_R &= \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0 \quad &\text{(adjacent leg $\cos\theta$ on $\mathbf i_0$, opposite leg $\sin\theta$ on $\mathbf j_0$)} \\
> \mathbf e_\theta &= -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0 \quad &\text{(adjacent leg $\cos\theta$ on $\mathbf j_0$, opposite leg $\sin\theta$ pointing to $-\mathbf i_0$ for $0 \lt \theta \lt \pi$)} \\
> \mathbf e_z &= \mathbf k_0 \quad &\text{(the rotation axis is unchanged)} \\
> \det[{}_0R_C] &= 1\cdot(\cos\theta\cos\theta - (-\sin\theta)\sin\theta) \quad &\text{(expansion along the third row, whose only entry is 1 at $(3,3)$)} \\
> &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(Pythagorean identity)} \\
> ([{}_0R_C][{}_0R_C]^T)_{11} &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> ([{}_0R_C][{}_0R_C]^T)_{12} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(row 1 times row 2)} \\
> ([{}_0R_C][{}_0R_C]^T)_{22} &= \sin^2\theta + \cos^2\theta = 1 \quad &\text{(row 2 times row 2)} \\
> ([{}_0R_C][{}_0R_C]^T)_{13} &= ([{}_0R_C][{}_0R_C]^T)_{23} = 0, \quad ([{}_0R_C][{}_0R_C]^T)_{33} = 1 \quad &\text{(third row is $(0, 0, 1)$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_C] = \begin{pmatrix} \cos\omega t & -\sin\omega t & 0 \\ \sin\omega t & \cos\omega t & 0 \\ 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_C] = 1, \quad [{}_0R_C][{}_0R_C]^T = I}$$
>
> **Units:** every entry is a cosine or a sine, dimensionless: $[1]$
> **Meaning:** the columns are $\mathbf e_R$, $\mathbf e_\theta$, $\mathbf e_z$ written in $B_0$; the matrix is a proper rotation, so $B_C$ is orthonormal and right-handed at every instant.

The position vector is built in two steps: from $O$ to the foot $Q$ of $P$ on the plane of $\mathbf i_0$ and $\mathbf j_0$, then up from $Q$ to $P$.

![[attachments/EM-SOL/p01-helix-3d.svg]]

> [!derivation] Position vector in the fixed and in the cylindrical basis
> **Law:** position vector of a point in Cartesian and in cylindrical components
> **Source:** Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 2.28; [Lecture 1, Slide 12]
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OQ} + \overrightarrow{QP} \quad &\text{(vector sum through the foot $Q$ on the horizontal plane)} \\
> \overrightarrow{OQ} &= a\cos(\omega t)\,\mathbf i_0 + a\sin(\omega t)\,\mathbf j_0 \quad &\text{(triangle $OQ$: hypotenuse $a$, adjacent leg $a\cos\omega t$, opposite leg $a\sin\omega t$)} \\
> &= a\left(\cos(\omega t)\,\mathbf i_0 + \sin(\omega t)\,\mathbf j_0\right) = a\,\mathbf e_R \quad &\text{(first column of $[{}_0R_C]$)} \\
> \overrightarrow{QP} &= v_z t\,\mathbf k_0 = v_z t\,\mathbf e_z \quad &\text{(height $z$ of the statement)} \\
> \mathbf r_0^P &= a\cos(\omega t)\,\mathbf i_0 + a\sin(\omega t)\,\mathbf j_0 + v_z t\,\mathbf k_0 \quad &\text{(sum in $B_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = a\cos(\omega t)\,\mathbf i_0 + a\sin(\omega t)\,\mathbf j_0 + v_z t\,\mathbf k_0 = a\,\mathbf e_R + v_z t\,\mathbf e_z}$$
>
> **Units:** $[a] = [\mathrm{L}]$ and $[v_z t] = [\mathrm{L\,T^{-1}}][\mathrm{T}] = [\mathrm{L}]$
> **Meaning:** in $B_C$ the position has no $\mathbf e_\theta$ component: the turning of the rocket is carried entirely by the direction of $\mathbf e_R$.

### Kinematics

#### (a) Velocity and acceleration in the fixed basis

> [!derivation] Velocity and acceleration in Cartesian components
> **Law:** definition of velocity and acceleration; the vectors of $B_0$ are constant in $S_0$
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7; [Lecture 1, Slide 13]
>
> $$\begin{aligned}
> \frac{d}{dt}\cos(\omega t) &= -\sin(\omega t)\,\frac{d(\omega t)}{dt} = -\omega\sin(\omega t) \quad &\text{(chain rule)} \\
> \frac{d}{dt}\sin(\omega t) &= \cos(\omega t)\,\frac{d(\omega t)}{dt} = \omega\cos(\omega t) \quad &\text{(chain rule)} \\
> \mathbf v_0^P &= \dot x\,\mathbf i_0 + \dot y\,\mathbf j_0 + \dot z\,\mathbf k_0 \quad &\text{(Eq. 2.6: $\mathbf i_0$, $\mathbf j_0$, $\mathbf k_0$ constant in $S_0$)} \\
> &= -a\omega\sin(\omega t)\,\mathbf i_0 + a\omega\cos(\omega t)\,\mathbf j_0 + v_z\,\mathbf k_0 \quad &\text{(the two derivatives above; $\dot z$ is $v_z$)} \\
> \mathbf a_0^P &= \ddot x\,\mathbf i_0 + \ddot y\,\mathbf j_0 + \ddot z\,\mathbf k_0 \quad &\text{(Eq. 2.7)} \\
> &= -a\omega\cdot\omega\cos(\omega t)\,\mathbf i_0 + a\omega\cdot(-\omega\sin(\omega t))\,\mathbf j_0 + 0\,\mathbf k_0 \quad &\text{(chain rule again; $v_z$ constant)} \\
> &= -a\omega^2\left(\cos(\omega t)\,\mathbf i_0 + \sin(\omega t)\,\mathbf j_0\right) \quad &\text{(common factor)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = a\cos\omega t\,\mathbf i_0 + a\sin\omega t\,\mathbf j_0 + v_z t\,\mathbf k_0,\quad \mathbf v_0^P = -a\omega\sin\omega t\,\mathbf i_0 + a\omega\cos\omega t\,\mathbf j_0 + v_z\,\mathbf k_0,\quad \mathbf a_0^P = -a\omega^2\cos\omega t\,\mathbf i_0 - a\omega^2\sin\omega t\,\mathbf j_0}$$
>
> **Units:** $[a\omega] = [\mathrm{L\,T^{-1}}]$, $[v_z] = [\mathrm{L\,T^{-1}}]$; $[a\omega^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the acceleration is horizontal and points from $P$ to the axis of the helix; the vertical motion is uniform.

#### (b) Velocity and acceleration in the cylindrical basis

> [!derivation] Time derivatives of the cylindrical unit vectors
> **Law:** derivative of a vector of constant modulus that rotates with angular velocity $\boldsymbol\omega$ (Poisson)
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eqs. 2.25-2.27; [Lecture 1, Slide 10]
>
> $B_C$ turns about $\mathbf k_0$ at the rate of $\theta$, which is $\omega$, so its angular velocity is $\omega\,\mathbf k_0$.
>
> $$\begin{aligned}
> \boldsymbol\omega_{C} &= \dot\theta\,\mathbf k_0 = \omega\,\mathbf k_0 \quad &\text{(rotation about $\mathbf k_0$, positive by the right-hand rule)} \\
> \dot{\mathbf e}_R &= \omega\,\mathbf k_0\times(\cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0) \quad &\text{(Eq. 1.62)} \\
> &= \omega\cos\theta\,(\mathbf k_0\times\mathbf i_0) + \omega\sin\theta\,(\mathbf k_0\times\mathbf j_0) \quad &\text{(distributive property)} \\
> &= \omega\cos\theta\,\mathbf j_0 - \omega\sin\theta\,\mathbf i_0 \quad &\text{($\mathbf k_0\times\mathbf i_0 = \mathbf j_0$, $\mathbf k_0\times\mathbf j_0 = -\mathbf i_0$)} \\
> &= \omega\,\mathbf e_\theta \quad &\text{(second column of $[{}_0R_C]$)} \\
> \dot{\mathbf e}_\theta &= \omega\,\mathbf k_0\times(-\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0) \quad &\text{(Eq. 1.62)} \\
> &= \omega\left(-\sin\theta\,(\mathbf k_0\times\mathbf i_0) + \cos\theta\,(\mathbf k_0\times\mathbf j_0)\right) \quad &\text{(distribute $\mathbf k_0\times$ over the two terms)} \\
> &= \omega\left(-\sin\theta\,\mathbf j_0 - \cos\theta\,\mathbf i_0\right) \quad &\text{($\mathbf k_0\times\mathbf i_0 = \mathbf j_0$, $\mathbf k_0\times\mathbf j_0 = -\mathbf i_0$)} \\
> &= -\omega\,\mathbf e_R \quad &\text{(first column of $[{}_0R_C]$)} \\
> \dot{\mathbf e}_z &= \omega\,\mathbf k_0\times\mathbf k_0 = \mathbf 0 \quad &\text{(parallel vectors)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_R = \omega\,\mathbf e_\theta, \qquad \dot{\mathbf e}_\theta = -\omega\,\mathbf e_R, \qquad \dot{\mathbf e}_z = \mathbf 0}$$
>
> **Units:** $[\omega] = [\mathrm{T^{-1}}]$, the rate of change of a dimensionless unit vector
> **Meaning:** each unit vector of the horizontal plane turns at the rate $\omega$, always perpendicular to itself.

> [!derivation] Velocity and acceleration in cylindrical components
> **Law:** definition of velocity and acceleration; product rule for a scalar times a vector
> **Source:** Notes.pdf, Eq. 1.64; Notes.pdf, Eqs. 2.28-2.30; [Lecture 1, Slide 19]
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(a\,\mathbf e_R + v_z t\,\mathbf e_z\right) \quad &\text{(definition of velocity)} \\
> &= \dot a\,\mathbf e_R + a\,\dot{\mathbf e}_R + v_z\,\mathbf e_z + v_z t\,\dot{\mathbf e}_z \quad &\text{(product rule, Eq. 1.64)} \\
> &= 0 + a\omega\,\mathbf e_\theta + v_z\,\mathbf e_z + \mathbf 0 \quad &\text{($a$ constant; derivatives of the unit vectors)} \\
> \mathbf a_0^P &= \frac{d}{dt}\left(a\omega\,\mathbf e_\theta + v_z\,\mathbf e_z\right) \quad &\text{(definition of acceleration)} \\
> &= a\omega\,\dot{\mathbf e}_\theta + v_z\,\dot{\mathbf e}_z \quad &\text{(product rule; $a\omega$ and $v_z$ constant)} \\
> &= a\omega(-\omega\,\mathbf e_R) + \mathbf 0 \quad &\text{(derivatives of the unit vectors)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = a\,\mathbf e_R + v_z t\,\mathbf e_z, \qquad \mathbf v_0^P = a\omega\,\mathbf e_\theta + v_z\,\mathbf e_z, \qquad \mathbf a_0^P = -a\omega^2\,\mathbf e_R}$$
>
> **Units:** $[a\omega] = [v_z] = [\mathrm{L\,T^{-1}}]$; $[a\omega^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** projecting the Cartesian result of part (a) on $\mathbf e_R$ gives the same centripetal acceleration; the cylindrical form shows at once that it has no $\mathbf e_\theta$ or $\mathbf e_z$ part.

#### (d) Modulus of the velocity

The speed is computed before part (c) because the intrinsic basis needs it.

> [!derivation] Speed of the rocket
> **Law:** modulus of a vector in an orthonormal basis
> **Source:** Notes.pdf, Eq. 1.40; Notes.pdf, Eq. 2.16
>
> $$\begin{aligned}
> v &= \sqrt{\mathbf v_0^P\cdot\mathbf v_0^P} \quad &\text{(definition of the modulus)} \\
> &= \sqrt{(a\omega)^2 + v_z^2} \quad &\text{(components $0$, $a\omega$, $v_z$ in the orthonormal $B_C$)}
> \end{aligned}$$
>
> $$\boxed{v = \dot s = \sqrt{a^2\omega^2 + v_z^2} \equiv V \quad (\text{constant})}$$
>
> **Units:** $\sqrt{[\mathrm{L\,T^{-1}}]^2} = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the rocket travels its path at a constant speed, the hypotenuse of the horizontal speed $a\omega$ and the vertical speed $v_z$.

#### (c) Intrinsic basis and the velocity and acceleration with $s$ and $\rho$

The unit tangent lies on the plane tangent to the cylinder; the figure folds that plane down onto the paper, with $\mathbf e_\theta$ to the right and $\mathbf e_z$ up.

![[attachments/EM-SOL/p01-tangent-plane.svg]]

> [!derivation] Unit tangent vector
> **Law:** the unit tangent is the derivative of the position with respect to the arc length; chain rule
> **Source:** Notes.pdf, Eq. 2.9; Notes.pdf, Eq. 2.16; [Lecture 1, Slide 25]
>
> $$\begin{aligned}
> \mathbf e_t &= \frac{d\mathbf r_0^P}{ds} = \frac{d\mathbf r_0^P}{dt}\,\frac{dt}{ds} \quad &\text{(Eq. 2.9 and chain rule)} \\
> &= \frac{\mathbf v_0^P}{V} \quad &\text{($ds/dt$ is the speed $V$)} \\
> &= \frac{a\omega}{V}\,\mathbf e_\theta + \frac{v_z}{V}\,\mathbf e_z \quad &\text{(velocity of part (b))} \\
> \cos\gamma &= \frac{a\omega}{V}, \quad \sin\gamma = \frac{v_z}{V} \quad &\text{(triangle: hypotenuse $V$, adjacent leg $a\omega$ on $\mathbf e_\theta$, opposite leg $v_z$ on $\mathbf e_z$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_t = \frac{a\omega\,\mathbf e_\theta + v_z\,\mathbf e_z}{\sqrt{a^2\omega^2 + v_z^2}} = \cos\gamma\,\mathbf e_\theta + \sin\gamma\,\mathbf e_z}$$
>
> **Units:** $[a\omega]/[V] = [v_z]/[V] = 1$, a unit vector
> **Meaning:** the tangent climbs at the constant helix angle $\gamma$ above the horizontal direction $\mathbf e_\theta$.

> [!derivation] Principal normal and radius of curvature
> **Law:** definition of the normal vector and of the curvature
> **Source:** Notes.pdf, Eq. 2.11; Notes.pdf, Eq. 2.12; [Lecture 1, Slide 26]
>
> $$\begin{aligned}
> \frac{d\mathbf e_t}{dt} &= \frac{a\omega}{V}\,\dot{\mathbf e}_\theta + \frac{v_z}{V}\,\dot{\mathbf e}_z \quad &\text{(product rule; $a\omega/V$ and $v_z/V$ constant)} \\
> &= \frac{a\omega}{V}(-\omega\,\mathbf e_R) + \mathbf 0 = -\frac{a\omega^2}{V}\,\mathbf e_R \quad &\text{(derivatives of the unit vectors)} \\
> \frac{d\mathbf e_t}{ds} &= \frac{d\mathbf e_t}{dt}\,\frac{dt}{ds} = -\frac{a\omega^2}{V^2}\,\mathbf e_R \quad &\text{(chain rule, $dt/ds$ is $1/V$)} \\
> \frac{1}{\rho} &= \left|\frac{d\mathbf e_t}{ds}\right| = \frac{a\omega^2}{V^2} \quad &\text{(Eq. 2.12)} \\
> \rho &= \frac{a^2\omega^2 + v_z^2}{a\omega^2} = a + \frac{v_z^2}{a\omega^2} \quad &\text{(inverse; $V^2$ written out)} \\
> \mathbf e_n &= \frac{d\mathbf e_t/ds}{|d\mathbf e_t/ds|} = -\mathbf e_R \quad &\text{(Eq. 2.11)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_n = -\mathbf e_R, \qquad \rho = a + \frac{v_z^2}{a\omega^2}}$$
>
> **Units:** $[v_z^2]/[a\omega^2] = [\mathrm{L^2T^{-2}}]/[\mathrm{L\,T^{-2}}] = [\mathrm{L}]$
> **Meaning:** the normal points horizontally to the axis of the helix; the osculating circle is larger than the cylinder because the climb straightens the path.

> [!derivation] Binormal vector
> **Law:** the binormal completes a right-handed basis; vector product in an orthonormal right-handed basis
> **Source:** Notes.pdf, Eq. 2.13; Notes.pdf, Eq. 1.42; [Lecture 1, Slide 27]
>
> $$\begin{aligned}
> \mathbf e_b &= \mathbf e_t\times\mathbf e_n = \frac{1}{V}\left(a\omega\,\mathbf e_\theta + v_z\,\mathbf e_z\right)\times(-\mathbf e_R) \quad &\text{(definition of $\mathbf e_b$)} \\
> &= \frac{1}{V}\left(-a\omega\,(\mathbf e_\theta\times\mathbf e_R) - v_z\,(\mathbf e_z\times\mathbf e_R)\right) \quad &\text{(distributive property)} \\
> &= \frac{1}{V}\left(-a\omega\,(-\mathbf e_z) - v_z\,\mathbf e_\theta\right) \quad &\text{($\mathbf e_\theta\times\mathbf e_R = -\mathbf e_z$, $\mathbf e_z\times\mathbf e_R = \mathbf e_\theta$, cyclic order $R, \theta, z$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_b = \frac{-v_z\,\mathbf e_\theta + a\omega\,\mathbf e_z}{\sqrt{a^2\omega^2 + v_z^2}} = -\sin\gamma\,\mathbf e_\theta + \cos\gamma\,\mathbf e_z}$$
>
> **Units:** dimensionless, a unit vector
> **Meaning:** the binormal leans back from the vertical by the helix angle; it is constant in $B_C$ but turns with $\mathbf e_\theta$ in $S_0$.

> [!derivation] Change of basis from the cylindrical to the intrinsic basis
> **Law:** change of basis matrix (columns are the new vectors in the old basis); orthonormality
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.16
>
> $$\begin{aligned}
> \det[{}_CR_F] &= -(-1)\left(\frac{a\omega}{V}\frac{a\omega}{V} - \left(-\frac{v_z}{V}\right)\frac{v_z}{V}\right) \quad &\text{(expansion along row 1: only entry $-1$ at $(1,2)$, cofactor sign $-1$)} \\
> &= \frac{a^2\omega^2 + v_z^2}{V^2} = 1 \quad &\text{(definition of $V$)} \\
> (RR^T)_{11} &= 0 + 1 + 0 = 1 \quad &\text{(row 1 times row 1)} \\
> (RR^T)_{22} &= \frac{a^2\omega^2}{V^2} + 0 + \frac{v_z^2}{V^2} = 1 \quad &\text{(row 2 times row 2)} \\
> (RR^T)_{33} &= \frac{v_z^2}{V^2} + 0 + \frac{a^2\omega^2}{V^2} = 1 \quad &\text{(row 3 times row 3)} \\
> (RR^T)_{12} &= (RR^T)_{13} = 0 \quad &\text{(row 1 has its only entry where rows 2 and 3 have zero)} \\
> (RR^T)_{23} &= \frac{a\omega\,v_z}{V^2} + 0 - \frac{v_z\,a\omega}{V^2} = 0 \quad &\text{(row 2 times row 3)} \\
> \det[{}_0R_F] &= \det[{}_0R_C]\,\det[{}_CR_F] = 1 \quad &\text{(composition, Eq. 1.16)}
> \end{aligned}$$
>
> $$\boxed{[{}_CR_F] = \begin{pmatrix} 0 & -1 & 0 \\ a\omega/V & 0 & -v_z/V \\ v_z/V & 0 & a\omega/V \end{pmatrix}, \quad \det[{}_CR_F] = 1, \quad [{}_CR_F][{}_CR_F]^T = I}$$
>
> **Units:** dimensionless entries
> **Meaning:** $B_F$ is a proper orthonormal basis; it is $B_C$ turned so that its first vector follows the climbing tangent.

> [!derivation] Velocity and acceleration with $s$ and $\rho$ in the intrinsic basis
> **Law:** intrinsic components of velocity and acceleration
> **Source:** Notes.pdf, Eq. 2.16; Notes.pdf, Eq. 2.17; Notes.pdf, Eq. 2.18; [Lecture 1, Slide 28]
>
> $$\begin{aligned}
> \mathbf v_0^P &= \dot s\,\mathbf e_t \quad &\text{(Eq. 2.16)} \\
> \mathbf a_0^P &= \ddot s\,\mathbf e_t + \frac{\dot s^2}{\rho}\,\mathbf e_n \quad &\text{(Eq. 2.17)} \\
> \ddot s &= \frac{dV}{dt} = 0 \quad &\text{($V$ constant)} \\
> \frac{\dot s^2}{\rho} &= \frac{V^2\,a\omega^2}{V^2} = a\omega^2 \quad &\text{($\rho$ of the normal box)} \\
> \mathbf a_0^P &= a\omega^2\,\mathbf e_n = -a\omega^2\,\mathbf e_R \quad &\text{(agrees with part (b))}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot s\,\mathbf e_t = V\,\mathbf e_t, \qquad \mathbf a_0^P = \ddot s\,\mathbf e_t + \frac{\dot s^2}{\rho}\,\mathbf e_n = \frac{V^2}{\rho}\,\mathbf e_n = a\omega^2\,\mathbf e_n}$$
>
> **Units:** $[V^2/\rho] = [\mathrm{L^2T^{-2}}]/[\mathrm{L}] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** no tangential acceleration (uniform speed): all the acceleration turns the velocity, and it has no binormal component, as Eq. 2.17 requires.

#### (e) and (f) Arc length and trajectory in terms of $s$

> [!derivation] Arc length as a function of time
> **Law:** the arc length is the integral of the speed
> **Source:** Notes.pdf, Eq. 2.16; [Lecture 1, Slide 24]
>
> $$\begin{aligned}
> s(t) &= \int_0^t \dot s\,dt' = \int_0^t V\,dt' \quad &\text{(origin of $s$ at $t = 0$)} \\
> &= V\left[t'\right]_0^t \quad &\text{(antiderivative of a constant)} \\
> &= V(t - 0) \quad &\text{(Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{s(t) = \sqrt{a^2\omega^2 + v_z^2}\;t}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}][\mathrm{T}] = [\mathrm{L}]$
> **Meaning:** the distance along the helix grows linearly in time.

> [!derivation] Trajectory parametrised by the arc length
> **Law:** inversion of the time law and substitution in the parametric equations
> **Source:** Notes.pdf, Sec. 2.3; [Lecture 1, Slide 24]
>
> $$\begin{aligned}
> t &= \frac{s}{V} \quad &\text{(inverse of $s(t)$, $V \gt 0$)} \\
> x(s) &= a\cos\left(\frac{\omega s}{V}\right) \quad &\text{(substitution in Eq. (1))} \\
> y(s) &= a\sin\left(\frac{\omega s}{V}\right) \quad &\text{(substitution in Eq. (2))} \\
> z(s) &= \frac{v_z s}{V} \quad &\text{(substitution in Eq. (3))}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P(s) = a\cos\frac{\omega s}{\sqrt{a^2\omega^2+v_z^2}}\,\mathbf i_0 + a\sin\frac{\omega s}{\sqrt{a^2\omega^2+v_z^2}}\,\mathbf j_0 + \frac{v_z s}{\sqrt{a^2\omega^2+v_z^2}}\,\mathbf k_0}$$
>
> **Units:** $[\omega s/V] = [\mathrm{T^{-1}}][\mathrm{L}]/[\mathrm{L\,T^{-1}}] = 1$; $[v_z s/V] = [\mathrm{L}]$
> **Meaning:** the geometric curve, independent of how fast it is travelled; its derivative with respect to $s$ has unit modulus, as Eq. 2.9 requires.

#### (g) Centre of curvature at the point $(a, 0, 0)$

The meridian plane of $\mathbf i_0$ and $\mathbf k_0$ at that instant shows $P$, the normal and the centre $C$.

![[attachments/EM-SOL/p01-curvature-center.svg]]

> [!derivation] Centre of the osculating circle at $(a, 0, 0)$
> **Law:** the centre of curvature lies on the principal normal at distance $\rho$
> **Source:** Notes.pdf, Sec. 2.4; Notes.pdf, Eq. 2.12
>
> $$\begin{aligned}
> v_z t &= 0 \;\Rightarrow\; t = 0 \quad &\text{(the height of $(a,0,0)$ is zero; $v_z \gt 0$)} \\
> \mathbf r_0^P(0) &= a\,\mathbf i_0, \quad \mathbf e_R(0) = \mathbf i_0 \quad &\text{($\theta$ is zero)} \\
> \mathbf r_0^C &= \mathbf r_0^P + \rho\,\mathbf e_n \quad &\text{(Sec. 2.4)} \\
> &= a\,\mathbf i_0 + \left(a + \frac{v_z^2}{a\omega^2}\right)(-\mathbf i_0) \quad &\text{($\mathbf e_n$ is $-\mathbf e_R$)} \\
> &= -\frac{v_z^2}{a\omega^2}\,\mathbf i_0 \quad &\text{(the terms in $a$ cancel)}
> \end{aligned}$$
>
> $$\boxed{C = \left(-\frac{v_z^2}{a\omega^2},\ 0,\ 0\right)}$$
>
> **Units:** $[\mathrm{L^2T^{-2}}]/[\mathrm{L\,T^{-2}}] = [\mathrm{L}]$
> **Meaning:** the centre lies beyond the axis of the helix, on the opposite side from $P$, because the radius of curvature exceeds $a$.

### Answers and Checks

> [!derivation] Answers (a) to (g)
> **Law:** collection of the boxed results above
> **Source:** Notes.pdf, Eqs. 2.5-2.7; Notes.pdf, Eqs. 2.16-2.18; Notes.pdf, Eq. 2.28
>
> $$\begin{aligned}
> \text{(a)}\quad \mathbf r_0^P &= a\cos\omega t\,\mathbf i_0 + a\sin\omega t\,\mathbf j_0 + v_z t\,\mathbf k_0 \quad &\text{(Cartesian position)} \\
> \mathbf v_0^P &= -a\omega\sin\omega t\,\mathbf i_0 + a\omega\cos\omega t\,\mathbf j_0 + v_z\,\mathbf k_0 \quad &\text{(Cartesian velocity)} \\
> \mathbf a_0^P &= -a\omega^2\cos\omega t\,\mathbf i_0 - a\omega^2\sin\omega t\,\mathbf j_0 \quad &\text{(Cartesian acceleration)} \\
> \text{(b)}\quad \mathbf r_0^P &= a\,\mathbf e_R + v_z t\,\mathbf e_z,\ \ \mathbf v_0^P = a\omega\,\mathbf e_\theta + v_z\,\mathbf e_z,\ \ \mathbf a_0^P = -a\omega^2\,\mathbf e_R \quad &\text{(cylindrical)} \\
> \text{(c)}\quad \mathbf v_0^P &= \dot s\,\mathbf e_t,\ \ \mathbf a_0^P = \frac{\dot s^2}{\rho}\,\mathbf e_n,\ \ \rho = a + \frac{v_z^2}{a\omega^2} \quad &\text{(intrinsic, $\ddot s$ is zero)} \\
> \mathbf e_t &= \frac{a\omega\,\mathbf e_\theta + v_z\,\mathbf e_z}{\sqrt{a^2\omega^2 + v_z^2}},\ \ \mathbf e_n = -\mathbf e_R,\ \ \mathbf e_b = \frac{-v_z\,\mathbf e_\theta + a\omega\,\mathbf e_z}{\sqrt{a^2\omega^2 + v_z^2}} \quad &\text{(intrinsic basis)} \\
> \text{(d)}\quad v &= \sqrt{a^2\omega^2 + v_z^2} \quad &\text{(speed)} \\
> \text{(e)}\quad s &= \sqrt{a^2\omega^2 + v_z^2}\;t \quad &\text{(time law)} \\
> \text{(f)}\quad \mathbf r_0^P(s) &= a\cos\frac{\omega s}{V}\,\mathbf i_0 + a\sin\frac{\omega s}{V}\,\mathbf j_0 + \frac{v_z s}{V}\,\mathbf k_0,\ \ V = \sqrt{a^2\omega^2 + v_z^2} \quad &\text{(trajectory in the arc length)} \\
> \text{(g)}\quad C &= \left(-v_z^2/(a\omega^2),\,0,\,0\right) \quad &\text{(centre of curvature)}
> \end{aligned}$$
>
> $$\boxed{V = \sqrt{a^2\omega^2+v_z^2},\quad \rho = a + \frac{v_z^2}{a\omega^2},\quad s = Vt,\quad \mathbf r_0^P(s) = a\cos\tfrac{\omega s}{V}\,\mathbf i_0 + a\sin\tfrac{\omega s}{V}\,\mathbf j_0 + \tfrac{v_z s}{V}\,\mathbf k_0,\quad C = \left(-\tfrac{v_z^2}{a\omega^2}, 0, 0\right)}$$
>
> **Units:** every term checked in its own box: speeds $[\mathrm{L\,T^{-1}}]$, accelerations $[\mathrm{L\,T^{-2}}]$, lengths $[\mathrm{L}]$
> **Meaning:** a uniform helical motion: constant speed, constant curvature, acceleration always horizontal and toward the axis.

> [!derivation] Limiting cases
> **Law:** the general result must reduce to the known particular motions
> **Source:** Notes.pdf, Sec. 2.4; Notes.pdf, Eq. 2.12
>
> $$\begin{aligned}
> v_z \to 0:\quad \rho &\to a + 0 = a, \quad C \to (0, 0, 0) \quad &\text{(the helix flattens into the circle of radius $a$ centred on the axis)} \\
> \omega \to 0:\quad \frac{1}{\rho} &= \frac{a\omega^2}{a^2\omega^2 + v_z^2} \to 0 \quad &\text{(vertical straight ascent: zero curvature)} \\
> \text{independent check:}\quad |\mathbf v_0^P\times\mathbf a_0^P| &= |(a\omega\,\mathbf e_\theta + v_z\,\mathbf e_z)\times(-a\omega^2\,\mathbf e_R)| \quad &\text{(vector product of the results of part (b))} \\
> &= |a^2\omega^3\,\mathbf e_z - a\omega^2 v_z\,\mathbf e_\theta| = a\omega^2 V \quad &\text{($\mathbf e_\theta\times\mathbf e_R = -\mathbf e_z$, $\mathbf e_z\times\mathbf e_R = \mathbf e_\theta$)} \\
> \mathbf v_0^P\times\mathbf a_0^P &= \dot s\,\mathbf e_t\times\left(\ddot s\,\mathbf e_t + \frac{\dot s^2}{\rho}\,\mathbf e_n\right) \quad &\text{(velocity $\dot s\,\mathbf e_t$ and intrinsic acceleration, Notes.pdf Eq. 2.17)} \\
> &= \frac{\dot s^3}{\rho}\,\mathbf e_b \quad &\text{($\mathbf e_t\times\mathbf e_t = \mathbf 0$ and $\mathbf e_t\times\mathbf e_n = \mathbf e_b$)} \\
> \rho &= \frac{V^3}{|\mathbf v_0^P\times\mathbf a_0^P|} \quad &\text{(modulus of the previous row, with $\dot s = V$)} \\
> &= \frac{V^3}{a\omega^2 V} = \frac{V^2}{a\omega^2} \quad &\text{(the modulus found above)}
> \end{aligned}$$
>
> $$\boxed{v_z \to 0:\ \rho \to a,\ C \to O; \qquad \omega \to 0:\ \rho \to \infty; \qquad \frac{V^3}{|\mathbf v_0^P\times\mathbf a_0^P|} = \rho}$$
>
> **Units:** $[\mathrm{L^3T^{-3}}]/([\mathrm{L\,T^{-1}}][\mathrm{L\,T^{-2}}]) = [\mathrm{L}]$
> **Meaning:** both limits are the expected circle and straight line, and a second route to the radius of curvature gives the same value.

Check against the official key: the solution keys of Problems.pdf, p. 72 list Problem 1 with no answer, so there is no official result to compare with. The results are supported by the limiting cases and by the second computation of the radius of curvature in the box above.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Helical trajectory of the rocket (Problem 01)", "intro": "Sample values: a = 1 m, ω = 2 rad/s, v_z = 0.5 m/s. The slider is the angle θ = ωt of the cylindrical coordinates, so the time is θ/ω; the default θ = 0 is the point (a, 0, 0) of part (g), reached at t = 0. The left view shows the helix, the position vector r, the intrinsic basis e_t, e_n, e_b and the cylindrical basis e_R, e_θ at the foot of P; the right view is the rotation of angle θ about k0 that takes B0 to the cylindrical basis. The readouts are the results of parts (a) to (g); the speed and the radius of curvature of the archetype below them are the same numbers, computed from the curve.", "params": {"curve": "helix", "R": 1.0, "b": 0.25, "rate": 2.0, "accel": 0, "umin": 0, "umax": 720, "extent": 2.6, "a": 1.0, "omega": 2.0, "vz": 0.5}, "defaults": {"u": 0}, "readouts": [{"label": "Time t = θ/ω", "expr": "u/omega", "unit": "s", "digits": 4}, {"label": "(a) Height z = v_z t", "expr": "vz*u/omega", "unit": "m", "digits": 4}, {"label": "(d) Speed V = √(a²ω² + v_z²)", "expr": "sqrt(a^2*omega^2 + vz^2)", "unit": "m/s", "digits": 4}, {"label": "(e) Arc length s = V t", "expr": "sqrt(a^2*omega^2 + vz^2)*u/omega", "unit": "m", "digits": 4}, {"label": "Angle γ of e_t above the horizontal, tan γ = v_z/(aω)", "expr": "deg(atan(vz/(a*omega)))", "unit": "deg", "digits": 2}, {"label": "(c) Radius of curvature ρ = a + v_z²/(aω²)", "expr": "a + vz^2/(a*omega^2)", "unit": "m", "digits": 4}, {"label": "(c) Normal acceleration V²/ρ = aω² (ṡ constant: no tangential part)", "expr": "a*omega^2", "unit": "m/s²", "digits": 4}, {"label": "(g) Centre of curvature at (a, 0, 0): x_C = −v_z²/(aω²)", "expr": "-vz^2/(a*omega^2)", "unit": "m", "digits": 4}]}

