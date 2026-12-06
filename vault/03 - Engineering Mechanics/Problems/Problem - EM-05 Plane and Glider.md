---
type: problem
subject: Engineering Mechanics
unit: 1
id: prob-05
title: "Problem 05: Plane and Glider"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 05: Plane and Glider"
heading_solution: "Problem 05: Plane and Glider"
tags: [engineering-mechanics, problem, topic-1]
---
# Problem 05: Plane and Glider

## Statement

An airplane $A$ is flying horizontally with a constant speed $v_A$, and is towing a glider $B$. The glider is gaining altitude. The tow cable has a length $r$, and the angle $\theta$ formed between the tow cable and the horizontal is increasing at a constant rate of $\dot{\theta}$. We want to determine the magnitude of the velocity, $v_0^B$, and the acceleration, $a_0^B$, of the glider as a function of $\theta$ and its derivatives.

---


## Solution

### Reference Frames, Bases and Coordinates

The airplane $A$ and the glider $B$ are modelled as point particles that move in one vertical plane. The answer is asked in the fixed (ground) frame, so the velocity and acceleration of $B$ are the derivatives of its position vector in $S_0$. Only the tools of chapters 1 and 2 of Notes.pdf are used: the position of $B$ is written as the position of $A$ plus the vector from $A$ to $B$, and that sum is differentiated; no theorem of relative motion is needed.

| Symbol | Meaning | Units |
| :--- | :--- | :--- |
| $S_0 = \{O;\ \mathbf i_0, \mathbf j_0, \mathbf k_0\}$ | fixed frame; $O$ on the flight line of $A$ at the position of $A$ at the initial instant; $\mathbf i_0$ horizontal, in the direction of flight; $\mathbf j_0$ vertical, upward; $\mathbf k_0$ out of the paper (⊙) | - |
| $B_1 = \{\mathbf i_1, \mathbf j_1, \mathbf k_0\}$ | cable basis: $\mathbf i_1$ unit vector from $A$ to $B$ along the cable; $\mathbf j_1 = \mathbf k_0 \times \mathbf i_1$ | - |
| $v_A$ | constant speed of $A$ along $\mathbf i_0$ | m/s |
| $r$ | constant length of the taut cable | m |
| $\theta(t)$ | angle between the cable and the horizontal, measured from $-\mathbf i_0$ (behind $A$) up to the cable | rad |
| $\varphi(t)$ | standard polar angle of $\mathbf i_1$, measured counterclockwise from $\mathbf i_0$ with $\mathbf k_0$ ⊙ | rad |
| $\dot\theta$ | rate of the cable angle, constant and positive (statement) | rad/s |

Hypotheses and degrees of freedom:

- The airplane flies in a straight horizontal line at constant speed, so its motion is prescribed.
- The cable is taut and of fixed length, so $B$ stays on a circle of radius $r$ centred at $A$: a holonomic constraint that depends on time through the position of $A$. The glider keeps one degree of freedom, the angle $\theta$.
- Reading of the statement: the glider is towed, so it is behind $A$; it gains altitude while $\theta$ grows, so it is above the flight line of $A$ with $\theta$ between zero and a right angle. This is the only reading in which a growing angle raises the glider.
- The answer is kept for a general function $\theta(t)$, as the statement asks ("as a function of $\theta$ and its derivatives"), and then particularised to the constant rate.
- The forces section is omitted: the problem has no dynamics.

![[attachments/EM-SOL/p05-cable-plane.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p05-rotation-view.svg]]

> [!derivation] Polar angle of the cable from the angle with the horizontal
> **Law:** relation between an angle measured from $-\mathbf i_0$ and the standard polar angle measured from $\mathbf i_0$
> **Source:** Notes.pdf, Eq. 2.23; Problems.pdf, p. 7
>
> The direction $-\mathbf i_0$ has polar angle $\pi$. The cable is reached from $-\mathbf i_0$ by turning $\theta$ clockwise (toward $+\mathbf j_0$ from the left side), that is, by turning $-\theta$ in the positive sense about $\mathbf k_0$ ⊙.
>
> $$\begin{aligned}
> \varphi &= \pi - \theta \quad &\text{(polar angle of $-\mathbf i_0$ minus the clockwise turn $\theta$)} \\
> \cos\varphi &= \cos\pi\cos\theta + \sin\pi\sin\theta = -\cos\theta \quad &\text{(cosine of a difference; $\cos\pi$ is $-1$, $\sin\pi$ is 0)} \\
> \sin\varphi &= \sin\pi\cos\theta - \cos\pi\sin\theta = \sin\theta \quad &\text{(sine of a difference)} \\
> \dot\varphi &= -\dot\theta \quad &\text{(chain rule; $\pi$ is constant)}
> \end{aligned}$$
>
> $$\boxed{\varphi = \pi - \theta,\qquad \cos\varphi = -\cos\theta,\qquad \sin\varphi = \sin\theta,\qquad \dot\varphi = -\dot\theta}$$
>
> **Units:** angles $[1]$ (rad); rates $[\mathrm{T^{-1}}]$
> **Meaning:** a growing angle with the horizontal is a clockwise turn of the cable, seen with $\mathbf k_0$ out of the paper.

