---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-23
title: "Problem 23: Simple Pendulum"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 23: Simple Pendulum"
heading_solution: "Problem 23: Simple Pendulum"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 23: Simple Pendulum

## Statement

A simple pendulum consists of a mass $m$ hanging from a string of length $L$ and fixed at a pivot point $O$. The simple pendulum is equivalent to the problem of a heavy particle constrained to move along a smooth circumference. A unilateral constraint is considered, such that the particle move [sic] along the interior of the circumference and it might fall under certain conditions.

Analyze the motion of the particle when it is pushed from the lowest point of the circumference with velocity $v_0$. At what point does the particle leave the circumference? Is this point ever reached?

If the circumference rotates around the vertical axis with a constant angular velocity equal to $\omega$, write down the new equations of motion. Compute the locations along the circumference in which the particle is in equilibrium.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ moves on the inside of a smooth vertical circumference of radius $L$ and centre $O$, which is the simple pendulum with a string that can go slack. The statement asks, first with the circumference at rest, for the motion after a push $v_0$ at the lowest point, the point where the particle leaves the circumference and whether that point is reached; then, with the circumference turning about the vertical diameter at the constant rate $\omega$, for the equations of motion and the equilibrium positions (Problems.pdf, p. 11). The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7 and writes both parts at once: the fixed circumference is the case of zero $\omega$.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the centre of the circumference (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$, $\mathbf j$ vertical **upward** (the axis of the turning diameter), $\mathbf i$ and $\mathbf k$ horizontal, right-handed; the plane $Oxy$ holds the circumference at $t = 0$, as in Notes.pdf, Fig. 4.3 |
| Basis of the plane of the circumference | $\mathcal B_1 = \{\mathbf i_1, \mathbf j, \mathbf k_1\}$, $\mathcal B_0$ turned by the angle $\omega t$ about $\mathbf j$; the circumference lies in the plane of $\mathbf i_1$ and $\mathbf j$ (for zero $\omega$, $\mathcal B_1$ is $\mathcal B_0$) |
| Polar basis | $\mathcal B_2 = \{\mathbf e_R, \mathbf e_\theta, \mathbf k_1\}$: $\mathbf e_R$ from $O$ to $P$, $\mathbf e_\theta$ along increasing $\theta$, $\mathbf k_1$ normal to the plane |
| Coordinate | $\theta$, the angle of $OP$ from the downward vertical, positive towards $\mathbf i_1$ (the coordinate of Notes.pdf, Sec. 4.7) |
| Constraints | (1) plane of the circumference: $\mathbf r_0^P\cdot\mathbf k_1(t) = 0$, holonomic, bilateral, stationary for zero $\omega$ and rheonomic (time-dependent) when it turns; (2) circumference: $|\mathbf r_0^P| = L$ while in contact, holonomic, stationary, **unilateral** (the particle is inside and may move towards $O$, $|\mathbf r_0^P| \le L$) ([Lecture 3, Slide 21]) |
| Degrees of freedom | 3 minus 2 constraints: one unknown function, $\theta(t)$. The rheonomic plane makes time appear explicitly (the lecture counts $t$ as an extra coordinate, [Lecture 3, Slide 21]), but $\omega t$ is prescribed, so $\theta$ is the only coordinate to solve for |
| Data | $m$ [kg], $L$ [m], $g$ [m s$^{-2}$], $v_0$ [m s$^{-1}$], $\omega$ [rad s$^{-1}$] |
| Applied force | weight $-mg\,\mathbf j$ |
| Reaction | normal subspace of a curve, dimension 2 (Notes.pdf, Eq. 6.16): $\mathbf N = -N\,\mathbf e_R + N_b\,\mathbf k_1$, with $N \ge 0$ (the circumference pushes towards $O$) and $N_b$ of either sign (the plane holds the particle on both sides) |
| Initial conditions (fixed circumference) | $\theta(0) = 0$ (lowest point), $L\dot\theta(0) = v_0 \gt 0$ |
| Hypotheses | smooth contact; the reaction of the inner face can only push towards the centre, so the particle leaves the circumference when $N$ reaches zero (Notes.pdf, Sec. 6.4) |

![[attachments/EM-SOL/p23-plane.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p23-rotation-j.svg]]

> [!derivation] Plane of the circumference: rotation about the vertical j
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19
>
> View from above, along $\mathbf j$: since $\mathbf j$ is the cross product of $\mathbf k$ and $\mathbf i$, drawing $\mathbf k$ to the right and $\mathbf i$ up makes $\mathbf j$ point out of the paper (⊙), and a positive rotation about $\mathbf j$ is counterclockwise. The plane turns counterclockwise by $\omega t$. The vector $\mathbf i_1$ is $\mathbf i$ turned by $\omega t$: hypotenuse 1, adjacent leg $\cos\omega t$ along $\mathbf i$, opposite leg $\sin\omega t$ along minus $\mathbf k$, because the upward vector of the view turned counterclockwise leans to the left, towards minus $\mathbf k$ (the minus sign). The vector $\mathbf k_1$ is $\mathbf k$ turned by the same angle: adjacent leg $\cos\omega t$ along $\mathbf k$, opposite leg $\sin\omega t$ along $\mathbf i$.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\omega t\,\mathbf i - \sin\omega t\,\mathbf k, \quad \mathbf k_1 = \sin\omega t\,\mathbf i + \cos\omega t\,\mathbf k \quad &\text{(the two right triangles of the view)} \\
> \mathbf i_1\times\mathbf j &= \cos\omega t\,\mathbf k - \sin\omega t\,\mathbf k\times\mathbf j = \cos\omega t\,\mathbf k + \sin\omega t\,\mathbf i = \mathbf k_1 \quad &\text{(right-handed: $\mathbf k\times\mathbf j = -\mathbf i$)} \\
> \det[{}_0R_1] &= \cos\omega t\left(1\cdot\cos\omega t - 0\right) - 0 + \sin\omega t\left(0 - 1\cdot\left(-\sin\omega t\right)\right) = 1 \quad &\text{(expansion along the first row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\omega t + \sin^2\omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{13} = -\cos\omega t\sin\omega t + \sin\omega t\cos\omega t = 0 \quad &\text{(rows 1 and 3; row 2 is the unit row of $\mathbf j$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\omega t & 0 & \sin\omega t \cr 0 & 1 & 0 \cr -\sin\omega t & 0 & \cos\omega t \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless direction cosines; $[\omega t] = [\mathrm{T^{-1}}][\mathrm{T}] = [1]$
> **Meaning:** the columns are $\mathbf i_1$, $\mathbf j$, $\mathbf k_1$ written in $\mathcal B_0$; for zero $\omega$ the matrix is the identity and the circumference stays in the plane $Oxy$.

> [!derivation] Polar basis in the plane: angle from the downward vertical
> **Law:** elementary rotation about the third axis, with the angle related to the usual polar angle
> **Source:** Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24; Notes.pdf, Sec. 4.7
>
> View along $\mathbf k_1$, with $\mathbf i_1$ to the right and $\mathbf j$ up: $\mathbf k_1$, the cross product of $\mathbf i_1$ and $\mathbf j$, points out of the paper (⊙), and positive angles are counterclockwise. The angle $\theta$ is measured from the downward vertical, minus $\mathbf j$, so the usual polar angle of $OP$, measured from $\mathbf i_1$, is $\theta - \pi/2$, and $\mathbf e_R$ is Notes.pdf, Eq. 1.20 with that angle. The right triangle of $OP$ has hypotenuse $L$, the horizontal leg $L\sin\theta$ (opposite to $\theta$, along $\mathbf i_1$) and the vertical leg $L\cos\theta$ (adjacent to $\theta$, along minus $\mathbf j$): this is why $\mathbf e_R$ has a minus sign on $\mathbf j$. The vector $\mathbf e_\theta$ is $\mathbf e_R$ turned by a quarter turn counterclockwise.
>
> $$\begin{aligned}
> \cos\left(\theta - \tfrac{\pi}{2}\right) &= \cos\theta\cos\tfrac{\pi}{2} + \sin\theta\sin\tfrac{\pi}{2} = \sin\theta \quad &\text{(cosine of a difference)} \\
> \sin\left(\theta - \tfrac{\pi}{2}\right) &= \sin\theta\cos\tfrac{\pi}{2} - \cos\theta\sin\tfrac{\pi}{2} = -\cos\theta \quad &\text{(sine of a difference)} \\
> \mathbf e_R &= \sin\theta\,\mathbf i_1 - \cos\theta\,\mathbf j \quad &\text{(opposite leg along $\mathbf i_1$, adjacent leg along $-\mathbf j$, over $L$)} \\
> \mathbf e_\theta &= \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j \quad &\text{($\mathbf e_R$ turned by $\pi/2$ counterclockwise)} \\
> \mathbf e_R\times\mathbf e_\theta &= \sin^2\theta\,\mathbf i_1\times\mathbf j - \cos^2\theta\,\mathbf j\times\mathbf i_1 = \left(\sin^2\theta + \cos^2\theta\right)\mathbf k_1 = \mathbf k_1 \quad &\text{(right-handed)} \\
> \det[{}_1R_2] &= 1\cdot\left(\sin\theta\cdot\sin\theta - \cos\theta\cdot\left(-\cos\theta\right)\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_1R_2][{}_1R_2]^T\right)_{12} &= -\sin\theta\cos\theta + \cos\theta\sin\theta = 0, \quad \left([{}_1R_2][{}_1R_2]^T\right)_{11} = \sin^2\theta + \cos^2\theta = 1 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_2] = \begin{pmatrix} \sin\theta & \cos\theta & 0 \cr -\cos\theta & \sin\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \mathbf i_1 = \sin\theta\,\mathbf e_R + \cos\theta\,\mathbf e_\theta, \quad \mathbf j = -\cos\theta\,\mathbf e_R + \sin\theta\,\mathbf e_\theta}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** at the lowest point $\mathbf e_R$ is minus $\mathbf j$ and $\mathbf e_\theta$ is $\mathbf i_1$; the inverse relations, read from the rows, are used to project the weight.

> [!derivation] Position vector of the particle
> **Law:** position vector of a point on a circumference of centre O
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 4.33
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} = L\,\mathbf e_R \quad &\text{(both constraints substituted: radius $L$, in the plane)} \\
> &= L\sin\theta\,\mathbf i_1 - L\cos\theta\,\mathbf j \quad &\text{(legs of the right triangle)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = L\,\mathbf e_R = L\sin\theta\,\mathbf i_1 - L\cos\theta\,\mathbf j}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** one coordinate $\theta$ fixes the particle while it is in contact; the height of $P$ above $O$ is $-L\cos\theta$.

### Kinematics

> [!derivation] Derivatives of the unit vectors
> **Law:** derivative of a unit vector turning about a fixed axis; chain and product rules
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26
>
> $$\begin{aligned}
> \dot{\mathbf i}_2 &= \omega\,\mathbf j\times\mathbf i_1 = -\omega\,\mathbf k_1, \quad \dot{\mathbf k}_2 = \omega\,\mathbf j\times\mathbf k_1 = \omega\,\mathbf i_1, \quad \dot{\mathbf j} = \mathbf 0 \quad &\text{($\mathcal B_1$ turns about $\mathbf j$ at the rate $\omega$; $\mathbf j\times\mathbf i_1 = -\mathbf k_1$, $\mathbf j\times\mathbf k_1 = \mathbf i_1$)} \\
> \dot{\mathbf e}_R &= \cos\theta\,\dot\theta\,\mathbf i_1 + \sin\theta\,\dot{\mathbf i}_2 + \sin\theta\,\dot\theta\,\mathbf j \quad &\text{(product rule; chain rule on $\sin\theta$, $-\cos\theta$)} \\
> &= \dot\theta\,\mathbf e_\theta - \omega\sin\theta\,\mathbf k_1 \quad &\text{(grouped with $\mathbf e_\theta$)} \\
> \dot{\mathbf e}_\theta &= -\sin\theta\,\dot\theta\,\mathbf i_1 + \cos\theta\,\dot{\mathbf i}_2 + \cos\theta\,\dot\theta\,\mathbf j = -\dot\theta\,\mathbf e_R - \omega\cos\theta\,\mathbf k_1 \quad &\text{(same rules)} \\
> \dot{\mathbf k}_2 &= \omega\left(\sin\theta\,\mathbf e_R + \cos\theta\,\mathbf e_\theta\right) \quad &\text{($\mathbf i_1$ written in $\mathcal B_2$)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_R = \dot\theta\,\mathbf e_\theta - \omega\sin\theta\,\mathbf k_1, \quad \dot{\mathbf e}_\theta = -\dot\theta\,\mathbf e_R - \omega\cos\theta\,\mathbf k_1, \quad \dot{\mathbf k}_2 = \omega\left(\sin\theta\,\mathbf e_R + \cos\theta\,\mathbf e_\theta\right)}$$
>
> **Units:** $[\dot\theta] = [\omega] = [\mathrm{T^{-1}}]$
> **Meaning:** besides turning with $\theta$ inside the plane, the polar vectors are dragged out of the plane by the rotation of the circumference.

> [!derivation] Velocity and acceleration of the particle
> **Law:** time derivatives of the position vector in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Eq. 4.34; Notes.pdf, Eq. 4.35
>
> $$\begin{aligned}
> \mathbf v_0^P &= L\,\dot{\mathbf e}_R = L\dot\theta\,\mathbf e_\theta - L\omega\sin\theta\,\mathbf k_1 \quad &\text{($L$ constant)} \\
> \mathbf a_0^P &= L\ddot\theta\,\mathbf e_\theta + L\dot\theta\,\dot{\mathbf e}_\theta - L\omega\cos\theta\,\dot\theta\,\mathbf k_1 - L\omega\sin\theta\,\dot{\mathbf k}_2 \quad &\text{(product rule; $\omega$ constant; chain rule on $\sin\theta$)} \\
> &= L\ddot\theta\,\mathbf e_\theta - L\dot\theta^2\,\mathbf e_R - 2L\omega\dot\theta\cos\theta\,\mathbf k_1 - L\omega^2\sin\theta\left(\sin\theta\,\mathbf e_R + \cos\theta\,\mathbf e_\theta\right) \quad &\text{(derivatives of the unit vectors)} \\
> &= -L\left(\dot\theta^2 + \omega^2\sin^2\theta\right)\mathbf e_R + L\left(\ddot\theta - \omega^2\sin\theta\cos\theta\right)\mathbf e_\theta - 2L\omega\dot\theta\cos\theta\,\mathbf k_1 \quad &\text{(grouped)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = L\dot\theta\,\mathbf e_\theta - L\omega\sin\theta\,\mathbf k_1, \quad \mathbf a_0^P = -L\left(\dot\theta^2 + \omega^2\sin^2\theta\right)\mathbf e_R + L\left(\ddot\theta - \omega^2\sin\theta\cos\theta\right)\mathbf e_\theta - 2L\omega\dot\theta\cos\theta\,\mathbf k_1}$$
>
> **Units:** $[L\dot\theta] = [L\omega] = [\mathrm{L\,T^{-1}}]$; every acceleration term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** for zero $\omega$ these are Notes.pdf, Eq. 4.34 and Eq. 4.35; with rotation the particle is also carried round the vertical axis on a circle of radius $L\sin\theta$.

### Forces and Equations of Motion

The free-body diagram shows the weight, the reaction of the circumference towards $O$ and the reaction of the turning plane, normal to it. The frame $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p23-fbd.svg]]

