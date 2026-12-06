---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-41
title: "Problem RB-41: Sail sledge"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-41: Sail sledge"
heading_solution: "Problem RB-41: Sail sledge"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-41: Sail sledge

## Statement

A sail sledge is a special vehicle designed to slide over ice on blades, equipped with a vertical sail to catch the wind and propel itself. The sledge is moving on a horizontal plane of ice. We model it as a heavy rigid body $b$ of mass $m$ and moment of inertia $I$ about its center of mass $G$, which is located at a negligible height with respect to the ice. The contact points of the blades with the ice are points $A$, $B$ and $C$, which form an equilateral triangle of side $\sqrt{3}\,\ell$ and center below $G$ as shown. The configuration of the sledge is defined by the $x$ and $y$ coordinates of its center of mass in $S_0$, and the attitude angle $\psi$. The blades at $A$ and $B$ are oriented parallel to $\mathbf{i}_b$, while the blade at $C$ forms an angle $\theta$ with this direction. Each blade may slide along the direction parallel to it without friction, but it cannot slip in the direction perpendicular to it.

The (horizontal) aerodynamic forces on the sail are a lift force $\mathbf{L}$ and a drag force $\mathbf{D}$, respectively perpendicular and parallel to the upstream wind velocity $\mathbf{u}_b^w$ relative to $S_b$. The point of application of these forces is the center of pressure $P$ of the sail, which is found at a distance $\ell$ above $G$, and their magnitudes are:

$$L = b_L\left(u_b^w\right)^2; \qquad D = b_D\left(u_b^w\right)^2;$$

where $b_L$ and $b_D$ are two known constants (we can assume the sail is automatically readjusted to keep them constant under all conditions). Wind blows in the direction of the arrow with a groundspeed $u_0^w = U_\infty$ relative to $S_0$.

![[attachments/EM/T8-RB41-figure.png]]
*Figure: Photograph of a sail sledge on ice (left) and schematic of the sledge with the blades $A$, $B$ and $C$, the centre of mass $G$, the frames $S_0$ and $S_b$, the angles $\psi$ and $\theta$, gravity $\mathbf g$ normal to the paper (⊗) and the wind $U_\infty$ (right) Source: Problems.pdf, p. 70.*

* **(a)** Find the general expression for the position, velocity, and acceleration of $G$, and the angular velocity and acceleration of the body $b$, with respect to $S_0$, in terms of $x$, $y$, $\psi$, and their derivatives.
* **(b)** Find the position $\mathbf{r}_b^I$ of the instantaneous center of rotation $I$ of $b$ as a function of $\theta$.
* **(c)** Express $\dot{x}$ and $\dot{y}$ as a function of $\dot{\psi}$ and $\theta$, assuming $\theta \neq 0$.
* **(d)** Write down all the forces acting on $b$ and specify their point of application. Introduce new unknowns in the problem as needed. Assume that the reaction forces on $A$ and $B$ in the $\mathbf{j}_b$ direction are equal in magnitude.

In the rest of the problem, consider that $\psi = \theta = 0$.

* **(e)** If the sledge is at rest and $b_D = 0$, $\mathbf{L} \cdot \mathbf{i}_b \geq 0$, what is the maximum value of $U_\infty$ that the vehicle can withstand without tipping over at that instant?
* **(f)** Assuming that the sledge does not tip over, what is the maximum speed it can continuously travel at, as a function of $b_L$, $b_D$, and $U_\infty$?

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** the sledge $b$, a rigid body of mass $m$ with centre of mass $G$ at a negligible height above the ice and moment of inertia $I$ about the vertical axis through $G$, slides on a horizontal sheet of ice on three blades $A$, $B$ and $C$. Each blade slides freely along its own direction and cannot slip across it. The wind acts on the sail at the centre of pressure $P$, at the height $\ell$ above $G$.
* **Fixed frame:** $S_0\{O; \mathbf i_0, \mathbf j_0, \mathbf k_0\}$ with $\mathbf i_0$ and $\mathbf j_0$ on the ice and $\mathbf k_0$ vertical, up, out of the paper in the top view of the figure (⊙); gravity points into the paper (⊗), along minus $\mathbf k_0$. The ice is at rest, so the frame is inertial. The wind blows along $\mathbf j_0$ with the ground speed $U_\infty$.
* **Body frame:** $S_b\{G; \mathbf i_b, \mathbf j_b, \mathbf k_0\}$, with $\mathbf i_b$ along the axis of the sledge, from the rear blade $C$ through $G$ towards the front. Read from the figure: $\psi$ is measured at $G$ from the direction of $\mathbf i_0$ to $\mathbf i_b$, counterclockwise in the top view.
* **Blades (read from the figure):** $C$ lies on the axis behind $G$, and $A$ (on the side of $\mathbf j_b$) and $B$ (on the side of minus $\mathbf j_b$) lie on a line normal to the axis, ahead of $G$. The blades at $A$ and $B$ are parallel to $\mathbf i_b$; the blade at $C$ is turned from $\mathbf i_b$ by $\theta$, counterclockwise in the top view. The opposite reading of $\theta$ (clockwise) would replace $\theta$ by its opposite in parts (b) and (c); parts (e) and (f) use $\theta$ zero and do not change. $\theta$ is a fixed setting of the blade.
* **Degrees of freedom:** while the three blades stay on the ice, the sledge moves in the plane of the ice: three coordinates $x$, $y$, $\psi$. Each blade gives one condition on the velocities; the conditions at $A$ and $B$ turn out to be the same (blade conditions, below), so there are two independent conditions and **one degree of freedom** remains. For a fixed $\theta$ other than zero the motion is a rotation about a point $I$ fixed on the ice (part (b)), so the two conditions fix $x$ and $y$ as functions of $\psi$: they are integrable for a fixed blade setting.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the sledge | $m$ | kg |
| Moment of inertia about the vertical axis through $G$ | $I$ | kg m$^2$ |
| Side of the triangle of blades | $\sqrt3\,\ell$ | m |
| Height of the centre of pressure above $G$ | $\ell$ | m |
| Angle of the blade at $C$ from $\mathbf i_b$ | $\theta$ (fixed) | rad |
| Aerodynamic constants | $b_L$, $b_D$ | kg/m |
| Ground speed of the wind | $U_\infty$, along $\mathbf j_0$ | m/s |
| Gravity | $g$, along $-\mathbf k_0$ | m/s$^2$ |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb41-rot-psi.svg]]

