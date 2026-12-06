---
type: problem
subject: Engineering Mechanics
unit: 7
id: rb-25
title: "Problem RB-25: Cylinder hanging from the ceiling by two strings"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-25: Cylinder hanging from the ceiling by two strings"
heading_solution: "Problem RB-25: Cylinder hanging from the ceiling by two strings"
tags: [engineering-mechanics, problem, topic-7]
---
# Problem RB-25: Cylinder hanging from the ceiling by two strings

## Statement

A heavy, homogeneous cylinder of mass $m$, length $2l$, and radius $l/3$ is hanging from the ceiling from points $A$ and $B$, supported by two massless strings of length $l$ each. The distance between $A$ and $B$ is $3l$. The strings are always straight and connected to the cylinder at points $C$ and $D$ as shown in the figure. We call $G$ the center of mass of the cylinder. In order to describe the motion of the cylinder, we define the inertial reference frame $S_0 : \{A, B_0\}$ with $B_0 : \{\boldsymbol{i}, \boldsymbol{j}, \boldsymbol{k}\}$, as $Axyz$ in the figure. The body-fixed reference frame $S_B : \{G, B_B\}$ with $B_B : \{\boldsymbol{i}_B, \boldsymbol{j}_B, \boldsymbol{k}_B\}$ is defined as $Gx_By_Bz_B$ in the figure. We denote the position of the center of mass of the cylinder $G$ as $\boldsymbol{r}_0^G = x_G\boldsymbol{i} + y_G\boldsymbol{j} + z_G\boldsymbol{k}$. We define $\beta$, $\theta$, and $\phi$, which are 3-2-1 Euler angles of the cylinder with respect to $S_0$, positive in the direction shown in the figure ($Gx_0$ is parallel to $Ax$). Observe that, for clarity, the figure only displays part of the auxiliary axes of these rotations. Lastly, the tensor of inertia of the cylinder about $G$ is given in terms of two known constants ($\lambda$, $\mu$) :

$$ \overline{\overline{I}}_G = ml^2 \begin{bmatrix} \lambda & 0 & 0 \\ 0 & \mu & 0 \\ 0 & 0 & \mu \end{bmatrix}_{BB} $$

* **(a)** What is the degree of freedom of this problem? What is the total number of *unknowns* in the problem? How many equations are needed to solve the problem?
* **(b)** Write down the position vectors of $C$ and $D$ as a function of the variables of the problem.
* **(c)** Calculate the angular velocity and angular acceleration of the body as a function of the variables of the problem and their derivatives.
* **(d)** Write down the equation of the constraints imposed by the strings.
* **(e)** Write down the expressions of all forces and moments of forces at $G$ acting on the cylinder.
* **(f)** Write down the equations of motion of the cylinder (plus any other necessary equations) that if integrated, would yield the evolution in time of these unknowns. Note that you do not need to integrate them.
* **(g)** Is the mechanical energy of the cylinder conserved in this problem? If so, write down its equation of conservation of energy. Is this an independent equation with respect to the set of equations of the previous question?

![[attachments/EM/T7-RB25-figure.png]]
*Figure: Cylinder hanging from $A$ and $B$ by two strings attached at $C$ and $D$, with the inertial frame $Axyz$, the body frame $Gx_By_Bz_B$, the Euler angles $\beta$, $\theta$, $\phi$ and the gravity $g$. Source: Problems.pdf, p. 55.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous cylinder of mass $m$, length $2l$ and radius $l/3$, hanging from the fixed points $A$ and $B$ of the ceiling by two massless strings of length $l$, always straight, attached to the cylinder at $C$ and $D$. Gravity acts along $-\mathbf k$.
* **Attachment points, read from the figure:** $C$ and $D$ are the centres of the two end faces, on the axis $Gx_B$, with $D$ on the side of positive $x_B$; so each one is at the distance $l$ from $G$. The strings are assumed taut (positive tensions), as the statement says.
* **Fixed frame:** $S_0\{A; \mathbf i, \mathbf j, \mathbf k\}$, the frame $Axyz$ of the figure: $\mathbf j$ along $AB$, $\mathbf k$ up, $\mathbf i$ towards the reader; $B$ is at the distance $3l$ from $A$ along $\mathbf j$. It is inertial.
* **Intermediate frames (3-2-1 sequence):** $S_1$ (yaw $\beta$ about $\mathbf k$), $S_2$ (pitch $\theta$ about $\mathbf j_1$); the axis $\mathbf i_2$ is the axis of the cylinder.
* **Body frame:** $S_B\{G; \mathbf i_B, \mathbf j_B, \mathbf k_B\}$, obtained from $S_2$ by the roll $\phi$ about $\mathbf i_2$, so $\mathbf i_B$ and $\mathbf i_2$ coincide; principal axes of inertia.
* **Coordinates:** $x_G$, $y_G$, $z_G$ and the angles $\beta$, $\theta$, $\phi$: six numbers, the configuration of a free rigid body.
* **Units:** all lengths in m, angles in rad, the tensions in N; $\lambda$ and $\mu$ are dimensionless.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass, homogeneous cylinder | $m$ | kg |
| Length, radius | $2l$, $l/3$ | m |
| Strings | length $l$, from $A$ to $C$ and from $B$ to $D$ | m |
| Fixed points | $\mathbf r_0^A = \mathbf 0$, $\mathbf r_0^B = 3l\,\mathbf j$ | m |
| Inertia tensor about $G$ | $ml^2\,\mathrm{diag}(\lambda, \mu, \mu)$ in $\mathcal B_B$ | kg m$^2$ |
| Gravity | $g$, along $-\mathbf k$ | m/s$^2$ |

