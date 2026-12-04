---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-27
title: "Problem RB-27: Rectangle with weight, pulleys, and string"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-27: Rectangle with weight, pulleys, and string"
heading_solution: "Problem RB-27: Rectangle with weight, pulleys, and string"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-27: Rectangle with weight, pulleys, and string

## Statement

A heavy homogeneous rectangular block of mass $2m$ has height $L$ and width $2L$. The middle point $A$ of one of the short edges of the block is connected to a fixed point $B$, located at a distance $2L$ to the right of $O$, with a spring of stiffness $k$ and zero length in the absence of forces. The center $G$ of the block is connected to a point weight $P$ of mass $m$ with a string of constant length $6L$ and negligible mass. The string passes by two frictionless pulleys of negligible radius at $O$ and $C$ and is always tense. The distance between the two pulleys is $2L$. The weight $P$ is constrained to move along the vertical that passes by $C$. We define the right-handed inertial reference frame $Oxyz$ and the right-handed body-fixed reference frame $Gx_By_Bz_B$ attached to the block as shown in the figure. The block moves only in the $Oxy$ plane. The length $\xi$ and the angles $\theta$, $\phi$ are also defined there.

![[attachments/EM/T8-RB27-figure.png]]
*Figure: Rectangular block of mass $2m$ hanging from the spring $k$ fixed at $B$, with the string from $G$ over the pulleys at $O$ and $C$ to the weight $P$, the length $\xi$, the angles $\theta$ and $\phi$, and the frames $Oxyz$ and $Gx_By_Bz_B$ Source: Problems.pdf, p. 57.*

Answer the following questions in a reasoned way:

* **(a)** How many degrees of freedom does the system have?. [sic]
* **(b)** Express the position, velocity and acceleration of $G$ and the angular velocity and angular acceleration of the block with respect to $Oxy$, as a function of $\xi$, $\theta$, $\phi$ and their derivatives.
* **(c)** Write down the expression of all forces acting on the weight $P$ and the block.
* **(d)** Write down three second order differential equations for the evolution of $\xi$, $\theta$, $\phi$ with time. Note that you do not need to solve them.
* **(e)** Can you apply the law of conservation of mechanical energy to this problem? if so [sic], write down the corresponding equation.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous rectangular block of mass $2m$, width $2L$ (along $x_B$) and height $L$ (along $y_B$), moving in the vertical plane $Oxy$; a point weight $P$ of mass $m$ that slides on the vertical through $C$ (read as a frictionless guide); a massless inextensible string of length $6L$ from $G$ over the pulleys $O$ and $C$ to $P$, always tense; a spring of stiffness $k$ and zero natural length from the midpoint $A$ of the right short edge to the fixed point $B$.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$, $\mathbf i$ along $Ox$ (to the right, towards $B$), $\mathbf j$ along $Oy$ (up), $\mathbf k$ out of the paper (⊙, the axes of the pulleys). Gravity is $-g\,\mathbf j$. The fixed points are $B$ at $2L\,\mathbf i$ and $C$ at minus $2L\,\mathbf i$.
* **String frame:** $S_1\{O; \mathcal B_1\}$, with $\mathbf i_1$ along $\overrightarrow{OG}$, $\mathbf k_1$ equal to $\mathbf k$ and $\mathbf j_1$ completing the right-handed basis (the choice of the key).
* **Block frame:** $S_B\{G; \mathcal B_B\}$, $\mathbf i_B$ along $Gx_B$ (from $G$ towards $A$), $\mathbf j_B$ along $Gy_B$, $\mathbf k_B$ equal to $\mathbf k$.
* **Coordinates (read from the figure):** $\xi$, depth of $P$ below $C$; $\theta$, angle of $\overrightarrow{OG}$ from the downward vertical, positive when $G$ is to the right of the vertical through $O$ (counterclockwise about $\mathbf k$, from minus $\mathbf j$ towards $\mathbf i$); $\varphi$, angle of $\mathbf i_B$ from the horizontal $\mathbf i$, counterclockwise. The figure marks only the angles and their arcs; the opposite reading of the sense of $\theta$ would change the sign of every term odd in $\theta$ (the sines of $\theta$), not the method.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the block | $2m$ | kg |
| Width and height of the block | $2L$, $L$ | m |
| Mass of the weight $P$ | $m$ | kg |
| Length of the string | $6L$ | m |
| Distance between the pulleys $O$ and $C$ | $2L$ | m |
| Spring | stiffness $k$, natural length zero, from $A$ to $B$ | N/m |
| Position of $B$ and of $C$ | $2L\,\mathbf i$, $-2L\,\mathbf i$ | m |
| Gravity | $-g\,\mathbf j$ | m/s$^2$ |

#### Part (a): degrees of freedom

> [!derivation] Part (a): count of the degrees of freedom
> **Law:** three coordinates for a rigid body in planar motion, two for a particle in the plane; one equation per constraint
> **Source:** Notes.pdf, Sec. 13.1; Notes.pdf, Sec. 13.4
>
> $$\begin{aligned}
> n_q &= 3 + 2 = 5 \quad &\text{(block in the plane: $G$ and $\varphi$; particle $P$ in the plane)} \\
> n_c &= 1 + 1 = 2 \quad &\text{($P$ on the vertical through $C$; length of the tense string)} \\
> n_{\mathrm{dof}} &= 5 - 2 = 3 \quad &\text{(the two constraints are independent: one fixes the abscissa of $P$, the other the distance $OG$)}
> \end{aligned}$$
>
> $$\boxed{n_{\mathrm{dof}} = 3, \qquad \text{coordinates } \xi,\ \theta,\ \varphi}$$
>
> **Units:** dimensionless counts
> **Meaning:** the depth of the weight fixes how much string is left between $O$ and $G$, the angle of the string fixes the direction of $G$, and the block can still turn freely about $G$ because the string is tied at $G$ itself.

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb27-string-basis.svg]]

