---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-25
title: "Problem 25: Ijon Tichy's Space Walk"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 25: Ijon Tichy's Space Walk"
heading_solution: "Problem 25: Ijon Tichy's Space Walk"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 25: Ijon Tichy's Space Walk

## Statement

A spacecraft $S$ is orbiting a celestial body $F$. The trajectory of the spacecraft with respect to an inertial reference frame $Fxy$ is given by

$$ r = \frac{p}{1 + e\cos\nu}, $$

where $p$ and $e$ are known constants and $\nu(t)$ is a known function of time. The space explorer Ijon Tichy needs to perform some extra-vehicular activities during his Seventh Voyage (footnote 1: *The Star Diaries* by Stanislaw Lem). He attaches himself with a massless cord of length $L$ to the spacecraft and goes for a space walk. The cord remains in tension at all times. The astronaut is very light compared to the spacecraft, so his motion does not perturb the motion of the spacecraft. Furthermore, we assume that we can consider him as a point particle of mass $m$. We define a moving reference frame $Sx_1y_1$ as depicted in the figure.

![[attachments/EM/T5-P25-figure.png]]
*Figure: Spacecraft S on its orbit around F, true anomaly ν, moving axes Sx1 (radial) and Sy1, astronaut on a cord of length L at angle θ from Sx1 Source: Problems.pdf, p. 13.*

* **(a)** Determine the acceleration of the spacecraft with respect to $Fxy$ as a function of time.
* **(b)** Determine the tangent vector to the trajectory of $S$ as a function of time.
* **(c)** Determine the relative velocity and relative acceleration of Ijon Tichy with respect to $Sx_1y_1$ as a function of $\theta$ and its time derivatives.
* **(d)** Determine the fictitious forces acting on Ijon Tichy if we analyze the problem with respect to the frame $Sx_1y_1$.

The length $L$ is very small compared to the distance between $F$ and $S$. This allows us to take an approximation: in the following, assume that the gravitational acceleration on the astronaut and on the spacecraft are exactly the same vector (magnitude and direction) as a function of time. (In actual problems the small differences in gravity at the position of the astronaut and the spacecraft can give rise to small but important effects, and this approximation is usually not taken for that reason.)

* **(e)** Write down one ordinary differential equation that once solved (with given initial conditions) would yield the angle $\theta$ as a function of time (you do not need to solve it).
* **(f)** Assuming that you solved the previous equation, and therefore knew $\theta(t)$, determine the value of the tension on the cord as a function of time.

---


## Solution

### Reference Frames, Bases and Coordinates

A spacecraft $S$ moves on a conic of semi-latus rectum $p$ and eccentricity $e$ about the body $F$, with the true anomaly $\nu(t)$ a known function of time; the astronaut $P$, of mass $m$, is tied to it by a massless cord of length $L$ that stays taut, and the frame $Sx_1y_1$ of the figure moves with the spacecraft (Problems.pdf, p. 13). The statement asks for the acceleration and the unit tangent of the spacecraft, the relative velocity and acceleration of the astronaut, the inertia forces in $Sx_1y_1$, and, with equal gravity on both bodies, the differential equation of the cord angle and the tension. The relative kinematics follows Notes.pdf, Sec. 3.2, the inertia forces Notes.pdf, Sec. 4.9, and the gravity of $F$ Notes.pdf, Eq. 8.1.

| Item | Definition |
| :--- | :--- |
| Orbit of $S$ | $r = p/(1 + e\cos\nu)$, with $r$ the distance $FS$ and $\nu(t)$ known; $1 + e\cos\nu \gt 0$ on the orbit, since $r$ and $p$ are positive |
| Fixed (inertial) frame | $S_0 = \{F;\ \mathcal B_0\}$, the frame $Fxy$: $\mathbf i_0$ along $Fx$, $\mathbf j_0$ along $Fy$, $\mathbf k_0 = \mathbf i_0\times\mathbf j_0$ normal to the orbital plane (Notes.pdf, Eq. 2.1) |
| Moving frame | $S_1 = \{S;\ \mathcal B_1\}$, the frame $Sx_1y_1$: $\mathbf i_1$ along $FS$, pointing away from $F$; $\mathbf k_1 = \mathbf k_0$; $\mathbf j_1 = \mathbf k_1\times\mathbf i_1$, in the sense of growing $\nu$ (read from the figure: $Sy_1$ is $Sx_1$ turned by a quarter turn counterclockwise) |
| Cord basis | $\mathcal B_2 = \{\mathbf e_c, \mathbf e_\theta, \mathbf k_1\}$: $\mathbf e_c$ from $S$ to $P$, $\mathbf e_\theta$ normal to the cord in the plane, in the sense of growing $\theta$ |
| Coordinate | $\theta$, the angle from $Sx_1$ to the cord $SP$, positive counterclockwise (from $\mathbf i_1$ towards $\mathbf j_1$, read from the figure) |
| Constraints | $P$ in the orbital plane at the distance $L$ from $S$ (taut cord) |
| Degrees of freedom | 2 minus 1: 1, the angle $\theta(t)$; the motion of $S$ is prescribed |
| Data | $p$ [m], $e$ [1], $\nu(t)$ [rad], $L$ [m], $m$ [kg]; $\mu_F$ [m$^3$ s$^{-2}$], the gravitational parameter of $F$ (Notes.pdf, Eq. 8.1), needed for the gravity of parts (e) and (f) |
| Unknowns | $\theta(t)$ and the tension $T(t) \ge 0$ of the cord, which pulls $P$ towards $S$ |
| Applied forces | the cord, $-T\,\mathbf e_c$; the gravity of $F$ on the astronaut, $m\,\mathbf g_P$ |
| Inertia forces (in $S_1$) | of the origin, Euler, centrifugal and Coriolis (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial; planar motion in the orbital plane; the astronaut does not perturb $S$; from part (e) on, $\mathbf g_P$ equal to the gravitational acceleration $\mathbf g_S$ at $S$ |
| Readings | $\dot\nu \gt 0$ (the spacecraft moves towards growing $\nu$; with $\dot\nu \lt 0$ the unit tangent of part (b) changes sign). Hypothesis: the spacecraft is in free flight about $F$, which the conic orbit of Notes.pdf, Eq. 8.14 suggests but does not imply (the statement prescribes $\nu(t)$ and gives no force on $S$); parts (e) and (f) are given both in general and under this hypothesis |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p25-orbit.svg]]

