---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-29
title: "Problem 29: Heavy Particle on a Tilted Cylinder"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 29: Heavy Particle on a Tilted Cylinder"
heading_solution: "Problem 29: Heavy Particle on a Tilted Cylinder"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 29: Heavy Particle on a Tilted Cylinder

## Statement

A heavy particle of mass $m$ is constrained to move without friction along the surface of an infinitely-long, circular cylinder of radius $R$. The cylinder axis ($Oz$) forms an angle $\alpha$ with the vertical direction ($Oz_1$). A sketch is shown on the left panel of the figure below. The position of the particle is completely specified by providing the coordinate $z$ along the axis $Oz$ and the angle $\theta$ as shown on the right panel. Initially, the particle is located at $z = 0, \theta = \pi/2$ and the time derivatives are $\dot{z} = v_0$ and $\dot{\theta} = \omega_0$.

![[attachments/EM/T3-P29-figure.png]]
*Figure: Left: cylinder with axis Oz tilted by α from the vertical Oz1; right: cross-section with radius R and angle θ Source: Problems.pdf, p. 17.*

* **(a)** Determine the value of $z$ as a function of time, $z(t)$.
* **(b)** Reduce the determination of the angle $\theta(t)$ to integrals of the form $\int [...] d\theta = \int [...] dt$.
* **(c)** Determine the reaction from the cylinder as a function of $\theta$.
* **(d)** For the particular case $\omega_0^2 = \frac{g\sin\alpha}{R}$, describe qualitatively the motion of the particle.
* **(e)** For the particular case $\omega_0^2 = \frac{4g\sin\alpha}{R}$, describe qualitatively the motion of the particle.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle of mass $m$ slides without friction on an infinitely long circular cylinder of radius $R$ whose axis $Oz$ is tilted by the angle $\alpha$ from the vertical $Oz_1$. Its position is given by the axial coordinate $z$ and the angle $\theta$ of the cross-section (Problems.pdf, p. 17). The statement asks for $z(t)$, the quadrature of $\theta(t)$, the reaction as a function of $\theta$, and a qualitative description for two initial angular rates. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_1\}$ with $\mathcal B_1 = \{\mathbf i_1, \mathbf j_1, \mathbf k_1\}$ of the left panel (denoted $\mathcal B_1$ rather than $\mathcal B_0$ to match the $Oz_1$ label of the statement figure): $\mathbf k_1$ vertical **upward**, $\mathbf i_1$ horizontal to the right, $\mathbf j_1$ horizontal, right-handed |
| Basis of the cylinder | $\mathcal B_2 = \{\mathbf i, \mathbf j, \mathbf k\}$ of the axes $x, y, z$ of the figure: $\mathbf k$ along the axis of the cylinder, $\mathbf j$ coincident with $\mathbf j_1$ ($y_1 \equiv y$), $\mathbf i$ completing the right-handed triad; fixed in $S_0$ |
| Cylindrical basis | $\mathcal B_3 = \{\mathbf e_R, \mathbf e_\theta, \mathbf k\}$, $\mathcal B_2$ turned by $\theta$ about $\mathbf k$ (right panel) |
| Coordinates | $z$ along the axis and $\theta$ from the axis $Ox$ in the cross-section (statement) |
| Constraint | $f = x^2 + y^2 - R^2 = 0$ in the axes of the cylinder; holonomic, stationary, smooth; the particle is "constrained to move along the surface", read as bilateral (the sign of the reaction is discussed in part (c)) |
| Degrees of freedom | 3 minus 1: 2, namely $z(t)$ and $\theta(t)$ |
| Data | $m$ [kg], $R$ [m], $\alpha$ [rad], $g$ [m s$^{-2}$], $v_0$ [m s$^{-1}$], $\omega_0$ [rad s$^{-1}$] |
| Applied force | weight $-mg\,\mathbf k_1$ |
| Reaction | $\mathbf N = N\,\mathbf e_R$ (normal subspace of a surface, dimension 1; $N$ positive outwards) |
| Initial conditions | $z(0) = 0$, $\theta(0) = \pi/2$, $\dot z(0) = v_0$, $\dot\theta(0) = \omega_0$ (statement) |
| Hypotheses | $0 \lt \alpha \lt \pi/2$ as in the figure; $\omega_0 \gt 0$ in parts (d) and (e) |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p29-rotation-j.svg]]

