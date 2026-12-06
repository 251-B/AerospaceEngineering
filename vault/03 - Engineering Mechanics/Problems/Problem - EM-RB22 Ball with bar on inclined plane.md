---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-22
title: "Problem RB-22: Ball with bar on inclined plane"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-22: Ball with bar on inclined plane"
heading_solution: "Problem RB-22: Ball with bar on inclined plane"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-22: Ball with bar on inclined plane

## Statement

A heavy, solid, homogeneous sphere of mass $M$ and radius $R$ moves on top of an inclined plane that forms an angle $\gamma$ with the horizontal. The sphere is always in contact with the plane. A stiff rod of negligible mass traverses the sphere through a small diametral perforation. The sphere can slide along and rotate about the rod freely, without any friction. The interaction between the rod and the sphere can be reduced to a resultant force and a resultant torque with respect to the center of mass of the sphere, $G$. These are unknown reactions until the problem is solved. One end of the rod is fixed at point $O$ of the inclined plane. The rod is free to turn in any direction but it does not rotate along its longitudinal axis.

To study the motion of the sphere, we define the inertial reference frame $S\{Oxyz\}$ with origin at $O$, the $x$ axis pointing downward along the maximum slope line of the plane, and the $z$ axis pointing upward perpendicular to the plane. We also define an auxiliary rotating reference frame $S_2\{Ox_2y_2z_2\}$, where $x_2$ always contains the point $P$ of contact of the sphere with the plane, and $z_2 \equiv z$. In order to describe the state of the system, we will use the angle $\theta$ between $x$ and $x_2$, the distance $d = |\overline{OP}|$, and the rotation angle $\phi$ of the sphere about the rod. For convenience, we also define the angle $\beta$ between the plane and the rod. Note that $\tan \beta = R/d$.

![[attachments/EM/T8-RB22-figure.png]]
*Figure: Heavy sphere on the inclined plane with the rod through its diametral perforation, the axes $x$, $y$, $z$ at $O$, the auxiliary axes $x_2$, $y_2$, the point $P$ of contact, the distance $d$, the angles $\theta$, $\beta$, $\phi$, the inclination $\gamma$ and the gravity $g$. Source: Problems.pdf, p. 52.*

You are asked to:

* **(a)** Choose the minimum number of variables (linear or angular coordinates) in order to fully determine the position and orientation of the sphere.
* **(b)** Write the general expression for the angular velocity and angular acceleration of the sphere ($\boldsymbol\omega$ and $\boldsymbol\alpha$), and the velocity and acceleration of $G$ ($\mathbf v_G$ and $\mathbf a_G$), as a function of $\theta$, $d$, $\phi$ and their derivatives.

Consider first that the friction of the sphere with the inclined plane is infinite, so that it cannot slip with respect to the plane.

* **(c)** Relate the velocity of the center of mass $G$ and the velocity of $P$, and use this to express the time derivatives $\dot d$ and $\dot\phi$ in terms of $\dot\theta$ and the angle $\beta$ formed by the rod with the plane.
* **(d)** Identify all the components of reaction forces and reaction torques acting on the rod alone. Using the balance of forces and torques on the rod, express all reaction forces and torques as a function of only two force components.
* **(e)** Identify all the components of forces and torques acting on the sphere, and reduce them to a sum of forces and a sum of torques on $G$ in terms of the unit vectors of $S_2$.
* **(f)** Obtain a closed set of six differential equations that would provide the evolution of $\theta$ and the 5 unknowns mentioned in the previous question. Note that you do not need to solve any of these equations.
* **(g)** If the system is in equilibrium when $\theta = 0$, then compute the reaction force between the rod and the sphere. Compute also the normal reaction and the friction force between the sphere and the inclined plane.
* **(h)** Linearize the equation obtained in the previous question and study the small oscillations about this equilibrium position when the system is released with zero initial velocity and a small nonzero value of $\theta \ll 1$. What is the frequency of these oscillations as a function of the parameters of the problem?

Consider now that the inclined plane is frictionless instead:

* **(i)** What changes in this case? Adapt the differential equations to the new case.
* **(j)** If the center of the sphere is initially located at $\mathbf r_{G0} = 2R\mathbf i + 3R\mathbf j + R\mathbf k$ and has an initial velocity $\mathbf v_{G0} = -\sqrt{Rg}(\mathbf i + \mathbf j)$, derive the initial conditions that are necessary to integrate the differential equations.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous solid sphere $b$ of mass $M$, radius $R$ and centre $G$, always touching a fixed plane inclined at the angle $\gamma$; the contact point is $P$. A rigid massless rod, pinned at the point $O$ of the plane, passes through a small diametral hole of the sphere; the sphere slides along the rod and turns about it without friction. Gravity acts downwards.
* **Horizontal frame:** $S_h\{O; \mathbf I, \mathbf j, \mathbf K\}$, with $\mathbf K$ vertical upwards, $\mathbf j$ the horizontal line of the plane and $\mathbf I$ horizontal, towards the side where the plane goes down.
* **Fixed frame:** $S\{O; \mathbf i, \mathbf j, \mathbf k\}$, the frame $Oxyz$ of the statement: $\mathbf i$ down the line of maximum slope, $\mathbf k$ normal to the plane, upwards, and $\mathbf j$ completing a right-handed basis (horizontal). The plane is at rest, so this frame is inertial.
* **Auxiliary frame:** $S_2\{O; \mathbf i_2, \mathbf j_2, \mathbf k\}$, turned by $\theta$ about $\mathbf k$, with $\mathbf i_2$ along $OP$, as the statement defines it.
* **Frame of the rod:** $S_3\{O; \mathbf u, \mathbf j_2, \mathbf w\}$, with $\mathbf u$ along the rod from $O$ to $G$ (at the angle $\beta$ above the plane), $\mathbf j_2$ normal to the rod and parallel to the plane, and $\mathbf w$ normal to the rod in the vertical plane of $\mathbf i_2$ and $\mathbf k$. Read from the figure: $\varphi$ is drawn at $G$ from this normal line, so the rod is taken as carried by the two rotations $\theta$ (about $\mathbf k$) and $\beta$ (about $\mathbf j_2$), as by a universal joint at $O$; this is the reading of "free to turn in any direction but it does not rotate along its longitudinal axis". The angular velocity of this frame has an axial component equal to the rate of $\theta$ times the sine of $\beta$; with another convention for the rod, only the definition of $\varphi$ (and its rate in part (c)) changes, not the forces or the motion of $G$.
* **Body frame:** $S_b\{G; \mathbf u, \mathbf e_2, \mathbf e_3\}$, turned by $\varphi$ about the rod.
* **Part (a), coordinates:** a free body has six coordinates. Contact with the plane (no penetration, Notes.pdf, Eq. 13.1) fixes the height of $G$ at $R$: five remain, the two coordinates of $P$ in the plane and three angles. The rod is free to turn about $O$, so it imposes nothing on the position of $G$ (it simply points from $O$ to $G$), but the hole aligns a body diameter with the rod: two conditions on the orientation. Three coordinates remain: $\theta$ and $d$ (the polar coordinates of $P$ in the plane) and $\varphi$; $\beta$ is a function of $d$.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the sphere, homogeneous | $M$ | kg |
| Radius | $R$ | m |
| Inclination of the plane | $\gamma$ | rad |
| Rod | massless, rigid, pinned at $O$; smooth along and about its axis | - |
| Angle of the rod with the plane | $\beta$, with tangent $R/d$ | rad |
| Gravity | $g$, along $-\mathbf K$ | m/s$^2$ |
| Initial state, part (j) | $\mathbf r_{G0} = 2R\,\mathbf i + 3R\,\mathbf j + R\,\mathbf k$, $\mathbf v_{G0} = -\sqrt{Rg}\,(\mathbf i + \mathbf j)$ | m, m/s |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb22-rot-gamma.svg]]

