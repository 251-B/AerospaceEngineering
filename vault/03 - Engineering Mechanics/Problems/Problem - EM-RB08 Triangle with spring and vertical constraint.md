---
type: problem
subject: Engineering Mechanics
unit: 7
id: rb-08
title: "Problem RB-08: Triangle with spring and vertical constraint"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-08: Triangle with spring and vertical constraint"
heading_solution: "Problem RB-08: Triangle with spring and vertical constraint"
tags: [engineering-mechanics, problem, topic-7]
---
# Problem RB-08: Triangle with spring and vertical constraint

## Statement

The planar equilateral triangle has side length $a$ and uniform mass $m$. It moves in the vertical plane $Oxy$ of the inertial frame $S_0 : \{O, B_0\}$ with $B_0 : \{\boldsymbol{i}, \boldsymbol{j}, \boldsymbol{k}\}$. The vertex $A$ of the triangle is connect [sic] to $O$ by a spring with constant $k$ and zero nominal length. The center of mass $G$ of the triangle is constrained to move along the vertical line $x = 2a$ without friction.

* **(a)** Determine the position of $G$ with respect to the coordinate system $x_1y_1$.
* **(b)** Determine the moment of inertia with respect to point $G$.
* **(c)** Write down the equations of motion for the triangle.
* **(d)** At time $t = 0$, the side $BC$ of the triangle coincides with the axis $Ox$, the vertex $A$ is on the line $x = 2a$ with $y > 0$, and the velocity of $A$ is $\boldsymbol{v}_0^A = u_0\boldsymbol{i} + v_0\boldsymbol{j}$.
  * **i.** Obtain the required initial conditions for the equations of the motion.
  * **ii.** Determine also the instantaneous axis of rotation at $t = 0$.
* **(e)** Now, we consider a different situation. The triangle is in the equilibrium position and at rest, with the orientation $\theta = \pi/4$. Determine the value of the spring constant $k$, the position of $G$, and the reaction force.
* **(f)** In the equilibrium position computed before, we now fix the position of $G$ and apply a small perturbation to the orientation of the triangle, such that $\theta = \pi/4 + \phi$ and $\phi \ll 1$. Determine the oscillation frequency of the triangle with respect to the equilibrium position.

![[attachments/EM/T7-RB08-figure.png]]
*Figure: Equilateral triangle with vertices $A$, $B$, $C$ and centre $G$ in its body frame and with the frame $x_1y_1$ (left), and the triangle in the vertical plane with the spring $k$ from $O$, the vertical line $x = 2a$, the angle $\theta$ and the gravity $g$ (right). Source: Problems.pdf, p. 42.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous equilateral triangular plate $ABC$ of side $a$ and mass $m$, moving in the vertical plane $Oxy$. The vertex $A$ is tied to $O$ by a spring of stiffness $k$ and zero natural length; the centre of mass $G$ slides without friction along the vertical line through the point at abscissa $2a$. Gravity acts along $-\mathbf j$ (read from the figure).
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$, $\mathbf i$ horizontal to the right, $\mathbf j$ vertical upwards, $\mathbf k$ out of the paper (⊙). It is inertial.
* **Body frames:** $S_B\{G; \mathbf i_B, \mathbf j_B, \mathbf k\}$, with $\mathbf j_B$ along the axis of symmetry from $G$ towards $A$ and $\mathbf i_B$ parallel to $BC$, from $B$ towards $C$; and the frame $x_1y_1$ of the left figure (unit vectors $\mathbf i_1$, $\mathbf j_1$), parallel to it, with origin at the midpoint $M$ of $BC$ (read from the figure: $Mx_1$ along $BC$, $My_1$ through $A$).
* **Coordinates:** the height $y_G$ of $G$ and the angle $\theta$ from $\mathbf i$ to $\mathbf i_B$, positive counterclockwise about $\mathbf k$ (the figure draws it between $OX$ and the line of $GX_B$).
* **Degrees of freedom:** a rigid body in plane motion has three (two coordinates of $G$ and one angle); the guide fixes the abscissa of $G$, which leaves two, $y_G$ and $\theta$.
* **Unknowns of the dynamics:** $y_G(t)$, $\theta(t)$ and the guide reaction $R$ (a force along $\mathbf i$, because a smooth guide cannot push along its own direction). Three scalar equations are needed: the two components of the force equation and the component along $\mathbf k$ of the moment equation.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Side of the triangle | $a$ | m |
| Mass, homogeneous | $m$ | kg |
| Spring stiffness, zero natural length, from $O$ to $A$ | $k$ | N/m |
| Gravity | $g$, along $-\mathbf j$ | m/s$^2$ |
| Guide of $G$ | vertical line at abscissa $2a$, smooth | m |
| Initial velocity of $A$ (part d) | $u_0\,\mathbf i + v_0\,\mathbf j$ | m/s |
| Equilibrium angle (part e) | $\pi/4$ | rad |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb08-rotation.svg]]