> [!derivation] Basis of the cylinder: rotation about j1
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19; Problems.pdf, p. 17
>
> View of the left panel, $\mathbf i_1$ to the right and $\mathbf k_1$ up. Since $\mathbf j_1$ is the cross product of $\mathbf k_1$ and $\mathbf i_1$, it points into the paper (⊗), and a positive rotation about $\mathbf j_1$ (thumb into the paper) is clockwise as seen. The axis $\mathbf k$ is $\mathbf k_1$ leaned clockwise towards $\mathbf i_1$ by $\alpha$: a positive rotation $\alpha$, Notes.pdf, Eq. 1.19 with the angle $\alpha$. The right triangle of $\mathbf k$ has hypotenuse 1, adjacent leg $\cos\alpha$ along $\mathbf k_1$ and opposite leg $\sin\alpha$ along $\mathbf i_1$. The axis $\mathbf i$ is $\mathbf i_1$ turned clockwise by the same angle: adjacent leg $\cos\alpha$ along $\mathbf i_1$, opposite leg $\sin\alpha$ along minus $\mathbf k_1$, because turning the right-pointing vector clockwise dips it below the horizontal (the minus sign; the figure draws $x$ pointing down to the right).
>
> $$\begin{aligned}
> \mathbf i &= \cos\alpha\,\mathbf i_1 - \sin\alpha\,\mathbf k_1, \quad \mathbf j = \mathbf j_1, \quad \mathbf k = \sin\alpha\,\mathbf i_1 + \cos\alpha\,\mathbf k_1 \quad &\text{(the two right triangles)} \\
> \mathbf i\times\mathbf j &= \cos\alpha\,\mathbf i_1\times\mathbf j_1 - \sin\alpha\,\mathbf k_1\times\mathbf j_1 = \cos\alpha\,\mathbf k_1 + \sin\alpha\,\mathbf i_1 = \mathbf k \quad &\text{(right-handed: $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)} \\
> \det[{}_1R_2] &= \cos\alpha\left(\cos\alpha - 0\right) - 0 + \sin\alpha\left(0 + \sin\alpha\right) = 1 \quad &\text{(expansion along the first row)} \\
> \left([{}_1R_2][{}_1R_2]^T\right)_{11} &= \cos^2\alpha + \sin^2\alpha = 1, \quad \left([{}_1R_2][{}_1R_2]^T\right)_{13} = -\cos\alpha\sin\alpha + \sin\alpha\cos\alpha = 0 \quad &\text{(rows 1 and 3; row 2 is the unit row of $\mathbf j$)} \\
> \mathbf k_1 &= -\sin\alpha\,\mathbf i + \cos\alpha\,\mathbf k \quad &\text{(third row of the matrix)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_2] = \begin{pmatrix} \cos\alpha & 0 & \sin\alpha \cr 0 & 1 & 0 \cr -\sin\alpha & 0 & \cos\alpha \end{pmatrix}, \qquad \mathbf k_1 = -\sin\alpha\,\mathbf i + \cos\alpha\,\mathbf k}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** the axis $Ox$ of the cross-section points partly downwards, so gravity has a component along $\mathbf i$: the generator at $\theta$ equal to 0 is the lowest one.

![[attachments/EM-SOL/p29-cross-section.svg]]

