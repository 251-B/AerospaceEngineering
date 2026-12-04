---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-21
title: "Problem 21: Apparent Weight on a Spinning Planet"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 21: Apparent Weight on a Spinning Planet"
heading_solution: "Problem 21: Apparent Weight on a Spinning Planet"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 21: Apparent Weight on a Spinning Planet

## Statement

On a spinning spherical planet of radius $R$ and gravitational acceleration $g_p$, the bodies weight [sic] twice as much on the poles as on the equator. Determine the duration of the day on that planet.

---


## Solution

### Reference Frames, Bases and Coordinates

On a spinning spherical planet of radius $R$ and gravitational acceleration $g_p$, bodies weigh twice as much at the poles as at the equator; the statement asks for the duration of the day (Problems.pdf, p. 10). The weight of a body is what a scale on the ground reads, a quantity defined in the frame of the planet, where the body is at rest; the solution works in that frame, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $O$ at the centre of the planet, axes fixed with respect to the stars; $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$ with $\mathbf k_0$ along the polar axis, towards the north pole (Notes.pdf, Eq. 2.1) |
| Moving frame | $S_1 = \{O;\ \mathcal B_1\}$ fixed to the planet: $\mathbf k_1 = \mathbf k_0$; $\mathbf i_1$ in the equatorial plane and in the meridian plane of the body; $\mathbf j_1$ the cross product of $\mathbf k_1$ and $\mathbf i_1$ (towards the east); it turns by $\Omega t$ about $\mathbf k_0$ |
| Local basis at the body | $\mathcal B_2 = \{\mathbf e_r, \mathbf e_n, -\mathbf j_1\}$: $\mathbf e_r$ the local vertical, from $O$ to the body $P$; $\mathbf e_n$ horizontal, towards the north pole |
| Coordinate | $\lambda$, the latitude of $P$: the angle at $O$ from the equatorial plane to $OP$, positive towards the north |
| Degrees of freedom | none to find: the body is at rest on the ground, at a fixed latitude |
| Data | $R$ [m], $g_p$ [m s$^{-2}$], $m$ [kg] the mass of the body; the ratio 2 between the weights at a pole and at the equator |
| Unknowns | the spin rate $\Omega$ [rad s$^{-1}$] and the day $T_{day}$ [s]; on the way, the contact force $\mathbf N$ [N] |
| Applied force | the attraction of the planet, $-mg_p\,\mathbf e_r$ at the surface |
| Constraint force | the contact force of the ground (or of a scale) $\mathbf N$ |
| Inertia forces (in $S_1$) | of the origin, Euler, centrifugal and Coriolis (Notes.pdf, Eq. 4.62) |
| Weight | the magnitude $W$ of the contact force on a body at rest on the ground, what a scale reads |
| Hypotheses | the frame of the centre is inertial; $\Omega$ constant; rigid spherical planet with a spherical mass distribution, so the attraction at the surface has the same magnitude $g_p$ everywhere and points to $O$; the ground can push but not pull; the day is the period of one rotation with respect to the stars (the statement gives no orbit, so a solar day is not computed) |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p21-top-view.svg]]

