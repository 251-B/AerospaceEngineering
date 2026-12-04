---
type: problem
subject: Engineering Mechanics
unit: 1
id: prob-02
title: "Problem 02: Kinematics, Spiral"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 02: Kinematics, Spiral"
heading_solution: "Problem 02: Kinematics, Spiral"
tags: [engineering-mechanics, problem, topic-1]
---
# Problem 02: Kinematics, Spiral

## Statement

A planar spiral is given by the equation $r = \alpha e^{\beta\theta}$, where $\alpha$ and $\beta$ are constants, $r$ is the radial coordinate, and $\theta$ is the angular coordinate. If a particle moves along the spiral according to the equation $\theta = \delta t^n$ (where $\delta$ is a constant), determine:

* **(a)** The radial and transverse components of the velocity.
* **(b)** The radial and transverse components of the acceleration.
* **(c)** The tangential and normal components of the velocity.
* **(d)** The tangential and normal components of the acceleration.
* **(e)** The radius of curvature of the spiral.

---


## Solution

### Reference Frames, Bases and Coordinates

The particle $P$ moves on a given planar curve with a given angular law, so the motion is prescribed and the problem is purely kinematic (no forces section).

| Item | Definition |
| :--- | :--- |
| Fixed frame | $S_0 = \{O;\ \mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $O$ the pole of the spiral, the motion in the plane of $\mathbf i_0$ and $\mathbf j_0$, $\mathbf k_0$ normal to it |
| Polar basis | $B_C = \{\mathbf e_r, \mathbf e_\theta, \mathbf k_0\}$, $B_0$ turned by $\theta$ about $\mathbf k_0$ (cylindrical basis with $z = 0$, Notes.pdf, Eq. 2.24) |
| Intrinsic basis | $B_F = \{\mathbf e_t, \mathbf e_n, \mathbf e_b\}$ (Notes.pdf, Eq. 2.13) |
| Coordinates | polar radius $r$ and polar angle $\theta$, measured from $\mathbf i_0$ counterclockwise about $\mathbf k_0$ |
| Trajectory | $r = \alpha e^{\beta\theta}$ (logarithmic spiral) |
| Time law | $\theta = \delta t^n$ |
| Data | $\alpha$ [m], $\beta$ [1], $\delta$ [rad s$^{-n}$], $n$ [1], $t$ [s] |
| Hypotheses | $\alpha \gt 0$, $\delta \gt 0$, $n \gt 0$, $t \gt 0$ (so the angular rate is positive); $\beta \gt 0$ (the spiral opens as the angle grows; for $\beta \lt 0$ the same formulas hold with $\psi = \operatorname{arccot}\beta$ in $(0, \pi)$); $z = 0$ throughout |
| Degrees of freedom | 2 plane coordinates minus 1 relation (the spiral) leave 1; it is fixed by the time law |
| Notation | $\dot\theta$, $\ddot\theta$, $\dot r$, $\ddot r$ time derivatives; $v$ speed; $\rho$ radius of curvature |

### Change of Basis and Position Vector

The view along $\mathbf k_0$ (out of the paper) shows the rotation by $\theta$ from $B_0$ to the polar basis.

![[attachments/EM-SOL/p02-polar-rotation.svg]]

> [!derivation] Polar unit vectors and the change of basis matrix
> **Law:** components of a unit vector with a known angle; simple rotation about the third axis
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24; [Lecture 1, Slide 17]
>
> In the view of the figure $\mathbf k_0$ points out of the paper (⊙), $\mathbf i_0$ to the right, $\mathbf j_0$ up; a positive $\theta$ is counterclockwise by the right-hand rule about $\mathbf k_0$.
>
> $$\begin{aligned}
> \mathbf e_r &= \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0 \quad &\text{(hypotenuse 1; adjacent leg $\cos\theta$ on $\mathbf i_0$, opposite leg $\sin\theta$ on $\mathbf j_0$)} \\
> \mathbf e_\theta &= -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0 \quad &\text{(angle $\theta$ from $\mathbf j_0$: adjacent leg $\cos\theta$ on $\mathbf j_0$, opposite leg $\sin\theta$ toward $-\mathbf i_0$)} \\
> \det[{}_0R_C] &= 1\cdot(\cos^2\theta + \sin^2\theta) = 1 \quad &\text{(expansion along the third row $(0, 0, 1)$)} \\
> ([{}_0R_C][{}_0R_C]^T)_{11} &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> ([{}_0R_C][{}_0R_C]^T)_{22} &= \sin^2\theta + \cos^2\theta = 1 \quad &\text{(row 2 times row 2)} \\
> ([{}_0R_C][{}_0R_C]^T)_{12} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(row 1 times row 2)} \\
> ([{}_0R_C][{}_0R_C]^T)_{13} &= ([{}_0R_C][{}_0R_C]^T)_{23} = 0,\ \ ([{}_0R_C][{}_0R_C]^T)_{33} = 1 \quad &\text{(third row and column are $(0, 0, 1)$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_C] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \\ \sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_C] = 1, \quad [{}_0R_C][{}_0R_C]^T = I}$$
>
> **Units:** dimensionless entries
> **Meaning:** the minus sign of the first component of $\mathbf e_\theta$ appears because, for $0 \lt \theta \lt \pi$, the vector turned a right angle counterclockwise from $\mathbf e_r$ points into the half-plane of negative $x$.