> [!derivation] Newton's second law with all the reactions, projected on the polar basis
> **Law:** Newton's second law in an inertial frame with the constraint forces of a curve; tangent projection free of reactions
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.36; Notes.pdf, Eq. 6.13; Notes.pdf, Eq. 6.16
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -mg\,\mathbf j - N\,\mathbf e_R + N_b\,\mathbf k_1 \quad &\text{(weight and the two reaction components; unknowns $\theta$, $N$, $N_b$)} \\
> -mg\,\mathbf j &= mg\cos\theta\,\mathbf e_R - mg\sin\theta\,\mathbf e_\theta \quad &\text{($\mathbf j$ in $\mathcal B_2$, second row of $[{}_1R_2]$)} \\
> \mathbf e_\theta:\ mL\left(\ddot\theta - \omega^2\sin\theta\cos\theta\right) &= -mg\sin\theta \quad &\text{(tangent: no reaction)} \\
> \mathbf e_R:\ -mL\left(\dot\theta^2 + \omega^2\sin^2\theta\right) &= mg\cos\theta - N \quad &\text{(normal in the plane)} \\
> \mathbf k_1:\ -2mL\omega\dot\theta\cos\theta &= N_b \quad &\text{(normal to the plane)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta + \left(\frac{g}{L} - \omega^2\cos\theta\right)\sin\theta = 0, \quad N = mL\left(\dot\theta^2 + \omega^2\sin^2\theta\right) + mg\cos\theta, \quad N_b = -2mL\omega\dot\theta\cos\theta}$$
>
> **Units:** $[g/L] = [\omega^2] = [\mathrm{T^{-2}}]$, as $[\ddot\theta]$; $[N] = [N_b] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** these are the new equations of motion asked for the turning circumference; for zero $\omega$ they reduce to the pendulum of Notes.pdf, Eq. 4.37 and Eq. 4.38 (with $N$ in the role of the tension) and the plane exerts no force (Eq. 4.37 is printed with $+F_t$; with the tension $-F_t\,\mathbf e_R$ of the notes the term is $-F_t$, as $-N$ here).

