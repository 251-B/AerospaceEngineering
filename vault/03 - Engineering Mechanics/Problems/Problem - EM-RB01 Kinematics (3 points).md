---
type: problem
subject: Engineering Mechanics
unit: 6
id: rb-01
title: "Problem RB-01: Kinematics (3 points)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-01: Kinematics (3 points)"
heading_solution: "Problem RB-01: Kinematics (3 points)"
tags: [engineering-mechanics, problem, topic-6]
---
# Problem RB-01: Kinematics (3 points)

## Statement

A rigid body moves with respect to a reference frame $Oxyz$. At a given instant, the velocity of the point $A(a, 0, 0)$ is $v_0\mathbf{j}$, the velocity of a point $B(0, a, 0)$ of the rigid body is $v_0(\mathbf{j} + \mathbf{k})$ and the velocity of a third point of the rigid body, $C(0, 0, a)$, is $v_0(\mathbf{i} + \mathbf{j} + \mathbf{k})$. Where is the instantaneous axis of rotation? Does the body have a slip velocity at this instant? Compute also the angular velocity of the rigid body at this instant. Find the minimum velocity of all points of the rigid body.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** one rigid body observed at a single instant. The velocities of three of its points, each on one coordinate axis at the same distance $a$ from the origin, are known.
* **Fixed frame:** $S_0$ is the frame $Oxyz$ of the statement, with origin $O$ and right-handed basis $\{\mathbf i, \mathbf j, \mathbf k\}$.
* **Body frame:** not needed; every vector is written in the fixed basis at the given instant.
* **Degrees of freedom:** six for a free rigid body. The nine velocity components of the statement contain three redundant data, which must satisfy the rigidity conditions.

| Point | Position | Velocity | SI units |
| :--- | :--- | :--- | :--- |
| $A$ | $(a, 0, 0)$ | $v_0\,(0, 1, 0)$ | m, m/s |
| $B$ | $(0, a, 0)$ | $v_0\,(0, 1, 1)$ | m, m/s |
| $C$ | $(0, 0, a)$ | $v_0\,(1, 1, 1)$ | m, m/s |

* **Unknowns:** the angular velocity of the body, its slip velocity (if any), the instantaneous axis, and the minimum speed among all body points.

### Change of Basis, Position Vectors and Constraint Kinematics

No change of basis is needed. The figure shows the three points, their velocities and the triangle they form.

![[attachments/EM-SOL/rb01-three-points.svg]]

> [!derivation] Relative positions and velocity differences
> **Law:** subtraction of vectors component by component in the fixed basis
> **Source:** Problems.pdf, p. 37; Notes.pdf, Eq. 9.3
>
> $$\begin{aligned}
> \mathbf{AB} &= (0, a, 0) - (a, 0, 0) = (-a, a, 0) \quad &\text{(head minus tail)} \\
> \mathbf{AC} &= (0, 0, a) - (a, 0, 0) = (-a, 0, a) \quad &\text{(head minus tail)} \\
> \mathbf{BC} &= (0, 0, a) - (0, a, 0) = (0, -a, a) \quad &\text{(head minus tail)} \\
> \mathbf v_0^B - \mathbf v_0^A &= v_0\,(0, 1, 1) - v_0\,(0, 1, 0) = v_0\,(0, 0, 1) \quad &\text{(component by component)} \\
> \mathbf v_0^C - \mathbf v_0^A &= v_0\,(1, 1, 1) - v_0\,(0, 1, 0) = v_0\,(1, 0, 1) \quad &\text{(component by component)} \\
> \mathbf v_0^C - \mathbf v_0^B &= v_0\,(1, 1, 1) - v_0\,(0, 1, 1) = v_0\,(1, 0, 0) \quad &\text{(component by component)}
> \end{aligned}$$
>
> $$\boxed{\mathbf{AB} = a\,(-1, 1, 0),\qquad \mathbf{AC} = a\,(-1, 0, 1),\qquad \mathbf{BC} = a\,(0, -1, 1)}$$
>
> **Units:** positions in $[\mathrm L]$, velocity differences in $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the three points are the vertices of an equilateral triangle of side $a\sqrt2$; they are not collinear, so their velocities fix the field.

