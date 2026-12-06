---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-09
title: "Problem 09: Artificial Gravity in a Rotating Cylinder (2001: A Space Odyssey)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 09: Artificial Gravity in a Rotating Cylinder (2001: A Space Odyssey)"
heading_solution: "Problem 09: Artificial Gravity in a Rotating Cylinder (2001: A Space Odyssey)"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 09: Artificial Gravity in a Rotating Cylinder (2001: A Space Odyssey)

## Statement

In "2001: A Space Odyssey" an idea to obtain artificial gravity in a spaceship was presented. It consists of a cylinder rotating at constant angular velocity around its axis. The astronauts would live in the inner surface of the cylinder and the centrifugal force would act as artificial gravity.

* **(a)** If the cylinder has radius $R$, determine the angular velocity $\omega$ required to obtain a given level artificial gravity $g$. Consider $R = 10$ m and $g = 9.81$ m/s$^2$ for a particular case.
* **(b)** An astronaut runs inside the surface of the cylinder with a constant speed $u$ with respect to the cylinder. Determine the artificial gravity that she feels (neglect the height of the astronaut $h$ with respect to the radius of the cylinder $R$, $h \ll R$).
* **(c)** What is the condition for her to feel no artificial gravity at all?

---


## Solution

### Reference Frames, Bases and Coordinates

A cylindrical spaceship of radius $R$ spins with constant angular velocity $\omega$ about its axis, and the astronauts live on its inner surface, where the centrifugal force plays the part of gravity (Problems.pdf, p. 8). The statement asks for the spin rate that gives the artificial gravity $g$ (with $R$ of 10 m and $g$ of 9.81 m/s$^2$), for the artificial gravity felt by an astronaut running on the surface with the constant speed $u$ relative to the cylinder, and for the condition to feel none. What the astronaut feels is defined in the frame of the hull, so the solution works in that frame with the inertia forces of Notes.pdf, Sec. 4.9, after deriving the composition of motions of Notes.pdf, Sec. 3.2.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $O$ on the axis of the cylinder, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$ with $\mathbf k_0$ along the axis (Notes.pdf, Eq. 2.1) |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$ fixed to the hull, $\mathcal B_1 = \{\mathbf i_1, \mathbf j_1, \mathbf k_1\}$, $\mathbf k_1 = \mathbf k_0$; it coincides with $S_0$ at the initial instant and turns by $\omega t$ |
| Cylindrical basis (in $S_1$) | $\mathcal B_2 = \{\mathbf e_r, \mathbf e_\theta, \mathbf k_1\}$ at the astronaut: $\mathbf e_r$ from the axis to the floor, $\mathbf e_\theta$ along the floor in the sense of rotation, $\mathbf k_1$ along the axis |
| Coordinates | $\varphi$, the azimuth of the astronaut in $S_1$, measured from $\mathbf i_1$ about $\mathbf k_1$; $z$, her position along the axis |
| Constraint | she stays on the floor: distance $R$ from the axis |
| Degrees of freedom | 3 minus 1: 2, $\varphi$ and $z$, both prescribed by her running |
| Running velocity | $u_\theta = R\dot\varphi$ (along $\mathbf e_\theta$, positive in the sense of rotation) and $u_z = \dot z$ (along the axis), constant; $\gamma$ is the angle between the running direction and $\mathbf e_\theta$, so that $u_\theta = u\cos\gamma$ and $u_z = u\sin\gamma$ |
| Data | $R$ [m] (10 m), $g$ [m s$^{-2}$] (9.81 m s$^{-2}$), $u$ [m s$^{-1}$], $m$ [kg] the mass of the astronaut |
| Unknowns | (a) $\omega$ [rad s$^{-1}$]; (b) and (c) the floor force $\mathbf N$ [N] and the artificial gravity it means |
| Applied forces | none other than the floor: no external gravity (deep space) |
| Constraint force | the total force of the floor on her feet, $\mathbf N$ (normal part and any friction) |
| Inertia forces (in $S_1$) | of the origin, Euler, centrifugal and Coriolis (Notes.pdf, Eq. 4.62) |
| Artificial gravity | what she feels as weight is the force she must receive from the floor: $g_{art}$ is the magnitude of $\mathbf N$ per unit mass, felt in the direction opposite to $\mathbf N$ (the reading of a scale under her feet). Another reading, the sum of the inertia forces per unit mass, $\omega^2R + 2\omega u\cos\gamma$, would vanish at the circumferential running speed $-\omega R/2$; it is rejected because there the floor still pushes her with $m u_\theta^2/R$, so a scale would not read zero |
| Hypotheses | $\omega$ constant; $O$ fixed in an inertial frame; her height $h$ is negligible against $R$ (statement), so she is a point particle at the distance $R$ from the axis; the running is uniform (constant components) |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p09-cross-section.svg]]