> [!derivation] Part (a): degrees of freedom, unknowns and equations
> **Law:** counting of coordinates and holonomic constraints; Newton-Euler equations of a rigid body
> **Source:** Notes.pdf, Sec. 9.3; Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 7, Slide 13]
>
> $$\begin{aligned}
> n_{\text{DOF}} &= 6 - 2 = 4 \quad &\text{(six coordinates minus one distance constraint per taut string)} \\
> n_{\text{unknowns}} &= 6 + 2 = 8 \quad &\text{(the six coordinates plus the two tensions $T_C$, $T_D$)} \\
> n_{\text{equations}} &= 3 + 3 + 2 = 8 \quad &\text{(force equation, moment equation, two constraint equations)}
> \end{aligned}$$
>
> $$\boxed{4 \text{ degrees of freedom}; \quad 8 \text{ unknowns } (x_G, y_G, z_G, \beta, \theta, \phi, T_C, T_D); \quad 8 \text{ equations}}$$
>
> **Units:** pure numbers
> **Meaning:** the coordinates are not independent, so the six Newton-Euler equations, which contain the tensions, must be solved together with the two constraints; they cannot be decoupled.

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb25-beta.svg]]

> [!derivation] Yaw: rotation beta about k
> **Law:** simple rotation about the third axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Sec. 9.2.1; [Lecture 7, Slide 12]
>
> View from above with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right and $\mathbf j$ up; positive $\beta$ is counterclockwise, from $Gx_0$ to $Gx_1$ as in the figure.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\beta\,\mathbf i + \sin\beta\,\mathbf j \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf i$, opposite leg along $\mathbf j$)} \\
> \mathbf j_1 &= -\sin\beta\,\mathbf i + \cos\beta\,\mathbf j \quad &\text{($\mathbf j$ turned counterclockwise about $\mathbf k$ (⊙) leans to negative $\mathbf i$)} \\
> \mathbf k_1 &= \mathbf k \quad &\text{(the rotation axis does not move)} \\
> \det[{}_0R_1] &= \cos^2\beta + \sin^2\beta = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\beta + \sin^2\beta & \cos\beta\sin\beta - \sin\beta\cos\beta & 0 \cr \sin\beta\cos\beta - \cos\beta\sin\beta & \sin^2\beta + \cos^2\beta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{bmatrix} \cos\beta & -\sin\beta & 0 \cr \sin\beta & \cos\beta & 0 \cr 0 & 0 & 1 \end{bmatrix}}$$
>
> **Units:** dimensionless
> **Meaning:** $\mathbf i_1$ is the horizontal projection of the axis of the cylinder.

![[attachments/EM-SOL/rb25-theta.svg]]

> [!derivation] Pitch: rotation theta about j1
> **Law:** simple rotation about the second axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 1.19; Notes.pdf, Sec. 9.2.1; [Lecture 7, Slide 12]
>
> View with $\mathbf j_1$ out of the paper (⊙), $\mathbf k_1$ to the right and $\mathbf i_1$ up (because $\mathbf k_1\times\mathbf i_1$ is $\mathbf j_1$); positive $\theta$ is counterclockwise, turning $\mathbf i_1$ towards $-\mathbf k_1$: the axis of the cylinder dips below the horizontal, as the figure draws $x_B$ below $x_1$.
>
> $$\begin{aligned}
> \mathbf i_2 &= \cos\theta\,\mathbf i_1 - \sin\theta\,\mathbf k_1 \quad &\text{($\mathbf i_1$, pointing up in this view, turned counterclockwise leans to negative $\mathbf k_1$; hypotenuse 1)} \\
> \mathbf k_2 &= \sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf k_1 \quad &\text{(adjacent leg along $\mathbf k_1$, opposite leg along $\mathbf i_1$)} \\
> \mathbf j_2 &= \mathbf j_1 \quad &\text{(the rotation axis does not move)} \\
> [{}_1R_2] &= \begin{bmatrix} \cos\theta & 0 & \sin\theta \cr 0 & 1 & 0 \cr -\sin\theta & 0 & \cos\theta \end{bmatrix} \quad &\text{(columns: $\mathbf i_2$, $\mathbf j_2$, $\mathbf k_2$ in $\mathcal B_1$)} \\
> \det[{}_1R_2] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the second row)} \\
> [{}_1R_2][{}_1R_2]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & 0 & -\cos\theta\sin\theta + \sin\theta\cos\theta \cr 0 & 1 & 0 \cr -\sin\theta\cos\theta + \cos\theta\sin\theta & 0 & \sin^2\theta + \cos^2\theta \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_2 = \cos\theta\cos\beta\,\mathbf i + \cos\theta\sin\beta\,\mathbf j - \sin\theta\,\mathbf k, \quad \mathbf j_2 = -\sin\beta\,\mathbf i + \cos\beta\,\mathbf j, \quad \mathbf k_2 = \sin\theta\cos\beta\,\mathbf i + \sin\theta\sin\beta\,\mathbf j + \cos\theta\,\mathbf k}$$
>
> **Units:** dimensionless
> **Meaning:** the boxed components follow by substituting the yaw box ($\mathbf i_1$ in $\mathcal B_0$); $\theta$ is the angle by which the axis of the cylinder dips below the horizontal.

![[attachments/EM-SOL/rb25-phi.svg]]

> [!derivation] Roll: rotation phi about i2
> **Law:** simple rotation about the first axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 1.18; Notes.pdf, Sec. 9.2.1; [Lecture 7, Slide 12]
>
> View with $\mathbf i_2$ out of the paper (⊙), $\mathbf j_2$ to the right and $\mathbf k_2$ up; positive $\phi$ is counterclockwise.
>
> $$\begin{aligned}
> \mathbf j_B &= \cos\phi\,\mathbf j_2 + \sin\phi\,\mathbf k_2 \quad &\text{(hypotenuse 1: adjacent leg along $\mathbf j_2$, opposite leg along $\mathbf k_2$)} \\
> \mathbf k_B &= -\sin\phi\,\mathbf j_2 + \cos\phi\,\mathbf k_2 \quad &\text{($\mathbf k_2$ turned counterclockwise about $\mathbf i_2$ (⊙) leans to negative $\mathbf j_2$)} \\
> \mathbf i_B &= \mathbf i_2, \qquad [{}_2R_B] = \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\phi & -\sin\phi \cr 0 & \sin\phi & \cos\phi \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k_B$ in $\mathcal B_2$)} \\
> \det[{}_2R_B] &= 1\cdot\left(\cos^2\phi + \sin^2\phi\right) = 1 \quad &\text{(expand along the first row)} \\
> [{}_2R_B][{}_2R_B]^T &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos^2\phi + \sin^2\phi & \cos\phi\sin\phi - \sin\phi\cos\phi \cr 0 & \sin\phi\cos\phi - \cos\phi\sin\phi & \sin^2\phi + \cos^2\phi \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{[{}_2R_B] = \begin{bmatrix} 1 & 0 & 0 \cr 0 & \cos\phi & -\sin\phi \cr 0 & \sin\phi & \cos\phi \end{bmatrix}}$$
>
> **Units:** dimensionless
> **Meaning:** the roll turns the cylinder about its own axis; it moves no point of the axis, so $C$ and $D$ do not depend on $\phi$.