> [!derivation] Body basis: rotation about k by the angle theta
> **Law:** simple rotation about the third axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 1.15; [Lecture 7, Slide 12]
>
> View of the plane of motion with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right and $\mathbf j$ up; positive $\theta$ is counterclockwise.
>
> $$\begin{aligned}
> \mathbf i_B &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{(right triangle with hypotenuse 1: adjacent leg along $\mathbf i$, opposite leg along $\mathbf j$)} \\
> \mathbf j_B &= -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{($\mathbf j$ turned counterclockwise about $\mathbf k$, out of the paper, leans to negative $\mathbf i$)} \\
> [{}_0R_B] &= \begin{bmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_B] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_B][{}_0R_B]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{B0} &= \dot\theta\,\mathbf k, \qquad \boldsymbol\alpha_{B0} = \ddot\theta\,\mathbf k \quad &\text{(single rotation about the fixed axis $\mathbf k$; product rule with $\dot{\mathbf k} = \mathbf 0$)} \\
> \dot{\mathbf i}_B &= \boldsymbol\omega_{B0}\times\mathbf i_B = \dot\theta\,\mathbf j_B, \qquad \dot{\mathbf j}_B = \boldsymbol\omega_{B0}\times\mathbf j_B = -\dot\theta\,\mathbf i_B \quad &\text{(Poisson: $\mathbf k\times\mathbf i_B = \mathbf j_B$, $\mathbf k\times\mathbf j_B = -\mathbf i_B$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \qquad \mathbf j_B = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j, \qquad \boldsymbol\omega_{B0} = \dot\theta\,\mathbf k}$$
>
> **Units:** the matrix is dimensionless; $\boldsymbol\omega_{B0}$ in $[\mathrm{T^{-1}}]$
> **Meaning:** for $\theta$ equal to zero the side $BC$ is horizontal and $A$ is above it; for $\theta$ equal to $\pi/4$, as in the figure, $A$ is up and to the left of $G$.

#### Geometry of the triangle

![[attachments/EM-SOL/rb08-body-frame.svg]]

> [!derivation] Height of the triangle and distance from G to A
> **Law:** Pythagoras in the right triangle formed by half the base, the height and one side
> **Source:** Problems.pdf, p. 42; Notes.pdf, Eq. 10.8
>
> The triangle $MCA$ has its right angle at $M$: hypotenuse $AC$ of length $a$, leg $MC$ of length $a/2$, leg $MA$ equal to the height $h$.
>
> $$\begin{aligned}
> h^2 + \left(\frac a2\right)^2 &= a^2 \quad &\text{(Pythagoras in the triangle $MCA$)} \\
> h &= \sqrt{a^2 - \frac{a^2}{4}} = \frac{\sqrt3}{2}\,a \quad &\text{(positive root)} \\
> \mathbf r_M^G &= \frac{\sqrt3}{6}\,a\,\mathbf j_B \quad &\text{(centre of mass at one third of the height: part (a), Center of mass section)} \\
> \mathbf r_G^A &= \mathbf r_M^A - \mathbf r_M^G = \left(\frac{\sqrt3}{2} - \frac{\sqrt3}{6}\right)a\,\mathbf j_B = \frac{\sqrt3}{3}\,a\,\mathbf j_B \quad &\text{(A at the top of the height)}
> \end{aligned}$$
>
> $$\boxed{h = \frac{\sqrt3}{2}\,a, \qquad \mathbf r_G^A = \frac{a}{\sqrt3}\,\mathbf j_B}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** the vertex $A$ is at two thirds of the height above the base, that is at the distance $a/\sqrt3$ from the centre of mass, along the axis of symmetry.

#### Position vectors

![[attachments/EM-SOL/rb08-geometry.svg]]

> [!derivation] Positions of G and of A
> **Law:** constraint of the guide; position vector built as a sum of segments
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Sec. 7.4; Problems.pdf, p. 42
>
> In the right triangle with hypotenuse $GA$ of length $a/\sqrt3$ and the angle $\theta$ between $GA$ and the vertical (the same angle as between $\mathbf i_B$ and $\mathbf i$), the horizontal leg is the opposite one and the vertical leg the adjacent one.
>
> $$\begin{aligned}
> \mathbf r_0^G &= 2a\,\mathbf i + y_G\,\mathbf j \quad &\text{(G on the guide)} \\
> \mathbf r_0^A &= \mathbf r_0^G + \mathbf r_G^A = 2a\,\mathbf i + y_G\,\mathbf j + \frac{a}{\sqrt3}\left(-\sin\theta\,\mathbf i + \cos\theta\,\mathbf j\right) \quad &\text{(sum of segments; $\mathbf j_B$ from the rotation box)} \\
> &= \left(2a - \frac{a}{\sqrt3}\sin\theta\right)\mathbf i + \left(y_G + \frac{a}{\sqrt3}\cos\theta\right)\mathbf j \quad &\text{(collect: opposite leg to the left, adjacent leg upwards)}
> \end{aligned}$$
>
> $$\boxed{x_A = 2a - \frac{\sqrt3}{3}\,a\sin\theta, \qquad y_A = y_G + \frac{\sqrt3}{3}\,a\cos\theta}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** these are the components of the vector from $O$ to $A$, so the spring force is $-k$ times them.

> [!derivation] Velocities and accelerations
> **Law:** time derivative in $S_0$ with the chain rule; velocity field of the rigid body
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 6]
>
> $$\begin{aligned}
> \mathbf v_0^G &= \frac{d}{dt}\left(2a\,\mathbf i + y_G\,\mathbf j\right) = \dot y_G\,\mathbf j \quad &\text{(the abscissa $2a$ is constant)} \\
> \mathbf a_0^G &= \ddot y_G\,\mathbf j \quad &\text{(derivative again)} \\
> \frac{d}{dt}\sin\theta &= \cos\theta\,\dot\theta, \qquad \frac{d}{dt}\cos\theta = -\sin\theta\,\dot\theta \quad &\text{(chain rule)} \\
> \mathbf v_0^A &= \frac{d\mathbf r_0^A}{dt} = -\frac{a}{\sqrt3}\cos\theta\,\dot\theta\,\mathbf i + \left(\dot y_G - \frac{a}{\sqrt3}\sin\theta\,\dot\theta\right)\mathbf j \quad &\text{(derivative of the components of the previous box)} \\
> \boldsymbol\omega_{B0}\times\mathbf r_G^A &= \dot\theta\,\mathbf k\times\frac{a}{\sqrt3}\,\mathbf j_B = -\frac{a}{\sqrt3}\,\dot\theta\,\mathbf i_B \quad &\text{(check with the velocity field: $\mathbf k\times\mathbf j_B = -\mathbf i_B$)} \\
> \mathbf v_0^G + \boldsymbol\omega_{B0}\times\mathbf r_G^A &= \dot y_G\,\mathbf j - \frac{a}{\sqrt3}\,\dot\theta\left(\cos\theta\,\mathbf i + \sin\theta\,\mathbf j\right) \quad &\text{(Eq. 9.3: the same vector)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G = \dot y_G\,\mathbf j, \qquad \mathbf a_0^G = \ddot y_G\,\mathbf j, \qquad \mathbf v_0^A = \dot y_G\,\mathbf j - \frac{a}{\sqrt3}\,\dot\theta\,\mathbf i_B}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the centre of mass only moves vertically; the vertex $A$ adds a velocity perpendicular to $GA$ due to the rotation.