> [!derivation] Position vector on the spiral
> **Law:** position vector in polar components
> **Source:** Notes.pdf, Eq. 2.23; Notes.pdf, Eq. 2.28; [Lecture 1, Slide 12]
>
> $$\begin{aligned}
> \mathbf r_0^P &= r\cos\theta\,\mathbf i_0 + r\sin\theta\,\mathbf j_0 \quad &\text{(triangle: hypotenuse $r$, adjacent leg $x$, opposite leg $y$, Eq. 2.23)} \\
> &= r\left(\cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0\right) = r\,\mathbf e_r \quad &\text{(first column of $[{}_0R_C]$)} \\
> r(t) &= \alpha e^{\beta\theta(t)} = \alpha e^{\beta\delta t^n} \quad &\text{(spiral with the time law substituted)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = \alpha e^{\beta\delta t^n}\,\mathbf e_r, \qquad \mathbf e_r = \cos(\delta t^n)\,\mathbf i_0 + \sin(\delta t^n)\,\mathbf j_0}$$
>
> **Units:** $[\alpha] = [\mathrm{L}]$; the exponent $\beta\delta t^n$ is dimensionless, as an exponent must be
> **Meaning:** the radius grows (for positive $\beta$) by the same factor every time $\theta$ advances by the same angle.

### Kinematics

> [!derivation] Rates of the coordinates
> **Law:** power rule and chain rule
> **Source:** Notes.pdf, Eq. 1.63; [Lecture 1, Slide 19]
>
> $$\begin{aligned}
> \dot\theta &= \frac{d}{dt}\left(\delta t^n\right) = n\delta t^{n-1} \quad &\text{(power rule)} \\
> \ddot\theta &= \frac{d}{dt}\left(n\delta t^{n-1}\right) = n(n-1)\delta t^{n-2} \quad &\text{(power rule)} \\
> \frac{dr}{d\theta} &= \frac{d}{d\theta}\left(\alpha e^{\beta\theta}\right) = \alpha\beta e^{\beta\theta} = \beta r \quad &\text{(derivative of the exponential, chain rule in $\beta\theta$)} \\
> \dot r &= \frac{dr}{d\theta}\,\dot\theta = \beta r\dot\theta \quad &\text{(chain rule, $r$ depends on $t$ through $\theta$)} \\
> \ddot r &= \beta\left(\dot r\,\dot\theta + r\,\ddot\theta\right) \quad &\text{(product rule on $\beta r\dot\theta$)} \\
> &= \beta\left(\beta r\dot\theta\cdot\dot\theta + r\ddot\theta\right) = \beta^2 r\dot\theta^2 + \beta r\ddot\theta \quad &\text{($\dot r$ substituted)}
> \end{aligned}$$
>
> $$\boxed{\dot\theta = n\delta t^{n-1},\quad \ddot\theta = n(n-1)\delta t^{n-2},\quad \dot r = \beta r\dot\theta,\quad \ddot r = \beta^2 r\dot\theta^2 + \beta r\ddot\theta}$$
>
> **Units:** $[\dot\theta] = [\mathrm{T^{-n}}][\mathrm{T^{n-1}}] = [\mathrm{T^{-1}}]$; $[\dot r] = [\mathrm{L\,T^{-1}}]$; $[\ddot r] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** on this spiral the radial rate is always the fraction $\beta$ of the transverse rate, whatever the time law.