> [!derivation] Basis of the hull: rotation by omega t about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> Cross-section seen along the axis, $\mathbf k_0$ out of the paper (⊙) because it is the cross product of $\mathbf i_0$ (to the right) and $\mathbf j_0$ (up); a positive $\omega$ turns the hull counterclockwise. $\mathbf i_1$ is $\mathbf i_0$ turned by $\omega t$: hypotenuse 1, adjacent leg $\cos\omega t$ along $\mathbf i_0$, opposite leg $\sin\omega t$ along $\mathbf j_0$. $\mathbf j_1$ is $\mathbf j_0$ turned by the same angle: adjacent leg $\cos\omega t$ along $\mathbf j_0$, opposite leg $\sin\omega t$ along minus $\mathbf i_0$ (the upward vector turned counterclockwise leans to the left: the minus sign).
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
> **Meaning:** the hull axes follow the hull; seen from them the floor is at rest.

> [!derivation] Cylindrical basis at the astronaut and her position vector
> **Law:** elementary rotation by the azimuth about the axis; position vector as a sum of segments
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.24; Notes.pdf, Eq. 2.28; Notes.pdf, Eq. 3.16
>
> Same view along the axis (⊙). $\mathbf e_r$ is $\mathbf i_1$ turned by $\varphi$: hypotenuse 1, adjacent leg $\cos\varphi$ along $\mathbf i_1$, opposite leg $\sin\varphi$ along $\mathbf j_1$. $\mathbf e_\theta$ is $\mathbf j_1$ turned by $\varphi$: adjacent leg $\cos\varphi$ along $\mathbf j_1$, opposite leg $\sin\varphi$ along minus $\mathbf i_1$ (the minus sign, for the same reason). From $O$ we go along the axis to the cross-section of the astronaut and then out along the radius to the floor.
>
> $$\begin{aligned}
> \mathbf e_r &= \cos\varphi\,\mathbf i_1 + \sin\varphi\,\mathbf j_1, \quad \mathbf e_\theta = -\sin\varphi\,\mathbf i_1 + \cos\varphi\,\mathbf j_1 \quad &\text{(right triangles of the shaded figure)} \\
> \det[{}_1R_2] &= \cos^2\varphi + \sin^2\varphi = 1, \quad \mathbf e_r\cdot\mathbf e_\theta = -\cos\varphi\sin\varphi + \sin\varphi\cos\varphi = 0 \quad &\text{(checks of the rotation)} \\
> \mathbf r_0^O &= \mathbf 0 \quad &\text{(the origin of $S_1$ is the fixed point $O$)} \\
> \mathbf r_0^P &= \mathbf r_1^P = z\,\mathbf k_1 + R\,\mathbf e_r \quad &\text{(along the axis, then radially to the floor)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = \mathbf r_1^P = R\,\mathbf e_r + z\,\mathbf k_1, \qquad \mathbf e_r = \cos\varphi\,\mathbf i_1 + \sin\varphi\,\mathbf j_1, \qquad \mathbf e_\theta = -\sin\varphi\,\mathbf i_1 + \cos\varphi\,\mathbf j_1}$$
>
> **Units:** $[R] = [z] = [\mathrm{L}]$
> **Meaning:** the part of the position normal to the spin axis is $R\,\mathbf e_r$, the same for every cross-section: every point of the floor is at the distance $R$ from the axis.