### Center of Mass and Inertia Tensor

![[attachments/EM-SOL/rb08-strip.svg]]

> [!derivation] Part (a): centre of mass in the frame x1y1
> **Law:** definition of the centre of mass; first symmetry theorem
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.8; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 9]
>
> In $x_1y_1$ the vertices are $B$ at $(-a/2, 0)$, $C$ at $(a/2, 0)$ and $A$ at $(0, h)$. At height $y_1$ the plate spans the horizontal strip from $-w$ to $w$, with the half width $w$ given by similar triangles (it falls linearly from $a/2$ at the base to zero at $A$).
>
> $$\begin{aligned}
> w(y_1) &= \frac a2\left(1 - \frac{y_1}{h}\right) \quad &\text{(similar triangles: half width proportional to the distance to $A$)} \\
> \sigma &= \frac{m}{\tfrac12\,a\,h}, \qquad dm = \sigma\,dx_1\,dy_1 \quad &\text{(homogeneous plate: mass over area)} \\
> x_{1G} &= 0 \quad &\text{($My_1$ is an axis of symmetry: first symmetry theorem)} \\
> m\,y_{1G} &= \int_0^h\int_{-w}^{w}\sigma\,y_1\,dx_1\,dy_1 = \sigma\int_0^h 2w\,y_1\,dy_1 \quad &\text{(Eq. 10.8; inner integral in $x_1$ gives the strip width $2w$)} \\
> &= \sigma a\int_0^h\left(y_1 - \frac{y_1^2}{h}\right)dy_1 = \sigma a\left[\frac{y_1^2}{2} - \frac{y_1^3}{3h}\right]_0^h \quad &\text{(antiderivative)} \\
> &= \sigma a\left(\frac{h^2}{2} - \frac{h^2}{3}\right) - 0 = \frac{\sigma a h^2}{6} \quad &\text{(Barrow with both limits)} \\
> y_{1G} &= \frac{a h^2}{6}\cdot\frac{2}{a h} = \frac h3 = \frac{\sqrt3}{6}\,a \quad &\text{(divide by $m$; height of the previous section)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_M^G = 0\,\mathbf i_1 + \frac{\sqrt3}{6}\,a\,\mathbf j_1}$$
>
> **Units:** $\sigma$ in kg/m$^2$; $y_{1G}$ in $[\mathrm L]$
> **Meaning:** the centre of mass lies on the axis of symmetry at one third of the height above the base, the point where the three medians meet.