> [!derivation] String basis: the angle measured from the downward vertical
> **Law:** simple rotation about the third axis; right-hand rule; relation of an angle from the vertical with the polar angle; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 12]
>
> View of the plane $Oxy$ with $\mathbf k$ out of the paper (⊙). The polar angle of $\mathbf i_1$ measured from $\mathbf i$ counterclockwise is $\theta - \pi/2$, because $\theta$ is measured from minus $\mathbf j$, which is itself $\mathbf i$ turned by minus $\pi/2$. Right triangle of $\mathbf i_1$ (hypotenuse 1): the leg along the vertical is adjacent to $\theta$ (cosine) and points down, towards minus $\mathbf j$; the horizontal leg is opposite to $\theta$ (sine) and points along $\mathbf i$. $\mathbf j_1$ is $\mathbf i_1$ turned counterclockwise by $\pi/2$ (the cross product of $\mathbf k$ and $\mathbf i_1$).
>
> $$\begin{aligned}
> \cos\!\left(\theta - \frac{\pi}{2}\right) &= \cos\theta\cos\frac{\pi}{2} + \sin\theta\sin\frac{\pi}{2} = \sin\theta \quad &\text{(addition formula)} \\
> \sin\!\left(\theta - \frac{\pi}{2}\right) &= \sin\theta\cos\frac{\pi}{2} - \cos\theta\sin\frac{\pi}{2} = -\cos\theta \quad &\text{(addition formula)} \\
> \mathbf i_1 &= \sin\theta\,\mathbf i - \cos\theta\,\mathbf j \quad &\text{(polar components; legs of the triangle)} \\
> \mathbf j_1 &= \mathbf k\times\mathbf i_1 = \sin\theta\,\mathbf k\times\mathbf i - \cos\theta\,\mathbf k\times\mathbf j = \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{($\mathbf k\times\mathbf i = \mathbf j$, $\mathbf k\times\mathbf j = -\mathbf i$)} \\
> [{}_0R_1] &= \begin{bmatrix} \sin\theta & \cos\theta & 0 \cr -\cos\theta & \sin\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\sin^2\theta + \cos^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \sin^2\theta + \cos^2\theta & -\sin\theta\cos\theta + \cos\theta\sin\theta & 0 \cr -\cos\theta\sin\theta + \sin\theta\cos\theta & \cos^2\theta + \sin^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{10} &= \dot\theta\,\mathbf k, \qquad \dot{\mathbf i}_1 = \dot\theta\,\mathbf k\times\mathbf i_1 = \dot\theta\,\mathbf j_1, \qquad \dot{\mathbf j}_1 = \dot\theta\,\mathbf k\times\mathbf j_1 = -\dot\theta\,\mathbf i_1 \quad &\text{(Poisson)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \sin\theta\,\mathbf i - \cos\theta\,\mathbf j, \quad \mathbf j_1 = \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \quad \dot{\mathbf i}_1 = \dot\theta\,\mathbf j_1, \quad \dot{\mathbf j}_1 = -\dot\theta\,\mathbf i_1}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$ in the derivatives
> **Meaning:** with $\theta$ zero the string hangs straight down from $O$ and $\mathbf j_1$ is horizontal, pointing towards $B$; the derivative of $\mathbf i_1$ is the direction in which $G$ swings for a growing $\theta$.

![[attachments/EM-SOL/rb27-block-basis.svg]]

> [!derivation] Block basis: rotation by phi about k
> **Law:** simple rotation about the third axis; right-hand rule
> **Source:** Notes.pdf, Eq. 9.16; [Lecture 7, Slide 12]
>
> View of the plane $Oxy$ with $\mathbf k$ out of the paper (⊙): a positive $\varphi$ turns counterclockwise. $\mathbf i_B$: adjacent leg along $\mathbf i$ (cosine of $\varphi$), opposite leg along $\mathbf j$ (sine). $\mathbf j_B$: adjacent leg along $\mathbf j$ (cosine); the counterclockwise turn carries the tip of $\mathbf j$ to the left, towards minus $\mathbf i$, which is the minus sign.
>
> $$\begin{aligned}
> \mathbf i_B &= \cos\varphi\,\mathbf i + \sin\varphi\,\mathbf j, \qquad \mathbf j_B = -\sin\varphi\,\mathbf i + \cos\varphi\,\mathbf j \quad &\text{(legs of the two triangles)} \\
> [{}_0R_B] &= \begin{bmatrix} \cos\varphi & -\sin\varphi & 0 \cr \sin\varphi & \cos\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_B] &= 1\cdot\left(\cos^2\varphi + \sin^2\varphi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_B][{}_0R_B]^T &= \begin{bmatrix} \cos^2\varphi + \sin^2\varphi & \cos\varphi\sin\varphi - \sin\varphi\cos\varphi & 0 \cr \sin\varphi\cos\varphi - \cos\varphi\sin\varphi & \sin^2\varphi + \cos^2\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{B0} &= \dot\varphi\,\mathbf k \quad &\text{(rate of the angle along its axis)} \\
> \boldsymbol\alpha_{B0} &= \ddot\varphi\,\mathbf k + \dot\varphi\,\dot{\mathbf k} = \ddot\varphi\,\mathbf k \quad &\text{(product rule; $\mathbf k$ fixed)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \cos\varphi\,\mathbf i + \sin\varphi\,\mathbf j, \quad \mathbf j_B = -\sin\varphi\,\mathbf i + \cos\varphi\,\mathbf j, \quad \boldsymbol\omega_{B0} = \dot\varphi\,\mathbf k, \quad \boldsymbol\alpha_{B0} = \ddot\varphi\,\mathbf k}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$; $[\mathrm{T^{-2}}]$
> **Meaning:** the block turns about the fixed direction $\mathbf k$ only, so its angular acceleration is the second rate of $\varphi$ along $\mathbf k$, with no term from a turning axis.