![[attachments/EM-SOL/p09-running.svg]]

> [!derivation] Running direction on the floor
> **Law:** components of a vector from its right triangle in the plane tangent to the floor
> **Source:** Notes.pdf, Eq. 2.24; Problems.pdf, p. 8
>
> The tangent plane of the floor at the astronaut contains $\mathbf e_\theta$ (around the hull) and $\mathbf k_1$ (along it); the figure shows it from outside, with $\mathbf e_r$ out of the paper (⊙), since $\mathbf e_\theta\times\mathbf k_1 = \mathbf e_r$. The running velocity is the hypotenuse $u$ of a right triangle; its leg along $\mathbf e_\theta$ is adjacent to $\gamma$ and its leg along $\mathbf k_1$ is opposite.
>
> $$\begin{aligned}
> u_\theta &= R\dot\varphi = u\cos\gamma \quad &\text{(adjacent leg)} \\
> u_z &= \dot z = u\sin\gamma \quad &\text{(opposite leg)} \\
> u_\theta^2 + u_z^2 &= u^2\left(\cos^2\gamma + \sin^2\gamma\right) = u^2 \quad &\text{(Pythagorean identity: speed $u$)}
> \end{aligned}$$
>
> $$\boxed{u_\theta = u\cos\gamma, \qquad u_z = u\sin\gamma, \qquad \dot\varphi = \frac{u\cos\gamma}{R}}$$
>
> **Units:** $[u] = [\mathrm{L\,T^{-1}}]$; $[\dot\varphi] = [\mathrm{T^{-1}}]$
> **Meaning:** $\gamma$ zero is running around the hull in the sense of rotation, $\gamma$ equal to $\pi$ against it, and $\gamma$ equal to $\pi/2$ along the axis.

### Kinematics