> [!derivation] Cable basis and the change of basis matrix
> **Law:** rotation of the basis by the polar angle about $\mathbf k_0$; definition of the change of basis matrix
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 1.15
>
> In the plane of the motion, the unit vector $\mathbf i_1$ is the hypotenuse of a right triangle whose horizontal leg, adjacent to $\theta$, points toward $-\mathbf i_0$ (the glider is behind) and whose vertical leg, opposite to $\theta$, points toward $+\mathbf j_0$ (the glider is above). The vector $\mathbf j_1$ is $\mathbf i_1$ turned a right angle counterclockwise about $\mathbf k_0$ ⊙ (right-hand rule), so it points down and back: both of its components are negative.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\varphi\,\mathbf i_0 + \sin\varphi\,\mathbf j_0 = -\cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0 \quad &\text{(adjacent leg toward $-\mathbf i_0$, opposite leg toward $+\mathbf j_0$)} \\
> \mathbf j_1 &= \mathbf k_0 \times \mathbf i_1 = -\cos\theta\,(\mathbf k_0 \times \mathbf i_0) + \sin\theta\,(\mathbf k_0 \times \mathbf j_0) \quad &\text{(distributive property of the vector product)} \\
> &= -\cos\theta\,\mathbf j_0 - \sin\theta\,\mathbf i_0 \quad &\text{(right-handed products: k0 cross i0 is j0, k0 cross j0 is minus i0)} \\
> \det[{}_0R_1] &= 1\cdot\left((-\cos\theta)(-\cos\theta) - (-\sin\theta)(\sin\theta)\right) \quad &\text{(expansion along the third row)} \\
> &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(Pythagorean identity)} \\
> ([{}_0R_1][{}_0R_1]^T)_{11} &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> ([{}_0R_1][{}_0R_1]^T)_{12} &= (-\cos\theta)(\sin\theta) + (-\sin\theta)(-\cos\theta) = 0 \quad &\text{(row 1 times row 2)} \\
> ([{}_0R_1][{}_0R_1]^T)_{22} &= \sin^2\theta + \cos^2\theta = 1 \quad &\text{(row 2 times row 2; third row and column as the identity)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} -\cos\theta & -\sin\theta & 0 \\ \sin\theta & -\cos\theta & 0 \\ 0 & 0 & 1 \end{pmatrix},\qquad \det[{}_0R_1] = 1,\qquad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[1]$ for every entry
> **Meaning:** the columns are the cable unit vectors written in the fixed basis; the matrix is the rotation of Notes.pdf, Eq. 1.20 with the polar angle of the cable.