> [!derivation] Basis of the plane: rotation by gamma about j
> **Law:** simple rotation about the second axis, positive by the right-hand rule
> **Source:** Notes.pdf, Sec. 9.2; Notes.pdf, Eq. 9.16; [Lecture 7, Slide 12]
>
> View with $\mathbf j$ pointing into the paper (⊗), $\mathbf I$ to the right and $\mathbf K$ up; this view is right-handed because the product of $\mathbf K$ and $\mathbf I$ is $\mathbf j$, and a positive rotation about an axis pointing into the paper looks clockwise. Triangle of $\mathbf i$: hypotenuse 1 down the slope, adjacent leg along $\mathbf I$ (cosine of $\gamma$), opposite leg along minus $\mathbf K$ (sine). Triangle of $\mathbf k$: hypotenuse 1 along the normal, adjacent leg along $\mathbf K$ (cosine), opposite leg along $\mathbf I$ (sine).
>
> $$\begin{aligned}
> \mathbf i &= \cos\gamma\,\mathbf I - \sin\gamma\,\mathbf K, \qquad \mathbf k = \sin\gamma\,\mathbf I + \cos\gamma\,\mathbf K \quad &\text{(legs of the two triangles)} \\
> [{}_hR_0] &= \begin{bmatrix} \cos\gamma & 0 & \sin\gamma \cr 0 & 1 & 0 \cr -\sin\gamma & 0 & \cos\gamma \end{bmatrix} \quad &\text{(columns: $\mathbf i$, $\mathbf j$, $\mathbf k$ in $\mathcal B_h$)} \\
> \det[{}_hR_0] &= 1\cdot\left(\cos^2\gamma + \sin^2\gamma\right) = 1 \quad &\text{(expand along the second row)} \\
> [{}_hR_0][{}_hR_0]^T &= \begin{bmatrix} \cos^2\gamma + \sin^2\gamma & 0 & -\cos\gamma\sin\gamma + \sin\gamma\cos\gamma \cr 0 & 1 & 0 \cr -\sin\gamma\cos\gamma + \cos\gamma\sin\gamma & 0 & \sin^2\gamma + \cos^2\gamma \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf K &= -\sin\gamma\,\mathbf i + \cos\gamma\,\mathbf k \quad &\text{(third row: the inverse is the transpose)} \\
> M\,\mathbf g &= -Mg\,\mathbf K = Mg\sin\gamma\,\mathbf i - Mg\cos\gamma\,\mathbf k \quad &\text{(weight in the basis of the plane)}
> \end{aligned}$$
>
> $$\boxed{M\,\mathbf g = Mg\sin\gamma\,\mathbf i - Mg\cos\gamma\,\mathbf k}$$
>
> **Units:** dimensionless matrix; N
> **Meaning:** the weight pulls the sphere down the slope, along $\mathbf i$, and presses it against the plane.

![[attachments/EM-SOL/rb22-rot-theta.svg]]