> [!derivation] Body basis: rotation by psi about k0
> **Law:** simple rotation about the third axis; right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; Notes.pdf, Sec. 9.2; [Lecture 7, Slide 12]
>
> Top view with $\mathbf k_0$ out of the paper (⊙): a positive $\psi$ turns counterclockwise. $\mathbf i_b$: hypotenuse 1, adjacent leg along $\mathbf i_0$ (cosine of $\psi$), opposite leg along $\mathbf j_0$ (sine). $\mathbf j_b$: adjacent leg along $\mathbf j_0$ (cosine), opposite leg along minus $\mathbf i_0$ (sine): the counterclockwise turn carries the tip of $\mathbf j_0$ to the left, which is the minus sign.
>
> $$\begin{aligned}
> \mathbf i_b &= \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_b = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0 \quad &\text{(legs of the two triangles)} \\
> [{}_0R_b] &= \begin{bmatrix} \cos\psi & -\sin\psi & 0 \cr \sin\psi & \cos\psi & 0 \cr 0 & 0 & 1 \end{bmatrix}, \qquad \det[{}_0R_b] = 1\cdot\left(\cos^2\psi + \sin^2\psi\right) = 1 \quad &\text{(columns $\mathbf i_b$, $\mathbf j_b$, $\mathbf k_0$; expand along the third row)} \\
> [{}_0R_b][{}_0R_b]^T &= \begin{bmatrix} \cos^2\psi + \sin^2\psi & \cos\psi\sin\psi - \sin\psi\cos\psi & 0 \cr \sin\psi\cos\psi - \cos\psi\sin\psi & \sin^2\psi + \cos^2\psi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf i_0 &= \cos\psi\,\mathbf i_b - \sin\psi\,\mathbf j_b, \qquad \mathbf j_0 = \sin\psi\,\mathbf i_b + \cos\psi\,\mathbf j_b \quad &\text{(rows: the inverse is the transpose)} \\
> \dot{\mathbf i}_b &= \dot\psi\,\mathbf k_0\times\mathbf i_b = \dot\psi\,\mathbf j_b, \qquad \dot{\mathbf j}_b = \dot\psi\,\mathbf k_0\times\mathbf j_b = -\dot\psi\,\mathbf i_b \quad &\text{(Poisson, with $\boldsymbol\omega_{b0} = \dot\psi\,\mathbf k_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_b = \cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0, \qquad \mathbf j_b = -\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0, \qquad \boldsymbol\omega_{b0} = \dot\psi\,\mathbf k_0}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** with $\psi$ zero the sledge points along $\mathbf i_0$, across the wind.

> [!derivation] Part (a): kinematics of G and of the sledge
> **Law:** position of the centre of mass in the fixed frame; time derivatives; simple rotation
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 6]
>
> $G$ stays at its (negligible) height on the ice; its position is given by the coordinates $x$ and $y$. The components of the velocity of $G$ in $\mathcal B_b$ are called $u$ (forward) and $w$ (sideways); they follow from the rows of the previous box.
>
> $$\begin{aligned}
> \mathbf r_0^G &= x\,\mathbf i_0 + y\,\mathbf j_0, \qquad \mathbf v_0^G = \dot x\,\mathbf i_0 + \dot y\,\mathbf j_0, \qquad \mathbf a_0^G = \ddot x\,\mathbf i_0 + \ddot y\,\mathbf j_0 \quad &\text{($\mathbf i_0$, $\mathbf j_0$ constant)} \\
> \boldsymbol\omega_{b0} &= \dot\psi\,\mathbf k_0, \qquad \boldsymbol\alpha_{b0} = \ddot\psi\,\mathbf k_0 \quad &\text{(simple rotation; $\mathbf k_0$ constant)} \\
> u &= \mathbf v_0^G\cdot\mathbf i_b = \dot x\cos\psi + \dot y\sin\psi, \qquad w = \mathbf v_0^G\cdot\mathbf j_b = -\dot x\sin\psi + \dot y\cos\psi \quad &\text{(projections on the body basis)} \\
> \mathbf a_0^G &= \frac{d}{dt}\left(u\,\mathbf i_b + w\,\mathbf j_b\right) = \left(\dot u - w\dot\psi\right)\mathbf i_b + \left(\dot w + u\dot\psi\right)\mathbf j_b \quad &\text{(product rule; Poisson)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = x\,\mathbf i_0 + y\,\mathbf j_0, \quad \mathbf v_0^G = \dot x\,\mathbf i_0 + \dot y\,\mathbf j_0, \quad \mathbf a_0^G = \ddot x\,\mathbf i_0 + \ddot y\,\mathbf j_0, \quad \boldsymbol\omega_{b0} = \dot\psi\,\mathbf k_0, \quad \boldsymbol\alpha_{b0} = \ddot\psi\,\mathbf k_0}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm{L\,T^{-1}}]$; $[\mathrm{L\,T^{-2}}]$; $[\mathrm{T^{-1}}]$; $[\mathrm{T^{-2}}]$
> **Meaning:** the body-basis form of the acceleration will be used with the blade conditions, which are written in $\mathcal B_b$.

![[attachments/EM-SOL/rb41-blades.svg]]

