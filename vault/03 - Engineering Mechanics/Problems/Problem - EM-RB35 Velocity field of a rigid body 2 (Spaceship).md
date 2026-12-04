---
type: problem
subject: Engineering Mechanics
unit: 6
id: rb-35
title: "Problem RB-35: Velocity field of a rigid body 2 (Spaceship)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-35: Velocity field of a rigid body 2 (Spaceship)"
heading_solution: "Problem RB-35: Velocity field of a rigid body 2 (Spaceship)"
tags: [engineering-mechanics, problem, topic-6]
---
# Problem RB-35: Velocity field of a rigid body 2 (Spaceship)

## Statement

Of a spaceship floating in space we known [sic] that its center of mass $G$, located at $\mathbf{r}_0^G = \mathbf{0}$, has a velocity $\mathbf{v}_0^G = 8\mathbf{i} + 4\mathbf{j}$. A point $A$ on its solar array has $\mathbf{r}_0^A = -2\mathbf{i} + 4\mathbf{j}$ and $\mathbf{v}_0^A = 4\mathbf{i} + 2\mathbf{j} + 6\mathbf{k}$. Point $C$ on the rear side has $\mathbf{r}_0^C = -8\mathbf{i} + 2\mathbf{k}$ and $\mathbf{v}_0^C = 10\mathbf{i} - 6\mathbf{j} + 8\mathbf{k}$.

* **(a)** Is the data compatible with the rigid body constraint?
* **(b)** What is the minimal velocity that any point of the spacecraft has at that instant?

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a spaceship observed at one instant. Three of its points are tracked: the centre of mass $G$, a point $A$ on the solar array and a point $C$ on the rear side.
* **Fixed frame:** $S_0$, with origin $O$ and right-handed basis $\{\mathbf i, \mathbf j, \mathbf k\}$; at this instant $G$ is at the origin.
* **Body frame:** not needed. The problem is a snapshot written entirely in the fixed basis.
* **Degrees of freedom:** six for a free rigid body. The velocity field at one instant is fixed by the velocity of one point and the angular velocity, six scalars; the statement gives nine (three velocities), so three of them are redundant and must satisfy compatibility conditions.
* **Units:** the numbers of the statement are read in SI units, positions in m and velocities in m/s.

| Point | Position (m) | Velocity (m/s) |
| :--- | :--- | :--- |
| $G$ | $(0, 0, 0)$ | $(8, 4, 0)$ |
| $A$ | $(-2, 4, 0)$ | $(4, 2, 6)$ |
| $C$ | $(-8, 0, 2)$ | $(10, -6, 8)$ |

* **Plan:** part (a) has two levels. The equal-projection test on the three pairs of points is necessary; the data are compatible when, in addition, one single angular velocity reproduces both velocity differences. Part (b) uses that every body point shares the velocity component along the angular velocity, which is the smallest speed found in the body.

### Change of Basis, Position Vectors and Constraint Kinematics

No change of basis is needed. The relative positions and the velocity differences are built first.

![[attachments/EM-SOL/rb35-three-points.svg]]

> [!derivation] Relative positions and velocity differences
> **Law:** subtraction of vectors component by component in the fixed basis
> **Source:** Problems.pdf, p. 64; Notes.pdf, Eq. 9.3
>
> $$\begin{aligned}
> \mathbf{GA} &= (-2, 4, 0) - (0, 0, 0) = (-2, 4, 0) \quad &\text{(head minus tail)} \\
> \mathbf{GC} &= (-8, 0, 2) - (0, 0, 0) = (-8, 0, 2) \quad &\text{(head minus tail)} \\
> \mathbf{AC} &= (-8, 0, 2) - (-2, 4, 0) = (-6, -4, 2) \quad &\text{(head minus tail)} \\
> \mathbf v_0^A - \mathbf v_0^G &= (4, 2, 6) - (8, 4, 0) = (-4, -2, 6) \quad &\text{(component by component)} \\
> \mathbf v_0^C - \mathbf v_0^G &= (10, -6, 8) - (8, 4, 0) = (2, -10, 8) \quad &\text{(component by component)} \\
> \mathbf v_0^C - \mathbf v_0^A &= (10, -6, 8) - (4, 2, 6) = (6, -8, 2) \quad &\text{(component by component)}
> \end{aligned}$$
>
> $$\boxed{\mathbf{GA} = (-2, 4, 0),\quad \mathbf{GC} = (-8, 0, 2),\quad \mathbf{AC} = (-6, -4, 2)\ \ \mathrm m}$$
>
> **Units:** positions in $[\mathrm L]$ (m), velocity differences in $[\mathrm{L\,T^{-1}}]$ (m/s)
> **Meaning:** the three points are not collinear (the second and third vectors are not multiples of the first), so their velocities are enough to fix the whole velocity field.