> [!derivation] Inverse components of the fixed vectors in the axle basis
> **Law:** inverse change of basis: the rows of the matrix give the fixed vectors in the rotated basis
> **Source:** Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.16
>
> $$\begin{aligned}
> \mathbf k &= \left(\mathbf k\cdot\mathbf i_2\right)\mathbf i_2 + \left(\mathbf k\cdot\mathbf j_2\right)\mathbf j_2 + \left(\mathbf k\cdot\mathbf k_2\right)\mathbf k_2 = -\sin\theta\,\mathbf i_2 + \cos\theta\,\mathbf k_2 \quad &\text{(third components of the boxed $\mathbf i_2$, $\mathbf j_2$, $\mathbf k_2$)} \\
> \mathbf j &= \cos\theta\sin\beta\,\mathbf i_2 + \cos\beta\,\mathbf j_2 + \sin\theta\sin\beta\,\mathbf k_2 \quad &\text{(second components)} \\
> \mathbf r_0^G\cdot\mathbf j_2 &= -x_G\sin\beta + y_G\cos\beta \equiv \rho_2 \quad &\text{(projection of the position of $G$)} \\
> \mathbf r_0^G\cdot\mathbf k_2 &= x_G\sin\theta\cos\beta + y_G\sin\theta\sin\beta + z_G\cos\theta \equiv \rho_3 \quad &\text{(projection of the position of $G$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf k = -\sin\theta\,\mathbf i_2 + \cos\theta\,\mathbf k_2, \qquad \mathbf j = \cos\theta\sin\beta\,\mathbf i_2 + \cos\beta\,\mathbf j_2 + \sin\theta\sin\beta\,\mathbf k_2}$$
>
> **Units:** dimensionless; $\rho_2$, $\rho_3$ in m
> **Meaning:** these projections are needed to write the moments of the string forces in the axle basis.

> [!derivation] Part (b): position vectors of C and D
> **Law:** position vector as a sum of segments along the axis of the cylinder
> **Source:** Notes.pdf, Eq. 9.1; Notes.pdf, Sec. 7.4; Problems.pdf, p. 55
>
> $$\begin{aligned}
> \mathbf r_0^C &= \mathbf r_0^G - l\,\mathbf i_2 \quad &\text{(C at the centre of the end face on the negative side of $x_B$)} \\
> &= \left(x_G - l\cos\theta\cos\beta\right)\mathbf i + \left(y_G - l\cos\theta\sin\beta\right)\mathbf j + \left(z_G + l\sin\theta\right)\mathbf k \quad &\text{(components of $\mathbf i_2$ from the pitch box)} \\
> \mathbf r_0^D &= \mathbf r_0^G + l\,\mathbf i_2 \quad &\text{(D at the opposite end face)} \\
> &= \left(x_G + l\cos\theta\cos\beta\right)\mathbf i + \left(y_G + l\cos\theta\sin\beta\right)\mathbf j + \left(z_G - l\sin\theta\right)\mathbf k \quad &\text{(same components with the opposite sign)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^C = \mathbf r_0^G - l\,\mathbf i_2, \qquad \mathbf r_0^D = \mathbf r_0^G + l\,\mathbf i_2, \qquad \mathbf i_2 = \cos\theta\cos\beta\,\mathbf i + \cos\theta\sin\beta\,\mathbf j - \sin\theta\,\mathbf k}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** for positive $\theta$ the end $D$ hangs lower than $C$ by $2l\sin\theta$.

> [!derivation] Part (c): angular velocity and angular acceleration
> **Law:** additivity of angular velocities; derivative of a vector through the moving frame $S_2$
> **Source:** Notes.pdf, Eq. 3.14; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 9.21; [Lecture 7, Slide 12]
>
> $$\begin{aligned}
> \boldsymbol\omega_{B0} &= \dot\phi\,\mathbf i_2 + \dot\theta\,\mathbf j_1 + \dot\beta\,\mathbf k \quad &\text{(Eq. 3.14: each rate along its own axis)} \\
> &= \dot\phi\,\mathbf i_2 + \dot\theta\,\mathbf j_2 + \dot\beta\left(-\sin\theta\,\mathbf i_2 + \cos\theta\,\mathbf k_2\right) \quad &\text{($\mathbf j_1 = \mathbf j_2$; inverse box for $\mathbf k$)} \\
> \boldsymbol\omega_{20} &= \dot\theta\,\mathbf j_2 + \dot\beta\,\mathbf k = -\dot\beta\sin\theta\,\mathbf i_2 + \dot\theta\,\mathbf j_2 + \dot\beta\cos\theta\,\mathbf k_2 \quad &\text{(the same without the roll)} \\
> \boldsymbol\alpha_{B0} &= \left.\frac{d\boldsymbol\omega_{B0}}{dt}\right|_2 + \boldsymbol\omega_{20}\times\boldsymbol\omega_{B0} \quad &\text{(Eq. 3.8 with the frame $S_2$)} \\
> \left.\frac{d\boldsymbol\omega_{B0}}{dt}\right|_2 &= \left(\ddot\phi - \ddot\beta\sin\theta - \dot\beta\,\dot\theta\cos\theta\right)\mathbf i_2 + \ddot\theta\,\mathbf j_2 + \left(\ddot\beta\cos\theta - \dot\beta\,\dot\theta\sin\theta\right)\mathbf k_2 \quad &\text{(product and chain rules)} \\
> \boldsymbol\omega_{20}\times\boldsymbol\omega_{B0} &= \boldsymbol\omega_{20}\times\left(\boldsymbol\omega_{20} + \dot\phi\,\mathbf i_2\right) = \dot\phi\,\boldsymbol\omega_{20}\times\mathbf i_2 = \dot\phi\left(\dot\beta\cos\theta\,\mathbf j_2 - \dot\theta\,\mathbf k_2\right) \quad &\text{($\mathbf j_2\times\mathbf i_2 = -\mathbf k_2$, $\mathbf k_2\times\mathbf i_2 = \mathbf j_2$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \boldsymbol\omega_{B0} = \left(\dot\phi - \dot\beta\sin\theta\right)\mathbf i_2 + \dot\theta\,\mathbf j_2 + \dot\beta\cos\theta\,\mathbf k_2 \\ \boldsymbol\alpha_{B0} = \left(\ddot\phi - \ddot\beta\sin\theta - \dot\beta\,\dot\theta\cos\theta\right)\mathbf i_2 + \left(\ddot\theta + \dot\beta\,\dot\phi\cos\theta\right)\mathbf j_2 + \left(\ddot\beta\cos\theta - \dot\beta\,\dot\theta\sin\theta - \dot\theta\,\dot\phi\right)\mathbf k_2 \end{gathered}}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ and $[\mathrm{T^{-2}}]$
> **Meaning:** the axial component is the roll rate corrected by the part of the yaw rate along the tilted axis; the last terms of the acceleration come from the turning of the axle basis itself.

> [!derivation] Part (d): constraint equations of the strings
> **Law:** inextensible taut string: fixed distance between its two ends
> **Source:** Notes.pdf, Sec. 7.4; Notes.pdf, Eq. 9.1; Problems.pdf, p. 55
>
> $$\begin{aligned}
> \left|\mathbf r_0^C - \mathbf r_0^A\right|^2 &= l^2 \quad &\text{(string AC of length $l$; $A$ at the origin)} \\
> \left(x_G - l\cos\theta\cos\beta\right)^2 + \left(y_G - l\cos\theta\sin\beta\right)^2 + \left(z_G + l\sin\theta\right)^2 &= l^2 \quad &\text{(components of $C$)} \\
> \left|\mathbf r_0^D - \mathbf r_0^B\right|^2 &= l^2 \quad &\text{(string BD; $B$ at $3l\,\mathbf j$)} \\
> \left(x_G + l\cos\theta\cos\beta\right)^2 + \left(y_G + l\cos\theta\sin\beta - 3l\right)^2 + \left(z_G - l\sin\theta\right)^2 &= l^2 \quad &\text{(components of $D$ minus those of $B$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \left(\frac{x_G}{l} - \cos\theta\cos\beta\right)^2 + \left(\frac{y_G}{l} - \cos\theta\sin\beta\right)^2 + \left(\frac{z_G}{l} + \sin\theta\right)^2 = 1 \\ \left(\frac{x_G}{l} + \cos\theta\cos\beta\right)^2 + \left(3 - \cos\theta\sin\beta - \frac{y_G}{l}\right)^2 + \left(\sin\theta - \frac{z_G}{l}\right)^2 = 1 \end{gathered}}$$
>
> **Units:** dimensionless after dividing by $l^2$
> **Meaning:** two holonomic, time-independent constraints; they hold while the tensions are positive.

### Center of Mass and Inertia Tensor

![[attachments/EM-SOL/rb25-cylinder.svg]]

> [!derivation] Moments of inertia of the cylinder about G (value of the constants)
> **Law:** definition of the moments of inertia; cylindrical coordinates with their Jacobian
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.13; Notes.pdf, Sec. 10.4; [Lecture 8, Slide 10]
>
> The statement keeps $\lambda$ and $\mu$ as known constants; the integrals give their values for the homogeneous cylinder. Cylindrical coordinates about $Gx_B$: $x_B$ from $-l$ to $l$, the radius $s$ from $0$ to $R$ (with $R$ equal to $l/3$), the angle $\alpha$ from $0$ to $2\pi$, with $y_B$ equal to $s\cos\alpha$ and $z_B$ equal to $s\sin\alpha$. By symmetry $G$ is the centre and the axes are principal (the products vanish: odd integrands over symmetric limits).
>
> $$\begin{aligned}
> dm &= \frac{m}{\pi R^2\,2l}\,s\,ds\,d\alpha\,dx_B \quad &\text{(density times volume element; Jacobian $s$)} \\
> I_{x_B} &= \int s^2\,dm = \frac{m}{2\pi R^2 l}\,(2l)(2\pi)\left[\frac{s^4}{4}\right]_0^R = \frac{m R^2}{2} = \frac{m l^2}{18} \quad &\text{(antiderivative; Barrow with both limits; $R^2 = l^2/9$)} \\
> \int x_B^2\,dm &= \frac{m}{2\pi R^2 l}\,(2\pi)\left[\frac{s^2}{2}\right]_0^R\left[\frac{x_B^3}{3}\right]_{-l}^{l} = \frac{m}{2l}\cdot\frac{2l^3}{3} = \frac{m l^2}{3} \quad &\text{(Barrow: $l^3/3 - (-l^3/3)$)} \\
> \int z_B^2\,dm &= \frac{m}{2\pi R^2 l}\,(2l)\left[\frac{s^4}{4}\right]_0^R\int_0^{2\pi}\sin^2\alpha\,d\alpha = \frac{m}{2\pi R^2 l}\,(2l)\,\frac{R^4}{4}\,\pi = \frac{m R^2}{4} = \frac{m l^2}{36} \quad &\text{($\sin^2\alpha = (1 - \cos 2\alpha)/2$ integrates to $\pi$)} \\
> I_{y_B} &= \int\left(x_B^2 + z_B^2\right)dm = \frac{m l^2}{3} + \frac{m l^2}{36} = \frac{13}{36}\,m l^2 \quad &\text{(sum of the two integrals)} \\
> I_{z_B} &= I_{y_B} \quad &\text{(axisymmetry: same steps with $\cos^2\alpha$)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G = ml^2\begin{bmatrix} \lambda & 0 & 0 \cr 0 & \mu & 0 \cr 0 & 0 & \mu \end{bmatrix}_{BB}, \qquad \lambda = \frac{1}{18}, \qquad \mu = \frac{13}{36}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the long cylinder has a much larger transverse moment than axial one. The equations below keep $\lambda$ and $\mu$ symbolic, as the statement asks.

> [!derivation] The same tensor in the axle basis (axisymmetry)
> **Law:** change of basis of the inertia tensor by a rotation about the symmetry axis
> **Source:** Notes.pdf, Eq. 10.41; Notes.pdf, Eq. 1.16; [Lecture 8, Slide 13]
>
> $$\begin{aligned}
> [\bar{\bar I}_G]_{22} &= [{}_2R_B]\,[\bar{\bar I}_G]_{BB}\,[{}_2R_B]^T \quad &\text{(Eq. 10.41)} \\
> &= ml^2\begin{bmatrix} \lambda & 0 & 0 \cr 0 & \mu\left(\cos^2\phi + \sin^2\phi\right) & \mu\left(\cos\phi\sin\phi - \sin\phi\cos\phi\right) \cr 0 & \mu\left(\sin\phi\cos\phi - \cos\phi\sin\phi\right) & \mu\left(\sin^2\phi + \cos^2\phi\right) \end{bmatrix} \quad &\text{(row by column twice)}
> \end{aligned}$$
>
> $$\boxed{[\bar{\bar I}_G]_{22} = ml^2\,\mathrm{diag}(\lambda, \mu, \mu), \text{ constant}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the equal transverse moments make the tensor independent of the roll, so the rotational dynamics can be written in the axle basis $\mathcal B_2$, which does not roll with the body.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum about $G$; kinetic energy decomposed at $G$
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]; [Lecture 9, Slide 9]
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = m\left(\dot x_G\,\mathbf i + \dot y_G\,\mathbf j + \dot z_G\,\mathbf k\right) \quad &\text{(Eq. 11.3)} \\
> [\mathbf H_{G,0}]_2 &= ml^2\begin{bmatrix} \lambda & 0 & 0 \cr 0 & \mu & 0 \cr 0 & 0 & \mu \end{bmatrix}\begin{bmatrix} \dot\phi - \dot\beta\sin\theta \cr \dot\theta \cr \dot\beta\cos\theta \end{bmatrix} = ml^2\begin{bmatrix} \lambda\left(\dot\phi - \dot\beta\sin\theta\right) \cr \mu\,\dot\theta \cr \mu\,\dot\beta\cos\theta \end{bmatrix} \quad &\text{(Eq. 11.12 in $\mathcal B_2$; row by column)} \\
> T_0 &= \frac12\,m\left(\dot x_G^2 + \dot y_G^2 + \dot z_G^2\right) + \frac12\,\boldsymbol\omega_{B0}\cdot\mathbf H_{G,0} \quad &\text{(Eq. 11.31)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G,0} = ml^2\left[\lambda\left(\dot\phi - \dot\beta\sin\theta\right)\mathbf i_2 + \mu\,\dot\theta\,\mathbf j_2 + \mu\,\dot\beta\cos\theta\,\mathbf k_2\right], \qquad T_0 = \frac m2\left(\dot x_G^2 + \dot y_G^2 + \dot z_G^2\right) + \frac{ml^2}{2}\left[\lambda\left(\dot\phi - \dot\beta\sin\theta\right)^2 + \mu\,\dot\theta^2 + \mu\,\dot\beta^2\cos^2\theta\right]}$$
>
> **Units:** kg m/s, kg m$^2$/s, J
> **Meaning:** translation of $G$ and rotation about $G$ separate in the energy (Koenig); the axial term carries the small moment $\lambda$.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb25-fbd.svg]]

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf k$ | applied, conservative |
| String $AC$ | $C$ | $T_C\,(\mathbf r_0^A - \mathbf r_0^C)/l = -T_C\,\mathbf r_0^C/l$ | constraint, $T_C$ unknown |
| String $BD$ | $D$ | $T_D\,(\mathbf r_0^B - \mathbf r_0^D)/l$ | constraint, $T_D$ unknown |

> [!derivation] Part (e): resultant force of the strings and the weight
> **Law:** a taut massless string pulls its end towards the fixed point, along the string; sum of forces
> **Source:** Notes.pdf, Sec. 7.4; Notes.pdf, Eq. 12.8; [Lecture 10, Slide 4]
>
> Each string is straight and has length $l$, so the unit vector from its end on the cylinder to its fixed point is the difference of positions divided by $l$.
>
> $$\begin{aligned}
> \mathbf F_C &= -\frac{T_C}{l}\left[\left(x_G - l\cos\theta\cos\beta\right)\mathbf i + \left(y_G - l\cos\theta\sin\beta\right)\mathbf j + \left(z_G + l\sin\theta\right)\mathbf k\right] \quad &\text{(position of $C$ from part b)} \\
> \mathbf F_D &= \frac{T_D}{l}\left[-\left(x_G + l\cos\theta\cos\beta\right)\mathbf i + \left(3l - y_G - l\cos\theta\sin\beta\right)\mathbf j + \left(l\sin\theta - z_G\right)\mathbf k\right] \quad &\text{($\mathbf r_0^B - \mathbf r_0^D$)} \\
> \mathbf F &= \mathbf F_C + \mathbf F_D - mg\,\mathbf k \quad &\text{(resultant)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} F_x = \left(T_C - T_D\right)\cos\theta\cos\beta - \left(T_C + T_D\right)\frac{x_G}{l} \\ F_y = \left(T_C - T_D\right)\cos\theta\sin\beta - \left(T_C + T_D\right)\frac{y_G}{l} + 3T_D \\ F_z = -mg + \left(T_D - T_C\right)\sin\theta - \left(T_C + T_D\right)\frac{z_G}{l} \end{gathered}}$$
>
> **Units:** N in every term
> **Meaning:** each tension enters through the position of $G$ (the part common to both ends) and through the axis direction (opposite for the two ends); $3T_D$ is the pull of the right string towards $B$.