> [!derivation] Derivatives of the unit vectors in each frame
> **Law:** derivative of a unit vector of a turning basis; chain rule
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \mathbf 0 \quad &\text{(simple rotation about the fixed $\mathbf k_0$; $\omega$ constant)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \omega\,\mathbf k_1\times\mathbf i_1 = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \omega\,\mathbf k_1\times\mathbf j_1 = -\omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \left.\frac{d\mathbf e_r}{dt}\right|_1 &= -\sin\varphi\,\dot\varphi\,\mathbf i_1 + \cos\varphi\,\dot\varphi\,\mathbf j_1 = \dot\varphi\,\mathbf e_\theta \quad &\text{(in $S_1$, $\mathbf i_1$ and $\mathbf j_1$ are constant; chain rule)} \\
> \left.\frac{d\mathbf e_\theta}{dt}\right|_1 &= -\cos\varphi\,\dot\varphi\,\mathbf i_1 - \sin\varphi\,\dot\varphi\,\mathbf j_1 = -\dot\varphi\,\mathbf e_r \quad &\text{(chain rule)} \\
> \left.\frac{d\mathbf e_r}{dt}\right|_0 &= \dot\varphi\,\mathbf e_\theta + \cos\varphi\,\omega\,\mathbf j_1 - \sin\varphi\,\omega\,\mathbf i_1 = \left(\dot\varphi + \omega\right)\mathbf e_\theta \quad &\text{(in $S_0$: also the derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> \left.\frac{d\mathbf e_\theta}{dt}\right|_0 &= -\dot\varphi\,\mathbf e_r - \sin\varphi\,\omega\,\mathbf j_1 - \cos\varphi\,\omega\,\mathbf i_1 = -\left(\dot\varphi + \omega\right)\mathbf e_r \quad &\text{(same)}
> \end{aligned}$$
>
> $$\boxed{\left.\frac{d\mathbf e_r}{dt}\right|_1 = \dot\varphi\,\mathbf e_\theta, \quad \left.\frac{d\mathbf e_r}{dt}\right|_0 = \left(\dot\varphi + \omega\right)\mathbf e_\theta, \quad \left.\frac{d\mathbf e_\theta}{dt}\right|_0 = -\left(\dot\varphi + \omega\right)\mathbf e_r}$$
>
> **Units:** $[\dot\varphi] = [\omega] = [\mathrm{T^{-1}}]$
> **Meaning:** seen from the hull the cylindrical basis turns with her running only; seen from inertial space it turns with her running plus the spin, which is the extra part $\boldsymbol\omega_{10}$ applied to each unit vector.

> [!derivation] Relative velocity and relative acceleration
> **Law:** time derivatives in $S_1$; product rule
> **Source:** Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24
>
> $$\begin{aligned}
> \mathbf v_1^P &= \left.\frac{d}{dt}\right|_1\left(R\,\mathbf e_r + z\,\mathbf k_1\right) = R\dot\varphi\,\mathbf e_\theta + \dot z\,\mathbf k_1 \quad &\text{(Eq. 3.19; $R$ constant, $\mathbf k_1$ fixed in $S_1$)} \\
> &= u_\theta\,\mathbf e_\theta + u_z\,\mathbf k_1 \quad &\text{(running velocity)} \\
> \mathbf a_1^P &= \dot u_\theta\,\mathbf e_\theta + u_\theta\left.\frac{d\mathbf e_\theta}{dt}\right|_1 + \dot u_z\,\mathbf k_1 \quad &\text{(Eq. 3.24; product rule)} \\
> &= -u_\theta\dot\varphi\,\mathbf e_r = -\frac{u_\theta^2}{R}\,\mathbf e_r \quad &\text{(constant components; $\dot\varphi = u_\theta/R$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_1^P = u_\theta\,\mathbf e_\theta + u_z\,\mathbf k_1, \qquad \mathbf a_1^P = -\frac{u_\theta^2}{R}\,\mathbf e_r}$$
>
> **Units:** $[u_\theta^2/R] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** in the hull she runs on a helix of radius $R$ (a circle when she runs around, a straight line along the axis), and only the part around the hull bends her path.

> [!derivation] Absolute velocity and acceleration: relative, transport, Coriolis and centripetal terms
> **Law:** time derivatives in $S_0$ of the position written in the turning bases; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.20; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.25; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> $$\begin{aligned}
> \mathbf v_0^P &= \left.\frac{d}{dt}\right|_0\left(R\,\mathbf e_r + z\,\mathbf k_1\right) = R\left(\dot\varphi + \omega\right)\mathbf e_\theta + \dot z\,\mathbf k_1 \quad &\text{(derivatives in $S_0$ of the previous box)} \\
> &= \underbrace{u_\theta\,\mathbf e_\theta + u_z\,\mathbf k_1}_{\mathbf v_1^P} + \underbrace{\omega R\,\mathbf e_\theta}_{\boldsymbol\omega_{10}\times\mathbf r_1^P} \quad &\text{($\omega\,\mathbf k_1\times(R\,\mathbf e_r + z\,\mathbf k_1) = \omega R\,\mathbf e_\theta$)} \\
> \mathbf a_0^P &= R\ddot\varphi\,\mathbf e_\theta + R\left(\dot\varphi + \omega\right)\left.\frac{d\mathbf e_\theta}{dt}\right|_0 + \ddot z\,\mathbf k_1 \quad &\text{(product rule; $\dot\omega$ zero)} \\
> &= -R\left(\dot\varphi + \omega\right)^2\mathbf e_r \quad &\text{(uniform running: $\ddot\varphi$ and $\ddot z$ zero)} \\
> &= -R\dot\varphi^2\,\mathbf e_r - 2R\omega\dot\varphi\,\mathbf e_r - R\omega^2\,\mathbf e_r \quad &\text{(square expanded)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P &= 2\omega\,\mathbf k_1\times\left(u_\theta\,\mathbf e_\theta + u_z\,\mathbf k_1\right) = -2\omega u_\theta\,\mathbf e_r \quad &\text{($\mathbf k_1\times\mathbf e_\theta = -\mathbf e_r$, $\mathbf k_1\times\mathbf k_1 = \mathbf 0$)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \omega\,\mathbf k_1\times\left(\omega R\,\mathbf e_\theta\right) = -\omega^2R\,\mathbf e_r \quad &\text{(same products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \mathbf v_1^P + \omega R\,\mathbf e_\theta, \qquad \mathbf a_0^P = \underbrace{-\frac{u_\theta^2}{R}\,\mathbf e_r}_{\mathbf a_1^P}\ \underbrace{- 2\omega u_\theta\,\mathbf e_r}_{2\boldsymbol\omega_{10}\times\mathbf v_1^P}\ \underbrace{- \omega^2R\,\mathbf e_r}_{\boldsymbol\omega_{10}\times(\boldsymbol\omega_{10}\times\mathbf r_1^P)} = -\frac{\left(\omega R + u_\theta\right)^2}{R}\,\mathbf e_r}$$
>
> **Units:** every term $[\mathrm{L\,T^{-2}}]$: $[u_\theta^2/R] = [\omega u_\theta] = [\omega^2R]$
> **Meaning:** the three terms of the expanded square are the relative, Coriolis and centripetal accelerations of Eq. 3.25 (the origin and Euler terms vanish); the axial running gives none of them.

### Forces and Equations of Motion

The free-body diagram of the astronaut in $S_1$ shows the floor force, the centrifugal force away from the axis and the Coriolis force, which is radial too. There is no weight in deep space; the inertia force of the origin and the Euler force vanish ($O$ fixed, $\omega$ constant).

![[attachments/EM-SOL/p09-forces.svg]]

> [!derivation] Inertia forces and the floor force
> **Law:** Newton's second law in a non-inertial frame with the inertia forces
> **Source:** Notes.pdf, Eq. 4.62; Notes.pdf, Eq. 4.63; [Lecture 5, Slide 28]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> $$\begin{aligned}
> \mathbf F_A &= -m\,\mathbf a_0^O = \mathbf 0, \quad \mathbf F_E = -m\,\boldsymbol\alpha_{10}\times\mathbf r_1^P = \mathbf 0 \quad &\text{($O$ fixed; $\boldsymbol\alpha_{10}$ zero)} \\
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = m\omega^2R\,\mathbf e_r \quad &\text{(centripetal term times $-m$)} \\
> \mathbf F_{COR} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = 2m\omega u_\theta\,\mathbf e_r \quad &\text{(Coriolis term times $-m$)} \\
> m\,\mathbf a_1^P &= \mathbf N + \mathbf F_C + \mathbf F_{COR} \quad &\text{(Eq. 4.63; the floor is the only actual force)} \\
> -m\frac{u_\theta^2}{R}\,\mathbf e_r &= \mathbf N + m\omega^2R\,\mathbf e_r + 2m\omega u_\theta\,\mathbf e_r \quad &\text{(substituted)} \\
> \mathbf N &= -m\left(\omega^2R + 2\omega u_\theta + \frac{u_\theta^2}{R}\right)\mathbf e_r = -\frac{m}{R}\left(\omega R + u_\theta\right)^2\mathbf e_r \quad &\text{(solved; perfect square)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N = -\frac{m}{R}\left(\omega R + u_\theta\right)^2\mathbf e_r, \qquad N_\theta = N_z = 0}$$
>
> **Units:** $[m\,\omega^2R] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** three scalar equations give the three components of the floor force; it points to the axis and has no part along the floor, so uniform running needs no friction.

### Answers and Checks

#### (a) Spin rate for the artificial gravity g

> [!derivation] Astronaut at rest on the floor
> **Law:** static balance in $S_1$ between the floor force and the centrifugal force
> **Source:** Notes.pdf, Eq. 4.63; [Lecture 5, Slide 30]; Problems.pdf, p. 8
>
> $$\begin{aligned}
> u_\theta &= u_z = 0 \ \Rightarrow\ \mathbf N = -m\omega^2R\,\mathbf e_r \quad &\text{(floor-force box at rest; no Coriolis force)} \\
> g_{art} &= \frac{|\mathbf N|}{m} = \omega^2R \quad &\text{(definition of the artificial gravity)} \\
> \omega^2R &= g \ \Rightarrow\ \omega = \sqrt{\frac{g}{R}} \quad &\text{(positive root)} \\
> \omega &= \sqrt{\frac{9.81}{10}}\ \mathrm{s^{-1}} = \sqrt{0.981}\ \mathrm{s^{-1}} = 0.9905\ \text{rad/s} \quad &\text{(data)} \\
> T_{rev} &= \frac{2\pi}{\omega} = 6.344\ \mathrm{s}, \quad \frac{60\,\omega}{2\pi} = 9.458\ \text{rpm}, \quad \omega R = 9.905\ \text{m/s} \quad &\text{(period, revolutions per minute, floor speed)}
> \end{aligned}$$
>
> $$\boxed{\omega = \sqrt{\frac{g}{R}} = 0.9905\ \text{rad/s} \quad (\text{one turn in } 6.34\ \mathrm{s})}$$
>
> **Units:** $[\sqrt{g/R}] = [\mathrm{L\,T^{-2}}\,\mathrm{L^{-1}}]^{1/2} = [\mathrm{T^{-1}}]$
> **Meaning:** the floor pushes her towards the axis with the force $m\omega^2R$, and she reads it as a weight pointing away from the axis, towards the floor; the floor itself moves at 9.90 m/s in inertial space.

#### (b) Artificial gravity while running

> [!derivation] Artificial gravity felt by the running astronaut
> **Law:** floor-force box with the relative velocity of the running
> **Source:** Notes.pdf, Eq. 4.63; [Lecture 5, Slide 31]; Problems.pdf, p. 8
>
> $$\begin{aligned}
> g_{art} &= \frac{|\mathbf N|}{m} = \frac{\left(\omega R + u_\theta\right)^2}{R} \quad &\text{(floor-force box)} \\
> &= \omega^2R + 2\omega u_\theta + \frac{u_\theta^2}{R} = g + 2\omega u_\theta + \frac{u_\theta^2}{R} \quad &\text{(square expanded; $\omega^2R = g$ from part (a))} \\
> &= g\left(1 + \frac{u\cos\gamma}{\omega R}\right)^2 = g\left(1 + \frac{u\cos\gamma}{\sqrt{gR}}\right)^2 \quad &\text{($u_\theta = u\cos\gamma$; $\omega R = \sqrt{gR}$)} \\
> \gamma = 0:\quad g_{art} &= \frac{\left(\omega R + u\right)^2}{R} \gt g \quad &\text{(around the hull, with the rotation)} \\
> \gamma = \pi:\quad g_{art} &= \frac{\left(\omega R - u\right)^2}{R} \lt g \ \ (0 \lt u \lt 2\omega R) \quad &\text{(around the hull, against the rotation)} \\
> \gamma = \tfrac{\pi}{2}:\quad g_{art} &= g \quad &\text{(along the axis: relative velocity parallel to $\boldsymbol\omega_{10}$)}
> \end{aligned}$$
>
> $$\boxed{g_{art} = \frac{\left(\omega R + u\cos\gamma\right)^2}{R} = g + 2\omega u\cos\gamma + \frac{u^2\cos^2\gamma}{R}}$$
>
> **Units:** $[\omega u] = [u^2/R] = [g] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** with the data of part (a), running at 2 m/s around the hull gives 14.17 m/s$^2$ (1.44 g) with the rotation and 6.25 m/s$^2$ (0.64 g) against it; at 5 m/s, 22.21 m/s$^2$ (2.26 g) and 2.41 m/s$^2$ (0.25 g).

#### (c) Condition for no artificial gravity

> [!derivation] Weightlessness while running
> **Law:** a perfect square vanishes only when its base vanishes
> **Source:** Notes.pdf, Eq. 3.20; Notes.pdf, Eq. 4.63; Problems.pdf, p. 8
>
> $$\begin{aligned}
> g_{art} &= 0 \iff \omega R + u_\theta = 0 \iff u_\theta = -\omega R \quad &\text{(part (b))} \\
> u\cos\gamma &= -\omega R \ \Rightarrow\ \cos\gamma = -\frac{\omega R}{u}, \quad \text{possible only if } u \ge \omega R \quad &\text{(running direction; $|\cos\gamma| \le 1$)} \\
> \mathbf v_0^P &= \mathbf v_1^P + \omega R\,\mathbf e_\theta = \left(u_\theta + \omega R\right)\mathbf e_\theta + u_z\,\mathbf k_1 = u_z\,\mathbf k_1 \quad &\text{(absolute velocity box)} \\
> \mathbf a_0^P &= -\frac{\left(\omega R + u_\theta\right)^2}{R}\,\mathbf e_r = \mathbf 0 \quad &\text{(absolute acceleration box)}
> \end{aligned}$$
>
> $$\boxed{u_\theta = u\cos\gamma = -\omega R = -\sqrt{gR}\ \ (9.90\ \text{m/s}); \quad \text{running only around the hull: } u = \omega R \text{ against the rotation}}$$
>
> **Units:** $[\omega R] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** she must run against the rotation so fast that the part of her running around the hull cancels the speed of the floor; she is then at rest in inertial space (or drifts uniformly along the axis if she also runs along it), no force is needed and the floor slides under her feet. The required 9.90 m/s is close to a sprinter's top speed; any slower running cannot achieve it.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Spin rate | $\omega = \sqrt{g/R} = 0.9905$ rad/s for $R = 10$ m and $g = 9.81$ m/s$^2$ (one turn in 6.34 s, 9.46 rpm) |
| (b) Artificial gravity while running | $g_{art} = (\omega R + u\cos\gamma)^2/R = g + 2\omega u\cos\gamma + u^2\cos^2\gamma/R$, felt away from the axis; the floor force is $\mathbf N = -m(\omega R + u_\theta)^2\,\mathbf e_r/R$ |
| (c) No artificial gravity | $u_\theta = -\omega R$: the part of the running velocity around the hull equal to the floor speed $\sqrt{gR}$ (9.90 m/s), against the rotation; any axial part is allowed; it needs $u \ge \omega R$ |
| Intermediate results | $\mathbf a_1^P = -u_\theta^2\,\mathbf e_r/R$; Coriolis acceleration $-2\omega u_\theta\,\mathbf e_r$; centripetal acceleration $-\omega^2R\,\mathbf e_r$; $\mathbf v_0^P = (\omega R + u_\theta)\,\mathbf e_\theta + u_z\,\mathbf k_1$ |

**Check against the official key:** Problems.pdf, p. 72 lists item 9 with no answer, so there is no key to compare with. Independent checks: the inertial reading below gives the same floor force without inertia forces, and the limiting cases close the results.

> [!derivation] Independent check in the inertial frame
> **Law:** Newton's second law in $S_0$ with the absolute acceleration
> **Source:** Notes.pdf, Eq. 4.59; Notes.pdf, Eq. 3.25
>
> $$\begin{aligned}
> \mathbf v_0^P &= \left(\omega R + u_\theta\right)\mathbf e_\theta + u_z\,\mathbf k_1 \quad &\text{(absolute velocity box)} \\
> m\,\mathbf a_0^P &= \mathbf N \quad &\text{(Eq. 4.59: the floor is the only force)} \\
> \mathbf N &= -\frac{m\left(\omega R + u_\theta\right)^2}{R}\,\mathbf e_r \quad &\text{(absolute acceleration box)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N = -\frac{m}{R}\left(\omega R + u_\theta\right)^2\mathbf e_r \quad \text{(same as in } S_1\text{)}}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** in inertial space she moves on a circle or helix of radius $R$ with the speed around the axis $\omega R + u_\theta$, so the floor must provide the centripetal force of that speed; the rotating observer splits the same force into the centrifugal, Coriolis and relative parts.

> [!derivation] Limiting cases
> **Law:** the artificial gravity of part (b) at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 8
>
> $$\begin{aligned}
> u \to 0:\quad g_{art} &\to \omega^2R = g \quad &\text{(part (a) recovered)} \\
> u \ll \omega R:\quad g_{art} &\simeq g\left(1 + \frac{2u\cos\gamma}{\sqrt{gR}}\right) \quad &\text{(first order in $u$: the Coriolis term alone)} \\
> R \to \infty,\ g \text{ fixed}:\quad \frac{2u}{\sqrt{gR}} &\to 0 \quad &\text{(relative Coriolis correction of a larger hull)} \\
> u = 2\ \text{m/s},\ R = 10\ \text{m}:\quad \frac{2u}{\sqrt{gR}} &= \frac{4}{9.905} = 0.404 \quad &\text{(first-order correction for the data)}
> \end{aligned}$$
>
> $$\boxed{g_{art} \to g \ \text{for} \ u \to 0; \qquad \text{first-order change } \pm 2\omega u \ \text{around the hull}}$$
>
> **Units:** $2u/\sqrt{gR}$ is dimensionless
> **Meaning:** a runner in a small hull feels a large change of weight (about 40 percent at 2 m/s in the hull of 10 m, to first order), which is why large habitats are more comfortable.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Cross-section of the spinning hull with the runner on its floor (Problem 09)", "intro": "Data of the statement, R = 10 m and g = 9.81 m/s², with a sample running speed u = 2 m/s along the floor in the sense of rotation (γ = 0). The top view is the cross-section of the hull seen along its axis k0, and the circle is the floor. The slider is the absolute azimuth of the astronaut; the default puts her at the bottom of the drawing (the statement fixes no position). The archetype's rate is her absolute angular rate (ωR + u)/R, so its speed is ωR + u and its normal acceleration e_n points to the axis with the value of g_art: the floor must push her that much towards the axis. The hull itself is not drawn turning; the runner's axial component (γ not zero) is not drawn.", "params": {"curve": "circle", "R": 10.0, "rate": 1.190454441, "accel": 0, "umin": -180, "umax": 180, "extent": 12, "g": 9.81, "uu": 2.0, "gam": 0}, "defaults": {"u": -90}, "view": "top", "sliders": {"u": {"label": "Absolute azimuth of the astronaut"}}, "readouts": [{"label": "(a) Spin rate ω = √(g/R)", "expr": "sqrt(g/R)", "unit": "rad/s", "digits": 4}, {"label": "(a) One turn of the hull, 2π/ω", "expr": "2*pi/sqrt(g/R)", "unit": "s", "digits": 3}, {"label": "Floor speed ωR", "expr": "sqrt(g*R)", "unit": "m/s", "digits": 4}, {"label": "(b) g_art = (ωR + u cos γ)²/R, u = 2 m/s, γ = 0", "expr": "(sqrt(g*R) + uu*cos(rad(gam)))^2/R", "unit": "m/s²", "digits": 4}, {"label": "(b) Expanded, g + 2ωu cos γ + u² cos²γ/R", "expr": "g + 2*sqrt(g/R)*uu*cos(rad(gam)) + uu^2*cos(rad(gam))^2/R", "unit": "m/s²", "digits": 4}, {"label": "Normal acceleration of the drawing, v²/R", "expr": "an", "unit": "m/s²", "digits": 4}, {"label": "(b) Ratio g_art/g", "expr": "(sqrt(g*R) + uu*cos(rad(gam)))^2/(R*g)", "unit": "", "digits": 4}, {"label": "(c) No artificial gravity: u cos γ = −ωR", "expr": "-sqrt(g*R)", "unit": "m/s", "digits": 4}]}

---