> [!derivation] Cylindrical basis of the cross-section: rotation about k
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24
>
> View of the right panel, along the axis: $\mathbf i$ to the right, $\mathbf j$ up, $\mathbf k$ out of the paper (⊙), as the figure marks; positive angles are counterclockwise. $\mathbf e_R$ is $\mathbf i$ turned by $\theta$ (adjacent leg $\cos\theta$ on $\mathbf i$, opposite leg $\sin\theta$ on $\mathbf j$); $\mathbf e_\theta$ is $\mathbf j$ turned by $\theta$ (adjacent leg $\cos\theta$ on $\mathbf j$, opposite leg $\sin\theta$ on minus $\mathbf i$: the upward vector leans to the left, the minus sign).
>
> $$\begin{aligned}
> \mathbf e_R &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \quad \mathbf e_\theta = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(the two right triangles)} \\
> \mathbf e_R\times\mathbf e_\theta &= \left(\cos^2\theta + \sin^2\theta\right)\mathbf k = \mathbf k, \quad \det[{}_2R_3] = \cos^2\theta + \sin^2\theta = 1 \quad &\text{(right-handed; expansion along the third row)} \\
> \left([{}_2R_3][{}_2R_3]^T\right)_{12} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(rows 1 and 2; diagonal entries equal 1)} \\
> \mathbf i &= \cos\theta\,\mathbf e_R - \sin\theta\,\mathbf e_\theta \quad &\text{(first row of the matrix)}
> \end{aligned}$$
>
> $$\boxed{[{}_2R_3] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \qquad \mathbf i = \cos\theta\,\mathbf e_R - \sin\theta\,\mathbf e_\theta}$$
>
> **Units:** dimensionless: $[1]$
> **Meaning:** $\mathbf e_R$ is the outward normal of the cylinder at the particle, $\mathbf e_\theta$ and $\mathbf k$ span its tangent plane.