> [!derivation] Position of the blades and their directions
> **Law:** geometry of the equilateral triangle (its centre divides each median in the ratio 2 to 1); simple rotation by theta
> **Source:** Notes.pdf, Eq. 9.16; Problems.pdf, p. 70
>
> The median of the triangle, from $C$ to the midpoint $M$ of $AB$, lies on the axis and has the length of the side times the sine of 60 degrees. $G$ is two thirds of the way from $C$ to $M$. In the right triangle $GMA$ the leg $GM$ is along $\mathbf i_b$, the leg $MA$ along $\mathbf j_b$ (half the side) and the hypotenuse is $GA$. The blade at $C$ is $\mathbf i_b$ turned counterclockwise by $\theta$ (adjacent leg along $\mathbf i_b$, cosine; opposite leg along $\mathbf j_b$, sine); its normal on the ice is $\mathbf k_0$ crossed with it.
>
> $$\begin{aligned}
> CM &= \sqrt3\,\ell\cdot\frac{\sqrt3}{2} = \frac{3\ell}{2}, \qquad GC = \frac23\cdot\frac{3\ell}{2} = \ell, \qquad GM = \frac13\cdot\frac{3\ell}{2} = \frac{\ell}{2}, \qquad MA = \frac{\sqrt3\,\ell}{2} \quad &\text{(median; ratio 2 to 1; half side)} \\
> GA &= \sqrt{\frac{\ell^2}{4} + \frac{3\ell^2}{4}} = \ell \quad &\text{(Pythagoras in $GMA$: the three blades are at $\ell$ from $G$)} \\
> \overrightarrow{GA} &= \frac{\ell}{2}\,\mathbf i_b + \frac{\sqrt3\,\ell}{2}\,\mathbf j_b, \qquad \overrightarrow{GB} = \frac{\ell}{2}\,\mathbf i_b - \frac{\sqrt3\,\ell}{2}\,\mathbf j_b, \qquad \overrightarrow{GC} = -\ell\,\mathbf i_b, \qquad \overrightarrow{GP} = \ell\,\mathbf k_0 \quad &\text{(legs; $C$ behind $G$; $P$ above $G$)} \\
> \mathbf e_C &= \cos\theta\,\mathbf i_b + \sin\theta\,\mathbf j_b, \qquad \mathbf n_C = \mathbf k_0\times\mathbf e_C = -\sin\theta\,\mathbf i_b + \cos\theta\,\mathbf j_b \quad &\text{(blade at $C$ and its normal on the ice)}
> \end{aligned}$$
>
> $$\boxed{\overrightarrow{GA} = \frac{\ell}{2}\,\mathbf i_b + \frac{\sqrt3\,\ell}{2}\,\mathbf j_b, \quad \overrightarrow{GB} = \frac{\ell}{2}\,\mathbf i_b - \frac{\sqrt3\,\ell}{2}\,\mathbf j_b, \quad \overrightarrow{GC} = -\ell\,\mathbf i_b, \quad \mathbf n_C = -\sin\theta\,\mathbf i_b + \cos\theta\,\mathbf j_b}$$
>
> **Units:** $[\mathrm L]$; dimensionless
> **Meaning:** the blades at $A$ and $B$ are $\sqrt3\,\ell$ apart, and they stand $\ell/2$ ahead of $G$; the rear blade is $\ell$ behind it.

> [!derivation] Blade conditions: velocities of the blade points
> **Law:** velocity field of the rigid body; a blade cannot slip across its own direction
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2
>
> $$\begin{aligned}
> \mathbf v_0^A &= u\,\mathbf i_b + w\,\mathbf j_b + \dot\psi\,\mathbf k_0\times\left(\frac{\ell}{2}\,\mathbf i_b + \frac{\sqrt3\,\ell}{2}\,\mathbf j_b\right) = \left(u - \frac{\sqrt3\,\ell}{2}\dot\psi\right)\mathbf i_b + \left(w + \frac{\ell}{2}\dot\psi\right)\mathbf j_b \quad &\text{(Eq. 9.3; $\mathbf k_0\times\mathbf i_b = \mathbf j_b$, $\mathbf k_0\times\mathbf j_b = -\mathbf i_b$)} \\
> \mathbf v_0^B &= \left(u + \frac{\sqrt3\,\ell}{2}\dot\psi\right)\mathbf i_b + \left(w + \frac{\ell}{2}\dot\psi\right)\mathbf j_b \quad &\text{(same with the opposite $\mathbf j_b$ component of the arm)} \\
> \mathbf v_0^C &= u\,\mathbf i_b + w\,\mathbf j_b + \dot\psi\,\mathbf k_0\times\left(-\ell\,\mathbf i_b\right) = u\,\mathbf i_b + \left(w - \ell\dot\psi\right)\mathbf j_b \quad &\text{(Eq. 9.3)} \\
> \mathbf v_0^A\cdot\mathbf j_b &= w + \frac{\ell}{2}\dot\psi = 0, \qquad \mathbf v_0^B\cdot\mathbf j_b = w + \frac{\ell}{2}\dot\psi = 0 \quad &\text{(no slip across $A$ and $B$: one and the same condition)} \\
> \mathbf v_0^C\cdot\mathbf n_C &= -u\sin\theta + \left(w - \ell\dot\psi\right)\cos\theta = 0 \quad &\text{(no slip across $C$)} \\
> w &= -\frac{\ell}{2}\dot\psi, \qquad u\sin\theta = -\frac{3\ell}{2}\dot\psi\cos\theta \quad &\text{(substitute $w$ in the condition at $C$)}
> \end{aligned}$$
>
> $$\boxed{w = -\frac{\ell}{2}\,\dot\psi, \qquad u = -\frac{3\ell}{2}\,\dot\psi\cot\theta \quad (\theta \neq 0); \qquad \theta = 0:\ \ \dot\psi = 0, \ w = 0, \ u \text{ free}}$$
>
> **Units:** $[\mathrm L][\mathrm{T^{-1}}]$ in each term
> **Meaning:** with the rear blade turned counterclockwise ($\theta$ positive and less than a right angle), forward motion ($u$ positive) needs a negative rate of $\psi$: the sledge turns clockwise, like a vehicle steered by its rear wheel. With $\theta$ zero all blades are parallel: the sledge can only slide straight along $\mathbf i_b$.