> [!derivation] Time derivatives of the polar unit vectors
> **Law:** derivative of a rotating vector of constant modulus (Poisson)
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eqs. 2.25-2.26; [Lecture 1, Slide 10]
>
> $$\begin{aligned}
> \boldsymbol\omega_C &= \dot\theta\,\mathbf k_0 \quad &\text{(the polar basis turns about $\mathbf k_0$ at the rate of $\theta$)} \\
> \dot{\mathbf e}_r &= \dot\theta\,\mathbf k_0\times\left(\cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0\right) \quad &\text{(Eq. 1.62)} \\
> &= \dot\theta\cos\theta\,\mathbf j_0 - \dot\theta\sin\theta\,\mathbf i_0 = \dot\theta\,\mathbf e_\theta \quad &\text{($\mathbf k_0\times\mathbf i_0 = \mathbf j_0$, $\mathbf k_0\times\mathbf j_0 = -\mathbf i_0$)} \\
> \dot{\mathbf e}_\theta &= \dot\theta\,\mathbf k_0\times\left(-\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0\right) \quad &\text{(Eq. 1.62)} \\
> &= -\dot\theta\sin\theta\,\mathbf j_0 - \dot\theta\cos\theta\,\mathbf i_0 = -\dot\theta\,\mathbf e_r \quad &\text{(same vector products)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_r = \dot\theta\,\mathbf e_\theta, \qquad \dot{\mathbf e}_\theta = -\dot\theta\,\mathbf e_r}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** each polar unit vector turns with the radius, perpendicular to itself.

#### (a) Radial and transverse components of the velocity

> [!derivation] Velocity in the polar basis
> **Law:** definition of velocity; product rule
> **Source:** Notes.pdf, Eq. 1.64; Notes.pdf, Eq. 2.29; [Lecture 1, Slide 13]
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(r\,\mathbf e_r\right) \quad &\text{(definition of velocity)} \\
> &= \dot r\,\mathbf e_r + r\,\dot{\mathbf e}_r \quad &\text{(product rule)} \\
> &= \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta \quad &\text{(derivative of $\mathbf e_r$)} \\
> &= \beta r\dot\theta\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta \quad &\text{(rate $\dot r$ of the spiral)} \\
> &= n\delta t^{n-1}\,\alpha e^{\beta\delta t^n}\left(\beta\,\mathbf e_r + \mathbf e_\theta\right) \quad &\text{($r$ and $\dot\theta$ substituted)}
> \end{aligned}$$
>
> $$\boxed{v_r = \beta r\dot\theta = \alpha\beta n\delta\,t^{n-1}e^{\beta\delta t^n}, \qquad v_\theta = r\dot\theta = \alpha n\delta\,t^{n-1}e^{\beta\delta t^n}}$$
>
> **Units:** $[\mathrm{L}][\mathrm{T^{-1}}] = [\mathrm{L\,T^{-1}}]$ for both
> **Meaning:** the ratio of radial to transverse velocity is the constant $\beta$: the velocity always makes the same angle with the radius.

#### (b) Radial and transverse components of the acceleration

> [!derivation] Acceleration in the polar basis
> **Law:** definition of acceleration; product rule
> **Source:** Notes.pdf, Eq. 1.64; Notes.pdf, Eq. 2.30; [Lecture 1, Slide 19]
>
> $$\begin{aligned}
> \mathbf a_0^P &= \frac{d}{dt}\left(\dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta\right) \quad &\text{(definition of acceleration)} \\
> &= \ddot r\,\mathbf e_r + \dot r\,\dot{\mathbf e}_r + (\dot r\dot\theta + r\ddot\theta)\,\mathbf e_\theta + r\dot\theta\,\dot{\mathbf e}_\theta \quad &\text{(product rule on each term)} \\
> &= \ddot r\,\mathbf e_r + \dot r\dot\theta\,\mathbf e_\theta + (\dot r\dot\theta + r\ddot\theta)\,\mathbf e_\theta - r\dot\theta^2\,\mathbf e_r \quad &\text{(derivatives of the unit vectors)} \\
> &= (\ddot r - r\dot\theta^2)\,\mathbf e_r + (r\ddot\theta + 2\dot r\dot\theta)\,\mathbf e_\theta \quad &\text{(grouping by unit vector)} \\
> a_r &= \beta^2 r\dot\theta^2 + \beta r\ddot\theta - r\dot\theta^2 = (\beta^2 - 1)r\dot\theta^2 + \beta r\ddot\theta \quad &\text{($\ddot r$ of the rates box)} \\
> a_\theta &= r\ddot\theta + 2\beta r\dot\theta\cdot\dot\theta = r\ddot\theta + 2\beta r\dot\theta^2 \quad &\text{($\dot r$ of the rates box)} \\
> a_r &= r\left[(\beta^2-1)n^2\delta^2t^{2n-2} + \beta n(n-1)\delta t^{n-2}\right] \quad &\text{($\dot\theta^2$ and $\ddot\theta$ substituted)} \\
> &= n\delta t^{n-2}\,r\left[(\beta^2-1)n\delta t^n + \beta(n-1)\right] \quad &\text{(common factor $n\delta t^{n-2}$, since $t^{2n-2} = t^{n-2}t^n$)} \\
> a_\theta &= n\delta t^{n-2}\,r\left[(n-1) + 2\beta n\delta t^n\right] \quad &\text{(same substitution and factor)}
> \end{aligned}$$
>
> $$\boxed{a_r = n\delta t^{n-2}\,\alpha e^{\beta\delta t^n}\left[(\beta^2-1)n\delta t^n + \beta(n-1)\right], \qquad a_\theta = n\delta t^{n-2}\,\alpha e^{\beta\delta t^n}\left[2\beta n\delta t^n + (n-1)\right]}$$
>
> **Units:** $[\delta t^{n-2}] = [\mathrm{T^{-2}}]$, $[\delta t^n] = 1$, so both are $[\mathrm{L\,T^{-2}}]$
> **Meaning:** for uniform rotation ($n$ equal to one) the bracket loses its constant term and the acceleration is set only by the square of the angular rate.

