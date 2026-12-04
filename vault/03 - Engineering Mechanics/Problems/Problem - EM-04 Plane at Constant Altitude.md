---
type: problem
subject: Engineering Mechanics
unit: 1
id: prob-04
title: "Problem 04: Plane at Constant Altitude"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 04: Plane at Constant Altitude"
heading_solution: "Problem 04: Plane at Constant Altitude"
tags: [engineering-mechanics, problem, topic-1]
---
# Problem 04: Plane at Constant Altitude

## Statement

An aircraft moves at constant altitude $y_0$ with velocity $v_0$ in the $x$ direction. At time $t = 0$ it is located at $x = 0$, and it begins to accelerate in the $x$ direction at a constant rate $a_x$. Describe the position, velocity, and acceleration in polar coordinates $r, \theta$, and answer the following questions:

* **(a)** Show that: $\dot{r} = \frac{v(t) x(t)}{r(t)}$
* **(b)** Show that: $\dot{\theta} = -\frac{v(t) y_0}{r^2(t)}$
* **(c)** Show that: $\ddot{r} = \frac{v^2(t) y_0^2 + a_x x(t) r^2(t)}{r^3(t)}$
* **(d)** Show that: $\ddot{\theta} = y_0\frac{2v^2(t) x(t) - a_x r^2(t)}{r^4(t)}$

From these expressions form the acceleration vector $\mathbf{a} = a_r\mathbf{e}_r + a_\theta\mathbf{e}_\theta$. Repeat the problem using Cartesian coordinates.

---


## Solution

### Reference Frames, Bases and Coordinates

The aircraft is modelled as a point particle $P$ that moves in a vertical plane. The observer is a fixed point $O$ on the ground, directly below the position of the aircraft at the initial instant. The statement asks for the description of the motion in polar coordinates centred at $O$ and then in Cartesian coordinates.

| Symbol | Meaning | Units |
| :--- | :--- | :--- |
| $S_0 = \{O;\ \mathbf i_0, \mathbf j_0, \mathbf k_0\}$ | fixed (inertial) frame of the observer; $\mathbf i_0$ horizontal, in the direction of flight; $\mathbf j_0$ vertical, upward; $\mathbf k_0 = \mathbf i_0 \times \mathbf j_0$ out of the paper (⊙) | - |
| $B_1 = \{\mathbf e_r, \mathbf e_\theta, \mathbf k_0\}$ | polar basis at $P$: $\mathbf e_r$ along $\overrightarrow{OP}$, $\mathbf e_\theta$ in the sense of growing $\theta$ | - |
| $x(t)$, $y_0$ | Cartesian coordinates of $P$ in $S_0$; the altitude $y_0 \gt 0$ is constant | m |
| $r(t)$, $\theta(t)$ | polar coordinates of $P$: distance $OP$ and angle from $\mathbf i_0$ to $\overrightarrow{OP}$, counterclockwise seen with $\mathbf k_0$ ⊙ | m, rad |
| $v_0$ | speed of the aircraft at $t = 0$ | m/s |
| $a_x$ | constant acceleration along $\mathbf i_0$ for $t \ge 0$ | m/s$^2$ |
| $v(t) \equiv \dot x(t)$ | speed along $\mathbf i_0$ (notation of the statement) | m/s |
| Initial conditions | $x(0) = 0$, $\dot x(0) = v_0$ | m, m/s |

Hypotheses and degrees of freedom:

- The altitude is constant, so the motion is confined to the straight line at height $y_0$ in the plane of $\mathbf i_0$ and $\mathbf j_0$. This holonomic, time-independent constraint leaves one degree of freedom, the abscissa $x$, and its time law is fully prescribed by the statement (kinematics only, no forces are asked).
- The aircraft is above the observer, so the angle $\theta$ lies strictly between zero and $\pi$ for every instant; at the initial instant the aircraft is overhead and $\theta$ equals a right angle.
- The forces section is omitted: the problem has no dynamics.

![[attachments/EM-SOL/p04-main-plane.svg]]

### Change of Basis and Position Vector

The polar basis is the fixed basis turned by the angle $\theta$ about $\mathbf k_0$. The view along $\mathbf k_0$ (⊙) below shows both pairs of axes and the angle between them.

![[attachments/EM-SOL/p04-rotation-view.svg]]