#### Part (a): compatibility with the rigid body constraint

> [!derivation] Necessary test: equal projections on the three segments
> **Law:** the distance between two points of a rigid body is constant, so their velocity difference is perpendicular to the segment that joins them
> **Source:** Notes.pdf, Eq. 9.7; [Lecture 7, Slide 7]
>
> $$\begin{aligned}
> (\mathbf v_0^A - \mathbf v_0^G)\cdot\mathbf{GA} &= (-4)(-2) + (-2)(4) + (6)(0) \quad &\text{(scalar product, pair $G$, $A$)} \\
> &= 8 - 8 + 0 = 0 \quad &\text{(add)} \\
> (\mathbf v_0^C - \mathbf v_0^G)\cdot\mathbf{GC} &= (2)(-8) + (-10)(0) + (8)(2) \quad &\text{(scalar product, pair $G$, $C$)} \\
> &= -16 + 0 + 16 = 0 \quad &\text{(add)} \\
> (\mathbf v_0^C - \mathbf v_0^A)\cdot\mathbf{AC} &= (6)(-6) + (-8)(-4) + (2)(2) \quad &\text{(scalar product, pair $A$, $C$)} \\
> &= -36 + 32 + 4 = 0 \quad &\text{(add)}
> \end{aligned}$$
>
> $$\boxed{(\mathbf v_0^A - \mathbf v_0^G)\cdot\mathbf{GA} = 0,\qquad (\mathbf v_0^C - \mathbf v_0^G)\cdot\mathbf{GC} = 0,\qquad (\mathbf v_0^C - \mathbf v_0^A)\cdot\mathbf{AC} = 0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}][\mathrm L] = [\mathrm{L^2\,T^{-1}}]$ in every product
> **Meaning:** none of the three distances is changing at this instant. The data pass the test.

> [!derivation] Angular velocity from the pair G, A
> **Law:** velocity field of a rigid body, with the vector product expanded by its determinant
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.12; Notes.pdf, Eq. 1.31
>
> $$\begin{aligned}
> \mathbf v_0^A - \mathbf v_0^G &= \boldsymbol\omega\times\mathbf{GA} \quad &\text{(velocity field from $G$ to $A$)} \\
> \boldsymbol\omega\times\mathbf{GA} &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr \omega_x & \omega_y & \omega_z \cr -2 & 4 & 0 \end{vmatrix} \quad &\text{(determinant form)} \\
> &= \mathbf i\,(\omega_y\cdot 0 - \omega_z\cdot 4) - \mathbf j\,(\omega_x\cdot 0 - \omega_z\cdot(-2)) + \mathbf k\,(\omega_x\cdot 4 - \omega_y\cdot(-2)) \quad &\text{(expand along the first row)} \\
> &= -4\omega_z\,\mathbf i - 2\omega_z\,\mathbf j + (4\omega_x + 2\omega_y)\,\mathbf k \quad &\text{(carry out the products)} \\
> -4\omega_z &= -4 \quad &\text{(components along $\mathbf i$)} \\
> -2\omega_z &= -2 \quad &\text{(components along $\mathbf j$: the same condition, already satisfied)} \\
> 4\omega_x + 2\omega_y &= 6 \quad &\text{(components along $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\omega_z = 1,\qquad 4\omega_x + 2\omega_y = 6}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}] = [\mathrm{T^{-1}}][\mathrm L]$, components of the angular velocity in rad/s
> **Meaning:** one pair of points gives only two independent conditions, because a rotation about the line that joins them is invisible to both. The first two components agree with each other, which is the equal-projection test seen again.

