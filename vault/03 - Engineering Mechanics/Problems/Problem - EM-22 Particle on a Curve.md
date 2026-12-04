---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-22
title: "Problem 22: Particle on a Curve"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 22: Particle on a Curve"
heading_solution: "Problem 22: Particle on a Curve"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 22: Particle on a Curve

## Statement

A heavy point particle $P$ of mass $m$ is constrained to move without friction along the curve:

$$ y = a\left(1 - \cos\frac{x}{a}\right) \tag{4} $$

in the range $-\pi a \le x \le \pi a$, where $a$ is a positive constant. Initially, the particle is located at $x = 0$ with velocity $v_0$ along the positive $x$ axis.

![[attachments/EM/T5-P22-figure.png]]
*Figure: Heavy particle m on the curve y = a(1 - cos(x/a)) between x = -pi a and x = pi a, gravity g downward Source: Problems.pdf, p. 10.*

* **(a)** Reduce the problem to integrals.
* **(b)** If $v_0 = \sqrt{ga}$, determine the minimum and maximum value of $x$ along the motion.
* **(c)** What should be the minimum value of $v_0$ in order to reach $x = \pi a$?

Let's assume now that the curve containing the point particle rotates around the $OY$ axis with constant angular velocity $\boldsymbol{\omega} = \Omega\mathbf{j}$.

* **(d)** Define a convenient moving reference frame with origin in $O$, $OX_1Y_1Z_1$. Determine the inertia force that acts on the particle in this moving reference frame as a function of $m, \Omega, x_1$ and $\dot{x}_1$, where $x_1$ represents the position coordinate of $P$ along $OX_1$.
* **(e)** Reduce the problem to quadratures and determine the value of the reaction force.
* **(f)** Find out a trascendental [sic] equation whose solutions are the equilibrium positions of the point particle in $OX_1Y_1Z_1$.
* **(g)** If $\Omega$ were a function of time, would it be possible to use the energy equation in the same way as before? Justify your answer.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ slides without friction on a plane curve of the shape given in the table, between the two crests at plus and minus $\pi a$; it starts at $O$ with the speed $v_0$ along the positive $x$ axis (Problems.pdf, p. 10). Parts (a) to (c) take the curve at rest; parts (d) to (g) let it turn about the vertical axis $OY$ with the constant rate $\Omega$. The fixed curve is solved in the inertial frame with the projections of Notes.pdf, Sec. 6.5; the turning curve in the frame attached to it, with the composition of motions of Notes.pdf, Sec. 3.2 and the inertia forces of Notes.pdf, Sec. 4.9.

| Item | Definition |
| :--- | :--- |
| Curve | $y = a\left(1 - \cos(x/a)\right)$ for $-\pi a \le x \le \pi a$, in a vertical plane; $a \gt 0$ |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$: $\mathbf i_0$ along $OX$ (horizontal), $\mathbf j_0$ along $OY$ (vertical, up; the $\mathbf j$ of the statement), $\mathbf k_0 = \mathbf i_0\times\mathbf j_0$, horizontal (Notes.pdf, Eq. 2.1) |
| Moving frame (parts d to g) | $S_1 = \{O;\ \mathcal B_1\}$, the frame $OX_1Y_1Z_1$ attached to the curve: $\mathbf i_1$ along $OX_1$ in the plane of the curve, $\mathbf j_1 = \mathbf j_0$ the axis of rotation, $\mathbf k_1 = \mathbf i_1\times\mathbf j_1$ normal to the plane of the curve; it coincides with $S_0$ at $t = 0$ and turns by the angle $\Omega t$ about $\mathbf j_0$ |
| Curve basis | $\{\mathbf e_t, \mathbf n, \mathbf k\}$ at $P$: unit tangent in the sense of growing abscissa, in-plane unit normal $\mathbf n$ (the tangent turned by $+90^\circ$ in the plane), and the normal to the plane ($\mathbf k_0$ for the fixed curve, $\mathbf k_1$ for the turning one) |
| Coordinates | $x$, abscissa of $P$ along $OX$ (fixed curve); $x_1$, abscissa of $P$ along $OX_1$ (turning curve) |
| Shorthand | $s = \sin(x_1/a)$, $c = \cos(x_1/a)$, $D = \sqrt{1 + s^2}$ (the same letters with $x$ for the fixed curve) |
| Constraints | $P$ in the plane of the curve and on the curve: two holonomic, smooth, bilateral constraints (rheonomic in $S_0$ when the curve turns, fixed in $S_1$) |
| Degrees of freedom | 3 minus 2: 1, the abscissa $x(t)$ or $x_1(t)$; the angle $\Omega t$ is prescribed |
| Data | $m$ [kg], $a$ [m], $g$ [m s$^{-2}$], $v_0$ [m s$^{-1}$], $\Omega$ [rad s$^{-1}$] |
| Initial state | $x(0) = 0$ (or $x_1(0) = 0$), absolute velocity $v_0\,\mathbf i_0$ |
| Unknowns | the abscissa as a function of time; the reaction $\mathbf N = N_n\,\mathbf n + N_b\,\mathbf k$ (normal subspace of a curve, Notes.pdf, Eq. 6.16) |
| Applied force | weight $-mg\,\mathbf j_0$ |
| Inertia forces (in $S_1$) | of the origin, Euler, centrifugal and Coriolis (Notes.pdf, Eq. 4.62) |
| Hypotheses | $S_0$ inertial, uniform gravity, smooth curve (no tangential reaction), the rotation of the curve imposed from outside (whatever torque it needs is supplied) |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p22-curve-plane.svg]]

> [!derivation] Position vector and slope triangle in the plane of the curve
> **Law:** position vector as the sum of its components; chain rule; right triangle of the arc element
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.19; Problems.pdf, p. 10
>
> The plane of the curve is drawn with the horizontal axis to the right and $\mathbf j_0$ up. For the fixed curve the horizontal axis is $OX$ with $\mathbf i_0$; for the turning curve the same drawing holds in $S_1$ with $OX_1$, $\mathbf i_1$ and $x_1$. The position of $P$ is the sum of its two dashed components: the abscissa along the horizontal axis and the height given by the equation of the curve. Moving a distance $dx_1$ along the axis, the height changes by $dy$; in the shaded right triangle the leg adjacent to the tangent angle $\alpha$ is $dx_1$, the opposite leg is $dy$ and the hypotenuse is the arc element $d\ell$ (Eq. 2.19, where it is called $ds$; here $s$ is the sine of the shorthand).
>
> $$\begin{aligned}
> \mathbf r_1^P &= x_1\,\mathbf i_1 + a\left(1 - \cos\frac{x_1}{a}\right)\mathbf j_1 \quad &\text{(abscissa plus height on the curve)} \\
> \frac{d}{dx_1}\cos\frac{x_1}{a} &= -\sin\frac{x_1}{a}\cdot\frac{d}{dx_1}\left(\frac{x_1}{a}\right) = -\frac{1}{a}\sin\frac{x_1}{a} \quad &\text{(chain rule)} \\
> \frac{dy}{dx_1} &= a\cdot\frac{1}{a}\sin\frac{x_1}{a} = s \quad &\text{(derivative of the height; shorthand $s$)} \\
> d\ell^2 &= dx_1^2 + dy^2 = \left(1 + s^2\right)dx_1^2 \quad &\text{(Pythagoras in the slope triangle)} \\
> d\ell &= D\,dx_1, \quad \cos\alpha = \frac{dx_1}{d\ell} = \frac{1}{D}, \quad \sin\alpha = \frac{dy}{d\ell} = \frac{s}{D} \quad &\text{(adjacent and opposite legs over the hypotenuse)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_1^P = x_1\,\mathbf i_1 + a\left(1 - \cos\frac{x_1}{a}\right)\mathbf j_1, \qquad \frac{d\ell}{dx_1} = D = \sqrt{1 + \sin^2\frac{x_1}{a}}, \qquad \tan\alpha = \sin\frac{x_1}{a}}$$
>
> **Units:** $[x_1] = [a] = [\mathrm{L}]$; $x_1/a$ and the slope dimensionless
> **Meaning:** $x_1$ zero gives the initial point $O$; at the crests, plus and minus $\pi a$, the height is twice $a$. The fixed curve has the same expressions with $x$, $\mathbf i_0$ and $\mathbf j_0$.