#### (c) Tangential and normal components of the velocity

The unit tangent makes a constant angle with $\mathbf e_r$; the fold-down triangle of the velocity gives its components.

![[attachments/EM-SOL/p02-tangent-triangle.svg]]

> [!derivation] Speed and unit tangent
> **Law:** the velocity is tangent to the path; unit tangent as the derivative with respect to the arc length
> **Source:** Notes.pdf, Eq. 2.9; Notes.pdf, Eq. 2.16; [Lecture 1, Slide 28]
>
> $$\begin{aligned}
> v &= \sqrt{v_r^2 + v_\theta^2} = \sqrt{\beta^2 r^2\dot\theta^2 + r^2\dot\theta^2} \quad &\text{(modulus in the orthonormal polar basis)} \\
> &= r\dot\theta\sqrt{1+\beta^2} \quad &\text{($r \gt 0$ and $\dot\theta \gt 0$ for $t \gt 0$)} \\
> \mathbf e_t &= \frac{\mathbf v_0^P}{\dot s} = \frac{r\dot\theta(\beta\,\mathbf e_r + \mathbf e_\theta)}{r\dot\theta\sqrt{1+\beta^2}} \quad &\text{(Eq. 2.16; $\dot s$ is $v$ because $s$ grows with $t$)} \\
> &= \cos\psi\,\mathbf e_r + \sin\psi\,\mathbf e_\theta \quad &\text{(triangle: hypotenuse $\sqrt{1+\beta^2}$, adjacent leg $\beta$ on $\mathbf e_r$, opposite leg 1 on $\mathbf e_\theta$)} \\
> \tan\psi &= \frac{1}{\beta} \quad &\text{(opposite over adjacent: constant angle $\psi$ between radius and tangent)}
> \end{aligned}$$
>
> $$\boxed{v_t = v = n\delta t^{n-1}\,\alpha e^{\beta\delta t^n}\sqrt{1+\beta^2}, \qquad v_n = 0, \qquad \mathbf e_t = \frac{\beta\,\mathbf e_r + \mathbf e_\theta}{\sqrt{1+\beta^2}}}$$
>
> **Units:** $[v] = [\mathrm{L\,T^{-1}}]$; $\mathbf e_t$ dimensionless
> **Meaning:** the velocity has no normal component, as for every motion (Eq. 2.16); the angle between the radius and the tangent never changes, which is why the curve is called equiangular.