> [!derivation] Angular velocity from the pair G, C and compatibility
> **Law:** velocity field of a rigid body; the same angular velocity must hold for every pair
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.13; [Lecture 7, Slide 7]
>
> $$\begin{aligned}
> \boldsymbol\omega\times\mathbf{GC} &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr \omega_x & \omega_y & \omega_z \cr -8 & 0 & 2 \end{vmatrix} \quad &\text{(determinant form)} \\
> &= \mathbf i\,(\omega_y\cdot 2 - \omega_z\cdot 0) - \mathbf j\,(\omega_x\cdot 2 - \omega_z\cdot(-8)) + \mathbf k\,(\omega_x\cdot 0 - \omega_y\cdot(-8)) \quad &\text{(expand along the first row)} \\
> &= 2\omega_y\,\mathbf i - (2\omega_x + 8\omega_z)\,\mathbf j + 8\omega_y\,\mathbf k \quad &\text{(carry out the products)} \\
> 2\omega_y &= 2 \quad &\text{(components along $\mathbf i$ of the difference $(2, -10, 8)$)} \\
> 8\omega_y &= 8 \quad &\text{(components along $\mathbf k$: the same condition)} \\
> \omega_y &= 1 \quad &\text{(from either of the two)} \\
> -(2\omega_x + 8\cdot 1) &= -10 \quad &\text{(components along $\mathbf j$, with $\omega_z$ of the previous box)} \\
> \omega_x &= 1 \quad &\text{(solve)} \\
> 4(1) + 2(1) &= 6 \quad &\text{(the remaining condition of the pair $G$, $A$ is satisfied)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega = \mathbf i + \mathbf j + \mathbf k\ \ \mathrm{rad/s},\qquad \omega^2 = 3\ \mathrm{rad^2/s^2}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]/[\mathrm L] = [\mathrm{T^{-1}}]$
> **Meaning:** the six scalar equations of the two pairs have one common solution, so the nine measured components describe a rigid motion: the data are compatible.

#### Part (b): minimum speed

![[attachments/EM-SOL/rb35-parallel-perpendicular.svg]]

> [!derivation] The velocity component along the angular velocity is common to all points
> **Law:** velocity field dot-multiplied by the angular velocity; Pythagoras on the parallel and perpendicular parts
> **Source:** Notes.pdf, Eq. 9.5; Notes.pdf, Eq. 9.6; Notes.pdf, Eq. 9.11; [Lecture 7, Slide 9]
>
> For any body point $P$:
>
> $$\begin{aligned}
> \mathbf v_0^P &= \mathbf v_0^G + \boldsymbol\omega\times\mathbf{GP} \quad &\text{(velocity field from $G$ to $P$)} \\
> \mathbf v_0^P\cdot\boldsymbol\omega &= \mathbf v_0^G\cdot\boldsymbol\omega + (\boldsymbol\omega\times\mathbf{GP})\cdot\boldsymbol\omega \quad &\text{(dot-multiply by the angular velocity)} \\
> &= \mathbf v_0^G\cdot\boldsymbol\omega \quad &\text{(a vector product is perpendicular to its factors)} \\
> \lvert\mathbf v_0^P\rvert^2 &= v_{0\parallel}^2 + \lvert\mathbf v_{0\perp}^P\rvert^2 \quad &\text{(right triangle: the parallel and perpendicular parts are the legs, the velocity is the hypotenuse)} \\
> &\geq v_{0\parallel}^2 \quad &\text{(the squared perpendicular part cannot be negative)} \\
> v_{0\parallel} &= \frac{\mathbf v_0^G\cdot\boldsymbol\omega}{\omega} \quad &\text{(component along the unit vector of the angular velocity)} \\
> &= \frac{(8)(1) + (4)(1) + (0)(1)}{\sqrt3} \quad &\text{(data and the previous box)} \\
> &= \frac{12}{\sqrt3} = 4\sqrt3 \quad &\text{(multiply numerator and denominator by $\sqrt3$)}
> \end{aligned}$$
>
> $$\boxed{v_{\min} = v_{0\parallel} = 4\sqrt3\ \mathrm{m/s} \approx 6.93\ \mathrm{m/s},\qquad \mathbf v_{0\parallel} = 4\,\mathbf i + 4\,\mathbf j + 4\,\mathbf k\ \ \mathrm{m/s}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}][\mathrm{T^{-1}}]/[\mathrm{T^{-1}}] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** no point of the spacecraft moves slower than about 6.93 m/s. The minimum is reached where the perpendicular part vanishes, that is, on the instantaneous axis of rotation and slip; the motion is a screw motion about that axis.