> [!derivation] Moments of inertia about the axes of x1y1
> **Law:** moment of inertia of a flat body about an axis in its plane and about the normal axis
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.22; [Lecture 8, Slide 10]
>
> $$\begin{aligned}
> I_{x_1} &= \int y_1^2\,dm = \sigma\int_0^h 2w\,y_1^2\,dy_1 = \sigma a\int_0^h\left(y_1^2 - \frac{y_1^3}{h}\right)dy_1 \quad &\text{(distance to $Mx_1$ is $y_1$; strip width $2w$)} \\
> &= \sigma a\left[\frac{y_1^3}{3} - \frac{y_1^4}{4h}\right]_0^h = \sigma a\left(\frac{h^3}{3} - \frac{h^3}{4}\right) = \frac{\sigma a h^3}{12} \quad &\text{(antiderivative; Barrow with both limits)} \\
> &= \frac{2m}{ah}\cdot\frac{ah^3}{12} = \frac{m h^2}{6} = \frac{m a^2}{8} \quad &\text{(value of $\sigma$; $h^2$ is three quarters of $a^2$)} \\
> I_{y_1} &= \int x_1^2\,dm = \sigma\int_0^h\left[\frac{x_1^3}{3}\right]_{-w}^{w}dy_1 = \sigma\int_0^h\frac{2w^3}{3}\,dy_1 \quad &\text{(inner integral in $x_1$, Barrow)} \\
> &= \frac{\sigma a^3}{12}\int_0^h\left(1 - \frac{y_1}{h}\right)^3 dy_1 \quad &\text{(cube of the half width)} \\
> &= \frac{\sigma a^3}{12}\left[-\frac h4\left(1 - \frac{y_1}{h}\right)^4\right]_0^h = \frac{\sigma a^3}{12}\left(0 + \frac h4\right) \quad &\text{(substitution $u = 1 - y_1/h$, $du = -dy_1/h$; Barrow)} \\
> &= \frac{2m}{ah}\cdot\frac{a^3 h}{48} = \frac{m a^2}{24} \quad &\text{(value of $\sigma$)} \\
> I_{z_1} &= I_{x_1} + I_{y_1} = \frac{m a^2}{8} + \frac{m a^2}{24} = \frac{m a^2}{6} \quad &\text{(flat body, Eq. 10.22)}
> \end{aligned}$$
>
> $$\boxed{I_{x_1} = \frac{m a^2}{8}, \qquad I_{y_1} = \frac{m a^2}{24}, \qquad I_{z_1} = \frac{m a^2}{6}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the moments about the axes through the midpoint of the base; the moment about $Mx_1$ is the largest in the plane because the mass extends up to the height $h$ away from the base.

> [!derivation] Part (b): inertia tensor about G by Steiner's theorem
> **Law:** parallel axis theorem in components from $G$ to the point $M$
> **Source:** Notes.pdf, Eq. 10.48; Notes.pdf, Eq. 10.38; [Lecture 8, Slide 15]
>
> The vector from $M$ to $G$ is $(0, y_{1G}, 0)$ in $x_1y_1$.
>
> $$\begin{aligned}
> I_{x_1} &= I_{x_B} + m\left(y_{1G}^2 + 0^2\right) \quad &\text{(Steiner, axis parallel to $\mathbf i_B$)} \\
> I_{x_B} &= \frac{m a^2}{8} - m\,\frac{3a^2}{36} = \frac{m a^2}{8} - \frac{m a^2}{12} = \frac{m a^2}{24} \quad &\text{(squared distance $h^2/9$)} \\
> I_{y_B} &= I_{y_1} - m\left(0^2 + 0^2\right) = \frac{m a^2}{24} \quad &\text{(the axis $My_1$ already passes through $G$)} \\
> I_{z_B} &= I_{z_1} - m\left(0^2 + y_{1G}^2\right) = \frac{m a^2}{6} - \frac{m a^2}{12} = \frac{m a^2}{12} \quad &\text{(Steiner for the normal axis)} \\
> P_{x_Bz_B,y_Bz_B} &= \int x_B\,y_B\,dm = 0 \quad &\text{(the plane $Gy_Bz_B$ is a plane of symmetry: the integrand is odd in $x_B$)} \\
> P_{x_By_B,x_Bz_B} &= P_{x_By_B,y_Bz_B} = 0 \quad &\text{(flat body in the plane $z_B = 0$)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G = \frac{m a^2}{24}\begin{bmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 2 \end{bmatrix}_{BB}, \qquad I_G = I_{z_B} = \frac{m a^2}{12}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the moment of inertia about the axis through $G$ normal to the plate, the one that governs the rotation in the plane, is $ma^2/12$; the plate moves in its own plane, so its angular velocity lies along $\mathbf k$ and only this moment, $I_G$, enters the equations. The two in-plane moments are equal, as they must be for a body with threefold symmetry.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum about $G$ from the inertia tensor; Koenig's decomposition
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]; [Lecture 9, Slide 10]
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = m\,\dot y_G\,\mathbf j \quad &\text{(Eq. 11.3)} \\
> [\mathbf H_{G,0}]_B &= \frac{m a^2}{24}\begin{bmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 2 \end{bmatrix}\begin{bmatrix} 0 \cr 0 \cr \dot\theta \end{bmatrix} = \begin{bmatrix} 0 \cr 0 \cr \tfrac{m a^2}{12}\dot\theta \end{bmatrix} \quad &\text{(Eq. 11.12; row by column products)} \\
> T_0 &= \frac12\,m\left(v_0^G\right)^2 + \frac12\,\boldsymbol\omega_{B0}\cdot\bar{\bar I}_G\cdot\boldsymbol\omega_{B0} = \frac12\,m\,\dot y_G^2 + \frac12\cdot\frac{m a^2}{12}\,\dot\theta^2 \quad &\text{(Eq. 11.31)}
> \end{aligned}$$
>
> $$\boxed{\mathbf p_0 = m\,\dot y_G\,\mathbf j, \qquad \mathbf H_{G,0} = \frac{m a^2}{12}\,\dot\theta\,\mathbf k, \qquad T_0 = \frac12\,m\,\dot y_G^2 + \frac{m a^2}{24}\,\dot\theta^2}$$
>
> **Units:** kg m/s, kg m$^2$/s and J
> **Meaning:** the angular momentum about $G$ is normal to the plane because the products of inertia with the normal axis are zero; the energy splits into the vertical translation of $G$ and the rotation about it.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb08-fbd.svg]]

The forces on the triangle, in the inertial frame (no inertia forces):

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf j$ | applied |
| Spring | $A$ | $-k\,\mathbf r_0^A = -k(x_A\,\mathbf i + y_A\,\mathbf j)$ | applied (Notes.pdf, Sec. 7.5) |
| Guide reaction | $G$ | $R\,\mathbf i$, $R$ unknown | constraint: smooth, normal to the line |

> [!derivation] Force equation
> **Law:** Newton's second law for the centre of mass of a rigid body
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Sec. 7.5; [Lecture 10, Slide 4]
>
> $$\begin{aligned}
> m\,\mathbf a_0^G &= -mg\,\mathbf j - k\,\mathbf r_0^A + R\,\mathbf i \quad &\text{(Eq. 12.8 with the three forces of the table)} \\
> 0 &= R - k\left(2a - \frac{\sqrt3}{3}\,a\sin\theta\right) \quad &\text{($\mathbf i$ component; the acceleration of $G$ has none)} \\
> m\,\ddot y_G &= -mg - k\left(y_G + \frac{\sqrt3}{3}\,a\cos\theta\right) \quad &\text{($\mathbf j$ component)}
> \end{aligned}$$
>
> $$\boxed{m\,\ddot y_G = -mg - k\left(y_G + \frac{\sqrt3}{3}\,a\cos\theta\right), \qquad R = ka\left(2 - \frac{\sqrt3}{3}\sin\theta\right)}$$
>
> **Units:** $[\mathrm M][\mathrm{L\,T^{-2}}]$ and $[\mathrm{M\,T^{-2}}][\mathrm L]$, both N
> **Meaning:** the horizontal pull of the spring is balanced by the guide at every instant; the vertical motion of $G$ feels the weight and the vertical pull of the spring, which depends on the attitude through $y_A$.

> [!derivation] Moment equation about G
> **Law:** moment equation about the centre of mass; moment of the spring force by its determinant
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.16; Notes.pdf, Eq. 12.14; [Lecture 10, Slide 5]
>
> The pole is $G$: the weight and the guide reaction pass through it, so they give no moment, and the extra term of Eq. 12.13 vanishes because the velocity of the pole is that of $G$ itself.
>
> $$\begin{aligned}
> \mathbf M_G &= \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 + m\,\mathbf v_0^G\times\mathbf v_0^G = \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 \quad &\text{(Eq. 12.13 with $A$ at $G$)} \\
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 &= \frac{m a^2}{12}\,\ddot\theta\,\mathbf k + \frac{m a^2}{12}\,\dot\theta\,\dot{\mathbf k} = \frac{m a^2}{12}\,\ddot\theta\,\mathbf k \quad &\text{(product rule; $\mathbf k$ is fixed in $S_0$)} \\
> \mathbf M_G &= \mathbf r_G^A\times\left(-k\,\mathbf r_0^A\right) = \frac{a}{\sqrt3}\begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr -\sin\theta & \cos\theta & 0 \cr -k x_A & -k y_A & 0 \end{vmatrix} \quad &\text{(only the spring has an arm about $G$)} \\
> &= \frac{a}{\sqrt3}\left[(-\sin\theta)(-k y_A) - \cos\theta\,(-k x_A)\right]\mathbf k \quad &\text{(expand along the first row: only the $\mathbf k$ term survives)} \\
> &= \frac{ka}{\sqrt3}\left(y_A\sin\theta + x_A\cos\theta\right)\mathbf k \quad &\text{(simplify the signs)} \\
> y_A\sin\theta + x_A\cos\theta &= y_G\sin\theta + \frac{a}{\sqrt3}\cos\theta\sin\theta + 2a\cos\theta - \frac{a}{\sqrt3}\sin\theta\cos\theta \quad &\text{(components of $A$)} \\
> &= y_G\sin\theta + 2a\cos\theta \quad &\text{(the products of sine and cosine cancel)} \\
> \frac{m a^2}{12}\,\ddot\theta &= \frac{ka}{\sqrt3}\left(y_G\sin\theta + 2a\cos\theta\right) \quad &\text{(equate the $\mathbf k$ components)} \\
> m a\,\ddot\theta &= \frac{12}{\sqrt3}\,k\left(y_G\sin\theta + 2a\cos\theta\right) = 4\sqrt3\,k\left(y_G\sin\theta + 2a\cos\theta\right) \quad &\text{(multiply by $12/a$; $12/\sqrt3 = 4\sqrt3$)}
> \end{aligned}$$
>
> $$\boxed{m a\,\ddot\theta = 4\sqrt3\,k\left(y_G\sin\theta + 2a\cos\theta\right)}$$
>
> **Units:** $[\mathrm M][\mathrm L][\mathrm{T^{-2}}]$ on the left; $[\mathrm{M\,T^{-2}}][\mathrm L]$ on the right
> **Meaning:** the spring turns the triangle whenever the line $OA$ does not pass through $G$; the moment is zero exactly when $OA$ is aligned with $GA$.

#### Part (d): initial conditions and instantaneous axis

> [!derivation] Part (d.i): initial conditions
> **Law:** configuration at the initial instant; velocity of $A$ from the kinematics box
> **Source:** Notes.pdf, Eq. 9.3; Problems.pdf, p. 42
>
> $$\begin{aligned}
> \mathbf i_B(0) &= \mathbf i \ \Rightarrow\ \theta(0) = 0 \quad &\text{(side $BC$ on $Ox$ with $A$ above it, $y_A$ positive)} \\
> x_A(0) &= 2a - \frac{\sqrt3}{3}\,a\sin 0 = 2a \quad &\text{(check: $A$ on the vertical line through the guide)} \\
> y_G(0) &= \frac{\sqrt3}{6}\,a \quad &\text{(G at one third of the height above $BC$, which lies on $Ox$)} \\
> u_0\,\mathbf i + v_0\,\mathbf j &= \dot y_G(0)\,\mathbf j - \frac{a}{\sqrt3}\,\dot\theta(0)\,\mathbf i \quad &\text{(velocity of $A$ with $\mathbf i_B$ equal to $\mathbf i$)} \\
> \dot y_G(0) &= v_0, \qquad \dot\theta(0) = -\frac{\sqrt3\,u_0}{a} \quad &\text{(equate components)}
> \end{aligned}$$
>
> $$\boxed{y_G(0) = \frac{\sqrt3}{6}\,a, \qquad \dot y_G(0) = v_0, \qquad \theta(0) = 0, \qquad \dot\theta(0) = -\frac{\sqrt3\,u_0}{a}}$$
>
> **Units:** m, m/s, rad, rad/s
> **Meaning:** two second-order equations need four initial conditions. A horizontal velocity of $A$ to the right can only come from a clockwise rotation, since $G$ cannot move horizontally.

![[attachments/EM-SOL/rb08-iar.svg]]

> [!derivation] Part (d.ii): instantaneous axis of rotation at t = 0
> **Law:** point of zero velocity of a plane motion: foot of the perpendicular from $G$
> **Source:** Notes.pdf, Eq. 9.10; Notes.pdf, Eq. 9.8; [Lecture 7, Slide 9]
>
> $$\begin{aligned}
> \mathbf{GI} &= \frac{\boldsymbol\omega_{B0}\times\mathbf v_0^G}{\omega_{B0}^2} = \frac{\dot\theta\,\mathbf k\times v_0\,\mathbf j}{\dot\theta^2} \quad &\text{(Eq. 9.10 from $G$, values at $t = 0$)} \\
> &= -\frac{v_0}{\dot\theta}\,\mathbf i = \frac{a\,v_0}{\sqrt3\,u_0}\,\mathbf i \quad &\text{($\mathbf k\times\mathbf j = -\mathbf i$; initial angular velocity)} \\
> \mathbf r_0^I &= \left(2a + \frac{\sqrt3}{3}\,\frac{v_0}{u_0}\,a\right)\mathbf i + \frac{\sqrt3}{6}\,a\,\mathbf j \quad &\text{(position of $G$ at $t = 0$ plus $\mathbf{GI}$)}
> \end{aligned}$$
>
> $$\boxed{\text{axis at } t = 0\text{: the line through } \mathbf r_0^I = \left(2a + \frac{\sqrt3\,a\,v_0}{3\,u_0}\right)\mathbf i + \frac{\sqrt3}{6}\,a\,\mathbf j \text{ parallel to } \mathbf k}$$
>
> **Units:** $[\mathrm{T^{-1}}][\mathrm{L\,T^{-1}}]/[\mathrm{T^{-2}}] = [\mathrm L]$
> **Meaning:** the axis is normal to the plane, on the horizontal line through $G$ (perpendicular to its vertical velocity). If $u_0$ vanishes the plate translates and the axis goes to infinity.

#### Part (e): equilibrium at theta = pi/4

> [!derivation] Part (e): equilibrium position, spring constant and reaction
> **Law:** equilibrium of a rigid body: zero resultant force and zero moment, with all time derivatives zero
> **Source:** Notes.pdf, Eq. 12.24; Notes.pdf, Eq. 12.25; [Lecture 10, Slide 19]
>
> $$\begin{aligned}
> 0 &= 4\sqrt3\,k\left(y_G\sin\tfrac{\pi}{4} + 2a\cos\tfrac{\pi}{4}\right) \quad &\text{(moment equation with zero angular acceleration)} \\
> y_G &= -2a \quad &\text{(sine and cosine of $\pi/4$ are equal and non-zero)} \\
> 0 &= -mg - k\left(-2a + \frac{\sqrt3}{3}\,a\,\frac{\sqrt2}{2}\right) \quad &\text{(vertical force equation at rest)} \\
> k &= \frac{mg}{a\left(2 - \tfrac{\sqrt6}{6}\right)} \quad &\text{(solve; $\sqrt3\sqrt2/6 = \sqrt6/6$)} \\
> R &= ka\left(2 - \frac{\sqrt3}{3}\cdot\frac{\sqrt2}{2}\right) = ka\left(2 - \frac{\sqrt6}{6}\right) = mg \quad &\text{(horizontal equation with the value of $k$)}
> \end{aligned}$$
>
> $$\boxed{y_G = -2a, \qquad k = \frac{mg}{a\left(2 - \sqrt6/6\right)} \approx 0.628\,\frac{mg}{a}, \qquad R\,\mathbf i = ka\left(2 - \frac{\sqrt6}{6}\right)\mathbf i = mg\,\mathbf i}$$
>
> **Units:** m; N/m; N
> **Meaning:** in equilibrium the spring passes through $G$ (its line $OA$ continues the segment $GA$ at 45 degrees), so the spring force is along the diagonal at 45 degrees: its vertical part carries the weight and its horizontal part, equal in size, is taken by the guide.

#### Part (f): small oscillations with G fixed

> [!derivation] Part (f): linearized equation and frequency
> **Law:** moment equation about the fixed point $G$; Taylor expansion to first order about the equilibrium; harmonic oscillator
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 14.4; Notes.pdf, Eq. 5.6; [Lecture 6, Slide 15]
>
> With $G$ fixed at the equilibrium height, the support at $G$ is a force applied at $G$ and has no moment about it; the moment equation keeps its form with the height of $G$ frozen.
>
> $$\begin{aligned}
> \frac{m a^2}{12}\,\ddot\theta &= \frac{ka}{\sqrt3}\left(-2a\sin\theta + 2a\cos\theta\right) \quad &\text{(moment equation with the height of $G$ fixed)} \\
> \cos\left(\tfrac{\pi}{4} + \phi\right) &= \tfrac{\sqrt2}{2}\cos\phi - \tfrac{\sqrt2}{2}\sin\phi \approx \tfrac{\sqrt2}{2}\left(1 - \phi\right) \quad &\text{(addition formula; first order: $\cos\phi \approx 1$, $\sin\phi \approx \phi$)} \\
> \sin\left(\tfrac{\pi}{4} + \phi\right) &= \tfrac{\sqrt2}{2}\cos\phi + \tfrac{\sqrt2}{2}\sin\phi \approx \tfrac{\sqrt2}{2}\left(1 + \phi\right) \quad &\text{(same expansion)} \\
> \cos\theta - \sin\theta &\approx -\sqrt2\,\phi \quad &\text{(subtract)} \\
> \frac{m a^2}{12}\,\ddot\phi &= -\frac{2\sqrt2\,k a^2}{\sqrt3}\,\phi \quad &\text{(the second derivative of the constant $\pi/4$ is zero)} \\
> \ddot\phi + \frac{24\sqrt2}{\sqrt3}\,\frac{k}{m}\,\phi &= 0 \quad &\text{(divide by the moment of inertia)} \\
> \frac{24\sqrt2}{\sqrt3} &= 24\,\frac{\sqrt6}{3} = 8\sqrt6 \quad &\text{(rationalize)}
> \end{aligned}$$
>
> $$\boxed{\ddot\phi + \frac{8\sqrt6\,k}{m}\,\phi = 0, \qquad \Omega = \sqrt{\frac{8\sqrt6\,k}{m}} \approx 4.43\,\sqrt{\frac km}}$$
>
> **Units:** $[\mathrm{M\,T^{-2}}]/[\mathrm M] = [\mathrm{T^{-2}}]$, so the frequency is in rad/s
> **Meaning:** the coefficient is positive, so the equilibrium is stable for rotations about the fixed $G$: the spring pulls $A$ back towards the line $OG$ and the triangle oscillates harmonically.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Position of $G$ in $x_1y_1$ | $(0, \tfrac{\sqrt3}{6}a)$: on the axis of symmetry at one third of the height |
| (b) Moment of inertia about $G$ | $I_G = \tfrac{ma^2}{12}$ (normal axis); in-plane moments $\tfrac{ma^2}{24}$ each |
| (c) Equations of motion | $m\ddot y_G = -mg - k(y_G + \tfrac{\sqrt3}{3}a\cos\theta)$; $ma\ddot\theta = 4\sqrt3\,k(y_G\sin\theta + 2a\cos\theta)$; reaction $R = ka(2 - \tfrac{\sqrt3}{3}\sin\theta)$ |
| (d.i) Initial conditions | $y_G = \tfrac{\sqrt3}{6}a$, $\dot y_G = v_0$, $\theta = 0$, $\dot\theta = -\tfrac{\sqrt3 u_0}{a}$ |
| (d.ii) Axis at $t = 0$ | normal to the plane through $(2a + \tfrac{\sqrt3 a v_0}{3u_0}, \tfrac{\sqrt3}{6}a)$ |
| (e) Equilibrium at $\pi/4$ | $y_G = -2a$, $k = \tfrac{mg}{a(2 - \sqrt6/6)}$, $R = ka(2 - \tfrac{\sqrt6}{6}) = mg$ along $\mathbf i$ |
| (f) Frequency with $G$ fixed | $\Omega = \sqrt{8\sqrt6\,k/m}$ |

**Check against the official key:** the key (Problems.pdf, p. 78) prints the same two equations of motion, the same reaction, the same initial conditions, the same equilibrium values and the same linearized equation and frequency. Match, with one misprint of the key noted below.

> [!warning] Discrepancy with the official solution
> Erratum of the key: it prints the initial height of $G$ as $\sqrt3/6$, without the factor $a$. A height must be a length, and $G$ is at one third of the height $\sqrt3 a/2$ above the side $BC$, which lies on $Ox$ at the initial instant; the correct value is $\sqrt3 a/6$. Everything else agrees.

> [!derivation] Check: conservation of the mechanical energy
> **Law:** work and energy theorem: the guide reaction does no work and the weight and spring are conservative
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 5.2; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> R\,\mathbf i\cdot\mathbf v_0^G &= R\,\mathbf i\cdot\dot y_G\,\mathbf j = 0 \quad &\text{(the reaction is normal to the velocity of its point)} \\
> E &= \frac12\,m\,\dot y_G^2 + \frac{m a^2}{24}\,\dot\theta^2 + mg\,y_G + \frac12\,k\left(x_A^2 + y_A^2\right) \quad &\text{(kinetic energy, weight, spring of zero length)} \\
> \frac{dE}{dt} &= \dot y_G\left[m\ddot y_G + mg + k\,y_A\right] + \dot\theta\left[\frac{m a^2}{12}\,\ddot\theta - \frac{ka}{\sqrt3}\left(y_A\sin\theta + x_A\cos\theta\right)\right] \quad &\text{(chain rule; $\dot x_A$ and $\dot y_A$ from the kinematics box)} \\
> &= \dot y_G\cdot 0 + \dot\theta\cdot 0 \quad &\text{(each bracket is one equation of motion)}
> \end{aligned}$$
>
> $$\boxed{\frac{dE}{dt} = 0}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-3}}]$ (W)
> **Meaning:** the two equations of motion conserve the mechanical energy, as they must for a smooth guide and conservative applied forces; this is a first integral of the problem.

