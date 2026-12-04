---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-08
title: "Problem 08: Kinematics, Two Trains on Tracks"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 08: Kinematics, Two Trains on Tracks"
heading_solution: "Problem 08: Kinematics, Two Trains on Tracks"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 08: Kinematics, Two Trains on Tracks

## Statement

Two trains, $A$ and $B$, are moving along parallel tracks. The separation between the tracks is $a$. The absolute velocity of each train is $v_A$ and $v_B$, respectively. What is the relative velocity of each train with respect to the other?

Solve the same problem considering that the train $B$ is now moving along a circular track of radius $R$. The minimum distance between the circular track and the straight track of $A$ is $a$.

---


## Solution

### Reference Frames, Bases and Coordinates

Two trains $A$ and $B$ run on parallel tracks separated by the distance $a$, with absolute velocities $v_A$ and $v_B$; the statement asks for the velocity of each train relative to the other, first for the two straight tracks and then when train $B$ runs on a circular track of radius $R$ whose minimum distance to the straight track of $A$ is $a$ (Problems.pdf, p. 8). The problem is kinematic only: both motions are given. The observer of each train is read as a reference frame attached to it; on the circular track that frame turns with train $B$ (a reading: an observer on $B$ that only translates is also considered in the answers), and the velocity seen by a moving observer follows from the derivative of a vector in a moving frame, Notes.pdf, Sec. 3.1 and Sec. 3.2.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, the ground; $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k\}$: $\mathbf i_0$ along the track of $A$, $\mathbf j_0$ towards the track of $B$ in the plane of the tracks, $\mathbf k$ the cross product of $\mathbf i_0$ and $\mathbf j_0$, normal to that plane (Notes.pdf, Eq. 2.1) |
| Origin $O$ | the position of train $A$ at the initial instant |
| Frame of train $A$ | $S_A = \{A;\ \mathcal B_0\}$: origin on the train, axes parallel to the ground axes, since a train on a straight track does not turn |
| Frame of train $B$, case 1 | $S_B = \{B;\ \mathcal B_0\}$, for the same reason |
| Frame of train $B$, case 2 | $S_B = \{B;\ \mathcal B_B\}$, $\mathcal B_B = \{\mathbf i_B, \mathbf j_B, \mathbf k\}$: $\mathbf i_B$ along the track in the sense of motion, $\mathbf j_B$ from the train towards the centre $C$ of the track; it turns with the train |
| Notation | $\mathbf v_A^B$: velocity of train $B$ relative to $S_A$; $\mathbf v_B^A$: velocity of train $A$ relative to $S_B$ (subscript the frame, superscript the point, as in Notes.pdf, Eq. 3.19) |
| Coordinates | case 1: abscissas of the trains along $\mathbf i_0$; case 2: abscissa of $A$ and the angle $\theta_B$ of the segment from $C$ to $B$, measured at $C$ from the downward vertical (minus $\mathbf j_0$), positive about $\mathbf k$ |
| Degrees of freedom | 1 per train (each is constrained to its track), both prescribed: no unknown coordinate |
| Data | $a$ [m], $R$ [m], $v_A$, $v_B$ [m s$^{-1}$]; angular rate of train $B$ on the circle $\omega_B = v_B/R$ [rad s$^{-1}$] |
| Hypotheses | the tracks lie in one plane; the speeds are constant; $v_A$ and $v_B$ are signed components (positive along $\mathbf i_0$ where the trains are side by side; a train running the other way has a negative value); at the initial instant $A$ is at $O$ and $B$ at the point of its track closest to the track of $A$; the case 2 answers hold for this initial configuration: with $A$ starting at the abscissa $x_{A0}$ the observer on $B$ reads $[v_A - v_B(R + a)/R]\,\mathbf i_0 - (v_B/R)(x_{A0} + v_A t)\,\mathbf j_0$, and another initial angle of $B$ shifts every sine and cosine of $\theta_B$ |
| Unknowns | the relative velocities $\mathbf v_A^B$ and $\mathbf v_B^A$ in each case |

### Change of Basis and Position Vector

#### Case 1: parallel straight tracks

![[attachments/EM-SOL/p08-parallel.svg]]

