---
type: problem
subject: Engineering Mechanics
unit: 2
id: prob-45
title: "Problem 45: Vibrating Rotor (Unbalanced Turbojet)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 45: Vibrating Rotor (Unbalanced Turbojet)"
heading_solution: "Problem 45: Vibrating Rotor (Unbalanced Turbojet)"
tags: [engineering-mechanics, problem, topic-2]
---
# Problem 45: Vibrating Rotor (Unbalanced Turbojet)

## Statement

To understand the vibrations that occur in a turbojet when the mass distribution of the rotor is slightly unbalanced, we can consider the turbojet as a rigid disk of mass $m$ that rotates at a fixed angular velocity $\omega$, with the center of mass $G$ being separated from the geometric center $C$ by a fixed distance [called $\ell$ in the figure]. An elastic restoring force (with constant $k$) tries to keep $C$ at its design position $O$. We call $x_0^G, y_0^G$ the Cartesian coordinates of $G$, and $x_0^C, y_0^C$ the Cartesian coordinates of $C$. Considering the weight of the disk negligible, write down the equation of the dynamics of $G$. Assuming that the homogeneous solution is damped over time and only the particular solution remains, write down the expression of $x_0^G(t)$ and $x_0^C(t)$. Can we affirm that $|\boldsymbol{OC}| > |\boldsymbol{OG}|$ if $\omega > \sqrt{k/m}$?

![[attachments/EM/T2-P45-figure.png]]
*Figure: Rotating disk of centre C with the centre of mass G at distance l, angle omega t from the x direction, spring k from O to C, axes Oxy Source: Problems.pdf, p. 31.*

---


## Solution

### Reference Frames, Bases and Coordinates

The rotor is a rigid disk that turns at the prescribed rate $\omega$ about an axis normal to the plane of the figure. Its geometric centre $C$ is pulled toward the design position $O$ by an elastic force, and its centre of mass $G$ is offset from $C$ by the fixed distance $\ell$. The statement asks for the dynamics of $G$, so $G$ is treated as a point particle of mass $m$ that carries the resultant of the external forces (the particle model of chapter 4 of Notes.pdf; the rotation of the disk is prescribed, so its own dynamics is not needed). The tools are those of chapters 1, 2, 4 and 5 of Notes.pdf and of Lecture 6.

| Symbol | Meaning | Units |
| :--- | :--- | :--- |
| $S_0 = \{O;\ \mathbf i_0, \mathbf j_0, \mathbf k_0\}$ | fixed (inertial) frame; $O$ the design position of $C$; $\mathbf i_0$ the $x$ axis of the figure (right), $\mathbf j_0$ the $y$ axis (up), $\mathbf k_0$ the rotation axis, out of the paper (⊙) | - |
| $S_1 = \{C;\ \mathbf i_1, \mathbf j_1, \mathbf k_0\}$ | frame attached to the disk; $\mathbf i_1$ the unit vector from $C$ to $G$; $\mathbf j_1 = \mathbf k_0 \times \mathbf i_1$ | - |
| $\omega t$ | angle from $\mathbf i_0$ to $\mathbf i_1$, counterclockwise seen with $\mathbf k_0$ ⊙ (figure of the statement) | rad |
| $m$ | mass of the disk | kg |
| $k$ | constant of the elastic restoring force acting on $C$ | N/m |
| $\ell$ | fixed distance from $C$ to $G$ (unbalance) | m |
| $\omega$ | constant angular velocity of the disk | rad/s |
| $\omega_0 = \sqrt{k/m}$ | natural angular frequency of the undamped oscillator (Notes.pdf, Eq. 5.6) | rad/s |
| $(x_0^C, y_0^C)$, $(x_0^G, y_0^G)$ | Cartesian coordinates of $C$ and $G$ in $S_0$ (unknowns) | m |

Hypotheses and degrees of freedom:

- The motion is planar, in the plane $Oxy$; the weight is negligible (statement).
- The elastic force has zero natural length and acts at $C$, directed toward $O$ and proportional to the distance $OC$: the restoring force of Notes.pdf, Eq. 5.1 in two dimensions.
- The motor that keeps the rate $\omega$ constant applies a pure couple; its resultant force is zero, so it does not enter the equation of $G$.
- The disk stays in the plane $Oxy$; whatever holds it there (bearings, guides) can only exert a reaction along $\mathbf k_0$, written as an unknown in Newton's law.
- The orientation of the disk is prescribed (a time-dependent constraint), so the segment $CG$ is known at every instant; the free coordinates are the two coordinates of $C$, or equivalently of $G$: two degrees of freedom.
- The statement assumes that the homogeneous solution dies out in time. This implies a small dissipation that the model does not write down; the answer is the particular (steady) solution.