> [!derivation] Auxiliary basis: rotation by theta about k
> **Law:** simple rotation about the third axis; right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; Notes.pdf, Sec. 9.2
>
> View of the plane from above with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right and $\mathbf j$ up; a positive $\theta$ turns counterclockwise. Triangle of $\mathbf i_2$: hypotenuse 1, adjacent leg along $\mathbf i$ (cosine), opposite leg along $\mathbf j$ (sine). Triangle of $\mathbf j_2$: adjacent leg along $\mathbf j$ (cosine), opposite leg along minus $\mathbf i$ (sine), because the counterclockwise turn carries the tip of $\mathbf j$ to the left.
>
> $$\begin{aligned}
> \mathbf i_2 &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \qquad \mathbf j_2 = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(legs of the two triangles)} \\
> [{}_0R_2] &= \begin{bmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_2$, $\mathbf j_2$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_2] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_2][{}_0R_2]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf i &= \cos\theta\,\mathbf i_2 - \sin\theta\,\mathbf j_2 \quad &\text{(first row: the inverse is the transpose)} \\
> \boldsymbol\omega_{20} &= \dot\theta\,\mathbf k, \qquad \dot{\mathbf i}_2 = \dot\theta\,\mathbf k\times\mathbf i_2 = \dot\theta\,\mathbf j_2, \qquad \dot{\mathbf j}_2 = \dot\theta\,\mathbf k\times\mathbf j_2 = -\dot\theta\,\mathbf i_2 \quad &\text{(Poisson)} \\
> M\,\mathbf g &= Mg\sin\gamma\cos\theta\,\mathbf i_2 - Mg\sin\gamma\sin\theta\,\mathbf j_2 - Mg\cos\gamma\,\mathbf k \quad &\text{(weight in $\mathcal B_2$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_2 = \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \qquad \boldsymbol\omega_{20} = \dot\theta\,\mathbf k, \qquad M\,\mathbf g = Mg\sin\gamma\left(\cos\theta\,\mathbf i_2 - \sin\theta\,\mathbf j_2\right) - Mg\cos\gamma\,\mathbf k}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$; N
> **Meaning:** for positive $\theta$ the downhill pull has a component along minus $\mathbf j_2$, which turns $OP$ back towards the line of maximum slope.

![[attachments/EM-SOL/rb22-rod-section.svg]]

> [!derivation] Frame of the rod: rotation by beta about j2, and the rate of beta
> **Law:** simple rotation about the second axis; right triangle of the rod; chain rule
> **Source:** Notes.pdf, Sec. 9.2; Notes.pdf, Eq. 9.17; Notes.pdf, Eq. 2.6
>
> Vertical section through $O$, $P$ and $G$, with $\mathbf i_2$ to the right, $\mathbf k$ up and $\mathbf j_2$ pointing into the paper (⊗). Right triangle $OPG$: the leg $d$ along the plane from $O$ to $P$, the leg $R$ from $P$ to $G$ along the normal, and the hypotenuse $OG$ of length $L$, along the rod; $\beta$ is the angle at $O$. The rod turns counterclockwise as seen, which is a rotation about minus $\mathbf j_2$. Triangle of $\mathbf u$: adjacent leg along $\mathbf i_2$ (cosine), opposite leg along $\mathbf k$ (sine). Triangle of $\mathbf w$: adjacent leg along $\mathbf k$ (cosine), opposite leg along minus $\mathbf i_2$ (sine): the tip of $\mathbf k$ moves to the left.
>
> $$\begin{aligned}
> L &= \sqrt{d^2 + R^2}, \qquad \cos\beta = \frac dL, \qquad \sin\beta = \frac RL, \qquad \tan\beta = \frac Rd \quad &\text{(right triangle $OPG$)} \\
> \mathbf u &= \cos\beta\,\mathbf i_2 + \sin\beta\,\mathbf k, \qquad \mathbf w = -\sin\beta\,\mathbf i_2 + \cos\beta\,\mathbf k \quad &\text{(legs of the triangles of the unit vectors)} \\
> [{}_2R_3] &= \begin{bmatrix} \cos\beta & 0 & -\sin\beta \cr 0 & 1 & 0 \cr \sin\beta & 0 & \cos\beta \end{bmatrix} \quad &\text{(columns: $\mathbf u$, $\mathbf j_2$, $\mathbf w$ in $\mathcal B_2$)} \\
> \det[{}_2R_3] &= 1\cdot\left(\cos^2\beta + \sin^2\beta\right) = 1 \quad &\text{(expand along the second row)} \\
> [{}_2R_3][{}_2R_3]^T &= \begin{bmatrix} \cos^2\beta + \sin^2\beta & 0 & \cos\beta\sin\beta - \sin\beta\cos\beta \cr 0 & 1 & 0 \cr \sin\beta\cos\beta - \cos\beta\sin\beta & 0 & \sin^2\beta + \cos^2\beta \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf u\times\mathbf j_2 &= \cos\beta\,\mathbf i_2\times\mathbf j_2 + \sin\beta\,\mathbf k\times\mathbf j_2 = \cos\beta\,\mathbf k - \sin\beta\,\mathbf i_2 = \mathbf w \quad &\text{(the triad is right-handed)} \\
> \frac{d}{dt}\tan\beta &= \frac{\dot\beta}{\cos^2\beta} = -\frac{R\,\dot d}{d^2} \quad &\text{(chain rule on both sides of the tangent)} \\
> \dot\beta &= -\frac{R\,\dot d}{d^2}\cdot\frac{d^2}{d^2 + R^2} = -\frac{R\,\dot d}{d^2 + R^2} \quad &\text{(square of the cosine from the triangle)} \\
> \boldsymbol\omega_{32} &= -\dot\beta\,\mathbf j_2, \qquad \boldsymbol\omega_{30} = \dot\theta\,\mathbf k - \dot\beta\,\mathbf j_2 \quad &\text{(rotation about minus $\mathbf j_2$; composition, Eq. 9.21)}
> \end{aligned}$$
>
> $$\boxed{\mathbf u = \cos\beta\,\mathbf i_2 + \sin\beta\,\mathbf k, \qquad \mathbf w = -\sin\beta\,\mathbf i_2 + \cos\beta\,\mathbf k, \qquad \dot\beta = -\frac{R\,\dot d}{d^2 + R^2}, \qquad \boldsymbol\omega_{30} = \dot\theta\,\mathbf k - \dot\beta\,\mathbf j_2}$$
>
> **Units:** dimensionless; $\dot\beta$ in $[\mathrm L][\mathrm{L\,T^{-1}}]/[\mathrm{L^2}] = [\mathrm{T^{-1}}]$
> **Meaning:** when the sphere moves away from $O$ the rod flattens: $\beta$ decreases while $d$ grows.

![[attachments/EM-SOL/rb22-rot-phi.svg]]

> [!derivation] Body basis: rotation by phi about the rod
> **Law:** simple rotation about the first axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.17; Notes.pdf, Sec. 9.2
>
> View along the rod with $\mathbf u$ out of the paper (⊙), $\mathbf j_2$ to the right and $\mathbf w$ up; this is right-handed because the product of $\mathbf u$ and $\mathbf j_2$ is $\mathbf w$. A positive $\varphi$ turns counterclockwise. Triangle of $\mathbf e_2$: adjacent leg along $\mathbf j_2$ (cosine), opposite leg along $\mathbf w$ (sine). Triangle of $\mathbf e_3$: adjacent leg along $\mathbf w$ (cosine), opposite leg along minus $\mathbf j_2$ (sine).
>
> $$\begin{aligned}
> \mathbf e_2 &= \cos\varphi\,\mathbf j_2 + \sin\varphi\,\mathbf w, \qquad \mathbf e_3 = -\sin\varphi\,\mathbf j_2 + \cos\varphi\,\mathbf w \quad &\text{(legs of the two triangles)} \\
> [{}_3R_b] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\varphi & -\sin\varphi \cr 0 & \sin\varphi & \cos\varphi \end{bmatrix} \quad &\text{(columns: $\mathbf u$, $\mathbf e_2$, $\mathbf e_3$ in $\mathcal B_3$)} \\
> \det[{}_3R_b] &= 1\cdot\left(\cos^2\varphi + \sin^2\varphi\right) = 1 \quad &\text{(expand along the first row)} \\
> [{}_3R_b][{}_3R_b]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos^2\varphi + \sin^2\varphi & \cos\varphi\sin\varphi - \sin\varphi\cos\varphi \cr 0 & \sin\varphi\cos\varphi - \cos\varphi\sin\varphi & \sin^2\varphi + \cos^2\varphi \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{b3} &= \dot\varphi\,\mathbf u \quad &\text{(rotation about the rod)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_2 = \cos\varphi\,\mathbf j_2 + \sin\varphi\,\mathbf w, \qquad \mathbf e_3 = -\sin\varphi\,\mathbf j_2 + \cos\varphi\,\mathbf w, \qquad \boldsymbol\omega_{b3} = \dot\varphi\,\mathbf u}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** the sphere can only turn about the rod relative to the rod frame; that is the content of the two orientation constraints of part (a).

> [!derivation] Part (b): angular velocity and angular acceleration of the sphere
> **Law:** composition of angular velocities; Coriolis theorem between $S$ and $S_2$; product and chain rules
> **Source:** Notes.pdf, Eq. 9.21; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 3.9; Notes.pdf, Sec. 15.1
>
> Write the angular velocity in $\mathcal B_2$ with the components $a_1$, $a_2$, $a_3$.
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0} &= \boldsymbol\omega_{b3} + \boldsymbol\omega_{30} = \dot\varphi\left(\cos\beta\,\mathbf i_2 + \sin\beta\,\mathbf k\right) + \dot\theta\,\mathbf k - \dot\beta\,\mathbf j_2 \quad &\text{(composition; $\mathbf u$ in $\mathcal B_2$)} \\
> a_1 &= \dot\varphi\cos\beta, \qquad a_2 = -\dot\beta, \qquad a_3 = \dot\theta + \dot\varphi\sin\beta \quad &\text{(collect)} \\
> \boldsymbol\alpha_{b0} &= \left.\frac{d\boldsymbol\omega_{b0}}{dt}\right|_2 + \dot\theta\,\mathbf k\times\left(a_1\,\mathbf i_2 + a_2\,\mathbf j_2 + a_3\,\mathbf k\right) \quad &\text{(Coriolis theorem with $S_2$, Eq. 3.8)} \\
> \dot\theta\,\mathbf k\times\left(a_1\,\mathbf i_2 + a_2\,\mathbf j_2\right) &= \dot\theta\,a_1\,\mathbf j_2 - \dot\theta\,a_2\,\mathbf i_2 \quad &\text{($\mathbf k\times\mathbf i_2 = \mathbf j_2$, $\mathbf k\times\mathbf j_2 = -\mathbf i_2$)} \\
> \dot a_1 &= \ddot\varphi\cos\beta - \dot\varphi\sin\beta\,\dot\beta, \qquad \dot a_3 = \ddot\theta + \ddot\varphi\sin\beta + \dot\varphi\cos\beta\,\dot\beta \quad &\text{(product and chain rules)} \\
> \ddot\beta &= -\frac{R\,\ddot d}{d^2 + R^2} + \frac{2Rd\,\dot d^2}{\left(d^2 + R^2\right)^2} \quad &\text{(quotient rule on the rate of $\beta$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{b0} = \dot\varphi\cos\beta\,\mathbf i_2 - \dot\beta\,\mathbf j_2 + \left(\dot\theta + \dot\varphi\sin\beta\right)\mathbf k, \qquad \boldsymbol\alpha_{b0} = \left(\ddot\varphi\cos\beta - \dot\varphi\dot\beta\sin\beta + \dot\theta\dot\beta\right)\mathbf i_2 + \left(-\ddot\beta + \dot\theta\dot\varphi\cos\beta\right)\mathbf j_2 + \left(\ddot\theta + \ddot\varphi\sin\beta + \dot\varphi\dot\beta\cos\beta\right)\mathbf k}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ and $[\mathrm{T^{-2}}]$
> **Meaning:** with the cosine and sine of $\beta$ equal to $d/L$ and $R/L$ and the rate of $\beta$ from the previous box, both vectors are functions of $\theta$, $d$, $\varphi$ and their derivatives only.

> [!derivation] Part (b): velocity and acceleration of G
> **Law:** derivative of a position vector written in a moving basis; Poisson's formula; product rule
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 6]
>
> $$\begin{aligned}
> \mathbf r_0^G &= \overrightarrow{OP} + \overrightarrow{PG} = d\,\mathbf i_2 + R\,\mathbf k \quad &\text{(sum of segments; $G$ above $P$ at the height $R$)} \\
> \mathbf v_0^G &= \dot d\,\mathbf i_2 + d\,\dot{\mathbf i}_2 = \dot d\,\mathbf i_2 + d\,\dot\theta\,\mathbf j_2 \quad &\text{(product rule; Poisson)} \\
> \mathbf a_0^G &= \ddot d\,\mathbf i_2 + \dot d\,\dot\theta\,\mathbf j_2 + \left(\dot d\,\dot\theta + d\,\ddot\theta\right)\mathbf j_2 + d\,\dot\theta\left(-\dot\theta\,\mathbf i_2\right) \quad &\text{(product rule on each term; Poisson)} \\
> &= \left(\ddot d - d\,\dot\theta^2\right)\mathbf i_2 + \left(d\,\ddot\theta + 2\,\dot d\,\dot\theta\right)\mathbf j_2 \quad &\text{(collect)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G = \dot d\,\mathbf i_2 + d\,\dot\theta\,\mathbf j_2, \qquad \mathbf a_0^G = \left(\ddot d - d\,\dot\theta^2\right)\mathbf i_2 + \left(d\,\ddot\theta + 2\,\dot d\,\dot\theta\right)\mathbf j_2}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** $G$ moves parallel to the plane like a point in polar coordinates $(d, \theta)$ at the constant height $R$.

