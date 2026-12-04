---
type: problem
subject: Engineering Mechanics
unit: 1
id: prob-03
title: "Problem 03: Kinematics, Astroid"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 03: Kinematics, Astroid"
heading_solution: "Problem 03: Kinematics, Astroid"
tags: [engineering-mechanics, problem, topic-1]
---
# Problem 03: Kinematics, Astroid

## Statement

A point particle describes the astroid:

$$ x = a\cos^3\phi, \qquad y = a\sin^3\phi $$

with a motion whose tangential acceleration is constant, $k$. If the point is initially at rest at $\phi = 0$, compute the evolution of the position as a function of time while the particle is in one of the smooth segments of the astroid. *(Hint: $ds = \sqrt{dx^2 + dy^2}$)*.

---


## Solution

### Reference Frames, Bases and Coordinates

The particle $P$ moves on a given planar curve with a given tangential acceleration. The only unknown is the time law along the curve, so the problem is kinematic (no forces section): the position follows from integrating the motion along the path.

| Item | Definition |
| :--- | :--- |
| Fixed frame | $S_0 = \{O;\ \mathbf i_0, \mathbf j_0, \mathbf k_0\}$, $O$ the centre of the astroid, the curve in the plane of $\mathbf i_0$ and $\mathbf j_0$, $\mathbf k_0$ normal to it |
| Intrinsic basis | $B_F = \{\mathbf e_t, \mathbf e_n, \mathbf e_b\}$ (Notes.pdf, Eq. 2.13) |
| Trajectory | $x = a\cos^3\phi$, $y = a\sin^3\phi$ (statement); $\phi$ is a parameter of the curve, not the polar angle of $P$ |
| Polar angle of $P$ | $\vartheta$, measured from $\mathbf i_0$ counterclockwise, with $\tan\vartheta = y/x$ |
| Arc length | $s$, measured along the curve from the cusp $(a, 0)$ at $\phi = 0$ |
| Tangential acceleration | $a_t = \ddot s = k$, constant (statement) |
| Initial conditions | at $t = 0$: $\phi = 0$ (so $s = 0$) and rest (so $\dot s = 0$) |
| Data | $a$ [m], $k$ [m s$^{-2}$], $t$ [s] |
| Hypotheses | $a \gt 0$, $k \gt 0$; the particle leaves the cusp $(a, 0)$ along the first-quadrant arc, with $0 \le \phi \le \pi/2$ and $\phi$ growing (the smooth segment between the cusps $(a, 0)$ and $(0, a)$); $s$ grows with $\phi$ |
| Degrees of freedom | 2 plane coordinates minus 1 relation (the curve) leave 1, the arc length $s$; the time law $s(t)$ is the unknown |

### Change of Basis and Position Vector

The main plane shows the astroid, the smooth arc used, and the position vector of $P$ built from its two projections.

![[attachments/EM-SOL/p03-astroid-plane.svg]]

> [!derivation] Position vector on the astroid
> **Law:** position vector in Cartesian components
> **Source:** Notes.pdf, Eq. 2.5; [Lecture 1, Slide 16]
>
> $$\begin{aligned}
> \mathbf r_0^P &= x\,\mathbf i_0 + y\,\mathbf j_0 \quad &\text{(Eq. 2.5, plane motion: $z$ is zero)} \\
> &= a\cos^3\phi\,\mathbf i_0 + a\sin^3\phi\,\mathbf j_0 \quad &\text{(statement)} \\
> \phi = 0:\quad \mathbf r_0^P &= a\,\mathbf i_0 \quad &\text{($\cos 0$ is 1, $\sin 0$ is 0: start cusp)} \\
> \phi = \tfrac{\pi}{2}:\quad \mathbf r_0^P &= a\,\mathbf j_0 \quad &\text{(end cusp of the smooth arc)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P(\phi) = a\cos^3\phi\,\mathbf i_0 + a\sin^3\phi\,\mathbf j_0, \qquad 0 \le \phi \le \frac{\pi}{2}}$$
>
> **Units:** $[a] = [\mathrm{L}]$; powers of cosines and sines are dimensionless
> **Meaning:** the horizontal projection $a\cos^3\phi$ and the vertical projection $a\sin^3\phi$ are the legs of the right triangle whose hypotenuse is the segment $OP$.