**Limiting cases and consistency:**

* **No spring.** With zero stiffness the equations reduce to free fall of $G$ along the guide and a constant rate of rotation, the motion of a plate under its weight alone with the line of action through $G$.
* **Equilibrium alignment.** At the equilibrium of part (e), $A$ is at about $(1.592\,a, -1.592\,a)$ and $G$ at $(2a, -2a)$: both lie on the line through $O$ at minus 45 degrees, so the line of the spring force passes through $G$ and has no moment about it, as the moment equation requires.
* **Dimensions.** Every term of the equations carries N (force equation) or N m (moment equation multiplied by $a$); the frequency is in rad/s.

> [!example] Interactive simulator
> sim: {"archetype": "oscillator-phase", "title": "Small oscillations of the triangle about its equilibrium (RB-08, part f)", "intro": "Part (f), with sample values m = 1 kg, a = 0.5 m, g = 9.81 m/s²; the stiffness is the value of part (e), k = mg/(a(2 − √6/6)). G is fixed at its equilibrium height and the triangle turns about it: the oscillator stands for the angle φ = θ − π/4, so the displacement x of the figure and of the readouts is φ in radians, not metres. The default state is the release with the small perturbation φ0 = 0.05 rad and no rate, at t = 0; there is no damping in the problem (ζ = 0). The triangle itself is not drawn: the archetype draws a mass on a spring with the same equation.", "params": {"mode": "free", "wn": 15.541561, "zeta": 0, "x0": 0.05, "v0": 0, "tmax": 2, "extent": 0.08, "m": 1, "a": 0.5, "g": 9.81}, "defaults": {"t": 0, "zeta": 0}, "readouts": [{"label": "k = m g / (a (2 − √6/6)), part (e)", "expr": "(m*g/(a*(2 - sqrt(6)/6)))", "unit": "N/m", "digits": 4}, {"label": "Ω = √(8√6 k / m)", "expr": "sqrt(8*sqrt(6)*(m*g/(a*(2 - sqrt(6)/6)))/m)", "unit": "rad/s", "digits": 4}, {"label": "Ω / √(k/m) = √(8√6)", "expr": "sqrt(8*sqrt(6))", "unit": "", "digits": 4}, {"label": "Period 2π/Ω", "expr": "2*pi/wn", "unit": "s", "digits": 4}, {"label": "φ(t) = φ0 cos Ωt", "expr": "x0*cos(wn*t)", "unit": "rad", "digits": 4}, {"label": "θ = π/4 + φ", "expr": "deg(pi/4 + x0*cos(wn*t))", "unit": "deg", "digits": 3}, {"label": "Equilibrium height of G, y_G = −2a", "expr": "-2*a", "unit": "m", "digits": 4}, {"label": "Guide reaction R = k a (2 − √6/6) = m g", "expr": "(m*g/(a*(2 - sqrt(6)/6)))*a*(2 - sqrt(6)/6)", "unit": "N", "digits": 4}, {"label": "I_G = m a² / 12", "expr": "m*a^2/12", "unit": "kg m²", "digits": 5}, {"label": "Initial height of G in part (d), y_G(0) = √3 a / 6", "expr": "sqrt(3)*a/6", "unit": "m", "digits": 4}]}

---