> [!derivation] Part (e): moment of the forces about G
> **Law:** moment of a system of forces about a point; vector products by their determinants in $\mathcal B_2$
> **Source:** Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 12.16; [Lecture 10, Slide 12]
>
> The weight acts at $G$. The arms are the vectors from $G$ to $C$ and to $D$, along the axis $\mathbf i_2$; the components $\rho_2$, $\rho_3$ of the position of $G$ and those of $\mathbf j$ come from the inverse box.
>
> $$\begin{aligned}
> \mathbf M_G &= \left(-l\,\mathbf i_2\right)\times\left[-\frac{T_C}{l}\left(\mathbf r_0^G - l\,\mathbf i_2\right)\right] + l\,\mathbf i_2\times\frac{T_D}{l}\left(3l\,\mathbf j - \mathbf r_0^G - l\,\mathbf i_2\right) \quad &\text{(Eq. 12.14 with the forces of the table)} \\
> &= \left(T_C - T_D\right)\mathbf i_2\times\mathbf r_0^G + 3l\,T_D\,\mathbf i_2\times\mathbf j \quad &\text{($\mathbf i_2\times\mathbf i_2 = \mathbf 0$; collect)} \\
> \mathbf i_2\times\mathbf r_0^G &= \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr 1 & 0 & 0 \cr \mathbf r_0^G\cdot\mathbf i_2 & \rho_2 & \rho_3 \end{vmatrix} = -\rho_3\,\mathbf j_2 + \rho_2\,\mathbf k_2 \quad &\text{(expand along the first row)} \\
> \mathbf i_2\times\mathbf j &= \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr 1 & 0 & 0 \cr \cos\theta\sin\beta & \cos\beta & \sin\theta\sin\beta \end{vmatrix} = -\sin\theta\sin\beta\,\mathbf j_2 + \cos\beta\,\mathbf k_2 \quad &\text{(expand along the first row)} \\
> \mathbf M_G &= \left[\left(T_D - T_C\right)\rho_3 - 3l\,T_D\sin\theta\sin\beta\right]\mathbf j_2 + \left[\left(T_C - T_D\right)\rho_2 + 3l\,T_D\cos\beta\right]\mathbf k_2 \quad &\text{(substitute the two vector products)} \\
> \left(T_C - T_D\right)\rho_2 &= \left(T_C - T_D\right)\left(-x_G\sin\beta + y_G\cos\beta\right) = \left(T_D - T_C\right)\left(x_G\sin\beta - y_G\cos\beta\right) \quad &\text{(substitute $\rho_2$ from the inverse box)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_G = \left[\left(T_D - T_C\right)\rho_3 - 3l\,T_D\sin\theta\sin\beta\right]\mathbf j_2 + \left[\left(T_D - T_C\right)\left(x_G\sin\beta - y_G\cos\beta\right) + 3l\,T_D\cos\beta\right]\mathbf k_2, \qquad \rho_3 = x_G\sin\theta\cos\beta + y_G\sin\theta\sin\beta + z_G\cos\theta}$$
>
> **Units:** N m
> **Meaning:** the strings attach on the axis, so they exert no moment about it: the $\mathbf i_2$ component is zero.