> [!derivation] Part (b): instantaneous centre of rotation
> **Law:** instantaneous axis of rotation of a plane motion; velocity field of the rigid body
> **Source:** Notes.pdf, Eq. 9.10; Notes.pdf, Eq. 9.3; [Lecture 7, Slide 9]
>
> The point $I$ of the plane of the ice with zero velocity is found from $G$ with Eq. 9.10 (the velocity of $G$ is normal to the rotation axis, so the axis meets the ice at $I$).
>
> $$\begin{aligned}
> \overrightarrow{GI} &= \frac{\boldsymbol\omega_{b0}\times\mathbf v_0^G}{\omega_{b0}^2} = \frac{\dot\psi\,\mathbf k_0\times\left(u\,\mathbf i_b + w\,\mathbf j_b\right)}{\dot\psi^2} = \frac{u\,\mathbf j_b - w\,\mathbf i_b}{\dot\psi} \quad &\text{(Eq. 9.10; cross products of the basis)} \\
> &= \frac{\ell}{2}\,\mathbf i_b - \frac{3\ell}{2}\cot\theta\,\mathbf j_b \quad &\text{(blade conditions)} \\
> \mathbf v_0^G + \dot\psi\,\mathbf k_0\times\overrightarrow{GI} &= u\,\mathbf i_b + w\,\mathbf j_b + \dot\psi\left(\frac{\ell}{2}\,\mathbf j_b + \frac{3\ell}{2}\cot\theta\,\mathbf i_b\right) = \mathbf 0 \quad &\text{(check with Eq. 9.3: both components cancel)} \\
> \frac{d}{dt}\left(\mathbf r_0^G + \overrightarrow{GI}\right) &= \mathbf v_0^G + \dot\psi\,\mathbf k_0\times\overrightarrow{GI} = \mathbf 0 \quad &\text{(the components of $\overrightarrow{GI}$ in $\mathcal B_b$ are constant for a fixed $\theta$; Poisson)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_b^I = \overrightarrow{GI} = \frac{\ell}{2}\,\mathbf i_b - \frac{3\ell}{2}\cot\theta\,\mathbf j_b}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** $I$ is where the normals to the blades meet: on the line of $A$ and $B$ (normal to their blades) and on the normal to the blade at $C$. For $\theta$ positive and less than a right angle it lies on the side of minus $\mathbf j_b$, the side towards which the sledge turns when it moves forward. With $\theta$ a right angle it is the midpoint of $AB$; as $\theta$ tends to zero it goes to infinity (pure translation). For a fixed $\theta$ the point $I$ is also fixed on the ice (last row), so $G$ moves on a circle about it.

> [!derivation] Part (c): rates of x and y
> **Law:** components of the velocity of $G$ in $\mathcal B_0$ from those in $\mathcal B_b$
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 2.6
>
> $$\begin{aligned}
> \mathbf v_0^G &= u\,\mathbf i_b + w\,\mathbf j_b = u\left(\cos\psi\,\mathbf i_0 + \sin\psi\,\mathbf j_0\right) + w\left(-\sin\psi\,\mathbf i_0 + \cos\psi\,\mathbf j_0\right) \quad &\text{(body basis in $\mathcal B_0$)} \\
> \dot x &= u\cos\psi - w\sin\psi = -\frac{3\ell}{2}\dot\psi\cot\theta\cos\psi + \frac{\ell}{2}\dot\psi\sin\psi \quad &\text{(component along $\mathbf i_0$; blade conditions)} \\
> \dot y &= u\sin\psi + w\cos\psi = -\frac{3\ell}{2}\dot\psi\cot\theta\sin\psi - \frac{\ell}{2}\dot\psi\cos\psi \quad &\text{(component along $\mathbf j_0$)}
> \end{aligned}$$
>
> $$\boxed{\dot x = \frac{\ell\dot\psi}{2}\left(\sin\psi - 3\cot\theta\cos\psi\right), \qquad \dot y = -\frac{\ell\dot\psi}{2}\left(3\cot\theta\sin\psi + \cos\psi\right)}$$
>
> **Units:** $[\mathrm L][\mathrm{T^{-1}}]$
> **Meaning:** both rates are proportional to the rate of $\psi$: one degree of freedom. The speed of $G$ is the rate of $\psi$ times the distance $GI$, the square root of one plus nine times the square of the cotangent of $\theta$, times $\ell/2$.

### Center of Mass and Inertia Tensor

The statement gives the centre of mass $G$ (at a negligible height above the ice) and the moment of inertia $I$ about the vertical axis through $G$ as data; the shape of the sledge is not given, so there is no integral to set up. For a turning sledge the model also takes $\mathbf k_0$ as a principal axis of inertia at $G$ (no products of inertia between the vertical and the horizontal axes), so the angular momentum about $G$ is vertical; in parts (e) and (f) the sledge does not turn at all and this assumption is not needed.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum about $G$ for a rotation about a principal axis; kinetic energy about $G$
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = m\left(u\,\mathbf i_b + w\,\mathbf j_b\right), \qquad \mathbf H_G = I\,\dot\psi\,\mathbf k_0 \quad &\text{(Eq. 11.3; Eq. 11.12 with $\mathbf k_0$ principal)} \\
> T_0 &= \frac12\,m\left(u^2 + w^2\right) + \frac12\,I\dot\psi^2 = \frac12\left[m\,\frac{\ell^2}{4}\left(9\cot^2\theta + 1\right) + I\right]\dot\psi^2 \quad &\text{(Eq. 11.31; blade conditions for $\theta \neq 0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf p_0 = m\,\mathbf v_0^G, \qquad \mathbf H_G = I\dot\psi\,\mathbf k_0, \qquad T_0 = \frac12\left(I + m\,\left|GI\right|^2\right)\dot\psi^2, \quad \left|GI\right|^2 = \frac{\ell^2}{4}\left(1 + 9\cot^2\theta\right)}$$
>
> **Units:** kg m/s; kg m$^2$/s; J
> **Meaning:** for a fixed $\theta$ the sledge turns about the fixed point $I$, and its kinetic energy is that of a rotation about $I$ (Steiner's moment about $I$ times one half of the square of the rate of $\psi$).

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb41-fbd.svg]]