> [!derivation] Where the minimum is reached: a point of the instantaneous axis
> **Law:** foot of the perpendicular from $G$ to the axis
> **Source:** Notes.pdf, Eq. 9.10; Notes.pdf, Eq. 9.11
>
> $$\begin{aligned}
> \mathbf{GI} &= \frac{\boldsymbol\omega\times\mathbf v_0^G}{\omega^2} \quad &\text{(Eq. 9.10, obtained by cross-multiplying the velocity field by the angular velocity)} \\
> \boldsymbol\omega\times\mathbf v_0^G &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr 1 & 1 & 1 \cr 8 & 4 & 0 \end{vmatrix} \quad &\text{(determinant form)} \\
> &= \mathbf i\,(1\cdot 0 - 1\cdot 4) - \mathbf j\,(1\cdot 0 - 1\cdot 8) + \mathbf k\,(1\cdot 4 - 1\cdot 8) \quad &\text{(expand along the first row)} \\
> &= -4\,\mathbf i + 8\,\mathbf j - 4\,\mathbf k \quad &\text{(carry out the products)} \\
> \mathbf{GI} &= \frac13\,(-4\,\mathbf i + 8\,\mathbf j - 4\,\mathbf k) \quad &\text{(divide by the squared modulus, 3)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^I = -\frac43\,\mathbf i + \frac83\,\mathbf j - \frac43\,\mathbf k\ \ \mathrm m,\qquad \text{axis: } \mathbf r = \mathbf r_0^I + \lambda\,(\mathbf i + \mathbf j + \mathbf k)}$$
>
> **Units:** $[\mathrm{T^{-1}}][\mathrm{L\,T^{-1}}]/[\mathrm{T^{-2}}] = [\mathrm L]$
> **Meaning:** the points of this line (which may lie outside the hull) are the ones that move at the minimum speed, along the line itself.

### Center of Mass and Inertia Tensor

This section does not apply: the centre of mass enters only as a tracked point, and no mass property is needed for the velocity field.

### Linear Momentum, Angular Momentum and Kinetic Energy

This section does not apply: no momentum or energy is asked for.

### Free-Body Diagram and Equations of Motion

This section does not apply: the problem is a kinematic snapshot with no forces.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Compatibility | Yes. The three pairs satisfy the equal-projection condition and one angular velocity, $(1, 1, 1)$ rad/s, reproduces both velocity differences |
| (b) Minimum speed | $4\sqrt3 \approx 6.93$ m/s, the slip speed, reached on the instantaneous axis through $\left(-\tfrac43, \tfrac83, -\tfrac43\right)$ m with direction $(1, 1, 1)$ |

`Problems.pdf` prints no answer for this problem, so the result is checked by substitution and with limiting cases.

> [!derivation] Check: velocity of the point I
> **Law:** velocity field from $G$ to $I$ with the values found
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.11
>
> $$\begin{aligned}
> \boldsymbol\omega\times\mathbf{GI} &= \frac13\begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr 1 & 1 & 1 \cr -4 & 8 & -4 \end{vmatrix} \quad &\text{(determinant form, common factor taken out)} \\
> &= \frac13\left[\mathbf i\,(1\cdot(-4) - 1\cdot 8) - \mathbf j\,(1\cdot(-4) - 1\cdot(-4)) + \mathbf k\,(1\cdot 8 - 1\cdot(-4))\right] \quad &\text{(expand along the first row)} \\
> &= \frac13\,(-12\,\mathbf i + 0\,\mathbf j + 12\,\mathbf k) = -4\,\mathbf i + 4\,\mathbf k \quad &\text{(carry out the products and divide)} \\
> \mathbf v_0^I &= (8\,\mathbf i + 4\,\mathbf j) + (-4\,\mathbf i + 4\,\mathbf k) \quad &\text{(velocity of $G$ plus the product above)} \\
> &= 4\,\mathbf i + 4\,\mathbf j + 4\,\mathbf k \quad &\text{(add component by component)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^I = 4\,(\mathbf i + \mathbf j + \mathbf k)\ \ \mathrm{m/s} = \mathbf v_{0\parallel}}$$
>
> **Units:** $[\mathrm{T^{-1}}][\mathrm L] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the velocity of $I$ is parallel to the angular velocity and has modulus $4\sqrt3$ m/s, the minimum found in part (b).

**Limiting cases and consistency:**