> [!derivation] Constraint of the string, and positions of G, P and A
> **Law:** inextensible string over frictionless pulleys of negligible radius; position vectors
> **Source:** Notes.pdf, Sec. 13.4; Notes.pdf, Sec. 6.6; Problems.pdf, p. 57
>
> The string runs straight from $G$ to $O$, from $O$ to $C$ along the axis $Ox$ and down from $C$ to $P$; the pulleys have negligible radius, so the three straight pieces add up to the whole length. $A$ is the midpoint of the short edge on the side of $\mathbf i_B$, at half the width from $G$.
>
> $$\begin{aligned}
> |\overrightarrow{OG}| + |\overrightarrow{OC}| + |\overrightarrow{CP}| &= |\overrightarrow{OG}| + 2L + \xi = 6L \;\Rightarrow\; |\overrightarrow{OG}| = 4L - \xi \quad &\text{(length of the string)} \\
> \mathbf r_0^G &= \left(4L - \xi\right)\mathbf i_1 \quad &\text{(along the string piece $OG$)} \\
> \mathbf r_0^P &= \overrightarrow{OC} + \overrightarrow{CP} = -2L\,\mathbf i - \xi\,\mathbf j \quad &\text{($P$ below $C$)} \\
> \mathbf r_0^A &= \mathbf r_0^G + L\,\mathbf i_B = \left(4L - \xi\right)\mathbf i_1 + L\,\mathbf i_B \quad &\text{(half of the width $2L$ along $\mathbf i_B$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = \left(4L - \xi\right)\left(\sin\theta\,\mathbf i - \cos\theta\,\mathbf j\right), \qquad \mathbf r_0^P = -2L\,\mathbf i - \xi\,\mathbf j, \qquad \mathbf r_0^A = \mathbf r_0^G + L\left(\cos\varphi\,\mathbf i + \sin\varphi\,\mathbf j\right)}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** when the weight goes down (growing $\xi$) the string piece $OG$ shortens by the same length and the block rises towards $O$.

> [!derivation] Part (b): velocity and acceleration of G and of P
> **Law:** derivative of a vector written in a moving basis; product rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 6]
>
> $$\begin{aligned}
> \mathbf v_0^G &= \frac{d}{dt}\left(4L - \xi\right)\mathbf i_1 + \left(4L - \xi\right)\dot{\mathbf i}_1 = -\dot\xi\,\mathbf i_1 + \left(4L - \xi\right)\dot\theta\,\mathbf j_1 \quad &\text{(product rule; Poisson)} \\
> \mathbf a_0^G &= -\ddot\xi\,\mathbf i_1 - \dot\xi\,\dot{\mathbf i}_1 - \dot\xi\dot\theta\,\mathbf j_1 + \left(4L - \xi\right)\ddot\theta\,\mathbf j_1 + \left(4L - \xi\right)\dot\theta\,\dot{\mathbf j}_1 \quad &\text{(product rule on both terms)} \\
> &= -\ddot\xi\,\mathbf i_1 - 2\dot\xi\dot\theta\,\mathbf j_1 + \left(4L - \xi\right)\ddot\theta\,\mathbf j_1 - \left(4L - \xi\right)\dot\theta^2\,\mathbf i_1 \quad &\text{(Poisson; collect the two equal terms)} \\
> \mathbf v_0^P &= -\dot\xi\,\mathbf j, \qquad \mathbf a_0^P = -\ddot\xi\,\mathbf j \quad &\text{(derivatives in the fixed basis)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_0^G = \left(4L - \xi\right)\mathbf i_1, \qquad \mathbf v_0^G = -\dot\xi\,\mathbf i_1 + \left(4L - \xi\right)\dot\theta\,\mathbf j_1 \\ \mathbf a_0^G = -\left[\ddot\xi + \left(4L - \xi\right)\dot\theta^2\right]\mathbf i_1 + \left[\left(4L - \xi\right)\ddot\theta - 2\dot\xi\dot\theta\right]\mathbf j_1, \qquad \mathbf a_0^P = -\ddot\xi\,\mathbf j \end{gathered}}$$
>
> **Units:** $[\mathrm L][\mathrm{T^{-1}}]$; $[\mathrm L][\mathrm{T^{-2}}]$ in every term
> **Meaning:** along the string the acceleration of $G$ has the reeling term and the centripetal term (towards $O$); across it, the angular acceleration term and the Coriolis-like term of the reeling and swinging motions together.