| Force on the sledge | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf k_0$ | applied |
| Normal reactions of the ice | $A$, $B$, $C$ | $N_A\,\mathbf k_0$, $N_B\,\mathbf k_0$, $N_C\,\mathbf k_0$, each $\ge 0$ (the ice only pushes) | constraint |
| Side reactions of the blades at $A$ and $B$ | $A$, $B$ | $Y\,\mathbf j_b$ at each, equal in magnitude (statement); read here with the same sense at $A$ and $B$ | constraint |
| Side reaction of the blade at $C$ | $C$ | $Y_C\,\mathbf n_C = Y_C(-\sin\theta\,\mathbf i_b + \cos\theta\,\mathbf j_b)$ | constraint |
| Lift | $P$ | $\mathbf L = b_L\,u_b^w\,(\mathbf u_b^w\times\mathbf k_0)$, horizontal, normal to the relative wind | applied |
| Drag | $P$ | $\mathbf D = b_D\,u_b^w\,\mathbf u_b^w$, along the relative wind | applied |

No blade exerts a force along its own direction (no friction along the blades).

> [!derivation] Part (d): aerodynamic forces at P
> **Law:** relative velocity of the wind with respect to the sledge; velocity field of the rigid body; magnitudes of the statement
> **Source:** Notes.pdf, Eq. 9.3; Problems.pdf, p. 70
>
> The relative wind at the sail is the wind velocity minus the velocity of the body point $P$. The lift is normal to it in the horizontal plane; of the two normal directions, the one along the relative wind crossed with $\mathbf k_0$ is taken, which is the side for which the statement asks $\mathbf L\cdot\mathbf i_b \ge 0$ in part (e) (the other side is the sail set on the other tack).
>
> $$\begin{aligned}
> \mathbf v_0^P &= \mathbf v_0^G + \dot\psi\,\mathbf k_0\times\ell\,\mathbf k_0 = \mathbf v_0^G \quad &\text{(Eq. 9.3; $\mathbf k_0\times\mathbf k_0 = \mathbf 0$)} \\
> \mathbf u_b^w &= U_\infty\,\mathbf j_0 - \mathbf v_0^G = \left(U_\infty\sin\psi - u\right)\mathbf i_b + \left(U_\infty\cos\psi - w\right)\mathbf j_b \quad &\text{(relative velocity; $\mathbf j_0$ in $\mathcal B_b$)} \\
> \left|\mathbf u_b^w\times\mathbf k_0\right| &= u_b^w, \qquad \mathbf L = b_L\,u_b^w\left(\mathbf u_b^w\times\mathbf k_0\right), \qquad \mathbf D = b_D\,u_b^w\,\mathbf u_b^w \quad &\text{(normal to both; magnitudes $b_L (u_b^w)^2$ and $b_D (u_b^w)^2$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf L + \mathbf D = u_b^w\left[b_L\left(\mathbf u_b^w\times\mathbf k_0\right) + b_D\,\mathbf u_b^w\right] \ \text{ at } P, \qquad \mathbf u_b^w = U_\infty\,\mathbf j_0 - \mathbf v_0^G}$$
>
> **Units:** kg/m times m$^2$/s$^2$: N
> **Meaning:** the forces depend on the motion of the sledge through the relative wind; at rest the relative wind is the wind itself.

> [!derivation] Part (d): resultant force and moment about G
> **Law:** sum of forces; moments about $G$ by determinants expanded along the first row
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 2.6
>
> Write $F_{a1}$ and $F_{a2}$ for the components of $\mathbf L + \mathbf D$ along $\mathbf i_b$ and $\mathbf j_b$. Arms from the blade box; the weight acts at $G$.
>
> $$\begin{aligned}
> \mathbf F &= \left(F_{a1} - Y_C\sin\theta\right)\mathbf i_b + \left(F_{a2} + 2Y + Y_C\cos\theta\right)\mathbf j_b + \left(N_A + N_B + N_C - mg\right)\mathbf k_0 \quad &\text{(sum by components)} \\
> \overrightarrow{GA}\times\left(Y\,\mathbf j_b + N_A\,\mathbf k_0\right) &= \begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_0 \cr \ell/2 & \sqrt3\,\ell/2 & 0 \cr 0 & Y & N_A \end{vmatrix} = \frac{\sqrt3\,\ell}{2}N_A\,\mathbf i_b - \frac{\ell}{2}N_A\,\mathbf j_b + \frac{\ell}{2}Y\,\mathbf k_0 \quad &\text{(expand along the first row)} \\
> \overrightarrow{GB}\times\left(Y\,\mathbf j_b + N_B\,\mathbf k_0\right) &= \begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_0 \cr \ell/2 & -\sqrt3\,\ell/2 & 0 \cr 0 & Y & N_B \end{vmatrix} = -\frac{\sqrt3\,\ell}{2}N_B\,\mathbf i_b - \frac{\ell}{2}N_B\,\mathbf j_b + \frac{\ell}{2}Y\,\mathbf k_0 \quad &\text{(expand along the first row)} \\
> \overrightarrow{GC}\times\left(Y_C\,\mathbf n_C + N_C\,\mathbf k_0\right) &= \begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_0 \cr -\ell & 0 & 0 \cr -Y_C\sin\theta & Y_C\cos\theta & N_C \end{vmatrix} = \ell N_C\,\mathbf j_b - \ell Y_C\cos\theta\,\mathbf k_0 \quad &\text{(expand along the first row)} \\
> \overrightarrow{GP}\times\left(\mathbf L + \mathbf D\right) &= \begin{vmatrix} \mathbf i_b & \mathbf j_b & \mathbf k_0 \cr 0 & 0 & \ell \cr F_{a1} & F_{a2} & 0 \end{vmatrix} = -\ell F_{a2}\,\mathbf i_b + \ell F_{a1}\,\mathbf j_b \quad &\text{(expand along the first row)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_G = \left[\frac{\sqrt3\,\ell}{2}\left(N_A - N_B\right) - \ell F_{a2}\right]\mathbf i_b + \left[\ell N_C + \ell F_{a1} - \frac{\ell}{2}\left(N_A + N_B\right)\right]\mathbf j_b + \ell\left(Y - Y_C\cos\theta\right)\mathbf k_0}$$
>
> **Units:** N; N m
> **Meaning:** the sail force, applied at the height $\ell$, tilts the sledge about horizontal axes; the blades answer with unequal normal reactions. The equal side reactions at $A$ and $B$ (statement) leave five reaction unknowns.

> [!derivation] Equations of motion
> **Law:** Newton's second law for the centre of mass; moment equation about the centre of mass
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 4]; [Lecture 10, Slide 5]
>
> The pole $G$ is the centre of mass, so Eq. 12.13 has no term in the velocity of the pole, even though $G$ accelerates. While the blades stay on the ice the sledge does not tilt, and with $\mathbf k_0$ principal the derivative of the angular momentum about $G$ is $I$ times the second rate of $\psi$ along $\mathbf k_0$.
>
> $$\begin{aligned}
> m\left(\dot u - w\dot\psi\right) &= F_{a1} - Y_C\sin\theta \quad &\text{(force along $\mathbf i_b$)} \\
> m\left(\dot w + u\dot\psi\right) &= F_{a2} + 2Y + Y_C\cos\theta \quad &\text{(force along $\mathbf j_b$)} \\
> 0 &= N_A + N_B + N_C - mg \quad &\text{(force along $\mathbf k_0$: no vertical motion)} \\
> 0 &= \frac{\sqrt3\,\ell}{2}\left(N_A - N_B\right) - \ell F_{a2} \quad &\text{(moment along $\mathbf i_b$: no roll)} \\
> 0 &= \ell N_C + \ell F_{a1} - \frac{\ell}{2}\left(N_A + N_B\right) \quad &\text{(moment along $\mathbf j_b$: no pitch)} \\
> I\ddot\psi &= \ell\left(Y - Y_C\cos\theta\right) \quad &\text{(moment along $\mathbf k_0$)}
> \end{aligned}$$
>
> $$\boxed{\text{six equations for } \psi(t),\ Y,\ Y_C,\ N_A,\ N_B,\ N_C, \quad \text{with } u, w \text{ from the blade conditions, for } \theta \neq 0}$$
>
> **Units:** N in the force equations; N m in the moment equations
> **Meaning:** six unknowns, the coordinate $\psi$ (which gives $u$ and $w$) and five reactions, for six equations. The motion is valid while the three normal reactions stay non-negative; when one reaches zero the sledge starts to tip.