> [!derivation] Positions of the trains on parallel tracks
> **Law:** position vectors of points moving with constant velocity along straight lines
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5; Problems.pdf, p. 8
>
> $x_{B0}$ is the abscissa of $B$ at the initial instant (any value; it does not enter the velocities).
>
> $$\begin{aligned}
> \mathbf r_0^A &= v_A t\,\mathbf i_0 \quad &\text{($A$ starts at $O$ and runs along $\mathbf i_0$)} \\
> \mathbf r_0^B &= \left(x_{B0} + v_B t\right)\mathbf i_0 + a\,\mathbf j_0 \quad &\text{(track of $B$ at the distance $a$)} \\
> \mathbf r_A^B &= \mathbf r_0^B - \mathbf r_0^A = \left(x_{B0} + \left(v_B - v_A\right)t\right)\mathbf i_0 + a\,\mathbf j_0 \quad &\text{(Eq. 3.16 with the origin $A$ of $S_A$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^A = v_A t\,\mathbf i_0, \qquad \mathbf r_0^B = \left(x_{B0} + v_B t\right)\mathbf i_0 + a\,\mathbf j_0, \qquad \mathbf r_A^B = \left(x_{B0} + \left(v_B - v_A\right)t\right)\mathbf i_0 + a\,\mathbf j_0}$$
>
> **Units:** $[v_A t] = [\mathrm{L\,T^{-1}}][\mathrm{T}] = [\mathrm{L}]$; $[a] = [\mathrm{L}]$
> **Meaning:** seen from $A$, train $B$ stays at the distance $a$ across and slides along the tracks.

#### Case 2: train B on a circular track

![[attachments/EM-SOL/p08-tracks.svg]]

> [!derivation] Position of train B on the circular track
> **Law:** position vector as a sum of segments; right triangle at the centre of the track
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 3.16; Problems.pdf, p. 8
>
> The closest point of the circle to the straight track lies on the perpendicular from the centre $C$, so $C$ is at the height $R + a$ above $O$ (its lowest point is then at the height $a$). From $O$ to $B$ we pass through $C$, because the distance from $C$ is the one that stays constant. Let $F$ be the point of the vertical through $C$ at the height of $B$: in the right triangle $CFB$ the hypotenuse is $R$; the leg opposite to $\theta_B$ is $R\sin\theta_B$, horizontal, along $\mathbf i_0$; the leg adjacent to $\theta_B$ is $R\cos\theta_B$, vertical, pointing down, along minus $\mathbf j_0$. The angle $\theta_B$ is measured from the downward vertical, not from $\mathbf i_0$: the standard polar angle about $C$ is $\varphi = \theta_B - \pi/2$, and the last two rows show that the standard form gives the same vector.
>
> $$\begin{aligned}
> \theta_B &= \omega_B t = \frac{v_B}{R}\,t \quad &\text{(arc $R\theta_B$ travelled at the speed $v_B$, from the closest point)} \\
> \overrightarrow{OC} &= \left(R + a\right)\mathbf j_0 \quad &\text{(centre above the closest point)} \\
> \overrightarrow{CB} &= R\sin\theta_B\,\mathbf i_0 - R\cos\theta_B\,\mathbf j_0 \quad &\text{(opposite leg along $\mathbf i_0$; adjacent leg along $-\mathbf j_0$)} \\
> \mathbf r_0^B &= \overrightarrow{OC} + \overrightarrow{CB} = R\sin\theta_B\,\mathbf i_0 + \left(R + a - R\cos\theta_B\right)\mathbf j_0 \quad &\text{(sum)} \\
> \cos\left(\theta_B - \tfrac{\pi}{2}\right) &= \cos\theta_B\cos\tfrac{\pi}{2} + \sin\theta_B\sin\tfrac{\pi}{2} = \sin\theta_B \quad &\text{(cosine of a difference)} \\
> \sin\left(\theta_B - \tfrac{\pi}{2}\right) &= \sin\theta_B\cos\tfrac{\pi}{2} - \cos\theta_B\sin\tfrac{\pi}{2} = -\cos\theta_B \quad &\text{(sine of a difference: $R\cos\varphi\,\mathbf i_0 + R\sin\varphi\,\mathbf j_0$ is $\overrightarrow{CB}$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^A = v_A t\,\mathbf i_0, \qquad \mathbf r_0^B = R\sin\theta_B\,\mathbf i_0 + \left(R + a - R\cos\theta_B\right)\mathbf j_0, \qquad \theta_B = \frac{v_B t}{R}}$$
>
> **Units:** $[R] = [a] = [\mathrm{L}]$; $[v_B t/R] = [1]$
> **Meaning:** at the initial instant train $B$ is at the height $a$ just above train $A$; with a positive $v_B$ it moves counterclockwise, along plus $\mathbf i_0$ at that point, like $A$.

![[attachments/EM-SOL/p08-train-basis.svg]]

> [!derivation] Basis of train B: rotation by theta_B about k
> **Law:** unit tangent of the track; elementary rotation about the third axis and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.9
>
> View along $\mathbf k$, which points out of the paper (⊙) because it is the cross product of $\mathbf i_0$ (to the right) and $\mathbf j_0$ (up). The tangent is the derivative of $\overrightarrow{CB}$ with respect to the angle, divided by its length $R$. $\mathbf i_B$ is then $\mathbf i_0$ turned by $\theta_B$: hypotenuse 1, adjacent leg $\cos\theta_B$ along $\mathbf i_0$, opposite leg $\sin\theta_B$ along $\mathbf j_0$. $\mathbf j_B$ is $\mathbf j_0$ turned by the same angle: adjacent leg $\cos\theta_B$ along $\mathbf j_0$, opposite leg $\sin\theta_B$ along minus $\mathbf i_0$ (the upward vector turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \frac{d\overrightarrow{CB}}{d\theta_B} &= R\cos\theta_B\,\mathbf i_0 + R\sin\theta_B\,\mathbf j_0 \quad &\text{($\tfrac{d}{d\theta}\sin\theta = \cos\theta$, $\tfrac{d}{d\theta}(-\cos\theta) = \sin\theta$)} \\
> \mathbf i_B &= \frac{1}{R}\,\frac{d\overrightarrow{CB}}{d\theta_B} = \cos\theta_B\,\mathbf i_0 + \sin\theta_B\,\mathbf j_0 \quad &\text{(length $R\sqrt{\cos^2\theta_B + \sin^2\theta_B} = R$)} \\
> \mathbf j_B &= \mathbf k\times\mathbf i_B = -\sin\theta_B\,\mathbf i_0 + \cos\theta_B\,\mathbf j_0 = -\frac{\overrightarrow{CB}}{R} \quad &\text{($\mathbf k\times\mathbf i_0 = \mathbf j_0$, $\mathbf k\times\mathbf j_0 = -\mathbf i_0$): it points to $C$} \\
> \det[{}_0R_B] &= 1\cdot\left(\cos^2\theta_B + \sin^2\theta_B\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_B][{}_0R_B]^T\right)_{11} &= \cos^2\theta_B + \sin^2\theta_B = 1, \quad \left([{}_0R_B][{}_0R_B]^T\right)_{12} = \cos\theta_B\sin\theta_B - \sin\theta_B\cos\theta_B = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_B] = \begin{pmatrix} \cos\theta_B & -\sin\theta_B & 0 \cr \sin\theta_B & \cos\theta_B & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_B] = 1, \quad [{}_0R_B][{}_0R_B]^T = I}$$
>
> **Units:** dimensionless: $[1]$
> **Meaning:** the frame of train $B$ turns by the same angle $\theta_B$ as the radius $CB$: the train always points along the track and its second axis always points to the centre.