> [!derivation] Position vector and the weight in the cylindrical basis
> **Law:** position vector in cylindrical coordinates; change of basis of the weight
> **Source:** Notes.pdf, Eq. 2.28; Notes.pdf, Eq. 1.16
>
> $$\begin{aligned}
> \mathbf r_0^P &= R\,\mathbf e_R + z\,\mathbf k \quad &\text{(constraint substituted: radius $R$)} \\
> -mg\,\mathbf k_1 &= mg\sin\alpha\,\mathbf i - mg\cos\alpha\,\mathbf k \quad &\text{($\mathbf k_1$ in $\mathcal B_2$)} \\
> &= mg\sin\alpha\cos\theta\,\mathbf e_R - mg\sin\alpha\sin\theta\,\mathbf e_\theta - mg\cos\alpha\,\mathbf k \quad &\text{($\mathbf i$ in $\mathcal B_3$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = R\,\mathbf e_R + z\,\mathbf k, \qquad -mg\,\mathbf k_1 = mg\sin\alpha\cos\theta\,\mathbf e_R - mg\sin\alpha\sin\theta\,\mathbf e_\theta - mg\cos\alpha\,\mathbf k}$$
>
> **Units:** $[\mathrm{L}]$; $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the weight splits into a part along the axis, $mg\cos\alpha$, and a part in the cross-section, $mg\sin\alpha$, that points along $\mathbf i$, towards the lowest generator.

### Kinematics

> [!derivation] Velocity and acceleration of the particle
> **Law:** derivatives of the cylindrical unit vectors; time derivatives in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.29; Notes.pdf, Eq. 2.30
>
> $$\begin{aligned}
> \dot{\mathbf e}_R &= \dot\theta\,\mathbf k\times\mathbf e_R = \dot\theta\,\mathbf e_\theta, \quad \dot{\mathbf e}_\theta = \dot\theta\,\mathbf k\times\mathbf e_\theta = -\dot\theta\,\mathbf e_R, \quad \dot{\mathbf k} = \mathbf 0 \quad &\text{($\mathcal B_3$ turns about the fixed axis $\mathbf k$)} \\
> \mathbf v_0^P &= R\dot\theta\,\mathbf e_\theta + \dot z\,\mathbf k \quad &\text{(product rule; $R$ constant)} \\
> \mathbf a_0^P &= R\ddot\theta\,\mathbf e_\theta + R\dot\theta\,\dot{\mathbf e}_\theta + \ddot z\,\mathbf k = -R\dot\theta^2\,\mathbf e_R + R\ddot\theta\,\mathbf e_\theta + \ddot z\,\mathbf k \quad &\text{(product rule again)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = R\dot\theta\,\mathbf e_\theta + \dot z\,\mathbf k, \qquad \mathbf a_0^P = -R\dot\theta^2\,\mathbf e_R + R\ddot\theta\,\mathbf e_\theta + \ddot z\,\mathbf k}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$; $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the velocity lies in the tangent plane of the cylinder; the centripetal part of the acceleration points to the axis.

### Forces and Equations of Motion

The free-body diagram, drawn in the cross-section, shows the in-plane part of the weight, the reaction along $\mathbf e_R$ and, as a ⊗ symbol, the axial part of the weight. The frame $S_0$ is inertial.

![[attachments/EM-SOL/p29-fbd.svg]]

> [!derivation] Newton's second law with the reaction, projected on the cylindrical basis
> **Law:** Newton's second law in an inertial frame with the constraint force; tangent projections free of the reaction
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 6.11; [Lecture 3, Slide 14]
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -mg\,\mathbf k_1 + N\,\mathbf e_R \quad &\text{(weight and reaction; unknowns $z$, $\theta$, $N$)} \\
> \mathbf k:\ m\ddot z &= -mg\cos\alpha \quad &\text{(tangent along the axis)} \\
> \mathbf e_\theta:\ mR\ddot\theta &= -mg\sin\alpha\sin\theta \quad &\text{(tangent along the cross-section)} \\
> \mathbf e_R:\ -mR\dot\theta^2 &= mg\sin\alpha\cos\theta + N \quad &\text{(normal)}
> \end{aligned}$$
>
> $$\boxed{\ddot z = -g\cos\alpha, \qquad \ddot\theta + \frac{g\sin\alpha}{R}\sin\theta = 0, \qquad N = -mR\dot\theta^2 - mg\sin\alpha\cos\theta}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$; $[g\sin\alpha/R] = [\mathrm{T^{-2}}]$; $[N] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the two degrees of freedom decouple: a uniformly decelerated motion along the axis and a pendulum of length $R$ in the reduced gravity $g\sin\alpha$ in the cross-section; the reaction follows afterwards.

### Answers and Checks

#### (a) Axial coordinate

> [!derivation] z as a function of time
> **Law:** two integrations of a constant acceleration with Barrow's rule
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.5; Notes.pdf, Eq. 4.6
>
> $$\begin{aligned}
> \dot z(t) - \dot z(0) &= \int_0^t \left(-g\cos\alpha\right)dt' = \left[-g\cos\alpha\,t'\right]_0^t = -g\cos\alpha\,t \quad &\text{(Barrow's rule)} \\
> \dot z(t) &= v_0 - g\cos\alpha\,t \quad &\text{($\dot z(0) = v_0$)} \\
> z(t) - z(0) &= \int_0^t\left(v_0 - g\cos\alpha\,t'\right)dt' = \left[v_0 t' - \tfrac12 g\cos\alpha\,t'^2\right]_0^t \quad &\text{(antiderivative; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{z(t) = v_0 t - \tfrac12 g\cos\alpha\,t^2}$$
>
> **Units:** $[v_0 t] = [g t^2] = [\mathrm{L}]$
> **Meaning:** the particle climbs along the axis until the time $v_0/(g\cos\alpha)$ and then slides back down, whatever happens in the cross-section.

#### (b) Quadrature of the angle

> [!derivation] First integral of the angular equation and its quadrature
> **Law:** the angular equation multiplied by the angular rate is an exact derivative (chain rule); separation of variables; Barrow's rule
> **Source:** Notes.pdf, Eq. 4.39; Notes.pdf, Eq. 4.44
>
> $$\begin{aligned}
> \dot\theta\ddot\theta + \frac{g\sin\alpha}{R}\sin\theta\,\dot\theta &= 0 \quad &\text{(equation times $\dot\theta$)} \\
> \frac{d}{dt}\left(\tfrac12\dot\theta^2\right) &= \dot\theta\ddot\theta, \quad \frac{d}{dt}\left(-\frac{g\sin\alpha}{R}\cos\theta\right) = \frac{g\sin\alpha}{R}\sin\theta\,\dot\theta \quad &\text{(chain rule)} \\
> \left[\tfrac12\dot\theta^2 - \frac{g\sin\alpha}{R}\cos\theta\right]_0^t &= 0 \quad &\text{(Barrow's rule)} \\
> \dot\theta^2 &= \omega_0^2 + \frac{2g\sin\alpha}{R}\cos\theta \quad &\text{($\theta(0) = \pi/2$, $\cos\tfrac{\pi}{2} = 0$, $\dot\theta(0) = \omega_0$)} \\
> \int_{\pi/2}^{\theta}\frac{d\theta'}{\sqrt{\omega_0^2 + \dfrac{2g\sin\alpha}{R}\cos\theta'}} &= \int_0^t dt' = t \quad &\text{(separation, $\dot\theta \gt 0$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\int_{\pi/2}^{\theta}\frac{d\theta'}{\sqrt{\omega_0^2 + 2g\sin\alpha\cos\theta'/R}} = t \quad \text{(while } \dot\theta \gt 0\text{; the sign changes at a turning point)}}$$
>
> **Units:** $[\omega_0^2] = [g/R] = [\mathrm{T^{-2}}]$; the integral is $[\mathrm{T}]$
> **Meaning:** the energy of the motion in the cross-section is conserved separately from the axial one, because the two equations are decoupled.

#### (c) Reaction of the cylinder

> [!derivation] Reaction as a function of the angle
> **Law:** normal projection with the first integral
> **Source:** Notes.pdf, Eq. 6.11; Notes.pdf, Sec. 6.4
>
> $$\begin{aligned}
> N &= -mR\left(\omega_0^2 + \frac{2g\sin\alpha}{R}\cos\theta\right) - mg\sin\alpha\cos\theta \quad &\text{(first integral substituted)} \\
> &= -m\left(R\omega_0^2 + 3g\sin\alpha\cos\theta\right) \quad &\text{(terms collected)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N(\theta) = -m\left(R\omega_0^2 + 3g\sin\alpha\cos\theta\right)\mathbf e_R}$$
>
> **Units:** $[R\omega_0^2] = [g] = [\mathrm{L\,T^{-2}}]$; $[N] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** where the bracket is positive the cylinder pushes the particle towards the axis (as for a particle sliding on the inside); where it is negative it pulls it outwards, which a bilateral constraint can do and a one-sided contact cannot.

#### (d) Case of the smaller angular rate

> [!derivation] Oscillation about the lowest generator
> **Law:** turning points where the squared angular rate vanishes; reaction at those points
> **Source:** Notes.pdf, Eq. 4.43; Notes.pdf, Sec. 6.4
>
> $$\begin{aligned}
> \dot\theta^2 &= \frac{g\sin\alpha}{R}\left(1 + 2\cos\theta\right) \quad &\text{($\omega_0^2 = g\sin\alpha/R$)} \\
> \dot\theta^2 &= 0 \iff \cos\theta = -\tfrac12 \iff \theta = \pm\tfrac{2\pi}{3} \quad &\text{(turning points)} \\
> N &= -mg\sin\alpha\left(1 + 3\cos\theta\right) \quad &\text{(reaction of part (c))} \\
> N\left(\pm\tfrac{2\pi}{3}\right) &= -mg\sin\alpha\left(1 - \tfrac32\right) = \tfrac12\,mg\sin\alpha \gt 0 \quad &\text{(outward, opposite to its sign at the lowest generator)}
> \end{aligned}$$
>
> $$\boxed{-\tfrac{2\pi}{3} \le \theta \le \tfrac{2\pi}{3}: \ \text{periodic oscillation about } \theta = 0, \quad z(t) = v_0 t - \tfrac12 g\cos\alpha\,t^2}$$
>
> **Units:** $[g\sin\alpha/R] = [\mathrm{T^{-2}}]$; $[N] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the particle starts on the side of the cylinder moving up, rises to the angle $2\pi/3$, swings back through the lowest generator to minus $2\pi/3$ and repeats, while it climbs and then slides back along the axis: on the unrolled cylinder the path is a wave drawn along a parabola. Beyond the angle where the cosine is minus one third the reaction changes sign, so this motion needs the bilateral constraint.

#### (e) Case of the larger angular rate

> [!derivation] Complete turns round the axis
> **Law:** the squared angular rate never vanishes; reaction sign
> **Source:** Notes.pdf, Eq. 4.43; Notes.pdf, Sec. 6.4
>
> $$\begin{aligned}
> \dot\theta^2 &= \frac{2g\sin\alpha}{R}\left(2 + \cos\theta\right) \ge \frac{2g\sin\alpha}{R} \gt 0 \quad &\text{($\omega_0^2 = 4g\sin\alpha/R$; $\cos\theta \ge -1$)} \\
> \dot\theta_{\min}^2 &= \frac{2g\sin\alpha}{R} \ (\theta = \pi), \quad \dot\theta_{\max}^2 = \frac{6g\sin\alpha}{R} \ (\theta = 0) \quad &\text{(top and bottom generators)} \\
> N &= -mg\sin\alpha\left(4 + 3\cos\theta\right) \le -mg\sin\alpha \lt 0 \quad &\text{(always towards the axis)}
> \end{aligned}$$
>
> $$\boxed{\dot\theta \ \text{never vanishes: complete, non-uniform turns, fastest at the lowest generator}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$; $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the particle winds round the cylinder on a helix-like path whose pitch follows the axial velocity, which falls to zero at the time $v_0/(g\cos\alpha)$ and then reverses; the cylinder always pushes it towards the axis, so a one-sided contact, with the particle on the inner face of the cylinder, would also hold.

| Part of the statement | Answer |
| :--- | :--- |
| (a) $z(t)$ | $z = v_0 t - \frac12 g\cos\alpha\,t^2$ |
| (b) Quadrature of $\theta$ | $\dot\theta^2 = \omega_0^2 + \frac{2g\sin\alpha}{R}\cos\theta$; $\int_{\pi/2}^{\theta} d\theta'/\sqrt{\omega_0^2 + 2g\sin\alpha\cos\theta'/R} = t$ |
| (c) Reaction | $\mathbf N = -m(R\omega_0^2 + 3g\sin\alpha\cos\theta)\,\mathbf e_R$ |
| (d) $\omega_0^2 = g\sin\alpha/R$ | oscillation between $\theta = \pm 2\pi/3$ about the lowest generator; the reaction changes sign (bilateral constraint needed) |
| (e) $\omega_0^2 = 4g\sin\alpha/R$ | complete non-uniform turns, $\dot\theta^2$ between $2g\sin\alpha/R$ and $6g\sin\alpha/R$; reaction always towards the axis |

**Check against the official key:** Problems.pdf, p. 74 lists item 29 with no answer, so there is no key to compare with. Independent checks: the limiting cases below.

> [!derivation] Limiting cases: vertical and horizontal axis
> **Law:** behaviour of the equations at the extreme tilts
> **Source:** Notes.pdf, Eq. 4.38
>
> $$\begin{aligned}
> \alpha \to 0:\ \ddot\theta &\to 0,\ \ddot z \to -g,\ N \to -mR\omega_0^2 \quad &\text{(vertical axis)} \\
> \alpha \to \tfrac{\pi}{2}:\ \ddot z &\to 0,\ \ddot\theta + \frac{g}{R}\sin\theta \to 0 \quad &\text{(horizontal axis)}
> \end{aligned}$$
>
> $$\boxed{\alpha \to 0:\ \text{uniform rotation and free fall along the axis}; \quad \alpha \to \tfrac{\pi}{2}:\ \text{simple pendulum of length } R \text{ and uniform axial motion}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$, $[\mathrm{L\,T^{-2}}]$, $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** with a vertical axis gravity has no part in the cross-section and the reaction is just the centripetal force; with a horizontal axis the cross-section is vertical and the problem is the simple pendulum of Notes.pdf, Sec. 4.7.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Cross-section of the tilted cylinder, case (e) (Problem 29)", "intro": "The statement gives no numbers: sample values R = 1 m, α = 30°, g = 9.81 m/s², v0 = 2 m/s and the rate of case (e), ω0² = 4g sin α/R. The top view is the cross-section of the cylinder seen along its axis Oz: i0 of the view is the axis Ox of the section, which points down the slope, as the pink arrow shows (the part g sin α of the weight per unit mass that lies in the section, scaled by 0.1). The slider is the angle θ of the statement, and θ = 0 is the lowest generator; the default θ = 90° is the start, and e_t is the direction of the initial rate ω0. The axial motion z(t) is not drawn: it is uncoupled, and its readouts are listed. The speed of the archetype assumes the constant rate ω0; the true rate is the θ̇ of the first readout.", "params": {"curve": "circle", "R": 1.0, "rate": 4.429447, "accel": 0, "umin": -180, "umax": 180, "extent": 1.1, "g": 9.81, "alph": 0.523598776, "w0": 4.429446918, "v0": 2.0}, "defaults": {"u": 90}, "view": "top", "sliders": {"u": {"label": "Angle θ of the section"}}, "readouts": [{"label": "(b) θ̇² = ω0² + 2g sin α cos θ/R", "expr": "w0^2 + 2*g*sin(alph)*cos(u)/R", "unit": "rad²/s²", "digits": 4}, {"label": "(c) Reaction per unit mass along e_R, N/m = −(Rω0² + 3g sin α cos θ)", "expr": "-(R*w0^2 + 3*g*sin(alph)*cos(u))", "unit": "m/s²", "digits": 4}, {"label": "(e) Least θ̇², 2g sin α/R (at θ = 180°)", "expr": "2*g*sin(alph)/R", "unit": "rad²/s²", "digits": 4}, {"label": "(e) Largest θ̇², 6g sin α/R (at θ = 0)", "expr": "6*g*sin(alph)/R", "unit": "rad²/s²", "digits": 4}, {"label": "(a) Axial deceleration g cos α in z(t) = v0 t − ½ g cos α t²", "expr": "g*cos(alph)", "unit": "m/s²", "digits": 4}, {"label": "(a) Time of the highest axial point v0/(g cos α)", "expr": "v0/(g*cos(alph))", "unit": "s", "digits": 4}, {"label": "(a) Highest axial coordinate v0²/(2g cos α)", "expr": "v0^2/(2*g*cos(alph))", "unit": "m", "digits": 4}, {"label": "(d) Turning angle of case (d), arccos(−1/2)", "expr": "deg(acos(-0.5))", "unit": "deg", "digits": 1}], "vectors": [{"label": "g sin α", "at": ["x", "y", "z"], "comp": ["g*sin(alph)", "0", "0"], "scale": 0.1, "cls": "m3-w"}]}

---