> [!derivation] Principal normal, binormal and radius of curvature
> **Law:** definition of the normal vector and of the curvature; binormal completes the right-handed basis
> **Source:** Notes.pdf, Eq. 2.11; Notes.pdf, Eq. 2.12; Notes.pdf, Eq. 2.13; [Lecture 1, Slide 26]
>
> $$\begin{aligned}
> \frac{d\mathbf e_t}{dt} &= \frac{\beta\,\dot{\mathbf e}_r + \dot{\mathbf e}_\theta}{\sqrt{1+\beta^2}} \quad &\text{(the coefficients are constant)} \\
> &= \frac{\beta\dot\theta\,\mathbf e_\theta - \dot\theta\,\mathbf e_r}{\sqrt{1+\beta^2}} = \dot\theta\,\frac{-\mathbf e_r + \beta\,\mathbf e_\theta}{\sqrt{1+\beta^2}} \quad &\text{(derivatives of the unit vectors)} \\
> \frac{d\mathbf e_t}{ds} &= \frac{d\mathbf e_t}{dt}\,\frac{1}{\dot s} = \frac{\dot\theta}{r\dot\theta\sqrt{1+\beta^2}}\,\frac{-\mathbf e_r + \beta\,\mathbf e_\theta}{\sqrt{1+\beta^2}} \quad &\text{(chain rule)} \\
> \frac{1}{\rho} &= \left|\frac{d\mathbf e_t}{ds}\right| = \frac{1}{r\sqrt{1+\beta^2}} \quad &\text{(Eq. 2.12; the last fraction is a unit vector)} \\
> \mathbf e_n &= \frac{-\mathbf e_r + \beta\,\mathbf e_\theta}{\sqrt{1+\beta^2}} \quad &\text{(Eq. 2.11; $\dot\theta \gt 0$ keeps the sense)} \\
> \mathbf e_b &= \mathbf e_t\times\mathbf e_n = \frac{(\beta\,\mathbf e_r + \mathbf e_\theta)\times(-\mathbf e_r + \beta\,\mathbf e_\theta)}{1+\beta^2} \quad &\text{(definition)} \\
> &= \frac{\beta^2\,\mathbf e_r\times\mathbf e_\theta - \mathbf e_\theta\times\mathbf e_r}{1+\beta^2} = \frac{(\beta^2 + 1)\,\mathbf k_0}{1+\beta^2} = \mathbf k_0 \quad &\text{($\mathbf e_r\times\mathbf e_\theta = \mathbf k_0$, parallel products vanish)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_n = \frac{-\mathbf e_r + \beta\,\mathbf e_\theta}{\sqrt{1+\beta^2}}, \qquad \mathbf e_b = \mathbf k_0, \qquad \rho = r\sqrt{1+\beta^2} = \alpha e^{\beta\delta t^n}\sqrt{1+\beta^2}}$$
>
> **Units:** $[\rho] = [\mathrm{L}]$
> **Meaning:** $\mathbf e_n$ is $\mathbf e_t$ turned a right angle counterclockwise: the particle turns to its left, about $\mathbf k_0$, as $\theta$ grows.

> [!derivation] Change of basis from the polar to the intrinsic basis
> **Law:** simple rotation about the third axis; orthonormality of a change of basis matrix
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 1.15
>
> Seen along $\mathbf k_0$ (⊙), $B_F$ is $B_C$ turned counterclockwise by the constant angle $\psi$; the minus sign of the first component of $\mathbf e_n$ comes from the same right-hand rule as the minus sign of $\mathbf e_\theta$.
>
> $$\begin{aligned}
> \cos\psi &= \frac{\beta}{\sqrt{1+\beta^2}}, \quad \sin\psi = \frac{1}{\sqrt{1+\beta^2}} \quad &\text{(triangle of the tangent: adjacent $\beta$, opposite 1, hypotenuse $\sqrt{1+\beta^2}$)} \\
> \det[{}_CR_F] &= 1\cdot\left(\frac{\beta\cdot\beta}{1+\beta^2} - \frac{(-1)\cdot 1}{1+\beta^2}\right) = \frac{\beta^2 + 1}{1+\beta^2} = 1 \quad &\text{(expansion along the third row)} \\
> (RR^T)_{11} &= \frac{\beta^2 + 1}{1+\beta^2} = 1, \quad (RR^T)_{22} = \frac{1 + \beta^2}{1+\beta^2} = 1 \quad &\text{(rows times themselves)} \\
> (RR^T)_{12} &= \frac{\beta\cdot 1 + (-1)\cdot\beta}{1+\beta^2} = 0 \quad &\text{(row 1 times row 2)}
> \end{aligned}$$
>
> $$\boxed{[{}_CR_F] = \frac{1}{\sqrt{1+\beta^2}}\begin{pmatrix} \beta & -1 & 0 \\ 1 & \beta & 0 \\ 0 & 0 & \sqrt{1+\beta^2} \end{pmatrix}, \quad \det[{}_CR_F] = 1, \quad [{}_CR_F][{}_CR_F]^T = I}$$
>
> **Units:** dimensionless entries
> **Meaning:** the intrinsic basis is rigidly attached to the polar basis at the fixed angle $\psi$: a property of the logarithmic spiral alone.