> [!derivation] Tangent and normal of the curve: rotation by alpha in its plane
> **Law:** unit tangent along the hypotenuse of the slope triangle; elementary rotation about the normal to the plane and its checks
> **Source:** Notes.pdf, Eq. 2.9; Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20
>
> The plane is seen with $\mathbf i_1$ to the right and $\mathbf j_1$ up, so $\mathbf k_1$, their cross product, points out of the paper (⊙) and a positive rotation about it is counterclockwise. $\mathbf e_t$ is $\mathbf i_1$ turned by $\alpha$: hypotenuse 1, adjacent leg $\cos\alpha$ along $\mathbf i_1$, opposite leg $\sin\alpha$ along $\mathbf j_1$. $\mathbf n$ is $\mathbf j_1$ turned by the same angle: adjacent leg $\cos\alpha$ along $\mathbf j_1$, opposite leg $\sin\alpha$ along minus $\mathbf i_1$ (the upward vector turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf e_t &= \cos\alpha\,\mathbf i_1 + \sin\alpha\,\mathbf j_1 = \frac{\mathbf i_1 + s\,\mathbf j_1}{D} \quad &\text{(right triangle of $\mathbf e_t$; Eq. 2.9: $d\mathbf r/d\ell$)} \\
> \mathbf n &= -\sin\alpha\,\mathbf i_1 + \cos\alpha\,\mathbf j_1 = \frac{-s\,\mathbf i_1 + \mathbf j_1}{D} \quad &\text{(right triangle of $\mathbf n$: opposite leg on $-\mathbf i_1$)} \\
> \det[{}_1R_t] &= (+1)\cdot 1\cdot\left(\cos\alpha\cos\alpha - (-\sin\alpha)\sin\alpha\right) = \frac{1 + s^2}{D^2} = 1 \quad &\text{(expansion along the third row, cofactor sign $(-1)^{3+3}$)} \\
> \mathbf e_t\cdot\mathbf e_t &= \frac{1 + s^2}{D^2} = 1, \quad \mathbf e_t\cdot\mathbf n = \frac{-s + s}{D^2} = 0 \quad &\text{(columns orthonormal: $[{}_1R_t][{}_1R_t]^T = I$)} \\
> \mathbf j_1\cdot\mathbf e_t &= \frac{s}{D}, \quad \mathbf j_1\cdot\mathbf n = \frac{1}{D}, \quad \mathbf i_1\cdot\mathbf e_t = \frac{1}{D}, \quad \mathbf i_1\cdot\mathbf n = -\frac{s}{D} \quad &\text{(projections used below)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_t = \frac{\mathbf i_1 + s\,\mathbf j_1}{D}, \quad \mathbf n = \frac{-s\,\mathbf i_1 + \mathbf j_1}{D}, \quad [{}_1R_t] = \begin{pmatrix} 1/D & -s/D & 0 \cr s/D & 1/D & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_1R_t] = 1}$$
>
> **Units:** dimensionless: $[1]$
> **Meaning:** the reaction of the smooth curve lies in the plane spanned by the normal $\mathbf n$ and the normal to the plane; projecting on the tangent removes it.

![[attachments/EM-SOL/p22-top-view.svg]]