### Center of Mass and Inertia Tensor

> [!derivation] Tensor of inertia of the block at G
> **Law:** moments and products of inertia as volume integrals in Cartesian coordinates; symmetry of the rectangle
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.6; [Lecture 8, Slide 10]
>
> The block is homogeneous, of thickness $e$ along $\mathbf k$, so its density is $2m/(2L\cdot L\cdot e)$, written $\rho_m$. Body coordinates $x$ from minus $L$ to $L$ along $\mathbf i_B$, $y$ from minus $L/2$ to $L/2$ along $\mathbf j_B$, $z$ from minus $e/2$ to $e/2$; the element of mass is $\rho_m\,dx\,dy\,dz$. The centre of mass is the geometric centre $G$, because every first moment is the integral of an odd function over a symmetric interval.
>
> $$\begin{aligned}
> \int_{-L}^{L}x^2\,dx &= \left[\frac{x^3}{3}\right]_{-L}^{L} = \frac{L^3}{3} - \left(-\frac{L^3}{3}\right) = \frac{2L^3}{3} \quad &\text{(antiderivative; Barrow's rule)} \\
> \int_{-L/2}^{L/2}y^2\,dy &= \left[\frac{y^3}{3}\right]_{-L/2}^{L/2} = \frac{L^3}{24} - \left(-\frac{L^3}{24}\right) = \frac{L^3}{12} \quad &\text{(antiderivative; Barrow's rule)} \\
> I_{zz} &= \rho_m\int_{-e/2}^{e/2}\!\!dz\left(\int_{-L}^{L}x^2\,dx\cdot L + 2L\cdot\int_{-L/2}^{L/2}y^2\,dy\right) = \rho_m\,e\left(\frac{2L^4}{3} + \frac{L^4}{6}\right) \quad &\text{(squared distance to the axis $Gz_B$ is the sum of the squares of $x$ and $y$)} \\
> &= \frac{2m}{2L^2 e}\cdot e\cdot\frac{5L^4}{6} = \frac{5mL^2}{6} \quad &\text{(value of $\rho_m$)} \\
> P_{xz} &= \rho_m\int x\,dx\int dy\int z\,dz = 0, \qquad P_{yz} = 0 \quad &\text{(odd integrands over symmetric intervals)}
> \end{aligned}$$
>
> $$\boxed{I_{zz}^G = \frac{5mL^2}{6}, \qquad P_{xz} = P_{yz} = 0}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the axis $Gz_B$ is a principal axis, so the angular momentum of the planar motion is along $\mathbf k$; the thickness does not enter. The value is the one printed in the key.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momenta and kinetic energy of the block and the weight
> **Law:** linear momentum; angular momentum about the centre of mass; Koenig's theorem
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 9]
>
> $$\begin{aligned}
> \mathbf p_0 &= 2m\,\mathbf v_0^G + m\,\mathbf v_0^P = -2m\dot\xi\,\mathbf i_1 + 2m\left(4L - \xi\right)\dot\theta\,\mathbf j_1 - m\dot\xi\,\mathbf j \quad &\text{(Eq. 11.3 for each body)} \\
> \mathbf H_G^B &= \bar{\bar I}_G\cdot\boldsymbol\omega_{B0} = \frac{5mL^2}{6}\,\dot\varphi\,\mathbf k \quad &\text{(Eq. 11.12; principal axis $\mathbf k$)} \\
> T^B &= \frac12\,2m\left(v_0^G\right)^2 + \frac12\,I_{zz}^G\,\dot\varphi^2 = m\left[\dot\xi^2 + \left(4L - \xi\right)^2\dot\theta^2\right] + \frac{5mL^2}{12}\,\dot\varphi^2 \quad &\text{(Eq. 11.31; orthonormal $\mathbf i_1$, $\mathbf j_1$)} \\
> T^P &= \frac12\,m\dot\xi^2 \quad &\text{(particle)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_G^B = \frac{5mL^2}{6}\,\dot\varphi\,\mathbf k, \qquad T = \frac32\,m\dot\xi^2 + m\left(4L - \xi\right)^2\dot\theta^2 + \frac{5mL^2}{12}\,\dot\varphi^2}$$
>
> **Units:** kg m$^2$/s; J in every term
> **Meaning:** the reeling rate enters the energy with the mass of the block and of the weight together (the factor 3/2 is the half of $3m$), since both move with the speed of the string.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb27-exploded.svg]]

The exploded view separates the block, the weight $P$, the string and the two pulleys. The string is massless and pulls each end along itself; the pulleys are massless and frictionless, so the tension $T$ is the same on both sides of each of them (box below). The guide on the vertical through $C$ is frictionless and pushes $P$ horizontally. The block moves in the plane $Oxy$ by hypothesis of the statement, and every load below lies in that plane.

> [!derivation] Tension along the string
> **Law:** equations of a massless pulley; moment about its fixed axle
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 13.4
>
> Take the pulley at $O$, of radius $r$ that later tends to zero, with tensions $T_1$ and $T_2$ on its two sides. The axle is frictionless (no torque about $\mathbf k$) and the pulley has no mass, so its angular momentum is zero.
>
> $$\begin{aligned}
> \mathbf 0 &= \frac{d\mathbf H_O^{\text{pulley}}}{dt} = \left(r\,T_1 - r\,T_2\right)\mathbf k \quad &\text{(Eq. 12.13 about the fixed axle; zero mass)} \\
> T_1 &= T_2 \quad &\text{(divide by $r$)}
> \end{aligned}$$
>
> $$\boxed{T_{GO} = T_{OC} = T_{CP} \equiv T}$$
>
> **Units:** N
> **Meaning:** one unknown tension for the whole string; the axle reactions act on the pulleys only and never on the block or on $P$.

| Load | Body | Point | Expression | Kind |
| :--- | :--- | :--- | :--- | :--- |
| Weight of $P$ | $P$ | $P$ | $-mg\,\mathbf j$ | applied |
| String on $P$ | $P$ | $P$ | $T\,\mathbf j$ (towards $C$) | constraint |
| Guide on $P$ | $P$ | $P$ | $N_P\,\mathbf i$ | constraint |
| Weight of the block | block | $G$ | $-2mg\,\mathbf j = 2mg\left(\cos\theta\,\mathbf i_1 - \sin\theta\,\mathbf j_1\right)$ | applied |
| String on the block | block | $G$ | $-T\,\mathbf i_1$ (towards $O$) | constraint |
| Spring on the block | block | $A$ | $\mathbf F_s = -k\left(\mathbf r_0^A - \mathbf r_0^B\right)$ | applied |

> [!derivation] Part (c): spring force, its components in B1 and its moment about G
> **Law:** linear spring of zero natural length; vector product expanded along the first row
> **Source:** Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 11]
>
> Write $\mathbf d$ for the vector from $B$ to $A$. The weight in $\mathcal B_1$ uses the inverse of the string basis: minus $\mathbf j$ dotted with $\mathbf i_1$ is the cosine of $\theta$, dotted with $\mathbf j_1$ minus the sine.
>
> $$\begin{aligned}
> \mathbf d &= \mathbf r_0^A - 2L\,\mathbf i = \left[\left(4L - \xi\right)\sin\theta + L\cos\varphi - 2L\right]\mathbf i + \left[-\left(4L - \xi\right)\cos\theta + L\sin\varphi\right]\mathbf j \quad &\text{(positions of $A$ and $B$)} \\
> \mathbf d\cdot\mathbf i_1 &= \left(4L - \xi\right)\left(\sin^2\theta + \cos^2\theta\right) + L\left(\cos\varphi\sin\theta - \sin\varphi\cos\theta\right) - 2L\sin\theta \quad &\text{(dot product with $\sin\theta\,\mathbf i - \cos\theta\,\mathbf j$)} \\
> &= 4L - \xi - L\sin\left(\varphi - \theta\right) - 2L\sin\theta \quad &\text{(Pythagoras; sine of a difference)} \\
> \mathbf d\cdot\mathbf j_1 &= L\left(\cos\varphi\cos\theta + \sin\varphi\sin\theta\right) - 2L\cos\theta = L\cos\left(\varphi - \theta\right) - 2L\cos\theta \quad &\text{(dot product with $\cos\theta\,\mathbf i + \sin\theta\,\mathbf j$; the terms in $4L - \xi$ cancel)} \\
> \overrightarrow{GA}\times\mathbf F_s &= -k\,L\begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr \cos\varphi & \sin\varphi & 0 \cr d_x & d_y & 0 \end{vmatrix} = -kL\left(d_y\cos\varphi - d_x\sin\varphi\right)\mathbf k \quad &\text{(expand along the first row)} \\
> d_y\cos\varphi - d_x\sin\varphi &= -\left(4L - \xi\right)\left(\cos\theta\cos\varphi + \sin\theta\sin\varphi\right) + 2L\sin\varphi = -\left(4L - \xi\right)\cos\left(\varphi - \theta\right) + 2L\sin\varphi \quad &\text{(the terms $L\sin\varphi\cos\varphi$ cancel)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf F_s = -k\left[4L - \xi - L\sin(\varphi - \theta) - 2L\sin\theta\right]\mathbf i_1 - k\left[L\cos(\varphi - \theta) - 2L\cos\theta\right]\mathbf j_1 \\ \mathbf M_G^s = kL\left[\left(4L - \xi\right)\cos(\varphi - \theta) - 2L\sin\varphi\right]\mathbf k \end{gathered}}$$
>
> **Units:** N; N m
> **Meaning:** the spring pulls $A$ straight towards $B$ with a force proportional to their distance. Its moment about $G$ is the only moment on the block: the weight and the string act at $G$ itself.