#### Sledge at psi and theta zero

> [!derivation] Part (e): largest wind speed without tipping, from rest
> **Law:** equations of motion with $\psi$ and $\theta$ zero; unilateral contact (normal reactions non-negative)
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 13.1
>
> With $\theta$ zero the blade conditions give a zero rate of $\psi$ and a zero $w$ (blade box), at every instant, so $\psi$ stays zero and $\mathcal B_b$ is $\mathcal B_0$. At rest the relative wind is the wind, $U_\infty\,\mathbf j_b$; with $b_D$ zero only the lift acts.
>
> $$\begin{aligned}
> \mathbf L &= b_L\,U_\infty\left(U_\infty\,\mathbf j_b\times\mathbf k_0\right) = b_L U_\infty^2\,\mathbf i_b, \qquad F_{a1} = L = b_L U_\infty^2, \quad F_{a2} = 0 \quad &\text{(part (d); $\mathbf j_b\times\mathbf k_0 = \mathbf i_b$: forward, as the statement asks)} \\
> m\dot u &= L, \qquad 0 = 2Y + Y_C, \qquad 0 = \ell\left(Y - Y_C\right) \;\Rightarrow\; Y = Y_C = 0 \quad &\text{(forces in the plane; moment along $\mathbf k_0$)} \\
> N_A &= N_B, \qquad \frac{\ell}{2}\left(N_A + N_B\right) = \ell N_C + \ell L \quad &\text{(moments along $\mathbf i_b$ and $\mathbf j_b$)} \\
> N_A + N_B &= 2N_C + 2L, \qquad 2N_C + 2L + N_C = mg \quad &\text{(multiply by $2/\ell$; vertical force)} \\
> N_C &= \frac{mg - 2L}{3}, \qquad N_A = N_B = \frac{mg + L}{3} \quad &\text{(solve)} \\
> N_C \ge 0 &\;\Leftrightarrow\; b_L U_\infty^2 \le \frac{mg}{2} \quad &\text{(the rear blade must stay on the ice)}
> \end{aligned}$$
>
> $$\boxed{U_{\infty,\max} = \sqrt{\frac{mg}{2\,b_L}}}$$
>
> **Units:** $\sqrt{\mathrm N/(\mathrm{kg/m})} = \sqrt{\mathrm{m^2/s^2}}$, m/s
> **Meaning:** the lift pushes the sledge forward, at the height $\ell$ of the sail, and nothing resists it along the blades: the sledge accelerates at $L/m$. Its moment about $G$ pitches the sledge forward, unloading the rear blade $C$ and loading $A$ and $B$; the sledge tips about the line $AB$ when the lift reaches half the weight.

![[attachments/EM-SOL/rb41-wind.svg]]