The parameter is related to the polar angle through an auxiliary circle of radius $a$.

![[attachments/EM-SOL/p03-parameter-angle.svg]]

> [!derivation] Parameter of the curve and polar angle of the particle
> **Law:** polar angle of a point from its Cartesian coordinates
> **Source:** Notes.pdf, Eq. 2.23; Notes.pdf, Eq. 1.3
>
> $$\begin{aligned}
> \tan\vartheta &= \frac{y}{x} \quad &\text{(triangle $OP$: opposite leg $y$, adjacent leg $x$, Eq. 2.23)} \\
> &= \frac{a\sin^3\phi}{a\cos^3\phi} = \tan^3\phi \quad &\text{(statement)} \\
> \phi = 0,\ \tfrac{\pi}{4},\ \tfrac{\pi}{2}:\quad \tan^3\phi &= \tan\phi \quad &\text{($\tan\phi$ is 0, 1 or unbounded)}
> \end{aligned}$$
>
> $$\boxed{\tan\vartheta = \tan^3\phi, \qquad \vartheta = \phi \text{ only at } \phi = 0,\ \tfrac{\pi}{4},\ \tfrac{\pi}{2}}$$
>
> **Units:** dimensionless
> **Meaning:** $\phi$ is the angle of the point $(a\cos\phi, a\sin\phi)$ of the auxiliary circle, not the direction of $OP$; between the cusps $P$ is seen at a polar angle smaller than $\phi$ for $\phi \lt \pi/4$ and larger beyond.

### Kinematics

#### Arc element and arc length along the smooth arc

The fold-down of the arc element shows the right triangle of the hint: the legs are the changes of $x$ and $y$, the hypotenuse is the arc element.

![[attachments/EM-SOL/p03-arc-element.svg]]

> [!derivation] Derivatives of the coordinates with respect to the parameter
> **Law:** chain rule
> **Source:** Notes.pdf, Eq. 1.63; [Lecture 1, Slide 24]
>
> $$\begin{aligned}
> \frac{dx}{d\phi} &= 3a\cos^2\phi\,\frac{d(\cos\phi)}{d\phi} \quad &\text{(chain rule on the cube, $u$ is $\cos\phi$)} \\
> &= -3a\cos^2\phi\sin\phi \quad &\text{(derivative of the cosine)} \\
> \frac{dy}{d\phi} &= 3a\sin^2\phi\,\frac{d(\sin\phi)}{d\phi} \quad &\text{(chain rule on the cube, $u$ is $\sin\phi$)} \\
> &= 3a\sin^2\phi\cos\phi \quad &\text{(derivative of the sine)}
> \end{aligned}$$
>
> $$\boxed{dx = -3a\cos^2\phi\sin\phi\,d\phi, \qquad dy = 3a\sin^2\phi\cos\phi\,d\phi}$$
>
> **Units:** $[\mathrm{L}]$ per radian
> **Meaning:** on the arc, $x$ decreases and $y$ increases as $\phi$ grows: the particle moves up and to the left.

> [!derivation] Arc element
> **Law:** arc length of a plane curve (hint of the statement: Pythagoras on the infinitesimal triangle)
> **Source:** Notes.pdf, Eq. 2.19; Problems.pdf, p. 6
>
> $$\begin{aligned}
> ds^2 &= dx^2 + dy^2 \quad &\text{(hypotenuse $ds$, legs $dx$ and $dy$)} \\
> &= 9a^2\cos^4\phi\sin^2\phi\,d\phi^2 + 9a^2\sin^4\phi\cos^2\phi\,d\phi^2 \quad &\text{(squares of the differentials)} \\
> &= 9a^2\cos^2\phi\sin^2\phi\left(\cos^2\phi + \sin^2\phi\right)d\phi^2 \quad &\text{(common factor $9a^2\cos^2\phi\sin^2\phi$)} \\
> &= 9a^2\cos^2\phi\sin^2\phi\,d\phi^2 \quad &\text{(Pythagorean identity)} \\
> ds &= 3a\sin\phi\cos\phi\,d\phi \quad &\text{(positive root: $\sin\phi$, $\cos\phi \ge 0$ on the arc and $s$ grows with $\phi$)}
> \end{aligned}$$
>
> $$\boxed{\frac{ds}{d\phi} = 3a\sin\phi\cos\phi \ge 0, \qquad 0 \le \phi \le \frac{\pi}{2}}$$
>
> **Units:** $[\mathrm{L}]$ per radian
> **Meaning:** the rate of arc length per unit of parameter vanishes at both cusps, where the curve stops and turns back sharply.