> [!derivation] Equations of the weight P and of the block
> **Law:** Newton's second law for a particle and for the centre of mass of the block; moment equation about the centre of mass
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.9; Notes.pdf, Eq. 13.10
>
> The pole of the moment equation is $G$, the centre of mass, so the term in the velocity of the pole vanishes (velocity of $G$ crossed with a momentum parallel to it); the basis direction $\mathbf k$ is fixed, so the angular momentum is differentiated component by component.
>
> $$\begin{aligned}
> m\left(-\ddot\xi\,\mathbf j\right) &= -mg\,\mathbf j + T\,\mathbf j + N_P\,\mathbf i \quad &\text{(Eq. 12.8 for $P$)} \\
> 2m\,\mathbf a_0^G\cdot\mathbf i_1 &= -2m\left[\ddot\xi + \left(4L - \xi\right)\dot\theta^2\right] = 2mg\cos\theta - k\left[4L - \xi - L\sin(\varphi - \theta) - 2L\sin\theta\right] - T \quad &\text{(Eq. 12.8 for the block along $\mathbf i_1$)} \\
> 2m\,\mathbf a_0^G\cdot\mathbf j_1 &= 2m\left[\left(4L - \xi\right)\ddot\theta - 2\dot\xi\dot\theta\right] = -2mg\sin\theta - k\left[L\cos(\varphi - \theta) - 2L\cos\theta\right] \quad &\text{(Eq. 12.8 for the block along $\mathbf j_1$)} \\
> \frac{d\mathbf H_G^B}{dt} &= \frac{5mL^2}{6}\,\ddot\varphi\,\mathbf k = \mathbf M_G^s \quad &\text{(Eq. 12.13 about $G$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} -m\ddot\xi = -mg + T, \qquad N_P = 0 \\ -2m\left[\ddot\xi + \left(4L - \xi\right)\dot\theta^2\right] = 2mg\cos\theta - k\left[4L - \xi - L\sin(\varphi - \theta) - 2L\sin\theta\right] - T \\ 2m\left[\left(4L - \xi\right)\ddot\theta - 2\dot\xi\dot\theta\right] = -2mg\sin\theta - kL\left[\cos(\varphi - \theta) - 2\cos\theta\right] \\ \frac{5mL^2}{6}\,\ddot\varphi = kL\left[\left(4L - \xi\right)\cos(\varphi - \theta) - 2L\sin\varphi\right] \end{gathered}}$$
>
> **Units:** N in the force equations; N m in the moment equation
> **Meaning:** five scalar equations for five unknowns: the three second rates, the tension and the guide force. The guide force vanishes because $P$ has no horizontal acceleration and no other horizontal load.