> [!derivation] Fixed unit vectors written in the cable basis
> **Law:** inverse change of basis equals the transpose
> **Source:** Notes.pdf, Eq. 1.14
>
> $$\begin{aligned}
> [{}_1R_0] &= [{}_0R_1]^T \quad &\text{(orthogonality)} \\
> \mathbf i_0 &= -\cos\theta\,\mathbf i_1 - \sin\theta\,\mathbf j_1 \quad &\text{(first row of $[{}_0R_1]$)} \\
> \mathbf j_0 &= \sin\theta\,\mathbf i_1 - \cos\theta\,\mathbf j_1 \quad &\text{(second row of $[{}_0R_1]$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_0 = -\cos\theta\,\mathbf i_1 - \sin\theta\,\mathbf j_1}$$
>
> **Units:** $[1]$
> **Meaning:** the direction of flight seen from the cable basis; it is used for the second computation of the speed.

> [!derivation] Position vector of the glider
> **Law:** definition of the position vector as a sum of two segments
> **Source:** Notes.pdf, Eq. 2.2; Problems.pdf, p. 7
>
> $$\begin{aligned}
> \mathbf r_0^A &= v_A t\,\mathbf i_0 \quad &\text{(uniform motion of $A$ from $O$ along $\mathbf i_0$)} \\
> \overrightarrow{AB} &= r\,\mathbf i_1 \quad &\text{(cable of length $r$ along $\mathbf i_1$)} \\
> \mathbf r_0^B &= \overrightarrow{OA} + \overrightarrow{AB} = v_A t\,\mathbf i_0 + r\,\mathbf i_1 \quad &\text{(sum of segments)} \\
> &= (v_A t - r\cos\theta)\,\mathbf i_0 + r\sin\theta\,\mathbf j_0 \quad &\text{(components of $\mathbf i_1$; adjacent leg $r\cos\theta$, opposite leg $r\sin\theta$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^B = v_A t\,\mathbf i_0 + r\,\mathbf i_1 = (v_A t - r\cos\theta)\,\mathbf i_0 + r\sin\theta\,\mathbf j_0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}][\mathrm{T}] = [\mathrm{L}]$ and $[\mathrm{L}]$
> **Meaning:** the glider is at the position of the airplane moved back by the horizontal leg of the cable and up by its vertical leg; its height grows with the angle.

### Kinematics

> [!derivation] Derivatives of the cable unit vectors
> **Law:** derivative of a unit vector rotating with angular velocity $\boldsymbol\omega$; vector products written out
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 1.56
>
> $$\begin{aligned}
> \boldsymbol\omega_{1,0} &= \dot\varphi\,\mathbf k_0 = -\dot\theta\,\mathbf k_0 \quad &\text{(rotation about $\mathbf k_0$ by the polar angle; previous box)} \\
> \dot{\mathbf i}_1 &= -\dot\theta\,\mathbf k_0 \times \mathbf i_1 = -\dot\theta\,\mathbf j_1 \quad &\text{(Notes Eq. 1.62; definition of $\mathbf j_1$)} \\
> \mathbf k_0 \times \mathbf j_1 &= -\sin\theta\,(\mathbf k_0 \times \mathbf i_0) - \cos\theta\,(\mathbf k_0 \times \mathbf j_0) \quad &\text{(distributive property)} \\
> &= -\sin\theta\,\mathbf j_0 + \cos\theta\,\mathbf i_0 = -\mathbf i_1 \quad &\text{(right-handed products; components of $\mathbf i_1$)} \\
> \dot{\mathbf j}_1 &= -\dot\theta\,\mathbf k_0 \times \mathbf j_1 = \dot\theta\,\mathbf i_1 \quad &\text{(Notes Eq. 1.62 and the line above)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf i}_1 = -\dot\theta\,\mathbf j_1,\qquad \dot{\mathbf j}_1 = \dot\theta\,\mathbf i_1}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** the cable basis turns clockwise at the rate of the cable angle; the tip of the unit vector along the cable moves along minus j1, that is, up and forward.

> [!derivation] Velocity of the glider
> **Law:** time derivative of the position vector in $S_0$ with the product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 1.63
>
> $$\begin{aligned}
> \mathbf v_0^B &= \frac{d}{dt}\left(v_A t\,\mathbf i_0 + r\,\mathbf i_1\right) \quad &\text{(definition of velocity)} \\
> &= v_A\,\mathbf i_0 + \dot r\,\mathbf i_1 + r\,\dot{\mathbf i}_1 \quad &\text{(product rule; $\mathbf i_0$ is fixed in $S_0$)} \\
> &= v_A\,\mathbf i_0 - r\dot\theta\,\mathbf j_1 \quad &\text{($r$ constant; derivative of $\mathbf i_1$)} \\
> &= v_A\,\mathbf i_0 - r\dot\theta\left(-\sin\theta\,\mathbf i_0 - \cos\theta\,\mathbf j_0\right) \quad &\text{(components of $\mathbf j_1$)} \\
> &= \left(v_A + r\dot\theta\sin\theta\right)\mathbf i_0 + r\dot\theta\cos\theta\,\mathbf j_0 \quad &\text{(grouping by unit vector)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^B = \left(v_A + r\dot\theta\sin\theta\right)\mathbf i_0 + r\dot\theta\cos\theta\,\mathbf j_0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L}][\mathrm{T^{-1}}] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the glider moves with the airplane plus a velocity of magnitude $r$ times the angular rate, perpendicular to the cable, pointing forward and upward.