> [!derivation] Arc length as a function of the parameter
> **Law:** integration of the arc element with a substitution and Barrow's rule
> **Source:** Notes.pdf, Sec. 2.3; [Lecture 1, Slide 24]
>
> $$\begin{aligned}
> s(\phi) &= \int_0^\phi 3a\sin u\cos u\,du \quad &\text{(origin of $s$ at the start cusp)} \\
> w &= \sin u, \quad dw = \cos u\,du \quad &\text{(substitution and its differential)} \\
> u = 0 \Rightarrow w = 0, \quad u &= \phi \Rightarrow w = \sin\phi \quad &\text{(new limits)} \\
> s(\phi) &= 3a\int_0^{\sin\phi} w\,dw = 3a\left[\frac{w^2}{2}\right]_0^{\sin\phi} \quad &\text{(antiderivative of $w$)} \\
> &= 3a\left(\frac{\sin^2\phi}{2} - 0\right) \quad &\text{(Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{s(\phi) = \frac{3a}{2}\sin^2\phi, \qquad s\!\left(\tfrac{\pi}{2}\right) = \frac{3a}{2}}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** the smooth arc between two cusps has length one and a half times $a$; the whole astroid has four of them.

#### Intrinsic basis

The view along $\mathbf k_0$ (out of the paper) shows the intrinsic basis turned with respect to the fixed one.

![[attachments/EM-SOL/p03-intrinsic-rotation.svg]]

> [!derivation] Unit tangent, principal normal and radius of curvature
> **Law:** unit tangent and normal as derivatives with respect to the arc length; curvature
> **Source:** Notes.pdf, Eq. 2.9; Notes.pdf, Eq. 2.11; Notes.pdf, Eq. 2.12; [Lecture 1, Slides 25-26]
>
> $$\begin{aligned}
> \mathbf e_t &= \frac{d\mathbf r_0^P}{ds} = \frac{d\mathbf r_0^P/d\phi}{ds/d\phi} \quad &\text{(Eq. 2.9 and chain rule, for $0 \lt \phi \lt \pi/2$)} \\
> &= \frac{-3a\cos^2\phi\sin\phi\,\mathbf i_0 + 3a\sin^2\phi\cos\phi\,\mathbf j_0}{3a\sin\phi\cos\phi} \quad &\text{(derivatives of the coordinates)} \\
> &= -\cos\phi\,\mathbf i_0 + \sin\phi\,\mathbf j_0 \quad &\text{(division by $3a\sin\phi\cos\phi$)} \\
> \frac{d\mathbf e_t}{ds} &= \frac{d\mathbf e_t/d\phi}{ds/d\phi} = \frac{\sin\phi\,\mathbf i_0 + \cos\phi\,\mathbf j_0}{3a\sin\phi\cos\phi} \quad &\text{(chain rule; derivatives of cosine and sine)} \\
> \frac{1}{\rho} &= \left|\frac{d\mathbf e_t}{ds}\right| = \frac{\sqrt{\sin^2\phi + \cos^2\phi}}{3a\sin\phi\cos\phi} = \frac{1}{3a\sin\phi\cos\phi} \quad &\text{(Eq. 2.12)} \\
> \mathbf e_n &= \rho\,\frac{d\mathbf e_t}{ds} = \sin\phi\,\mathbf i_0 + \cos\phi\,\mathbf j_0 \quad &\text{(Eq. 2.11)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_t = -\cos\phi\,\mathbf i_0 + \sin\phi\,\mathbf j_0, \qquad \mathbf e_n = \sin\phi\,\mathbf i_0 + \cos\phi\,\mathbf j_0, \qquad \rho = 3a\sin\phi\cos\phi}$$
>
> **Units:** $\mathbf e_t$, $\mathbf e_n$ dimensionless; $[\rho] = [\mathrm{L}]$
> **Meaning:** the normal points away from the centre $O$: the arc bulges toward $O$ and its centre of curvature lies outside. The radius of curvature vanishes at both cusps.

> [!derivation] Change of basis from the fixed to the intrinsic basis
> **Law:** change of basis matrix; binormal completes the right-handed basis; vector product in components
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.42; Notes.pdf, Eq. 2.13
>
> In the view of the figure $\mathbf k_0$ points out of the paper (⊙), $\mathbf i_0$ to the right and $\mathbf j_0$ up.
>
> - $\mathbf e_t$ makes the angle $\phi$ with $-\mathbf i_0$: the adjacent leg $\cos\phi$ lies along $-\mathbf i_0$, which gives the minus sign of its first component; the opposite leg $\sin\phi$ lies along $\mathbf j_0$.
> - $\mathbf e_n$ makes the angle $\phi$ with $\mathbf j_0$: the adjacent leg $\cos\phi$ lies along $\mathbf j_0$ and the opposite leg $\sin\phi$ along $\mathbf i_0$.
> - Turning from $\mathbf e_t$ to $\mathbf e_n$ is a clockwise right angle in this view, so by the right-hand rule $\mathbf e_b$ points into the paper (⊗).
>
> $$\begin{aligned}
> \mathbf e_b &= \mathbf e_t\times\mathbf e_n = (-\cos\phi\,\mathbf i_0 + \sin\phi\,\mathbf j_0)\times(\sin\phi\,\mathbf i_0 + \cos\phi\,\mathbf j_0) \quad &\text{(definition of the binormal)} \\
> &= -\cos^2\phi\,(\mathbf i_0\times\mathbf j_0) + \sin^2\phi\,(\mathbf j_0\times\mathbf i_0) \quad &\text{(distributive property; parallel products vanish)} \\
> &= -\cos^2\phi\,\mathbf k_0 - \sin^2\phi\,\mathbf k_0 = -\mathbf k_0 \quad &\text{($\mathbf j_0\times\mathbf i_0 = -\mathbf k_0$; Pythagorean identity)} \\
> \det[{}_0R_F] &= (-1)\left((-\cos\phi)\cos\phi - \sin\phi\sin\phi\right) \quad &\text{(expansion along the third row, entry $-1$ at $(3,3)$)} \\
> &= (-1)(-1) = 1 \quad &\text{(Pythagorean identity)} \\
> (RR^T)_{11} &= \cos^2\phi + \sin^2\phi = 1, \quad (RR^T)_{22} = \sin^2\phi + \cos^2\phi = 1 \quad &\text{(rows times themselves)} \\
> (RR^T)_{12} &= -\cos\phi\sin\phi + \sin\phi\cos\phi = 0 \quad &\text{(row 1 times row 2)} \\
> (RR^T)_{33} &= 1, \quad (RR^T)_{13} = (RR^T)_{23} = 0 \quad &\text{(third row $(0, 0, -1)$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_F] = \begin{pmatrix} -\cos\phi & \sin\phi & 0 \\ \sin\phi & \cos\phi & 0 \\ 0 & 0 & -1 \end{pmatrix}, \quad \det[{}_0R_F] = 1, \quad [{}_0R_F][{}_0R_F]^T = I}$$
>
> **Units:** dimensionless entries
> **Meaning:** the intrinsic basis is proper and orthonormal; its binormal is the constant vector opposite to $\mathbf k_0$, as for every plane curve whose tangent turns clockwise.

#### Time law and position as a function of time

> [!derivation] Arc length as a function of time
> **Law:** the tangential acceleration is the second derivative of the arc length; two integrations with Barrow's rule
> **Source:** Notes.pdf, Eq. 2.18; Notes.pdf, Eq. 2.20; [Lecture 1, Slide 28]
>
> $$\begin{aligned}
> \ddot s &= a_t = k \quad &\text{(Eq. 2.18 and statement)} \\
> \dot s(t) - \dot s(0) &= \int_0^t k\,dt' = \left[k t'\right]_0^t = kt - 0 \quad &\text{(antiderivative of a constant, Barrow's rule)} \\
> \dot s(t) &= kt \quad &\text{(starts from rest)} \\
> s(t) - s(0) &= \int_0^t k t'\,dt' = \left[\frac{k t'^2}{2}\right]_0^t = \frac{kt^2}{2} - 0 \quad &\text{(antiderivative of $kt'$, Barrow's rule)} \\
> s(t) &= \frac{kt^2}{2} \quad &\text{(starts at the origin of $s$)}
> \end{aligned}$$
>
> $$\boxed{\dot s = kt, \qquad s = \frac{kt^2}{2}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}][\mathrm{T}] = [\mathrm{L\,T^{-1}}]$; $[\mathrm{L\,T^{-2}}][\mathrm{T^2}] = [\mathrm{L}]$
> **Meaning:** along the curve the motion is uniformly accelerated, exactly as on a straight line.

> [!derivation] Parameter as a function of time
> **Law:** the arc length is one quantity: its geometric and its kinematic expressions are equal
> **Source:** Notes.pdf, Sec. 2.3; [Lecture 1, Slide 24]
>
> $$\begin{aligned}
> \frac{3a}{2}\sin^2\phi &= \frac{kt^2}{2} \quad &\text{(the two expressions of $s$)} \\
> \sin^2\phi &= \frac{kt^2}{3a} \quad &\text{(multiplication by $2/(3a)$)} \\
> \sin\phi &= \sqrt{\frac{k}{3a}}\;t \quad &\text{(positive root: $\sin\phi \ge 0$ on the arc, $t \ge 0$)} \\
> \phi &= \arcsin\left(\sqrt{\frac{k}{3a}}\;t\right) \quad &\text{(principal branch, $0 \le \phi \le \pi/2$)}
> \end{aligned}$$
>
> $$\boxed{\phi(t) = \arcsin\left(\sqrt{\frac{k}{3a}}\;t\right), \qquad 0 \le t \le \sqrt{\frac{3a}{k}}}$$
>
> **Units:** $\sqrt{[\mathrm{L\,T^{-2}}]/[\mathrm{L}]}\,[\mathrm{T}] = [\mathrm{T^{-1}}][\mathrm{T}] = 1$, a valid argument of the arcsine
> **Meaning:** the parameter grows from 0 to the right angle; the arc is left when the argument reaches 1.

> [!derivation] Position as a function of time
> **Law:** substitution of the time law in the parametric equations
> **Source:** Notes.pdf, Eq. 2.5; Problems.pdf, p. 6
>
> $$\begin{aligned}
> \cos\phi &= \sqrt{1 - \sin^2\phi} = \sqrt{1 - \frac{kt^2}{3a}} \quad &\text{(Pythagorean identity; $\cos\phi \ge 0$ on the arc)} \\
> x(t) &= a\cos^3\phi = a\left(1 - \frac{kt^2}{3a}\right)^{3/2} \quad &\text{(cube of the cosine)} \\
> y(t) &= a\sin^3\phi = a\left(\frac{k}{3a}\right)^{3/2}t^3 \quad &\text{(cube of the sine)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P(t) = a\left(1 - \frac{kt^2}{3a}\right)^{3/2}\mathbf i_0 + a\left(\frac{k}{3a}\right)^{3/2}t^3\,\mathbf j_0, \qquad 0 \le t \le \sqrt{\frac{3a}{k}}}$$
>
> **Units:** $kt^2/(3a)$ is dimensionless, so both components are $[\mathrm{L}]$
> **Meaning:** the particle leaves $(a, 0)$ moving along the negative $\mathbf i_0$ direction: $x$ falls as the square of time while $y$ grows only as its cube; it reaches the cusp $(0, a)$ at the end of the interval.

> [!derivation] Velocity and acceleration along the arc
> **Law:** intrinsic components of velocity and acceleration
> **Source:** Notes.pdf, Eq. 2.16; Notes.pdf, Eq. 2.17; [Lecture 1, Slide 28]
>
> $$\begin{aligned}
> \mathbf v_0^P &= \dot s\,\mathbf e_t = kt\left(-\cos\phi\,\mathbf i_0 + \sin\phi\,\mathbf j_0\right) \quad &\text{(Eq. 2.16)} \\
> \mathbf a_0^P &= \ddot s\,\mathbf e_t + \frac{\dot s^2}{\rho}\,\mathbf e_n \quad &\text{(Eq. 2.17)} \\
> \frac{\dot s^2}{\rho} &= \frac{k^2t^2}{3a\sin\phi\cos\phi} \quad &\text{(speed and radius of curvature)} \\
> &= \frac{k^2\cdot 3a\sin^2\phi/k}{3a\sin\phi\cos\phi} = k\,\frac{\sin\phi}{\cos\phi} = k\tan\phi \quad &\text{($t^2$ is $3a\sin^2\phi/k$ from the time law)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = kt\,\mathbf e_t, \qquad \mathbf a_0^P = k\,\mathbf e_t + k\tan\phi\,\mathbf e_n}$$
>
> **Units:** $[kt] = [\mathrm{L\,T^{-1}}]$; $[k\tan\phi] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the normal acceleration grows without bound as the particle approaches the end cusp, where the curve turns with zero radius while the speed stays finite.

### Answers and Checks

> [!derivation] Answer: position as a function of time on the smooth arc
> **Law:** collection of the boxed results above
> **Source:** Notes.pdf, Eq. 2.18; Problems.pdf, p. 6
>
> $$\begin{aligned}
> s(t) &= \frac{kt^2}{2} \quad &\text{(time law)} \\
> \phi(t) &= \arcsin\left(\sqrt{\frac{k}{3a}}\;t\right) \quad &\text{(parameter)} \\
> x(t) &= a\left(1 - \frac{kt^2}{3a}\right)^{3/2}, \quad y(t) = a\left(\frac{k}{3a}\right)^{3/2}t^3 \quad &\text{(position)}
> \end{aligned}$$
>
> $$\boxed{\phi = \arcsin\left(\sqrt{\frac{k}{3a}}\,t\right),\quad s = \frac{kt^2}{2},\quad x = a\left(1 - \frac{kt^2}{3a}\right)^{3/2},\quad y = a\left(\frac{k}{3a}\right)^{3/2}t^3}$$
>
> **Units:** $[s] = [x] = [y] = [\mathrm{L}]$; the argument of the arcsine is dimensionless
> **Meaning:** valid from the start cusp until the particle reaches the next cusp.

> [!derivation] Limits of validity and limiting cases
> **Law:** consistency of the time law with the geometry of the arc
> **Source:** Notes.pdf, Eq. 2.17; Notes.pdf, Eq. 2.12
>
> $$\begin{aligned}
> \sqrt{\frac{k}{3a}}\;t_c &= 1 \;\Rightarrow\; t_c = \sqrt{\frac{3a}{k}} \quad &\text{(end cusp: $\sin\phi$ reaches 1)} \\
> s(t_c) &= \frac{k}{2}\cdot\frac{3a}{k} = \frac{3a}{2} = s\!\left(\tfrac{\pi}{2}\right) \quad &\text{(time law and arc length agree at the cusp)} \\
> \dot s(t_c) &= k\sqrt{\frac{3a}{k}} = \sqrt{3ak} \neq 0 \quad &\text{(the particle arrives with finite speed)} \\
> \phi \to \tfrac{\pi}{2}:\quad k\tan\phi &\to \infty \quad &\text{(unbounded normal acceleration: the law cannot continue past the cusp)} \\
> t \to 0:\quad k\tan\phi &\approx k\phi \approx k\sqrt{\frac{k}{3a}}\;t \to 0 \quad &\text{(small angles: the start cusp is left smoothly)} \\
> t \to 0:\quad x &\approx a - \frac{kt^2}{2} \quad &\text{(binomial expansion: uniformly accelerated along $-\mathbf i_0$, the initial $\mathbf e_t$)}
> \end{aligned}$$
>
> $$\boxed{t_c = \sqrt{\frac{3a}{k}}, \qquad s(t_c) = \frac{3a}{2}, \qquad \dot s(t_c) = \sqrt{3ak}}$$
>
> **Units:** $[t_c] = \sqrt{[\mathrm{L}]/[\mathrm{L\,T^{-2}}]} = [\mathrm{T}]$; $[\sqrt{3ak}] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the solution is the motion on one smooth segment, as the statement asks; at the start the particle moves like a body accelerated along the tangent of the cusp.

> [!derivation] Check against the official key
> **Law:** comparison with the solution key
> **Source:** Problems.pdf, p. 72
>
> $$\begin{aligned}
> \text{key:}\quad \phi &= \arcsin\sqrt{\frac{k}{3a}}\,t, \quad s = \frac{kt^2}{2} \quad &\text{(Problems.pdf, p. 72, item 3)} \\
> \text{computed:}\quad \phi &= \arcsin\left(\sqrt{\frac{k}{3a}}\;t\right), \quad s = \frac{kt^2}{2} \quad &\text{(boxes above)} \\
> s(\phi(t)) &= \frac{3a}{2}\cdot\frac{kt^2}{3a} = \frac{kt^2}{2} \quad &\text{(second route: geometric arc length at the computed parameter)}
> \end{aligned}$$
>
> $$\boxed{\text{computed result} = \text{official key}}$$
>
> **Units:** both sides in the same units, $[\mathrm{L}]$ for $s$ and dimensionless for $\phi$
> **Meaning:** full agreement; the key writes the square root over the fraction only, with $t$ outside it, which is the reading taken here.

Check against the official key: the result agrees with the key of Problems.pdf, p. 72, as the box above shows.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Particle on the astroid (Problem 03)", "intro": "Sample values: a = 1 m and tangential acceleration k = 0.5 m/s². The slider is the parameter φ of the curve (not the polar angle of P), on the smooth arc from the cusp (a, 0) to the cusp (0, a); the default φ = 0 is the start of the statement, at rest at the cusp, where the velocity and its tangent arrow vanish. The readouts give the time at which the particle reaches the drawn φ and the time law of the solution. The speed and accelerations of the archetype below them assume a constant rate of φ, which is not the motion of this problem: use the readouts of the solution.", "params": {"curve": "astroid", "a": 1.0, "k": 0.5, "rate": 1, "accel": 0, "umin": 0, "umax": 90, "extent": 1.3}, "defaults": {"u": 0}, "view": "top", "sliders": {"u": {"label": "Parameter φ of the astroid"}}, "readouts": [{"label": "Time t = √(3a/k) sin φ, from φ = arcsin(√(k/3a) t)", "expr": "(sqrt(3*a/k)*sin(u))", "unit": "s", "digits": 4}, {"label": "Arc length s = k t²/2", "expr": "k*(sqrt(3*a/k)*sin(u))^2/2", "unit": "m", "digits": 4}, {"label": "Arc length s(φ) = (3a/2) sin²φ (geometric route)", "expr": "1.5*a*sin(u)^2", "unit": "m", "digits": 4}, {"label": "Speed ṡ = k t", "expr": "k*(sqrt(3*a/k)*sin(u))", "unit": "m/s", "digits": 4}, {"label": "x = a (1 − k t²/(3a))^(3/2)", "expr": "a*(1 - k*(sqrt(3*a/k)*sin(u))^2/(3*a))^1.5", "unit": "m", "digits": 4}, {"label": "y = a (k/(3a))^(3/2) t³", "expr": "a*(k/(3*a))^1.5*(sqrt(3*a/k)*sin(u))^3", "unit": "m", "digits": 4}, {"label": "Radius of curvature ρ = 3a sin φ cos φ", "expr": "3*a*sin(u)*cos(u)", "unit": "m", "digits": 4}, {"label": "Normal acceleration k tan φ", "expr": "k*tan(u)", "unit": "m/s²", "digits": 4}, {"label": "End of the smooth arc t_c = √(3a/k)", "expr": "sqrt(3*a/k)", "unit": "s", "digits": 4}, {"label": "Speed at the end cusp √(3ak)", "expr": "sqrt(3*a*k)", "unit": "m/s", "digits": 4}]}