> [!derivation] Part (d): three second order equations for xi, theta and phi
> **Law:** elimination of the tension with the equation of $P$
> **Source:** Notes.pdf, Sec. 13.4; Notes.pdf, Eq. 12.8
>
> $$\begin{aligned}
> T &= m\left(g - \ddot\xi\right) \quad &\text{(equation of $P$)} \\
> -2m\ddot\xi - 2m\left(4L - \xi\right)\dot\theta^2 &= 2mg\cos\theta - k\left[4L - \xi - L\sin(\varphi - \theta) - 2L\sin\theta\right] - mg + m\ddot\xi \quad &\text{(tension in the equation along $\mathbf i_1$)} \\
> 3m\ddot\xi &= -2m\left(4L - \xi\right)\dot\theta^2 - mg\left(2\cos\theta - 1\right) + k\left[4L - \xi - L\sin(\varphi - \theta) - 2L\sin\theta\right] \quad &\text{(collect the second rates on the left)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} 3m\ddot\xi = -2m\left(4L - \xi\right)\dot\theta^2 - mg\left(2\cos\theta - 1\right) + k\left[4L - \xi - L\sin(\varphi - \theta) - 2L\sin\theta\right] \\ 2m\left[\left(4L - \xi\right)\ddot\theta - 2\dot\xi\dot\theta\right] = -2mg\sin\theta - kL\left[\cos(\varphi - \theta) - 2\cos\theta\right] \\ \frac{5mL^2}{6}\,\ddot\varphi = kL\left[\left(4L - \xi\right)\cos(\varphi - \theta) - 2L\sin\varphi\right] \end{gathered}}$$
>
> **Units:** N in the first two equations; N m in the third
> **Meaning:** the three equations are coupled through the spring, which ties the rotation of the block to the swing and to the length of the string. The string stays tense, as assumed, while the tension, $m$ times the difference of $g$ and the second rate of $\xi$, is positive, that is while the weight falls with an acceleration smaller than $g$.