> [!derivation] Part (f): largest steady speed
> **Law:** force equation along $\mathbf i_b$ with the relative wind of a moving sledge; steady motion
> **Source:** Notes.pdf, Eq. 12.8; Problems.pdf, p. 70
>
> With $\psi$ and $\theta$ zero the sledge moves along $\mathbf i_0$ with the speed $v$ (zero $w$ and rate of $\psi$). The blades take every force along $\mathbf j_0$; only the forward component matters.
>
> $$\begin{aligned}
> \mathbf u_b^w &= U_\infty\,\mathbf j_0 - v\,\mathbf i_0, \qquad u_b^w = \sqrt{U_\infty^2 + v^2} \quad &\text{(relative wind; Pythagoras)} \\
> \mathbf u_b^w\times\mathbf k_0 &= U_\infty\left(\mathbf j_0\times\mathbf k_0\right) - v\left(\mathbf i_0\times\mathbf k_0\right) = U_\infty\,\mathbf i_0 + v\,\mathbf j_0 \quad &\text{($\mathbf j_0\times\mathbf k_0 = \mathbf i_0$, $\mathbf i_0\times\mathbf k_0 = -\mathbf j_0$)} \\
> F_{a1} &= \sqrt{U_\infty^2 + v^2}\left(b_L U_\infty - b_D v\right) \quad &\text{(component of $\mathbf L + \mathbf D$ along $\mathbf i_0$)} \\
> m\dot v &= \sqrt{U_\infty^2 + v^2}\left(b_L U_\infty - b_D v\right) \quad &\text{(force along $\mathbf i_b$; no blade force along it)} \\
> \dot v &= 0 \;\Leftrightarrow\; b_L U_\infty - b_D v = 0 \quad &\text{(steady motion; the square root is positive)}
> \end{aligned}$$
>
> $$\boxed{v_{\max} = \frac{b_L}{b_D}\,U_\infty}$$
>
> **Units:** dimensionless ratio times m/s
> **Meaning:** below this speed the forward force is positive and the sledge speeds up; above it, negative: it is the largest speed at which the sledge can travel steadily. It exceeds the wind speed when $b_L$ is larger than $b_D$, as with real ice yachts: the lift, normal to the relative wind, keeps a forward component however fast the sledge goes.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Kinematics | $\mathbf r^G = x\,\mathbf i_0 + y\,\mathbf j_0$, $\mathbf v^G = \dot x\,\mathbf i_0 + \dot y\,\mathbf j_0$, $\mathbf a^G = \ddot x\,\mathbf i_0 + \ddot y\,\mathbf j_0$, $\boldsymbol\omega = \dot\psi\,\mathbf k_0$, $\boldsymbol\alpha = \ddot\psi\,\mathbf k_0$ |
| (b) Instantaneous centre | $\mathbf r_b^I = \overrightarrow{GI} = \tfrac{\ell}{2}\,\mathbf i_b - \tfrac{3\ell}{2}\cot\theta\,\mathbf j_b$ |
| (c) Rates of $x$, $y$ | $\dot x = \tfrac{\ell\dot\psi}{2}(\sin\psi - 3\cot\theta\cos\psi)$, $\dot y = -\tfrac{\ell\dot\psi}{2}(3\cot\theta\sin\psi + \cos\psi)$ |
| (d) Forces | $-mg\,\mathbf k_0$ at $G$; $N_A\mathbf k_0 + Y\mathbf j_b$ at $A$; $N_B\mathbf k_0 + Y\mathbf j_b$ at $B$; $N_C\mathbf k_0 + Y_C\mathbf n_C$ at $C$; $\mathbf L = b_L u_b^w(\mathbf u_b^w\times\mathbf k_0)$ and $\mathbf D = b_D u_b^w\,\mathbf u_b^w$ at $P$, $\mathbf u_b^w = U_\infty\mathbf j_0 - \mathbf v_0^G$ |
| (e) No tipping from rest | $U_\infty \le \sqrt{mg/(2b_L)}$ (then $N_C = (mg - 2L)/3 \ge 0$) |
| (f) Largest steady speed | $v_{\max} = b_L U_\infty/b_D$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with a second route and limiting cases.

> [!derivation] Check: the tipping limit from moments about the line AB
> **Law:** moment equation about a point of the line $AB$ with the inertia term of an accelerating pole
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 2.6
>
> Take the pole at $M$, the midpoint of $AB$, at $\ell/2$ ahead of $G$; at the limit $N_C$ is zero. The sledge does not rotate, so the angular momentum about $M$ is $\overrightarrow{MG}$ crossed with the momentum, whose derivative is $\overrightarrow{MG}$ crossed with $m$ times the acceleration of $G$; $G$ is on the ice, so that acceleration, along $\mathbf i_b$, is parallel to $\overrightarrow{MG}$ and the product vanishes.
>
> $$\begin{aligned}
> \overrightarrow{MG}\times\left(-mg\,\mathbf k_0\right) &= -\frac{\ell}{2}\,\mathbf i_b\times\left(-mg\,\mathbf k_0\right) = -\frac{\ell}{2}\,mg\,\mathbf j_b \quad &\text{(weight at $G$; $\mathbf i_b\times\mathbf k_0 = -\mathbf j_b$)} \\
> \overrightarrow{MP}\times L\,\mathbf i_b &= \left(-\frac{\ell}{2}\,\mathbf i_b + \ell\,\mathbf k_0\right)\times L\,\mathbf i_b = \ell L\,\mathbf j_b \quad &\text{(lift at $P$; $\mathbf k_0\times\mathbf i_b = \mathbf j_b$)} \\
> \ell L - \frac{\ell}{2}\,mg &= 0 \;\Rightarrow\; L = \frac{mg}{2} \quad &\text{(the reactions at $A$ and $B$ have no moment about $\mathbf j_b$: their lines cut the line $AB$, and the moments about $\mathbf i_b$ cancel because $N_A = N_B$)}
> \end{aligned}$$
>
> $$\boxed{b_L U_{\infty,\max}^2 = \frac{mg}{2}}$$
>
> **Units:** N m before the division by $\ell$
> **Meaning:** the same limit as part (e): the lever arm of the lift about the tipping line is $\ell$, that of the weight $\ell/2$.