#### Fixed circumference

> [!derivation] Energy integral derived from the pendulum equation
> **Law:** the tangent equation multiplied by the angular rate is an exact derivative; Barrow's rule
> **Source:** Notes.pdf, Eq. 4.39; Notes.pdf, Eq. 4.42; Notes.pdf, Eq. 6.12
>
> $$\begin{aligned}
> \dot\theta\ddot\theta + \frac{g}{L}\sin\theta\,\dot\theta &= 0 \quad &\text{(zero $\omega$; equation times $\dot\theta$)} \\
> \frac{d}{dt}\left(\tfrac12\dot\theta^2\right) &= \dot\theta\ddot\theta, \quad \frac{d}{dt}\left(-\frac{g}{L}\cos\theta\right) = \frac{g}{L}\sin\theta\,\dot\theta \quad &\text{(chain rule)} \\
> \left[\tfrac12\dot\theta^2 - \frac{g}{L}\cos\theta\right]_0^t &= 0 \quad &\text{(Barrow's rule between $0$ and $t$)} \\
> \tfrac12\dot\theta^2 - \frac{g}{L}\cos\theta &= \frac{v_0^2}{2L^2} - \frac{g}{L} \quad &\text{($\theta(0) = 0$, $\dot\theta(0) = v_0/L$)} \\
> L^2\dot\theta^2 &= v_0^2 - 2gL\left(1 - \cos\theta\right) \quad &\text{(times $2L^2$)}
> \end{aligned}$$
>
> $$\boxed{v^2(\theta) = L^2\dot\theta^2 = v_0^2 - 2gL\left(1 - \cos\theta\right)}$$
>
> **Units:** every term $[\mathrm{L^2\,T^{-2}}]$
> **Meaning:** the mechanical energy is conserved: the reactions of the fixed smooth circumference are normal to the velocity and do no work; the speed falls as the particle rises.

> [!derivation] Motion reduced to a quadrature
> **Law:** separation of variables; Barrow's rule
> **Source:** Notes.pdf, Eq. 4.44
>
> $$\begin{aligned}
> \frac{d\theta}{dt} &= \frac{1}{L}\sqrt{v_0^2 - 2gL\left(1 - \cos\theta\right)} \quad &\text{(energy integral, $\dot\theta \gt 0$ after the push)} \\
> \int_0^{\theta}\frac{L\,d\theta'}{\sqrt{v_0^2 - 2gL\left(1 - \cos\theta'\right)}} &= \int_0^t dt' = \left[t'\right]_0^t = t \quad &\text{(separation of variables; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{t(\theta) = \int_0^{\theta}\frac{L\,d\theta'}{\sqrt{v_0^2 - 2gL\left(1 - \cos\theta'\right)}}}$$
>
> **Units:** $[L\,d\theta/v] = [\mathrm{L}]/[\mathrm{L\,T^{-1}}] = [\mathrm{T}]$
> **Meaning:** valid while the particle is in contact and moves forward; the denominator vanishes at a turning point and the reaction formula tells whether contact is lost first.