> [!derivation] Part (f): moment equation about G in the axle basis
> **Law:** moment equation about the centre of mass; derivative through the frame $S_2$
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 3.8; Notes.pdf, Eq. 12.20; [Lecture 10, Slide 13]
>
> The pole is $G$, so the extra term of Eq. 12.13 vanishes; the derivative is taken through $S_2$, where the tensor is constant. Write $\omega_1$ for the axial component of the angular velocity.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 &= \left.\frac{d\mathbf H_{G,0}}{dt}\right|_2 + \boldsymbol\omega_{20}\times\mathbf H_{G,0} \quad &\text{(Eq. 3.8)} \\
> \frac{1}{ml^2}\left.\frac{d\mathbf H_{G,0}}{dt}\right|_2 &= \lambda\,\dot\omega_1\,\mathbf i_2 + \mu\,\ddot\theta\,\mathbf j_2 + \mu\left(\ddot\beta\cos\theta - \dot\beta\,\dot\theta\sin\theta\right)\mathbf k_2 \quad &\text{(product and chain rules)} \\
> \frac{1}{ml^2}\,\boldsymbol\omega_{20}\times\mathbf H_{G,0} &= \begin{vmatrix} \mathbf i_2 & \mathbf j_2 & \mathbf k_2 \cr -\dot\beta\sin\theta & \dot\theta & \dot\beta\cos\theta \cr \lambda\,\omega_1 & \mu\,\dot\theta & \mu\,\dot\beta\cos\theta \end{vmatrix} \quad &\text{(vector product)} \\
> &= 0\,\mathbf i_2 + \left(\mu\,\dot\beta^2\sin\theta\cos\theta + \lambda\,\omega_1\dot\beta\cos\theta\right)\mathbf j_2 - \left(\mu\,\dot\beta\,\dot\theta\sin\theta + \lambda\,\omega_1\dot\theta\right)\mathbf k_2 \quad &\text{(expand along the first row)} \\
> \lambda\,\omega_1\dot\beta\cos\theta &= \lambda\,\dot\beta\,\dot\phi\cos\theta - \lambda\,\dot\beta^2\sin\theta\cos\theta \quad &\text{(substitute $\omega_1 = \dot\phi - \dot\beta\sin\theta$)} \\
> \lambda\,\omega_1\dot\theta &= \lambda\,\dot\theta\,\dot\phi - \lambda\,\dot\beta\,\dot\theta\sin\theta \quad &\text{(same substitution)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf i_2\!: \ \ \ddot\phi - \ddot\beta\sin\theta - \dot\beta\,\dot\theta\cos\theta = 0 \\ \mathbf j_2\!: \ \ ml^2\left[\mu\,\ddot\theta - (\lambda - \mu)\,\dot\beta^2\sin\theta\cos\theta + \lambda\,\dot\beta\,\dot\phi\cos\theta\right] = \left(T_D - T_C\right)\rho_3 - 3l\,T_D\sin\theta\sin\beta \\ \mathbf k_2\!: \ \ ml^2\left[\mu\,\ddot\beta\cos\theta - (2\mu - \lambda)\,\dot\beta\,\dot\theta\sin\theta - \lambda\,\dot\theta\,\dot\phi\right] = \left(T_D - T_C\right)\left(x_G\sin\beta - y_G\cos\beta\right) + 3l\,T_D\cos\beta \end{gathered}}$$
>
> **Units:** N m in the last two equations; $[\mathrm{T^{-2}}]$ in the first
> **Meaning:** the axial equation integrates at once: the axial spin $\dot\phi - \dot\beta\sin\theta$ is constant, because no force has a moment about the axis. The other two couple the attitude to the position of $G$ and the tensions.