* **Comparison with the measured points.** The speeds of $G$, $A$ and $C$ are about 8.94, 7.48 and 14.14 m/s, all above the minimum of 6.93 m/s, as they must be.
* **Same slip speed from the other points.** The scalar products of the velocities of $A$ and $C$ with the angular velocity are 12 and 12 (4 + 2 + 6 and 10 − 6 + 8), equal to that of $G$.
* **If the scalar product of the velocity of $G$ with the angular velocity were zero,** the minimum speed would be zero: the motion would be a pure rotation and the points of the axis would be at rest.
* **If one measured component were changed** (for example the third component of the velocity of $C$), the two conditions that fix the second component of the angular velocity would disagree and no angular velocity would exist: the object would not be moving as a rigid body.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Velocity field of the spaceship (RB-35)", "intro": "The statement has no Euler angles: the yaw, pitch and roll rates about k0, j1 and i2 are set to the components of the angular velocity found, ω = (1, 1, 1) rad/s, so at zero angles the view is the solution. G is at O and Q is the point A of the solar array; the box only marks the body. The arrows v_G, v_A and v_C are the data (scaled by 0.3); the arrow v at A is ω × GA, equal to v_A − v_G. The dashed axis is drawn through G; the axis of rotation and slip is parallel to it through the tip I of the blue arrow GI, where the speed is the minimum.", "params": {"sequence": "321", "shape": "box", "a": 3, "b": 1.5, "c": 0.5, "psidot": 1, "thetadot": 1, "phidot": 1, "px": -2, "py": 4, "pz": 0, "extent": 6, "vGx": 8, "vGy": 4, "vGz": 0, "Ax": -2, "Ay": 4, "Az": 0, "vAx": 4, "vAy": 2, "vAz": 6, "Cx": -8, "Cy": 0, "Cz": 2, "vCx": 10, "vCy": -6, "vCz": 8}, "defaults": {"psi": 0, "theta": 0, "phi": 0}, "view": "top", "readouts": [{"label": "(v_A − v_G) · GA (zero: rigid)", "expr": "(vAx - vGx)*Ax + (vAy - vGy)*Ay + (vAz - vGz)*Az", "unit": "m²/s", "digits": 3}, {"label": "(v_C − v_G) · GC (zero: rigid)", "expr": "(vCx - vGx)*Cx + (vCy - vGy)*Cy + (vCz - vGz)*Cz", "unit": "m²/s", "digits": 3}, {"label": "(v_C − v_A) · AC (zero: rigid)", "expr": "(vCx - vAx)*(Cx - Ax) + (vCy - vAy)*(Cy - Ay) + (vCz - vAz)*(Cz - Az)", "unit": "m²/s", "digits": 3}, {"label": "|ω| = √(ω_x² + ω_y² + ω_z²)", "expr": "sqrt(wx^2 + wy^2 + wz^2)", "unit": "rad/s", "digits": 3}, {"label": "Minimum speed v_min = v_G · ω / |ω|", "expr": "(vGx*wx + vGy*wy + vGz*wz)/w", "unit": "m/s", "digits": 3}, {"label": "x of I, (ω × v_G)_x / ω²", "expr": "(wy*vGz - wz*vGy)/w^2", "unit": "m", "digits": 4}, {"label": "y of I, (ω × v_G)_y / ω²", "expr": "(wz*vGx - wx*vGz)/w^2", "unit": "m", "digits": 4}, {"label": "z of I, (ω × v_G)_z / ω²", "expr": "(wx*vGy - wy*vGx)/w^2", "unit": "m", "digits": 4}], "vectors": [{"label": "v_G", "at": ["0", "0", "0"], "comp": ["vGx", "vGy", "vGz"], "scale": 0.3, "cls": "m3-acc"}, {"label": "v_A", "at": ["Ax", "Ay", "Az"], "comp": ["vAx", "vAy", "vAz"], "scale": 0.3, "cls": "m3-acc"}, {"label": "v_C", "at": ["Cx", "Cy", "Cz"], "comp": ["vCx", "vCy", "vCz"], "scale": 0.3, "cls": "m3-acc"}, {"label": "GI", "at": ["0", "0", "0"], "comp": ["(wy*vGz - wz*vGy)/w^2", "(wz*vGx - wx*vGz)/w^2", "(wx*vGy - wy*vGx)/w^2"], "scale": 1, "cls": "m3-b1"}]}

---