> [!derivation] Reaction of the circumference and the point where it vanishes
> **Law:** the normal projection with the energy integral; separation from a unilateral constraint when the reaction vanishes
> **Source:** Notes.pdf, Eq. 4.37; Notes.pdf, Sec. 6.4; [Lecture 3, Slide 21]
>
> $$\begin{aligned}
> N &= mL\dot\theta^2 + mg\cos\theta = \frac{m}{L}\left[v_0^2 - 2gL\left(1 - \cos\theta\right)\right] + mg\cos\theta \quad &\text{(zero $\omega$; energy integral)} \\
> &= \frac{m v_0^2}{L} - mg\left(2 - 3\cos\theta\right) \quad &\text{(terms in $mg$ collected)} \\
> \frac{dN}{d\theta} &= -3mg\sin\theta \lt 0 \ \text{for } 0 \lt \theta \lt \pi \quad &\text{(the reaction decreases as the particle rises)} \\
> N(\theta_d) &= 0 \iff \cos\theta_d = \frac{2gL - v_0^2}{3gL} \quad &\text{(separation condition)} \\
> v^2(\theta_d) &= v_0^2 - 2gL + 2gL\,\frac{2gL - v_0^2}{3gL} = \frac{v_0^2 - 2gL}{3} \quad &\text{(energy integral at $\theta_d$)}
> \end{aligned}$$
>
> $$\boxed{N(\theta) = \frac{m v_0^2}{L} - mg\left(2 - 3\cos\theta\right), \qquad \cos\theta_d = \frac{2gL - v_0^2}{3gL}}$$
>
> **Units:** $[m v_0^2/L] = [mg] = [\mathrm{M\,L\,T^{-2}}]$; $\cos\theta_d$ dimensionless: $[gL] = [v_0^2] = [\mathrm{L^2\,T^{-2}}]$
> **Meaning:** contact is lost where the inward reaction would have to become a pull; it can only happen in the upper half, where the weight has an inward component (Eq. 4.37 is printed with $+F_t$; with the tension $-F_t\,\mathbf e_R$ of the notes the term is $-F_t$, as $-N$ here).