> [!derivation] Rigidity test on the three sides
> **Law:** equal projections of the velocities of two body points on the segment that joins them
> **Source:** Notes.pdf, Eq. 9.7; [Lecture 7, Slide 7]
>
> $$\begin{aligned}
> (\mathbf v_0^B - \mathbf v_0^A)\cdot\mathbf{AB} &= v_0 a\,[(0)(-1) + (0)(1) + (1)(0)] = 0 \quad &\text{(side $AB$)} \\
> (\mathbf v_0^C - \mathbf v_0^A)\cdot\mathbf{AC} &= v_0 a\,[(1)(-1) + (0)(0) + (1)(1)] = 0 \quad &\text{(side $AC$)} \\
> (\mathbf v_0^C - \mathbf v_0^B)\cdot\mathbf{BC} &= v_0 a\,[(1)(0) + (0)(-1) + (0)(1)] = 0 \quad &\text{(side $BC$)}
> \end{aligned}$$
>
> $$\boxed{(\mathbf v_0^B - \mathbf v_0^A)\cdot\mathbf{AB} = (\mathbf v_0^C - \mathbf v_0^A)\cdot\mathbf{AC} = (\mathbf v_0^C - \mathbf v_0^B)\cdot\mathbf{BC} = 0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}][\mathrm L] = [\mathrm{L^2\,T^{-1}}]$
> **Meaning:** the three sides of the triangle keep their length, so the data can belong to a rigid body.

> [!derivation] Angular velocity from the pairs A, B and A, C
> **Law:** velocity field of a rigid body, with the vector products expanded by their determinants
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.12; Notes.pdf, Eq. 9.13; Notes.pdf, Eq. 1.31
>
> $$\begin{aligned}
> \boldsymbol\omega\times\mathbf{AB} &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr \omega_x & \omega_y & \omega_z \cr -a & a & 0 \end{vmatrix} \quad &\text{(determinant form)} \\
> &= \mathbf i\,(\omega_y\cdot 0 - \omega_z a) - \mathbf j\,(\omega_x\cdot 0 + \omega_z a) + \mathbf k\,(\omega_x a + \omega_y a) \quad &\text{(expand along the first row)} \\
> &= -a\omega_z\,\mathbf i - a\omega_z\,\mathbf j + a(\omega_x + \omega_y)\,\mathbf k \quad &\text{(carry out the products)} \\
> -a\omega_z &= 0,\quad a(\omega_x + \omega_y) = v_0 \quad &\text{(equate to $v_0\,\mathbf k$, the difference for the pair $A$, $B$)} \\
> \boldsymbol\omega\times\mathbf{AC} &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr \omega_x & \omega_y & \omega_z \cr -a & 0 & a \end{vmatrix} \quad &\text{(determinant form)} \\
> &= \mathbf i\,(\omega_y a - \omega_z\cdot 0) - \mathbf j\,(\omega_x a + \omega_z a) + \mathbf k\,(\omega_x\cdot 0 + \omega_y a) \quad &\text{(expand along the first row)} \\
> &= a\omega_y\,\mathbf i - a(\omega_x + \omega_z)\,\mathbf j + a\omega_y\,\mathbf k \quad &\text{(carry out the products)} \\
> a\omega_y &= v_0,\quad -a(\omega_x + \omega_z) = 0 \quad &\text{(equate to $v_0\,(\mathbf i + \mathbf k)$, the difference for the pair $A$, $C$)} \\
> \omega_z &= 0,\quad \omega_y = \frac{v_0}{a},\quad \omega_x = -\omega_z = 0 \quad &\text{(solve the four conditions)} \\
> a\left(0 + \frac{v_0}{a}\right) &= v_0 \quad &\text{(the remaining condition of the pair $A$, $B$ is satisfied)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega = \frac{v_0}{a}\,\mathbf j}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]/[\mathrm L] = [\mathrm{T^{-1}}]$
> **Meaning:** the body turns about a direction parallel to the second axis, counterclockwise when seen from the positive end of that axis, at the rate $v_0/a$.

![[attachments/EM-SOL/rb01-view-along-omega.svg]]