#### (d) Tangential and normal components of the acceleration

> [!derivation] Intrinsic components of the acceleration
> **Law:** tangential and normal acceleration
> **Source:** Notes.pdf, Eq. 2.17; Notes.pdf, Eq. 2.18; [Lecture 1, Slide 28]
>
> $$\begin{aligned}
> a_t &= \ddot s = \frac{d}{dt}\left(\sqrt{1+\beta^2}\,r\dot\theta\right) \quad &\text{(Eq. 2.18)} \\
> &= \sqrt{1+\beta^2}\left(\dot r\dot\theta + r\ddot\theta\right) \quad &\text{(product rule)} \\
> &= \sqrt{1+\beta^2}\,r\left(\beta\dot\theta^2 + \ddot\theta\right) \quad &\text{($\dot r$ is $\beta r\dot\theta$)} \\
> &= \sqrt{1+\beta^2}\,n\delta t^{n-2}\,r\left[\beta n\delta t^n + (n-1)\right] \quad &\text{(rates substituted; factor $n\delta t^{n-2}$)} \\
> a_n &= \frac{\dot s^2}{\rho} = \frac{r^2\dot\theta^2(1+\beta^2)}{r\sqrt{1+\beta^2}} \quad &\text{(Eq. 2.18 with $\rho$ of part (c))} \\
> &= \sqrt{1+\beta^2}\,r\dot\theta^2 = \sqrt{1+\beta^2}\,n^2\delta^2t^{2n-2}\,r \quad &\text{(simplification)}
> \end{aligned}$$
>
> $$\boxed{a_t = \sqrt{1+\beta^2}\,n\delta t^{n-2}\,\alpha e^{\beta\delta t^n}\left[\beta n\delta t^n + n - 1\right], \qquad a_n = \sqrt{1+\beta^2}\,n^2\delta^2t^{2n-2}\,\alpha e^{\beta\delta t^n}}$$
>
> **Units:** $[\delta^2t^{2n-2}] = [\mathrm{T^{-2}}]$, so both are $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the normal acceleration is always positive (the path always bends to the same side); the tangential one changes the speed both because the radius grows and because the angular rate changes.