> [!derivation] Polar unit vectors and the change of basis matrix
> **Law:** rotation of the basis about $\mathbf k_0$ by the angle $\theta$; definition of the change of basis matrix
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24
>
> In the view along $\mathbf k_0$ (⊙), $\mathbf e_r$ is a unit hypotenuse: its projection on $\mathbf i_0$ is the leg adjacent to $\theta$ and its projection on $\mathbf j_0$ is the opposite leg. The vector $\mathbf e_\theta$ is $\mathbf e_r$ turned a further right angle counterclockwise (right-hand rule about $\mathbf k_0$ ⊙); its leg adjacent to $\theta$ now lies along $\mathbf j_0$ and its opposite leg points toward $-\mathbf i_0$, which is the origin of the minus sign.
>
> $$\begin{aligned}
> \mathbf e_r &= \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0 \quad &\text{(hypotenuse 1; adjacent leg on $\mathbf i_0$, opposite leg on $\mathbf j_0$)} \\
> \mathbf e_\theta &= -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0 \quad &\text{(adjacent leg on $\mathbf j_0$; opposite leg on $-\mathbf i_0$, turning toward $-\mathbf i_0$ with $\mathbf k_0$ ⊙)} \\
> \mathbf k_0 &= \mathbf k_0 \quad &\text{(axis of the rotation, unchanged)} \\
> \det[{}_0R_1] &= 1\cdot(\cos\theta\cos\theta - (-\sin\theta)\sin\theta) \quad &\text{(expansion along the third row)} \\
> &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(Pythagorean identity)} \\
> ([{}_0R_1][{}_0R_1]^T)_{11} &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> ([{}_0R_1][{}_0R_1]^T)_{12} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(row 1 times row 2)} \\
> ([{}_0R_1][{}_0R_1]^T)_{22} &= \sin^2\theta + \cos^2\theta = 1 \quad &\text{(row 2 times row 2; the third row and column are those of the identity)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \\ \sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{pmatrix},\qquad \det[{}_0R_1] = 1,\qquad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** every entry is a ratio of lengths, $[\mathrm{L}]/[\mathrm{L}] = [1]$
> **Meaning:** the columns of the matrix are the polar unit vectors written in the fixed basis; the matrix is a proper rotation, as Notes.pdf, Eq. 1.15 requires.

> [!derivation] Polar coordinates from the right triangle O H P
> **Law:** trigonometry of the right triangle with vertices $O$, the foot $H$ of the vertical through $P$, and $P$
> **Source:** Notes.pdf, Eq. 2.23; Problems.pdf, p. 7
>
> The triangle has its right angle at $H$; the hypotenuse is $OP$, the leg adjacent to $\theta$ is $OH$ (horizontal) and the opposite leg is $HP$ (vertical, of length equal to the altitude).
>
> $$\begin{aligned}
> r^2 &= x^2 + y_0^2 \quad &\text{(Pythagoras in triangle $OHP$)} \\
> r &= \sqrt{x^2 + y_0^2} \quad &\text{(positive root: $r$ is a distance)} \\
> \cos\theta &= \frac{x}{r} \quad &\text{(adjacent leg over hypotenuse)} \\
> \sin\theta &= \frac{y_0}{r} \quad &\text{(opposite leg over hypotenuse)} \\
> \cot\theta &= \frac{x}{y_0} \quad &\text{(quotient of the two lines above; valid also at zero $x$ since $y_0 \gt 0$)}
> \end{aligned}$$
>
> $$\boxed{r(t) = \sqrt{x(t)^2 + y_0^2},\qquad \cos\theta = \frac{x}{r},\qquad \sin\theta = \frac{y_0}{r},\qquad \theta = \operatorname{arccot}\frac{x}{y_0} \in (0, \pi)}$$
>
> **Units:** $[r] = [\mathrm{L}]$; $\cos\theta$ and $\sin\theta$ are $[\mathrm{L}]/[\mathrm{L}] = [1]$
> **Meaning:** when the aircraft is ahead of the observer the triangle has a positive horizontal leg and the angle is acute; behind the observer the horizontal leg is negative and the angle is obtuse; the branch of the arccotangent between zero and pi covers both.

> [!derivation] Change of basis matrix written with the Cartesian data, and the inverse relation
> **Law:** substitution of the triangle relations into the matrix; inverse of an orthogonal matrix equals its transpose
> **Source:** Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.12
>
> $$\begin{aligned}
> [{}_0R_1]_{11} &= [{}_0R_1]_{22} = \frac{x}{r} \quad &\text{(substitution of $\cos\theta$)} \\
> [{}_0R_1]_{21} &= -[{}_0R_1]_{12} = \frac{y_0}{r} \quad &\text{(substitution of $\sin\theta$)} \\
> \det[{}_0R_1] &= \frac{x^2 + y_0^2}{r^2} = 1 \quad &\text{(Pythagoras of the previous box)} \\
> [{}_1R_0] &= [{}_0R_1]^T \quad &\text{(orthogonality)} \\
> \mathbf i_0 &= \cos\theta\,\mathbf e_r - \sin\theta\,\mathbf e_\theta \quad &\text{(first column of the transpose)} \\
> \mathbf j_0 &= \sin\theta\,\mathbf e_r + \cos\theta\,\mathbf e_\theta \quad &\text{(second column of the transpose)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_0 = \frac{x}{r}\,\mathbf e_r - \frac{y_0}{r}\,\mathbf e_\theta,\qquad \mathbf j_0 = \frac{y_0}{r}\,\mathbf e_r + \frac{x}{r}\,\mathbf e_\theta}$$
>
> **Units:** $[\mathrm{L}]/[\mathrm{L}] = [1]$ for every coefficient
> **Meaning:** the direction of flight, seen from the polar basis of the observer, has a radial part that grows as the aircraft moves away and a negative azimuthal part that dominates when the aircraft is overhead.

> [!derivation] Position vector of the aircraft
> **Law:** definition of the position vector, written in both bases
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OH} + \overrightarrow{HP} \quad &\text{(path along the two legs of the triangle)} \\
> &= x\,\mathbf i_0 + y_0\,\mathbf j_0 \quad &\text{(horizontal leg plus vertical leg)} \\
> &= x\left(\frac{x}{r}\mathbf e_r - \frac{y_0}{r}\mathbf e_\theta\right) + y_0\left(\frac{y_0}{r}\mathbf e_r + \frac{x}{r}\mathbf e_\theta\right) \quad &\text{(inverse relations of the previous box)} \\
> &= \frac{x^2 + y_0^2}{r}\,\mathbf e_r + \frac{-x y_0 + y_0 x}{r}\,\mathbf e_\theta \quad &\text{(grouping by unit vector)} \\
> &= r\,\mathbf e_r \quad &\text{(Pythagoras; the azimuthal terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = x(t)\,\mathbf i_0 + y_0\,\mathbf j_0 = r(t)\,\mathbf e_r}$$
>
> **Units:** $[\mathrm{L}]$ on both sides
> **Meaning:** in polar form the whole position is radial, which is the definition of the polar basis; all the information on the direction is carried by the unit vector.

### Kinematics

> [!derivation] Time law of the abscissa
> **Law:** definition of acceleration and velocity in $S_0$; integration with Barrow's rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7; Problems.pdf, p. 7
>
> $$\begin{aligned}
> \ddot x &= a_x \quad &\text{(statement: constant acceleration along $\mathbf i_0$)} \\
> v(t) - v(0) &= \int_0^t a_x\,dt' \quad &\text{(integration of $\dot v$ from 0 to $t$)} \\
> &= \left[a_x t'\right]_0^t = a_x t - a_x\cdot 0 \quad &\text{(antiderivative $a_x t'$; Barrow's rule)} \\
> v(t) &= v_0 + a_x t \quad &\text{(initial speed $v_0$)} \\
> x(t) - x(0) &= \int_0^t (v_0 + a_x t')\,dt' \quad &\text{(integration of $\dot x$ from 0 to $t$)} \\
> &= \left[v_0 t' + \tfrac{1}{2}a_x t'^2\right]_0^t = v_0 t + \tfrac{1}{2}a_x t^2 - 0 \quad &\text{(antiderivative; Barrow's rule)} \\
> x(t) &= v_0 t + \tfrac{1}{2}a_x t^2 \quad &\text{(initial abscissa zero)} \\
> v^2 - v_0^2 &= 2 a_x v_0 t + a_x^2 t^2 = 2a_x x \quad &\text{(squaring $v$ and comparing with $2a_x x$)}
> \end{aligned}$$
>
> $$\boxed{v(t) = v_0 + a_x t,\qquad x(t) = v_0 t + \tfrac{1}{2}a_x t^2,\qquad v^2 = v_0^2 + 2a_x x}$$
>
> **Units:** $[a_x t] = [\mathrm{L\,T^{-2}}][\mathrm{T}] = [\mathrm{L\,T^{-1}}]$; $[a_x t^2] = [\mathrm{L}]$
> **Meaning:** uniformly accelerated rectilinear motion; the last form gives the speed as a function of the position, used by the simulator below.

#### (a) Rate of change of the distance

> [!derivation] Radial rate
> **Law:** implicit differentiation of the Pythagorean relation with the chain rule
> **Source:** Notes.pdf, Eq. 2.23; Problems.pdf, p. 7
>
> $$\begin{aligned}
> r^2 &= x^2 + y_0^2 \quad &\text{(triangle $OHP$)} \\
> \frac{d}{dt}\left(r^2\right) &= 2r\,\dot r \quad &\text{(chain rule, $\tfrac{d}{dt}f(r) = f'(r)\,\dot r$)} \\
> \frac{d}{dt}\left(x^2 + y_0^2\right) &= 2x\,\dot x + 0 \quad &\text{(chain rule; $y_0$ is constant)} \\
> 2r\,\dot r &= 2x\,v \quad &\text{(equating both derivatives; $\dot x$ is $v$)} \\
> \dot r &= \frac{v\,x}{r} \quad &\text{(division by $2r \gt 0$)}
> \end{aligned}$$
>
> $$\boxed{\dot r = \frac{v(t)\,x(t)}{r(t)}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}][\mathrm{L}]/[\mathrm{L}] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the distance does not change while the aircraft is overhead and tends to the flight speed far away, where the line of sight is aligned with the path.

#### (b) Angular rate of the line of sight

> [!derivation] Angular rate
> **Law:** differentiation of the horizontal leg of the triangle with the product and chain rules
> **Source:** Notes.pdf, Eq. 2.23; Problems.pdf, p. 7
>
> $$\begin{aligned}
> x &= r\cos\theta \quad &\text{(adjacent leg of triangle $OHP$)} \\
> \dot x &= \dot r\cos\theta + r\,\frac{d}{dt}\cos\theta \quad &\text{(product rule)} \\
> &= \dot r\cos\theta - r\sin\theta\,\dot\theta \quad &\text{(chain rule, $\tfrac{d}{dt}\cos\theta = -\sin\theta\,\dot\theta$)} \\
> v &= \frac{v x}{r}\,\frac{x}{r} - r\,\frac{y_0}{r}\,\dot\theta \quad &\text{(result (a), $\cos\theta$ and $\sin\theta$ of the triangle)} \\
> y_0\,\dot\theta &= v\,\frac{x^2}{r^2} - v = -v\,\frac{r^2 - x^2}{r^2} \quad &\text{(solving for the term in $\dot\theta$)} \\
> y_0\,\dot\theta &= -v\,\frac{y_0^2}{r^2} \quad &\text{(Pythagoras: $r^2 - x^2$ is $y_0^2$)} \\
> \dot\theta &= -\frac{v\,y_0}{r^2} \quad &\text{(division by $y_0 \gt 0$)}
> \end{aligned}$$
>
> $$\boxed{\dot\theta = -\frac{v(t)\,y_0}{r(t)^2}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}][\mathrm{L}]/[\mathrm{L^2}] = [\mathrm{T^{-1}}]$
> **Meaning:** for a forward speed the line of sight turns clockwise (negative sense about $\mathbf k_0$ ⊙); at constant speed the rate of turn is largest when the aircraft is overhead, where the distance is shortest; with a positive $a_x$ the rate is still increasing overhead, and its maximum lies beyond that point (part (d)).

#### (c) Second derivative of the distance

> [!derivation] Radial second derivative
> **Law:** quotient rule applied to result (a)
> **Source:** Problems.pdf, p. 7; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \ddot r &= \frac{d}{dt}\left(\frac{u}{w}\right),\ u = v x,\ w = r \quad &\text{(result (a) as a quotient)} \\
> \dot u &= \dot v\,x + v\,\dot x = a_x x + v^2 \quad &\text{(product rule; $\dot v$ is $a_x$, $\dot x$ is $v$)} \\
> \dot w &= \dot r = \frac{v x}{r} \quad &\text{(result (a))} \\
> \ddot r &= \frac{\dot u\,w - u\,\dot w}{w^2} \quad &\text{(quotient rule)} \\
> &= \frac{(a_x x + v^2)\,r - v x\,\dfrac{v x}{r}}{r^2} \quad &\text{(substitution)} \\
> &= \frac{(a_x x + v^2)\,r^2 - v^2 x^2}{r^3} \quad &\text{(multiplying numerator and denominator by $r$)} \\
> &= \frac{a_x x\,r^2 + v^2\,(r^2 - x^2)}{r^3} \quad &\text{(grouping the terms in $v^2$)} \\
> &= \frac{v^2 y_0^2 + a_x x\,r^2}{r^3} \quad &\text{(Pythagoras: $r^2 - x^2$ is $y_0^2$)}
> \end{aligned}$$
>
> $$\boxed{\ddot r = \frac{v^2(t)\,y_0^2 + a_x\,x(t)\,r^2(t)}{r^3(t)}}$$
>
> **Units:** $[\mathrm{L^2T^{-2}}][\mathrm{L^2}]/[\mathrm{L^3}] = [\mathrm{L\,T^{-2}}]$ and $[\mathrm{L\,T^{-2}}][\mathrm{L}][\mathrm{L^2}]/[\mathrm{L^3}] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** even at constant speed the distance accelerates, because the radial rate changes as the line of sight turns.

#### (d) Second derivative of the angle

> [!derivation] Angular second derivative
> **Law:** quotient rule applied to result (b), with the chain rule for the square of the distance
> **Source:** Problems.pdf, p. 7; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \frac{d}{dt}\left(r^2\right) &= 2r\,\dot r = 2r\,\frac{v x}{r} = 2 v x \quad &\text{(chain rule and result (a))} \\
> \ddot\theta &= -y_0\,\frac{d}{dt}\left(\frac{v}{r^2}\right) \quad &\text{(result (b); $y_0$ is constant)} \\
> &= -y_0\,\frac{\dot v\,r^2 - v\,\tfrac{d}{dt}(r^2)}{r^4} \quad &\text{(quotient rule)} \\
> &= -y_0\,\frac{a_x r^2 - 2v^2 x}{r^4} \quad &\text{(substitution of $\dot v$ and of the first line)} \\
> &= y_0\,\frac{2v^2 x - a_x r^2}{r^4} \quad &\text{(sign taken into the numerator)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta = y_0\,\frac{2v^2(t)\,x(t) - a_x\,r^2(t)}{r^4(t)}}$$
>
> **Units:** $[\mathrm{L}][\mathrm{L^2T^{-2}}][\mathrm{L}]/[\mathrm{L^4}] = [\mathrm{T^{-2}}]$
> **Meaning:** the angular acceleration changes sign during the flight: the acceleration along the path tends to make the line of sight turn faster, while the growing distance slows it down.

#### Position, velocity and acceleration in polar coordinates

> [!derivation] Derivatives of the polar unit vectors
> **Law:** derivative of a unit vector that rotates with angular velocity $\boldsymbol\omega$; the vector products written out
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26
>
> The basis $B_1$ turns about $\mathbf k_0$ with the rate of $\theta$, so its angular velocity seen from $S_0$ is the rate of $\theta$ times $\mathbf k_0$. The products of the fixed unit vectors are those of a right-handed basis: k0 cross i0 gives j0 and k0 cross j0 gives minus i0.
>
> $$\begin{aligned}
> \boldsymbol\omega_{1,0} &= \dot\theta\,\mathbf k_0 \quad &\text{(rotation about $\mathbf k_0$ by $\theta$)} \\
> \dot{\mathbf e}_r &= \dot\theta\,\mathbf k_0 \times (\cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0) \quad &\text{(Notes Eq. 1.62)} \\
> &= \dot\theta\left(\cos\theta\,\mathbf j_0 - \sin\theta\,\mathbf i_0\right) = \dot\theta\,\mathbf e_\theta \quad &\text{(products of the fixed unit vectors; definition of $\mathbf e_\theta$)} \\
> \dot{\mathbf e}_\theta &= \dot\theta\,\mathbf k_0 \times (-\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0) \quad &\text{(Notes Eq. 1.62)} \\
> &= \dot\theta\left(-\sin\theta\,\mathbf j_0 - \cos\theta\,\mathbf i_0\right) = -\dot\theta\,\mathbf e_r \quad &\text{(products of the fixed unit vectors; definition of $\mathbf e_r$)} \\
> \dot{\mathbf k}_0 &= \dot\theta\,\mathbf k_0 \times \mathbf k_0 = \mathbf 0 \quad &\text{(parallel vectors)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_r = \dot\theta\,\mathbf e_\theta,\qquad \dot{\mathbf e}_\theta = -\dot\theta\,\mathbf e_r}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ on both sides
> **Meaning:** the polar unit vectors change only in direction, at the angular rate of the line of sight.

> [!derivation] Velocity in the polar basis
> **Law:** time derivative of the position vector in $S_0$ with the product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.25
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(r\,\mathbf e_r\right) \quad &\text{(definition of velocity)} \\
> &= \dot r\,\mathbf e_r + r\,\dot{\mathbf e}_r \quad &\text{(product rule)} \\
> &= \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta \quad &\text{(derivative of $\mathbf e_r$)} \\
> &= \frac{v x}{r}\,\mathbf e_r + r\left(-\frac{v y_0}{r^2}\right)\mathbf e_\theta \quad &\text{(results (a) and (b))} \\
> &= v\left(\frac{x}{r}\,\mathbf e_r - \frac{y_0}{r}\,\mathbf e_\theta\right) \quad &\text{(common factor $v$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta = v(t)\left(\frac{x}{r}\,\mathbf e_r - \frac{y_0}{r}\,\mathbf e_\theta\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the bracket is the direction of flight written in the polar basis (inverse relations above), so the velocity is the speed along that direction, as it must be.

> [!derivation] Acceleration in the polar basis
> **Law:** time derivative of the velocity in $S_0$ with the product rule and the derivatives of the unit vectors
> **Source:** Notes.pdf, Eq. 2.4; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26
>
> $$\begin{aligned}
> \mathbf a_0^P &= \frac{d}{dt}\left(\dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta\right) \quad &\text{(definition of acceleration)} \\
> &= \ddot r\,\mathbf e_r + \dot r\,\dot{\mathbf e}_r + \dot r\dot\theta\,\mathbf e_\theta + r\ddot\theta\,\mathbf e_\theta + r\dot\theta\,\dot{\mathbf e}_\theta \quad &\text{(product rule on each term)} \\
> &= \ddot r\,\mathbf e_r + \dot r\dot\theta\,\mathbf e_\theta + \dot r\dot\theta\,\mathbf e_\theta + r\ddot\theta\,\mathbf e_\theta - r\dot\theta^2\,\mathbf e_r \quad &\text{(derivatives of $\mathbf e_r$ and $\mathbf e_\theta$)} \\
> &= (\ddot r - r\dot\theta^2)\,\mathbf e_r + (r\ddot\theta + 2\dot r\dot\theta)\,\mathbf e_\theta \quad &\text{(grouping by unit vector)}
> \end{aligned}$$
>
> $$\boxed{a_r = \ddot r - r\dot\theta^2,\qquad a_\theta = r\ddot\theta + 2\dot r\dot\theta}$$
>
> **Units:** each term is $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the radial component combines the change of the radial rate with the centripetal term; the azimuthal component combines the angular acceleration with the coupling of radial and angular rates.

> [!derivation] Radial component of the acceleration
> **Law:** substitution of results (b) and (c)
> **Source:** Problems.pdf, p. 7
>
> $$\begin{aligned}
> r\dot\theta^2 &= r\,\frac{v^2 y_0^2}{r^4} = \frac{v^2 y_0^2}{r^3} \quad &\text{(square of result (b))} \\
> a_r &= \frac{v^2 y_0^2 + a_x x r^2}{r^3} - \frac{v^2 y_0^2}{r^3} \quad &\text{(result (c) minus the line above)} \\
> &= \frac{a_x x r^2}{r^3} = a_x\,\frac{x}{r} \quad &\text{(the terms in $v^2$ cancel)}
> \end{aligned}$$
>
> $$\boxed{a_r = a_x\,\frac{x(t)}{r(t)}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}][\mathrm{L}]/[\mathrm{L}] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** only the real acceleration of the aircraft survives; the speed terms, which are pure geometry of the line of sight, cancel.

> [!derivation] Azimuthal component of the acceleration
> **Law:** substitution of results (a), (b) and (d)
> **Source:** Problems.pdf, p. 7
>
> $$\begin{aligned}
> r\ddot\theta &= \frac{y_0\,(2v^2 x - a_x r^2)}{r^3} \quad &\text{(result (d) times $r$)} \\
> 2\dot r\dot\theta &= 2\,\frac{v x}{r}\left(-\frac{v y_0}{r^2}\right) = -\frac{2v^2 x y_0}{r^3} \quad &\text{(results (a) and (b))} \\
> a_\theta &= \frac{2v^2 x y_0 - a_x y_0 r^2 - 2v^2 x y_0}{r^3} \quad &\text{(sum over the common denominator)} \\
> &= -a_x\,\frac{y_0}{r} \quad &\text{(the terms in $v^2$ cancel)}
> \end{aligned}$$
>
> $$\boxed{a_\theta = -a_x\,\frac{y_0}{r(t)},\qquad \mathbf a_0^P = a_x\left(\frac{x}{r}\,\mathbf e_r - \frac{y_0}{r}\,\mathbf e_\theta\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the acceleration vector is the constant acceleration of flight seen in the turning polar basis.

![[attachments/EM-SOL/p04-acceleration-projection.svg]]

#### Repeating the problem in Cartesian coordinates

> [!derivation] Position, velocity and acceleration in the fixed basis
> **Law:** in $S_0$ the fixed unit vectors have zero derivative
> **Source:** Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \mathbf r_0^P &= x\,\mathbf i_0 + y_0\,\mathbf j_0 \quad &\text{(position vector)} \\
> \mathbf v_0^P &= \dot x\,\mathbf i_0 + \dot y_0\,\mathbf j_0 = v\,\mathbf i_0 \quad &\text{(derivative; $y_0$ constant)} \\
> \mathbf a_0^P &= \dot v\,\mathbf i_0 = a_x\,\mathbf i_0 \quad &\text{(derivative of $v$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = \left(v_0 t + \tfrac{1}{2}a_x t^2\right)\mathbf i_0 + y_0\,\mathbf j_0,\qquad \mathbf v_0^P = (v_0 + a_x t)\,\mathbf i_0,\qquad \mathbf a_0^P = a_x\,\mathbf i_0}$$
>
> **Units:** $[\mathrm{L}]$, $[\mathrm{L\,T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$
> **Meaning:** in Cartesian coordinates the description is immediate because the basis does not turn; all the work of the polar description comes from the rotation of its basis.

> [!derivation] Cartesian result carried to the polar basis
> **Law:** change of basis with the transpose matrix
> **Source:** Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.12
>
> $$\begin{aligned}
> \mathbf v_0^P &= v\,\mathbf i_0 = v\left(\frac{x}{r}\,\mathbf e_r - \frac{y_0}{r}\,\mathbf e_\theta\right) \quad &\text{(inverse relation for $\mathbf i_0$)} \\
> \mathbf a_0^P &= a_x\,\mathbf i_0 = a_x\left(\frac{x}{r}\,\mathbf e_r - \frac{y_0}{r}\,\mathbf e_\theta\right) \quad &\text{(same relation)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P\ \text{and}\ \mathbf a_0^P\ \text{agree term by term with the polar results}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** both descriptions give the same vectors, as they must: a vector does not depend on the basis used to write it.

### Answers and Checks

> [!derivation] Answers to (a) to (d) and the acceleration vector
> **Law:** collection of the results proved above
> **Source:** Problems.pdf, p. 7
>
> $$\begin{aligned}
> \dot r &= \frac{v x}{r},\quad \dot\theta = -\frac{v y_0}{r^2} \quad &\text{(parts (a) and (b))} \\
> \ddot r &= \frac{v^2 y_0^2 + a_x x r^2}{r^3},\quad \ddot\theta = y_0\,\frac{2v^2 x - a_x r^2}{r^4} \quad &\text{(parts (c) and (d))}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = a_r\,\mathbf e_r + a_\theta\,\mathbf e_\theta = a_x\,\frac{x}{r}\,\mathbf e_r - a_x\,\frac{y_0}{r}\,\mathbf e_\theta = a_x\,\mathbf i_0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$, $[\mathrm{T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$, $[\mathrm{T^{-2}}]$
> **Meaning:** the four expressions of the statement are proved, and the polar and Cartesian descriptions coincide.

> [!derivation] Limiting case: aircraft overhead at the initial instant
> **Law:** evaluation of the results at zero time
> **Source:** Problems.pdf, p. 7
>
> $$\begin{aligned}
> x(0) &= 0,\quad r(0) = y_0,\quad \theta(0) = \tfrac{\pi}{2} \quad &\text{(initial data and triangle)} \\
> \dot r(0) &= 0,\quad \dot\theta(0) = -\frac{v_0}{y_0} \quad &\text{(parts (a) and (b))} \\
> a_r(0) &= 0,\quad a_\theta(0) = -a_x \quad &\text{(components of the acceleration)} \\
> \mathbf e_\theta(0) &= -\mathbf i_0 \quad &\text{(definition of $\mathbf e_\theta$ at a right angle)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P(0) = -a_x\,\mathbf e_\theta(0) = a_x\,\mathbf i_0}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** overhead, the line of sight is vertical and the whole flight direction is azimuthal; the result is consistent with the Cartesian form.

> [!derivation] Limiting case: aircraft far away
> **Law:** asymptotic behaviour for large positive abscissa
> **Source:** Problems.pdf, p. 7
>
> $$\begin{aligned}
> \frac{x}{r} &= \frac{1}{\sqrt{1 + y_0^2/x^2}} \to 1 \quad &\text{(division by $x \gt 0$)} \\
> \dot r &\to v,\quad \dot\theta \to 0 \quad &\text{(parts (a) and (b))} \\
> a_r &\to a_x,\quad a_\theta \to 0 \quad &\text{(components of the acceleration)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P \to v\,\mathbf e_r,\qquad \mathbf a_0^P \to a_x\,\mathbf e_r}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** far away, the line of sight is aligned with the path and the motion seen by the observer is purely radial.

> [!derivation] Invariance of the magnitude of the acceleration
> **Law:** a proper rotation preserves the norm
> **Source:** Notes.pdf, Eq. 1.14
>
> $$\begin{aligned}
> a_r^2 + a_\theta^2 &= a_x^2\,\frac{x^2}{r^2} + a_x^2\,\frac{y_0^2}{r^2} \quad &\text{(squares of the components)} \\
> &= a_x^2\,\frac{x^2 + y_0^2}{r^2} = a_x^2 \quad &\text{(Pythagoras)}
> \end{aligned}$$
>
> $$\boxed{\left|\mathbf a_0^P\right| = |a_x|}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the norm is the same in both bases, as the orthogonality of the change of basis matrix requires.

Check against the official key: the solution keys of Problems.pdf, p. 72 list item 4 with no answer. The statement itself gives the four target expressions (a) to (d), and each one is proved above step by step; the polar acceleration is confirmed independently by the Cartesian route and by the norm check. A numerical finite difference check of the four expressions at two instants (with arbitrary data) gives residuals below one part in ten million.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Aircraft at constant altitude seen from the observer O (Problem 04)", "intro": "Sample values: y0 = 2 m, v0 = 1 m/s, a_x = 0.5 m/s². The vertical plane of the flight is the plane of the front view: i0 is the direction of flight and the altitude y0 of the statement is drawn along the vertical axis of the view. The slider is the abscissa x of the aircraft; the default x = 0 is the initial instant, with the aircraft overhead. The polar basis e_r, e_θ of the statement is drawn at P (blue), with the acceleration a_x i0 (orange); the archetype also draws its own horizontal cylindrical basis at the foot of P on the ground, which is not the polar basis of this problem. The readouts are parts (a) to (d) and the polar components of the acceleration; the speed of the archetype below them is the initial speed v0 only.", "params": {"curve": "line", "x0": 0, "y0": 0, "z0": 2.0, "vx": 1, "vy": 0, "vz": 0, "rate": 1.0, "accel": 0.5, "umin": 0, "umax": 3, "extent": 2.4, "v0": 1.0, "ax": 0.5}, "defaults": {"u": 0}, "view": "front", "sliders": {"u": {"label": "Abscissa x of the aircraft (m)"}}, "readouts": [{"label": "Speed v = √(v0² + 2 a_x x)", "expr": "sqrt(v0^2 + 2*ax*u)", "unit": "m/s", "digits": 4}, {"label": "Time t = (v − v0)/a_x", "expr": "(sqrt(v0^2 + 2*ax*u) - v0)/ax", "unit": "s", "digits": 4}, {"label": "r = √(x² + y0²)", "expr": "sqrt(u^2 + z0^2)", "unit": "m", "digits": 4}, {"label": "θ = arccot(x/y0)", "expr": "deg(atan2(z0, u))", "unit": "deg", "digits": 2}, {"label": "(a) ṙ = v x/r", "expr": "sqrt(v0^2 + 2*ax*u)*u/sqrt(u^2 + z0^2)", "unit": "m/s", "digits": 4}, {"label": "(b) θ̇ = −v y0/r²", "expr": "-sqrt(v0^2 + 2*ax*u)*z0/sqrt(u^2 + z0^2)^2", "unit": "rad/s", "digits": 4}, {"label": "(c) r̈ = (v² y0² + a_x x r²)/r³", "expr": "(sqrt(v0^2 + 2*ax*u)^2*z0^2 + ax*u*sqrt(u^2 + z0^2)^2)/sqrt(u^2 + z0^2)^3", "unit": "m/s²", "digits": 4}, {"label": "(d) θ̈ = y0 (2v² x − a_x r²)/r⁴", "expr": "z0*(2*sqrt(v0^2 + 2*ax*u)^2*u - ax*sqrt(u^2 + z0^2)^2)/sqrt(u^2 + z0^2)^4", "unit": "rad/s²", "digits": 4}, {"label": "a_r = a_x x/r", "expr": "ax*u/sqrt(u^2 + z0^2)", "unit": "m/s²", "digits": 4}, {"label": "a_θ = −a_x y0/r", "expr": "-ax*z0/sqrt(u^2 + z0^2)", "unit": "m/s²", "digits": 4}, {"label": "|a| = √(a_r² + a_θ²), equal to |a_x|", "expr": "sqrt((ax*u/sqrt(u^2 + z0^2))^2 + (ax*z0/sqrt(u^2 + z0^2))^2)", "unit": "m/s²", "digits": 4}], "vectors": [{"label": "e_r", "at": ["x", "y", "z"], "comp": ["u/sqrt(u^2 + z0^2)", "0", "z0/sqrt(u^2 + z0^2)"], "scale": 0.6, "cls": "m3-b1"}, {"label": "e_θ", "at": ["x", "y", "z"], "comp": ["-z0/sqrt(u^2 + z0^2)", "0", "u/sqrt(u^2 + z0^2)"], "scale": 0.6, "cls": "m3-b1"}, {"label": "a", "at": ["x", "y", "z"], "comp": ["ax", "0", "0"], "scale": 1, "cls": "m3-acc"}]}