> [!derivation] Slip velocity and minimum speed
> **Law:** the velocity component along the angular velocity is common to all body points and is the smallest speed in the body
> **Source:** Notes.pdf, Eq. 9.5; Notes.pdf, Eq. 9.6; Notes.pdf, Eq. 9.11; [Lecture 7, Slide 9]
>
> For any body point $P$:
>
> $$\begin{aligned}
> \mathbf e_\omega &= \frac{\boldsymbol\omega}{\omega} = \mathbf j \quad &\text{(unit vector of the angular velocity)} \\
> v_{0\parallel} &= \mathbf v_0^A\cdot\mathbf e_\omega = v_0\,[(0)(0) + (1)(1) + (0)(0)] = v_0 \quad &\text{(component of the velocity of $A$ along it)} \\
> \mathbf v_0^B\cdot\mathbf e_\omega &= v_0,\quad \mathbf v_0^C\cdot\mathbf e_\omega = v_0 \quad &\text{(second components of the data: the same value, as Eq. 9.5 requires)} \\
> \lvert\mathbf v_0^P\rvert^2 &= v_{0\parallel}^2 + \lvert\mathbf v_{0\perp}^P\rvert^2 \geq v_{0\parallel}^2 \quad &\text{(right triangle with the parallel and perpendicular parts as legs)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_{0\parallel} = v_0\,\mathbf j \neq \mathbf 0,\qquad v_{\min} = v_0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the body does have a slip velocity: it advances along the direction of its angular velocity while it turns, so the motion is a screw motion and there is an instantaneous axis of rotation and slip, not of pure rotation. No body point moves slower than $v_0$.

> [!derivation] Position of the instantaneous axis
> **Law:** foot of the perpendicular from $A$ to the axis, obtained by cross-multiplying the velocity field by the angular velocity
> **Source:** Notes.pdf, Eq. 9.9; Notes.pdf, Eq. 9.10; Notes.pdf, Eq. 9.11
>
> $$\begin{aligned}
> \mathbf{AI} &= \frac{\boldsymbol\omega\times\mathbf v_0^A}{\omega^2} \quad &\text{(Eq. 9.10)} \\
> \boldsymbol\omega\times\mathbf v_0^A &= \frac{v_0}{a}\,\mathbf j\times v_0\,\mathbf j \quad &\text{(values found and data)} \\
> &= \mathbf 0 \quad &\text{(the vector product of parallel vectors vanishes)} \\
> \mathbf{AI} &= \mathbf 0 \quad &\text{(so the foot $I$ is the point $A$ itself)}
> \end{aligned}$$
>
> $$\boxed{\text{axis: } \mathbf r = a\,\mathbf i + \lambda\,\mathbf j \quad (\text{the line through } A \text{ parallel to } \mathbf j)}$$
>
> **Units:** $[\mathrm{T^{-1}}][\mathrm{L\,T^{-1}}]/[\mathrm{T^{-2}}] = [\mathrm L]$
> **Meaning:** the velocity of $A$ is already parallel to the angular velocity, so $A$ has no perpendicular part and lies on the axis. The axis is the line through $A$ parallel to the second coordinate axis.

### Center of Mass and Inertia Tensor

This section does not apply: the problem is purely kinematic.

### Linear Momentum, Angular Momentum and Kinetic Energy

This section does not apply: no momentum or energy is asked for.

### Free-Body Diagram and Equations of Motion

This section does not apply: the statement gives the motion at one instant and no forces.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| Instantaneous axis | The line through $A$ with the direction of $\mathbf j$ |
| Slip velocity | Yes: $v_0\,\mathbf j$, so the axis is one of rotation and slip (screw motion) |
| Angular velocity | $(v_0/a)\,\mathbf j$ |
| Minimum speed | $v_0$, reached at the points of the axis (for example $A$) |

**Check against the official key:** the key (Problems.pdf, p. 77) prints a minimum speed $v_0$, the angular velocity $(v_0/a)\,\mathbf j$ and the axis as the line with the direction of $\mathbf j$ that passes through $A$. The three coincide with the results above.

> [!derivation] Check: the field found returns the three given velocities
> **Law:** velocity field from $A$ with the angular velocity found
> **Source:** Notes.pdf, Eq. 9.3
>
> $$\begin{aligned}
> \mathbf v_0^B &= v_0\,\mathbf j + \frac{v_0}{a}\,\mathbf j\times(-a\,\mathbf i + a\,\mathbf j) \quad &\text{(field from $A$ to $B$)} \\
> &= v_0\,\mathbf j - v_0\,(\mathbf j\times\mathbf i) \quad &\text{(the product of $\mathbf j$ with itself is zero)} \\
> &= v_0\,\mathbf j + v_0\,\mathbf k \quad &\text{(right-handed basis: $\mathbf j\times\mathbf i$ is $-\mathbf k$)} \\
> \mathbf v_0^C &= v_0\,\mathbf j + \frac{v_0}{a}\,\mathbf j\times(-a\,\mathbf i + a\,\mathbf k) \quad &\text{(field from $A$ to $C$)} \\
> &= v_0\,\mathbf j + v_0\,\mathbf k + v_0\,\mathbf i \quad &\text{($\mathbf j\times\mathbf i$ is $-\mathbf k$ and $\mathbf j\times\mathbf k$ is $\mathbf i$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^B = v_0\,(\mathbf j + \mathbf k),\qquad \mathbf v_0^C = v_0\,(\mathbf i + \mathbf j + \mathbf k)}$$
>
> **Units:** $[\mathrm{T^{-1}}][\mathrm L] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** both are the velocities of the statement, so the angular velocity is the only one compatible with the data.

**Limiting cases and consistency:**

* **Speeds against distances to the axis.** $B$ and $C$ are at the distances $a$ and $a\sqrt2$ from the axis; their perpendicular speeds, $v_0$ and $v_0\sqrt2$, are the angular speed times those distances.
* **Without the common second component.** If the three given velocities had no component along $\mathbf j$, the differences between them, and therefore the angular velocity, would be the same, and the same axis would be one of pure rotation with $A$ at rest.
* **Dimensions.** The angular velocity is a speed divided by a length, in rad/s.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Velocity field from three points (RB-01)", "intro": "Unit values: a = 1 m, v0 = 1 m/s. The statement has no Euler angles: the pitch rate about j1 is set to the angular velocity found, ω = (v0/a) j, so at zero angles the view is the solution. The sphere only marks the body. The arrows v_A and v_B are the data (scaled by 0.5); v_C = v0 (1, 1, 1) lies along the line of sight of the isometric view and is not drawn; Q is the point C, and its arrow v is only the rotation part ω × OC. The dashed axis is drawn through O; the axis of rotation and slip is the line through A parallel to j (arrow axis).", "params": {"sequence": "321", "shape": "sphere", "R": 0.6, "psidot": 0, "thetadot": 1, "phidot": 0, "px": 0, "py": 0, "pz": 1, "extent": 1.0, "a": 1, "v0": 1}, "defaults": {"psi": 0, "theta": 0, "phi": 0}, "readouts": [{"label": "ω_y = v0 / a (a = 1 m, v0 = 1 m/s)", "expr": "v0/a", "unit": "rad/s", "digits": 3}, {"label": "Slip speed v_A · ω / |ω| = v_min", "expr": "(v0*wy)/w", "unit": "m/s", "digits": 3}, {"label": "|AI| = |ω × v_A| / ω² (zero: the axis passes through A)", "expr": "sqrt((wz*v0)^2 + (wx*v0)^2)/w^2", "unit": "m", "digits": 3}, {"label": "Perpendicular speed of C, ω a √2", "expr": "w*a*sqrt(2)", "unit": "m/s", "digits": 3}], "vectors": [{"label": "v_A", "at": ["a", "0", "0"], "comp": ["0", "v0", "0"], "scale": 0.5, "cls": "m3-acc"}, {"label": "v_B", "at": ["0", "a", "0"], "comp": ["0", "v0", "v0"], "scale": 0.5, "cls": "m3-acc"}, {"label": "axis", "at": ["a", "0", "0"], "comp": ["wx", "wy", "wz"], "scale": 0.6, "cls": "m3-w"}]}

---