![[attachments/EM-SOL/p08-observer-b.svg]]

> [!derivation] Position of train A seen from train B
> **Law:** relative position vector and its components in the basis of the moving frame (projections)
> **Source:** Notes.pdf, Eq. 3.1; Notes.pdf, Eq. 3.16
>
> $$\begin{aligned}
> \mathbf r_B^A &= \mathbf r_0^A - \mathbf r_0^B = \left(v_A t - R\sin\theta_B\right)\mathbf i_0 + \left(R\cos\theta_B - R - a\right)\mathbf j_0 \quad &\text{(Eq. 3.16 with the origin $B$ of $S_B$)} \\
> x &= \mathbf r_B^A\cdot\mathbf i_B = \left(v_A t - R\sin\theta_B\right)\cos\theta_B + \left(R\cos\theta_B - R - a\right)\sin\theta_B \quad &\text{(components of $\mathbf i_B$)} \\
> &= v_A t\cos\theta_B - \left(R + a\right)\sin\theta_B \quad &\text{($R\sin\theta_B\cos\theta_B$ cancels)} \\
> y &= \mathbf r_B^A\cdot\mathbf j_B = -\left(v_A t - R\sin\theta_B\right)\sin\theta_B + \left(R\cos\theta_B - R - a\right)\cos\theta_B \quad &\text{(components of $\mathbf j_B$)} \\
> &= R - \left(R + a\right)\cos\theta_B - v_A t\sin\theta_B \quad &\text{($R\sin^2\theta_B + R\cos^2\theta_B = R$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_B^A = x\,\mathbf i_B + y\,\mathbf j_B, \qquad x = v_A t\cos\theta_B - \left(R + a\right)\sin\theta_B, \qquad y = R - \left(R + a\right)\cos\theta_B - v_A t\sin\theta_B}$$
>
> **Units:** $[x] = [y] = [\mathrm{L}]$
> **Meaning:** at the initial instant train $A$ is at the distance $a$ from $B$ along minus $\mathbf j_B$, on the side opposite to the centre $C$.

### Kinematics

#### Case 1

> [!derivation] Relative velocities on parallel tracks
> **Law:** derivative of the relative position in a frame that translates without turning
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.28; [Lecture 5, Slide 24]
>
> The frames $S_A$ and $S_B$ have the basis $\mathcal B_0$, whose unit vectors are constant: the derivative in either frame is the derivative of the components.
>
> $$\begin{aligned}
> \mathbf v_0^A &= \frac{d}{dt}\left(v_A t\right)\mathbf i_0 = v_A\,\mathbf i_0, \quad \mathbf v_0^B = \frac{d}{dt}\left(x_{B0} + v_B t\right)\mathbf i_0 = v_B\,\mathbf i_0 \quad &\text{(Eq. 2.3; constant speeds)} \\
> \mathbf v_A^B &= \left.\frac{d\mathbf r_A^B}{dt}\right|_A = \frac{d}{dt}\left(x_{B0} + \left(v_B - v_A\right)t\right)\mathbf i_0 = \left(v_B - v_A\right)\mathbf i_0 \quad &\text{(derivative of the components; $a$ constant)} \\
> \mathbf v_0^B &= \mathbf v_0^A + \mathbf v_A^B \quad &\text{(check: Eq. 3.28, no rotation term)} \\
> \mathbf v_B^A &= \left.\frac{d}{dt}\left(\mathbf r_0^A - \mathbf r_0^B\right)\right|_B = \left(v_A - v_B\right)\mathbf i_0 \quad &\text{(same reasoning with the roles exchanged)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_A^B = \left(v_B - v_A\right)\mathbf i_0, \qquad \mathbf v_B^A = \left(v_A - v_B\right)\mathbf i_0 = -\mathbf v_A^B}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** each observer sees the other train move along the tracks with the difference of the speeds; the separation $a$ does not enter, because it is a constant part of the relative position.

#### Case 2

> [!derivation] Absolute velocities and the angular velocity of train B
> **Law:** time derivatives in $S_0$; chain rule; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4
>
> $$\begin{aligned}
> \mathbf v_0^A &= v_A\,\mathbf i_0 \quad &\text{(as in case 1)} \\
> \mathbf v_0^B &= R\cos\theta_B\,\dot\theta_B\,\mathbf i_0 + R\sin\theta_B\,\dot\theta_B\,\mathbf j_0 \quad &\text{(chain rule; $R$ and $a$ constant)} \\
> &= v_B\cos\theta_B\,\mathbf i_0 + v_B\sin\theta_B\,\mathbf j_0 = v_B\,\mathbf i_B \quad &\text{($R\dot\theta_B = R\,\omega_B = v_B$)} \\
> \boldsymbol\omega_{B0} &= \dot\theta_B\,\mathbf k = \omega_B\,\mathbf k \quad &\text{($\mathcal B_B$ turns about the fixed $\mathbf k$ with the angle $\theta_B$)} \\
> \left.\frac{d\mathbf i_B}{dt}\right|_0 &= -\omega_B\sin\theta_B\,\mathbf i_0 + \omega_B\cos\theta_B\,\mathbf j_0 = \omega_B\,\mathbf j_B = \boldsymbol\omega_{B0}\times\mathbf i_B \quad &\text{(chain rule; Eq. 3.3)} \\
> \left.\frac{d\mathbf j_B}{dt}\right|_0 &= -\omega_B\cos\theta_B\,\mathbf i_0 - \omega_B\sin\theta_B\,\mathbf j_0 = -\omega_B\,\mathbf i_B = \boldsymbol\omega_{B0}\times\mathbf j_B \quad &\text{(chain rule; Eq. 3.4)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^A = v_A\,\mathbf i_0, \quad \mathbf v_0^B = v_B\,\mathbf i_B, \quad \boldsymbol\omega_{B0} = \frac{v_B}{R}\,\mathbf k, \quad \left.\frac{d\mathbf i_B}{dt}\right|_0 = \omega_B\,\mathbf j_B, \quad \left.\frac{d\mathbf j_B}{dt}\right|_0 = -\omega_B\,\mathbf i_B}$$
>
> **Units:** $[v_B] = [\mathrm{L\,T^{-1}}]$; $[\omega_B] = [\mathrm{T^{-1}}]$
> **Meaning:** train $B$ keeps its speed but turns its direction; its frame turns at the rate of the radius $CB$.

> [!derivation] Velocity of train B relative to train A
> **Law:** derivative of the relative position in the frame of $A$, which translates without turning
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.28
>
> $$\begin{aligned}
> \mathbf r_A^B &= \mathbf r_0^B - \mathbf r_0^A = \left(R\sin\theta_B - v_A t\right)\mathbf i_0 + \left(R + a - R\cos\theta_B\right)\mathbf j_0 \quad &\text{(Eq. 3.16)} \\
> \mathbf v_A^B &= \left.\frac{d\mathbf r_A^B}{dt}\right|_A = \left(R\cos\theta_B\,\omega_B - v_A\right)\mathbf i_0 + R\sin\theta_B\,\omega_B\,\mathbf j_0 \quad &\text{(constant $\mathcal B_0$; chain rule)} \\
> &= \left(v_B\cos\theta_B - v_A\right)\mathbf i_0 + v_B\sin\theta_B\,\mathbf j_0 \quad &\text{($R\,\omega_B = v_B$)} \\
> \left|\mathbf v_A^B\right|^2 &= v_B^2\cos^2\theta_B - 2v_Av_B\cos\theta_B + v_A^2 + v_B^2\sin^2\theta_B \quad &\text{(squares expanded)} \\
> &= v_A^2 + v_B^2 - 2v_Av_B\cos\theta_B \quad &\text{($\cos^2 + \sin^2 = 1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_A^B = \mathbf v_0^B - \mathbf v_0^A = \left(v_B\cos\frac{v_Bt}{R} - v_A\right)\mathbf i_0 + v_B\sin\frac{v_Bt}{R}\,\mathbf j_0, \qquad \left|\mathbf v_A^B\right| = \sqrt{v_A^2 + v_B^2 - 2v_Av_B\cos\frac{v_Bt}{R}}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$; inside the root $[\mathrm{L^2\,T^{-2}}]$
> **Meaning:** the observer on $A$ does not turn, so he sees the plain difference of the two absolute velocities, which changes only because $B$ turns.

> [!derivation] Velocity of train A relative to train B, which turns
> **Law:** time derivative in $S_0$ of the position written in the turning basis of $S_B$; product rule
> **Source:** Notes.pdf, Eq. 3.2; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.20; [Lecture 5, Slide 24]
>
> The relative velocity is the derivative in $S_B$, in which $\mathbf i_B$ and $\mathbf j_B$ are constant: the derivative of the components $x$ and $y$.
>
> $$\begin{aligned}
> \mathbf r_0^A &= \mathbf r_0^B + x\,\mathbf i_B + y\,\mathbf j_B \quad &\text{(Eq. 3.16)} \\
> \mathbf v_0^A &= \mathbf v_0^B + \dot x\,\mathbf i_B + \dot y\,\mathbf j_B + x\left.\frac{d\mathbf i_B}{dt}\right|_0 + y\left.\frac{d\mathbf j_B}{dt}\right|_0 \quad &\text{(derivative in $S_0$; product rule)} \\
> &= \mathbf v_0^B + \underbrace{\dot x\,\mathbf i_B + \dot y\,\mathbf j_B}_{\mathbf v_B^A} + \underbrace{\omega_B\left(x\,\mathbf j_B - y\,\mathbf i_B\right)}_{\boldsymbol\omega_{B0}\times\mathbf r_B^A} \quad &\text{(derivatives of the unit vectors)} \\
> \dot x &= v_A\cos\theta_B - v_A t\,\omega_B\sin\theta_B - \left(R + a\right)\omega_B\cos\theta_B \quad &\text{(product rule; chain rule, $\dot\theta_B = \omega_B$)} \\
> \dot y &= \left(R + a\right)\omega_B\sin\theta_B - v_A\sin\theta_B - v_A t\,\omega_B\cos\theta_B \quad &\text{(product rule; chain rule)} \\
> \dot x\cos\theta_B - \dot y\sin\theta_B &= v_A\left(\cos^2\theta_B + \sin^2\theta_B\right) - \left(R + a\right)\omega_B\left(\cos^2\theta_B + \sin^2\theta_B\right) \quad &\text{($\mathbf i_0$ part of $\dot x\,\mathbf i_B + \dot y\,\mathbf j_B$; the $v_At\omega_B$ terms cancel)} \\
> \dot x\sin\theta_B + \dot y\cos\theta_B &= -v_A t\,\omega_B\left(\sin^2\theta_B + \cos^2\theta_B\right) \quad &\text{($\mathbf j_0$ part; the other terms cancel in pairs)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_B^A = \dot x\,\mathbf i_B + \dot y\,\mathbf j_B = \left[v_A - v_B\,\frac{R + a}{R}\right]\mathbf i_0 - \frac{v_Av_B t}{R}\,\mathbf j_0}$$
>
> **Units:** $[v_B(R + a)/R] = [v_Av_Bt/R] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the observer on $B$ turns with the train, so to the difference of the absolute velocities he adds minus the transport term: the ground itself seems to turn about him, and the component along minus $\mathbf j_0$ grows linearly with time, with the distance travelled by $A$.

> [!derivation] Check: composition of velocities for the observer on B
> **Law:** absolute velocity as the velocity of the origin plus the relative and transport terms
> **Source:** Notes.pdf, Eq. 3.20; Notes.pdf, Eq. 3.26
>
> $$\begin{aligned}
> \boldsymbol\omega_{B0}\times\mathbf r_B^A &= \omega_B\,\mathbf k\times\left[\left(v_A t - R\sin\theta_B\right)\mathbf i_0 + \left(R\cos\theta_B - R - a\right)\mathbf j_0\right] \quad &\text{(relative position in $\mathcal B_0$)} \\
> &= -\omega_B\left(R\cos\theta_B - R - a\right)\mathbf i_0 + \omega_B\left(v_A t - R\sin\theta_B\right)\mathbf j_0 \quad &\text{($\mathbf k\times\mathbf i_0 = \mathbf j_0$, $\mathbf k\times\mathbf j_0 = -\mathbf i_0$)} \\
> \mathbf i_0:\ v_B\cos\theta_B + v_A - \left(R + a\right)\omega_B - \omega_B\left(R\cos\theta_B - R - a\right) &= v_A + \left(v_B - \omega_B R\right)\cos\theta_B = v_A \quad &\text{(origin + relative + transport; $\omega_B R = v_B$)} \\
> \mathbf j_0:\ v_B\sin\theta_B - \omega_B v_A t + \omega_B\left(v_A t - R\sin\theta_B\right) &= \left(v_B - \omega_B R\right)\sin\theta_B = 0 \quad &\text{(same sum)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^B + \mathbf v_B^A + \boldsymbol\omega_{B0}\times\mathbf r_B^A = v_A\,\mathbf i_0 = \mathbf v_0^A}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the three terms rebuild the absolute velocity of train $A$, as Eq. 3.20 requires: the relative velocity of the previous box is consistent.

### Answers and Checks

#### Case 1: parallel tracks

> [!derivation] Answer for parallel tracks
> **Law:** relative velocity for observers that translate without turning
> **Source:** Notes.pdf, Eq. 3.28; Problems.pdf, p. 8
>
> $$\begin{aligned}
> \mathbf v_A^B &= \left(v_B - v_A\right)\mathbf i_0 \quad &\text{(train $B$ seen from $A$)} \\
> \mathbf v_B^A &= \left(v_A - v_B\right)\mathbf i_0 \quad &\text{(train $A$ seen from $B$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_A^B = -\mathbf v_B^A = \left(v_B - v_A\right)\mathbf i_0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** for trains running the same way the relative speed is the difference of the speeds; for opposite senses (a negative signed value) it is their sum.

#### Case 2: train B on a circular track

> [!derivation] Answer for the circular track
> **Law:** relative velocities of the kinematics boxes, with the rate of the angle written out
> **Source:** Notes.pdf, Eq. 3.20; Notes.pdf, Eq. 3.28; Problems.pdf, p. 8
>
> $$\begin{aligned}
> \mathbf v_A^B &= \left(v_B\cos\frac{v_Bt}{R} - v_A\right)\mathbf i_0 + v_B\sin\frac{v_Bt}{R}\,\mathbf j_0 \quad &\text{(observer on $A$, not turning)} \\
> \mathbf v_B^A &= \left[v_A - v_B\,\frac{R + a}{R}\right]\mathbf i_0 - \frac{v_Av_Bt}{R}\,\mathbf j_0 \quad &\text{(observer on $B$, turning with the train)} \\
> \left|\mathbf v_B^A\right|^2 &= \left(v_A - v_B\,\frac{R + a}{R}\right)^2 + \left(\frac{v_Av_Bt}{R}\right)^2 \quad &\text{(sum of squares)} \\
> \mathbf v_{B'}^A &= \mathbf v_0^A - \mathbf v_0^B = -\mathbf v_A^B = \left(v_A - v_B\cos\theta_B\right)\mathbf i_0 - v_B\sin\theta_B\,\mathbf j_0 \quad &\text{(other reading: observer $S_{B'} = \{B;\ \mathcal B_0\}$ that only translates, Eq. 3.28)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_A^B = \left(v_B\cos\frac{v_Bt}{R} - v_A\right)\mathbf i_0 + v_B\sin\frac{v_Bt}{R}\,\mathbf j_0, \qquad \mathbf v_B^A = \left[v_A - v_B\,\frac{R + a}{R}\right]\mathbf i_0 - \frac{v_Av_Bt}{R}\,\mathbf j_0 \ne -\mathbf v_A^B}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** with the reading of an observer that turns with $B$, the two answers are no longer opposite: the observer on $B$ turns, and the transport term adds to his reading a part proportional to the distance of $A$ from him, which here grows with time. With the other reading, an observer on $B$ that does not turn, the answer is just minus the velocity of $B$ relative to $A$.

| Part of the statement | Answer |
| :--- | :--- |
| Case 1, velocity of $B$ relative to $A$ | $\mathbf v_A^B = (v_B - v_A)\,\mathbf i_0$ |
| Case 1, velocity of $A$ relative to $B$ | $\mathbf v_B^A = (v_A - v_B)\,\mathbf i_0$ |
| Case 2, velocity of $B$ relative to $A$ | $\mathbf v_A^B = (v_B\cos(v_Bt/R) - v_A)\,\mathbf i_0 + v_B\sin(v_Bt/R)\,\mathbf j_0$, modulus $\sqrt{v_A^2 + v_B^2 - 2v_Av_B\cos(v_Bt/R)}$ |
| Case 2, velocity of $A$ relative to $B$, observer not turning (other reading) | $\mathbf v_{B'}^A = -\mathbf v_A^B = (v_A - v_B\cos(v_Bt/R))\,\mathbf i_0 - v_B\sin(v_Bt/R)\,\mathbf j_0$ |
| Case 2, velocity of $A$ relative to $B$ (frame turning with $B$) | $\mathbf v_B^A = [v_A - v_B(R + a)/R]\,\mathbf i_0 - (v_Av_Bt/R)\,\mathbf j_0$; in the basis of the train, $\dot x\,\mathbf i_B + \dot y\,\mathbf j_B$ with $\dot x$ and $\dot y$ of the kinematics box |
| Intermediate results | $\omega_B = v_B/R$; $\mathbf r_B^A = x\,\mathbf i_B + y\,\mathbf j_B$ with $x = v_At\cos\theta_B - (R + a)\sin\theta_B$, $y = R - (R + a)\cos\theta_B - v_At\sin\theta_B$ |

**Check against the official key:** Problems.pdf, p. 72 lists item 8 with no answer, so there is no key to compare with. Independent checks: the composition box rebuilds the absolute velocity of train $A$ from the three terms of Notes.pdf, Eq. 3.20, and the limiting cases below give back case 1.

> [!derivation] Limiting cases
> **Law:** the case 2 results at the initial instant and for a straight track
> **Source:** Notes.pdf, Eq. 3.20; Notes.pdf, Eq. 3.28
>
> $$\begin{aligned}
> t = 0:\quad \mathbf v_A^B &= \left(v_B - v_A\right)\mathbf i_0 \quad &\text{($\cos 0 = 1$, $\sin 0 = 0$: the velocities are parallel)} \\
> t = 0:\quad \mathbf v_B^A &= \left(v_A - v_B\right)\mathbf i_0 - \frac{a}{R}\,v_B\,\mathbf i_0 \quad &\text{(transport term of a point at the distance $a$ from $B$)} \\
> R \to \infty:\quad \mathbf v_A^B &\to \left(v_B - v_A\right)\mathbf i_0, \quad \mathbf v_B^A \to \left(v_A - v_B\right)\mathbf i_0 \quad &\text{($v_Bt/R \to 0$, $a/R \to 0$: case 1)} \\
> v_A = 0:\quad \left|\mathbf v_A^B\right| &= v_B \quad &\text{(a train at rest sees the speed of $B$)} \\
> v_A = v_B = v:\quad \left|\mathbf v_A^B\right| &= v\sqrt{2 - 2\cos\frac{vt}{R}} = 2v\left|\sin\frac{vt}{2R}\right| \quad &\text{($1 - \cos\beta = 2\sin^2(\beta/2)$)}
> \end{aligned}$$
>
> $$\boxed{t = 0 \text{ or } R \to \infty: \ \text{case 1 recovered, except the term } -\tfrac{a}{R}\,v_B\,\mathbf i_0 \text{ of the turning observer at } t = 0}$$
>
> **Units:** $[a\,v_B/R] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** even at the start, when the two trains run side by side and parallel, the turning observer on $B$ reads a different speed for $A$, by the fraction $a/R$ of $v_B$, because $A$ is at the distance $a$ from the axis about which he turns; the difference disappears for a straight track.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Train B on its circular track and train A on the straight one (Problem 08)", "intro": "The statement gives no numbers: sample values R = 1 m, a = 2.5 m, v_A = 0.5 m/s and v_B = 1 m/s. The top view is the plane of the tracks with its origin at the centre C of the circular track: i0 along the track of A and j0 towards the track of B, as in the solution. The straight track of A is the line at the distance R + a below C (not drawn); the green arrow v_A sits on train A, directly below B at the start. The slider is the polar angle of B about C, so θ_B is this angle plus 90°; the default θ_B = 0 is the start, B at the point of its track closest to A, with A at O. The archetype's speed is v_B (its rate is v_B/R); the readouts give both relative velocities of case 2 and the value of case 1.", "params": {"curve": "circle", "R": 1.0, "rate": 1.0, "accel": 0, "umin": -90, "umax": 90, "extent": 3.6, "a": 2.5, "vA": 0.5, "vB": 1.0}, "defaults": {"u": -90}, "view": "top", "sliders": {"u": {"label": "Polar angle of B about C (θ_B − 90°)"}}, "readouts": [{"label": "Angle θ_B = v_B t/R from the lowest point", "expr": "deg((u + pi/2))", "unit": "deg", "digits": 2}, {"label": "Time t = Rθ_B/v_B", "expr": "(R*(u + pi/2)/vB)", "unit": "s", "digits": 4}, {"label": "v_A^B along i0, v_B cos(v_B t/R) − v_A", "expr": "vB*cos((u + pi/2)) - vA", "unit": "m/s", "digits": 4}, {"label": "v_A^B along j0, v_B sin(v_B t/R)", "expr": "vB*sin((u + pi/2))", "unit": "m/s", "digits": 4}, {"label": "v_B^A along i0 (observer turning with B), v_A − v_B(R + a)/R", "expr": "vA - vB*(R + a)/R", "unit": "m/s", "digits": 4}, {"label": "v_B^A along j0, −v_A v_B t/R", "expr": "-vA*vB*(R*(u + pi/2)/vB)/R", "unit": "m/s", "digits": 4}, {"label": "Case 1 (parallel tracks): v_A^B = (v_B − v_A) i0", "expr": "vB - vA", "unit": "m/s", "digits": 4}], "vectors": [{"label": "v_A", "at": ["vA*(R*(u + pi/2)/vB)", "-(R + a)", "0"], "comp": ["vA", "0", "0"], "scale": 2, "cls": "m3-v"}]}

---