> [!derivation] Is the separation point reached? The three regimes
> **Law:** the particle reaches a point only if the speed squared stays positive up to it; sign of the reaction
> **Source:** Notes.pdf, Eq. 4.43; Notes.pdf, Sec. 6.4
>
> The speed vanishes at the angle with $\cos\theta_\ast = 1 - v_0^2/(2gL)$ (energy integral equal to zero).
>
> $$\begin{aligned}
> v_0^2 \le 2gL &\Rightarrow \cos\theta_\ast \ge 0, \quad N(\theta_\ast) = 0 + mg\cos\theta_\ast \ge 0 \quad &\text{(the particle stops in the lower half while still pressed)} \\
> 2gL \lt v_0^2 \lt 5gL &\Rightarrow -1 \lt \cos\theta_d \lt 0, \quad v^2(\theta_d) = \frac{v_0^2 - 2gL}{3} \gt 0 \quad &\text{(separation in the upper half, reached with speed)} \\
> v_0^2 \ge 5gL &\Rightarrow N(\pi) = \frac{m v_0^2}{L} - 5mg \ge 0, \quad N(\theta) \ge N(\pi) \quad &\text{(the reaction never vanishes: complete turns)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{ll} v_0 \le \sqrt{2gL}: & \text{oscillation in the lower half, } \theta_d \text{ never reached} \cr \sqrt{2gL} \lt v_0 \lt \sqrt{5gL}: & \text{the particle leaves at } \theta_d = \arccos\dfrac{2gL - v_0^2}{3gL} \in \left(\tfrac{\pi}{2}, \pi\right) \cr v_0 \ge \sqrt{5gL}: & \text{complete loops, never leaves} \end{array}}$$
>
> **Units:** $[\sqrt{gL}] = [\mathrm{L\,T^{-1}}]$, a speed
> **Meaning:** a small push gives the classical pendulum; a medium push lifts the particle above the horizontal diameter, where it falls off the circumference and continues as a projectile under gravity alone until it meets the circumference again; only a push of at least $\sqrt{5gL}$ keeps it in contact round the top.