> [!derivation] Basis of the planet: rotation by Omega t about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> View from above the north pole, along $\mathbf k_0$, out of the paper (⊙) because it is the cross product of $\mathbf i_0$ (to the right) and $\mathbf j_0$ (up); a positive $\Omega$ turns the planet counterclockwise. $\mathbf i_1$ is $\mathbf i_0$ turned by $\Omega t$: hypotenuse 1, adjacent leg $\cos\Omega t$ along $\mathbf i_0$, opposite leg $\sin\Omega t$ along $\mathbf j_0$. $\mathbf j_1$ is $\mathbf j_0$ turned by the same angle: adjacent leg $\cos\Omega t$ along $\mathbf j_0$, opposite leg $\sin\Omega t$ along minus $\mathbf i_0$ (the upward vector turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\Omega t\,\mathbf i_0 + \sin\Omega t\,\mathbf j_0, \quad \mathbf j_1 = -\sin\Omega t\,\mathbf i_0 + \cos\Omega t\,\mathbf j_0, \quad \mathbf k_1 = \mathbf k_0 \quad &\text{(the two right triangles; axis)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\Omega t + \sin^2\Omega t\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\Omega t + \sin^2\Omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = \cos\Omega t\sin\Omega t - \sin\Omega t\cos\Omega t = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\Omega t & -\sin\Omega t & 0 \cr \sin\Omega t & \cos\Omega t & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless: $[1]$
> **Meaning:** the planet axes come back to their initial position after the time in which $\Omega t$ grows by $2\pi$: that time is the day.

![[attachments/EM-SOL/p21-meridian.svg]]

> [!derivation] Position of the body in its meridian plane
> **Law:** right triangle in the meridian plane; part of the position normal to the spin axis
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 3.16; [Lecture 5, Slide 30]
>
> Meridian plane of the body, drawn with $\mathbf i_1$ to the right and $\mathbf k_1$ up; $\mathbf j_1$, the cross product of $\mathbf k_1$ (up) and $\mathbf i_1$ (right), points into the paper (⊗). Let $F$ be the foot of the perpendicular from $P$ to the equatorial line: in the right triangle $OFP$ the hypotenuse is $R$, the leg adjacent to $\lambda$ is $R\cos\lambda$ along $\mathbf i_1$ and the leg opposite to $\lambda$ is $R\sin\lambda$ along $\mathbf k_1$. $\lambda$ is measured from $\mathbf i_1$ towards $\mathbf k_1$, so it is already the standard polar angle of this plane.
>
> $$\begin{aligned}
> \mathbf r_0^O &= \mathbf 0, \quad \mathbf r_0^P = \mathbf r_1^P = \overrightarrow{OP} \quad &\text{(origin of $S_1$ at the centre; Eq. 3.16)} \\
> \mathbf r_1^P &= R\cos\lambda\,\mathbf i_1 + R\sin\lambda\,\mathbf k_1 = R\,\mathbf e_r \quad &\text{(legs of $OFP$)} \\
> \mathbf r_\parallel &= \left(\mathbf r_1^P\cdot\mathbf k_1\right)\mathbf k_1 = R\sin\lambda\,\mathbf k_1 \quad &\text{(part along the spin axis)} \\
> \mathbf r_\perp &= \mathbf r_1^P - \mathbf r_\parallel = R\cos\lambda\,\mathbf i_1 \quad &\text{(part normal to the spin axis, Slide 30)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = R\cos\lambda\,\mathbf i_1 + R\sin\lambda\,\mathbf k_1, \qquad \mathbf r_\perp = R\cos\lambda\,\mathbf i_1}$$
>
> **Units:** $[R] = [\mathrm{L}]$
> **Meaning:** at a pole the body is on the axis and its distance to it is zero; at the equator the distance is the whole radius.

![[attachments/EM-SOL/p21-local-basis.svg]]

> [!derivation] Local basis: rotation by the latitude in the meridian plane
> **Law:** elementary rotation in the meridian plane; change of basis matrix, its checks and its inverse
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19
>
> Same meridian view: $\mathbf j_1$ into the paper (⊗), so minus $\mathbf j_1$, the cross product of $\mathbf i_1$ and $\mathbf k_1$, points out of it (⊙), and positive angles about minus $\mathbf j_1$ are counterclockwise. $\mathbf e_r$ is $\mathbf i_1$ turned by $\lambda$: adjacent leg $\cos\lambda$ along $\mathbf i_1$, opposite leg $\sin\lambda$ along $\mathbf k_1$. $\mathbf e_n$ is $\mathbf k_1$ turned by $\lambda$: adjacent leg $\cos\lambda$ along $\mathbf k_1$, opposite leg $\sin\lambda$ along minus $\mathbf i_1$ (the upward vector turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf e_r &= \cos\lambda\,\mathbf i_1 + \sin\lambda\,\mathbf k_1, \quad \mathbf e_n = -\sin\lambda\,\mathbf i_1 + \cos\lambda\,\mathbf k_1 \quad &\text{(the two right triangles)} \\
> \mathbf e_r\times\mathbf e_n &= \cos^2\lambda\,\mathbf i_1\times\mathbf k_1 - \sin^2\lambda\,\mathbf k_1\times\mathbf i_1 = -\mathbf j_1 \quad &\text{($\mathbf i_1\times\mathbf k_1 = -\mathbf j_1$, $\mathbf k_1\times\mathbf i_1 = \mathbf j_1$)} \\
> \det[{}_1R_2] &= (-1)\cdot(-1)^{2+3}\left(\cos^2\lambda + \sin^2\lambda\right) = 1 \quad &\text{(expansion along the second row, entry $-1$ in place (2,3), cofactor sign $(-1)^5$)} \\
> \mathbf e_r\cdot\mathbf e_n &= -\cos\lambda\sin\lambda + \sin\lambda\cos\lambda = 0 \quad &\text{(checks: $[{}_1R_2][{}_1R_2]^T = I$)} \\
> \mathbf i_1 &= \cos\lambda\,\mathbf e_r - \sin\lambda\,\mathbf e_n \quad &\text{(inverse: first row of the matrix)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_2] = \begin{pmatrix} \cos\lambda & -\sin\lambda & 0 \cr 0 & 0 & -1 \cr \sin\lambda & \cos\lambda & 0 \end{pmatrix}, \quad \det[{}_1R_2] = 1, \quad \mathbf i_1 = \cos\lambda\,\mathbf e_r - \sin\lambda\,\mathbf e_n}$$
>
> **Units:** dimensionless: $[1]$
> **Meaning:** the inverse relation splits the centrifugal force, along $\mathbf i_1$, into a part along the local vertical and a local horizontal part along minus $\mathbf e_n$, towards the equator (south in the northern hemisphere).

### Kinematics

> [!derivation] Composition of motions for a body at rest on the planet
> **Law:** derivatives of the unit vectors of a turning basis; time derivatives in $S_0$ of the position written in $\mathcal B_1$
> **Source:** Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.25; [Lecture 5, Slide 25]
>
> In $S_1$ the latitude and the radius are constant and $\mathbf i_1$, $\mathbf k_1$ are fixed, so the relative velocity and the relative acceleration vanish.
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \Omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \mathbf 0 \quad &\text{(simple rotation about the polar axis; $\Omega$ constant)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \Omega\,\mathbf k_1\times\mathbf i_1 = \Omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\Omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \mathbf v_1^P &= \mathbf 0, \quad \mathbf a_1^P = \mathbf 0 \quad &\text{(constant components in $S_1$)} \\
> \mathbf v_0^P &= \left.\frac{d}{dt}\right|_0\left(R\cos\lambda\,\mathbf i_1 + R\sin\lambda\,\mathbf k_1\right) = R\cos\lambda\,\Omega\,\mathbf j_1 = \boldsymbol\omega_{10}\times\mathbf r_1^P \quad &\text{(only the turning of $\mathbf i_1$: transport term)} \\
> \mathbf a_0^P &= \left.\frac{d}{dt}\right|_0\left(\Omega R\cos\lambda\,\mathbf j_1\right) = -\Omega^2R\cos\lambda\,\mathbf i_1 \quad &\text{(only the turning of $\mathbf j_1$)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \Omega\,\mathbf k_1\times\left(\Omega R\cos\lambda\,\mathbf j_1\right) = -\Omega^2R\cos\lambda\,\mathbf i_1 \quad &\text{(the same vector: centripetal term)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_1^P = \mathbf a_1^P = \mathbf 0, \qquad \mathbf v_0^P = \Omega R\cos\lambda\,\mathbf j_1, \qquad \mathbf a_0^P = \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = -\Omega^2\,\mathbf r_\perp}$$
>
> **Units:** $[\Omega R] = [\mathrm{L\,T^{-1}}]$; $[\Omega^2R] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** of the terms of Eq. 3.27 only the centripetal one survives: the body describes its parallel of latitude, of radius $R\cos\lambda$, once per day; with no relative velocity there is no Coriolis term.

### Forces and Equations of Motion

The free-body diagram of the body in $S_1$ shows the attraction of the planet towards $O$, the contact force of the ground and the centrifugal force, horizontal and away from the axis. The Coriolis force vanishes (the body is at rest in $S_1$), and so do the inertia force of the origin and the Euler force.

![[attachments/EM-SOL/p21-fbd.svg]]

> [!derivation] Static balance in the planet frame
> **Law:** Newton's second law in a non-inertial frame with the inertia forces, at relative rest
> **Source:** Notes.pdf, Eq. 4.62; Notes.pdf, Eq. 4.63; [Lecture 5, Slide 28]; [Lecture 5, Slide 30]
>
> $$\begin{aligned}
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = m\Omega^2R\cos\lambda\,\mathbf i_1 \quad &\text{(centripetal term times $-m$)} \\
> \mathbf F_{COR} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = \mathbf 0, \quad \mathbf F_A = \mathbf F_E = \mathbf 0 \quad &\text{(rest in $S_1$; $O$ fixed; $\Omega$ constant)} \\
> m\,\mathbf a_1^P &= \mathbf 0 = -mg_p\,\mathbf e_r + \mathbf N + m\Omega^2R\cos\lambda\,\mathbf i_1 \quad &\text{(Eq. 4.63)} \\
> \mathbf N &= mg_p\,\mathbf e_r - m\Omega^2R\cos\lambda\,\mathbf i_1 \quad &\text{(solved)} \\
> &= m\left(g_p - \Omega^2R\cos^2\lambda\right)\mathbf e_r + m\Omega^2R\cos\lambda\sin\lambda\,\mathbf e_n \quad &\text{($\mathbf i_1 = \cos\lambda\,\mathbf e_r - \sin\lambda\,\mathbf e_n$)} \\
> W^2 &= \left|\mathbf N\right|^2 = m^2\left[\left(g_p - \Omega^2R\cos^2\lambda\right)^2 + \Omega^4R^2\cos^2\lambda\sin^2\lambda\right] \quad &\text{(components squared and added)} \\
> &= m^2\left[g_p^2 - \left(2g_p\Omega^2R - \Omega^4R^2\right)\cos^2\lambda\right] \quad &\text{($\cos^4\lambda + \cos^2\lambda\sin^2\lambda = \cos^2\lambda$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N = m\left(g_p - \Omega^2R\cos^2\lambda\right)\mathbf e_r + m\Omega^2R\cos\lambda\sin\lambda\,\mathbf e_n, \qquad W = m\sqrt{g_p^2 - \left(2g_p\Omega^2R - \Omega^4R^2\right)\cos^2\lambda}}$$
>
> **Units:** $[g_p] = [\Omega^2R] = [\mathrm{L\,T^{-2}}]$, so $[W] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** three scalar equations give the three components of the contact force. Away from the poles and the equator it has a horizontal part towards the north (in the northern hemisphere), which a rigid spherical ground must supply by friction: the plumb line does not point to the centre.

### Answers and Checks

> [!derivation] Weights at a pole and at the equator
> **Law:** static balance of the previous box at the latitudes of a pole and of the equator; contact condition of a unilateral constraint
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Sec. 6.4; Problems.pdf, p. 10
>
> $$\begin{aligned}
> \lambda = \tfrac{\pi}{2}:\quad \mathbf N_{pole} &= mg_p\,\mathbf k_1, \quad W_{pole} = mg_p \quad &\text{($\cos\lambda = 0$: on the axis, no centrifugal force)} \\
> \lambda = 0:\quad \mathbf N_{eq} &= m\left(g_p - \Omega^2R\right)\mathbf i_1 \quad &\text{($\mathbf e_r = \mathbf i_1$: centrifugal force radial and outward)} \\
> g_p - \Omega^2R &\ge 0 \ \Rightarrow\ W_{eq} = m\left(g_p - \Omega^2R\right) \quad &\text{(the ground pushes, it cannot pull)}
> \end{aligned}$$
>
> $$\boxed{W_{pole} = mg_p, \qquad W_{eq} = m\left(g_p - \Omega^2R\right) \ \ \left(\Omega^2R \le g_p\right)}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the spin does not change the weight at a pole and lightens it at the equator; a body could not stay on the equator of a planet spinning faster than the break-up rate.

> [!derivation] Spin rate and duration of the day
> **Law:** condition of the statement on the two weights; period of a uniform rotation
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 10
>
> $$\begin{aligned}
> W_{eq} &= m\left|g_p - \Omega^2R\right|, \quad W_{pole} = 2W_{eq} \ \Rightarrow\ mg_p = 2m\left|g_p - \Omega^2R\right| \quad &\text{(statement; magnitude of $\mathbf N_{eq}$)} \\
> g_p - \Omega^2R &= \pm\frac{g_p}{2} \ \Rightarrow\ \Omega^2R = \frac{g_p}{2} \ \ \text{or} \ \ \Omega^2R = \frac{3g_p}{2} \quad &\text{(two roots)} \\
> \Omega^2R = \frac{3g_p}{2}:\quad \mathbf N_{eq} &= m\left(g_p - \frac{3g_p}{2}\right)\mathbf i_1 = -\frac{mg_p}{2}\,\mathbf i_1 \quad &\text{(the ground would pull: rejected; it gives $T = 2\pi\sqrt{2R/(3g_p)} \simeq 5.130\sqrt{R/g_p}$)} \\
> \Omega^2R &= \frac{g_p}{2} \le g_p \ \Rightarrow\ \Omega = \sqrt{\frac{g_p}{2R}} \quad &\text{(kept: the contact condition holds; positive root)} \\
> \Omega\,T_{day} &= 2\pi \quad &\text{(one turn of $\mathcal B_1$, first box)} \\
> T_{day} &= \frac{2\pi}{\Omega} = 2\pi\sqrt{\frac{2R}{g_p}} = 2\sqrt2\,\pi\sqrt{\frac{R}{g_p}} \simeq 8.886\sqrt{\frac{R}{g_p}} \quad &\text{(substituted)}
> \end{aligned}$$
>
> $$\boxed{\Omega = \sqrt{\frac{g_p}{2R}}, \qquad T_{day} = 2\pi\sqrt{\frac{2R}{g_p}}}$$
>
> **Units:** $[\sqrt{R/g_p}] = [\mathrm{L}\,\mathrm{L^{-1}\,T^{2}}]^{1/2} = [\mathrm{T}]$
> **Meaning:** the centrifugal force at the equator cancels half of the attraction there. The second root would need the ground to pull the body.

| Part of the statement | Answer |
| :--- | :--- |
| Duration of the day | $T_{day} = 2\pi\sqrt{2R/g_p} \simeq 8.886\sqrt{R/g_p}$ (one rotation with respect to the stars) |
| Intermediate results | $\Omega = \sqrt{g_p/(2R)}$; $W_{pole} = mg_p$, $W_{eq} = m(g_p - \Omega^2R) = mg_p/2$; contact force $\mathbf N = m(g_p - \Omega^2R\cos^2\lambda)\,\mathbf e_r + m\Omega^2R\cos\lambda\sin\lambda\,\mathbf e_n$ |

**Check against the official key:** Problems.pdf, p. 72 lists item 21 with no answer, so there is no key to compare with. Independent checks: Newton's law in the inertial frame gives the same contact force (box below), and the limiting cases close the result.

> [!derivation] Independent check in the inertial frame
> **Law:** Newton's second law in $S_0$ with the absolute acceleration of the kinematics box
> **Source:** Notes.pdf, Eq. 4.59
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -mg_p\,\mathbf e_r + \mathbf N \quad &\text{(Eq. 4.59: attraction and contact are the only forces)} \\
> -m\Omega^2R\cos\lambda\,\mathbf i_1 &= -mg_p\,\mathbf e_r + \mathbf N \quad &\text{(kinematics box)} \\
> \mathbf N &= mg_p\,\mathbf e_r - m\Omega^2R\cos\lambda\,\mathbf i_1 \quad &\text{(solved)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N = mg_p\,\mathbf e_r - m\Omega^2R\cos\lambda\,\mathbf i_1 \quad \text{(same as in } S_1\text{)}}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** seen from the stars the body moves on its parallel of latitude and needs a centripetal force towards the axis; the attraction minus the contact force provides it.

> [!derivation] Limiting cases and the weight at any latitude
> **Law:** the weight formula of the balance box at extreme values and with the rate found
> **Source:** Notes.pdf, Eq. 4.63; Problems.pdf, p. 10
>
> $$\begin{aligned}
> \Omega \to 0:\quad W_{eq} &\to mg_p = W_{pole} \quad &\text{(no spin, no difference)} \\
> \Omega_b &= \sqrt{\frac{g_p}{R}}:\quad W_{eq} = 0 \quad &\text{(break-up rate: weightless equator)} \\
> \frac{\Omega}{\Omega_b} &= \sqrt{\frac{g_p/(2R)}{g_p/R}} = \frac{1}{\sqrt2} \simeq 0.707 \quad &\text{(the planet of the statement)} \\
> \Omega^2R = \frac{g_p}{2}:\quad W(\lambda) &= m\sqrt{g_p^2 - \left(g_p^2 - \tfrac14 g_p^2\right)\cos^2\lambda} = mg_p\sqrt{1 - \tfrac34\cos^2\lambda} \quad &\text{(balance box at a general latitude)} \\
> \lambda = \tfrac{\pi}{4}:\quad W &= mg_p\sqrt{1 - \tfrac38} = mg_p\sqrt{\tfrac58} \simeq 0.791\,mg_p \quad &\text{($\cos^2\tfrac{\pi}{4} = \tfrac12$)}
> \end{aligned}$$
>
> $$\boxed{W(\lambda) = mg_p\sqrt{1 - \tfrac34\cos^2\lambda}: \ \ mg_p/2 \ \text{at the equator}, \ \ mg_p \ \text{at the poles}}$$
>
> **Units:** $[mg_p] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the planet spins at 0.707 of its break-up rate; the weight grows monotonically from the equator to the poles (0.791 of the polar value at 45 degrees), so the ratio 2 of the statement is the largest ratio of weights between two places of the planet.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Body at rest on the meridian circle of the spinning planet (Problem 21)", "intro": "The statement gives no numbers: unit values R = 1 m, g_p = 1 m/s², m = 1 kg, and the spin rate that the solution finds, Ω = √(g_p/(2R)). The hoop is the meridian circle of the body, centred at O in the plane of i1 and k1, turning about the polar axis k0 with the frame slider Ωt. The slider q is the latitude plus 90° (q = 0 is the south pole); the default is the equator, where the drag velocity arrow is the speed ΩR of the ground. The body is at rest in S1, so there is no relative velocity. The readouts give the day, the weights at the poles and at the equator and the weight at the drawn latitude, both from the boxed formula and from the contact force of the inertial check.", "params": {"wire": "hoop", "R": 1.0, "e": 0, "hgt": 0, "Omega": 0.707106781, "qdot": 0, "extent": 1.25, "gp": 1.0, "m": 1}, "defaults": {"psi": 0, "q": 90}, "sliders": {"psi": {"label": "Spin angle Ωt"}, "q": {"label": "Hoop angle q = latitude + 90°", "min": 0, "max": 180}}, "readouts": [{"label": "Latitude λ = q − 90°", "expr": "deg((q - pi/2))", "unit": "deg", "digits": 1}, {"label": "Spin rate Ω = √(g_p/(2R))", "expr": "sqrt(gp/(2*R))", "unit": "rad/s", "digits": 4}, {"label": "Day T = 2π√(2R/g_p)", "expr": "2*pi*sqrt(2*R/gp)", "unit": "s", "digits": 4}, {"label": "Weight per unit mass at the poles, g_p", "expr": "gp", "unit": "m/s²", "digits": 4}, {"label": "Weight per unit mass at the equator, g_p − Ω²R", "expr": "gp - Omega^2*R", "unit": "m/s²", "digits": 4}, {"label": "W(λ)/m = g_p√(1 − ¾ cos²λ)", "expr": "gp*sqrt(1 - 0.75*cos((q - pi/2))^2)", "unit": "m/s²", "digits": 4}, {"label": "|N|/m from N = mg_p e_r − mΩ²R cos λ i1", "expr": "sqrt(cos((q - pi/2))^2*(gp - Omega^2*R)^2 + gp^2*sin((q - pi/2))^2)", "unit": "m/s²", "digits": 4}, {"label": "Centrifugal acceleration Ω²R cos λ", "expr": "Omega^2*R*cos((q - pi/2))", "unit": "m/s²", "digits": 4}, {"label": "Ratio W_pole/W_eq (2 in the statement)", "expr": "gp/(gp - Omega^2*R)", "unit": "", "digits": 4}]}

---