> [!derivation] Part (c): velocity of P and rolling without slip
> **Law:** velocity field of the rigid body; rolling without slipping on a fixed plane; vector product by its determinant
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.5; Notes.pdf, Sec. 13.2
>
> $$\begin{aligned}
> \mathbf v_0^{P(b)} &= \mathbf v_0^G + \boldsymbol\omega_{b0}\times\left(-R\,\mathbf k\right) \quad &\text{(velocity field from $G$)} \\
> \boldsymbol\omega_{b0}\times\left(-R\,\mathbf k\right) &= \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k \cr a_1 & a_2 & a_3 \cr 0 & 0 & -R \end{vmatrix} = -R\,a_2\,\mathbf i_2 + R\,a_1\,\mathbf j_2 \quad &\text{(expand along the first row)} \\
> \mathbf v_0^{P(b)} &= \left(\dot d + R\,\dot\beta\right)\mathbf i_2 + \left(d\,\dot\theta + R\,\dot\varphi\cos\beta\right)\mathbf j_2 \quad &\text{(components $a_1$, $a_2$)} \\
> \dot d + R\,\dot\beta &= \dot d - \frac{R^2\,\dot d}{d^2 + R^2} = \frac{d^2}{d^2 + R^2}\,\dot d = \cos^2\beta\,\dot d = 0 \quad &\text{(component along $\mathbf i_2$ set to zero, Eq. 13.5)} \\
> d\,\dot\theta + R\,\dot\varphi\cos\beta &= 0 \quad &\text{(component along $\mathbf j_2$ set to zero)} \\
> \dot\varphi &= -\frac{d}{R\cos\beta}\,\dot\theta = -\frac{L\cos\beta}{L\sin\beta\cos\beta}\,\dot\theta \quad &\text{($d$ and $R$ from the triangle)}
> \end{aligned}$$
>
> $$\boxed{\dot d = 0, \qquad \dot\varphi = -\frac{\dot\theta}{\sin\beta}, \qquad \boldsymbol\omega_{b0} = -\frac{\dot\theta}{\tan\beta}\,\mathbf i_2 = -\frac dR\,\dot\theta\,\mathbf i_2, \qquad \boldsymbol\alpha_{b0} = -\frac dR\left(\ddot\theta\,\mathbf i_2 + \dot\theta^2\,\mathbf j_2\right)}$$
>
> **Units:** $[\mathrm{T^{-1}}]$; $[\mathrm{T^{-2}}]$
> **Meaning:** a rolling sphere cannot change its distance to $O$: moving radially would need a rotation about $\mathbf j_2$ larger than the one the rod allows, so $d$ and $\beta$ keep their initial values and $G$ moves on a circle of radius $d$. The third component of the angular velocity cancels and the angular velocity lies along $OP$: the instantaneous axis passes through $P$ and $O$, and the sphere rolls like a cone with its apex at $O$. The angular acceleration follows from part (b) with constant $\beta$.

### Center of Mass and Inertia Tensor