> [!derivation] Basis of the moving frame: rotation by nu about k0
> **Law:** right triangle of the radius $FS$; elementary rotation about the third axis and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 8.2; Problems.pdf, p. 13
>
> The orbital plane is seen from the side of $\mathbf k_0$, which points out of the paper (⊙) because it is the cross product of $\mathbf i_0$ (to the right) and $\mathbf j_0$ (up): a positive rotation about $\mathbf k_0$ is counterclockwise. $\nu$ is measured at $F$ from $Fx$ counterclockwise, so it is already the standard polar angle of $S$. In the shaded right triangle (right angle at the foot of the perpendicular from $S$ to $Fx$) the hypotenuse is $r$, the leg adjacent to $\nu$ is $r\cos\nu$ along $\mathbf i_0$ and the opposite leg is $r\sin\nu$ along $\mathbf j_0$. Dividing by $r$ gives $\mathbf i_1$. $\mathbf j_1$ is $\mathbf j_0$ turned by $\nu$: adjacent leg $\cos\nu$ along $\mathbf j_0$, opposite leg $\sin\nu$ along minus $\mathbf i_0$ (the upward vector turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf r_0^S &= \overrightarrow{FS} = r\cos\nu\,\mathbf i_0 + r\sin\nu\,\mathbf j_0 = r\,\mathbf i_1 \quad &\text{(legs of the triangle of $FS$)} \\
> \mathbf i_1 &= \cos\nu\,\mathbf i_0 + \sin\nu\,\mathbf j_0 \quad &\text{(right triangle of $\mathbf i_1$)} \\
> \mathbf j_1 &= -\sin\nu\,\mathbf i_0 + \cos\nu\,\mathbf j_0 \quad &\text{(right triangle of $\mathbf j_1$: opposite leg on $-\mathbf i_0$)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\nu\cos\nu - \left(-\sin\nu\right)\sin\nu\right) = 1 \quad &\text{(expansion along the third row, cofactor sign $(-1)^{3+3}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\nu + \sin^2\nu = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = \cos\nu\sin\nu - \sin\nu\cos\nu = 0 \quad &\text{(rows times rows; row 3 is the unit row of $\mathbf k_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^S = r\,\mathbf i_1, \quad r = \frac{p}{1 + e\cos\nu}, \quad [{}_0R_1] = \begin{pmatrix} \cos\nu & -\sin\nu & 0 \cr \sin\nu & \cos\nu & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1}$$
>
> **Units:** $[r] = [p] = [\mathrm{L}]$; $e$ and $\nu$ dimensionless
> **Meaning:** $\mathbf i_1$ and $\mathbf j_1$ are the radial and transverse directions of the orbit (Eq. 8.2); the frame turns with the radius $FS$.

![[attachments/EM-SOL/p25-cord.svg]]

> [!derivation] Cord basis and position of the astronaut: rotation by theta about k1
> **Law:** right triangle of the cord; elementary rotation about the third axis and its checks; position as a sum of segments
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.16; Notes.pdf, Eq. 3.16; Problems.pdf, p. 13
>
> The frame $Sx_1y_1$ is drawn with $\mathbf i_1$ to the right, $\mathbf j_1$ up and $\mathbf k_1$ out of the paper (⊙); $F$ lies along minus $\mathbf i_1$. $\theta$ is measured from $\mathbf i_1$ counterclockwise, so it is the standard polar angle of $P$ about $S$. In the shaded right triangle the hypotenuse is the cord $L$, the leg adjacent to $\theta$ is $L\cos\theta$ along $\mathbf i_1$ and the opposite leg is $L\sin\theta$ along $\mathbf j_1$. $\mathbf e_\theta$ is $\mathbf j_1$ turned by $\theta$: adjacent leg $\cos\theta$ along $\mathbf j_1$, opposite leg $\sin\theta$ along minus $\mathbf i_1$ (the minus sign, as before). To go from $F$ to $P$ we pass through $S$.
>
> $$\begin{aligned}
> \mathbf e_c &= \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1, \quad \mathbf e_\theta = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1 \quad &\text{(the two right triangles)} \\
> \det[{}_1R_2] &= (+1)\cdot 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1, \quad \mathbf e_c\cdot\mathbf e_\theta = -\cos\theta\sin\theta + \sin\theta\cos\theta = 0 \quad &\text{(third row; columns orthogonal)} \\
> \mathbf r_1^P &= \overrightarrow{SP} = L\,\mathbf e_c = L\cos\theta\,\mathbf i_1 + L\sin\theta\,\mathbf j_1 \quad &\text{(legs of the triangle of the cord)} \\
> \mathbf r_0^P &= \mathbf r_0^S + \mathbf r_1^P = r\,\mathbf i_1 + L\cos\theta\,\mathbf i_1 + L\sin\theta\,\mathbf j_1 \quad &\text{(Eq. 3.16)} \\
> \mathbf e_c &= \cos\theta\left(\cos\nu\,\mathbf i_0 + \sin\nu\,\mathbf j_0\right) + \sin\theta\left(-\sin\nu\,\mathbf i_0 + \cos\nu\,\mathbf j_0\right) \quad &\text{(columns of $[{}_0R_1]$ substituted)} \\
> &= \cos\left(\theta + \nu\right)\mathbf i_0 + \sin\left(\theta + \nu\right)\mathbf j_0 \quad &\text{(addition formulas of cosine and sine)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = L\,\mathbf e_c, \quad \mathbf r_0^P = r\,\mathbf i_1 + L\,\mathbf e_c, \quad [{}_1R_2] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \mathbf e_c = \cos(\theta + \nu)\,\mathbf i_0 + \sin(\theta + \nu)\,\mathbf j_0}$$
>
> **Units:** $[L] = [\mathrm{L}]$; angles dimensionless
> **Meaning:** the cord makes the angle $\theta + \nu$ with the inertial axis $Fx$ (product of the two rotations, Eq. 1.16); this angle is used in the independent check.

### Kinematics

> [!derivation] Motion of the moving frame and derivatives of its unit vectors
> **Law:** angular velocity and acceleration of a simple rotation; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.9; [Lecture 5, Slide 16]
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \dot\nu\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \left.\frac{d}{dt}\left(\dot\nu\,\mathbf k_1\right)\right|_0 = \ddot\nu\,\mathbf k_1 \quad &\text{(rotation by $\nu(t)$ about the fixed $\mathbf k_0 = \mathbf k_1$; Eq. 3.9)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \dot\nu\,\mathbf k_1\times\mathbf i_1 = \dot\nu\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \dot\nu\,\mathbf k_1\times\mathbf j_1 = -\dot\nu\,\mathbf i_1 \quad &\text{(Eq. 3.3 and 3.4)} \\
> \frac{d}{dt}\left(\cos\nu\,\mathbf i_0 + \sin\nu\,\mathbf j_0\right) &= -\sin\nu\,\dot\nu\,\mathbf i_0 + \cos\nu\,\dot\nu\,\mathbf j_0 = \dot\nu\,\mathbf j_1 \quad &\text{(check: chain rule on the components of $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \dot\nu\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \ddot\nu\,\mathbf k_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = \dot\nu\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\dot\nu\,\mathbf i_1}$$
>
> **Units:** $[\dot\nu] = [\mathrm{T^{-1}}]$; $[\ddot\nu] = [\mathrm{T^{-2}}]$
> **Meaning:** the frame turns at the rate of the true anomaly, which on a non-circular orbit is not constant: the angular acceleration does not vanish in general.

#### (a) Acceleration of the spacecraft

> [!derivation] Velocity and acceleration of the spacecraft in the inertial frame
> **Law:** time derivative in $S_0$ of $r\,\mathbf i_1$; product rule and derivatives of the unit vectors
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Eq. 8.3; Problems.pdf, p. 13
>
> $$\begin{aligned}
> \mathbf v_0^S &= \dot r\,\mathbf i_1 + r\left.\frac{d\mathbf i_1}{dt}\right|_0 = \dot r\,\mathbf i_1 + r\dot\nu\,\mathbf j_1 \quad &\text{(product rule; derivative of $\mathbf i_1$)} \\
> \mathbf a_0^S &= \ddot r\,\mathbf i_1 + \dot r\dot\nu\,\mathbf j_1 + \left(\dot r\dot\nu + r\ddot\nu\right)\mathbf j_1 + r\dot\nu\left(-\dot\nu\,\mathbf i_1\right) \quad &\text{(product rule on both terms; $\tfrac{d}{dt}(r\dot\nu) = \dot r\dot\nu + r\ddot\nu$)} \\
> &= \left(\ddot r - r\dot\nu^2\right)\mathbf i_1 + \left(2\dot r\dot\nu + r\ddot\nu\right)\mathbf j_1 \quad &\text{(grouped by unit vector)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^S = \left(\ddot r - r\dot\nu^2\right)\mathbf i_1 + \left(2\dot r\dot\nu + r\ddot\nu\right)\mathbf j_1}$$
>
> **Units:** $[\ddot r] = [r\dot\nu^2] = [\dot r\dot\nu] = [r\ddot\nu] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the radial part holds the centripetal term of the turning radius; the transverse part holds the change of the angular rate and the Coriolis-like term of a changing radius.

> [!derivation] Rates of the distance as functions of time
> **Law:** chain rule through $\nu(t)$; product rule
> **Source:** Notes.pdf, Eq. 8.14; Problems.pdf, p. 13
>
> Write $D$ for $1 + e\cos\nu$, so that $r$ is $p$ times $D^{-1}$.
>
> $$\begin{aligned}
> \dot D &= \frac{dD}{d\nu}\,\dot\nu = -e\sin\nu\,\dot\nu \quad &\text{(chain rule)} \\
> \dot r &= -p\,D^{-2}\,\dot D = \frac{pe\,\dot\nu\sin\nu}{D^2} \quad &\text{(chain rule on $D^{-1}$)} \\
> \frac{d}{dt}\left(pe\,\dot\nu\sin\nu\right) &= pe\left(\ddot\nu\sin\nu + \dot\nu^2\cos\nu\right) \quad &\text{(product rule; chain rule on the sine)} \\
> \frac{d}{dt}D^{-2} &= -2D^{-3}\dot D = 2e\,\dot\nu\sin\nu\,D^{-3} \quad &\text{(chain rule)} \\
> \ddot r &= \frac{pe\left(\ddot\nu\sin\nu + \dot\nu^2\cos\nu\right)}{D^2} + pe\,\dot\nu\sin\nu\cdot\frac{2e\,\dot\nu\sin\nu}{D^3} \quad &\text{(product rule on the two factors of $\dot r$)}
> \end{aligned}$$
>
> $$\boxed{\dot r = \frac{pe\,\dot\nu\sin\nu}{\left(1 + e\cos\nu\right)^2}, \qquad \ddot r = \frac{pe\left(\ddot\nu\sin\nu + \dot\nu^2\cos\nu\right)}{\left(1 + e\cos\nu\right)^2} + \frac{2pe^2\dot\nu^2\sin^2\nu}{\left(1 + e\cos\nu\right)^3}}$$
>
> **Units:** $[\dot r] = [p][\mathrm{T^{-1}}] = [\mathrm{L\,T^{-1}}]$; $[\ddot r] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** with $\nu(t)$ known, $r$, its rates, $\dot\nu$ and $\ddot\nu$ are known functions of time, and so is the acceleration of part (a).

#### (b) Tangent vector of the orbit

> [!derivation] Unit tangent of the trajectory of the spacecraft
> **Law:** unit tangent as the velocity divided by the speed; right triangle of the velocity components
> **Source:** Notes.pdf, Eq. 2.9; Notes.pdf, Eq. 2.16; Problems.pdf, p. 13
>
> The two components of the velocity are the legs of a right triangle: $e\sin\nu$ along $\mathbf i_1$ and $1 + e\cos\nu$ along $\mathbf j_1$, after the common factor is taken out; the hypotenuse gives the speed.
>
> $$\begin{aligned}
> \dot r &= \frac{p}{D}\cdot\frac{e\,\dot\nu\sin\nu}{D} = r\dot\nu\,\frac{e\sin\nu}{D} \quad &\text{($p/D = r$)} \\
> \mathbf v_0^S &= \frac{r\dot\nu}{D}\left[e\sin\nu\,\mathbf i_1 + D\,\mathbf j_1\right] \quad &\text{(common factor)} \\
> e^2\sin^2\nu + \left(1 + e\cos\nu\right)^2 &= e^2\left(\sin^2\nu + \cos^2\nu\right) + 1 + 2e\cos\nu = 1 + 2e\cos\nu + e^2 \quad &\text{(Pythagoras for the bracket)} \\
> \mathbf e_t &= \frac{\mathbf v_0^S}{|\mathbf v_0^S|} = \frac{e\sin\nu\,\mathbf i_1 + \left(1 + e\cos\nu\right)\mathbf j_1}{\sqrt{1 + 2e\cos\nu + e^2}} \quad &\text{($r$, $D$ and $\dot\nu$ positive)} \\
> e\sin\nu\cos\nu - \left(1 + e\cos\nu\right)\sin\nu &= -\sin\nu, \quad e\sin^2\nu + \left(1 + e\cos\nu\right)\cos\nu = e + \cos\nu \quad &\text{(components on $\mathbf i_0$ and $\mathbf j_0$ with $[{}_0R_1]$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_t(t) = \frac{e\sin\nu\,\mathbf i_1 + \left(1 + e\cos\nu\right)\mathbf j_1}{\sqrt{1 + 2e\cos\nu + e^2}} = \frac{-\sin\nu\,\mathbf i_0 + \left(e + \cos\nu\right)\mathbf j_0}{\sqrt{1 + 2e\cos\nu + e^2}}, \quad \nu = \nu(t)}$$
>
> **Units:** dimensionless
> **Meaning:** on a circular orbit (zero eccentricity) the tangent is the transverse direction $\mathbf j_1$; otherwise it leans outwards while the spacecraft goes from the periapsis to the apoapsis (the factor $e\sin\nu$ positive) and inwards on the way back.

#### (c) Relative velocity and acceleration of the astronaut

> [!derivation] Relative velocity and relative acceleration
> **Law:** time derivatives in $S_1$, where $\mathbf i_1$ and $\mathbf j_1$ are constant; chain rule and product rule
> **Source:** Notes.pdf, Eq. 3.7; Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24; Problems.pdf, p. 13
>
> $$\begin{aligned}
> \mathbf v_1^P &= \frac{d}{dt}\left(L\cos\theta\right)\mathbf i_1 + \frac{d}{dt}\left(L\sin\theta\right)\mathbf j_1 = -L\dot\theta\sin\theta\,\mathbf i_1 + L\dot\theta\cos\theta\,\mathbf j_1 \quad &\text{(chain rule; $L$ constant)} \\
> \mathbf a_1^P &= -L\left(\ddot\theta\sin\theta + \dot\theta^2\cos\theta\right)\mathbf i_1 + L\left(\ddot\theta\cos\theta - \dot\theta^2\sin\theta\right)\mathbf j_1 \quad &\text{(product rule on $\dot\theta\sin\theta$ and $\dot\theta\cos\theta$)} \\
> &= L\ddot\theta\left(-\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1\right) - L\dot\theta^2\left(\cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1\right) \quad &\text{(grouped by $\ddot\theta$ and $\dot\theta^2$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_1^P = L\dot\theta\,\mathbf e_\theta = L\dot\theta\left(-\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1\right), \qquad \mathbf a_1^P = L\ddot\theta\,\mathbf e_\theta - L\dot\theta^2\,\mathbf e_c}$$
>
> **Units:** $[L\dot\theta] = [\mathrm{L\,T^{-1}}]$; $[L\ddot\theta] = [L\dot\theta^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** in $S_1$ the astronaut moves on a circle of radius $L$ about the spacecraft: a tangential part and a centripetal part towards $S$.

> [!derivation] Absolute acceleration of the astronaut: the five terms
> **Law:** time derivative in $S_0$ of the position written in the turning basis; product rule and derivatives of the unit vectors
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.20; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> Write $x_1$ and $y_1$ for the components $L\cos\theta$ and $L\sin\theta$ of $\mathbf r_1^P$.
>
> $$\begin{aligned}
> \mathbf v_0^P &= \mathbf v_0^S + \dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + x_1\dot\nu\,\mathbf j_1 - y_1\dot\nu\,\mathbf i_1 = \mathbf v_0^S + \mathbf v_1^P + \boldsymbol\omega_{10}\times\mathbf r_1^P \quad &\text{(product rule; derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> \left.\frac{d\mathbf v_1^P}{dt}\right|_0 &= \ddot x_1\,\mathbf i_1 + \ddot y_1\,\mathbf j_1 + \dot x_1\dot\nu\,\mathbf j_1 - \dot y_1\dot\nu\,\mathbf i_1 = \mathbf a_1^P + \boldsymbol\omega_{10}\times\mathbf v_1^P \quad &\text{(product rule; turning of $\mathbf i_1$, $\mathbf j_1$)} \\
> \left.\frac{d}{dt}\right|_0\left(\dot\nu\,\mathbf k_1\times\mathbf r_1^P\right) &= \ddot\nu\,\mathbf k_1\times\mathbf r_1^P + \dot\nu\,\mathbf k_1\times\left(\mathbf v_1^P + \boldsymbol\omega_{10}\times\mathbf r_1^P\right) \quad &\text{(product rule; $\mathbf k_1$ fixed; first row for $d\mathbf r_1^P/dt|_0$)} \\
> \mathbf a_0^P &= \mathbf a_0^S + \mathbf a_1^P + \boldsymbol\alpha_{10}\times\mathbf r_1^P + \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) + 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P \quad &\text{(sum of the derivatives)} \\
> \boldsymbol\alpha_{10}\times\mathbf r_1^P &= \ddot\nu\,\mathbf k_1\times L\,\mathbf e_c = L\ddot\nu\,\mathbf e_\theta \quad &\text{($\mathbf k_1\times\mathbf e_c = \mathbf e_\theta$)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \dot\nu\,\mathbf k_1\times L\dot\nu\,\mathbf e_\theta = -L\dot\nu^2\,\mathbf e_c \quad &\text{($\mathbf k_1\times\mathbf e_\theta = -\mathbf e_c$)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P &= 2\dot\nu\,\mathbf k_1\times L\dot\theta\,\mathbf e_\theta = -2L\dot\nu\dot\theta\,\mathbf e_c \quad &\text{(same product)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = \mathbf a_0^S + L\left(\ddot\theta + \ddot\nu\right)\mathbf e_\theta - L\left(\dot\theta^2 + 2\dot\nu\dot\theta + \dot\nu^2\right)\mathbf e_c}$$
>
> **Units:** every term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the four terms beyond the acceleration of the origin add up to the acceleration of circular motion at the absolute angular rate of the cord, the sum of the two rates.

### Forces and Equations of Motion

The free-body diagram of the astronaut in $S_1$ shows the pull of the cord towards $S$, the gravity of $F$, and the four inertia forces: the force of the origin (minus the mass times the acceleration of $S$), the Euler force across the cord, and the centrifugal and Coriolis forces along the cord.

![[attachments/EM-SOL/p25-fbd.svg]]

#### (d) Inertia forces in the moving frame

> [!derivation] The four inertia forces on the astronaut
> **Law:** inertia forces of a non-inertial frame, each vector product expanded
> **Source:** Notes.pdf, Eq. 4.62; [Lecture 5, Slide 28]; Problems.pdf, p. 13
>
> $$\begin{aligned}
> \mathbf F_A &= -m\,\mathbf a_0^S = -m\left(\ddot r - r\dot\nu^2\right)\mathbf i_1 - m\left(2\dot r\dot\nu + r\ddot\nu\right)\mathbf j_1 \quad &\text{(part (a))} \\
> \mathbf F_E &= -m\,\boldsymbol\alpha_{10}\times\mathbf r_1^P = -mL\ddot\nu\,\mathbf e_\theta = mL\ddot\nu\left(\sin\theta\,\mathbf i_1 - \cos\theta\,\mathbf j_1\right) \quad &\text{(Euler term of the composition box times $-m$)} \\
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = mL\dot\nu^2\,\mathbf e_c \quad &\text{(centripetal term times $-m$)} \\
> \mathbf F_{COR} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = 2mL\dot\nu\dot\theta\,\mathbf e_c \quad &\text{(Coriolis term times $-m$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_A = -m\,\mathbf a_0^S, \quad \mathbf F_E = mL\ddot\nu\left(\sin\theta\,\mathbf i_1 - \cos\theta\,\mathbf j_1\right), \quad \mathbf F_C = mL\dot\nu^2\,\mathbf e_c, \quad \mathbf F_{COR} = 2mL\dot\nu\dot\theta\,\mathbf e_c}$$
>
> **Units:** $[m\,a_0^S] = [mL\ddot\nu] = [mL\dot\nu^2] = [mL\dot\nu\dot\theta] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the centrifugal force pushes the astronaut away from $S$ along the cord, because the whole of $\mathbf r_1^P$ lies in the plane normal to the rotation; the Euler force is present because the true anomaly does not grow uniformly on a non-circular orbit.

> [!derivation] Newton's second law in the moving frame, projected on the cord basis
> **Law:** Newton's second law in a non-inertial frame with the inertia forces; gravity of $F$ equal at $P$ and at $S$ (hypothesis of parts (e) and (f))
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 8.1; [Lecture 5, Slide 28]
>
> $$\begin{aligned}
> m\,\mathbf a_1^P &= -T\,\mathbf e_c + m\,\mathbf g_S + \mathbf F_A + \mathbf F_E + \mathbf F_C + \mathbf F_{COR} \quad &\text{(Eq. 4.63 with $\mathbf g_P = \mathbf g_S$)} \\
> \mathbf g_S &= -\frac{\mu_F}{r^2}\,\mathbf i_1 \quad &\text{(Eq. 8.1 at $S$)} \\
> \mathbf i_1\cdot\mathbf e_c &= \cos\theta, \quad \mathbf j_1\cdot\mathbf e_c = \sin\theta, \quad \mathbf i_1\cdot\mathbf e_\theta = -\sin\theta, \quad \mathbf j_1\cdot\mathbf e_\theta = \cos\theta \quad &\text{(components of the cord basis)} \\
> \mathbf e_\theta:\ mL\ddot\theta &= \frac{m\mu_F}{r^2}\sin\theta + m\left(\ddot r - r\dot\nu^2\right)\sin\theta - m\left(2\dot r\dot\nu + r\ddot\nu\right)\cos\theta - mL\ddot\nu \quad &\text{(across the cord: no tension)} \\
> \mathbf e_c:\ -mL\dot\theta^2 &= -T - \frac{m\mu_F}{r^2}\cos\theta - m\left(\ddot r - r\dot\nu^2\right)\cos\theta - m\left(2\dot r\dot\nu + r\ddot\nu\right)\sin\theta + mL\dot\nu^2 + 2mL\dot\nu\dot\theta \quad &\text{(along the cord)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} mL\ddot\theta = m\left(\frac{\mu_F}{r^2} + \ddot r - r\dot\nu^2\right)\sin\theta - m\left(2\dot r\dot\nu + r\ddot\nu\right)\cos\theta - mL\ddot\nu \cr T = mL\dot\theta^2 + mL\dot\nu^2 + 2mL\dot\theta\dot\nu - \frac{m\mu_F}{r^2}\cos\theta + m\left(r\dot\nu^2 - \ddot r\right)\cos\theta - m\left(2\dot r\dot\nu + r\ddot\nu\right)\sin\theta \end{gathered}}$$
>
> **Units:** $[m\mu_F/r^2] = [\mathrm{M}][\mathrm{L^3\,T^{-2}}][\mathrm{L^{-2}}] = [\mathrm{M\,L\,T^{-2}}]$, like every other term
> **Meaning:** two scalar equations for the two unknowns $\theta$ and $T$: the projection across the cord is free of the tension and gives the motion; the projection along the cord gives the tension afterwards.

### Answers and Checks

#### (e) Differential equation of the cord angle

> [!derivation] Equation of motion of theta, and its form for a spacecraft in free flight
> **Law:** projection across the cord; Newton's second law of the spacecraft under the gravity of $F$ alone (radial and transverse components)
> **Source:** Notes.pdf, Eq. 8.5; Notes.pdf, Eq. 8.6; Notes.pdf, Eq. 4.63; Problems.pdf, p. 13
>
> A spacecraft in free flight about $F$ (the reading stated in the table) has the acceleration $\mathbf g_S$: its radial and transverse components are Eq. 8.5 and Eq. 8.6 with $\nu$ in place of the polar angle.
>
> $$\begin{aligned}
> \ddot\theta &= -\ddot\nu + \frac{1}{L}\left(\frac{\mu_F}{r^2} + \ddot r - r\dot\nu^2\right)\sin\theta - \frac{1}{L}\left(2\dot r\dot\nu + r\ddot\nu\right)\cos\theta \quad &\text{(projection across the cord, divided by $mL$)} \\
> \ddot r - r\dot\nu^2 &= -\frac{\mu_F}{r^2}, \quad 2\dot r\dot\nu + r\ddot\nu = 0 \quad &\text{(Eq. 8.5 and Eq. 8.6: free flight)} \\
> \ddot\theta &= -\ddot\nu + \frac{1}{L}\left(\frac{\mu_F}{r^2} - \frac{\mu_F}{r^2}\right)\sin\theta - 0 = -\ddot\nu \quad &\text{(substituted)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta = -\ddot\nu + \frac{1}{L}\left(\frac{\mu_F}{r^2} + \ddot r - r\dot\nu^2\right)\sin\theta - \frac{1}{L}\left(2\dot r\dot\nu + r\ddot\nu\right)\cos\theta; \qquad \text{free flight: } \ddot\theta + \ddot\nu(t) = 0}$$
>
> **Units:** $[\ddot\theta] = [\ddot\nu] = [\mu_F/(Lr^2)] = [\mathrm{T^{-2}}]$
> **Meaning:** $r$, its rates and $\nu$ are known functions of time, so the general form is one second-order equation for $\theta(t)$ alone. In free flight the weight of the astronaut and the force of the origin cancel exactly, and only the Euler force drives the angle.

#### (f) Tension of the cord

> [!derivation] Tension as a function of time
> **Law:** projection along the cord; integral of the free-flight equation with Barrow's rule
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 8.5; Notes.pdf, Eq. 8.6; Problems.pdf, p. 13
>
> $$\begin{aligned}
> T(t) &= mL\dot\theta^2 + mL\dot\nu^2 + 2mL\dot\theta\dot\nu - \frac{m\mu_F}{r^2}\cos\theta + m\left(r\dot\nu^2 - \ddot r\right)\cos\theta - m\left(2\dot r\dot\nu + r\ddot\nu\right)\sin\theta \quad &\text{(projection along the cord, $\theta(t)$ known)} \\
> &= mL\left(\dot\theta^2 + 2\dot\theta\dot\nu + \dot\nu^2\right) - \frac{m\mu_F}{r^2}\cos\theta + \frac{m\mu_F}{r^2}\cos\theta - 0 \quad &\text{(free flight: $r\dot\nu^2 - \ddot r = \mu_F/r^2$, transverse part zero)} \\
> &= mL\left(\dot\theta + \dot\nu\right)^2 \quad &\text{(square of a sum)} \\
> \int_0^t\left(\ddot\theta + \ddot\nu\right)dt' &= \left[\dot\theta + \dot\nu\right]_0^t = \dot\theta + \dot\nu - \dot\theta(0) - \dot\nu(0) = 0 \quad &\text{(free-flight equation integrated; antiderivative $\dot\theta + \dot\nu$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{T(t) = mL\dot\theta^2 + mL\dot\nu^2 + 2mL\dot\theta\dot\nu - \frac{m\mu_F\cos\theta}{r^2} + m\left(r\dot\nu^2 - \ddot r\right)\cos\theta - m\left(2\dot r\dot\nu + r\ddot\nu\right)\sin\theta; \quad \text{free flight: } T = mL\left(\dot\theta + \dot\nu\right)^2 = mL\left(\dot\theta(0) + \dot\nu(0)\right)^2}$$
>
> **Units:** $[mL\dot\theta^2] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** in free flight the cord only supplies the centripetal force of a circle of radius $L$ described at the absolute rate of the cord, which stays at its initial value: the tension is constant, and the hypothesis of a taut cord holds as long as that rate is not zero.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Acceleration of $S$ | $\mathbf a_0^S = (\ddot r - r\dot\nu^2)\,\mathbf i_1 + (2\dot r\dot\nu + r\ddot\nu)\,\mathbf j_1$, with $r = p/(1 + e\cos\nu)$, $\dot r = pe\dot\nu\sin\nu/(1 + e\cos\nu)^2$, $\ddot r = pe(\ddot\nu\sin\nu + \dot\nu^2\cos\nu)/(1 + e\cos\nu)^2 + 2pe^2\dot\nu^2\sin^2\nu/(1 + e\cos\nu)^3$ |
| (b) Unit tangent of $S$ | $\mathbf e_t = [e\sin\nu\,\mathbf i_1 + (1 + e\cos\nu)\,\mathbf j_1]/\sqrt{1 + 2e\cos\nu + e^2} = [-\sin\nu\,\mathbf i_0 + (e + \cos\nu)\,\mathbf j_0]/\sqrt{1 + 2e\cos\nu + e^2}$ for $\dot\nu \gt 0$; the opposite vector if $\dot\nu \lt 0$ |
| (c) Relative velocity and acceleration | $\mathbf v_1^P = L\dot\theta(-\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1)$; $\mathbf a_1^P = -L(\ddot\theta\sin\theta + \dot\theta^2\cos\theta)\,\mathbf i_1 + L(\ddot\theta\cos\theta - \dot\theta^2\sin\theta)\,\mathbf j_1$ |
| (d) Inertia forces | $\mathbf F_A = -m\,\mathbf a_0^S$; $\mathbf F_E = mL\ddot\nu(\sin\theta\,\mathbf i_1 - \cos\theta\,\mathbf j_1)$; $\mathbf F_C = mL\dot\nu^2(\cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1)$; $\mathbf F_{COR} = 2mL\dot\nu\dot\theta(\cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1)$ |
| (e) Equation for $\theta$ | general: $L\ddot\theta = -L\ddot\nu + (\mu_F/r^2 + \ddot r - r\dot\nu^2)\sin\theta - (2\dot r\dot\nu + r\ddot\nu)\cos\theta$; spacecraft in free flight (reading taken): $\ddot\theta + \ddot\nu = 0$ |
| (f) Tension | general: $T = mL\dot\theta^2 + mL\dot\nu^2 + 2mL\dot\theta\dot\nu - m\mu_F\cos\theta/r^2 + m(r\dot\nu^2 - \ddot r)\cos\theta - m(2\dot r\dot\nu + r\ddot\nu)\sin\theta$; free flight: $T = mL(\dot\theta + \dot\nu)^2$, constant |

**Check against the official key:** Problems.pdf, p. 73 and p. 74 print the acceleration of the spacecraft with its rates of the distance, the Euler force and the general tension; the box below sets them side by side with the results above. Every one coincides, so there is no discrepancy. The key does not print the differential equation of part (e), nor the unit tangent of part (b).

> [!derivation] Comparison with the official key
> **Law:** term-by-term comparison with the key; common denominator
> **Source:** Problems.pdf, p. 73; Problems.pdf, p. 74
>
> The key writes the second rate of the distance over the denominator $(1 + e\cos\nu)^4$; dividing its numerator and denominator by $(1 + e\cos\nu)^2$ and by $(1 + e\cos\nu)$ term by term gives the form of the rates box.
>
> $$\begin{aligned}
> \text{key: } \mathbf a_0^S &= \left(\ddot r - r\dot\nu^2\right)\mathbf i_1 + \left(2\dot r\dot\nu + r\ddot\nu\right)\mathbf j_1, \quad \dot r = \frac{pe\dot\nu\sin\nu}{(1 + e\cos\nu)^2} \quad &\text{(same as part (a))} \\
> \text{key: } \ddot r &= \frac{pe\left(\ddot\nu\sin\nu + \dot\nu^2\cos\nu\right)(1 + e\cos\nu)^2 + 2pe^2\dot\nu^2\sin^2\nu\,(1 + e\cos\nu)}{(1 + e\cos\nu)^4} \quad &\text{(as printed)} \\
> &= \frac{pe\left(\ddot\nu\sin\nu + \dot\nu^2\cos\nu\right)}{(1 + e\cos\nu)^2} + \frac{2pe^2\dot\nu^2\sin^2\nu}{(1 + e\cos\nu)^3} \quad &\text{(each term simplified: same as the rates box)} \\
> \text{key: } \mathbf F_{Eul} &= mL\ddot\nu\left(\sin\theta\,\mathbf i_1 - \cos\theta\,\mathbf j_1\right) \quad &\text{(same as part (d))} \\
> \text{key: } T &= mL\dot\theta^2 - \frac{\mu_F m\cos\theta}{r^2} + mL\dot\nu^2 + 2mL\dot\theta\dot\nu + m\left(r\dot\nu^2 - \ddot r\right)\cos\theta - m\left(2\dot r\dot\nu + r\ddot\nu\right)\sin\theta \quad &\text{(same as the general tension of part (f))}
> \end{aligned}$$
>
> $$\boxed{\text{the four results of the key coincide with this solution}}$$
>
> **Units:** accelerations $[\mathrm{L\,T^{-2}}]$; forces $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the key keeps the gravity of $F$ and the acceleration of $S$ as separate terms, which is the general form; it does not use the free-flight reduction.

> [!derivation] Independent check in a non-rotating frame
> **Law:** Newton's second law in $S_0$ for the astronaut and for the spacecraft in free flight; the cord at the absolute angle of the change-of-basis box
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 8.4; Notes.pdf, Eq. 3.29
>
> With $\mathbf e_c$ at the angle $\theta + \nu$ from $\mathbf i_0$, the vector $L\,\mathbf e_c$ is a circle of radius $L$ described with the angle $\theta + \nu$; its unit vectors turn with the rate of that angle, and the frame through $S$ with the axes of $S_0$ only translates.
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -T\,\mathbf e_c + m\,\mathbf g_S, \quad m\,\mathbf a_0^S = m\,\mathbf g_S \quad &\text{(Eq. 4.4 for $P$ with $\mathbf g_P = \mathbf g_S$; Eq. 8.4 for $S$)} \\
> m\left(\mathbf a_0^P - \mathbf a_0^S\right) &= -T\,\mathbf e_c \quad &\text{(difference)} \\
> \frac{d^2}{dt^2}\left(L\,\mathbf e_c\right) &= L\left(\ddot\theta + \ddot\nu\right)\mathbf e_\theta - L\left(\dot\theta + \dot\nu\right)^2\mathbf e_c \quad &\text{(chain rule on $\cos(\theta + \nu)$, $\sin(\theta + \nu)$, twice; product rule)} \\
> \mathbf e_\theta:\ mL\left(\ddot\theta + \ddot\nu\right) &= 0, \quad \mathbf e_c:\ -mL\left(\dot\theta + \dot\nu\right)^2 = -T \quad &\text{(projections)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta + \ddot\nu = 0, \qquad T = mL\left(\dot\theta + \dot\nu\right)^2}$$
>
> **Units:** $[mL\dot\theta^2] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** without any inertia force, the inertial route gives the same equation and the same tension as the free-flight forms of parts (e) and (f).

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 8.7; Notes.pdf, Eq. 8.14
>
> $$\begin{aligned}
> e = 0:\quad r &= p, \quad \dot r = \ddot r = 0, \quad \mathbf e_t = \mathbf j_1 \quad &\text{(circular orbit)} \\
> e = 0,\ \text{free flight}:\quad 2\dot r\dot\nu + r\ddot\nu &= p\,\ddot\nu = 0 \Rightarrow \ddot\nu = 0, \quad \mathbf F_E = \mathbf 0 \quad &\text{(Eq. 8.6: uniform rotation)} \\
> \dot\theta(0) + \dot\nu(0) = 0:\quad T &= 0 \quad &\text{(the astronaut keeps its direction in $S_0$)}
> \end{aligned}$$
>
> $$\boxed{e = 0: \ \mathbf F_E = \mathbf 0,\ \mathbf e_t = \mathbf j_1; \qquad \dot\theta(0) + \dot\nu(0) = 0: \ T = 0}$$
>
> **Units:** $[T] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** on a circular orbit the frame turns uniformly and the Euler force vanishes; an astronaut that does not turn in inertial space leaves the cord without tension, and the taut-cord hypothesis of the statement then fails.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Spacecraft on its orbit with the astronaut on the cord, free flight (Problem 25)", "intro": "The statement gives no numbers: sample values p = 1 m, e = 0.5, μ_F = 1 m³/s², L = 0.3 m, m = 1 kg, under the free-flight hypothesis of the solution, with the sample start θ(0) = 0 and θ̇(0) + ν̇(0) = 0.5 rad/s. The archetype draws the orbit as an ellipse centred at the origin of the top view; the body F is its focus, at the distance ae from the centre, and the pink arrow FS goes from F to the spacecraft (the archetype's own arrow r starts at the centre). The blue arrow at S is the cord SP: in free flight θ + ν grows uniformly, so the cord keeps turning at 0.5 rad/s in the inertial frame. The slider is the parameter of the ellipse (the eccentric anomaly), not ν; 0° is the pericentre, ν = 0, taken as t = 0, and the default 60° is a sample later instant, ν = 90°. The time from the pericentre uses Kepler's equation, an extension not in the solution. The archetype's speed assumes a uniform parameter and is not the orbital speed.", "params": {"curve": "ellipse", "a": 1.333333333, "b": 1.154700538, "rate": 1, "accel": 0, "umin": -180, "umax": 180, "extent": 1.6, "fc": 0.666666667, "ecc": 0.5, "p": 1.0, "mu": 1.0, "L": 0.3, "m": 1.0, "w0": 0.5}, "defaults": {"u": 60}, "view": "top", "sliders": {"u": {"label": "Parameter of the ellipse (eccentric anomaly)"}}, "readouts": [{"label": "True anomaly ν from the drawing", "expr": "deg(atan2(b*sin(u), a*cos(u) - fc))", "unit": "deg", "digits": 2}, {"label": "Orbit r = p/(1 + e cos ν)", "expr": "p/(1 + ecc*cos(atan2(b*sin(u), a*cos(u) - fc)))", "unit": "m", "digits": 4}, {"label": "Distance FS read from the drawing", "expr": "sqrt((x - fc)^2 + y^2)", "unit": "m", "digits": 4}, {"label": "Free flight: ν̇ = √(μ_F p)/r²", "expr": "(sqrt(mu*p)/sqrt((x - fc)^2 + y^2)^2)", "unit": "rad/s", "digits": 4}, {"label": "(a) ṙ = pe ν̇ sin ν/(1 + e cos ν)²", "expr": "(p*ecc*(sqrt(mu*p)/sqrt((x - fc)^2 + y^2)^2)*sin(atan2(b*sin(u), a*cos(u) - fc))/(1 + ecc*cos(atan2(b*sin(u), a*cos(u) - fc)))^2)", "unit": "m/s", "digits": 4}, {"label": "(a) a_S along i1, r̈ − rν̇², with ν̈ = −2ṙν̇/r (free flight)", "expr": "(p*ecc*((-2*(p*ecc*(sqrt(mu*p)/sqrt((x - fc)^2 + y^2)^2)*sin(atan2(b*sin(u), a*cos(u) - fc))/(1 + ecc*cos(atan2(b*sin(u), a*cos(u) - fc)))^2)*(sqrt(mu*p)/sqrt((x - fc)^2 + y^2)^2)/sqrt((x - fc)^2 + y^2))*sin(atan2(b*sin(u), a*cos(u) - fc)) + (sqrt(mu*p)/sqrt((x - fc)^2 + y^2)^2)^2*cos(atan2(b*sin(u), a*cos(u) - fc)))/(1 + ecc*cos(atan2(b*sin(u), a*cos(u) - fc)))^2 + 2*p*ecc^2*(sqrt(mu*p)/sqrt((x - fc)^2 + y^2)^2)^2*sin(atan2(b*sin(u), a*cos(u) - fc))^2/(1 + ecc*cos(atan2(b*sin(u), a*cos(u) - fc)))^3) - p/(1 + ecc*cos(atan2(b*sin(u), a*cos(u) - fc)))*(sqrt(mu*p)/sqrt((x - fc)^2 + y^2)^2)^2", "unit": "m/s²", "digits": 4}, {"label": "Gravity of F at S, −μ_F/r² (equal in free flight)", "expr": "-mu/(p/(1 + ecc*cos(atan2(b*sin(u), a*cos(u) - fc))))^2", "unit": "m/s²", "digits": 4}, {"label": "(b) e_t along i0, −sin ν/√(1 + 2e cos ν + e²)", "expr": "-sin(atan2(b*sin(u), a*cos(u) - fc))/sqrt(1 + 2*ecc*cos(atan2(b*sin(u), a*cos(u) - fc)) + ecc^2)", "unit": "", "digits": 4}, {"label": "(b) e_t along j0, (e + cos ν)/√(1 + 2e cos ν + e²)", "expr": "(ecc + cos(atan2(b*sin(u), a*cos(u) - fc)))/sqrt(1 + 2*ecc*cos(atan2(b*sin(u), a*cos(u) - fc)) + ecc^2)", "unit": "", "digits": 4}, {"label": "Time since the pericentre (Kepler's equation, extension)", "expr": "((u - ecc*sin(u))/sqrt(mu/a^3))", "unit": "s", "digits": 4}, {"label": "Cord angle θ, θ + ν = (θ̇ + ν̇)t in free flight", "expr": "deg(atan2(sin(w0*((u - ecc*sin(u))/sqrt(mu/a^3)) - atan2(b*sin(u), a*cos(u) - fc)), cos(w0*((u - ecc*sin(u))/sqrt(mu/a^3)) - atan2(b*sin(u), a*cos(u) - fc))))", "unit": "deg", "digits": 2}, {"label": "(f) Free flight tension T = mL(θ̇ + ν̇)²", "expr": "m*L*w0^2", "unit": "N", "digits": 4}, {"label": "Relative rate θ̇ = (θ̇ + ν̇) − ν̇", "expr": "w0 - (sqrt(mu*p)/sqrt((x - fc)^2 + y^2)^2)", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "FS", "at": ["fc", "0", "0"], "comp": ["x - fc", "y", "0"], "scale": 1, "cls": "m3-w m3-mid"}, {"label": "SP", "at": ["x", "y", "0"], "comp": ["L*cos(w0*((u - ecc*sin(u))/sqrt(mu/a^3)))", "L*sin(w0*((u - ecc*sin(u))/sqrt(mu/a^3)))", "0"], "scale": 1, "cls": "m3-b1"}]}

---