> [!derivation] Part (f): force equation and the complete system
> **Law:** Newton's second law for the centre of mass; constraint equations
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Sec. 7.4; [Lecture 10, Slide 4]
>
> $$\begin{aligned}
> m\,\ddot x_G &= \left(T_C - T_D\right)\cos\theta\cos\beta - \left(T_C + T_D\right)\frac{x_G}{l} \quad &\text{(Eq. 12.8, $\mathbf i$ component)} \\
> m\,\ddot y_G &= \left(T_C - T_D\right)\cos\theta\sin\beta - \left(T_C + T_D\right)\frac{y_G}{l} + 3T_D \quad &\text{($\mathbf j$ component)} \\
> m\,\ddot z_G &= -mg + \left(T_D - T_C\right)\sin\theta - \left(T_C + T_D\right)\frac{z_G}{l} \quad &\text{($\mathbf k$ component)}
> \end{aligned}$$
>
> $$\boxed{\text{3 force equations} + \text{3 moment equations} + \text{2 constraint equations (part d)} = 8 \text{ equations for } x_G, y_G, z_G, \beta, \theta, \phi, T_C, T_D}$$
>
> **Units:** N in the force equations
> **Meaning:** a differential-algebraic system: the tensions appear only algebraically and are fixed by the constraints (differentiating each constraint twice gives two equations linear in the tensions). Integrated from initial positions and velocities compatible with the strings, it gives the motion.