#### Turning circumference

> [!derivation] First integral of the turning case and the work of the plane
> **Law:** the tangent equation multiplied by the angular rate (chain rule); power of a time-dependent constraint
> **Source:** Notes.pdf, Sec. 6.4; [Lecture 3, Slide 21]; Notes.pdf, Eq. 4.11
>
> $$\begin{aligned}
> \dot\theta\ddot\theta + \frac{g}{L}\sin\theta\,\dot\theta - \omega^2\sin\theta\cos\theta\,\dot\theta &= 0 \quad &\text{(equation of motion times $\dot\theta$)} \\
> \frac{d}{dt}\left(-\tfrac12\omega^2\sin^2\theta\right) &= -\omega^2\sin\theta\cos\theta\,\dot\theta \quad &\text{(chain rule)} \\
> \left[\tfrac12\dot\theta^2 - \frac{g}{L}\cos\theta - \tfrac12\omega^2\sin^2\theta\right]_0^t &= 0 \quad &\text{(sum of exact derivatives; Barrow's rule)} \\
> \mathbf N\cdot\mathbf v_0^P &= N_b\,\mathbf k_1\cdot\left(-L\omega\sin\theta\,\mathbf k_1\right) = 2mL^2\omega^2\dot\theta\sin\theta\cos\theta \quad &\text{(power of the reaction: only the plane works)}
> \end{aligned}$$
>
> $$\boxed{\tfrac12\dot\theta^2 - \frac{g}{L}\cos\theta - \tfrac12\omega^2\sin^2\theta = \text{const}, \qquad \mathbf N\cdot\mathbf v_0^P = 2mL^2\omega^2\dot\theta\sin\theta\cos\theta \ne 0}$$
>
> **Units:** first integral $[\mathrm{T^{-2}}]$ in every term; power $[\mathrm{M\,L^2\,T^{-3}}]$
> **Meaning:** the turning plane is a rheonomic constraint and does work, so the mechanical energy in $S_0$ is not conserved; the conserved quantity above is a different one, read off the equation of motion.

> [!derivation] Equilibrium positions on the turning circumference
> **Law:** equilibrium: the coordinate stays constant, so its rate and acceleration vanish in the equation of motion; admissibility by the sign of the unilateral reaction
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6; Notes.pdf, Sec. 6.4
>
> $$\begin{aligned}
> \left(\frac{g}{L} - \omega^2\cos\theta_e\right)\sin\theta_e &= 0 \quad &\text{(constant $\theta$: $\dot\theta = \ddot\theta = 0$)} \\
> \sin\theta_e = 0 &\Rightarrow \theta_e = 0 \ \text{or} \ \theta_e = \pi \quad &\text{(lowest and highest points)} \\
> \cos\theta_e = \frac{g}{\omega^2 L} &\Rightarrow \theta_e = \pm\arccos\frac{g}{\omega^2 L}, \ \text{only if } \omega^2 \gt \frac{g}{L} \quad &\text{(a cosine cannot exceed 1; at equality the two roots merge with $\theta_e = 0$)} \\
> N(0) &= mg \gt 0, \quad N(\pi) = -mg \lt 0 \quad &\text{(reaction at rest: $N = mL\omega^2\sin^2\theta_e + mg\cos\theta_e$)} \\
> N(\theta_e) &= mL\omega^2\sin^2\theta_e + \frac{mg^2}{\omega^2 L} \gt 0, \quad N_b = 0 \quad &\text{(off-axis positions, $\dot\theta = 0$)}
> \end{aligned}$$
>
> $$\boxed{\theta_e = 0 \ \text{always}; \quad \theta_e = \pm\arccos\frac{g}{\omega^2 L} \ \text{if } \omega^2 \gt \frac{g}{L}; \quad \theta_e = \pi \ \text{excluded (it needs a pull)}}$$
>
> **Units:** $[g/(\omega^2 L)] = [\mathrm{L\,T^{-2}}]/([\mathrm{T^{-2}}][\mathrm{L}]) = [1]$; $[N(\theta_e)] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** above the critical rate $\sqrt{g/L}$ the particle can ride at rest relative to the circumference on a horizontal circle of radius $L\sin\theta_e$, where the inward reaction and the weight give the centripetal force; the top would be an equilibrium only for a bead threaded on a wire, not for the inside of the circumference.

> [!derivation] Stability of the equilibria
> **Law:** linearisation of the equation of motion about an equilibrium
> **Source:** Notes.pdf, Sec. 4.6; Notes.pdf, Eq. 5.6
>
> Write the equation as the second derivative of $\theta$ equal to $F(\theta)$, with $F(\theta) = -(g/L - \omega^2\cos\theta)\sin\theta$. A small deviation $\delta$ obeys the second derivative of $\delta$ equal to $F'(\theta_e)\,\delta$: stable when $F'(\theta_e)$ is negative.
>
> $$\begin{aligned}
> F(\theta) &= -\frac{g}{L}\sin\theta + \frac{\omega^2}{2}\sin 2\theta \quad &\text{($\sin\theta\cos\theta = \tfrac12\sin 2\theta$)} \\
> F'(\theta) &= -\frac{g}{L}\cos\theta + \omega^2\cos 2\theta \quad &\text{(chain rule on $\sin 2\theta$)} \\
> F'(0) &= \omega^2 - \frac{g}{L} \quad &\text{(lowest point)} \\
> F'(\theta_e) &= -\omega^2\cos^2\theta_e + \omega^2\left(2\cos^2\theta_e - 1\right) = -\omega^2\sin^2\theta_e \quad &\text{($g/L = \omega^2\cos\theta_e$; $\cos 2\theta = 2\cos^2\theta - 1$)}
> \end{aligned}$$
>
> $$\boxed{\theta_e = 0 \ \text{stable if } \omega^2 \lt \frac{g}{L},\ \text{unstable if } \omega^2 \gt \frac{g}{L}; \qquad \theta_e = \pm\arccos\frac{g}{\omega^2L} \ \text{stable}}$$
>
> **Units:** $[F'] = [\mathrm{T^{-2}}]$
> **Meaning:** when the rate exceeds $\sqrt{g/L}$ the lowest point loses its stability and the particle settles on one of the two symmetric off-axis positions, which approach the horizontal diameter as the rate grows.

### Answers and Checks

| Part of the statement | Answer |
| :--- | :--- |
| Motion, fixed circumference | $\ddot\theta + (g/L)\sin\theta = 0$; $v^2 = v_0^2 - 2gL(1 - \cos\theta)$; $t = \int_0^\theta L\,d\theta'/\sqrt{v_0^2 - 2gL(1 - \cos\theta')}$; reaction $N = mv_0^2/L - mg(2 - 3\cos\theta)$ towards $O$ |
| Point where it leaves the circumference | $\cos\theta_d = (2gL - v_0^2)/(3gL)$, angle from the lowest point |
| Is it reached? | no if $v_0 \le \sqrt{2gL}$ (oscillation); yes if $\sqrt{2gL} \lt v_0 \lt \sqrt{5gL}$, with $\theta_d$ between $\pi/2$ and $\pi$ and speed $v^2 = (v_0^2 - 2gL)/3$ there; no if $v_0 \ge \sqrt{5gL}$ (complete loops) |
| Equations of motion, turning circumference | $\ddot\theta + (g/L - \omega^2\cos\theta)\sin\theta = 0$; $N = mL(\dot\theta^2 + \omega^2\sin^2\theta) + mg\cos\theta$; $N_b = -2mL\omega\dot\theta\cos\theta$ along $\mathbf k_1$ |
| Equilibrium positions | $\theta_e = 0$ (stable if $\omega^2 \lt g/L$); $\theta_e = \pm\arccos(g/(\omega^2 L))$ if $\omega^2 \gt g/L$ (stable); $\theta_e = \pi$ only for a bilateral constraint, excluded here |

**Check against the official key:** Problems.pdf, p. 73 lists item 23 with no answer, so there is no key to compare with. Independent checks: for zero $\omega$ the equations are those of Notes.pdf, Sec. 4.7; and the separation angle lies between the boundaries computed in the limiting cases below.

> [!derivation] Limiting cases of the separation point
> **Law:** the separation formula at the boundaries of its regime
> **Source:** Notes.pdf, Sec. 6.4
>
> $$\begin{aligned}
> v_0^2 \to 2gL &\Rightarrow \cos\theta_d \to 0,\ \theta_d \to \tfrac{\pi}{2},\ v^2(\theta_d) \to 0 \quad &\text{(arrives at the horizontal diameter at rest, with zero reaction)} \\
> v_0^2 \to 5gL &\Rightarrow \cos\theta_d \to -1,\ \theta_d \to \pi,\ v^2(\theta_d) \to gL \quad &\text{(at the top the weight alone gives the centripetal acceleration $v^2/L = g$)}
> \end{aligned}$$
>
> $$\boxed{\theta_d \in \left(\tfrac{\pi}{2}, \pi\right) \ \text{moves continuously from the horizontal diameter to the top}}$$
>
> **Units:** $[v^2] = [gL] = [\mathrm{L^2\,T^{-2}}]$
> **Meaning:** the three regimes join continuously, and at the top the critical speed is the classical $\sqrt{gL}$ of a loop.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Particle inside the circumference, fixed or turning about the vertical diameter (Problem 23)", "intro": "The statement gives no numbers: sample values L = 1 m, g = 9.81 m/s², push v0 = 6 m/s (between √(2gL) and √(5gL), so the particle leaves the circumference) and, for the second question, ω = 4 rad/s (above the critical rate √(g/L)). The vertical k0 of the view is the vertical j of the solution, and the hoop turns about it with the frame slider ψ = ωt; at ψ = 0 the plane of the circumference is the plane of the solution's figure. The slider θ is the angle from the lowest point; the default θ = 0 is the start of the statement, and the relative velocity arrow is the push v0. The readouts marked fixed belong to the circumference at rest (ignore the drag velocity and Coriolis arrows for them); those marked turning are the relative equilibria of the second question. Set θ near θ_d to see the reaction of the fixed case vanish, or near θ_e to see the relative acceleration vanish.", "params": {"wire": "hoop", "R": 1.0, "e": 0, "hgt": 0, "Omega": 4.0, "qdot": 6.0, "extent": 1.6, "g": 9.81, "L": 1.0, "v0": 6.0}, "defaults": {"psi": 0, "q": 0}, "sliders": {"psi": {"label": "Angle of the plane ωt"}, "q": {"label": "Angle θ from the lowest point"}}, "readouts": [{"label": "(fixed) v² = v0² − 2gL(1 − cos θ)", "expr": "v0^2 - 2*g*L*(1 - cos(q))", "unit": "m²/s²", "digits": 4}, {"label": "(fixed) Reaction N/m = v0²/L − g(2 − 3 cos θ)", "expr": "v0^2/L - g*(2 - 3*cos(q))", "unit": "m/s²", "digits": 4}, {"label": "(fixed) Separation angle θ_d = arccos((2gL − v0²)/(3gL))", "expr": "deg(acos((2*g*L - v0^2)/(3*g*L)))", "unit": "deg", "digits": 2}, {"label": "(fixed) Speed squared at θ_d, (v0² − 2gL)/3", "expr": "(v0^2 - 2*g*L)/3", "unit": "m²/s²", "digits": 4}, {"label": "Threshold √(2gL): oscillation below it", "expr": "sqrt(2*g*L)", "unit": "m/s", "digits": 4}, {"label": "Threshold √(5gL): complete loops above it", "expr": "sqrt(5*g*L)", "unit": "m/s", "digits": 4}, {"label": "(turning) θ̈ at relative rest, −(g/L − ω² cos θ) sin θ", "expr": "-(g/L - Omega^2*cos(q))*sin(q)", "unit": "rad/s²", "digits": 4}, {"label": "(turning) Reaction at relative rest N/m = Lω² sin²θ + g cos θ", "expr": "L*Omega^2*sin(q)^2 + g*cos(q)", "unit": "m/s²", "digits": 4}, {"label": "(turning) Off-axis equilibrium θ_e = arccos(g/(ω²L))", "expr": "deg(acos(g/(Omega^2*L)))", "unit": "deg", "digits": 2}, {"label": "(turning) Critical rate √(g/L)", "expr": "sqrt(g/L)", "unit": "rad/s", "digits": 4}]}

---

