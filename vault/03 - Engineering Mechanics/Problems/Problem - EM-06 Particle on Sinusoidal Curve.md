---
type: problem
subject: Engineering Mechanics
unit: 1
id: prob-06
title: "Problem 06: Particle on Sinusoidal Curve"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 06: Particle on Sinusoidal Curve"
heading_solution: "Problem 06: Particle on Sinusoidal Curve"
tags: [engineering-mechanics, problem, topic-1]
---
# Problem 06: Particle on Sinusoidal Curve

## Statement

A point particle $P$ travels along a curve given by:

$$ y = \sin x $$

with a velocity along $x$ given by $\dot{x} = 1$.

* **(a)** Find the intrinsic, unitary vector basis associated to the curve.
* **(b)** Express $x$ as a function of an arc length parameter, $s$. You can leave your solution as a function of an integral.
* **(c)** Find the tangent and normal acceleration components of $P$ as a function of $x$.
* **(d)** Write the radius of curvature of the trajectory as a function of $x$.


## Solution

### Reference Frames, Bases and Coordinates

The particle $P$ moves on a fixed plane curve, the graph of the sine function, with a prescribed horizontal rate. The intrinsic (Frenet-Serret) basis of the trajectory is built from the definitions of Notes.pdf, Sec. 2.4, and the accelerations from the definitions of Sec. 2.5.

| Symbol | Meaning | Units |
| :--- | :--- | :--- |
| $S_0 = \{O;\ \mathbf i_0, \mathbf j_0, \mathbf k_0\}$ | fixed frame; the curve lies in the plane of $\mathbf i_0$ (right) and $\mathbf j_0$ (up); $\mathbf k_0$ out of the paper (⊙) | - |
| $B_F = \{\mathbf e_t, \mathbf e_n, \mathbf e_b\}$ | intrinsic basis at $P$: tangent, principal normal (toward the centre of curvature), binormal $\mathbf e_t \times \mathbf e_n$ | - |
| $\mathbf e_\perp$ | auxiliary unit normal, $\mathbf k_0 \times \mathbf e_t$ (the tangent turned a right angle counterclockwise) | - |
| $x$, $y$ | Cartesian coordinates of $P$; the curve is $y = \sin x$ | m |
| $\gamma$ | angle from $\mathbf i_0$ to $\mathbf e_t$, counterclockwise with $\mathbf k_0$ ⊙ (the angle of Notes.pdf, Eq. 2.19) | rad |
| $s$ | arc length along the curve, measured from the origin $O$ | m |
| $L(x)$ | metric factor $\sqrt{1 + \cos^2 x}$, the arc length per unit of abscissa | - |
| $\dot x = 1$ | prescribed horizontal rate | m/s |
| $\sigma$ | sign that orients the normal toward the centre of curvature, $\sigma = -\operatorname{sgn}(\sin x)$ | - |

Hypotheses and degrees of freedom:

- The data are read in SI units: the sine curve carries a length scale $\ell$ of 1 m (height and abscissa in metres, the argument of the sine in units of $\ell$) and the horizontal rate is 1 m/s; with that length scale every formula below keeps its dimensions.
- The particle starts at the origin, so at the initial instant $x$ is zero and the arc length is measured from there.
- The curve is a holonomic, time-independent constraint in the plane: one degree of freedom, the abscissa $x$, whose time law is given. There is no dynamics, so the forces section is omitted.
- At the inflection points (zero $\sin x$) the curvature vanishes and the principal normal is not defined (Notes.pdf, footnote 12 of Sec. 2.4); the intrinsic basis is given for the other points.

![[attachments/EM-SOL/p06-curve-plane.svg]]

### Change of Basis and Position Vector