#### Part (g): mechanical energy

> [!derivation] Part (g): the strings do no work and the energy is conserved
> **Law:** power of the forces on a rigid body; time derivative of a constraint; potential of the weight
> **Source:** Notes.pdf, Eq. 12.27; Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\mathbf r_0^C\cdot\mathbf r_0^C\right) &= 2\,\mathbf r_0^C\cdot\mathbf v_0^C = \frac{d}{dt}\,l^2 = 0 \quad &\text{(product rule on the first constraint)} \\
> \mathbf F_C\cdot\mathbf v_0^C &= -\frac{T_C}{l}\,\mathbf r_0^C\cdot\mathbf v_0^C = 0 \quad &\text{(power of the string at $C$)} \\
> \mathbf F_D\cdot\mathbf v_0^D &= -\frac{T_D}{l}\left(\mathbf r_0^D - \mathbf r_0^B\right)\cdot\mathbf v_0^D = -\frac{T_D}{2l}\,\frac{d}{dt}\left|\mathbf r_0^D - \mathbf r_0^B\right|^2 = 0 \quad &\text{(same with the second constraint; $B$ fixed)} \\
> V_0 &= mg\,z_G \quad &\text{(Eq. 12.34)} \\
> T_0 + V_0 &= \text{const.} \quad &\text{(Eq. 12.33: only the weight does work)}
> \end{aligned}$$
>
> $$\boxed{\frac m2\left(\dot x_G^2 + \dot y_G^2 + \dot z_G^2\right) + \frac{ml^2}{2}\left[\lambda\left(\dot\phi - \dot\beta\sin\theta\right)^2 + \mu\,\dot\theta^2 + \mu\,\dot\beta^2\cos^2\theta\right] + mg\,z_G = \text{const.}}$$
>
> **Units:** J in every term
> **Meaning:** yes, the energy is conserved: each string pulls along itself while its end moves on a sphere centred at the fixed point, normal to the string. It is not an independent equation: dotting the force equation with the velocity of $G$ and the moment equation with the angular velocity, adding (Eq. 12.36) and using the time derivatives of the two constraints gives exactly the derivative of this energy. It is a first integral of the system of part (f) and may replace one of its equations, not add to them.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Degrees of freedom; unknowns; equations | 4; 8 ($x_G$, $y_G$, $z_G$, $\beta$, $\theta$, $\phi$, $T_C$, $T_D$); 8 (6 Newton-Euler + 2 constraints), solved together |
| (b) Positions | $\mathbf r_0^C = \mathbf r_0^G - l\,\mathbf i_2$, $\mathbf r_0^D = \mathbf r_0^G + l\,\mathbf i_2$, $\mathbf i_2 = \cos\theta\cos\beta\,\mathbf i + \cos\theta\sin\beta\,\mathbf j - \sin\theta\,\mathbf k$ |
| (c) Angular velocity | $(\dot\phi - \dot\beta\sin\theta)\mathbf i_2 + \dot\theta\,\mathbf j_2 + \dot\beta\cos\theta\,\mathbf k_2$ |
| (c) Angular acceleration | $(\ddot\phi - \ddot\beta\sin\theta - \dot\beta\dot\theta\cos\theta)\mathbf i_2 + (\ddot\theta + \dot\beta\dot\phi\cos\theta)\mathbf j_2 + (\ddot\beta\cos\theta - \dot\beta\dot\theta\sin\theta - \dot\theta\dot\phi)\mathbf k_2$ |
| (d) Constraints | $(x_G/l - \cos\theta\cos\beta)^2 + (y_G/l - \cos\theta\sin\beta)^2 + (z_G/l + \sin\theta)^2 = 1$; $(x_G/l + \cos\theta\cos\beta)^2 + (3 - \cos\theta\sin\beta - y_G/l)^2 + (\sin\theta - z_G/l)^2 = 1$ |
| (e) Forces and moment at $G$ | resultant $(F_x, F_y, F_z)$ and $\mathbf M_G$ as boxed (no axial moment) |
| (f) Equations of motion | three force equations, three moment equations in $\mathcal B_2$ (axial one: $\dot\phi - \dot\beta\sin\theta$ constant), two constraints |
| (g) Energy | conserved; $\tfrac m2 v_G^2 + \tfrac{ml^2}{2}[\lambda(\dot\phi - \dot\beta\sin\theta)^2 + \mu\dot\theta^2 + \mu\dot\beta^2\cos^2\theta] + mgz_G$ constant; not independent |

**Check against the official key:** `Problems.pdf` (p. 80, see [[Problem Set - Rigid Body Official Key]]) prints the same counts (4 degrees of freedom, 8 unknowns, 8 equations), the same two constraint equations, the same three force equations, the same three moment equations in the axle basis (with the first integral of the axial one) and the same energy integral: match, term by term. The key also projects the moment equation on the body basis; that form follows from the one above by the roll rotation, since $\mathbf j_B$ is the cosine of $\phi$ times $\mathbf j_2$ plus its sine times $\mathbf k_2$, and gives nothing new.