![[attachments/EM-SOL/p45-disk-plane.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p45-rotation-view.svg]]

> [!derivation] Disk basis and the change of basis matrix
> **Law:** rotation of a basis about $\mathbf k_0$; definition of the change of basis matrix and its orthogonality
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 1.15; Problems.pdf, p. 31
>
> In the view along $\mathbf k_0$ (out of the paper, ⊙), the unit vector $\mathbf i_1$ is the hypotenuse (length 1) of a right triangle whose leg adjacent to the angle lies along $\mathbf i_0$ and whose opposite leg lies along $\mathbf j_0$. The vector $\mathbf j_1$ is $\mathbf i_1$ turned a right angle counterclockwise about $\mathbf k_0$ (right-hand rule, thumb out of the paper). Turning the triangle of $\mathbf i_1$ by that right angle sends its adjacent leg to the vertical and its opposite leg to the horizontal pointing toward minus $\mathbf i_0$: this is the origin of the minus sign.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0 \quad &\text{(adjacent leg $\cos\omega t$ on $\mathbf i_0$, opposite leg $\sin\omega t$ on $\mathbf j_0$)} \\
> \mathbf j_1 &= \mathbf k_0 \times \mathbf i_1 = \cos\omega t\,(\mathbf k_0 \times \mathbf i_0) + \sin\omega t\,(\mathbf k_0 \times \mathbf j_0) \quad &\text{(distributive property of the vector product)} \\
> &= \cos\omega t\,\mathbf j_0 - \sin\omega t\,\mathbf i_0 \quad &\text{(right-handed products: $\mathbf k_0 \times \mathbf i_0 = \mathbf j_0$, $\mathbf k_0 \times \mathbf j_0 = -\mathbf i_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos\omega t\cos\omega t - (-\sin\omega t)\sin\omega t\right) \quad &\text{(expansion along the third row)} \\
> &= \cos^2\omega t + \sin^2\omega t = 1 \quad &\text{(Pythagorean identity)} \\
> ([{}_0R_1][{}_0R_1]^T)_{11} &= \cos^2\omega t + \sin^2\omega t = 1 \quad &\text{(row 1 times row 1)} \\
> ([{}_0R_1][{}_0R_1]^T)_{12} &= \cos\omega t\sin\omega t - \sin\omega t\cos\omega t = 0 \quad &\text{(row 1 times row 2)} \\
> ([{}_0R_1][{}_0R_1]^T)_{22} &= \sin^2\omega t + \cos^2\omega t = 1 \quad &\text{(row 2 times row 2; third row and column as the identity)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\omega t & -\sin\omega t & 0 \cr \sin\omega t & \cos\omega t & 0 \cr 0 & 0 & 1 \end{pmatrix},\qquad \det[{}_0R_1] = 1,\qquad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[1]$ for every entry; $[\omega t] = [\mathrm{T^{-1}}][\mathrm{T}] = [1]$
> **Meaning:** the columns are the disk unit vectors written in the fixed basis; the matrix is the elementary rotation about the $z$ axis of Notes.pdf, Eq. 1.20 with the angle $\omega t$.

> [!derivation] Position vectors of the geometric centre and of the centre of mass
> **Law:** definition of the position vector as a sum of segments
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5; Problems.pdf, p. 31
>
> The segment from $C$ to $G$ is fixed in the disk, of length $\ell$ along $\mathbf i_1$. In the right triangle with hypotenuse $CG$, the leg adjacent to the angle is horizontal and the opposite leg vertical.
>
> $$\begin{aligned}
> \mathbf r_0^C &= \overrightarrow{OC} = x_0^C\,\mathbf i_0 + y_0^C\,\mathbf j_0 \quad &\text{(Cartesian coordinates of $C$)} \\
> \overrightarrow{CG} &= \ell\,\mathbf i_1 = \ell\cos\omega t\,\mathbf i_0 + \ell\sin\omega t\,\mathbf j_0 \quad &\text{(adjacent leg $\ell\cos\omega t$, opposite leg $\ell\sin\omega t$)} \\
> \mathbf r_0^G &= \overrightarrow{OC} + \overrightarrow{CG} \quad &\text{(sum of segments)} \\
> &= \left(x_0^C + \ell\cos\omega t\right)\mathbf i_0 + \left(y_0^C + \ell\sin\omega t\right)\mathbf j_0 \quad &\text{(components added)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = \mathbf r_0^C + \ell\,\mathbf i_1,\qquad x_0^G = x_0^C + \ell\cos\omega t,\qquad y_0^G = y_0^C + \ell\sin\omega t}$$
>
> **Units:** $[\mathrm{L}]$ in every term
> **Meaning:** the centre of mass sits at the geometric centre displaced by the unbalance, which turns with the disk.

### Kinematics

> [!derivation] Derivatives of the disk unit vectors
> **Law:** derivative of a unit vector of constant magnitude turning with angular velocity $\boldsymbol\omega$; vector products written out
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 1.56
>
> $$\begin{aligned}
> \boldsymbol\omega_{1,0} &= \omega\,\mathbf k_0 \quad &\text{(the disk turns about $\mathbf k_0$ at the rate of the angle $\omega t$)} \\
> \dot{\mathbf i}_1 &= \omega\,\mathbf k_0 \times \left(\cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0\right) \quad &\text{(derivative of a turning unit vector, $\boldsymbol\omega\times\mathbf u$)} \\
> &= \omega\cos\omega t\,\mathbf j_0 - \omega\sin\omega t\,\mathbf i_0 = \omega\,\mathbf j_1 \quad &\text{(right-handed products; components of $\mathbf j_1$)} \\
> \dot{\mathbf j}_1 &= \omega\,\mathbf k_0 \times \left(-\sin\omega t\,\mathbf i_0 + \cos\omega t\,\mathbf j_0\right) \quad &\text{(derivative of a turning unit vector, $\boldsymbol\omega\times\mathbf u$)} \\
> &= -\omega\sin\omega t\,\mathbf j_0 - \omega\cos\omega t\,\mathbf i_0 = -\omega\,\mathbf i_1 \quad &\text{(right-handed products; components of $\mathbf i_1$)}
> \end{aligned}$$
>
> As a check, the chain rule on the components gives the same result: the derivative of $\cos\omega t$ is $-\omega\sin\omega t$ and that of $\sin\omega t$ is $\omega\cos\omega t$.
>
> $$\boxed{\dot{\mathbf i}_1 = \omega\,\mathbf j_1,\qquad \dot{\mathbf j}_1 = -\omega\,\mathbf i_1}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** the tip of each disk unit vector moves on the unit circle at the rate of the disk, a right angle ahead of the vector.

> [!derivation] Velocity of the centre of mass
> **Law:** definition of velocity as the time derivative of the position vector in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 1.62
>
> $$\begin{aligned}
> \mathbf v_0^G &= \frac{d}{dt}\left(\mathbf r_0^C + \ell\,\mathbf i_1\right) \quad &\text{(definition of velocity)} \\
> &= \dot{\mathbf r}_0^C + \dot\ell\,\mathbf i_1 + \ell\,\dot{\mathbf i}_1 \quad &\text{(product rule)} \\
> &= \dot x_0^C\,\mathbf i_0 + \dot y_0^C\,\mathbf j_0 + \ell\omega\,\mathbf j_1 \quad &\text{($\ell$ constant; previous box; fixed unit vectors have zero derivative)} \\
> &= \left(\dot x_0^C - \ell\omega\sin\omega t\right)\mathbf i_0 + \left(\dot y_0^C + \ell\omega\cos\omega t\right)\mathbf j_0 \quad &\text{(components of $\mathbf j_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G = \mathbf v_0^C + \ell\omega\,\mathbf j_1}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L}][\mathrm{T^{-1}}]$
> **Meaning:** the centre of mass moves with the geometric centre plus a velocity of magnitude the unbalance times the rate, perpendicular to the segment from $C$ to $G$.

> [!derivation] Acceleration of the centre of mass
> **Law:** definition of acceleration as the time derivative of the velocity in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.7; Notes.pdf, Eq. 1.62
>
> $$\begin{aligned}
> \mathbf a_0^G &= \frac{d}{dt}\left(\mathbf v_0^C + \ell\omega\,\mathbf j_1\right) \quad &\text{(definition of acceleration)} \\
> &= \ddot{\mathbf r}_0^C + \ell\dot\omega\,\mathbf j_1 + \ell\omega\,\dot{\mathbf j}_1 \quad &\text{(product rule; $\ell$ constant)} \\
> &= \ddot{\mathbf r}_0^C - \ell\omega^2\,\mathbf i_1 \quad &\text{($\omega$ constant; derivative of $\mathbf j_1$)} \\
> &= \left(\ddot x_0^C - \ell\omega^2\cos\omega t\right)\mathbf i_0 + \left(\ddot y_0^C - \ell\omega^2\sin\omega t\right)\mathbf j_0 \quad &\text{(components of $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^G = \ddot x_0^G\,\mathbf i_0 + \ddot y_0^G\,\mathbf j_0 = \mathbf a_0^C - \ell\omega^2\,\mathbf i_1}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$ and $[\mathrm{L}][\mathrm{T^{-2}}]$
> **Meaning:** the acceleration of $G$ is that of $C$ plus the centripetal acceleration of the turning unbalance, pointing from $G$ back toward $C$.

### Forces and Equations of Motion

![[attachments/EM-SOL/p45-free-body.svg]]

> [!derivation] Forces on the disk
> **Law:** inventory of the external forces; elastic restoring force proportional to the displacement of $C$
> **Source:** Notes.pdf, Eq. 5.1; [Lecture 6, Slide 5]; Problems.pdf, p. 31
>
> The frame $S_0$ is inertial, so no inertia force appears. The weight is neglected and the motor acts through a couple of zero resultant. The elastic force acts at $C$ and points from $C$ toward $O$; the reaction that keeps the disk in its plane is normal to it. The position of $C$ is then written with the position of $G$ (box of the position vectors), so that the unknowns are the coordinates of $G$ only.
>
> $$\begin{aligned}
> \mathbf F_k &= -k\,\mathbf r_0^C \quad &\text{(restoring force of zero natural length, acting at $C$)} \\
> \mathbf R &= R_z\,\mathbf k_0 \quad &\text{(reaction of the plane of motion, unknown)} \\
> \mathbf r_0^C &= \mathbf r_0^G - \ell\,\mathbf i_1 \quad &\text{(position vector of $G$ solved for $C$)} \\
> \mathbf F_k &= -k\,\mathbf r_0^G + k\ell\,\mathbf i_1 \quad &\text{(substitution)} \\
> &= \left(-k x_0^G + k\ell\cos\omega t\right)\mathbf i_0 + \left(-k y_0^G + k\ell\sin\omega t\right)\mathbf j_0 \quad &\text{(components of $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_k = -k\,\mathbf r_0^G + k\ell\cos\omega t\,\mathbf i_0 + k\ell\sin\omega t\,\mathbf j_0, \qquad \mathbf R = R_z\,\mathbf k_0}$$
>
> **Units:** $[k][\mathrm{L}] = [\mathrm{M\,T^{-2}}][\mathrm{L}] = [\mathrm{M\,L\,T^{-2}}]$ for $\mathbf F_k$ and each of its terms; $[R_z] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** seen from $G$, the spring acts as a restoring force toward $O$ plus a force of constant magnitude $k\ell$ that turns with the unbalance: the excitation of the rotor.

> [!derivation] Equation of the dynamics of the centre of mass
> **Law:** Newton's second law for the particle $G$ in the inertial frame $S_0$, projected on $\mathcal B_0$
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.5; Notes.pdf, Eq. 5.32
>
> $$\begin{aligned}
> m\,\mathbf a_0^G &= \mathbf F_k + \mathbf R \quad &\text{(Newton's second law with every external force)} \\
> m\ddot x_0^G\,\mathbf i_0 + m\ddot y_0^G\,\mathbf j_0 &= \left(-k x_0^G + k\ell\cos\omega t\right)\mathbf i_0 + \left(-k y_0^G + k\ell\sin\omega t\right)\mathbf j_0 + R_z\,\mathbf k_0 \quad &\text{(acceleration and forces in $\mathcal B_0$)} \\
> \mathbf k_0:\quad 0 &= R_z \quad &\text{(dot product with $\mathbf k_0$: planar motion, weight neglected)} \\
> \mathbf i_0:\quad m\ddot x_0^G &= -k x_0^G + k\ell\cos\omega t \quad &\text{(dot product with $\mathbf i_0$)} \\
> \mathbf j_0:\quad m\ddot y_0^G &= -k y_0^G + k\ell\sin\omega t \quad &\text{(dot product with $\mathbf j_0$)} \\
> \ddot x_0^G + \omega_0^2 x_0^G &= \omega_0^2\ell\cos\omega t \quad &\text{(division by $m$; $\omega_0^2$ is $k/m$)} \\
> \ddot y_0^G + \omega_0^2 y_0^G &= \omega_0^2\ell\sin\omega t \quad &\text{(the same for the second component)}
> \end{aligned}$$
>
> $$\boxed{m\ddot{\mathbf r}_0^G + k\,\mathbf r_0^G = k\ell\,\mathbf i_1, \qquad \ddot x_0^G + \omega_0^2 x_0^G = \omega_0^2\ell\cos\omega t, \qquad \ddot y_0^G + \omega_0^2 y_0^G = \omega_0^2\ell\sin\omega t, \qquad R_z = 0}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$ for the vector equation and for $R_z$; $[\mathrm{L\,T^{-2}}]$ on both sides of the scalar equations; $[\omega_0^2] = [k/m] = [\mathrm{M\,T^{-2}}][\mathrm{M^{-1}}] = [\mathrm{T^{-2}}]$
> **Meaning:** each coordinate of $G$ is an undamped harmonic oscillator of natural frequency $\omega_0$ under a harmonic force at the rate of the disk (Notes.pdf, Eq. 5.32 with zero damping); the two equations are uncoupled, and the plane of motion carries no load.

### Answers and Checks

#### Particular solution for the centre of mass

> [!derivation] Steady motion of the centre of mass
> **Law:** general solution of a linear equation as homogeneous plus particular solution; method of undetermined coefficients for a harmonic forcing
> **Source:** Notes.pdf, Eq. 5.7; Notes.pdf, Sec. 5.4; [Lecture 6, Slide 3]; [Lecture 6, Slide 11]
>
> The homogeneous solution is the free oscillation at $\omega_0$ (Notes.pdf, Eq. 5.7); the statement assumes it has died out. The forcing is harmonic at $\omega$, so the particular solution is sought as the same harmonic with an unknown amplitude, for $\omega \neq \omega_0$.
>
> $$\begin{aligned}
> x_0^G &= x_h + x_p,\quad x_h = C_1\cos\omega_0 t + C_2\sin\omega_0 t \to 0 \quad &\text{(general solution; homogeneous part damped out, hypothesis)} \\
> x_p &= a\cos\omega t \quad &\text{(trial function at the forcing frequency)} \\
> \dot x_p &= -a\omega\sin\omega t \quad &\text{(chain rule: derivative of $\cos u$ times the derivative of $u = \omega t$)} \\
> \ddot x_p &= -a\omega^2\cos\omega t \quad &\text{(chain rule again)} \\
> -a\omega^2\cos\omega t + \omega_0^2 a\cos\omega t &= \omega_0^2\ell\cos\omega t \quad &\text{(substitution in the equation of $x_0^G$)} \\
> a\left(\omega_0^2 - \omega^2\right) &= \omega_0^2\ell \quad &\text{(coefficients of $\cos\omega t$ equated)} \\
> a &= \frac{\omega_0^2\ell}{\omega_0^2 - \omega^2} \quad &\text{(division, valid for $\omega \neq \omega_0$)} \\
> y_p &= b\sin\omega t,\quad \ddot y_p = -b\omega^2\sin\omega t \quad &\text{(same trial for the second component; chain rule twice)} \\
> b\left(\omega_0^2 - \omega^2\right) &= \omega_0^2\ell \Rightarrow b = a \quad &\text{(coefficients of $\sin\omega t$ equated)}
> \end{aligned}$$
>
> $$\boxed{x_0^G(t) = \frac{\omega_0^2\ell}{\omega_0^2 - \omega^2}\cos\omega t,\qquad y_0^G(t) = \frac{\omega_0^2\ell}{\omega_0^2 - \omega^2}\sin\omega t,\qquad \omega_0 = \sqrt{k/m}}$$
>
> **Units:** $[a] = [b] = [\mathrm{T^{-2}}][\mathrm{L}]/[\mathrm{T^{-2}}] = [\mathrm{L}]$, so $x_0^G$, $y_0^G$, $x_h$, $x_p$ and $y_p$ are in $[\mathrm{L}]$; $[\omega_0] = ([\mathrm{M\,T^{-2}}]/[\mathrm{M}])^{1/2} = [\mathrm{T^{-1}}]$; $\omega t$ dimensionless
> **Meaning:** in steady state $G$ describes a circle about $O$ at the rate of the disk, and stays on the line through $O$ along the unbalance direction: the position vector of $G$ is the amplitude times $\mathbf i_1$.

#### Position of the geometric centre

> [!derivation] Steady motion of the geometric centre
> **Law:** position vector of $C$ from that of $G$ and the unbalance
> **Source:** Notes.pdf, Eq. 2.2; Problems.pdf, p. 31
>
> $$\begin{aligned}
> x_0^C &= x_0^G - \ell\cos\omega t \quad &\text{(box of the position vectors, first component)} \\
> &= \left(\frac{\omega_0^2}{\omega_0^2 - \omega^2} - 1\right)\ell\cos\omega t \quad &\text{(common factor $\ell\cos\omega t$)} \\
> &= \frac{\omega_0^2 - \omega_0^2 + \omega^2}{\omega_0^2 - \omega^2}\,\ell\cos\omega t \quad &\text{(common denominator)} \\
> &= \frac{\omega^2\ell}{\omega_0^2 - \omega^2}\cos\omega t \quad &\text{(the squares of $\omega_0$ cancel)} \\
> y_0^C &= y_0^G - \ell\sin\omega t = \frac{\omega^2\ell}{\omega_0^2 - \omega^2}\sin\omega t \quad &\text{(same steps for the second component)}
> \end{aligned}$$
>
> $$\boxed{x_0^C(t) = \frac{\omega^2\ell}{\omega_0^2 - \omega^2}\cos\omega t,\qquad y_0^C(t) = \frac{\omega^2\ell}{\omega_0^2 - \omega^2}\sin\omega t}$$
>
> **Units:** $[\mathrm{T^{-2}}][\mathrm{L}]/[\mathrm{T^{-2}}] = [\mathrm{L}]$
> **Meaning:** the geometric centre also whirls in a circle about $O$ at the rate of the disk; $O$, $C$ and $G$ stay on one line, the line of $\mathbf i_1$.

#### Is the distance OC larger than OG above the natural frequency?

![[attachments/EM-SOL/p45-sub-super.svg]]

> [!derivation] Radii of the two circles and their ratio
> **Law:** magnitude of a position vector from its Cartesian components
> **Source:** Notes.pdf, Eq. 2.5; Problems.pdf, p. 31
>
> $$\begin{aligned}
> |OG| &= \sqrt{\left(x_0^G\right)^2 + \left(y_0^G\right)^2} = \frac{\omega_0^2\ell}{\left|\omega_0^2 - \omega^2\right|}\sqrt{\cos^2\omega t + \sin^2\omega t} \quad &\text{(common factor; square root of a square is the absolute value)} \\
> &= \frac{\omega_0^2\ell}{\left|\omega_0^2 - \omega^2\right|} \quad &\text{(Pythagorean identity)} \\
> |OC| &= \frac{\omega^2\ell}{\left|\omega_0^2 - \omega^2\right|} \quad &\text{(same steps with the components of $C$)} \\
> \frac{|OC|}{|OG|} &= \frac{\omega^2}{\omega_0^2} = \frac{m\omega^2}{k} \quad &\text{(quotient; the common factor cancels)} \\
> \omega \gt \omega_0 &\Leftrightarrow \frac{\omega^2}{\omega_0^2} \gt 1 \Leftrightarrow |OC| \gt |OG| \quad &\text{(both rates positive, squaring keeps the order)}
> \end{aligned}$$
>
> $$\boxed{\frac{|OC|}{|OG|} = \frac{m\omega^2}{k},\qquad \omega \gt \sqrt{k/m} \Rightarrow |OC| \gt |OG|\ \text{(yes)}}$$
>
> **Units:** $[\mathrm{M}][\mathrm{T^{-2}}]/[\mathrm{M\,T^{-2}}] = [1]$
> **Meaning:** above the natural frequency the amplitude of $G$ has the opposite sign to the unbalance, so $G$ lies between $O$ and $C$: the rotor turns about a point closer to its centre of mass than to its geometric centre. Below it, $C$ lies between $O$ and $G$ and the opposite inequality holds.

> [!derivation] The excluded case of resonance
> **Law:** particular solution when the forcing frequency equals the natural frequency (secular term)
> **Source:** Notes.pdf, Sec. 5.4; [Lecture 6, Slide 3]
>
> At equal rates the trial function solves the homogeneous equation and gives no amplitude. A trial with a factor $t$ is used; the derivatives are written with the product rule and the chain rule.
>
> $$\begin{aligned}
> x_p &= D\,t\sin\omega_0 t \quad &\text{(trial function with a factor $t$)} \\
> \dot x_p &= D\sin\omega_0 t + D\omega_0 t\cos\omega_0 t \quad &\text{(product rule; chain rule on $\sin\omega_0 t$)} \\
> \ddot x_p &= 2D\omega_0\cos\omega_0 t - D\omega_0^2 t\sin\omega_0 t \quad &\text{(product rule on the second term; chain rule)} \\
> \ddot x_p + \omega_0^2 x_p &= 2D\omega_0\cos\omega_0 t \quad &\text{(the terms in $t\sin\omega_0 t$ cancel)} \\
> 2D\omega_0 &= \omega_0^2\ell \Rightarrow D = \frac{\omega_0\ell}{2} \quad &\text{(coefficients of $\cos\omega_0 t$ equated)}
> \end{aligned}$$
>
> $$\boxed{\omega = \omega_0:\quad x_p(t) = \frac{\omega_0\ell}{2}\,t\sin\omega_0 t\ \text{(particular solution; grows without bound; the free oscillation is added to it)}}$$
>
> **Units:** $[\mathrm{T^{-1}}][\mathrm{L}][\mathrm{T}] = [\mathrm{L}]$
> **Meaning:** at the critical speed the undamped whirl grows linearly in time; the ratio of radii of the previous box is not defined there, so the question concerns the speeds above it.

#### Limiting cases

> [!derivation] Slow and fast rotation
> **Law:** limits of the steady solution
> **Source:** Notes.pdf, Eq. 5.47; [Lecture 6, Slide 13]
>
> $$\begin{aligned}
> \omega \to 0 &: \quad x_0^G \to \ell\cos\omega t,\quad x_0^C \to 0 \quad &\text{($\omega^2$ negligible against $\omega_0^2$)} \\
> \omega \gg \omega_0 &: \quad x_0^G \to -\frac{\omega_0^2}{\omega^2}\,\ell\cos\omega t \to 0,\quad x_0^C \to -\ell\cos\omega t \quad &\text{($\omega_0^2$ negligible against $\omega^2$)}
> \end{aligned}$$
>
> $$\boxed{\omega \ll \omega_0:\ |OC| \to 0,\ |OG| \to \ell;\qquad \omega \gg \omega_0:\ |OG| \to 0,\ |OC| \to \ell}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** a slow rotor turns about its geometric centre, held at the design position; a fast rotor self-centres and turns about its centre of mass, the geometric centre then circling it at the distance of the unbalance. This is the out-of-phase regime of a fast forcing described in Notes.pdf, Eq. 5.47 and the text after it.

#### Independent check and answers

> [!derivation] Independent check through the equation of the geometric centre
> **Law:** Newton's second law written with the acceleration of $C$ as the unknown
> **Source:** Notes.pdf, Eq. 4.4; Problems.pdf, p. 76
>
> $$\begin{aligned}
> m\left(\ddot{\mathbf r}_0^C - \ell\omega^2\,\mathbf i_1\right) &= -k\,\mathbf r_0^C + R_z\,\mathbf k_0 \quad &\text{(acceleration of $G$ written with that of $C$; every external force)} \\
> \mathbf k_0:\quad R_z &= 0 \quad &\text{(dot product with $\mathbf k_0$, as before: planar motion)} \\
> \ddot x_0^C + \omega_0^2 x_0^C &= \omega^2\ell\cos\omega t \quad &\text{(projection on $\mathbf i_0$, division by $m$)} \\
> x_0^C &= c_1\cos\omega t,\quad \ddot x_0^C = -c_1\omega^2\cos\omega t \quad &\text{(trial function; chain rule twice)} \\
> c_1\left(\omega_0^2 - \omega^2\right) &= \omega^2\ell \quad &\text{(coefficients of $\cos\omega t$ equated)}
> \end{aligned}$$
>
> $$\boxed{x_0^C(t) = \frac{\omega^2\ell}{\omega_0^2 - \omega^2}\cos\omega t\ \text{(the same as above, from the other unknown)}}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** the forcing on $C$ is the centrifugal effect of the unbalance, of amplitude proportional to the square of the rate; solving for $C$ first and then adding the unbalance gives back the result for $G$.

| Part of the statement | Answer |
| :--- | :--- |
| Equation of the dynamics of $G$ | $m\ddot{\mathbf r}_0^G + k\,\mathbf r_0^G = k\ell\,\mathbf i_1$, i.e. $\ddot x_0^G + \omega_0^2 x_0^G = \omega_0^2\ell\cos\omega t$ and $\ddot y_0^G + \omega_0^2 y_0^G = \omega_0^2\ell\sin\omega t$, with $\omega_0 = \sqrt{k/m}$ |
| Steady motion of $G$ ($\omega \ne \omega_0$) | $x_0^G(t) = \dfrac{\omega_0^2\ell}{\omega_0^2 - \omega^2}\cos\omega t$ (and $y_0^G$ with $\sin\omega t$) |
| Steady motion of $C$ | $x_0^C(t) = \dfrac{\omega^2\ell}{\omega_0^2 - \omega^2}\cos\omega t$ (and $y_0^C$ with $\sin\omega t$) |
| Is $\lvert OC\rvert \gt \lvert OG\rvert$ for $\omega \gt \sqrt{k/m}$? | Yes: $\lvert OC\rvert/\lvert OG\rvert = m\omega^2/k \gt 1$; for $\omega \lt \sqrt{k/m}$ the opposite holds, and at $\omega = \sqrt{k/m}$ the undamped response grows without bound |

**Check against the official key:** Problems.pdf, p. 76, item 45, gives, for a rate different from the natural frequency, the particular solutions of the coordinates of $G$ and $C$ along $\mathbf i_0$ with the same amplitudes as the table above: **match**. The second components, the ratio of the radii and the answer to the last question follow from them and are not printed in the key. A Runge-Kutta integration of the equation of $G$ with a small added damping (natural frequency 1 rad/s, rate 1.5 rad/s, unbalance 1 m) settles on a circle of radius 0.80 m for $G$ and 1.80 m for $C$, the values of the two formulas.

> [!example] Interactive simulator
> sim: {"archetype": "oscillator-phase", "title": "Steady whirl of the unbalanced rotor (Problem 45)", "intro": "Values of the numerical check of the solution: m = 1 kg, k = 1 N/m (ω0 = 1 rad/s), ℓ = 1 m and the rate of the disk ω = 1.5 rad/s, so the ratio slider is ω/ω0 = 1.5. The mass of the archetype is the coordinate x of G along i0, forced at the rate of the disk with the static deflection ℓ; its start x = −0.8 m at t = 0 lies on the steady solution, so the trace is the particular solution alone, as the statement assumes. The coordinate y of G is the same motion a quarter of a period later. Moving the ratio adds a free oscillation, since the model has no damping; keep the damping ratio at zero. The readouts are the steady motions of G and C and the answer to the last question.", "params": {"mode": "forced", "wn": 1, "zeta": 0, "r": 1.5, "x0": -0.8, "v0": 0, "delta": 1, "tmax": 25, "extent": 2.2, "m": 1, "k": 1, "ell": 1}, "defaults": {"t": 0, "zeta": 0, "r": 1.5}, "readouts": [{"label": "ω0 = √(k/m)", "expr": "sqrt(k/m)", "unit": "rad/s", "digits": 4}, {"label": "Rate of the disk ω", "expr": "(r*sqrt(k/m))", "unit": "rad/s", "digits": 4}, {"label": "x_G(t) = ω0² ℓ/(ω0² − ω²) cos ωt", "expr": "sqrt(k/m)^2*ell/(sqrt(k/m)^2 - (r*sqrt(k/m))^2)*cos((r*sqrt(k/m))*t)", "unit": "m", "digits": 4}, {"label": "y_G(t) = ω0² ℓ/(ω0² − ω²) sin ωt", "expr": "sqrt(k/m)^2*ell/(sqrt(k/m)^2 - (r*sqrt(k/m))^2)*sin((r*sqrt(k/m))*t)", "unit": "m", "digits": 4}, {"label": "x_C(t) = ω² ℓ/(ω0² − ω²) cos ωt", "expr": "(r*sqrt(k/m))^2*ell/(sqrt(k/m)^2 - (r*sqrt(k/m))^2)*cos((r*sqrt(k/m))*t)", "unit": "m", "digits": 4}, {"label": "|OG| = ω0² ℓ/|ω0² − ω²|", "expr": "sqrt(k/m)^2*ell/abs(sqrt(k/m)^2 - (r*sqrt(k/m))^2)", "unit": "m", "digits": 4}, {"label": "|OC| = ω² ℓ/|ω0² − ω²|", "expr": "(r*sqrt(k/m))^2*ell/abs(sqrt(k/m)^2 - (r*sqrt(k/m))^2)", "unit": "m", "digits": 4}, {"label": "|OC|/|OG| = m ω²/k (above 1 when ω exceeds ω0)", "expr": "m*(r*sqrt(k/m))^2/k", "unit": "", "digits": 4}]}

---