> [!derivation] Speed of the glider
> **Law:** magnitude of a vector from its orthonormal components
> **Source:** Notes.pdf, Eq. 1.40
>
> $$\begin{aligned}
> \left(v_0^B\right)^2 &= \left(v_A + r\dot\theta\sin\theta\right)^2 + \left(r\dot\theta\cos\theta\right)^2 \quad &\text{(sum of the squares of the components)} \\
> &= v_A^2 + 2v_A r\dot\theta\sin\theta + r^2\dot\theta^2\sin^2\theta + r^2\dot\theta^2\cos^2\theta \quad &\text{(expanding the squares)} \\
> &= v_A^2 + 2v_A r\dot\theta\sin\theta + r^2\dot\theta^2 \quad &\text{(Pythagorean identity)}
> \end{aligned}$$
>
> $$\boxed{v_0^B = \sqrt{\left(v_A + r\dot\theta\sin\theta\right)^2 + \left(r\dot\theta\cos\theta\right)^2} = \sqrt{v_A^2 + 2v_A r\dot\theta\sin\theta + r^2\dot\theta^2}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the speed is largest when the cable is vertical, where the velocity of the glider relative to the airplane is horizontal and adds fully to the flight speed.

> [!derivation] Acceleration of the glider
> **Law:** time derivative of the velocity in $S_0$ with the product rule and the derivatives of the cable unit vectors
> **Source:** Notes.pdf, Eq. 2.4; Notes.pdf, Eq. 1.63
>
> $$\begin{aligned}
> \mathbf a_0^B &= \frac{d}{dt}\left(v_A\,\mathbf i_0 - r\dot\theta\,\mathbf j_1\right) \quad &\text{(definition of acceleration)} \\
> &= \dot v_A\,\mathbf i_0 - r\ddot\theta\,\mathbf j_1 - r\dot\theta\,\dot{\mathbf j}_1 \quad &\text{(product rule; $r$ constant)} \\
> &= 0 - r\ddot\theta\,\mathbf j_1 - r\dot\theta\left(\dot\theta\,\mathbf i_1\right) \quad &\text{($v_A$ constant; derivative of $\mathbf j_1$)} \\
> &= -r\dot\theta^2\,\mathbf i_1 - r\ddot\theta\,\mathbf j_1 \quad &\text{(grouping by unit vector)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^B = -r\dot\theta^2\,\mathbf i_1 - r\ddot\theta\,\mathbf j_1}$$
>
> **Units:** $[\mathrm{L}][\mathrm{T^{-2}}] = [\mathrm{L\,T^{-2}}]$ for both terms
> **Meaning:** the airplane does not accelerate, so the glider accelerates only through its circular motion about the airplane: a centripetal part along the cable toward $A$ and a tangential part due to the angular acceleration.

> [!derivation] Magnitude of the acceleration
> **Law:** magnitude from orthonormal components
> **Source:** Notes.pdf, Eq. 1.40
>
> $$\begin{aligned}
> \left(a_0^B\right)^2 &= \left(-r\dot\theta^2\right)^2 + \left(-r\ddot\theta\right)^2 \quad &\text{($B_1$ is orthonormal)} \\
> &= r^2\dot\theta^4 + r^2\ddot\theta^2 \quad &\text{(squares)}
> \end{aligned}$$
>
> $$\boxed{a_0^B = \sqrt{r^2\ddot\theta^2 + r^2\dot\theta^4}}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the magnitude does not depend on the flight speed or on the angle, only on the angular rate and acceleration of the cable.

![[attachments/EM-SOL/p05-velocity-acceleration.svg]]

### Answers and Checks

> [!derivation] Answer: magnitudes of the velocity and acceleration of the glider
> **Law:** results of the kinematics, for a general angle and for the constant rate of the statement
> **Source:** Problems.pdf, p. 7
>
> $$\begin{aligned}
> v_0^B &= \sqrt{\left(v_A + r\dot\theta\sin\theta\right)^2 + \left(r\dot\theta\cos\theta\right)^2} \quad &\text{(speed of the glider)} \\
> a_0^B &= \sqrt{r^2\ddot\theta^2 + r^2\dot\theta^4} \quad &\text{(general angle law)} \\
> \ddot\theta &= 0 \quad &\text{(constant rate of the statement)} \\
> a_0^B &= \sqrt{r^2\dot\theta^4} = r\dot\theta^2 \quad &\text{(positive root)}
> \end{aligned}$$
>
> $$\boxed{v_0^B = \sqrt{\left(v_A + r\dot\theta\sin\theta\right)^2 + \left(r\dot\theta\cos\theta\right)^2},\qquad a_0^B = \sqrt{r^2\ddot\theta^2 + r^2\dot\theta^4}\ \ \left(= r\dot\theta^2\ \text{at constant rate}\right)}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** with the constant rate the acceleration is purely centripetal, directed along the cable toward the airplane.

> [!derivation] Second computation of the speed, in the cable basis
> **Law:** change of basis of the flight direction; norm in an orthonormal basis
> **Source:** Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.40
>
> $$\begin{aligned}
> \mathbf v_0^B &= v_A\left(-\cos\theta\,\mathbf i_1 - \sin\theta\,\mathbf j_1\right) - r\dot\theta\,\mathbf j_1 \quad &\text{($\mathbf i_0$ written in $B_1$)} \\
> &= -v_A\cos\theta\,\mathbf i_1 - \left(v_A\sin\theta + r\dot\theta\right)\mathbf j_1 \quad &\text{(grouping)} \\
> \left(v_0^B\right)^2 &= v_A^2\cos^2\theta + v_A^2\sin^2\theta + 2v_A r\dot\theta\sin\theta + r^2\dot\theta^2 \quad &\text{(squares of the components)} \\
> &= v_A^2 + 2v_A r\dot\theta\sin\theta + r^2\dot\theta^2 \quad &\text{(Pythagorean identity)}
> \end{aligned}$$
>
> $$\boxed{\left(v_0^B\right)^2 = v_A^2 + 2v_A r\dot\theta\sin\theta + r^2\dot\theta^2\ \text{in both bases}}$$
>
> **Units:** $[\mathrm{L^2T^{-2}}]$
> **Meaning:** the speed is independent of the basis, as the orthogonality of the change of basis matrix requires.

> [!derivation] Second computation of the acceleration, in the fixed basis
> **Law:** derivative of the Cartesian components with the product and chain rules
> **Source:** Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \frac{d}{dt}\left(v_A + r\dot\theta\sin\theta\right) &= r\ddot\theta\sin\theta + r\dot\theta^2\cos\theta \quad &\text{(product rule; chain rule on $\sin\theta$)} \\
> \frac{d}{dt}\left(r\dot\theta\cos\theta\right) &= r\ddot\theta\cos\theta - r\dot\theta^2\sin\theta \quad &\text{(product rule; chain rule on $\cos\theta$)} \\
> -r\dot\theta^2\,\mathbf i_1 - r\ddot\theta\,\mathbf j_1 &= -r\dot\theta^2\left(-\cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0\right) - r\ddot\theta\left(-\sin\theta\,\mathbf i_0 - \cos\theta\,\mathbf j_0\right) \quad &\text{(cable basis written in the fixed basis, with $\mathbf i_1$ and $\mathbf j_1$ of the change of basis)} \\
> &= \left(r\dot\theta^2\cos\theta + r\ddot\theta\sin\theta\right)\mathbf i_0 + \left(r\ddot\theta\cos\theta - r\dot\theta^2\sin\theta\right)\mathbf j_0 \quad &\text{(collect the components of $\mathbf i_0$ and $\mathbf j_0$; equal to the boxed result)} \\
> \left(a_0^B\right)^2 &= r^2\ddot\theta^2(\sin^2\theta + \cos^2\theta) + r^2\dot\theta^4(\cos^2\theta + \sin^2\theta) \quad &\text{(sum of squares; the cross terms in $\sin\theta\cos\theta$ cancel)} \\
> &= r^2\ddot\theta^2 + r^2\dot\theta^4 \quad &\text{(Pythagorean identity)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^B = \left(r\ddot\theta\sin\theta + r\dot\theta^2\cos\theta\right)\mathbf i_0 + \left(r\ddot\theta\cos\theta - r\dot\theta^2\sin\theta\right)\mathbf j_0}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the same magnitude as in the cable basis; the projection of the cable vectors onto the fixed basis, written in the row above, gives the same two components.

> [!derivation] Limiting cases
> **Law:** evaluation of the results in special configurations
> **Source:** Problems.pdf, p. 7
>
> $$\begin{aligned}
> \dot\theta \equiv 0 &\Rightarrow \mathbf v_0^B = v_A\,\mathbf i_0,\quad \mathbf a_0^B = \mathbf 0 \quad &\text{(the glider moves rigidly with the airplane)} \\
> \theta = 0 &\Rightarrow v_0^B = \sqrt{v_A^2 + r^2\dot\theta^2} \quad &\text{(cable horizontal: relative velocity vertical, perpendicular to the flight)} \\
> \theta = \tfrac{\pi}{2} &\Rightarrow v_0^B = v_A + r\dot\theta \quad &\text{(cable vertical: relative velocity horizontal, forward)}
> \end{aligned}$$
>
> $$\boxed{v_A \le v_0^B \le v_A + r\dot\theta\ \text{for}\ 0 \le \theta \le \tfrac{\pi}{2}\ \text{and positive rate}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the results reduce to the straight and the circular configurations when $\dot\theta$ or $\ddot\theta$ vanishes; the acceleration never depends on the flight speed because the airplane does not accelerate.

Check against the official key: Problems.pdf, p. 72, item 5, gives the speed of the glider as the square root of the sum of the squares of the two Cartesian components found above and the acceleration as the square root of the sum of the squared tangential and centripetal terms. Both coincide exactly with the boxed answers; they were also obtained by two independent routes (cable basis and fixed basis).

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Glider on its cable, seen in the vertical plane (Problem 05)", "intro": "Sample values: cable r = 1.5 m, v_A = 2 m/s, θ̇ = 0.5 rad/s constant (θ̈ zero). The top view is the vertical plane of the flight: i0 forward, j0 up, A at the origin. The circle is the path of B relative to A; the slider is the polar angle φ = π − θ of the cable, and the default θ = 30° is a sample angle (the statement gives none). The pink arrows are v_A at A and the absolute velocity v_B of the glider (scaled by 0.4); the speed of the archetype is the relative speed r θ̇ only. The right view is the rotation of angle φ about k0 that takes B0 to the cable basis.", "params": {"curve": "circle", "R": 1.5, "rate": -0.5, "accel": 0, "umin": 90, "umax": 180, "extent": 2.2, "vA": 2.0, "r": 1.5, "thetadot": 0.5, "thetaddot": 0.0}, "defaults": {"u": 150}, "view": "top", "sliders": {"u": {"label": "Polar angle φ = π − θ of the cable"}}, "readouts": [{"label": "Cable angle θ = π − φ", "expr": "deg(pi - u)", "unit": "deg", "digits": 2}, {"label": "v_B · i0 = v_A + r θ̇ sin θ", "expr": "vA + r*thetadot*sin(pi - u)", "unit": "m/s", "digits": 4}, {"label": "v_B · j0 = r θ̇ cos θ", "expr": "r*thetadot*cos(pi - u)", "unit": "m/s", "digits": 4}, {"label": "v_B = √((v_A + r θ̇ sin θ)² + (r θ̇ cos θ)²)", "expr": "sqrt((vA + r*thetadot*sin(pi - u))^2 + (r*thetadot*cos(pi - u))^2)", "unit": "m/s", "digits": 4}, {"label": "v_B from the cable basis, √(v_A² + 2 v_A r θ̇ sin θ + r² θ̇²)", "expr": "sqrt(vA^2 + 2*vA*r*thetadot*sin(pi - u) + r^2*thetadot^2)", "unit": "m/s", "digits": 4}, {"label": "a_B · i0 = r θ̈ sin θ + r θ̇² cos θ", "expr": "r*thetaddot*sin(pi - u) + r*thetadot^2*cos(pi - u)", "unit": "m/s²", "digits": 4}, {"label": "a_B · j0 = r θ̈ cos θ − r θ̇² sin θ", "expr": "r*thetaddot*cos(pi - u) - r*thetadot^2*sin(pi - u)", "unit": "m/s²", "digits": 4}, {"label": "a_B = √(r² θ̈² + r² θ̇⁴), r θ̇² at constant rate", "expr": "sqrt(r^2*thetaddot^2 + r^2*thetadot^4)", "unit": "m/s²", "digits": 4}], "vectors": [{"label": "v_A", "at": ["0", "0", "0"], "comp": ["vA", "0", "0"], "scale": 0.4, "cls": "m3-w"}, {"label": "v_B", "at": ["x", "y", "z"], "comp": ["vA + r*thetadot*sin(pi - u)", "r*thetadot*cos(pi - u)", "0"], "scale": 0.4, "cls": "m3-w"}]}