**Limiting cases and consistency:**

* **Symmetric equilibrium.** At rest with the cylinder horizontal and parallel to $AB$ ($\beta$ equal to a right angle, $\theta$ and $\phi$ zero), $G$ sits at $3l/2$ along $\mathbf j$ and at the depth $\sqrt3\,l/2$ below the ceiling. Each string then leans inwards by $\pi/6$ from the vertical (horizontal leg $l/2$ opposite to that angle, hypotenuse $l$, vertical leg $\sqrt3\,l/2$), so the constraints hold. The force equations give equal tensions, each $mg/\sqrt3$ (the two vertical components, each the tension times the cosine of $\pi/6$, carry the weight; the horizontal ones cancel), and both moment equations reduce to zero because the sine of $\theta$ and the cosine of $\beta$ vanish. Checked by substitution.
* **No axial moment.** The strings attach on the axis, so the axial component of the angular momentum is conserved; this matches the first boxed moment equation.
* **Values of the constants.** For the homogeneous cylinder of the statement $\lambda$ is $1/18$ and $\mu$ is $13/36$.
* **Dimensions.** Force equations in N, moment equations in N m, constraints dimensionless, energy in J.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Cylinder hanging from two strings (RB-25)", "intro": "Unit values: l = 1 m, m = 1 kg, g = 9.81 m/s²; sample rates β̇ = θ̇ = φ̇ = 1 rad/s for the angular velocity. The yaw ψ, pitch θ and roll φ of the simulator are the 3-2-1 angles β, θ, φ of the statement. G is at the origin; the bar is the axis of the cylinder, of length 2l, from C to D, and Q is the point D. The default is the symmetric rest position of the solution (β = 90°, θ = 0, with any roll, here φ = 30°): G at (0, 3l/2, −√3 l/2) from A, both strings leaning inwards by 30°. The figure of the statement draws a general position; moving β and θ shows it, with G kept where it is, so the two constraint readouts then leave 1 and show how far the strings would have to stretch. The arrows AC and BD are the strings, from the cylinder up to the ceiling points A and B; the view looks along i, the line of sight of the figure.", "params": {"sequence": "321", "shape": "rod", "L": 2, "psidot": 1, "thetadot": 1, "phidot": 1, "px": 1, "py": 0, "pz": 0, "extent": 2.0, "l": 1, "m": 1, "g": 9.81, "xG": 0, "yG": 1.5, "zG": -0.8660254}, "defaults": {"psi": 90, "theta": 0, "phi": 30}, "view": "side", "sliders": {"psi": {"label": "Yaw β (as ψ)"}, "theta": {"label": "Pitch θ"}, "phi": {"label": "Roll φ"}}, "readouts": [{"label": "ω · i_2 = φ̇ − β̇ sin θ", "expr": "phidot - psidot*sin(theta)", "unit": "rad/s", "digits": 4}, {"label": "ω · j_2 = θ̇", "expr": "thetadot", "unit": "rad/s", "digits": 4}, {"label": "ω · k_2 = β̇ cos θ", "expr": "psidot*cos(theta)", "unit": "rad/s", "digits": 4}, {"label": "λ = R² / (2 l²), with R = l/3", "expr": "(l/3)^2/(2*l^2)", "unit": "", "digits": 5}, {"label": "μ = 1/3 + R² / (4 l²)", "expr": "1/3 + (l/3)^2/(4*l^2)", "unit": "", "digits": 5}, {"label": "Energy of the rotation (m l²/2)[λ(φ̇ − β̇ sin θ)² + μ θ̇² + μ β̇² cos²θ]", "expr": "m*l^2/2*((l/3)^2/(2*l^2)*(phidot - psidot*sin(theta))^2 + (1/3 + (l/3)^2/(4*l^2))*(thetadot^2 + psidot^2*cos(theta)^2))", "unit": "J", "digits": 4}, {"label": "String AC: (x_G/l − cos θ cos β)² + (y_G/l − cos θ sin β)² + (z_G/l + sin θ)² (1 when taut)", "expr": "(xG/l - cos(theta)*cos(psi))^2 + (yG/l - cos(theta)*sin(psi))^2 + (zG/l + sin(theta))^2", "unit": "", "digits": 4}, {"label": "String BD: (x_G/l + cos θ cos β)² + (3 − cos θ sin β − y_G/l)² + (sin θ − z_G/l)² (1 when taut)", "expr": "(xG/l + cos(theta)*cos(psi))^2 + (3 - cos(theta)*sin(psi) - yG/l)^2 + (sin(theta) - zG/l)^2", "unit": "", "digits": 4}, {"label": "Tensions at rest in the symmetric position, T_C = T_D = m g / √3", "expr": "m*g/sqrt(3)", "unit": "N", "digits": 4}, {"label": "F_z = −mg + (T_D − T_C) sin θ − (T_C + T_D) z_G / l, with those tensions (zero at rest)", "expr": "-m*g - 2*m*g/sqrt(3)*zG/l", "unit": "N", "digits": 4}, {"label": "Drop of D below C, 2 l sin θ", "expr": "2*l*sin(theta)", "unit": "m", "digits": 4}], "vectors": [{"label": "AC", "at": ["-l*cos(theta)*cos(psi)", "-l*cos(theta)*sin(psi)", "l*sin(theta)"], "comp": ["-xG + l*cos(theta)*cos(psi)", "-yG + l*cos(theta)*sin(psi)", "-zG - l*sin(theta)"], "scale": 1, "cls": "m3-w"}, {"label": "BD", "at": ["l*cos(theta)*cos(psi)", "l*cos(theta)*sin(psi)", "-l*sin(theta)"], "comp": ["-xG - l*cos(theta)*cos(psi)", "3*l - yG - l*cos(theta)*sin(psi)", "-zG + l*sin(theta)"], "scale": 1, "cls": "m3-w"}, {"label": "mg", "at": ["0", "0", "0"], "comp": ["0", "0", "-m*g"], "scale": 0.05, "cls": "m3-w"}]}

---

