---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-20
title: "Problem 20: Heavy Particle on a Rotating Circumference"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 20: Heavy Particle on a Rotating Circumference"
heading_solution: "Problem 20: Heavy Particle on a Rotating Circumference"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 20: Heavy Particle on a Rotating Circumference

## Statement

A heavy particle is moving along a smooth circumference of radius $R$ and center $O$. One of the diameters of the circumference is along the local vertical, and the circumference is rotating with constant angular velocity $\omega$ about it. The position of the particle with respect to the circumference is described by the angle $\theta$ between the particle and the lowest point of the circumference.

* **(a)** Discuss the conservation of mechanical energy in the moving reference frame and compute its value.
* **(b)** Compute the reaction of the circumference in the direction normal to its plane, as a function of $\theta$.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle moves along a smooth circumference of radius $R$ and centre $O$; one diameter is vertical and the circumference turns about it with the constant angular velocity $\omega$; $\theta$ is the angle between the particle and the lowest point (Problems.pdf, p. 10). The statement asks to discuss the conservation of the mechanical energy in the moving frame and compute its value, and for the reaction of the circumference normal to its plane as a function of $\theta$. The wire is fixed in the frame that turns with it, so the solution works in that frame, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $\mathbf k_0$ vertical, up, along the axis of rotation (Notes.pdf, Eq. 2.1) |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$ attached to the circumference: $\mathbf k_1 = \mathbf k_0$; $\mathbf i_1$ horizontal, in the plane of the circumference, on the side where $\theta$ is positive; $\mathbf j_1$ the cross product of $\mathbf k_1$ and $\mathbf i_1$, normal to the plane of the circumference; it turns by $\omega t$ about $\mathbf k_0$ |
| Wire basis | $\mathcal B_2 = \{\mathbf e_r, \mathbf e_\theta, -\mathbf j_1\}$: $\mathbf e_r$ from $O$ to the particle $P$, $\mathbf e_\theta$ tangent to the circumference in the sense of growing $\theta$ |
| Coordinate | $\theta$, the angle at $O$ from the downward vertical to $OP$, positive towards $\mathbf i_1$ |
| Constraints | $P$ on the circumference: distance $R$ from $O$ and plane of the circumference, both fixed in $S_1$; smooth and bilateral (a bead on the wire) |
| Degrees of freedom | 3 minus 2: 1, the angle $\theta(t)$ |
| Data | $m$ [kg], $R$ [m], $\omega$ [rad s$^{-1}$], $g$ [m s$^{-2}$]; initial values $\theta_0$ [rad] and $\dot\theta_0$ [rad s$^{-1}$] (not given in the statement, kept as symbols) |
| Unknowns | $\theta(t)$; reaction $\mathbf N = N_r\,\mathbf e_r + N_b\,\mathbf j_1$ (normal subspace of a curve, Notes.pdf, Eq. 6.16): $N_r$ in the plane, $N_b$ normal to it |
| Applied force | weight $-mg\,\mathbf k_1$ |
| Inertia forces (in $S_1$) | of the origin, Euler, centrifugal and Coriolis (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial with $O$ fixed; uniform gravity; $\omega$ constant; smooth wire, so the reaction has no component along the tangent |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p20-top-view.svg]]