> [!derivation] Position vector and arc length element
> **Law:** definition of the position vector; length of the differential displacement along the curve
> **Source:** Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 2.9; Notes.pdf, Eq. 2.19
>
> The differential displacement along the curve is the hypotenuse of a right triangle whose horizontal leg is the increment of abscissa and whose vertical leg is the increment of height.
>
> $$\begin{aligned}
> \mathbf r_0^P &= x\,\mathbf i_0 + \sin x\,\mathbf j_0 \quad &\text{(Cartesian coordinates of a point of the curve)} \\
> \frac{d\mathbf r_0^P}{dx} &= \mathbf i_0 + \cos x\,\mathbf j_0 \quad &\text{(derivative with respect to $x$; $\tfrac{d}{dx}\sin x = \cos x$)} \\
> dy &= \cos x\,dx \quad &\text{(vertical leg of the differential triangle)} \\
> ds^2 &= dx^2 + dy^2 = (1 + \cos^2 x)\,dx^2 \quad &\text{(Pythagoras in the differential triangle)} \\
> ds &= \sqrt{1 + \cos^2 x}\,dx = L\,dx \quad &\text{(positive root: $s$ grows with $x$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = x\,\mathbf i_0 + \sin x\,\mathbf j_0,\qquad ds = L(x)\,dx,\quad L(x) = \sqrt{1 + \cos^2 x}}$$
>
> **Units:** $[\mathrm{L}]$ for the position; $L$ is $[\mathrm{L}]/[\mathrm{L}] = [1]$
> **Meaning:** the metric factor lies between 1 (at the crests, where the curve is horizontal) and the square root of 2 (at the inflection points, where the slope is 1 in magnitude).

> [!derivation] Tangent unit vector and its angle
> **Law:** the tangent unit vector is the derivative of the position with respect to the arc length
> **Source:** Notes.pdf, Eq. 2.9; Notes.pdf, Eq. 2.19
>
> In the differential triangle the hypotenuse is the arc element, the leg adjacent to the angle of the tangent is the horizontal increment and the opposite leg is the vertical increment.
>
> $$\begin{aligned}
> \mathbf e_t &= \frac{d\mathbf r_0^P}{ds} = \frac{d\mathbf r_0^P}{dx}\,\frac{dx}{ds} \quad &\text{(chain rule)} \\
> &= \frac{\mathbf i_0 + \cos x\,\mathbf j_0}{L} \quad &\text{(derivative of the previous box; $dx/ds$ is $1/L$)} \\
> \cos\gamma &= \frac{dx}{ds} = \frac{1}{L} \quad &\text{(adjacent leg over hypotenuse)} \\
> \sin\gamma &= \frac{dy}{ds} = \frac{\cos x}{L} \quad &\text{(opposite leg over hypotenuse)} \\
> \tan\gamma &= \cos x \quad &\text{(quotient: the slope of the curve)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_t = \frac{\mathbf i_0 + \cos x\,\mathbf j_0}{\sqrt{1 + \cos^2 x}} = \cos\gamma\,\mathbf i_0 + \sin\gamma\,\mathbf j_0,\qquad \gamma = \arctan(\cos x)}$$
>
> **Units:** $[1]$
> **Meaning:** the tangent always points forward (positive horizontal component) and its angle swings between minus and plus 45 degrees, reached at the inflection points.

![[attachments/EM-SOL/p06-rotation-view.svg]]

> [!derivation] Auxiliary normal and the change of basis to the tangent basis
> **Law:** rotation of the basis by the angle of the tangent about $\mathbf k_0$; change of basis matrix
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15
>
> The auxiliary normal is the tangent turned a right angle counterclockwise about $\mathbf k_0$ ⊙ (right-hand rule). In the view along $\mathbf k_0$ its leg adjacent to the angle of the tangent lies along $\mathbf j_0$ and its opposite leg points toward $-\mathbf i_0$, which explains the minus sign.
>
> $$\begin{aligned}
> \mathbf e_\perp &= \mathbf k_0 \times \mathbf e_t = \cos\gamma\,(\mathbf k_0 \times \mathbf i_0) + \sin\gamma\,(\mathbf k_0 \times \mathbf j_0) \quad &\text{(distributive property)} \\
> &= \cos\gamma\,\mathbf j_0 - \sin\gamma\,\mathbf i_0 \quad &\text{(right-handed products: k0 cross i0 is j0, k0 cross j0 is minus i0)} \\
> &= \frac{-\cos x\,\mathbf i_0 + \mathbf j_0}{L} \quad &\text{(sine and cosine of the angle of the tangent)} \\
> \det[{}_0R_\gamma] &= 1\cdot(\cos^2\gamma + \sin^2\gamma) = 1 \quad &\text{(expansion along the third row)} \\
> ([{}_0R_\gamma][{}_0R_\gamma]^T)_{12} &= \cos\gamma\sin\gamma - \sin\gamma\cos\gamma = 0 \quad &\text{(row 1 times row 2)} \\
> ([{}_0R_\gamma][{}_0R_\gamma]^T)_{11} &= ([{}_0R_\gamma][{}_0R_\gamma]^T)_{22} = \cos^2\gamma + \sin^2\gamma = 1 \quad &\text{(rows of unit length)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_\gamma] = \frac{1}{L}\begin{pmatrix} 1 & -\cos x & 0 \\ \cos x & 1 & 0 \\ 0 & 0 & L \end{pmatrix},\qquad \det = 1,\qquad RR^T = I}$$
>
> **Units:** $[1]$
> **Meaning:** the columns are the tangent, the auxiliary normal and the out-of-plane vector written in the fixed basis; the pair turns with the slope of the curve.