> [!derivation] Projection check of the intrinsic components
> **Law:** components of a vector by the dot product with the unit vectors
> **Source:** Notes.pdf, Eq. 1.28; Notes.pdf, Eq. 1.40
>
> $$\begin{aligned}
> \mathbf a_0^P\cdot\mathbf e_t &= \frac{\beta a_r + a_\theta}{\sqrt{1+\beta^2}} \quad &\text{(components in the orthonormal polar basis)} \\
> &= \frac{\beta(\beta^2-1)r\dot\theta^2 + \beta^2 r\ddot\theta + 2\beta r\dot\theta^2 + r\ddot\theta}{\sqrt{1+\beta^2}} \quad &\text{($a_r$ and $a_\theta$ of part (b))} \\
> &= \frac{(1+\beta^2)\left(\beta r\dot\theta^2 + r\ddot\theta\right)}{\sqrt{1+\beta^2}} \quad &\text{(common factor $1+\beta^2$)} \\
> \mathbf a_0^P\cdot\mathbf e_n &= \frac{-a_r + \beta a_\theta}{\sqrt{1+\beta^2}} \quad &\text{(same rule)} \\
> &= \frac{-(\beta^2-1)r\dot\theta^2 - \beta r\ddot\theta + \beta r\ddot\theta + 2\beta^2 r\dot\theta^2}{\sqrt{1+\beta^2}} = \frac{(1+\beta^2)r\dot\theta^2}{\sqrt{1+\beta^2}} \quad &\text{(the $\ddot\theta$ terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P\cdot\mathbf e_t = \sqrt{1+\beta^2}\,r(\beta\dot\theta^2 + \ddot\theta) = a_t, \qquad \mathbf a_0^P\cdot\mathbf e_n = \sqrt{1+\beta^2}\,r\dot\theta^2 = a_n}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** projecting the polar acceleration of part (b) gives the same intrinsic components as Eq. 2.17: the two routes agree.

#### (e) Radius of curvature and centre of curvature

The main plane shows the spiral, the polar and intrinsic bases at $P$ and the centre of curvature $C$.

![[attachments/EM-SOL/p02-spiral-plane.svg]]

> [!derivation] Radius of curvature and its centre
> **Law:** definition of curvature; the centre of curvature lies on the normal at distance $\rho$
> **Source:** Notes.pdf, Eq. 2.12; Notes.pdf, Sec. 2.4
>
> $$\begin{aligned}
> \rho &= r\sqrt{1+\beta^2} \quad &\text{(normal box of part (c))} \\
> \mathbf r_0^C &= \mathbf r_0^P + \rho\,\mathbf e_n \quad &\text{(Sec. 2.4)} \\
> &= r\,\mathbf e_r + r\sqrt{1+\beta^2}\,\frac{-\mathbf e_r + \beta\,\mathbf e_\theta}{\sqrt{1+\beta^2}} \quad &\text{(substitution)} \\
> &= r\,\mathbf e_r - r\,\mathbf e_r + \beta r\,\mathbf e_\theta = \beta r\,\mathbf e_\theta \quad &\text{(the radial terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\rho = r\sqrt{1+\beta^2} = \alpha\sqrt{1+\beta^2}\,e^{\beta\delta t^n}, \qquad \mathbf r_0^C = \beta r\,\mathbf e_\theta}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** the triangle $OPC$ has a right angle at $O$ (the segment $OC$ lies along $\mathbf e_\theta$, the segment $OP$ along $\mathbf e_r$): its legs are $r$ and the modulus of $\beta r$, and its hypotenuse $PC$ is $\rho$. The radius of curvature depends only on the shape, not on $\delta$ or $n$.

### Answers and Checks

> [!derivation] Answers (a) to (e)
> **Law:** collection of the boxed results, with $r = \alpha e^{\beta\delta t^n}$
> **Source:** Notes.pdf, Eqs. 2.29-2.30; Notes.pdf, Eqs. 2.16-2.18
>
> $$\begin{aligned}
> \text{(a)}\quad v_r &= \beta n\delta t^{n-1}\,r, \quad v_\theta = n\delta t^{n-1}\,r \quad &\text{(polar velocity)} \\
> \text{(b)}\quad a_r &= n\delta t^{n-2}\,r\left[(\beta^2-1)n\delta t^n + \beta(n-1)\right], \quad a_\theta = n\delta t^{n-2}\,r\left[2\beta n\delta t^n + n - 1\right] \quad &\text{(polar acceleration)} \\
> \text{(c)}\quad v_t &= \sqrt{1+\beta^2}\,n\delta t^{n-1}\,r, \quad v_n = 0 \quad &\text{(intrinsic velocity)} \\
> \text{(d)}\quad a_t &= \sqrt{1+\beta^2}\,n\delta t^{n-2}\,r\left[\beta n\delta t^n + n - 1\right], \quad a_n = \sqrt{1+\beta^2}\,n^2\delta^2 t^{2n-2}\,r \quad &\text{(intrinsic acceleration)} \\
> \text{(e)}\quad \rho &= r\sqrt{1+\beta^2} \quad &\text{(radius of curvature)}
> \end{aligned}$$
>
> $$\boxed{v_t = \sqrt{1+\beta^2}\,r\dot\theta,\quad v_n = 0,\quad a_t = \sqrt{1+\beta^2}\,r(\beta\dot\theta^2 + \ddot\theta),\quad a_n = \sqrt{1+\beta^2}\,r\dot\theta^2,\quad \rho = \alpha\sqrt{1+\beta^2}\,e^{\beta\delta t^n}}$$
>
> **Units:** velocities $[\mathrm{L\,T^{-1}}]$, accelerations $[\mathrm{L\,T^{-2}}]$, $\rho$ in $[\mathrm{L}]$
> **Meaning:** every component is proportional to the current radius: the spiral is self-similar.

> [!derivation] Limiting cases
> **Law:** the general result must reduce to the known particular motions
> **Source:** Notes.pdf, Eq. 2.30; Notes.pdf, Eq. 2.12
>
> $$\begin{aligned}
> \beta \to 0:\quad r &\to \alpha, \quad \rho \to \alpha, \quad v_r \to 0 \quad &\text{(the spiral becomes the circle of radius $\alpha$)} \\
> \beta \to 0:\quad a_r &\to -r\dot\theta^2, \quad a_\theta \to r\ddot\theta \quad &\text{(centripetal and angular acceleration of circular motion)} \\
> n = 1:\quad \ddot\theta &= 0, \quad a_t = \sqrt{1+\beta^2}\,\beta r\delta^2 \quad &\text{(uniform rotation: the speed still grows, with $r$)} \\
> \text{independent check:}\quad \frac{v^2}{a_n} &= \frac{(1+\beta^2)r^2\dot\theta^2}{\sqrt{1+\beta^2}\,r\dot\theta^2} = r\sqrt{1+\beta^2} \quad &\text{($\rho$ from Eq. 2.18 with $a_n$ from the projection box)}
> \end{aligned}$$
>
> $$\boxed{\beta \to 0:\ \rho \to \alpha,\ a_r \to -r\dot\theta^2; \qquad \frac{v^2}{\mathbf a_0^P\cdot\mathbf e_n} = r\sqrt{1+\beta^2} = \rho}$$
>
> **Units:** $[\mathrm{L}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the circle is recovered, and the radius of curvature found from the geometry (Eq. 2.12) matches the one found from the projected acceleration.

Check against the official key: the solution keys of Problems.pdf, p. 72 list Problem 2 with no answer, so there is no official result to compare with. The results are supported by the limiting cases and by the two independent routes to the intrinsic components (time derivative of the speed and projection of the polar acceleration).

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Particle on the logarithmic spiral (Problem 02)", "intro": "Sample values: α = 1 m, β = 0.15, δ = 1 rad/s and n = 1 (the archetype turns the radius at a constant angular rate, so the time law θ = δtⁿ is taken with n = 1; the readouts keep n as in the solution). The slider is the polar angle θ, and the time is t = (θ/δ)^(1/n); the default is the sample angle θ = 300°. The left view shows the spiral, r, the polar basis e_ρ, e_θ at P and the intrinsic basis e_t, e_n; the right view is the rotation of angle θ about k0 that takes B0 to the polar basis. The readouts are the components of parts (a) to (e).", "params": {"curve": "logspiral", "a": 1.0, "c": 0.15, "rate": 1.0, "accel": 0, "umin": 10, "umax": 540, "extent": 4.6, "delta": 1.0, "n": 1.0}, "defaults": {"u": 300}, "view": "top", "sliders": {"u": {"label": "Polar angle θ"}}, "readouts": [{"label": "Time t = (θ/δ)^(1/n)", "expr": "((u/delta)^(1/n))", "unit": "s", "digits": 4}, {"label": "r = α e^(βθ)", "expr": "a*exp(c*u)", "unit": "m", "digits": 4}, {"label": "(a) v_r = β n δ t^(n−1) r", "expr": "c*n*delta*((u/delta)^(1/n))^(n - 1)*a*exp(c*u)", "unit": "m/s", "digits": 4}, {"label": "(a) v_θ = n δ t^(n−1) r", "expr": "n*delta*((u/delta)^(1/n))^(n - 1)*a*exp(c*u)", "unit": "m/s", "digits": 4}, {"label": "(b) a_r = n δ t^(n−2) r [(β² − 1) n δ tⁿ + β(n − 1)]", "expr": "n*delta*((u/delta)^(1/n))^(n - 2)*a*exp(c*u)*((c^2 - 1)*n*delta*((u/delta)^(1/n))^n + c*(n - 1))", "unit": "m/s²", "digits": 4}, {"label": "(b) a_θ = n δ t^(n−2) r [2β n δ tⁿ + n − 1]", "expr": "n*delta*((u/delta)^(1/n))^(n - 2)*a*exp(c*u)*(2*c*n*delta*((u/delta)^(1/n))^n + n - 1)", "unit": "m/s²", "digits": 4}, {"label": "(c) v_t = √(1 + β²) n δ t^(n−1) r (v_n is zero)", "expr": "sqrt(1 + c^2)*n*delta*((u/delta)^(1/n))^(n - 1)*a*exp(c*u)", "unit": "m/s", "digits": 4}, {"label": "(d) a_t = √(1 + β²) n δ t^(n−2) r [β n δ tⁿ + n − 1]", "expr": "sqrt(1 + c^2)*n*delta*((u/delta)^(1/n))^(n - 2)*a*exp(c*u)*(c*n*delta*((u/delta)^(1/n))^n + n - 1)", "unit": "m/s²", "digits": 4}, {"label": "(d) a_n = √(1 + β²) n² δ² t^(2n−2) r", "expr": "sqrt(1 + c^2)*n^2*delta^2*((u/delta)^(1/n))^(2*n - 2)*a*exp(c*u)", "unit": "m/s²", "digits": 4}, {"label": "(e) Radius of curvature ρ = r √(1 + β²)", "expr": "a*exp(c*u)*sqrt(1 + c^2)", "unit": "m", "digits": 4}, {"label": "Angle ψ from e_r to e_t, cot ψ = β", "expr": "deg(atan(1/c))", "unit": "deg", "digits": 2}]}