> [!derivation] Basis of the rotating circumference: rotation by omega t about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> Top view along $\mathbf k_0$, out of the paper (⊙) because it is the cross product of $\mathbf i_0$ (to the right) and $\mathbf j_0$ (up); the circumference is seen edge-on, along $\mathbf i_1$, and turns counterclockwise. $\mathbf i_1$ is $\mathbf i_0$ turned by $\omega t$: hypotenuse 1, adjacent leg $\cos\omega t$ along $\mathbf i_0$, opposite leg $\sin\omega t$ along $\mathbf j_0$. $\mathbf j_1$ is $\mathbf j_0$ turned by the same angle: adjacent leg $\cos\omega t$ along $\mathbf j_0$, opposite leg $\sin\omega t$ along minus $\mathbf i_0$ (the upward vector turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0, \quad \mathbf j_1 = -\sin\omega t\,\mathbf i_0 + \cos\omega t\,\mathbf j_0, \quad \mathbf k_1 = \mathbf k_0 \quad &\text{(the two right triangles; axis)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\omega t + \sin^2\omega t\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\omega t + \sin^2\omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = \cos\omega t\sin\omega t - \sin\omega t\cos\omega t = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\omega t & -\sin\omega t & 0 \cr \sin\omega t & \cos\omega t & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless: $[1]$
> **Meaning:** $\mathbf j_1$ is horizontal and normal to the plane of the circumference: the direction of the reaction asked for in part (b).

![[attachments/EM-SOL/p20-wire-plane.svg]]

> [!derivation] Position vector and wire basis in the plane of the circumference
> **Law:** right triangle in the plane of the wire; relation with the standard polar angle; rotation in that plane and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 3.16; Problems.pdf, p. 10
>
> Plane of the circumference, fixed in $S_1$, drawn with $\mathbf i_1$ to the right and $\mathbf k_1$ up; then $\mathbf j_1$, the cross product of $\mathbf k_1$ (up) and $\mathbf i_1$ (right), points into the paper (⊗), and minus $\mathbf j_1$ out of it. Let $F$ be the point of the vertical diameter at the height of $P$: in the right triangle $OFP$ the hypotenuse is $R$; the leg opposite to $\theta$ is $R\sin\theta$, horizontal, along $\mathbf i_1$; the leg adjacent to $\theta$ is $R\cos\theta$, vertical, pointing down, along minus $\mathbf k_1$ (the minus sign: $\theta$ is measured from the downward vertical). The standard polar angle of this plane, measured from $\mathbf i_1$ towards $\mathbf k_1$, is $\theta - \pi/2$. The tangent is the derivative of $\mathbf e_r$ with respect to $\theta$.
>
> $$\begin{aligned}
> \mathbf r_0^O &= \mathbf 0, \quad \mathbf r_0^P = \mathbf r_1^P = \overrightarrow{OP} \quad &\text{(origin of $S_1$ at the fixed centre; Eq. 3.16)} \\
> \mathbf e_r &= \sin\theta\,\mathbf i_1 - \cos\theta\,\mathbf k_1 \quad &\text{(legs of $OFP$ divided by $R$)} \\
> \cos\left(\theta - \tfrac{\pi}{2}\right) &= \sin\theta, \quad \sin\left(\theta - \tfrac{\pi}{2}\right) = -\cos\theta \quad &\text{(difference formulas: the standard form gives the same $\mathbf e_r$)} \\
> \mathbf e_\theta &= \frac{d\mathbf e_r}{d\theta} = \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf k_1 \quad &\text{($\tfrac{d}{d\theta}\sin\theta = \cos\theta$, $\tfrac{d}{d\theta}(-\cos\theta) = \sin\theta$; unit length)} \\
> \mathbf e_r\times\mathbf e_\theta &= \sin^2\theta\,\mathbf i_1\times\mathbf k_1 - \cos^2\theta\,\mathbf k_1\times\mathbf i_1 = -\mathbf j_1 \quad &\text{($\mathbf i_1\times\mathbf k_1 = -\mathbf j_1$, $\mathbf k_1\times\mathbf i_1 = \mathbf j_1$)} \\
> \det[{}_1R_2] &= -(-1)\left(\sin^2\theta + \cos^2\theta\right) = 1 \quad &\text{(expansion along the second row, entry $-1$ in place (2,3))} \\
> \mathbf e_r\cdot\mathbf e_\theta &= \sin\theta\cos\theta - \cos\theta\sin\theta = 0 \quad &\text{(columns orthogonal: $[{}_1R_2][{}_1R_2]^T = I$)} \\
> \mathbf r_1^P &= R\,\mathbf e_r = R\sin\theta\,\mathbf i_1 - R\cos\theta\,\mathbf k_1 \quad &\text{(position vector)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = R\sin\theta\,\mathbf i_1 - R\cos\theta\,\mathbf k_1, \quad [{}_1R_2] = \begin{pmatrix} \sin\theta & \cos\theta & 0 \cr 0 & 0 & -1 \cr -\cos\theta & \sin\theta & 0 \end{pmatrix}, \quad \det[{}_1R_2] = 1}$$
>
> **Units:** $[R] = [\mathrm{L}]$; direction cosines dimensionless
> **Meaning:** $\theta$ zero is the lowest point and $\theta$ equal to $\pi/2$ the end of the horizontal diameter; the distance of $P$ to the axis is the horizontal leg $R\sin\theta$.

### Kinematics

> [!derivation] Derivatives of the unit vectors
> **Law:** derivative of a unit vector of a turning basis; chain rule
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \mathbf 0 \quad &\text{(simple rotation about the fixed vertical; $\omega$ constant)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \omega\,\mathbf k_1\times\mathbf i_1 = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \left.\frac{d\mathbf e_r}{dt}\right|_1 &= \frac{d\mathbf e_r}{d\theta}\,\dot\theta = \dot\theta\,\mathbf e_\theta \quad &\text{(chain rule; $\mathbf i_1$, $\mathbf k_1$ constant in $S_1$)} \\
> \left.\frac{d\mathbf e_\theta}{dt}\right|_1 &= \left(-\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf k_1\right)\dot\theta = -\dot\theta\,\mathbf e_r \quad &\text{(chain rule)}
> \end{aligned}$$
>
> $$\boxed{\left.\frac{d\mathbf i_1}{dt}\right|_0 = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\omega\,\mathbf i_1, \quad \left.\frac{d\mathbf e_r}{dt}\right|_1 = \dot\theta\,\mathbf e_\theta, \quad \left.\frac{d\mathbf e_\theta}{dt}\right|_1 = -\dot\theta\,\mathbf e_r}$$
>
> **Units:** $[\omega] = [\dot\theta] = [\mathrm{T^{-1}}]$
> **Meaning:** in $S_1$ only the wire basis turns, with the particle; in $S_0$ the whole plane turns about the vertical as well.

> [!derivation] Relative velocity and relative acceleration
> **Law:** time derivatives in $S_1$; product rule
> **Source:** Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24
>
> $$\begin{aligned}
> \mathbf v_1^P &= \left.\frac{d}{dt}\right|_1\left(R\,\mathbf e_r\right) = R\dot\theta\,\mathbf e_\theta \quad &\text{($R$ constant)} \\
> \mathbf a_1^P &= R\ddot\theta\,\mathbf e_\theta + R\dot\theta\left.\frac{d\mathbf e_\theta}{dt}\right|_1 = R\ddot\theta\,\mathbf e_\theta - R\dot\theta^2\,\mathbf e_r \quad &\text{(product rule)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_1^P = R\dot\theta\,\mathbf e_\theta, \qquad \mathbf a_1^P = R\ddot\theta\,\mathbf e_\theta - R\dot\theta^2\,\mathbf e_r}$$
>
> **Units:** $[R\dot\theta] = [\mathrm{L\,T^{-1}}]$; $[R\ddot\theta] = [R\dot\theta^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** in $S_1$ the particle moves on a fixed circle: a tangential acceleration and a centripetal one towards $O$.

> [!derivation] Absolute velocity and acceleration: relative, transport, Coriolis and centripetal terms
> **Law:** time derivative in $S_0$ of the position written in the turning basis $\mathcal B_1$; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> $$\begin{aligned}
> \mathbf v_0^P &= \left.\frac{d}{dt}\right|_0\left(R\sin\theta\,\mathbf i_1 - R\cos\theta\,\mathbf k_1\right) = R\dot\theta\cos\theta\,\mathbf i_1 + R\sin\theta\,\omega\,\mathbf j_1 + R\dot\theta\sin\theta\,\mathbf k_1 \quad &\text{(product rule; chain rule; derivatives of $\mathbf i_1$, $\mathbf k_1$)} \\
> &= \underbrace{R\dot\theta\,\mathbf e_\theta}_{\mathbf v_1^P} + \underbrace{\omega R\sin\theta\,\mathbf j_1}_{\boldsymbol\omega_{10}\times\mathbf r_1^P} \quad &\text{(grouped; $\omega\,\mathbf k_1\times\mathbf r_1^P = \omega R\sin\theta\,\mathbf j_1$)} \\
> \left.\frac{d\mathbf v_1^P}{dt}\right|_0 &= \frac{d}{dt}\left(R\dot\theta\cos\theta\right)\mathbf i_1 + \frac{d}{dt}\left(R\dot\theta\sin\theta\right)\mathbf k_1 + R\dot\theta\cos\theta\,\omega\,\mathbf j_1 = \mathbf a_1^P + \omega R\dot\theta\cos\theta\,\mathbf j_1 \quad &\text{(components in $S_1$ plus the turning of $\mathbf i_1$)} \\
> \left.\frac{d}{dt}\right|_0\left(\omega R\sin\theta\,\mathbf j_1\right) &= \omega R\dot\theta\cos\theta\,\mathbf j_1 - \omega^2R\sin\theta\,\mathbf i_1 \quad &\text{(chain rule; derivative of $\mathbf j_1$)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P &= 2\omega R\dot\theta\,\mathbf k_1\times\left(\cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf k_1\right) = 2\omega R\dot\theta\cos\theta\,\mathbf j_1 \quad &\text{(the two $\mathbf j_1$ terms above)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \omega\,\mathbf k_1\times\left(\omega R\sin\theta\,\mathbf j_1\right) = -\omega^2R\sin\theta\,\mathbf i_1 \quad &\text{(the $\mathbf i_1$ term above; $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = R\dot\theta\,\mathbf e_\theta + \omega R\sin\theta\,\mathbf j_1, \qquad \mathbf a_0^P = R\ddot\theta\,\mathbf e_\theta - R\dot\theta^2\,\mathbf e_r + 2\omega R\dot\theta\cos\theta\,\mathbf j_1 - \omega^2R\sin\theta\,\mathbf i_1}$$
>
> **Units:** every acceleration term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the Coriolis acceleration is normal to the plane of the wire; it appears because the distance to the axis changes while the plane turns. The centripetal one points horizontally to the axis.

### Forces and Equations of Motion

The free-body diagram of the particle in $S_1$ shows the weight, the reaction (in the plane along $\mathbf e_r$, normal to the plane along $\mathbf j_1$), the centrifugal force, horizontal and away from the axis, and the Coriolis force, normal to the plane. The inertia force of the origin and the Euler force vanish ($O$ fixed, $\omega$ constant).

![[attachments/EM-SOL/p20-fbd.svg]]

> [!derivation] Newton's second law in the rotating frame, projected on the wire basis
> **Law:** Newton's second law in a non-inertial frame with the inertia forces; reaction of a smooth curve
> **Source:** Notes.pdf, Eq. 4.62; Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.16; [Lecture 5, Slide 28]
>
> $$\begin{aligned}
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = m\omega^2R\sin\theta\,\mathbf i_1 \quad &\text{(centripetal term times $-m$)} \\
> \mathbf F_{COR} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = -2m\omega R\dot\theta\cos\theta\,\mathbf j_1 \quad &\text{(Coriolis term times $-m$)} \\
> m\,\mathbf a_1^P &= -mg\,\mathbf k_1 + N_r\,\mathbf e_r + N_b\,\mathbf j_1 + \mathbf F_C + \mathbf F_{COR} \quad &\text{(Eq. 4.63; $\mathbf F_A$, $\mathbf F_E$ zero)} \\
> \mathbf k_1\cdot\mathbf e_\theta &= \sin\theta, \quad \mathbf i_1\cdot\mathbf e_\theta = \cos\theta, \quad \mathbf k_1\cdot\mathbf e_r = -\cos\theta, \quad \mathbf i_1\cdot\mathbf e_r = \sin\theta \quad &\text{(components of the wire basis)} \\
> \mathbf e_\theta:\ mR\ddot\theta &= -mg\sin\theta + m\omega^2R\sin\theta\cos\theta \quad &\text{(tangent: no reaction)} \\
> \mathbf e_r:\ -mR\dot\theta^2 &= mg\cos\theta + N_r + m\omega^2R\sin^2\theta \quad &\text{(in the plane, along the radius)} \\
> \mathbf j_1:\ 0 &= N_b - 2m\omega R\dot\theta\cos\theta \quad &\text{(normal to the plane: no relative motion there)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta = -\frac{g}{R}\sin\theta + \omega^2\sin\theta\cos\theta, \qquad N_r = -mR\dot\theta^2 - mg\cos\theta - m\omega^2R\sin^2\theta, \qquad N_b = 2m\omega R\dot\theta\cos\theta}$$
>
> **Units:** $[g/R] = [\omega^2] = [\mathrm{T^{-2}}]$; $[m\omega R\dot\theta] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** three scalar equations for the three unknowns $\theta$, $N_r$ and $N_b$: the tangent equation is the equation of motion, the other two give the reaction afterwards. The normal reaction balances the Coriolis force alone.

### Answers and Checks

#### (a) Mechanical energy in the moving frame

> [!derivation] Which forces do work in the rotating frame, and their potentials
> **Law:** power of each force on the relative velocity; potential as minus the work along the wire, with Barrow's rule
> **Source:** [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]; Notes.pdf, Eq. 4.14; Notes.pdf, Sec. 6.4
>
> The energy in $S_1$ is conserved if every force that does work in $S_1$ has a potential. Two reasons hold here. First, the forces that do no work in $S_1$: the reaction, because the wire is smooth and at rest in $S_1$, so the reaction is normal to the relative velocity; the Coriolis force, always normal to the relative velocity; and the force of the origin and the Euler force, which vanish. Second, the forces that do work have potentials: the weight, and the centrifugal force because $\boldsymbol\omega_{10}$ is constant. Along the wire the displacement is $R\,\mathbf e_\theta\,d\theta'$.
>
> $$\begin{aligned}
> \mathbf N\cdot\mathbf v_1^P &= R\dot\theta\left(N_r\,\mathbf e_r + N_b\,\mathbf j_1\right)\cdot\mathbf e_\theta = 0, \quad \mathbf F_{COR}\cdot\mathbf v_1^P = -2m\omega R^2\dot\theta^2\cos\theta\,\mathbf j_1\cdot\mathbf e_\theta = 0 \quad &\text{(no power in $S_1$)} \\
> V_g(\theta) - V_g(0) &= -\int_0^{\theta}\left(-mg\,\mathbf k_1\right)\cdot\mathbf e_\theta\,R\,d\theta' = mgR\int_0^{\theta}\sin\theta'\,d\theta' \quad &\text{(Eq. 4.14; $\mathbf k_1\cdot\mathbf e_\theta = \sin\theta'$)} \\
> &= mgR\left[-\cos\theta'\right]_0^{\theta} = mgR\left(1 - \cos\theta\right) \quad &\text{(antiderivative $-\cos\theta'$; Barrow's rule)} \\
> V_C(\theta) - V_C(0) &= -\int_0^{\theta} m\omega^2R\sin\theta'\,\mathbf i_1\cdot\mathbf e_\theta\,R\,d\theta' = -m\omega^2R^2\int_0^{\theta}\sin\theta'\cos\theta'\,d\theta' \quad &\text{(Eq. 4.14; $\mathbf i_1\cdot\mathbf e_\theta = \cos\theta'$)} \\
> &= -m\omega^2R^2\left[\tfrac12\sin^2\theta'\right]_0^{\theta} = -\tfrac12 m\omega^2R^2\sin^2\theta \quad &\text{(antiderivative $\tfrac12\sin^2\theta'$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{V_g = -mgR\cos\theta \ \ \text{(zero at the height of $O$)}, \qquad V_C = -\tfrac12 m\omega^2R^2\sin^2\theta = -\tfrac12 m\omega^2 r_\perp^2}$$
>
> **Units:** $[mgR] = [m\omega^2R^2] = [\mathrm{M\,L^2\,T^{-2}}]$, energies
> **Meaning:** the centrifugal potential of the wire is the potential of Slide 30 with the distance to the axis $R\sin\theta$; it is lowest where the particle is farthest from the axis.

> [!derivation] Energy integral in the rotating frame
> **Law:** the tangent equation multiplied by the relative speed is an exact derivative (chain rule); Barrow's rule
> **Source:** Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]
>
> $$\begin{aligned}
> mR^2\dot\theta\ddot\theta + mgR\sin\theta\,\dot\theta - m\omega^2R^2\sin\theta\cos\theta\,\dot\theta &= 0 \quad &\text{(tangent equation times $R\dot\theta$)} \\
> \frac{d}{dt}\left(\tfrac12 mR^2\dot\theta^2\right) &= mR^2\dot\theta\ddot\theta \quad &\text{(chain rule)} \\
> \frac{d}{dt}\left(-mgR\cos\theta\right) &= mgR\sin\theta\,\dot\theta \quad &\text{(chain rule)} \\
> \frac{d}{dt}\left(-\tfrac12 m\omega^2R^2\sin^2\theta\right) &= -m\omega^2R^2\sin\theta\cos\theta\,\dot\theta \quad &\text{(chain rule on $\sin^2\theta$)} \\
> \left[\tfrac12 mR^2\dot\theta^2 - mgR\cos\theta - \tfrac12 m\omega^2R^2\sin^2\theta\right]_0^t &= 0 \quad &\text{(Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{E_1^P = \tfrac12 mR^2\dot\theta^2 - mgR\cos\theta - \tfrac12 m\omega^2R^2\sin^2\theta = \tfrac12 mR^2\dot\theta_0^2 - mgR\cos\theta_0 - \tfrac12 m\omega^2R^2\sin^2\theta_0}$$
>
> **Units:** each term $[\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the mechanical energy in $S_1$ (kinetic energy of the relative motion plus the potentials of the weight and of the centrifugal force) is conserved; its value is fixed by the initial angle and rate, which the statement leaves free.

> [!derivation] The energy in the inertial frame is not conserved
> **Law:** power of the reaction on the absolute velocity; kinetic energy in $S_0$
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Eq. 4.31
>
> $$\begin{aligned}
> \mathbf N\cdot\mathbf v_0^P &= \left(N_r\,\mathbf e_r + N_b\,\mathbf j_1\right)\cdot\left(R\dot\theta\,\mathbf e_\theta + \omega R\sin\theta\,\mathbf j_1\right) = N_b\,\omega R\sin\theta \quad &\text{(absolute velocity box)} \\
> &= 2m\omega^2R^2\dot\theta\sin\theta\cos\theta \quad &\text{($N_b$ of the equations of motion)} \\
> E_0^P &= \tfrac12 m\left(R^2\dot\theta^2 + \omega^2R^2\sin^2\theta\right) - mgR\cos\theta = E_1^P + m\omega^2R^2\sin^2\theta \quad &\text{(kinetic energy in $S_0$ plus the weight potential)} \\
> \frac{dE_0^P}{dt} &= 0 + 2m\omega^2R^2\sin\theta\cos\theta\,\dot\theta \quad &\text{($E_1^P$ constant; chain rule)}
> \end{aligned}$$
>
> $$\boxed{\frac{dE_0^P}{dt} = \mathbf N\cdot\mathbf v_0^P = N_b\,\omega R\sin\theta \ne 0}$$
>
> **Units:** $[N_b\,\omega R] = [\mathrm{M\,L^2\,T^{-3}}]$, a power
> **Meaning:** in $S_0$ the wire moves and its reaction does work, so the energy there changes at the rate of that power (Eq. 4.11); in $S_1$ the wire is at rest and the energy is a constant.

#### (b) Reaction normal to the plane of the circumference

> [!derivation] Normal reaction as a function of theta
> **Law:** equation normal to the plane with the rate eliminated through the energy integral
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.19; [Lecture 5, Slide 29]
>
> $$\begin{aligned}
> N_b &= 2m\omega R\dot\theta\cos\theta \quad &\text{(equation along $\mathbf j_1$)} \\
> R^2\dot\theta^2 &= \frac{2E_1^P}{m} + 2gR\cos\theta + \omega^2R^2\sin^2\theta \quad &\text{(energy integral solved for the squared rate)} \\
> &= R^2\dot\theta_0^2 + 2gR\left(\cos\theta - \cos\theta_0\right) + \omega^2R^2\left(\sin^2\theta - \sin^2\theta_0\right) \quad &\text{(value of $E_1^P$)} \\
> R\dot\theta &= \pm\sqrt{R^2\dot\theta_0^2 + 2gR\left(\cos\theta - \cos\theta_0\right) + \omega^2R^2\left(\sin^2\theta - \sin^2\theta_0\right)} \quad &\text{(sign of $\dot\theta$)}
> \end{aligned}$$
>
> $$\boxed{N_b(\theta) = \pm\,2m\omega\cos\theta\sqrt{\frac{2E_1^P}{m} + 2gR\cos\theta + \omega^2R^2\sin^2\theta} \quad (\text{sign of } \dot\theta), \qquad \text{along } \mathbf j_1}$$
>
> **Units:** $[2E_1^P/m] = [gR] = [\omega^2R^2] = [\mathrm{L^2\,T^{-2}}]$, so $[N_b] = [\mathrm{M}][\mathrm{T^{-1}}][\mathrm{L\,T^{-1}}]$, a force
> **Meaning:** the normal reaction vanishes when the particle is at rest on the wire and when it crosses the horizontal diameter; it pushes the particle forwards, in the sense of the rotation, while the particle moves away from the axis, and backwards while it comes closer (the angular momentum box below shows why).

| Part of the statement | Answer |
| :--- | :--- |
| (a) Energy in the moving frame | conserved: the reaction and the Coriolis force do no work in $S_1$, the origin and Euler forces vanish, and the weight and the centrifugal force (constant $\omega$) have potentials; $E_1^P = \frac12 mR^2\dot\theta^2 - mgR\cos\theta - \frac12 m\omega^2R^2\sin^2\theta$, equal to its initial value $\frac12 mR^2\dot\theta_0^2 - mgR\cos\theta_0 - \frac12 m\omega^2R^2\sin^2\theta_0$ |
| (b) Reaction normal to the plane | $N_b = 2m\omega R\dot\theta\cos\theta = \pm 2m\omega\cos\theta\sqrt{2E_1^P/m + 2gR\cos\theta + \omega^2R^2\sin^2\theta}$ along $\mathbf j_1$ |
| Intermediate results | equation of motion $\ddot\theta = -(g/R)\sin\theta + \omega^2\sin\theta\cos\theta$; reaction in the plane $N_r = -mR\dot\theta^2 - mg\cos\theta - m\omega^2R\sin^2\theta$; energy in $S_0$ not conserved, its rate is $N_b\,\omega R\sin\theta$ |

**Check against the official key:** Problems.pdf, p. 73 lists item 20 with no answer, so there is no key to compare with. Independent checks: the normal reaction follows again from the angular momentum about the vertical axis in $S_0$ (box below), without inertia forces, and the limiting cases close the results.

> [!derivation] Independent check: angular momentum about the vertical axis
> **Law:** angular momentum about the fixed point $O$ and its rate, equal to the moment of the forces
> **Source:** Notes.pdf, Eq. 4.48; Notes.pdf, Eq. 4.51; Notes.pdf, Eq. 4.53
>
> $$\begin{aligned}
> \mathbf H_{O,0}\cdot\mathbf k_1 &= m\left(\mathbf r_0^P\times\mathbf v_0^P\right)\cdot\mathbf k_1 = m\left(x_1v_{y1} - y_1v_{x1}\right) \quad &\text{(Eq. 4.48; $x_1$, $y_1$ the components on $\mathbf i_1$, $\mathbf j_1$)} \\
> &= m\left(R\sin\theta\cdot\omega R\sin\theta - 0\cdot R\dot\theta\cos\theta\right) = m\omega R^2\sin^2\theta \quad &\text{(absolute velocity box)} \\
> \mathbf M_O\cdot\mathbf k_1 &= \left(\mathbf r_0^P\times N_b\,\mathbf j_1\right)\cdot\mathbf k_1 = R\sin\theta\,N_b \quad &\text{(weight vertical and $N_r\,\mathbf e_r$ through $O$: no axial moment)} \\
> \frac{d}{dt}\left(m\omega R^2\sin^2\theta\right) &= 2m\omega R^2\sin\theta\cos\theta\,\dot\theta \quad &\text{(chain rule; $\mathbf k_1$ fixed)} \\
> R\sin\theta\,N_b &= 2m\omega R^2\sin\theta\cos\theta\,\dot\theta \quad &\text{(Eq. 4.53, axial component)}
> \end{aligned}$$
>
> $$\boxed{N_b = 2m\omega R\dot\theta\cos\theta \quad (\sin\theta \ne 0)}$$
>
> **Units:** $[H] = [\mathrm{M\,L^2\,T^{-1}}]$; $[R\,N_b] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** to keep turning at the rate $\omega$ while its distance to the axis changes, the particle needs an axial moment, and only the normal reaction can give it: the same result as the Coriolis balance in $S_1$.

> [!derivation] Limiting cases and relative equilibria
> **Law:** the results at extreme values of the data; rest in $S_1$ in the equation of motion
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> \omega \to 0:\quad N_b &\to 0, \quad E_1^P \to \tfrac12 mR^2\dot\theta^2 - mgR\cos\theta \quad &\text{(simple pendulum of length $R$)} \\
> \dot\theta = 0,\ \ddot\theta = 0:\quad \sin\theta\left(\omega^2\cos\theta - \frac{g}{R}\right) &= 0 \quad &\text{(relative equilibria)} \\
> \theta_e &= 0, \quad \theta_e = \pi, \quad \cos\theta_e = \frac{g}{\omega^2R} \ \ (\omega^2R \gt g) \quad &\text{(the three families)} \\
> N_b(\theta_e) &= 0 \quad &\text{(no relative velocity)}
> \end{aligned}$$
>
> $$\boxed{\omega \to 0: \ N_b \to 0; \qquad \text{relative equilibria } \theta = 0,\ \pi \ \text{and}\ \cos\theta = g/(\omega^2R) \ \text{if}\ \omega^2R \gt g}$$
>
> **Units:** $[g/(\omega^2R)] = [1]$
> **Meaning:** without rotation the bead is a pendulum and the wire does not push sideways; a bead at rest on the turning wire needs no normal reaction either, and above the critical rate it can rest off the bottom (these equilibria are not asked for).

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Heavy particle on the circumference turning about its vertical diameter (Problem 20)", "intro": "The statement gives no numbers: sample values m = 1 kg, R = 1 m, g = 9.81 m/s² and ω = 4 rad/s (above √(g/R), so the off-axis relative equilibrium exists), with a sample start θ0 = 0 and θ̇0 = 3 rad/s, which fixes the energy E1 of part (a). The hoop is the circumference of centre O in the plane of i1 and k1, turning about the vertical k0 with the frame slider ωt; the slider θ is the angle from the lowest point, positive towards i1, as in the solution. The default is the sample start: the green arrow is the relative velocity Rθ̇0. The readouts give the energy terms and the reaction normal to the plane at the drawn θ, with θ̇ from E1 and taken positive; they give no value where θ̇² is negative (an angle that this motion never reaches).", "params": {"wire": "hoop", "R": 1.0, "e": 0, "hgt": 0, "Omega": 4.0, "qdot": 3.0, "extent": 1.6, "g": 9.81, "m": 1.0, "th0": 0.0, "thd0": 3.0}, "defaults": {"psi": 0, "q": 0}, "sliders": {"psi": {"label": "Angle of the circumference ωt"}, "q": {"label": "Angle θ from the lowest point"}}, "readouts": [{"label": "(a) Gravity potential V_g = −mgR cos θ", "expr": "-m*g*R*cos(q)", "unit": "J", "digits": 4}, {"label": "(a) Centrifugal potential V_C = −½mω²R² sin²θ", "expr": "-0.5*m*Omega^2*R^2*sin(q)^2", "unit": "J", "digits": 4}, {"label": "(a) Energy in S1, E1 (constant; sample θ0 = 0, θ̇0 = 3 rad/s)", "expr": "(0.5*m*R^2*thd0^2 - m*g*R*cos(th0) - 0.5*m*Omega^2*R^2*sin(th0)^2)", "unit": "J", "digits": 4}, {"label": "θ̇² from E1, 2E1/(mR²) + (2g/R) cos θ + ω² sin²θ", "expr": "2*(0.5*m*R^2*thd0^2 - m*g*R*cos(th0) - 0.5*m*Omega^2*R^2*sin(th0)^2)/(m*R^2) + 2*g*cos(q)/R + Omega^2*sin(q)^2", "unit": "rad²/s²", "digits": 4}, {"label": "(b) N_b = 2mω cos θ √(2E1/m + 2gR cos θ + ω²R² sin²θ), along j1", "expr": "2*m*Omega*cos(q)*sqrt(2*(0.5*m*R^2*thd0^2 - m*g*R*cos(th0) - 0.5*m*Omega^2*R^2*sin(th0)^2)/m + 2*g*R*cos(q) + Omega^2*R^2*sin(q)^2)", "unit": "N", "digits": 4}, {"label": "(a) Power in S0, dE0/dt = N_b ωR sin θ", "expr": "2*m*Omega*cos(q)*sqrt(2*(0.5*m*R^2*thd0^2 - m*g*R*cos(th0) - 0.5*m*Omega^2*R^2*sin(th0)^2)/m + 2*g*R*cos(q) + Omega^2*R^2*sin(q)^2)*Omega*R*sin(q)", "unit": "W", "digits": 4}, {"label": "Relative equilibrium cos θ = g/(ω²R)", "expr": "deg(acos(g/(Omega^2*R)))", "unit": "deg", "digits": 2}]}

---