**Limiting cases and consistency:**

* **Blade at C across the axis.** With $\theta$ a right angle the cotangent vanishes: the forward speed is zero and $G$ moves sideways with the rate of $\psi$ times $\ell/2$, the sledge pivoting about the midpoint of $AB$, which is the centre of part (b).
* **Straight blades.** As $\theta$ tends to zero, $I$ recedes to infinity and the rate of $\psi$ needed for a given forward speed tends to zero: the straight sliding of parts (e) and (f).
* **No drag.** With $b_D$ zero the forward force of part (f) is positive at every speed: no finite steady speed exists, in agreement with the ratio of part (f).
* **No lift.** With $b_L$ zero the steady speed is zero: a sledge pushed only by drag cannot sail across the wind, since the drag then has no component along $\mathbf i_0$ at rest and opposes any motion along it.
* **Dimensions.** $b_L$ times a squared speed is a force; $mg$ over $b_L$ is a squared speed; $b_L/b_D$ is dimensionless.

> [!example] Interactive simulator
> sim: {"archetype": "rb-planar-dynamics", "title": "Sail sledge turning about its instantaneous centre I (RB-41)", "intro": "Top view of the ice, k0 out of the paper; gravity points into the paper and is not drawn. Angles read from the figure: ψ = 20° and the blade at C turned by θ = 60°; sample values ℓ = 1 m, m = 1 kg, I = 1 kg m², ψ̇ = 1 rad/s, and for parts (e) and (f) b_L = 0.5 kg/m, b_D = 0.1 kg/m, U∞ = 2 m/s, g = 9.81 m/s². With θ fixed and not zero the sledge turns about the point I of part (b), fixed on the ice: the archetype turns the body about its pivot, labelled A, which is I here, placed at the origin of the view. With θ = 60° the point I falls on the blade B, so the arrow GB ends at I. The blue arrows go from G to the blades A, B and C (the arrow GC lies on the axis of the sledge); the weight is normal to the ice, so its arrow mg reduces to a point at G. The archetype measures the angle of IG from the upward vertical, so the slider shows ψ + 30°. The orange arrow is the relative wind u_b^w = U∞ j0 − v_G (scaled by 0.3).", "params": {"shape": "bar", "L": 0, "px": 0.5, "py": -0.8660254, "zero": "up", "thetadot": 1.0, "gx": 0, "gy": 0, "extent": 2.0, "l": 1.0, "m": 1.0, "Ig": 1.0, "thC": 60.0, "bL": 0.5, "bD": 0.1, "U": 2.0, "g": 9.81}, "defaults": {"theta": 50.0}, "sliders": {"theta": {"label": "ψ + 30° (as θ)"}}, "readouts": [{"label": "Attitude ψ = slider − 30°", "expr": "deg(theta - pi/6)", "unit": "deg", "digits": 1}, {"label": "(b) GI · i_b = ℓ/2", "expr": "l/2", "unit": "m", "digits": 4}, {"label": "(b) GI · j_b = −(3ℓ/2) cot θ", "expr": "-1.5*l*(1/tan(rad(thC)))", "unit": "m", "digits": 4}, {"label": "|GI| = (ℓ/2) √(1 + 9 cot²θ)", "expr": "l/2*sqrt(1 + 9*(1/tan(rad(thC)))^2)", "unit": "m", "digits": 4}, {"label": "Blade conditions: v_G · j_b = −(ℓ/2) ψ̇", "expr": "-l/2*thetadot", "unit": "m/s", "digits": 4}, {"label": "Blade conditions: v_G · i_b = −(3ℓ/2) ψ̇ cot θ", "expr": "-1.5*l*thetadot*(1/tan(rad(thC)))", "unit": "m/s", "digits": 4}, {"label": "(c) ẋ = (ℓψ̇/2)(sin ψ − 3 cot θ cos ψ)", "expr": "l*thetadot/2*(sin(theta - pi/6) - 3*(1/tan(rad(thC)))*cos(theta - pi/6))", "unit": "m/s", "digits": 4}, {"label": "(c) ẏ = −(ℓψ̇/2)(3 cot θ sin ψ + cos ψ)", "expr": "-l*thetadot/2*(3*(1/tan(rad(thC)))*sin(theta - pi/6) + cos(theta - pi/6))", "unit": "m/s", "digits": 4}, {"label": "T0 = ½ (I + m |GI|²) ψ̇²", "expr": "0.5*(Ig + m*l^2/4*(1 + 9*(1/tan(rad(thC)))^2))*thetadot^2", "unit": "J", "digits": 4}, {"label": "(e) U∞,max = √(m g / (2 b_L)), at ψ = θ = 0", "expr": "sqrt(m*g/(2*bL))", "unit": "m/s", "digits": 4}, {"label": "(e) N_C = (m g − 2L)/3 with L = b_L U∞², at rest", "expr": "(m*g - 2*bL*U^2)/3", "unit": "N", "digits": 4}, {"label": "(f) v_max = (b_L / b_D) U∞", "expr": "bL/bD*U", "unit": "m/s", "digits": 4}], "vectors": [{"label": "GA", "at": ["xG", "yG", "0"], "comp": ["l/2*cos(theta - pi/6) - sqrt(3)*l/2*sin(theta - pi/6)", "l/2*sin(theta - pi/6) + sqrt(3)*l/2*cos(theta - pi/6)", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "GB", "at": ["xG", "yG", "0"], "comp": ["l/2*cos(theta - pi/6) + sqrt(3)*l/2*sin(theta - pi/6)", "l/2*sin(theta - pi/6) - sqrt(3)*l/2*cos(theta - pi/6)", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "GC", "at": ["xG", "yG", "0"], "comp": ["-l*cos(theta - pi/6)", "-l*sin(theta - pi/6)", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "u_w", "at": ["xG", "yG", "0"], "comp": ["thetadot*yG", "U - thetadot*xG", "0"], "scale": 0.3, "cls": "m3-acc"}]}

---