### Kinematics

> [!derivation] Time law, velocity and speed
> **Law:** definition of velocity in $S_0$; chain rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.16; Problems.pdf, p. 7
>
> $$\begin{aligned}
> x(t) &= x(0) + \int_0^t 1\,dt' = 0 + [t']_0^t = t \quad &\text{(prescribed rate; Barrow's rule)} \\
> \mathbf v_0^P &= \dot x\,\mathbf i_0 + \frac{d}{dt}(\sin x)\,\mathbf j_0 \quad &\text{(derivative of the position; fixed basis)} \\
> &= \dot x\,\mathbf i_0 + \cos x\,\dot x\,\mathbf j_0 \quad &\text{(chain rule)} \\
> &= \mathbf i_0 + \cos x\,\mathbf j_0 = L\,\mathbf e_t \quad &\text{(unit horizontal rate; tangent of the previous section)} \\
> \dot s &= \frac{ds}{dx}\,\dot x = L \quad &\text{(chain rule with the arc element)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \mathbf i_0 + \cos x\,\mathbf j_0 = \dot s\,\mathbf e_t,\qquad \dot s = v = \sqrt{1 + \cos^2 x}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the velocity is tangent to the curve, as Notes.pdf, Eq. 2.16 states; the speed is largest at the inflection points, where the curve is steepest.

> [!derivation] Rotation rate of the tangent and derivatives of the unit vectors
> **Law:** derivative of a unit vector rotating with angular velocity $\boldsymbol\omega$; vector products written out
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 1.56
>
> $$\begin{aligned}
> \dot\gamma &= \frac{d}{dt}\arctan(\cos x) = \frac{1}{1 + \cos^2 x}\,\frac{d}{dt}\cos x \quad &\text{(chain rule; derivative of the arctangent)} \\
> &= \frac{-\sin x\,\dot x}{1 + \cos^2 x} = -\frac{\sin x}{L^2} \quad &\text{(chain rule; unit horizontal rate)} \\
> \boldsymbol\omega_{\gamma,0} &= \dot\gamma\,\mathbf k_0 \quad &\text{(rotation about $\mathbf k_0$ by $\gamma$)} \\
> \dot{\mathbf e}_t &= \dot\gamma\,\mathbf k_0 \times (\cos\gamma\,\mathbf i_0 + \sin\gamma\,\mathbf j_0) \quad &\text{(Notes Eq. 1.62)} \\
> &= \dot\gamma\,(\cos\gamma\,\mathbf j_0 - \sin\gamma\,\mathbf i_0) = \dot\gamma\,\mathbf e_\perp \quad &\text{(right-handed products; definition of $\mathbf e_\perp$)} \\
> \dot{\mathbf e}_\perp &= \dot\gamma\,\mathbf k_0 \times (-\sin\gamma\,\mathbf i_0 + \cos\gamma\,\mathbf j_0) \quad &\text{(Notes Eq. 1.62)} \\
> &= \dot\gamma\left(-\sin\gamma\,(\mathbf k_0\times\mathbf i_0) + \cos\gamma\,(\mathbf k_0\times\mathbf j_0)\right) \quad &\text{(distribute $\mathbf k_0\times$ over the two terms)} \\
> &= \dot\gamma\left(-\sin\gamma\,\mathbf j_0 - \cos\gamma\,\mathbf i_0\right) = -\dot\gamma\,\mathbf e_t \quad &\text{($\mathbf k_0\times\mathbf i_0 = \mathbf j_0$, $\mathbf k_0\times\mathbf j_0 = -\mathbf i_0$; definition of $\mathbf e_t$)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_t = -\frac{\sin x}{L^2}\,\mathbf e_\perp,\qquad \dot{\mathbf e}_\perp = \frac{\sin x}{L^2}\,\mathbf e_t}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** on the arches above the axis the tangent turns clockwise, on the arches below it turns counterclockwise; it stops turning at the inflection points.

#### (a) Intrinsic unit basis

> [!derivation] Curvature and principal normal
> **Law:** derivative of the tangent with respect to the arc length; definition of the normal and of the curvature
> **Source:** Notes.pdf, Eq. 2.11; Notes.pdf, Eq. 2.12; Notes.pdf, Eq. 2.15
>
> $$\begin{aligned}
> \frac{d\mathbf e_t}{ds} &= \frac{\dot{\mathbf e}_t}{\dot s} \quad &\text{(chain rule: derivative in time over the rate of $s$)} \\
> &= -\frac{\sin x}{L^3}\,\mathbf e_\perp \quad &\text{(previous two boxes)} \\
> \left|\frac{d\mathbf e_t}{ds}\right| &= \frac{|\sin x|}{L^3} = \kappa = \frac{1}{\rho} \quad &\text{(norm; $\mathbf e_\perp$ is a unit vector)} \\
> \mathbf e_n &= \frac{d\mathbf e_t/ds}{|d\mathbf e_t/ds|} = -\operatorname{sgn}(\sin x)\,\mathbf e_\perp = \sigma\,\mathbf e_\perp \quad &\text{(division by the norm, nonzero $\sin x$)} \\
> &= \sigma\,\frac{-\cos x\,\mathbf i_0 + \mathbf j_0}{L} \quad &\text{(components of $\mathbf e_\perp$)} \\
> \mathbf e_b &= \mathbf e_t \times \mathbf e_n = \sigma\,\mathbf e_t \times (\mathbf k_0 \times \mathbf e_t) \quad &\text{(definition of the binormal)} \\
> &= \sigma\left((\mathbf e_t\cdot\mathbf e_t)\,\mathbf k_0 - (\mathbf e_t\cdot\mathbf k_0)\,\mathbf e_t\right) = \sigma\,\mathbf k_0 \quad &\text{(double vector product, Notes Eq. 1.37; $\mathbf e_t$ lies in the plane)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_t = \frac{\mathbf i_0 + \cos x\,\mathbf j_0}{\sqrt{1 + \cos^2 x}},\quad \mathbf e_n = \operatorname{sgn}(\sin x)\,\frac{\cos x\,\mathbf i_0 - \mathbf j_0}{\sqrt{1 + \cos^2 x}},\quad \mathbf e_b = -\operatorname{sgn}(\sin x)\,\mathbf k_0}$$
>
> **Units:** $[1]$ for the unit vectors; $\kappa$ is $[\mathrm{L^{-1}}]$
> **Meaning:** on the arches above the axis the curve is concave down and the normal points down, toward the centre of curvature below; on the arches below the axis it points up. The binormal is constant on each arch and flips at each inflection point.

> [!derivation] Change of basis matrix to the intrinsic basis
> **Law:** columns are the intrinsic unit vectors in the fixed basis; orthogonality and determinant checked
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 2.13
>
> $$\begin{aligned}
> \det[{}_0R_F] &= \sigma\cdot\left(\frac{1}{L}\cdot\frac{\sigma}{L} - \frac{-\sigma\cos x}{L}\cdot\frac{\cos x}{L}\right) \quad &\text{(expansion along the third row)} \\
> &= \sigma^2\,\frac{1 + \cos^2 x}{L^2} = 1 \quad &\text{($\sigma^2$ is 1; definition of $L$)} \\
> (RR^T)_{11} &= \frac{1 + \cos^2 x}{L^2} = 1,\quad (RR^T)_{22} = \frac{\cos^2 x + 1}{L^2} = 1 \quad &\text{(rows 1 and 2 of unit length)} \\
> (RR^T)_{12} &= \frac{\cos x - \sigma^2\cos x}{L^2} = 0,\quad (RR^T)_{33} = \sigma^2 = 1 \quad &\text{(rows 1 and 2 orthogonal; row 3 unit)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_F] = \frac{1}{L}\begin{pmatrix} 1 & -\sigma\cos x & 0 \\ \cos x & \sigma & 0 \\ 0 & 0 & \sigma L \end{pmatrix},\qquad \det[{}_0R_F] = 1,\qquad [{}_0R_F][{}_0R_F]^T = I}$$
>
> **Units:** $[1]$
> **Meaning:** the intrinsic basis is right-handed on every arch: when the normal flips, the binormal flips too, so the determinant stays 1.

#### (b) Abscissa as a function of the arc length

> [!derivation] Arc length as an integral and its inversion
> **Law:** integration of the arc element with Barrow's rule; inverse of a strictly increasing function
> **Source:** Notes.pdf, Sec. 2.3; Notes.pdf, Eq. 2.19
>
> $$\begin{aligned}
> s(x) &= \int_0^x \frac{ds}{du}\,du = \int_0^x \sqrt{1 + \cos^2 u}\,du \quad &\text{(arc element, origin of $s$ at the origin $O$)} \\
> \frac{ds}{dx} &= \sqrt{1 + \cos^2 x} \ge 1 \gt 0 \quad &\text{(derivative of the integral with respect to its upper limit)} \\
> x &\le s(x) \le \sqrt 2\,x \quad &\text{(bounds of the integrand, for positive $x$)} \\
> s(x + \pi) &= s(x) + s(\pi) \quad &\text{(the integrand has period $\pi$)} \\
> x &= s^{-1}(s) \quad &\text{(strictly increasing function: unique inverse)}
> \end{aligned}$$
>
> $$\boxed{s(x) = \int_0^x \sqrt{1 + \cos^2 u}\,du,\qquad x = s^{-1}(s),\qquad s(\pi) \approx 3.8202\ \mathrm{m}}$$
>
> **Units:** the integrand is $[1]$ and $du$ is $[\mathrm{L}]$, so $s$ is $[\mathrm{L}]$
> **Meaning:** the integral has no elementary antiderivative (extension: it is an incomplete elliptic integral of the second kind), so the statement allows leaving it as an integral; along one arch the particle travels 3.82 m while advancing 3.14 m.

#### (c) Tangential and normal acceleration

> [!derivation] Acceleration in the fixed basis
> **Law:** definition of acceleration; product and chain rules
> **Source:** Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \mathbf a_0^P &= \frac{d}{dt}\left(\dot x\,\mathbf i_0 + \cos x\,\dot x\,\mathbf j_0\right) \quad &\text{(definition of acceleration)} \\
> &= \ddot x\,\mathbf i_0 + \left(-\sin x\,\dot x^2 + \cos x\,\ddot x\right)\mathbf j_0 \quad &\text{(product rule; chain rule on $\cos x$)} \\
> &= -\sin x\,\mathbf j_0 \quad &\text{(unit rate, zero second derivative)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = -\sin x\,\mathbf j_0}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the horizontal motion is uniform, so the only acceleration is vertical, the second derivative of the height.

> [!derivation] Intrinsic components of the acceleration
> **Law:** derivative of the velocity written in the intrinsic basis
> **Source:** Notes.pdf, Eq. 2.17; Notes.pdf, Eq. 2.18
>
> $$\begin{aligned}
> \mathbf a_0^P &= \frac{d}{dt}\left(\dot s\,\mathbf e_t\right) = \ddot s\,\mathbf e_t + \dot s\,\dot{\mathbf e}_t \quad &\text{(product rule)} \\
> \ddot s &= \frac{d}{dt}\sqrt{1 + \cos^2 x} = \frac{2\cos x\,(-\sin x)\,\dot x}{2\sqrt{1 + \cos^2 x}} = -\frac{\sin x\cos x}{L} \quad &\text{(chain rule twice)} \\
> \dot s\,\dot{\mathbf e}_t &= L\left(-\frac{\sin x}{L^2}\right)\mathbf e_\perp = -\frac{\sin x}{L}\,\sigma\,\mathbf e_n \quad &\text{(rotation of the tangent; $\mathbf e_\perp$ is $\sigma\,\mathbf e_n$)} \\
> -\sigma\sin x &= \operatorname{sgn}(\sin x)\sin x = |\sin x| \quad &\text{(definition of $\sigma$)} \\
> a_t &= -\frac{\sin x\cos x}{L},\quad a_n = \frac{|\sin x|}{L} \quad &\text{(components along $\mathbf e_t$ and $\mathbf e_n$)}
> \end{aligned}$$
>
> $$\boxed{a_t = -\frac{\sin x\cos x}{\sqrt{1 + \cos^2 x}},\qquad a_n = \frac{|\sin x|}{\sqrt{1 + \cos^2 x}}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the speed depends only on the slope, so it rises toward the inflection points and falls toward the crests and troughs, and the tangential acceleration is negative wherever $\sin x\cos x$ is positive; the normal acceleration is never negative, because the normal points to the centre of curvature.

#### (d) Radius of curvature

> [!derivation] Radius of curvature
> **Law:** normal acceleration equals the square of the speed over the radius of curvature
> **Source:** Notes.pdf, Eq. 2.18; Notes.pdf, Eq. 2.12
>
> $$\begin{aligned}
> \rho &= \frac{\dot s^2}{a_n} \quad &\text{(Notes Eq. 2.18 solved for $\rho$)} \\
> &= \frac{1 + \cos^2 x}{|\sin x|/\sqrt{1 + \cos^2 x}} \quad &\text{(speed and normal acceleration)} \\
> &= \frac{(1 + \cos^2 x)^{3/2}}{|\sin x|} \quad &\text{(product of the powers of $L$)} \\
> \frac{1}{\kappa} &= \frac{L^3}{|\sin x|} \quad &\text{(curvature of part (a), same result)}
> \end{aligned}$$
>
> $$\boxed{\rho(x) = \frac{\left(1 + \cos^2 x\right)^{3/2}}{|\sin x|}}$$
>
> **Units:** $[\mathrm{L^2T^{-2}}]/[\mathrm{L\,T^{-2}}] = [\mathrm{L}]$
> **Meaning:** the radius is smallest at the crests and troughs (1 m) and grows without bound at the inflection points, where the curve is locally straight.

![[attachments/EM-SOL/p06-osculating-circles.svg]]

### Answers and Checks

> [!derivation] Answers to (a) to (d)
> **Law:** collection of the results
> **Source:** Problems.pdf, p. 7
>
> $$\begin{aligned}
> \mathbf e_t &= \frac{\mathbf i_0 + \cos x\,\mathbf j_0}{L},\quad \mathbf e_n = \operatorname{sgn}(\sin x)\,\frac{\cos x\,\mathbf i_0 - \mathbf j_0}{L},\quad \mathbf e_b = -\operatorname{sgn}(\sin x)\,\mathbf k_0 \quad &\text{(part (a))} \\
> s &= \int_0^x \sqrt{1 + \cos^2 u}\,du,\quad x = s^{-1}(s) \quad &\text{(part (b))} \\
> a_t &= -\frac{\sin x\cos x}{L},\quad a_n = \frac{|\sin x|}{L} \quad &\text{(part (c))}
> \end{aligned}$$
>
> $$\boxed{\rho = \frac{\left(1 + \cos^2 x\right)^{3/2}}{|\sin x|},\qquad L = \sqrt{1 + \cos^2 x}}$$
>
> **Units:** $[1]$, $[\mathrm{L}]$, $[\mathrm{L\,T^{-2}}]$, $[\mathrm{L}]$
> **Meaning:** the intrinsic description of the motion on the sine curve, valid away from the inflection points for the normal and binormal.

> [!derivation] Check: projections of the Cartesian acceleration
> **Law:** components of a vector on an orthonormal basis are dot products
> **Source:** Notes.pdf, Eq. 1.28; Notes.pdf, Eq. 1.40
>
> $$\begin{aligned}
> \mathbf a_0^P\cdot\mathbf e_t &= (-\sin x\,\mathbf j_0)\cdot\frac{\mathbf i_0 + \cos x\,\mathbf j_0}{L} = -\frac{\sin x\cos x}{L} \quad &\text{(only the $\mathbf j_0$ components multiply)} \\
> \mathbf a_0^P\cdot\mathbf e_n &= (-\sin x\,\mathbf j_0)\cdot\operatorname{sgn}(\sin x)\,\frac{\cos x\,\mathbf i_0 - \mathbf j_0}{L} = \frac{|\sin x|}{L} \quad &\text{(same; $\operatorname{sgn}(\sin x)\sin x$ is $|\sin x|$)} \\
> a_t^2 + a_n^2 &= \frac{\sin^2 x\,(\cos^2 x + 1)}{1 + \cos^2 x} = \sin^2 x \quad &\text{(sum of the squares)}
> \end{aligned}$$
>
> $$\boxed{a_t^2 + a_n^2 = \left|\mathbf a_0^P\right|^2 = \sin^2 x}$$
>
> **Units:** $[\mathrm{L^2T^{-4}}]$
> **Meaning:** the intrinsic route and the Cartesian route give the same acceleration.

> [!derivation] Limiting cases
> **Law:** evaluation at special points of the curve
> **Source:** Notes.pdf, Eq. 2.18
>
> $$\begin{aligned}
> x = \tfrac{\pi}{2} &: \ L = 1,\ \mathbf e_t = \mathbf i_0,\ \mathbf e_n = -\mathbf j_0,\ a_t = 0,\ a_n = 1,\ \rho = 1 \quad &\text{(crest: horizontal tangent, centre of curvature below)} \\
> x = \tfrac{\pi}{4} &: \ L^2 = \tfrac{3}{2},\ a_t = -\tfrac{1/2}{\sqrt{3/2}} \approx -0.408,\ \rho = \frac{(3/2)^{3/2}}{\sqrt 2/2} = \tfrac{3\sqrt 3}{2} \approx 2.598 \quad &\text{(climbing: the speed decreases)} \\
> x \to k\pi &: \ a_n \to 0,\ \rho \to \infty \quad &\text{(inflection points: locally straight)}
> \end{aligned}$$
>
> $$\boxed{\rho\!\left(\tfrac{\pi}{2}\right) = 1\ \mathrm{m},\qquad \rho\!\left(\tfrac{\pi}{4}\right) = \tfrac{3\sqrt 3}{2}\ \mathrm{m},\qquad \rho(k\pi) \to \infty}$$
>
> **Units:** $[\mathrm{L}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** at the crest the radius equals the inverse of the second derivative of the height, as for any graph at a horizontal tangent; at the inflection points the normal is not defined.

Check against the official key: the solution keys of Problems.pdf, p. 72 list item 6 with no answer, so the results are verified independently: the intrinsic acceleration agrees with the projections of the Cartesian acceleration, the radius of curvature agrees with the curvature of part (a), the limiting cases above hold, and a numerical quadrature (midpoint rule, 200000 intervals) gives the arc length of one arch, 3.8202 m.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Particle on the curve y = sin x (Problem 06)", "intro": "Data of the statement: ẋ = 1 m/s, lengths in metres. The front view is the plane of the curve, with the y of the statement along the vertical axis of the view. The slider is the abscissa x; the default x = 0 is the start at the origin read in the solution, an inflection point, where the normal and the binormal are not defined and the radius of curvature is infinite (shown as a dash). Move x to see e_t, e_n and e_b; at the crest x = π/2 the readouts give ρ = 1 m. The archetype computes its speed and accelerations from the same curve and rate, so they agree with the readouts of the solution.", "params": {"curve": "sine", "a": 1, "k": 1, "rate": 1, "accel": 0, "umin": -3.1416, "umax": 3.1416, "extent": 3.4}, "defaults": {"u": 0}, "view": "front", "sliders": {"u": {"label": "Abscissa x (m)", "step": 0.0157}}, "readouts": [{"label": "Time t = x (ẋ = 1 m/s from the origin)", "expr": "u", "unit": "s", "digits": 4}, {"label": "Speed ṡ = L = √(1 + cos² x)", "expr": "sqrt(1 + cos(u)^2)", "unit": "m/s", "digits": 4}, {"label": "Angle γ of e_t, tan γ = cos x", "expr": "deg(atan(cos(u)))", "unit": "deg", "digits": 2}, {"label": "(c) a_t = −sin x cos x/L", "expr": "-sin(u)*cos(u)/sqrt(1 + cos(u)^2)", "unit": "m/s²", "digits": 4}, {"label": "(c) a_n = |sin x|/L", "expr": "abs(sin(u))/sqrt(1 + cos(u)^2)", "unit": "m/s²", "digits": 4}, {"label": "|a| = |sin x| (a = −sin x j0)", "expr": "abs(sin(u))", "unit": "m/s²", "digits": 4}, {"label": "(d) ρ = (1 + cos² x)^(3/2)/|sin x| (dash: infinite)", "expr": "(1 + cos(u)^2)^1.5/abs(sin(u))", "unit": "m", "digits": 4}]}