> [!derivation] Basis of the turning curve: rotation by Omega t about j0
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19; [Lecture 5, Slide 16]
>
> View from above, along $\mathbf j_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf k_0$, the cross product of $\mathbf i_0$ and $\mathbf j_0$, points down the page (right-hand rule: fingers from $\mathbf i_0$, to the right, towards $\mathbf j_0$, towards the reader; the thumb goes down the page), so minus $\mathbf k_0$ points up the page. A positive $\Omega$ turns the curve counterclockwise in this view. $\mathbf i_1$ is $\mathbf i_0$ turned by $\Omega t$: hypotenuse 1, adjacent leg $\cos\Omega t$ along $\mathbf i_0$, opposite leg $\sin\Omega t$ up the page, that is along minus $\mathbf k_0$ (the minus sign). $\mathbf k_1$ is $\mathbf k_0$ (down the page) turned by the same angle: its tip moves towards the right, adjacent leg $\cos\Omega t$ along $\mathbf k_0$, opposite leg $\sin\Omega t$ along plus $\mathbf i_0$.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\Omega t\,\mathbf i_0 - \sin\Omega t\,\mathbf k_0 \quad &\text{(right triangle of $\mathbf i_1$: opposite leg on $-\mathbf k_0$)} \\
> \mathbf j_1 &= \mathbf j_0 \quad &\text{(axis of the rotation)} \\
> \mathbf k_1 &= \sin\Omega t\,\mathbf i_0 + \cos\Omega t\,\mathbf k_0 \quad &\text{(right triangle of $\mathbf k_1$)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\Omega t\cos\Omega t - \sin\Omega t\left(-\sin\Omega t\right)\right) = 1 \quad &\text{(expansion along the second row, cofactor sign $(-1)^{2+2}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\Omega t + \sin^2\Omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{13} = -\cos\Omega t\sin\Omega t + \sin\Omega t\cos\Omega t = 0 \quad &\text{(rows times rows; row 2 is the unit row of $\mathbf j_0$)} \\
> \mathbf i_1\times\mathbf j_1 &= \cos\Omega t\,\mathbf i_0\times\mathbf j_0 - \sin\Omega t\,\mathbf k_0\times\mathbf j_0 = \cos\Omega t\,\mathbf k_0 + \sin\Omega t\,\mathbf i_0 = \mathbf k_1 \quad &\text{(right-handed; $\mathbf k_0\times\mathbf j_0 = -\mathbf i_0$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\Omega t & 0 & \sin\Omega t \cr 0 & 1 & 0 \cr -\sin\Omega t & 0 & \cos\Omega t \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[\Omega t] = [\mathrm{T^{-1}}][\mathrm{T}] = [1]$
> **Meaning:** it is the matrix of Eq. 1.19 with the angle $\Omega t$; at the start the two frames coincide.

### Kinematics

> [!derivation] Fixed curve: velocity and acceleration
> **Law:** time derivative of the position in $S_0$ with the constant basis $\mathcal B_0$; chain rule and product rule
> **Source:** Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7; Notes.pdf, Eq. 2.16
>
> $$\begin{aligned}
> \mathbf r_0^P &= x\,\mathbf i_0 + a\left(1 - \cos\frac{x}{a}\right)\mathbf j_0 \quad &\text{(position box with $x$, $\mathbf i_0$, $\mathbf j_0$)} \\
> \frac{d}{dt}\left[a\left(1 - \cos\frac{x}{a}\right)\right] &= a\sin\frac{x}{a}\cdot\frac{\dot x}{a} = \sin\frac{x}{a}\,\dot x \quad &\text{(chain rule through $x(t)$)} \\
> \mathbf v_0^P &= \dot x\,\mathbf i_0 + \sin\frac{x}{a}\,\dot x\,\mathbf j_0 = D\,\dot x\,\mathbf e_t \quad &\text{(Eq. 2.6; $\mathbf e_t$ of the tangent box)} \\
> \frac{d}{dt}\left(\sin\frac{x}{a}\,\dot x\right) &= \frac{1}{a}\cos\frac{x}{a}\,\dot x\cdot\dot x + \sin\frac{x}{a}\,\ddot x \quad &\text{(product rule; chain rule on the sine)} \\
> \mathbf a_0^P &= \ddot x\,\mathbf i_0 + \left(s\,\ddot x + \frac{c}{a}\,\dot x^2\right)\mathbf j_0 \quad &\text{(Eq. 2.7)} \\
> \mathbf a_0^P\cdot\mathbf e_t &= \frac{\ddot x + s^2\ddot x + \frac{sc}{a}\dot x^2}{D} = \frac{\left(1 + s^2\right)\ddot x + \frac{sc}{a}\dot x^2}{D} \quad &\text{(projection on $\mathbf e_t$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot x\,\mathbf i_0 + \sin\frac{x}{a}\,\dot x\,\mathbf j_0, \qquad \mathbf a_0^P\cdot\mathbf e_t = \frac{1}{D}\left[\left(1 + \sin^2\frac{x}{a}\right)\ddot x + \frac{1}{a}\sin\frac{x}{a}\cos\frac{x}{a}\,\dot x^2\right]}$$
>
> **Units:** $[\dot x] = [\mathrm{L\,T^{-1}}]$; $[\ddot x] = [\dot x^2/a] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the speed along the curve is the factor $D$ times the horizontal rate; it is larger than the horizontal rate wherever the curve is inclined.

> [!derivation] Motion of the turning frame and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9; [Lecture 5, Slide 16]
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \Omega\,\mathbf j_1, \quad \boldsymbol\alpha_{10} = \dot\Omega\,\mathbf j_1 = \mathbf 0 \quad &\text{(simple rotation about the fixed $\mathbf j_0 = \mathbf j_1$; $\Omega$ constant)} \\
> \mathbf r_0^O &= \mathbf 0, \quad \mathbf v_0^O = \mathbf 0, \quad \mathbf a_0^O = \mathbf 0 \quad &\text{(origin of $S_1$ at the fixed point $O$)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \Omega\,\mathbf j_1\times\mathbf i_1 = -\Omega\,\mathbf k_1 \quad &\text{(Eq. 3.3; $\mathbf j_1\times\mathbf i_1 = -\mathbf k_1$)} \\
> \left.\frac{d\mathbf j_1}{dt}\right|_0 &= \Omega\,\mathbf j_1\times\mathbf j_1 = \mathbf 0 \quad &\text{(Eq. 3.4)} \\
> \left.\frac{d\mathbf k_1}{dt}\right|_0 &= \Omega\,\mathbf j_1\times\mathbf k_1 = \Omega\,\mathbf i_1 \quad &\text{(Eq. 3.5; $\mathbf j_1\times\mathbf k_1 = \mathbf i_1$)} \\
> \frac{d}{dt}\left(\cos\Omega t\,\mathbf i_0 - \sin\Omega t\,\mathbf k_0\right) &= -\Omega\sin\Omega t\,\mathbf i_0 - \Omega\cos\Omega t\,\mathbf k_0 = -\Omega\,\mathbf k_1 \quad &\text{(check: chain rule on the components of $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \Omega\,\mathbf j_1, \quad \boldsymbol\alpha_{10} = \mathbf 0, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = -\Omega\,\mathbf k_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \mathbf 0, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \Omega\,\mathbf i_1}$$
>
> **Units:** $[\Omega] = [\mathrm{T^{-1}}]$
> **Meaning:** seen from above the plane of the curve turns counterclockwise; seen from $S_1$ its unit vectors are constant.

> [!derivation] Turning curve: relative velocity and relative acceleration
> **Law:** time derivatives in $S_1$, where $\mathbf i_1$ and $\mathbf j_1$ are constant; chain rule and product rule
> **Source:** Notes.pdf, Eq. 3.7; Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24
>
> $$\begin{aligned}
> \mathbf v_1^P &= \left.\frac{d\mathbf r_1^P}{dt}\right|_1 = \dot x_1\,\mathbf i_1 + \sin\frac{x_1}{a}\,\dot x_1\,\mathbf j_1 \quad &\text{(chain rule on the height, as for the fixed curve)} \\
> \mathbf a_1^P &= \ddot x_1\,\mathbf i_1 + \left(s\,\ddot x_1 + \frac{c}{a}\,\dot x_1^2\right)\mathbf j_1 \quad &\text{(product rule on $\sin(x_1/a)\,\dot x_1$)} \\
> \mathbf a_1^P\cdot\mathbf e_t &= \frac{\left(1 + s^2\right)\ddot x_1 + \frac{sc}{a}\dot x_1^2}{D} \quad &\text{(projection on $\mathbf e_t$)} \\
> \mathbf a_1^P\cdot\mathbf n &= \frac{-s\,\ddot x_1 + s\,\ddot x_1 + \frac{c}{a}\dot x_1^2}{D} = \frac{c\,\dot x_1^2}{aD} \quad &\text{(projection on $\mathbf n$; the $\ddot x_1$ terms cancel)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_1^P = \dot x_1\,\mathbf i_1 + \sin\frac{x_1}{a}\,\dot x_1\,\mathbf j_1, \qquad \mathbf a_1^P = \ddot x_1\,\mathbf i_1 + \left(\sin\frac{x_1}{a}\,\ddot x_1 + \frac{\dot x_1^2}{a}\cos\frac{x_1}{a}\right)\mathbf j_1}$$
>
> **Units:** $[\dot x_1] = [\mathrm{L\,T^{-1}}]$; $[\ddot x_1] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** in $S_1$ the curve is at rest, so the relative motion has the kinematics of the fixed curve, with no component along $\mathbf k_1$.

> [!derivation] Absolute velocity and acceleration: transport, Coriolis and centripetal terms
> **Law:** time derivative in $S_0$ of the position written in the turning basis; product rule and derivatives of the unit vectors
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.20; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> Write $y_1$ for the height $a(1 - \cos(x_1/a))$, so that the position is $x_1\,\mathbf i_1 + y_1\,\mathbf j_1$.
>
> $$\begin{aligned}
> \mathbf v_0^P &= \dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + x_1\left.\frac{d\mathbf i_1}{dt}\right|_0 + y_1\left.\frac{d\mathbf j_1}{dt}\right|_0 \quad &\text{(product rule on each term)} \\
> &= \underbrace{\dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1}_{\mathbf v_1^P}\ \underbrace{-\ \Omega x_1\,\mathbf k_1}_{\boldsymbol\omega_{10}\times\mathbf r_1^P} \quad &\text{(derivatives of the unit vectors; $\Omega\,\mathbf j_1\times(x_1\mathbf i_1 + y_1\mathbf j_1) = -\Omega x_1\,\mathbf k_1$)} \\
> \left.\frac{d\mathbf v_1^P}{dt}\right|_0 &= \ddot x_1\,\mathbf i_1 + \ddot y_1\,\mathbf j_1 + \dot x_1\left(-\Omega\,\mathbf k_1\right) = \mathbf a_1^P - \Omega\dot x_1\,\mathbf k_1 \quad &\text{(product rule; the turning of $\mathbf i_1$ inside $\mathbf v_1^P$)} \\
> \left.\frac{d}{dt}\right|_0\left(-\Omega x_1\,\mathbf k_1\right) &= -\Omega\dot x_1\,\mathbf k_1 - \Omega x_1\,\Omega\,\mathbf i_1 \quad &\text{(product rule; $\Omega$ constant; derivative of $\mathbf k_1$)} \\
> 2\,\boldsymbol\omega_{10}\times\mathbf v_1^P &= 2\Omega\,\mathbf j_1\times\left(\dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1\right) = -2\Omega\dot x_1\,\mathbf k_1 \quad &\text{(the two $\mathbf k_1$ terms above)} \\
> \boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) &= \Omega\,\mathbf j_1\times\left(-\Omega x_1\,\mathbf k_1\right) = -\Omega^2x_1\,\mathbf i_1 \quad &\text{(the $\mathbf i_1$ term above)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \mathbf v_1^P - \Omega x_1\,\mathbf k_1, \qquad \mathbf a_0^P = \mathbf a_1^P - 2\Omega\dot x_1\,\mathbf k_1 - \Omega^2x_1\,\mathbf i_1}$$
>
> **Units:** $[\Omega x_1] = [\mathrm{L\,T^{-1}}]$; $[\Omega\dot x_1] = [\Omega^2x_1] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** one half of the Coriolis term comes from the turning of $\mathbf i_1$ inside the relative velocity, the other from the change of the distance to the axis inside the transport velocity; the centripetal term points horizontally towards the axis. With $O$ fixed and $\Omega$ constant the origin and Euler terms of Eq. 3.27 are absent.

### Forces and Equations of Motion

The free-body diagram of $P$ in $S_1$ shows, in the plane of the curve, the weight, the in-plane reaction along $\mathbf n$ and the centrifugal force (horizontal, away from the axis); normal to the plane, the reaction along $\mathbf k_1$ and the Coriolis force. The inertia force of the origin and the Euler force vanish ($O$ fixed, $\Omega$ constant). For the fixed curve only the weight and the reaction act.

![[attachments/EM-SOL/p22-fbd.svg]]

> [!derivation] Fixed curve: equation of motion along the tangent
> **Law:** Newton's second law projected on the tangent of a smooth curve
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 6.16; Notes.pdf, Eq. 6.17
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -mg\,\mathbf j_0 + N_n\,\mathbf n + N_b\,\mathbf k_0 \quad &\text{(Eq. 4.4; smooth reaction of Eq. 6.16)} \\
> m\,\mathbf a_0^P\cdot\mathbf e_t &= -mg\,\mathbf j_0\cdot\mathbf e_t = -\frac{mg\,s}{D} \quad &\text{($\mathbf n\cdot\mathbf e_t$ and $\mathbf k_0\cdot\mathbf e_t$ zero)} \\
> \frac{m}{D}\left[\left(1 + s^2\right)\ddot x + \frac{sc}{a}\dot x^2\right] &= -\frac{mg\,s}{D} \quad &\text{(projection of the kinematics box)} \\
> \left(1 + s^2\right)\ddot x + \frac{sc}{a}\dot x^2 + g\,s &= 0 \quad &\text{(multiplied by $D/m$; terms collected on one side)}
> \end{aligned}$$
>
> $$\boxed{\left(1 + \sin^2\frac{x}{a}\right)\ddot x + \frac{1}{a}\sin\frac{x}{a}\cos\frac{x}{a}\,\dot x^2 + g\sin\frac{x}{a} = 0}$$
>
> **Units:** every term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** one equation for the one unknown function $x(t)$; the other two projections would give the reaction, which parts (a) to (c) do not ask for.

#### (d) Inertia forces in the moving frame

> [!derivation] Inertia forces on the particle in the turning frame
> **Law:** inertia forces of a non-inertial frame, each vector product expanded
> **Source:** Notes.pdf, Eq. 4.62; [Lecture 5, Slide 28]; Problems.pdf, p. 10
>
> $$\begin{aligned}
> \mathbf F_A &= -m\,\mathbf a_0^O = \mathbf 0, \quad \mathbf F_E = -m\,\boldsymbol\alpha_{10}\times\mathbf r_1^P = \mathbf 0 \quad &\text{($O$ fixed; $\boldsymbol\alpha_{10}$ zero)} \\
> \mathbf F_C &= -m\,\boldsymbol\omega_{10}\times\left(\boldsymbol\omega_{10}\times\mathbf r_1^P\right) = -m\left(-\Omega^2x_1\,\mathbf i_1\right) = m\Omega^2x_1\,\mathbf i_1 \quad &\text{(centripetal term of the composition box times $-m$)} \\
> \mathbf F_{COR} &= -2m\,\boldsymbol\omega_{10}\times\mathbf v_1^P = -m\left(-2\Omega\dot x_1\,\mathbf k_1\right) = 2m\Omega\dot x_1\,\mathbf k_1 \quad &\text{(Coriolis term of the composition box times $-m$)} \\
> \mathbf F_C\cdot\mathbf e_t &= \frac{m\Omega^2x_1}{D}, \quad \mathbf F_C\cdot\mathbf n = -\frac{m\Omega^2x_1 s}{D}, \quad \mathbf F_{COR}\cdot\mathbf e_t = \mathbf F_{COR}\cdot\mathbf n = 0 \quad &\text{(projections of the tangent box)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_i = \mathbf F_C + \mathbf F_{COR} = m\Omega^2x_1\,\mathbf i_1 + 2m\Omega\dot x_1\,\mathbf k_1}$$
>
> **Units:** $[m\Omega^2x_1] = [m\Omega\dot x_1] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the centrifugal force is horizontal and points away from the axis on both sides (it changes sign with $x_1$); the Coriolis force is normal to the plane of the curve, along plus $\mathbf k_1$ while $P$ moves towards growing $x_1$.

> [!derivation] Newton's second law in the turning frame, projected on the curve basis
> **Law:** Newton's second law in a non-inertial frame with the inertia forces; reaction of a smooth curve
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.16; Notes.pdf, Eq. 6.19; [Lecture 5, Slide 28]
>
> $$\begin{aligned}
> m\,\mathbf a_1^P &= -mg\,\mathbf j_1 + N_n\,\mathbf n + N_b\,\mathbf k_1 + \mathbf F_C + \mathbf F_{COR} \quad &\text{(Eq. 4.63)} \\
> \mathbf e_t:\ \frac{m}{D}\left[\left(1 + s^2\right)\ddot x_1 + \frac{sc}{a}\dot x_1^2\right] &= -\frac{mg\,s}{D} + \frac{m\Omega^2x_1}{D} \quad &\text{(no reaction and no Coriolis force along the tangent)} \\
> \mathbf n:\ \frac{mc\,\dot x_1^2}{aD} &= -\frac{mg}{D} + N_n - \frac{m\Omega^2x_1 s}{D} \quad &\text{(in the plane, across the curve)} \\
> \mathbf k_1:\ 0 &= N_b + 2m\Omega\dot x_1 \quad &\text{(no relative motion normal to the plane)}
> \end{aligned}$$
>
> $$\boxed{\left(1 + s^2\right)\ddot x_1 + \frac{sc}{a}\dot x_1^2 + g\,s - \Omega^2x_1 = 0, \qquad N_n = \frac{m}{D}\left(g + \Omega^2x_1 s + \frac{c}{a}\dot x_1^2\right), \qquad N_b = -2m\Omega\dot x_1}$$
>
> **Units:** $[g] = [\Omega^2x_1] = [\dot x_1^2/a] = [\mathrm{L\,T^{-2}}]$; $[N_b] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** three scalar equations for the three unknowns $x_1$, $N_n$ and $N_b$. The reaction normal to the plane balances the Coriolis force alone.

### Answers and Checks

#### (a) Reduction to integrals, fixed curve

> [!derivation] Energy integral of the fixed curve
> **Law:** the equation of motion multiplied by the rate is an exact derivative (chain rule); Barrow's rule between 0 and $t$
> **Source:** Notes.pdf, Eq. 4.22; Notes.pdf, Eq. 4.31; Notes.pdf, Sec. 6.5
>
> $$\begin{aligned}
> m\left(1 + s^2\right)\dot x\ddot x + \frac{m}{a}sc\,\dot x^3 + mg\,s\,\dot x &= 0 \quad &\text{(equation of motion times $m\dot x$)} \\
> \frac{d}{dt}\left[\tfrac12 m\left(1 + s^2\right)\dot x^2\right] &= m\left(1 + s^2\right)\dot x\ddot x + \tfrac12 m\cdot 2s\,\frac{c}{a}\dot x\cdot\dot x^2 \quad &\text{(product rule; chain rule: $\tfrac{d}{dt}s^2 = 2s\,\tfrac{c}{a}\,\dot x$)} \\
> \frac{d}{dt}\left[mga\left(1 - c\right)\right] &= mga\,\frac{s}{a}\,\dot x = mg\,s\,\dot x \quad &\text{(chain rule: $\tfrac{d}{dt}c = -\tfrac{s}{a}\,\dot x$)} \\
> \frac{d}{dt}\left[\tfrac12 m\left(1 + s^2\right)\dot x^2 + mga\left(1 - c\right)\right] &= 0 \quad &\text{(the first row is this sum)} \\
> \left[\tfrac12 m\left(1 + s^2\right)\dot x^2 + mga\left(1 - c\right)\right]_0^t &= 0 \quad &\text{(Barrow's rule between 0 and $t$)} \\
> \tfrac12 m\left(1 + 0\right)v_0^2 + mga\left(1 - 1\right) &= \tfrac12 mv_0^2 \quad &\text{(value at $t = 0$: $x = 0$, $\dot x(0) = v_0$, from $\mathbf v_0^P(0) = \dot x(0)\,\mathbf i_0 = v_0\,\mathbf i_0$)} \\
> \left(1 + s^2\right)\dot x^2 &= v_0^2 - 2ga\left(1 - c\right) \quad &\text{(multiplied by $2/m$)}
> \end{aligned}$$
>
> $$\boxed{\tfrac12 m\left(1 + \sin^2\frac{x}{a}\right)\dot x^2 + mga\left(1 - \cos\frac{x}{a}\right) = \tfrac12 mv_0^2}$$
>
> **Units:** $[mv_0^2] = [mga] = [\mathrm{M\,L^2\,T^{-2}}]$, energies
> **Meaning:** the kinetic energy plus the potential energy of the weight is constant: the smooth reaction is normal to the velocity of a particle on a fixed curve and does no work.

> [!derivation] Quadrature of the fixed curve
> **Law:** separation of variables; the sign of the rate fixed by the initial condition
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.44; Problems.pdf, p. 10
>
> The rate starts positive ($\dot x(0) = v_0$) and keeps its sign until it first vanishes, at a turning point where the right-hand side is zero.
>
> $$\begin{aligned}
> \dot x &= +\sqrt{\frac{v_0^2 - 2ga\left(1 - \cos\left(x/a\right)\right)}{1 + \sin^2\left(x/a\right)}} \quad &\text{(energy integral solved; positive root)} \\
> dt &= \sqrt{\frac{1 + \sin^2\left(x/a\right)}{v_0^2 - 2ga\left(1 - \cos\left(x/a\right)\right)}}\,dx \quad &\text{(variables separated)} \\
> \int_0^t dt' &= \left[t'\right]_0^t = t \quad &\text{(antiderivative $t'$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{t = \int_0^{x}\sqrt{\frac{1 + \sin^2(\xi/a)}{v_0^2 - 2ga\left(1 - \cos(\xi/a)\right)}}\;d\xi \quad \text{(until the first turning point; then the sign of the root changes)}}$$
>
> **Units:** the integrand is $[\mathrm{L\,T^{-1}}]^{-1}$, times $[d\xi] = [\mathrm{L}]$: a time
> **Meaning:** the motion is reduced to one integral; the region allowed to the particle is where the radicand is not negative.

#### (b) Extreme abscissas of the motion

> [!derivation] Turning points
> **Law:** the rate vanishes where the kinetic energy is zero; allowed region of the energy integral
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28; Problems.pdf, p. 10
>
> $$\begin{aligned}
> \left(1 + s^2\right)\dot x^2 &= ga - 2ga\left(1 - \cos\frac{x}{a}\right) = ga\left(2\cos\frac{x}{a} - 1\right) \quad &\text{(energy integral with $v_0^2 = ga$; terms collected)} \\
> \dot x^2 \ge 0 &\iff \cos\frac{x}{a} \ge \frac12 \iff -\frac{\pi}{3} \le \frac{x}{a} \le \frac{\pi}{3} \quad &\text{(the factor $1 + s^2$ is positive; $x/a$ between $-\pi$ and $\pi$)} \\
> \ddot x\left(\pm\frac{\pi a}{3}\right) &= -\frac{g\sin(\pm\pi/3)}{1 + \sin^2(\pi/3)} = \mp\frac{g\sqrt3/2}{7/4} = \mp\frac{2\sqrt3}{7}\,g \quad &\text{(equation of motion with $\dot x = 0$; $\sin^2(\pi/3) = 3/4$)}
> \end{aligned}$$
>
> $$\boxed{x_{\min} = -\frac{\pi a}{3}, \qquad x_{\max} = \frac{\pi a}{3}}$$
>
> **Units:** $[x] = [a] = [\mathrm{L}]$
> **Meaning:** at each end of the allowed interval the acceleration points back towards $O$, so the particle turns there: it oscillates between the two points at a height of half of $a$, symmetric about $O$, and never stays at an end.

#### (c) Minimum initial speed to reach the crest

> [!derivation] Speed needed to reach x equal to pi a
> **Law:** allowed region of the energy integral; behaviour of the quadrature near a maximum of the potential
> **Source:** Notes.pdf, Eq. 4.28; Notes.pdf, Eq. 4.44; Problems.pdf, p. 10
>
> To reach the crest the radicand must not be negative on the whole way from 0 to $\pi a$; it decreases with $x$ there, because $1 - \cos(x/a)$ grows, so the condition is its value at the crest. At the limiting speed write $\delta$ for the distance $\pi a - x$ still to go; the half-angle identity is $1 + \cos\beta = 2\cos^2(\beta/2)$.
>
> $$\begin{aligned}
> v_0^2 - 2ga\left(1 - \cos\pi\right) &= v_0^2 - 4ga \ge 0 \quad &\text{(radicand at $x = \pi a$; $\cos\pi = -1$)} \\
> v_0 &\ge 2\sqrt{ga} \quad &\text{(positive root, $v_0 \gt 0$)} \\
> v_0^2 - 2ga\left(1 - \cos\frac{x}{a}\right) &= 2ga\left(1 + \cos\frac{x}{a}\right) = 4ga\cos^2\frac{x}{2a} \quad &\text{(case $v_0^2 = 4ga$; half-angle identity)} \\
> \cos\frac{x}{2a} &= \cos\left(\frac{\pi}{2} - \frac{\delta}{2a}\right) = \sin\frac{\delta}{2a} \simeq \frac{\delta}{2a} \quad &\text{(difference formula; small $\delta$)} \\
> \sqrt{\frac{1 + \sin^2(x/a)}{4ga\cos^2(x/2a)}} &\simeq \sqrt{\frac{1}{4ga}}\cdot\frac{2a}{\delta} = \sqrt{\frac{a}{g}}\,\frac{1}{\delta} \quad &\text{(integrand of the quadrature near the crest; $\sin(x/a) \simeq 0$)} \\
> \int_{\delta}^{\delta_1}\sqrt{\frac{a}{g}}\,\frac{d\delta'}{\delta'} &= \sqrt{\frac{a}{g}}\left[\ln \delta'\right]_{\delta}^{\delta_1} = \sqrt{\frac{a}{g}}\,\ln\frac{\delta_1}{\delta} \to \infty \ \ (\delta \to 0) \quad &\text{(time from a point at $\delta_1$ to a point at $\delta$: antiderivative $\ln \delta'$, Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{v_{0,\min} = 2\sqrt{ga}: \ \text{for } v_0 \gt 2\sqrt{ga} \text{ the crest is reached in a finite time; at } v_0 = 2\sqrt{ga} \text{ only as } t \to \infty}$$
>
> **Units:** $[\sqrt{ga}] = [\mathrm{L\,T^{-1}}]$; $[\sqrt{a/g}] = [\mathrm{T}]$
> **Meaning:** the initial kinetic energy must pay for the rise to the crest, twice $a$ above $O$. At exactly the limiting speed the force on the particle vanishes at the crest as well as its speed, and the time to get there diverges logarithmically: $2\sqrt{ga}$ is the lower bound of the speeds that reach it.

#### (e) Quadratures and reaction force, turning curve

> [!derivation] Initial relative velocity
> **Law:** composition of velocities at the initial instant
> **Source:** Notes.pdf, Eq. 3.20; Problems.pdf, p. 10
>
> $$\begin{aligned}
> \mathbf v_0^P(0) &= \mathbf v_1^P(0) - \Omega x_1(0)\,\mathbf k_1 = \dot x_1(0)\,\mathbf i_1 + \sin 0\cdot\dot x_1(0)\,\mathbf j_1 - 0 \quad &\text{(velocity box; $x_1(0) = 0$)} \\
> &= \dot x_1(0)\,\mathbf i_0 \quad &\text{($\mathbf i_1 = \mathbf i_0$ at $t = 0$)} \\
> \dot x_1(0)\,\mathbf i_0 &= v_0\,\mathbf i_0 \quad &\text{(initial condition of the statement)}
> \end{aligned}$$
>
> $$\boxed{x_1(0) = 0, \qquad \dot x_1(0) = v_0}$$
>
> **Units:** $[v_0] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** at the axis the transport velocity is zero, so the relative and the absolute initial velocities coincide.

> [!derivation] Energy integral in the turning frame and quadrature
> **Law:** the tangent equation multiplied by the rate is an exact derivative (chain rule); Barrow's rule; separation of variables
> **Source:** Notes.pdf, Eq. 4.22; Notes.pdf, Eq. 4.31; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]; [Lecture 5, Slide 31]
>
> The energy in $S_1$ is conserved for two reasons. First, the forces that do no work in $S_1$: the reaction, because the curve is smooth and at rest in $S_1$, so the reaction is normal to the relative velocity; the Coriolis force, always normal to the relative velocity; and the force of the origin and the Euler force, which vanish. Second, the forces that do work have potentials that depend on the position only: the weight, and the centrifugal force, whose potential is minus one half of $m\Omega^2x_1^2$ only because $\Omega$ is constant.
>
> $$\begin{aligned}
> m\left(1 + s^2\right)\dot x_1\ddot x_1 + \frac{m}{a}sc\,\dot x_1^3 + mg\,s\,\dot x_1 - m\Omega^2x_1\dot x_1 &= 0 \quad &\text{(tangent equation times $m\dot x_1$)} \\
> \frac{d}{dt}\left(-\tfrac12 m\Omega^2x_1^2\right) &= -m\Omega^2x_1\dot x_1 \quad &\text{(chain rule; $\Omega$ constant)} \\
> \frac{d}{dt}\left[\tfrac12 m\left(1 + s^2\right)\dot x_1^2 + mga\left(1 - c\right) - \tfrac12 m\Omega^2x_1^2\right] &= 0 \quad &\text{(the first two terms as for the fixed curve)} \\
> \left[\tfrac12 m\left(1 + s^2\right)\dot x_1^2 + mga\left(1 - c\right) - \tfrac12 m\Omega^2x_1^2\right]_0^t &= 0 \quad &\text{(Barrow's rule between 0 and $t$)} \\
> \tfrac12 m\left(1 + s^2\right)\dot x_1^2 + mga\left(1 - c\right) - \tfrac12 m\Omega^2x_1^2 &= \tfrac12 mv_0^2 \quad &\text{(value at $t = 0$: $x_1 = 0$, $\dot x_1 = v_0$)} \\
> \dot x_1^2 &= \frac{v_0^2 - 2ga\left(1 - c\right) + \Omega^2x_1^2}{1 + s^2} \quad &\text{(multiplied by $2/m$, divided by $1 + s^2$)} \\
> dt &= \sqrt{\frac{1 + s^2}{v_0^2 - 2ga\left(1 - c\right) + \Omega^2x_1^2}}\,dx_1 \quad &\text{(positive root, $\dot x_1(0) = v_0 \gt 0$; variables separated)}
> \end{aligned}$$
>
> $$\boxed{t = \int_0^{x_1}\sqrt{\frac{1 + \sin^2(\xi/a)}{v_0^2 - 2ga\left(1 - \cos(\xi/a)\right) + \Omega^2\xi^2}}\;d\xi \quad \text{(until the first turning point)}}$$
>
> **Units:** $[\Omega^2\xi^2] = [v_0^2] = [ga] = [\mathrm{L^2\,T^{-2}}]$; the integral is a time
> **Meaning:** compared with the fixed curve the radicand gains the centrifugal term, which grows with the distance to the axis and helps the particle climb.

> [!derivation] Reaction force on the turning curve
> **Law:** normal equations of the turning frame with the squared rate eliminated through the energy integral
> **Source:** Notes.pdf, Eq. 4.63; Notes.pdf, Eq. 6.16; Notes.pdf, Eq. 6.19
>
> $$\begin{aligned}
> N_n &= \frac{m}{D}\left(g + \Omega^2x_1 s + \frac{c}{a}\dot x_1^2\right) \quad &\text{(equation along $\mathbf n$)} \\
> &= \frac{m}{D}\left[g + \Omega^2x_1 s + \frac{c\left(v_0^2 - 2ga(1 - c) + \Omega^2x_1^2\right)}{a\left(1 + s^2\right)}\right] \quad &\text{(squared rate of the energy integral)} \\
> N_b &= -2m\Omega\dot x_1 = \mp 2m\Omega\sqrt{\frac{v_0^2 - 2ga(1 - c) + \Omega^2x_1^2}{1 + s^2}} \quad &\text{(equation along $\mathbf k_1$; upper sign while $x_1$ grows)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N = \frac{m}{D}\left[g + \Omega^2x_1\sin\frac{x_1}{a} + \frac{\dot x_1^2}{a}\cos\frac{x_1}{a}\right]\mathbf n - 2m\Omega\dot x_1\,\mathbf k_1, \quad \dot x_1^2 = \frac{v_0^2 - 2ga\left(1 - \cos\frac{x_1}{a}\right) + \Omega^2x_1^2}{1 + \sin^2\frac{x_1}{a}}}$$
>
> **Units:** $[mg] = [m\Omega^2x_1] = [m\dot x_1^2/a] = [m\Omega\dot x_1] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the in-plane part carries the weight, the centrifugal push across the curve and the centripetal need of the curved path; the part normal to the plane points along minus $\mathbf k_1$ while $x_1$ grows, against the Coriolis force.

#### (f) Equilibrium positions in the turning frame

> [!derivation] Transcendental equation of the relative equilibria
> **Law:** relative rest in the tangent equation; monotony of the function sine over its argument
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Eq. 4.63
>
> Write $u$ for $x_1/a$ and $\lambda$ for the dimensionless number $\Omega^2a/g$. On $0 \lt u \le \pi$ the function $\sin u/u$ decreases from 1 (its limit at 0) to 0; its derivative is $h(u)/u^2$ with $h(u) = u\cos u - \sin u$, and $h$ starts at 0 with the derivative $-u\sin u$, negative there.
>
> $$\begin{aligned}
> \dot x_1 = 0,\ \ddot x_1 = 0:\quad g\sin\frac{x_1}{a} - \Omega^2x_1 &= 0 \quad &\text{(tangent equation at relative rest)} \\
> \sin u &= \lambda u \quad &\text{(divided by $g$; $u$ and $\lambda$ substituted)} \\
> u = 0 &\ \text{always}; \quad \frac{\sin u}{u} = \lambda \ \text{for } u \ne 0 \quad &\text{(the two families)} \\
> \frac{d}{du}\left(\frac{\sin u}{u}\right) &= \frac{u\cos u - \sin u}{u^2}, \quad h(u) = h(0) + \int_0^u\left(-u'\sin u'\right)du' \lt 0 \quad &\text{(quotient rule; $h' = \cos u - u\sin u - \cos u$)}
> \end{aligned}$$
>
> $$\boxed{g\sin\frac{x_1}{a} = \Omega^2x_1: \ \ x_1 = 0 \text{ for every } \Omega; \ \text{a symmetric pair } \pm x_1^* \ \text{with } 0 \lt x_1^* \lt \pi a \text{ exactly when } 0 \lt \Omega^2a \lt g}$$
>
> **Units:** $[g] = [\Omega^2x_1] = [\mathrm{L\,T^{-2}}]$; $\lambda$ dimensionless
> **Meaning:** at an off-axis equilibrium the tangential pull of the weight towards the bottom balances the tangential push of the centrifugal force; with a fast spin no off-axis balance exists inside the range of the curve.

#### (g) Variable spin rate

> [!derivation] Energy in the turning frame when Omega depends on time
> **Law:** inertia forces with a variable angular velocity; power of each force on the relative velocity; product rule
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Eq. 4.62; [Lecture 5, Slide 29]; [Lecture 5, Slide 30]
>
> With $\Omega(t)$ the Euler force appears. It is normal to the plane of the curve, so it does no work in $S_1$ and drops out of the tangent equation, which keeps its form with $\Omega(t)$; it only changes the reaction along $\mathbf k_1$. The centrifugal force, however, no longer derives from a potential that depends on the position only. Write $E_1^P$ for the energy of part (e) with $\Omega(t)$ in its centrifugal term: the bracket of the last row below, the relative kinetic energy plus the potential of the weight minus one half of $m\Omega^2x_1^2$.
>
> $$\begin{aligned}
> \boldsymbol\alpha_{10} &= \dot\Omega\,\mathbf j_1, \quad \mathbf F_E = -m\dot\Omega\,\mathbf j_1\times\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) = m\dot\Omega x_1\,\mathbf k_1 \quad &\text{(Eq. 3.9 and Eq. 4.62; $\mathbf j_1\times\mathbf i_1 = -\mathbf k_1$)} \\
> \mathbf F_E\cdot\mathbf v_1^P &= m\dot\Omega x_1\,\mathbf k_1\cdot\left(\dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1\right) = 0 \quad &\text{(normal to the plane)} \\
> \mathbf k_1:\ 0 &= N_b + 2m\Omega\dot x_1 + m\dot\Omega x_1 \quad &\text{(the reaction balances Coriolis and Euler forces)} \\
> \frac{d}{dt}\left[\tfrac12 m\left(1 + s^2\right)\dot x_1^2 + mga\left(1 - c\right)\right] &= m\Omega^2x_1\dot x_1 \quad &\text{(tangent equation with $\Omega(t)$ times $m\dot x_1$)} \\
> \frac{d}{dt}\left(\tfrac12 m\Omega^2x_1^2\right) &= m\Omega\dot\Omega x_1^2 + m\Omega^2x_1\dot x_1 \quad &\text{(product rule; chain rule on both factors)} \\
> \frac{d}{dt}\left[\tfrac12 m\left(1 + s^2\right)\dot x_1^2 + mga\left(1 - c\right) - \tfrac12 m\Omega^2x_1^2\right] &= -m\Omega\dot\Omega x_1^2 \quad &\text{(difference of the last two rows)}
> \end{aligned}$$
>
> $$\boxed{\frac{dE_1^P}{dt} = -m\Omega\dot\Omega x_1^2 \ne 0: \ \text{with } \Omega(t) \text{ the energy equation is no longer a first integral}}$$
>
> **Units:** $[m\Omega\dot\Omega x_1^2] = [\mathrm{M}][\mathrm{T^{-1}}][\mathrm{T^{-2}}][\mathrm{L^2}] = [\mathrm{M\,L^2\,T^{-3}}]$, a power
> **Meaning:** no, it cannot be used in the same way: the balance of the last row still holds, but its right-hand side depends on the unknown position, so it does not reduce the problem to a quadrature. With constant $\Omega$ the right-hand side vanishes and part (e) is recovered.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Integrals, fixed curve | $\frac12 m(1 + \sin^2\frac{x}{a})\dot x^2 + mga(1 - \cos\frac{x}{a}) = \frac12 mv_0^2$; $t = \int_0^x\sqrt{(1 + \sin^2(\xi/a))/(v_0^2 - 2ga(1 - \cos(\xi/a)))}\,d\xi$ |
| (b) Extreme abscissas, $v_0 = \sqrt{ga}$ | $x_{\min} = -\pi a/3$, $x_{\max} = \pi a/3$ (oscillation between them) |
| (c) Minimum speed to reach $x = \pi a$ | $v_0 = 2\sqrt{ga}$ (lower bound: reached in a finite time for any larger speed, asymptotically at that speed) |
| (d) Moving frame and inertia force | (answered in Forces and Equations of Motion, before (a)–(c)) $S_1$: $\mathbf i_1$ in the plane of the curve, $\mathbf j_1 = \mathbf j_0$ the axis, $\mathbf k_1$ normal to the plane; $\mathbf F_i = m\Omega^2x_1\,\mathbf i_1 + 2m\Omega\dot x_1\,\mathbf k_1$ |
| (e) Quadrature, turning curve | $t = \int_0^{x_1}\sqrt{(1 + \sin^2(\xi/a))/(v_0^2 - 2ga(1 - \cos(\xi/a)) + \Omega^2\xi^2)}\,d\xi$ |
| (e) Reaction | $\mathbf N = \frac{m}{D}\left(g + \Omega^2x_1\sin\frac{x_1}{a} + \frac{\dot x_1^2}{a}\cos\frac{x_1}{a}\right)\mathbf n - 2m\Omega\dot x_1\,\mathbf k_1$, with $\mathbf n = (-\sin\frac{x_1}{a}\,\mathbf i_1 + \mathbf j_1)/D$ and $\dot x_1^2$ from the energy integral |
| (f) Equilibria | $g\sin(x_1/a) = \Omega^2x_1$: $x_1 = 0$ always, and a pair $\pm x_1^*$ only if $\Omega^2a \lt g$ |
| (g) Variable $\Omega$ | no: $dE_1^P/dt = -m\Omega\dot\Omega x_1^2 \ne 0$; the Euler force $m\dot\Omega x_1\,\mathbf k_1$ does no work, but the centrifugal force has no time-independent potential |

**Check against the official key:** Problems.pdf, p. 73 lists item 22 with no answer, so there is no key to compare with. Independent checks: the reaction normal to the plane follows again from the angular momentum about the vertical axis in $S_0$ (box below), and the limiting cases close the results.

> [!derivation] Independent check: angular momentum about the vertical axis
> **Law:** angular momentum about the fixed point $O$ and its rate, equal to the moment of the forces
> **Source:** Notes.pdf, Eq. 4.48; Notes.pdf, Eq. 4.53
>
> In $\mathcal B_1$ the position has the components $(x_1, y_1, 0)$ and the absolute velocity $(\dot x_1, \dot y_1, -\Omega x_1)$ (velocity box). The component along $\mathbf j_1$ of a vector product is the first component of the second factor times the third of the first, minus the third of the second times the first of the first.
>
> $$\begin{aligned}
> \mathbf H_{O,0}\cdot\mathbf j_1 &= m\left(\mathbf r_0^P\times\mathbf v_0^P\right)\cdot\mathbf j_1 = m\left(0\cdot\dot x_1 - x_1\left(-\Omega x_1\right)\right) = m\Omega x_1^2 \quad &\text{(Eq. 4.48)} \\
> \mathbf M_O\cdot\mathbf j_1 &= \left(\mathbf r_0^P\times N_b\,\mathbf k_1\right)\cdot\mathbf j_1 = 0\cdot 0 - x_1N_b = -x_1N_b \quad &\text{(weight along $\mathbf j_1$ and $N_n\,\mathbf n$ in the plane: no axial moment)} \\
> \frac{d}{dt}\left(m\Omega x_1^2\right) &= 2m\Omega x_1\dot x_1 \quad &\text{(chain rule; $\mathbf j_1$ fixed)} \\
> -x_1N_b &= 2m\Omega x_1\dot x_1 \quad &\text{(Eq. 4.53, axial component)}
> \end{aligned}$$
>
> $$\boxed{N_b = -2m\Omega\dot x_1 \quad (x_1 \ne 0)}$$
>
> **Units:** $[H] = [\mathrm{M\,L^2\,T^{-1}}]$; $[x_1N_b] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** to keep turning at the rate $\Omega$ while its distance to the axis changes, the particle needs an axial moment that only the normal reaction can give: the same result as the Coriolis balance in $S_1$.

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 4.31; Notes.pdf, Eq. 4.63
>
> $$\begin{aligned}
> \Omega \to 0:\quad t &\to \int_0^{x}\sqrt{\frac{1 + \sin^2(\xi/a)}{v_0^2 - 2ga\left(1 - \cos(\xi/a)\right)}}\,d\xi, \quad N_b \to 0 \quad &\text{(the quadrature of part (a))} \\
> \Omega \to 0:\quad g\sin\frac{x_1}{a} &= 0 \Rightarrow x_1 = 0 \ \text{inside the open range} \quad &\text{(only the bottom; the crests are ends of the curve)} \\
> |x_1| \ll a:\quad \left(1 + s^2\right)\ddot x_1 + \frac{sc}{a}\dot x_1^2 + g\,s - \Omega^2x_1 &\simeq \ddot x_1 + \left(\frac{g}{a} - \Omega^2\right)x_1 \quad &\text{(first order in $x_1$ and its rates; $s \simeq x_1/a$)}
> \end{aligned}$$
>
> $$\boxed{\Omega \to 0: \text{ part (a) recovered}; \qquad |x_1| \ll a: \ \ddot x_1 + \left(\frac{g}{a} - \Omega^2\right)x_1 = 0}$$
>
> **Units:** $[g/a] = [\Omega^2] = [\mathrm{T^{-2}}]$
> **Meaning:** near the bottom the particle oscillates when the spin rate is below the square root of g over a, and drifts away from the bottom when it is above, the same threshold at which the off-axis equilibria of part (f) disappear.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "Particle on the curve y = a(1 − cos(x/a)) turning about OY (Problem 22)", "intro": "The statement gives no numbers: sample values a = 1 m, m = 1 kg, g = 9.81 m/s², v0 = √(ga) (the speed of part (b)) and Ω = 2 rad/s (Ω²a below g, so the pair of off-axis equilibria of part (f) exists, at x1 = ±2.108 m). The vertical k0 of the view is the axis OY of the statement. No archetype draws this curve: the wire drawn is its osculating parabola at the bottom, x1²/(2a), which matches it near O and lies above it farther out; the readouts use the true curve. The slider is the abscissa x1 along OX1 and the frame slider the angle Ωt; the default is the start, x1 = 0 with the relative velocity v0 along i1 (green arrow). Each readout is evaluated at the drawn x1 with ẋ1 from the quadrature of part (e), taken positive.", "params": {"wire": "parabola", "k": 0.5, "Omega": 2.0, "qdot": 3.132091953, "qmin": -2.2, "qmax": 2.2, "extent": 2.2, "g": 9.81, "a": 1.0, "m": 1, "v0": 3.132091953}, "defaults": {"psi": 0, "q": 0}, "sliders": {"psi": {"label": "Angle of the curve Ωt"}, "q": {"label": "Abscissa x1 along OX1 (m)", "min": -2.2, "max": 2.2, "step": 0.01}}, "readouts": [{"label": "Height of the true curve, a(1 − cos(x1/a))", "expr": "a*(1 - cos(q/a))", "unit": "m", "digits": 4}, {"label": "Height of the drawn parabola, x1²/(2a)", "expr": "z1", "unit": "m", "digits": 4}, {"label": "(e) ẋ1² = [v0² − 2ga(1 − cos(x1/a)) + Ω²x1²]/(1 + sin²(x1/a))", "expr": "((v0^2 - 2*g*a*(1 - cos(q/a)) + Omega^2*q^2)/(1 + sin(q/a)^2))", "unit": "m²/s²", "digits": 4}, {"label": "(e) N_n = (m/D)[g + Ω²x1 sin(x1/a) + (ẋ1²/a) cos(x1/a)], D = √(1 + sin²(x1/a))", "expr": "(m/sqrt(1 + sin(q/a)^2))*(g + Omega^2*q*sin(q/a) + ((v0^2 - 2*g*a*(1 - cos(q/a)) + Omega^2*q^2)/(1 + sin(q/a)^2))*cos(q/a)/a)", "unit": "N", "digits": 4}, {"label": "(e) N_b = −2mΩẋ1 along k1 (ẋ1 positive)", "expr": "-2*m*Omega*sqrt(((v0^2 - 2*g*a*(1 - cos(q/a)) + Omega^2*q^2)/(1 + sin(q/a)^2)))", "unit": "N", "digits": 4}, {"label": "(f) Equilibrium test g sin(x1/a) − Ω²x1 (zero at an equilibrium)", "expr": "g*sin(q/a) - Omega^2*q", "unit": "m/s²", "digits": 4}, {"label": "(b) Fixed curve, v0 = √(ga): x_max = πa/3", "expr": "pi*a/3", "unit": "m", "digits": 4}, {"label": "(c) Least v0 to reach the crest, 2√(ga)", "expr": "2*sqrt(g*a)", "unit": "m/s", "digits": 4}, {"label": "Small oscillations of the turning curve, g/a − Ω²", "expr": "g/a - Omega^2", "unit": "1/s²", "digits": 4}]}

---