> [!derivation] Part (e): conservation of mechanical energy
> **Law:** power of the constraint forces; energy theorem; potential energy of the weights and of the spring
> **Source:** Notes.pdf, Eq. 12.29; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; [Lecture 10, Slide 18]
>
> The tension acts on the block at $G$ and on $P$; the guide force is normal to the velocity of $P$; the pulley reactions act on fixed axles. The weights and the spring are conservative.
>
> $$\begin{aligned}
> \dot W^{T} &= -T\,\mathbf i_1\cdot\mathbf v_0^G + T\,\mathbf j\cdot\mathbf v_0^P = -T\left(-\dot\xi\right) + T\left(-\dot\xi\right) = 0 \quad &\text{(string on the block plus string on $P$; here $T$ is the tension, not the kinetic energy)} \\
> \dot W^{N} &= N_P\,\mathbf i\cdot\left(-\dot\xi\,\mathbf j\right) = 0 \quad &\text{(guide normal to the motion of $P$)} \\
> V &= 2mg\,\mathbf j\cdot\mathbf r_0^G + mg\,\mathbf j\cdot\mathbf r_0^P + \frac k2\,\mathbf d\cdot\mathbf d = -2mg\left(4L - \xi\right)\cos\theta - mg\,\xi + \frac k2\,|\mathbf d|^2 \quad &\text{(Eq. 12.34; spring of zero natural length)} \\
> |\mathbf d|^2 &= \left(4L - \xi\right)^2 + L^2 + 4L^2 + 2L\left(4L - \xi\right)\left(\sin\theta\cos\varphi - \cos\theta\sin\varphi\right) - 4L\left(4L - \xi\right)\sin\theta - 4L^2\cos\varphi \quad &\text{(square of the two components of $\mathbf d$)} \\
> &= \left(4L - \xi\right)^2 + 5L^2 - 2L\left(4L - \xi\right)\sin(\varphi - \theta) - 4L\left(4L - \xi\right)\sin\theta - 4L^2\cos\varphi \quad &\text{(sine of a difference)} \\
> \int_0^t\frac{d}{dt'}\left(T + V\right)dt' &= \left[T + V\right]_0^t = 0 \quad &\text{(Eq. 12.33 with workless constraints; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\frac32\,m\dot\xi^2 + m\left(4L - \xi\right)^2\dot\theta^2 + \frac{5mL^2}{12}\,\dot\varphi^2 - 2mg\left(4L - \xi\right)\cos\theta - mg\,\xi + \frac k2\left[\left(4L - \xi\right)^2 + 5L^2 - 2L\left(4L - \xi\right)\sin(\varphi - \theta) - 4L\left(4L - \xi\right)\sin\theta - 4L^2\cos\varphi\right] = E_0}$$
>
> **Units:** J in every term
> **Meaning:** yes, the mechanical energy is conserved: the tension does positive work on one end of the string and the same negative work on the other, the guide and the pulley axles do no work, and the remaining forces derive from a potential. The constant is the value of the left side at the initial instant.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Degrees of freedom | Three: $\xi$, $\theta$, $\varphi$ |
| (b) Kinematics of $G$ and of the block | $\mathbf r_0^G = (4L - \xi)\,\mathbf i_1$; $\mathbf v_0^G = -\dot\xi\,\mathbf i_1 + (4L - \xi)\dot\theta\,\mathbf j_1$; $\mathbf a_0^G = -[\ddot\xi + (4L - \xi)\dot\theta^2]\,\mathbf i_1 + [(4L - \xi)\ddot\theta - 2\dot\xi\dot\theta]\,\mathbf j_1$, with $\mathbf i_1 = \sin\theta\,\mathbf i - \cos\theta\,\mathbf j$, $\mathbf j_1 = \cos\theta\,\mathbf i + \sin\theta\,\mathbf j$; $\boldsymbol\omega_{B0} = \dot\varphi\,\mathbf k$, $\boldsymbol\alpha_{B0} = \ddot\varphi\,\mathbf k$ |
| (c) Forces | On $P$: $-mg\,\mathbf j$, $T\,\mathbf j$, $N_P\,\mathbf i$ (zero). On the block: $-2mg\,\mathbf j$ and $-T\,\mathbf i_1$ at $G$; $\mathbf F_s = -k[4L - \xi - L\sin(\varphi - \theta) - 2L\sin\theta]\,\mathbf i_1 - k[L\cos(\varphi - \theta) - 2L\cos\theta]\,\mathbf j_1$ at $A$ |
| (d) Equations of motion | $3m\ddot\xi = -2m(4L - \xi)\dot\theta^2 - mg(2\cos\theta - 1) + k[4L - \xi - L\sin(\varphi - \theta) - 2L\sin\theta]$; $2m[(4L - \xi)\ddot\theta - 2\dot\xi\dot\theta] = -2mg\sin\theta - kL[\cos(\varphi - \theta) - 2\cos\theta]$; $\tfrac{5mL^2}{6}\ddot\varphi = kL[(4L - \xi)\cos(\varphi - \theta) - 2L\sin\varphi]$ |
| (e) Energy | Conserved: $\tfrac32 m\dot\xi^2 + m(4L - \xi)^2\dot\theta^2 + \tfrac{5mL^2}{12}\dot\varphi^2 - 2mg(4L - \xi)\cos\theta - mg\xi + \tfrac k2\lvert\overrightarrow{BA}\rvert^2 = E_0$ |

**Check against the official key:** the key (Problems.pdf, p. 81) uses the same basis ($\mathbf i_1$ along $OG$, $\mathbf j_1$ by the right-hand rule) and prints Newton's second law of the block along $\mathbf i_1$ with the tension, along $\mathbf j_1$, the equation of $P$ that gives the tension, and the moment equation about $G$ with the moment of inertia $5mL^2/6$. Each printed equation coincides term by term with the boxed equations of the block and of $P$ in the Free-Body Diagram section (the equation along $\mathbf i_1$ is printed before the tension is eliminated; part (d) eliminates it): **match**. The key prints no expression for the energy of part (e).

**Limiting cases and consistency:**

* **No spring.** With $k$ zero the third equation gives a constant spin of the block, and with the string vertical and at rest the first equation gives a second rate of $\xi$ of minus $g/3$: the weight rises and the block descends with the acceleration of an Atwood machine with masses $2m$ and $m$, the difference of the weights over the sum of the masses.
* **Tension in that case.** Then the tension is $m$ times the sum of $g$ and $g/3$, four thirds of $mg$: between the weight of $P$ and the weight of the block, as it must be for $P$ to accelerate upwards and the block downwards.
* **Spring force at the reference position.** With the string vertical, $\varphi$ zero and $\xi$ equal to $2L$, $A$ lies at $L\,\mathbf i - 2L\,\mathbf j$ and $B$ at $2L\,\mathbf i$; the bracket of the $\mathbf j_1$ component is $L$ minus $2L$, so the spring pulls $A$, and with it the block, towards plus $\mathbf j_1$, which is $\mathbf i$ at that instant: towards $B$, as expected from its position.
* **Dimensions.** $k$ times a length is a force like $mg$; $kL$ times a length is a moment like $mL^2$ times an angular acceleration; every term of the energy is in joules.

> [!example] Interactive simulator
> sim: {"archetype": "rb-planar-dynamics", "title": "Block hanging from the string over the pulley O (RB-27)", "intro": "Sample values: m = 1 kg, L = 1 m, k = 10 N/m, g = 9.81 m/s². Configuration read from the figure: ξ = 2L (so OG = 2L), θ = 20° (G to the right of the vertical through O) and φ = 40°, at rest. The system has three degrees of freedom; the archetype has one slider, so it turns the string about the pulley O (labelled A) with ξ held at 2L and the block turned with it, φ − θ held at 20°. The arrow r is the string from O to G; the blue arrows are the string from O to the pulley C and from C down to the weight P, and the pink arrow is the spring from A to B. The readouts are the force, moment and equations of motion of the solution at rest in the drawn configuration.", "params": {"shape": "rect", "a": 2.0, "b": 1.0, "px": 0.68404029, "py": 1.87938524, "zero": "down", "thetadot": 0, "extent": 3.8, "L": 1.0, "m": 1.0, "k": 10.0, "xi": 2.0, "g": 9.81}, "defaults": {"theta": 20}, "sliders": {"theta": {"label": "Angle θ of OG from the downward vertical (ξ and φ − θ held)", "min": -60, "max": 60}}, "readouts": [{"label": "φ = θ + 20° (held)", "expr": "deg(theta + pi/9)", "unit": "deg", "digits": 1}, {"label": "OG = 4L − ξ", "expr": "(4*L - xi)", "unit": "m", "digits": 4}, {"label": "I_zz^G = (5/6) m L² (block of mass 2m)", "expr": "5/6*m*L^2", "unit": "kg m²", "digits": 4}, {"label": "r_A · i = (4L − ξ) sin θ + L cos φ", "expr": "(4*L - xi)*sin(theta) + L*cos(theta + pi/9)", "unit": "m", "digits": 4}, {"label": "r_A · j = −(4L − ξ) cos θ + L sin φ", "expr": "-(4*L - xi)*cos(theta) + L*sin(theta + pi/9)", "unit": "m", "digits": 4}, {"label": "(c) F_s · i1 = −k[4L − ξ − L sin(φ − θ) − 2L sin θ]", "expr": "-k*((4*L - xi) - L*sin((theta + pi/9) - theta) - 2*L*sin(theta))", "unit": "N", "digits": 4}, {"label": "(c) F_s · j1 = −k[L cos(φ − θ) − 2L cos θ]", "expr": "-k*(L*cos((theta + pi/9) - theta) - 2*L*cos(theta))", "unit": "N", "digits": 4}, {"label": "(c) M_G^s = kL[(4L − ξ) cos(φ − θ) − 2L sin φ]", "expr": "k*L*((4*L - xi)*cos((theta + pi/9) - theta) - 2*L*sin(theta + pi/9))", "unit": "N m", "digits": 4}, {"label": "(d) ξ̈ at rest = [−mg(2 cos θ − 1) + k(...)]/(3m)", "expr": "(-m*g*(2*cos(theta) - 1) + k*((4*L - xi) - L*sin((theta + pi/9) - theta) - 2*L*sin(theta)))/(3*m)", "unit": "m/s²", "digits": 4}, {"label": "Tension T = m (g − ξ̈)", "expr": "m*g - m*(-m*g*(2*cos(theta) - 1) + k*((4*L - xi) - L*sin((theta + pi/9) - theta) - 2*L*sin(theta)))/(3*m)", "unit": "N", "digits": 4}, {"label": "(d) θ̈ at rest = [−2mg sin θ − kL(cos(φ − θ) − 2 cos θ)]/(2m(4L − ξ))", "expr": "(-2*m*g*sin(theta) - k*L*(cos((theta + pi/9) - theta) - 2*cos(theta)))/(2*m*(4*L - xi))", "unit": "rad/s²", "digits": 4}, {"label": "(d) φ̈ = M_G^s / ((5/6) m L²)", "expr": "k*L*((4*L - xi)*cos((theta + pi/9) - theta) - 2*L*sin(theta + pi/9))/(5/6*m*L^2)", "unit": "rad/s²", "digits": 4}, {"label": "(e) V = −2mg(4L − ξ) cos θ − mgξ + (k/2)|BA|²", "expr": "-2*m*g*(4*L - xi)*cos(theta) - m*g*xi + k/2*((4*L - xi)^2 + 5*L^2 - 2*L*(4*L - xi)*sin((theta + pi/9) - theta) - 4*L*(4*L - xi)*sin(theta) - 4*L^2*cos(theta + pi/9))", "unit": "J", "digits": 4}], "vectors": [{"label": "C", "at": ["0", "0", "0"], "comp": ["-2*L", "0", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "P", "at": ["-2*L", "0", "0"], "comp": ["0", "-xi", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "B", "at": ["xG + L*cos(theta + pi/9)", "yG + L*sin(theta + pi/9)", "0"], "comp": ["2*L - xG - L*cos(theta + pi/9)", "-yG - L*sin(theta + pi/9)", "0"], "scale": 1, "cls": "m3-w"}]}

---