> [!derivation] Centre of mass and inertia tensor of the sphere
> **Law:** mass, centre of mass and moments of inertia as volume integrals in spherical coordinates (jacobian $r^2\sin\chi$); relation between the three axial moments and the polar integral
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.13; Notes.pdf, Eq. 10.15; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 21]
>
> Spherical coordinates about $G$: distance $r$ from 0 to $R$, colatitude $\chi$ from 0 to $\pi$, longitude $\lambda$ from 0 to $2\pi$; volume element $r^2\sin\chi\,dr\,d\chi\,d\lambda$; density $\rho$. The small hole is neglected.
>
> $$\begin{aligned}
> V &= \int_0^{2\pi}d\lambda\int_0^{\pi}\sin\chi\,d\chi\int_0^R r^2\,dr = 2\pi\left[-\cos\chi\right]_0^{\pi}\left[\frac{r^3}{3}\right]_0^R \quad &\text{(separable integral; antiderivatives)} \\
> &= 2\pi\left(-\cos\pi + \cos 0\right)\left(\frac{R^3}{3} - 0\right) = \frac{4\pi R^3}{3} \quad &\text{(Barrow's rule)} \\
> \rho &= \frac{3M}{4\pi R^3}, \qquad \mathbf r_G^G = \mathbf 0 \quad &\text{(homogeneous; every plane through the centre is a plane of symmetry)} \\
> I_x + I_y + I_z &= 2\int r^2\,dm = 2\rho\cdot 2\pi\cdot 2\cdot\left[\frac{r^5}{5}\right]_0^R = \frac{8\pi\rho R^5}{5} \quad &\text{(Eq. 10.13; same angular factors; Barrow's rule)} \\
> &= \frac{8\pi R^5}{5}\cdot\frac{3M}{4\pi R^3} = \frac65\,MR^2 \quad &\text{(value of $\rho$)} \\
> I_x &= I_y = I_z = \frac25\,MR^2 \quad &\text{(the three axes are equivalent for a sphere)} \\
> \left[\frac{\sin^2\lambda}{2}\right]_0^{2\pi} &= 0, \quad \left[\sin\lambda\right]_0^{2\pi} = 0, \quad \left[-\cos\lambda\right]_0^{2\pi} = 0 \quad &\text{(longitude integrals of $\cos\lambda\sin\lambda$, $\cos\lambda$, $\sin\lambda$: products of inertia zero, Eq. 10.15)} \\
> [R]\left(\tfrac25 MR^2[U]\right)[R]^T &= \tfrac25 MR^2\,[U] \quad &\text{(any change of basis, Eq. 10.41)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G = \frac25\,MR^2\begin{bmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{bmatrix} \ \text{in every basis}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the tensor is the same in $\mathcal B_2$, in the rod frame and in the body frame, so the angular momentum about $G$ is two fifths of $MR^2$ times the angular velocity.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum from the tensor; Koenig's decomposition
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]
>
> $$\begin{aligned}
> \mathbf p_0 &= M\left(\dot d\,\mathbf i_2 + d\,\dot\theta\,\mathbf j_2\right) \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{G,0} &= \frac25\,MR^2\left(\dot\varphi\cos\beta\,\mathbf i_2 - \dot\beta\,\mathbf j_2 + \left(\dot\theta + \dot\varphi\sin\beta\right)\mathbf k\right) \quad &\text{(Eq. 11.12; isotropic tensor)} \\
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 &= \frac25\,MR^2\,\boldsymbol\alpha_{b0} \quad &\text{(constant coefficient times the derivative of the angular velocity)} \\
> T_0 &= \frac12\,M\left(\dot d^2 + d^2\dot\theta^2\right) + \frac15\,MR^2\left(\dot\varphi^2\cos^2\beta + \dot\beta^2 + \left(\dot\theta + \dot\varphi\sin\beta\right)^2\right) \quad &\text{(Eq. 11.31)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G,0} = \frac25\,MR^2\,\boldsymbol\omega_{b0}, \qquad \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 = \frac25\,MR^2\,\boldsymbol\alpha_{b0}}$$
>
> **Units:** kg m$^2$/s; N m; J
> **Meaning:** with rolling (part (c)) the kinetic energy reduces to the seven fifths of $\tfrac12 M d^2$ times the squared rate of $\theta$, because the rotational part is two fifths of $MR^2$ times the square of $d/R$ times that rate, halved.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb22-exploded.svg]]

> [!derivation] Part (d): reactions on the rod
> **Law:** equilibrium of a massless body (force and moment equations with zero inertia); action and reaction between rod and sphere; ideal (frictionless) connections
> **Source:** Notes.pdf, Eq. 12.24; Notes.pdf, Eq. 12.25; Notes.pdf, Eq. 13.9; Notes.pdf, Eq. 13.10
>
> The rod and the sphere act on each other at $G$ through a force $\mathbf F_r$ and a torque $\mathbf Q_r$ (on the sphere; minus these on the rod). The sphere slides along the rod and turns about it without friction, so neither has a component along $\mathbf u$. At $O$ the joint applies a force $\mathbf R_O$ (three components) and a torque that cannot act about the two axes of the joint, $\mathbf k$ and $\mathbf j_2$, so it is $Q_O\,\mathbf i_2$. Eight unknown components, six equations of equilibrium.
>
> $$\begin{aligned}
> \mathbf F_r &= F_j\,\mathbf j_2 + F_w\,\mathbf w, \qquad \mathbf Q_r = Q_j\,\mathbf j_2 + Q_w\,\mathbf w \quad &\text{(no components along the smooth rod)} \\
> \mathbf R_O - \mathbf F_r &= \mathbf 0 \quad &\text{(force equation of the massless rod, Eq. 12.24)} \\
> Q_O\,\mathbf i_2 + L\,\mathbf u\times\left(-\mathbf F_r\right) - \mathbf Q_r &= \mathbf 0 \quad &\text{(moments about $O$, Eq. 12.25; $G$ at $L\,\mathbf u$)} \\
> Q_O\,\mathbf i_2\cdot\mathbf u &= Q_O\cos\beta = 0 \quad &\text{(project on $\mathbf u$: the other two terms are normal to $\mathbf u$)} \\
> \mathbf u\times\mathbf F_r &= F_j\,\mathbf u\times\mathbf j_2 + F_w\,\mathbf u\times\mathbf w = F_j\,\mathbf w - F_w\,\mathbf j_2 \quad &\text{($\mathbf u\times\mathbf j_2 = \mathbf w$ and $\mathbf u\times\mathbf w = -\mathbf j_2$ in the right-handed rod triad)} \\
> \mathbf Q_r &= -L\left(F_j\,\mathbf w - F_w\,\mathbf j_2\right) = L\,F_w\,\mathbf j_2 - L\,F_j\,\mathbf w \quad &\text{(moment equation with $Q_O$ zero)}
> \end{aligned}$$
>
> $$\boxed{\mathbf R_O = \mathbf F_r = F_j\,\mathbf j_2 + F_w\,\mathbf w, \qquad Q_O = 0, \qquad \mathbf Q_r = L\,F_w\,\mathbf j_2 - L\,F_j\,\mathbf w, \qquad L = \sqrt{d^2 + R^2}}$$
>
> **Units:** N; N m ($L$ in m times a force)
> **Meaning:** all the reactions on the rod depend on the two force components $F_j$ and $F_w$. A massless rod is a two-force member only when it carries no torque; here it transmits the torque that the sphere needs, balanced by the moment of the force pair at $O$ and $G$. The joint torque is zero, so the result is the same if the joint at $O$ is read as a ball-and-socket joint.

| Force on the sphere | Point of application | Expression in $\mathcal B_2$ | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $Mg\sin\gamma(\cos\theta\,\mathbf i_2 - \sin\theta\,\mathbf j_2) - Mg\cos\gamma\,\mathbf k$ | applied |
| Rod force | $G$ | $F_j\,\mathbf j_2 + F_w(-\sin\beta\,\mathbf i_2 + \cos\beta\,\mathbf k)$ | constraint |
| Rod torque | - | $L F_w\,\mathbf j_2 - L F_j(-\sin\beta\,\mathbf i_2 + \cos\beta\,\mathbf k)$ | constraint |
| Normal reaction | $P$ | $N\,\mathbf k$ | constraint |
| Friction | $P$ | $T_1\,\mathbf i_2 + T_2\,\mathbf j_2$ (unknown with no slip; zero on a smooth plane) | constraint |

> [!derivation] Part (e): resultant force and moment about G on the sphere
> **Law:** sum of forces; moments about $G$ by a determinant; the torque of the rod added as a couple
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 2.6
>
> $$\begin{aligned}
> \mathbf F &= \left(Mg\sin\gamma\cos\theta - F_w\sin\beta + T_1\right)\mathbf i_2 + \left(-Mg\sin\gamma\sin\theta + F_j + T_2\right)\mathbf j_2 + \left(-Mg\cos\gamma + F_w\cos\beta + N\right)\mathbf k \quad &\text{(sum by components)} \\
> \left(-R\,\mathbf k\right)\times\left(T_1\,\mathbf i_2 + T_2\,\mathbf j_2 + N\,\mathbf k\right) &= \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k \cr 0 & 0 & -R \cr T_1 & T_2 & N \end{vmatrix} = R\,T_2\,\mathbf i_2 - R\,T_1\,\mathbf j_2 \quad &\text{(moment of the contact force; expand along the first row)} \\
> \mathbf Q_r &= L F_j\sin\beta\,\mathbf i_2 + L F_w\,\mathbf j_2 - L F_j\cos\beta\,\mathbf k = R\,F_j\,\mathbf i_2 + L\,F_w\,\mathbf j_2 - d\,F_j\,\mathbf k \quad &\text{($\mathbf w$ in $\mathcal B_2$; $L\sin\beta = R$, $L\cos\beta = d$)} \\
> \mathbf M_G &= \mathbf Q_r + R\,T_2\,\mathbf i_2 - R\,T_1\,\mathbf j_2 \quad &\text{(weight and rod force act at $G$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_G = R\left(F_j + T_2\right)\mathbf i_2 + \left(L\,F_w - R\,T_1\right)\mathbf j_2 - d\,F_j\,\mathbf k}$$
>
> **Units:** N; N m
> **Meaning:** five unknown reaction components act on the sphere: $F_j$, $F_w$ (the rod), $N$, $T_1$, $T_2$ (the plane).

> [!derivation] Part (f): six equations for rolling without slip
> **Law:** Newton's second law for the centre of mass; moment equation about $G$
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 4]; [Lecture 10, Slide 5]
>
> With rolling, $d$ and $\beta$ are constant (part (c)), so the acceleration of $G$ is minus $d$ times the squared rate of $\theta$ along $\mathbf i_2$ plus $d$ times its second rate along $\mathbf j_2$, and the angular acceleration is the one boxed in part (c). The pole $G$ is the centre of mass, so Eq. 12.13 has no term in the velocity of the pole.
>
> $$\begin{aligned}
> -M\,d\,\dot\theta^2 &= Mg\sin\gamma\cos\theta - F_w\sin\beta + T_1 \quad &\text{(force along $\mathbf i_2$)} \\
> M\,d\,\ddot\theta &= -Mg\sin\gamma\sin\theta + F_j + T_2 \quad &\text{(force along $\mathbf j_2$)} \\
> 0 &= -Mg\cos\gamma + F_w\cos\beta + N \quad &\text{(force along $\mathbf k$)} \\
> -\frac25\,MRd\,\ddot\theta &= R\left(F_j + T_2\right) \quad &\text{(moment along $\mathbf i_2$; $\tfrac25 MR^2$ times $-\tfrac dR\ddot\theta$)} \\
> -\frac25\,MRd\,\dot\theta^2 &= L\,F_w - R\,T_1 \quad &\text{(moment along $\mathbf j_2$)} \\
> 0 &= -d\,F_j \quad &\text{(moment along $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\text{six equations for } \theta, F_j, F_w, N, T_1, T_2 \text{ (above)}, \qquad F_j = 0}$$
>
> **Units:** N for the forces; N m for the moments
> **Meaning:** the last equation already says that the rod pushes on the sphere only along $\mathbf w$, in the vertical plane of the rod.

> [!derivation] Reduction to one equation and the reactions along the motion
> **Law:** elimination of the reactions between the six equations
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13
>
> $$\begin{aligned}
> T_2 &= -\frac25\,M\,d\,\ddot\theta \quad &\text{(moment along $\mathbf i_2$ with $F_j$ zero, divided by $R$)} \\
> M\,d\,\ddot\theta + \frac25\,M\,d\,\ddot\theta &= -Mg\sin\gamma\sin\theta \quad &\text{(force along $\mathbf j_2$)} \\
> \ddot\theta + \frac{5\,g\sin\gamma}{7\,d}\,\sin\theta &= 0 \quad &\text{(divide by $\tfrac75 Md$)} \\
> T_1 &= F_w\sin\beta - Mg\sin\gamma\cos\theta - M\,d\,\dot\theta^2 \quad &\text{(force along $\mathbf i_2$)} \\
> L\,F_w - R\,F_w\sin\beta &= -R\left(Mg\sin\gamma\cos\theta + M\,d\,\dot\theta^2\right) - \frac25\,MRd\,\dot\theta^2 \quad &\text{(substitute in the moment along $\mathbf j_2$)} \\
> L - R\sin\beta &= L\left(1 - \sin^2\beta\right) = L\cos^2\beta = d\cos\beta \quad &\text{($R = L\sin\beta$; $d = L\cos\beta$)} \\
> F_w &= -\frac{R}{d\cos\beta}\,M\left(g\sin\gamma\cos\theta + \frac75\,d\,\dot\theta^2\right) = -\frac{M\tan\beta}{\cos\beta}\left(g\sin\gamma\cos\theta + \frac75\,d\,\dot\theta^2\right) \quad &\text{(divide; $R/d = \tan\beta$)} \\
> N &= Mg\cos\gamma - F_w\cos\beta = Mg\cos\gamma + M\tan\beta\left(g\sin\gamma\cos\theta + \frac75\,d\,\dot\theta^2\right) \quad &\text{(force along $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta + \frac{5\,g\sin\gamma}{7\,d}\sin\theta = 0, \quad F_j = 0, \quad T_2 = \frac27\,Mg\sin\gamma\sin\theta, \quad F_w = -\frac{M\tan\beta}{\cos\beta}\left(g\sin\gamma\cos\theta + \frac75 d\dot\theta^2\right), \quad N = Mg\cos\gamma - F_w\cos\beta}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ for the coefficient of the sine ($[\mathrm{L\,T^{-2}}]/[\mathrm L]$); N for the reactions
> **Meaning:** the sphere is a pendulum about the line of maximum slope through $O$: the downhill pull, with the arm given by the sine of $\theta$, brings $OP$ back to $\theta$ zero, and the rolling adds two fifths to the inertia. $T_2$ follows from the first line with the second rate of $\theta$ from the third; $T_1$ is then the force along $\mathbf i_2$ with this $F_w$. Whenever the bracket is positive (near the equilibrium, for instance) $F_w$ is negative, along minus $\mathbf w$: the rod presses the sphere against the plane, which is why $N$ then exceeds the normal part of the weight.

> [!derivation] Part (g): reactions in the equilibrium at theta equal to zero
> **Law:** the previous box at rest with $\theta$ zero
> **Source:** Notes.pdf, Eq. 12.24; Notes.pdf, Eq. 12.25
>
> $$\begin{aligned}
> \ddot\theta &= -\frac{5\,g\sin\gamma}{7\,d}\sin 0 = 0 \quad &\text{(rest at $\theta$ zero is an equilibrium)} \\
> F_w &= -\frac{Mg\sin\gamma\tan\beta}{\cos\beta} = -\frac{Mg\sin\gamma\sin\beta}{\cos^2\beta}, \qquad F_j = 0 \quad &\text{(zero rate, cosine of $\theta$ equal to 1)} \\
> \mathbf F_r &= F_w\left(-\sin\beta\,\mathbf i_2 + \cos\beta\,\mathbf k\right) = Mg\sin\gamma\tan^2\beta\,\mathbf i_2 - Mg\sin\gamma\tan\beta\,\mathbf k \quad &\text{(rod force in $\mathcal B_2$)} \\
> \mathbf Q_r &= L\,F_w\,\mathbf j_2 = -\frac{MgR\sin\gamma}{\cos^2\beta}\,\mathbf j_2 \quad &\text{(part (d); $L\sin\beta = R$)} \\
> N &= Mg\cos\gamma + Mg\sin\gamma\tan\beta \quad &\text{(previous box)} \\
> T_1 &= F_w\sin\beta - Mg\sin\gamma = -Mg\sin\gamma\left(\tan^2\beta + 1\right) = -\frac{Mg\sin\gamma}{\cos^2\beta}, \qquad T_2 = 0 \quad &\text{(force along $\mathbf i_2$; $1 + \tan^2\beta = 1/\cos^2\beta$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_r = Mg\sin\gamma\tan\beta\left(\tan\beta\,\mathbf i - \mathbf k\right), \quad \mathbf Q_r = -\frac{MgR\sin\gamma}{\cos^2\beta}\,\mathbf j, \quad N = Mg\left(\cos\gamma + \sin\gamma\tan\beta\right), \quad \mathbf T = -\frac{Mg\sin\gamma}{\cos^2\beta}\,\mathbf i}$$
>
> **Units:** N; N m
> **Meaning:** at $\theta$ zero the basis $\mathcal B_2$ coincides with $\mathcal B_0$. The sphere hangs below $O$ on the line of maximum slope: friction holds it up the slope with more than the downhill weight component, the rod pushes it down the slope and into the plane, and the torque of the rod balances the moment of the friction about $G$. Check of the moment along $\mathbf j_2$: $L F_w$ minus $R T_1$ is $MgR\sin\gamma$ over the square of the cosine of $\beta$ times minus one plus one, zero.

> [!derivation] Part (h): small oscillations about the equilibrium
> **Law:** first-order expansion of the sine; harmonic oscillator and its initial conditions
> **Source:** Notes.pdf, Eq. 5.6; Notes.pdf, Eq. 5.7; Notes.pdf, Eq. 5.8; Notes.pdf, Eq. 5.9
>
> $$\begin{aligned}
> \sin\theta &= \theta + O\left(\theta^3\right) \quad &\text{(Taylor expansion about zero)} \\
> \ddot\theta + \Omega^2\,\theta &= 0, \qquad \Omega^2 = \frac{5\,g\sin\gamma}{7\,d} = \frac{5\,g\sin\gamma\tan\beta}{7\,R} \quad &\text{(linearised equation, Eq. 5.6; $d = R/\tan\beta$)} \\
> \theta(t) &= C_1\cos\Omega t + C_2\sin\Omega t, \qquad C_1 = \theta_0, \quad C_2 = \frac{\dot\theta_0}{\Omega} = 0 \quad &\text{(Eqs. 5.7 to 5.9; released from rest, so $\dot\theta(0) = C_2\Omega = 0$)} \\
> \dot\theta &= -\Omega\,\theta_0\sin\Omega t \quad &\text{(chain rule: $d(\Omega t)/dt = \Omega$)} \\
> \ddot\theta &= -\Omega^2\,\theta_0\cos\Omega t \quad &\text{(chain rule again: the solution satisfies the equation)}
> \end{aligned}$$
>
> $$\boxed{\theta(t) = \theta_0\cos\Omega t, \qquad \Omega = \sqrt{\frac{5\,g\sin\gamma}{7\,d}} = \sqrt{\frac{5\,g\sin\gamma\tan\beta}{7\,R}}}$$
>
> **Units:** $\Omega$ in $\sqrt{[\mathrm{L\,T^{-2}}]/[\mathrm L]} = [\mathrm{T^{-1}}]$
> **Meaning:** the sphere swings about the line of maximum slope like a pendulum of length $d$ in the reduced gravity $g\sin\gamma$, slowed by the factor square root of five sevenths that rolling brings; a sphere farther from $O$ (larger $d$) gives slower oscillations.

#### Parts (i) and (j): frictionless inclined plane

> [!derivation] Part (i): equations on the smooth plane
> **Law:** the equations of part (f) with zero friction and without the rolling conditions; projection of the moment equation on the rod
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 13.2
>
> Without friction $T_1$ and $T_2$ vanish, the contact point may slide and $d$ and $\varphi$ are free again: three coordinates and three reaction components ($F_j$, $F_w$, $N$). Write $I$ for two fifths of $MR^2$, and the components of the angular acceleration as in part (b).
>
> $$\begin{aligned}
> M\left(\ddot d - d\,\dot\theta^2\right) &= Mg\sin\gamma\cos\theta - F_w\sin\beta \quad &\text{(force along $\mathbf i_2$)} \\
> M\left(d\,\ddot\theta + 2\,\dot d\,\dot\theta\right) &= -Mg\sin\gamma\sin\theta + F_j \quad &\text{(force along $\mathbf j_2$)} \\
> N &= Mg\cos\gamma - F_w\cos\beta \quad &\text{(force along $\mathbf k$; height of $G$ constant)} \\
> I\left(\ddot\varphi\cos\beta - \dot\varphi\dot\beta\sin\beta + \dot\theta\dot\beta\right) &= R\,F_j \quad &\text{(moment along $\mathbf i_2$)} \\
> I\left(-\ddot\beta + \dot\theta\dot\varphi\cos\beta\right) &= L\,F_w \quad &\text{(moment along $\mathbf j_2$)} \\
> I\left(\ddot\theta + \ddot\varphi\sin\beta + \dot\varphi\dot\beta\cos\beta\right) &= -d\,F_j \quad &\text{(moment along $\mathbf k$)} \\
> \mathbf M_G\cdot\mathbf u &= R\,F_j\cos\beta - d\,F_j\sin\beta = F_j L\left(\sin\beta\cos\beta - \cos\beta\sin\beta\right) = 0 \quad &\text{(moment about the rod)} \\
> \frac{d}{dt}\left(\boldsymbol\omega_{b0}\cdot\mathbf u\right) &= \boldsymbol\alpha_{b0}\cdot\mathbf u + \boldsymbol\omega_{b0}\cdot\left(\boldsymbol\omega_{30}\times\mathbf u\right) = \frac{\mathbf M_G\cdot\mathbf u}{I} + 0 \quad &\text{(product rule; Poisson for $\mathbf u$; $\boldsymbol\omega_{b0}$ minus $\boldsymbol\omega_{30}$ is parallel to $\mathbf u$)} \\
> \boldsymbol\omega_{b0}\cdot\mathbf u &= \dot\varphi\cos^2\beta + \left(\dot\theta + \dot\varphi\sin\beta\right)\sin\beta = \dot\varphi + \dot\theta\sin\beta \quad &\text{(components in $\mathcal B_2$)}
> \end{aligned}$$
>
> $$\boxed{\text{the six equations above for } \theta, d, \varphi, F_j, F_w, N, \text{ with } \sin\beta = \frac{R}{L}, \ \cos\beta = \frac dL, \ \dot\beta = -\frac{R\dot d}{L^2}; \qquad \dot\varphi + \dot\theta\sin\beta = C}$$
>
> **Units:** N; N m; $[\mathrm{T^{-1}}]$ for the constant $C$
> **Meaning:** the spin of the sphere about the moving rod is conserved for two reasons together: the reactions have no moment about the rod (the rod exerts no torque along itself and the other forces act at $G$ or along the normal through $G$), and the gyroscopic term vanishes because the tensor is isotropic and the sphere differs from the rod frame only by a rotation about the rod. The force along $\mathbf j_2$ gives $F_j$, the moment along $\mathbf j_2$ gives $F_w$, and three second-order equations remain for $\theta$, $d$ and $\varphi$. The contact must be checked: $N$ must stay positive.

> [!derivation] Part (j): initial conditions
> **Law:** polar coordinates of the contact point; components of the velocity of $G$ in $\mathcal B_2$
> **Source:** Notes.pdf, Eq. 9.3; Problems.pdf, p. 52
>
> $$\begin{aligned}
> \overrightarrow{OP_0} &= 2R\,\mathbf i + 3R\,\mathbf j \quad &\text{(the contact is below $G$)} \\
> d_0 &= \sqrt{4R^2 + 9R^2} = \sqrt{13}\,R, \qquad \cos\theta_0 = \frac{2}{\sqrt{13}}, \quad \sin\theta_0 = \frac{3}{\sqrt{13}} \quad &\text{(right triangle with legs $2R$, $3R$)} \\
> \theta_0 &= \arctan\frac32, \qquad \tan\beta_0 = \frac{R}{d_0} = \frac{1}{\sqrt{13}}, \qquad \sin\beta_0 = \frac{1}{\sqrt{14}} \quad &\text{(hypotenuse $\sqrt{d_0^2 + R^2} = \sqrt{14}\,R$)} \\
> \dot d_0 &= \mathbf v_{G0}\cdot\mathbf i_2 = -\sqrt{Rg}\left(\cos\theta_0 + \sin\theta_0\right) = -\frac{5\sqrt{Rg}}{\sqrt{13}} \quad &\text{(component along $\mathbf i_2$)} \\
> d_0\,\dot\theta_0 &= \mathbf v_{G0}\cdot\mathbf j_2 = -\sqrt{Rg}\left(-\sin\theta_0 + \cos\theta_0\right) = \frac{\sqrt{Rg}}{\sqrt{13}} \quad &\text{(component along $\mathbf j_2$)} \\
> \dot\theta_0 &= \frac{\sqrt{Rg}}{\sqrt{13}\cdot\sqrt{13}\,R} = \frac{1}{13}\sqrt{\frac gR} \quad &\text{(divide by $d_0$)} \\
> \dot\varphi_0 &= C - \dot\theta_0\sin\beta_0 \quad &\text{(spin integral of part (i))}
> \end{aligned}$$
>
> $$\boxed{\theta_0 = \arctan\tfrac32, \quad d_0 = \sqrt{13}\,R, \quad \dot\theta_0 = \frac{1}{13}\sqrt{\frac gR}, \quad \dot d_0 = -5\sqrt{\frac{Rg}{13}}, \quad \varphi_0 = 0, \quad \dot\varphi_0 = C - \frac{1}{13\sqrt{14}}\sqrt{\frac gR}}$$
>
> **Units:** rad; m; rad/s; m/s
> **Meaning:** the sphere starts at about 56.3 deg from the line of maximum slope, with the rod at about 15.5 deg above the plane, moving towards $O$ (negative rate of $d$) while $OP$ turns slowly counterclockwise. The data fix the motion of $G$ but not the spin about the rod: $\varphi_0$ is zero by the choice of the reference, and the constant $C$ (the initial spin about the rod) is an extra datum; for a sphere launched with no angular velocity about the rod, $C$ is zero.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Coordinates | $\theta$, $d$, $\varphi$ (three); $\beta = \arctan(R/d)$ |
| (b) Kinematics | $\boldsymbol\omega = \dot\varphi\cos\beta\,\mathbf i_2 - \dot\beta\,\mathbf j_2 + (\dot\theta + \dot\varphi\sin\beta)\,\mathbf k$; $\boldsymbol\alpha = (\ddot\varphi\cos\beta - \dot\varphi\dot\beta\sin\beta + \dot\theta\dot\beta)\,\mathbf i_2 + (-\ddot\beta + \dot\theta\dot\varphi\cos\beta)\,\mathbf j_2 + (\ddot\theta + \ddot\varphi\sin\beta + \dot\varphi\dot\beta\cos\beta)\,\mathbf k$; $\mathbf v_G = \dot d\,\mathbf i_2 + d\dot\theta\,\mathbf j_2$; $\mathbf a_G = (\ddot d - d\dot\theta^2)\,\mathbf i_2 + (d\ddot\theta + 2\dot d\dot\theta)\,\mathbf j_2$; $\dot\beta = -R\dot d/(d^2 + R^2)$ |
| (c) Rolling | $\mathbf v_P = \mathbf v_G - R\,\boldsymbol\omega\times\mathbf k$; $\dot d = 0$, $\dot\varphi = -\dot\theta/\sin\beta$ |
| (d) Rod | $\mathbf R_O = \mathbf F_r = F_j\,\mathbf j_2 + F_w\,\mathbf w$, joint torque zero, $\mathbf Q_r = LF_w\,\mathbf j_2 - LF_j\,\mathbf w$ |
| (e) Sphere | force and moment of the part (e) box, with $F_j$, $F_w$, $N$, $T_1$, $T_2$ |
| (f) Six equations | box of part (f) |
| (g) Equilibrium | $\mathbf F_r = Mg\sin\gamma\tan\beta(\tan\beta\,\mathbf i - \mathbf k)$, $\mathbf Q_r = -MgR\sin\gamma\,\mathbf j/\cos^2\beta$; $N = Mg(\cos\gamma + \sin\gamma\tan\beta)$; friction $-Mg\sin\gamma\,\mathbf i/\cos^2\beta$ |
| (h) Small oscillations | $\theta = \theta_0\cos\Omega t$, $\Omega = \sqrt{5g\sin\gamma/(7d)} = \sqrt{5g\sin\gamma\tan\beta/(7R)}$ |
| (i) Smooth plane | $T_1 = T_2 = 0$; $d$ and $\varphi$ free; six equations of the part (i) box; $\dot\varphi + \dot\theta\sin\beta$ constant |
| (j) Initial conditions | $\theta_0 = \arctan(3/2)$, $d_0 = \sqrt{13}R$, $\dot\theta_0 = \sqrt{g/R}/13$, $\dot d_0 = -5\sqrt{Rg/13}$, $\varphi_0 = 0$; the spin about the rod is an extra datum |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with an independent derivation and limiting cases.

> [!derivation] Check: energy of the rolling sphere
> **Law:** conservation of the mechanical energy (contact point at rest, ideal smooth rod); potential of the weight; chain rule
> **Source:** Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 12.31
>
> $$\begin{aligned}
> T_0 &= \frac12\,M\,d^2\dot\theta^2 + \frac12\cdot\frac25\,MR^2\,\frac{d^2}{R^2}\,\dot\theta^2 = \frac{7}{10}\,M\,d^2\dot\theta^2 \quad &\text{(Koenig with the angular velocity of part (c))} \\
> V_0 &= M g\,\mathbf r_0^G\cdot\mathbf K = Mg\left(-d\cos\theta\sin\gamma + R\cos\gamma\right) \quad &\text{($\mathbf K$ in $\mathcal B_0$; $\mathbf i_2\cdot\mathbf i$ is the cosine of $\theta$)} \\
> \frac{d}{dt}\left(T_0 + V_0\right) &= \frac75\,M\,d^2\dot\theta\ddot\theta + Mg\,d\sin\gamma\sin\theta\,\dot\theta = \frac75\,M\,d^2\dot\theta\left(\ddot\theta + \frac{5\,g\sin\gamma}{7\,d}\sin\theta\right) \quad &\text{(chain rule; $d$ constant)}
> \end{aligned}$$
>
> $$\boxed{\frac{7}{10}\,M\,d^2\dot\theta^2 - Mg\,d\sin\gamma\cos\theta = E_0 - MgR\cos\gamma}$$
>
> **Units:** J in every term
> **Meaning:** the derivative vanishes exactly by the equation of motion of the reduced box: the energy integral is its first integral. The frictionless equations of part (i) were also compared symbolically with the equations obtained from the kinetic energy of the momentum section and this potential with the three coordinates; after eliminating $F_j$ and $F_w$ they coincide.

**Limiting cases and consistency:**

* **Horizontal plane.** With zero inclination the coefficient of the sine vanishes: any $\theta$ is an equilibrium and the sphere rolls around $O$ at a constant rate. The centripetal force comes from the friction and the rod, and the rod presses the sphere against the plane, so the normal reaction exceeds the weight by a term proportional to the squared rate of $\theta$.
* **Large distance $d$.** For $d$ much larger than $R$, $\beta$ tends to zero: in equilibrium the rod force vanishes, the friction tends to the downhill weight component, and the torque of the rod tends to $MgR\sin\gamma$, which balances the moment of that friction about $G$; the frequency tends to zero, as for a very long pendulum.
* **Sign check.** For small positive $\theta$ the second rate of $\theta$ is negative: the sphere returns towards the line of maximum slope below $O$, which is the stable side.
* **Dimensions.** The squared frequency is an acceleration over a length; every reaction is a multiple of $Mg$.

> [!example] Interactive simulator
> sim: {"archetype": "rb-planar-dynamics", "title": "Sphere on the rod, rolling round O on the incline (RB-22)", "intro": "Unit values: M = 1 kg, R = 1 m, g = 9.81 m/s², and the sample inclination γ = 30°. The view looks down on the inclined plane along −k: x down the line of maximum slope (to the right), y across it, and θ counterclockwise from x to x2. The default is the initial position of part (j): G above the point 2R i + 3R j of the plane, so θ0 = arctan(3/2) and d = √13 R, with the sample rate θ̇0 of part (j). The pivot labelled A is the end O of the rod and G the centre of the sphere, drawn as its circle of contact; the arrow r is the projection of the rod on the plane. The arrow mg shows the direction of the downhill component of the weight, M g sin γ. With rolling without slip d stays constant, which is the motion drawn; the readouts of part (g) are those of the equilibrium θ = 0.", "params": {"shape": "disk", "R": 1.0, "px": -3.605551275463989, "py": 0, "zero": "horizontal", "thetadot": 0.24093015, "gx": 1, "gy": 0, "extent": 4.6, "M": 1.0, "g": 9.81, "gammad": 30.0}, "defaults": {"theta": 56.3099}, "sliders": {"theta": {"step": 0.01}}, "readouts": [{"label": "(j) θ0 = arctan(3/2)", "expr": "deg(atan(3/2))", "unit": "deg", "digits": 2}, {"label": "(j) d0 = √13 R (equal to d)", "expr": "sqrt(13)*R", "unit": "m", "digits": 4}, {"label": "Angle of the rod with the plane β = arctan(R/d)", "expr": "deg(atan(R/d))", "unit": "deg", "digits": 2}, {"label": "(j) θ̇0 = √(g/R) / 13", "expr": "sqrt(g/R)/13", "unit": "rad/s", "digits": 4}, {"label": "(j) ḋ0 = −5 √(R g / 13)", "expr": "-5*sqrt(R*g/13)", "unit": "m/s", "digits": 4}, {"label": "(c) Rolling: φ̇ = −θ̇ / sin β", "expr": "-thetadot/sin(atan(R/d))", "unit": "rad/s", "digits": 4}, {"label": "θ̈ = −(5 g sin γ / (7 d)) sin θ", "expr": "-5*g*sin(rad(gammad))/(7*d)*sin(theta)", "unit": "rad/s²", "digits": 4}, {"label": "(h) Ω = √(5 g sin γ / (7 d))", "expr": "sqrt(5*g*sin(rad(gammad))/(7*d))", "unit": "rad/s", "digits": 4}, {"label": "T0 = (7/10) M d² θ̇²", "expr": "0.7*M*d^2*thetadot^2", "unit": "J", "digits": 4}, {"label": "V0 = M g (−d cos θ sin γ + R cos γ)", "expr": "M*g*(-d*cos(theta)*sin(rad(gammad)) + R*cos(rad(gammad)))", "unit": "J", "digits": 4}, {"label": "(g) Rod force · i = M g sin γ tan²β", "expr": "M*g*sin(rad(gammad))*(R/d)^2", "unit": "N", "digits": 4}, {"label": "(g) Rod force · k = −M g sin γ tan β", "expr": "-M*g*sin(rad(gammad))*R/d", "unit": "N", "digits": 4}, {"label": "(g) Rod torque · j = −M g R sin γ / cos²β", "expr": "-M*g*R*sin(rad(gammad))/cos(atan(R/d))^2", "unit": "N m", "digits": 4}, {"label": "(g) Normal reaction N = M g (cos γ + sin γ tan β)", "expr": "M*g*(cos(rad(gammad)) + sin(rad(gammad))*R/d)", "unit": "N", "digits": 4}, {"label": "(g) Friction · i = −M g sin γ / cos²β", "expr": "-M*g*sin(rad(gammad))/cos(atan(R/d))^2", "unit": "N", "digits": 4}]}

---

