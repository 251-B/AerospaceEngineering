---
type: problem
subject: Engineering Mechanics
unit: 7
id: rb-06
title: "Problem RB-06: Blade Runner (Spinner)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-06: Blade Runner (Spinner)"
heading_solution: "Problem RB-06: Blade Runner (Spinner)"
tags: [engineering-mechanics, problem, topic-7]
---
# Problem RB-06: Blade Runner (Spinner)

## Statement

Los Angeles 2019. Deckard is a special policeman (a blade runner) specialized in “retiring” Nexus 6 replicants. He goes around in a spinner, his flying car. We want to analyze the flying motion of the spinner with respect to an inertial reference frame $S_0 : \{O; B_0\}$ with $B_0 : \{\mathbf{i}, \mathbf{j}, \mathbf{k}\}$ as shown in the figure. We are going to consider the spinner as a rigid body. A body-fixed reference frame $S_B : \{G; B_B\}$ with $B_B : \{\mathbf{i}_B, \mathbf{j}_B, \mathbf{k}_B\}$ is also defined. In the instant considered,

* the center of mass $G$ and the axes $Gx_B$ and $Gy_B$ are contained in the plane $Oxy$,
* the distance between $G$ and $O$ is $3L/2$, where $L$ is the length of the spinner as indicated in the figure,
* the angle between the axis $Ox$ and $Gx_B$ is $45^\circ$
* the velocity of $G$ is $\boldsymbol{v}_0^G = 3\sqrt{2}\Omega L(-\boldsymbol{i} + \boldsymbol{j})/4$,
* the velocity of point $A$ of the body is $\boldsymbol{v}_0^A = \Omega L(\boldsymbol{i}_B - 8\boldsymbol{j}_B + \sqrt{2}\boldsymbol{k}_B)/4$, where the position vector of $A$ is given by $\boldsymbol{r}_B^A = (2\boldsymbol{i}_B + \boldsymbol{j}_B)L/4$,
* we also know that $\boldsymbol{v}_0^G \cdot \boldsymbol{\omega}_{B0} = 0$, where $\boldsymbol{\omega}_{B0}$ is the angular velocity of the spinner.

The mass of the spinner is $M$. The inertia tensor about $G$ is

$$ \overline{\overline{I}}_G = ML^2 \begin{bmatrix} B & 0 & E \\ 0 & C & F \\ E & F & D \end{bmatrix}_b , $$

where $B$, $C$, $D$, $E$ and $F$ are known constants. Compute

* **(a)** The instantaneous axis of rotation with respect to $S_0$.
* **(b)** The kinetic energy of the spinner with respect to $S_0$.
* **(c)** The angular momentum of the spinner about $G$ with respect to $S_0$.
* **(d)** The angular momentum of the spinner about $A$ with respect to $S_0$.

![[attachments/EM/T7-RB06-figure.png]]
*Figure: Spinner with the inertial frame $S_0$ (axes $x$, $y$, $z$, origin $O$) and the body frame $S_B$ (axes $x_B$, $y_B$, $z_B$, origin $G$) in an oblique view, and its top and side views with the points $G$ and $A$ and the dimensions $L$ and $L/2$. Source: Problems.pdf, p. 40.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** the spinner, one rigid body $b$ of mass $M$, observed at a single instant from an inertial frame.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$ with the right-handed basis $\{\mathbf i, \mathbf j, \mathbf k\}$; read from the figure, $\mathbf k$ points up, $\mathbf j$ to the right and $\mathbf i$ towards the viewer.
* **Body frame:** $S_B\{G; \mathcal B_B\}$ with origin at the centre of mass $G$ and basis $\{\mathbf i_B, \mathbf j_B, \mathbf k_B\}$. Read from the figure: $\mathbf k_B$ points vertically down (the side view draws it from $G$ downwards), $\mathbf i_B$ lies in the plane $Oxy$ at 45 degrees from $Ox$ and points to the front of the car, and $\mathbf j_B$ completes the right-handed triad.
* **Degrees of freedom:** a free rigid body has six (three for the position of $G$, three for the attitude). The problem is a snapshot: the velocity field at this instant is fixed by six scalars, the velocity of $G$ and the angular velocity $\boldsymbol\omega_{B0}$ (Notes.pdf, Sec. 9.1.3).
* **Basis of work:** every vector is written in $\mathcal B_B$, because the inertia tensor and the data of $A$ are given there.

| Datum | Value | SI unit |
| :--- | :--- | :--- |
| Mass of the spinner | $M$ | kg |
| Length of the spinner | $L$ | m |
| Angular rate scale | $\Omega$ | rad/s |
| Distance $OG$ | $3L/2$, with $G$ in the plane $Oxy$ | m |
| Angle from $Ox$ to $Gx_B$ | $45^\circ$, with $Gx_B$ and $Gy_B$ in the plane $Oxy$ | rad |
| Velocity of $G$ | $\mathbf v_0^G = \tfrac{3\sqrt2}{4}\,\Omega L\,(-\mathbf i + \mathbf j)$ | m/s |
| Position of $A$ from $G$ | $\mathbf r_G^A = \tfrac{L}{4}\,(2\,\mathbf i_B + \mathbf j_B)$ | m |
| Velocity of $A$ | $\mathbf v_0^A = \tfrac{\Omega L}{4}\,(\mathbf i_B - 8\,\mathbf j_B + \sqrt2\,\mathbf k_B)$ | m/s |
| Extra condition | $\mathbf v_0^G\cdot\boldsymbol\omega_{B0} = 0$ | m rad/s$^2$ |
| Inertia tensor about $G$ in $\mathcal B_B$ | $ML^2\,[B, 0, E;\ 0, C, F;\ E, F, D]$, constants $B$, $C$, $D$, $E$, $F$ | kg m$^2$ |

* **Unknowns:** the three components of $\boldsymbol\omega_{B0}$, a point $I$ of the instantaneous axis of rotation, the kinetic energy $T_0$, and the angular momenta $\mathbf H_{G,0}$ and $\mathbf H_{A,0}$.
* **Count of equations:** the velocity field between $G$ and $A$ gives three scalar equations, but its component along the segment $GA$ contains no angular velocity (it is a consistency check of the data). The other two fix two components of $\boldsymbol\omega_{B0}$; the condition on the scalar product fixes the third.
* **Datum not used:** the distance $OG$ is not needed, because every quantity asked for is referred to $G$ or $A$, and the axis of rotation is located from $G$.

### Change of Basis, Position Vectors and Constraint Kinematics

The basis $\mathcal B_B$ is reached from $\mathcal B_0$ by two simple rotations: a turn of 45 degrees about $\mathbf k$ (it brings an intermediate axis $\mathbf i_1$ onto the direction of $Gx_B$) and a half turn about $\mathbf i_1$ (it sends the vertical axis downwards, as the figure draws $\mathbf k_B$).

#### Two simple rotations

![[attachments/EM-SOL/rb06-rotation-psi.svg]]

> [!derivation] First rotation: 45 degrees about k
> **Law:** simple rotation about the third axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 1.15; [Lecture 7, Slide 12]
>
> View from above, with $\mathbf k$ out of the paper (⊙), $\mathbf i$ to the right and $\mathbf j$ up, since $\mathbf i\times\mathbf j = \mathbf k$. The turn from $Ox$ to $Gx_B$ is counterclockwise in this view, so its angle is positive.
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos 45^\circ\,\mathbf i + \sin 45^\circ\,\mathbf j \quad &\text{(right triangle with hypotenuse 1: adjacent leg along $\mathbf i$, opposite leg along $\mathbf j$)} \\
> \mathbf j_1 &= -\sin 45^\circ\,\mathbf i + \cos 45^\circ\,\mathbf j \quad &\text{($\mathbf j$ turned counterclockwise about $\mathbf k$, out of the paper, leans to the left: negative $\mathbf i$ leg)} \\
> \mathbf k_1 &= \mathbf k \quad &\text{(the rotation axis does not move)} \\
> [{}_0R_1] &= \frac{1}{\sqrt2}\begin{bmatrix} 1 & -1 & 0 \cr 1 & 1 & 0 \cr 0 & 0 & \sqrt2 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ in $\mathcal B_0$; $\cos 45^\circ$ and $\sin 45^\circ$ are $1/\sqrt2$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\tfrac{1}{\sqrt2}\cdot\tfrac{1}{\sqrt2} - \left(-\tfrac{1}{\sqrt2}\right)\tfrac{1}{\sqrt2}\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \frac12\begin{bmatrix} 1 + 1 & 1 - 1 & 0 \cr 1 - 1 & 1 + 1 & 0 \cr 0 & 0 & 2 \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_1 = \frac{\mathbf i + \mathbf j}{\sqrt2}, \qquad \mathbf j_1 = \frac{-\mathbf i + \mathbf j}{\sqrt2}, \qquad \mathbf k_1 = \mathbf k}$$
>
> **Units:** dimensionless
> **Meaning:** the intermediate axis $\mathbf i_1$ points along the length of the spinner, as $Gx_B$ does in the figure; the vertical has not moved yet.

![[attachments/EM-SOL/rb06-rotation-flip.svg]]

> [!derivation] Second rotation: half turn about i1
> **Law:** simple rotation about the first axis by the angle pi; chaining of two changes of basis
> **Source:** Notes.pdf, Eq. 1.18; Notes.pdf, Eq. 1.16; Notes.pdf, Eq. 1.15; [Lecture 7, Slide 12]
>
> View with $\mathbf i_1$ out of the paper (⊙), $\mathbf j_1$ to the right and $\mathbf k_1$ up, since $\mathbf j_1\times\mathbf k_1 = \mathbf i_1$. A half turn sends both axes of the plane of the view to their opposites.
>
> $$\begin{aligned}
> \mathbf i_B &= \mathbf i_1 \quad &\text{(the rotation axis does not move)} \\
> \mathbf j_B &= \cos\pi\,\mathbf j_1 + \sin\pi\,\mathbf k_1 = -\mathbf j_1 \quad &\text{(simple rotation about $\mathbf i_1$ with angle $\pi$: cosine $-1$, sine $0$)} \\
> \mathbf k_B &= -\sin\pi\,\mathbf j_1 + \cos\pi\,\mathbf k_1 = -\mathbf k \quad &\text{(same rotation; the vertical axis now points down)} \\
> [{}_1R_B] &= \begin{bmatrix} 1 & 0 & 0 \cr 0 & -1 & 0 \cr 0 & 0 & -1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k_B$ in $\mathcal B_1$)} \\
> [{}_0R_B] &= [{}_0R_1]\,[{}_1R_B] = \frac{1}{\sqrt2}\begin{bmatrix} 1 & 1 & 0 \cr 1 & -1 & 0 \cr 0 & 0 & -\sqrt2 \end{bmatrix} \quad &\text{(chaining: the second and third columns of the first matrix change sign)} \\
> \det[{}_0R_B] &= (-1)\cdot\frac12\,\left(1\cdot(-1) - 1\cdot 1\right) = 1 \quad &\text{(expand along the third row: the entry $-1$ times the minor $-1$)} \\
> [{}_0R_B][{}_0R_B]^T &= \frac12\begin{bmatrix} 1 + 1 & 1 - 1 & 0 \cr 1 - 1 & 1 + 1 & 0 \cr 0 & 0 & 2 \end{bmatrix} = [U] \quad &\text{(row by row products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \frac{\mathbf i + \mathbf j}{\sqrt2}, \qquad \mathbf j_B = \frac{\mathbf i - \mathbf j}{\sqrt2}, \qquad \mathbf k_B = -\mathbf k}$$
>
> **Units:** dimensionless
> **Meaning:** the body basis has $\mathbf i_B$ along the car, $\mathbf j_B$ horizontal across it, and $\mathbf k_B$ pointing to the ground. The determinant 1 confirms that the triad read from the figure is right-handed.

#### Velocity of G in the body basis

> [!derivation] Velocity of G in the body basis
> **Law:** components of a vector in another basis, with the inverse matrix equal to the transpose
> **Source:** Notes.pdf, Eq. 1.12; Notes.pdf, Eq. 1.14
>
> $$\begin{aligned}
> [\mathbf v_0^G]_B &= [{}_0R_B]^T\,[\mathbf v_0^G]_0 \quad &\text{(the transpose takes components from $\mathcal B_0$ to $\mathcal B_B$)} \\
> &= \frac{1}{\sqrt2}\begin{bmatrix} 1 & 1 & 0 \cr 1 & -1 & 0 \cr 0 & 0 & -\sqrt2 \end{bmatrix}\frac{3\sqrt2\,\Omega L}{4}\begin{bmatrix} -1 \cr 1 \cr 0 \end{bmatrix} \quad &\text{(the matrix is symmetric, so it equals its transpose; data of the statement)} \\
> &= \frac{3\,\Omega L}{4}\begin{bmatrix} -1 + 1 \cr -1 - 1 \cr 0 \end{bmatrix} \quad &\text{(row by column products; the two square roots cancel)} \\
> &= \frac{3\,\Omega L}{4}\begin{bmatrix} 0 \cr -2 \cr 0 \end{bmatrix} \quad &\text{(add)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G = -\frac{3}{2}\,\Omega L\,\mathbf j_B}$$
>
> **Units:** $[\mathrm{T^{-1}}][\mathrm L] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** at this instant the centre of mass moves sideways, perpendicular to the length of the car, with speed 1.5 times the product of the rate and the length.

#### Angular velocity from the velocity field

> [!derivation] Two components of the angular velocity from the velocity field
> **Law:** velocity field of a rigid body between two body points; vector product by its determinant
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.7; Notes.pdf, Eq. 1.31; [Lecture 7, Slide 6]
>
> Write the unknown angular velocity as $\boldsymbol\omega_{B0} = p\,\mathbf i_B + q\,\mathbf j_B + r\,\mathbf k_B$.
>
> $$\begin{aligned}
> \mathbf v_0^A - \mathbf v_0^G &= \boldsymbol\omega_{B0}\times\mathbf r_G^A \quad &\text{(velocity field from $G$ to $A$, Eq. 9.3)} \\
> \mathbf v_0^A - \mathbf v_0^G &= \frac{\Omega L}{4}\left(\mathbf i_B - 8\,\mathbf j_B + \sqrt2\,\mathbf k_B\right) + \frac{6\,\Omega L}{4}\,\mathbf j_B \quad &\text{(data; minus the velocity of $G$ of the previous box)} \\
> &= \frac{\Omega L}{4}\left(\mathbf i_B - 2\,\mathbf j_B + \sqrt2\,\mathbf k_B\right) \quad &\text{(collect the $\mathbf j_B$ terms)} \\
> \boldsymbol\omega_{B0}\times\mathbf r_G^A &= \frac{L}{4}\begin{vmatrix} \mathbf i_B & \mathbf j_B & \mathbf k_B \cr p & q & r \cr 2 & 1 & 0 \end{vmatrix} \quad &\text{(determinant form, with the factor $L/4$ taken out)} \\
> &= \frac{L}{4}\left[\mathbf i_B\,(q\cdot 0 - r\cdot 1) - \mathbf j_B\,(p\cdot 0 - r\cdot 2) + \mathbf k_B\,(p\cdot 1 - q\cdot 2)\right] \quad &\text{(expand along the first row)} \\
> &= \frac{L}{4}\left[-r\,\mathbf i_B + 2r\,\mathbf j_B + (p - 2q)\,\mathbf k_B\right] \quad &\text{(carry out the products)} \\
> -r &= \Omega \quad &\text{(equate the $\mathbf i_B$ components, after cancelling $L/4$)} \\
> 2r &= -2\,\Omega \quad &\text{(equate the $\mathbf j_B$ components: the same condition, a check of the data)} \\
> p - 2q &= \sqrt2\,\Omega \quad &\text{(equate the $\mathbf k_B$ components)}
> \end{aligned}$$
>
> $$\boxed{r = -\Omega, \qquad p - 2q = \sqrt2\,\Omega}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}] = [\mathrm{T^{-1}}][\mathrm L]$, so $p$, $q$, $r$ are in $[\mathrm{T^{-1}}]$
> **Meaning:** the $\mathbf j_B$ equation repeats the $\mathbf i_B$ one because the two velocities have equal projections on the segment $GA$ (Eq. 9.7): the data are those of a rigid body. A rotation about $GA$ itself moves neither point, so one more condition is needed.

> [!derivation] Third component from the condition on the velocity of G
> **Law:** scalar product in an orthonormal basis; the condition given in the statement
> **Source:** Notes.pdf, Eq. 9.5; Notes.pdf, Eq. 1.40; Problems.pdf, p. 40
>
> $$\begin{aligned}
> \mathbf v_0^G\cdot\boldsymbol\omega_{B0} &= 0 \quad &\text{(statement)} \\
> \left(-\tfrac32\,\Omega L\right) q &= 0 \quad &\text{(only the $\mathbf j_B$ component of the velocity of $G$ is non-zero)} \\
> q &= 0 \quad &\text{(the factor in brackets is not zero)} \\
> p &= \sqrt2\,\Omega + 2q = \sqrt2\,\Omega \quad &\text{(previous box)} \\
> \omega_{B0}^2 &= \left(\sqrt2\,\Omega\right)^2 + 0^2 + (-\Omega)^2 = 3\,\Omega^2 \quad &\text{(squared modulus: sum of the squared components)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{B0} = \Omega\left(\sqrt2\,\mathbf i_B - \mathbf k_B\right), \qquad \omega_{B0} = \sqrt3\,\Omega}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** the condition says that the slip velocity (the component of the velocity of any body point along the angular velocity, Eq. 9.5) is zero: the spinner is in pure rotation at this instant. It turns about an axis in the vertical plane that contains its length.

#### Instantaneous axis of rotation

![[attachments/EM-SOL/rb06-iar.svg]]

> [!derivation] A point of the instantaneous axis of rotation
> **Law:** the point $I$ of the axis closest to $G$; double vector product
> **Source:** Notes.pdf, Eq. 9.8; Notes.pdf, Eq. 9.10; Notes.pdf, Eq. 1.37; [Lecture 7, Slide 9]
>
> $$\begin{aligned}
> \mathbf{GI} &= \frac{\boldsymbol\omega_{B0}\times\mathbf v_0^G}{\omega_{B0}^2} \quad &\text{(Eq. 9.10 from $G$: foot of the perpendicular from $G$ to the axis)} \\
> \boldsymbol\omega_{B0}\times\mathbf v_0^G &= \Omega\cdot\Omega L\begin{vmatrix} \mathbf i_B & \mathbf j_B & \mathbf k_B \cr \sqrt2 & 0 & -1 \cr 0 & -\tfrac32 & 0 \end{vmatrix} \quad &\text{(determinant form, factors taken out)} \\
> &= \Omega^2 L\left[\mathbf i_B\left(0\cdot 0 - (-1)\left(-\tfrac32\right)\right) - \mathbf j_B\,(\sqrt2\cdot 0 - (-1)\cdot 0) + \mathbf k_B\left(\sqrt2\left(-\tfrac32\right) - 0\cdot 0\right)\right] \quad &\text{(expand along the first row)} \\
> &= \Omega^2 L\left(-\tfrac32\,\mathbf i_B - \tfrac{3\sqrt2}{2}\,\mathbf k_B\right) \quad &\text{(carry out the products)} \\
> \mathbf{GI} &= \frac{\Omega^2 L}{3\,\Omega^2}\left(-\tfrac32\,\mathbf i_B - \tfrac{3\sqrt2}{2}\,\mathbf k_B\right) \quad &\text{(divide by the squared modulus $3\Omega^2$)} \\
> &= -\frac{L}{2}\left(\mathbf i_B + \sqrt2\,\mathbf k_B\right) \quad &\text{(simplify)}
> \end{aligned}$$
>
> $$\boxed{\mathbf{GI} = -\frac{L}{2}\left(\mathbf i_B + \sqrt2\,\mathbf k_B\right), \qquad \text{axis: } \mathbf r_G^P = \mathbf{GI} + \lambda\left(\sqrt2\,\mathbf i_B - \mathbf k_B\right)}$$
>
> **Units:** $[\mathrm{T^{-1}}][\mathrm{L\,T^{-1}}]/[\mathrm{T^{-2}}] = [\mathrm L]$; the parameter $\lambda$ is a length
> **Meaning:** $\mathbf{GI}$ is perpendicular to the angular velocity (its scalar product with it is $-\sqrt2 + \sqrt2 = 0$). Since $\mathbf k_B$ points down, $-\mathbf k_B$ points up: the axis passes behind and above $G$, at a distance of $\sqrt3\,L/2$ from it, in the vertical plane of the car.

### Center of Mass and Inertia Tensor

The centre of mass $G$ is the origin of $S_B$, and the inertia tensor about it is a datum of the statement: the mass distribution of the spinner is not given, so no integral can be written. The box below only reads the given matrix with the definitions of the course, which identifies each constant.

> [!derivation] Reading the given inertia tensor
> **Law:** matrix of the tensor of inertia: moments of inertia on the diagonal, products of inertia with a minus sign off the diagonal
> **Source:** Notes.pdf, Eq. 10.38; Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.15; [Lecture 8, Slide 12]
>
> $$\begin{aligned}
> [\bar{\bar I}_G]_{BB} &= \begin{bmatrix} I_{x_B} & -P_{x_Bz_B,y_Bz_B} & -P_{x_By_B,y_Bz_B} \cr -P_{x_Bz_B,y_Bz_B} & I_{y_B} & -P_{x_By_B,x_Bz_B} \cr -P_{x_By_B,y_Bz_B} & -P_{x_By_B,x_Bz_B} & I_{z_B} \end{bmatrix} \quad &\text{(Eq. 10.38 in the body basis)} \\
> I_{x_B} &= B\,ML^2, \quad I_{y_B} = C\,ML^2, \quad I_{z_B} = D\,ML^2 \quad &\text{(compare the diagonals)} \\
> P_{x_Bz_B,y_Bz_B} &= 0, \quad P_{x_By_B,y_Bz_B} = -E\,ML^2, \quad P_{x_By_B,x_Bz_B} = -F\,ML^2 \quad &\text{(compare the off-diagonal entries)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G = ML^2\begin{bmatrix} B & 0 & E \cr 0 & C & F \cr E & F & D \end{bmatrix}_{BB}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$ (kg m$^2$); $B$ to $F$ are pure numbers
> **Meaning:** the zero product means that the integral of the product of the coordinates along $\mathbf i_B$ and $\mathbf j_B$ over the car vanishes; the axes of $S_B$ are not principal axes, because $E$ and $F$ couple the vertical axis with the other two.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Linear momentum
> **Law:** linear momentum of a rigid body equals the mass times the velocity of the centre of mass
> **Source:** Notes.pdf, Eq. 11.3; [Lecture 9, Slide 3]
>
> $$\begin{aligned}
> \mathbf p_0 &= \int_{\mathcal D}\mathbf v_0^P\,dm = M\,\mathbf v_0^G \quad &\text{(definition, Eq. 11.1, reduced by Eq. 11.3)} \\
> &= -\frac32\,M\Omega L\,\mathbf j_B \quad &\text{(velocity of $G$ in $\mathcal B_B$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf p_0 = -\frac32\,M\Omega L\,\mathbf j_B}$$
>
> **Units:** $[\mathrm M][\mathrm{L\,T^{-1}}]$ (kg m/s)
> **Meaning:** the momentum is that of a particle of mass $M$ moving with $G$; it is needed for the change of pole from $G$ to $A$.

> [!derivation] Angular momentum about G
> **Law:** angular momentum about the centre of mass equals the inertia tensor about $G$ applied to the angular velocity
> **Source:** Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.19; [Lecture 9, Slide 5]
>
> $$\begin{aligned}
> \mathbf H_{G,0} &= \bar{\bar I}_G\cdot\boldsymbol\omega_{B0} \quad &\text{(Eq. 11.12 with $A$ at $G$; the same in $S_0$ and in $S_G$, Eq. 11.19)} \\
> [\mathbf H_{G,0}]_B &= ML^2\begin{bmatrix} B & 0 & E \cr 0 & C & F \cr E & F & D \end{bmatrix}\Omega\begin{bmatrix} \sqrt2 \cr 0 \cr -1 \end{bmatrix} \quad &\text{(matrices in $\mathcal B_B$)} \\
> &= ML^2\Omega\begin{bmatrix} \sqrt2\,B + 0 - E \cr 0 + 0 - F \cr \sqrt2\,E + 0 - D \end{bmatrix} \quad &\text{(row by column products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G,0} = M\Omega L^2\left[\left(\sqrt2\,B - E\right)\mathbf i_B - F\,\mathbf j_B + \left(\sqrt2\,E - D\right)\mathbf k_B\right]}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-1}}]$ (kg m$^2$/s)
> **Meaning:** the angular momentum is not parallel to the angular velocity: the products of inertia $E$ and $F$ add components along $\mathbf j_B$ and change the ratio of the other two.

> [!derivation] Kinetic energy by Koenig's decomposition
> **Law:** kinetic energy of a rigid body: translation of $G$ plus rotation about $G$
> **Source:** Notes.pdf, Eq. 11.31; Notes.pdf, Eq. 11.37; [Lecture 9, Slide 10]
>
> $$\begin{aligned}
> T_0 &= \frac12\,M\left(v_0^G\right)^2 + \frac12\,\boldsymbol\omega_{B0}\cdot\bar{\bar I}_G\cdot\boldsymbol\omega_{B0} \quad &\text{(Eq. 11.31, Koenig)} \\
> \frac12\,M\left(v_0^G\right)^2 &= \frac12\,M\cdot\frac94\,\Omega^2L^2 = \frac98\,M\Omega^2L^2 \quad &\text{(squared speed of $G$)} \\
> \boldsymbol\omega_{B0}\cdot\bar{\bar I}_G\cdot\boldsymbol\omega_{B0} &= \boldsymbol\omega_{B0}\cdot\mathbf H_{G,0} \quad &\text{(the tensor applied to the angular velocity is the previous box)} \\
> &= \Omega\cdot M\Omega L^2\left[\sqrt2\left(\sqrt2\,B - E\right) + 0\cdot(-F) + (-1)\left(\sqrt2\,E - D\right)\right] \quad &\text{(scalar product component by component)} \\
> &= M\Omega^2L^2\left(2B + D - 2\sqrt2\,E\right) \quad &\text{(expand and collect)} \\
> T_0 &= \frac98\,M\Omega^2L^2 + \frac12\,M\Omega^2L^2\left(2B + D - 2\sqrt2\,E\right) \quad &\text{(add both parts)} \\
> &= \frac{M\Omega^2L^2}{8}\left(9 + 8B + 4D - 8\sqrt2\,E\right) \quad &\text{(common denominator 8)}
> \end{aligned}$$
>
> $$\boxed{T_0 = \frac{M\Omega^2L^2}{8}\left(8B + 4D - 8\sqrt2\,E + 9\right)}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-2}}]$ (J)
> **Meaning:** the term 9 is the energy of the translation of $G$; the rest is the energy of the rotation about $G$, which does not contain $C$ or $F$ because the angular velocity has no $\mathbf j_B$ component.

> [!derivation] Angular momentum about A
> **Law:** change of pole of the angular momentum from the centre of mass to a point $A$
> **Source:** Notes.pdf, Eq. 11.20; Notes.pdf, Eq. 11.21; [Lecture 9, Slide 7]
>
> $$\begin{aligned}
> \mathbf H_{A,0} &= \mathbf H_{G,0} + M\,\mathbf r_A^G\times\mathbf v_0^G \quad &\text{(Eq. 11.21)} \\
> \mathbf r_A^G &= -\mathbf r_G^A = -\frac{L}{4}\left(2\,\mathbf i_B + \mathbf j_B\right) \quad &\text{(vector from $A$ to $G$: opposite of the datum)} \\
> \mathbf r_A^G\times\mathbf v_0^G &= \Omega L^2\begin{vmatrix} \mathbf i_B & \mathbf j_B & \mathbf k_B \cr -\tfrac12 & -\tfrac14 & 0 \cr 0 & -\tfrac32 & 0 \end{vmatrix} \quad &\text{(determinant form, factors taken out)} \\
> &= \Omega L^2\left[\mathbf i_B\,(0 - 0) - \mathbf j_B\,(0 - 0) + \mathbf k_B\left(\left(-\tfrac12\right)\left(-\tfrac32\right) - \left(-\tfrac14\right)\cdot 0\right)\right] \quad &\text{(expand along the first row)} \\
> &= \frac34\,\Omega L^2\,\mathbf k_B \quad &\text{(carry out the products)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{A,0} = M\Omega L^2\left[\left(\sqrt2\,B - E\right)\mathbf i_B - F\,\mathbf j_B + \left(\sqrt2\,E - D + \tfrac34\right)\mathbf k_B\right]}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-1}}]$ in both terms
> **Meaning:** the change of pole adds the moment of the momentum of $G$ about $A$; both $\mathbf r_A^G$ and the momentum lie in the plane of $\mathbf i_B$ and $\mathbf j_B$, so the extra term is along $\mathbf k_B$ only.

### Free-Body Diagram and Equations of Motion

This section does not apply: the statement describes the motion at one instant and asks for no force or equation of motion.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Instantaneous axis of rotation | through $I$ with $\mathbf{GI} = -\tfrac{L}{2}(\mathbf i_B + \sqrt2\,\mathbf k_B)$, parallel to $\boldsymbol\omega_{B0} = \Omega(\sqrt2\,\mathbf i_B - \mathbf k_B)$; pure rotation (zero slip) |
| (b) Kinetic energy | $T_0 = \tfrac{M\Omega^2L^2}{8}(8B + 4D - 8\sqrt2\,E + 9)$ |
| (c) Angular momentum about $G$ | $\mathbf H_{G,0} = M\Omega L^2[(\sqrt2\,B - E)\mathbf i_B - F\,\mathbf j_B + (\sqrt2\,E - D)\mathbf k_B]$ |
| (d) Angular momentum about $A$ | $\mathbf H_{A,0} = M\Omega L^2[(\sqrt2\,B - E)\mathbf i_B - F\,\mathbf j_B + (\sqrt2\,E - D + \tfrac34)\mathbf k_B]$ |

**Check against the official key:** the key (Problems.pdf, p. 78) prints the same point $I$, the same angular velocity, the same kinetic energy and the same two angular momenta, term by term. Match.

> [!derivation] Check: the angular velocity found reproduces the velocity of A
> **Law:** velocity field from $G$ to $A$ with the values found
> **Source:** Notes.pdf, Eq. 9.3
>
> $$\begin{aligned}
> \boldsymbol\omega_{B0}\times\mathbf r_G^A &= \frac{L}{4}\left[-r\,\mathbf i_B + 2r\,\mathbf j_B + (p - 2q)\,\mathbf k_B\right] \quad &\text{(general product of the earlier box)} \\
> &= \frac{\Omega L}{4}\left(\mathbf i_B - 2\,\mathbf j_B + \sqrt2\,\mathbf k_B\right) \quad &\text{(with $p = \sqrt2\,\Omega$, $q = 0$, $r = -\Omega$)} \\
> \mathbf v_0^G + \boldsymbol\omega_{B0}\times\mathbf r_G^A &= \frac{\Omega L}{4}\left(\mathbf i_B - 6\,\mathbf j_B - 2\,\mathbf j_B + \sqrt2\,\mathbf k_B\right) \quad &\text{(add the velocity of $G$, written with denominator 4)} \\
> &= \frac{\Omega L}{4}\left(\mathbf i_B - 8\,\mathbf j_B + \sqrt2\,\mathbf k_B\right) \quad &\text{(collect)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G + \boldsymbol\omega_{B0}\times\mathbf r_G^A = \mathbf v_0^A \ \text{(datum recovered)}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the three data and the condition on $G$ are reproduced exactly by the angular velocity found.

**Limiting cases and consistency:**

* **Principal axes.** If the products of inertia vanished ($E$ and $F$ zero), the angular momentum about $G$ would have components $\sqrt2\,B$ and $-D$ only, in the same plane as the angular velocity, and the rotational energy would keep only the two principal contributions, the bracket $2B + D$ times one half of $M\Omega^2L^2$, that is $B + D/2$ times $M\Omega^2L^2$ (not the plain sum $2B + D$).
* **Point of zero velocity.** The kinetic energy computed about the point $I$, where the velocity is zero, is the rotational energy only, with the inertia tensor about $I$; the Steiner term from $G$ to $I$ contributes one half of the mass, times the squared distance from $G$ to $I$ (three quarters of the squared length), times the squared angular speed (three times the squared rate), because $\mathbf{GI}$ is perpendicular to the angular velocity. That product is nine eighths of $M\Omega^2L^2$, the translational term found above.
* **Dimensions.** Every term of the energy carries $M\Omega^2L^2$ and every angular momentum $M\Omega L^2$; the constants $B$ to $F$ are pure numbers.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Velocity field of the spinner (RB-06)", "intro": "Unit values: L = 1 m, Ω = 1 rad/s, M = 1 kg; the inertia constants B to F stay symbolic and are not used. G is at the origin of the left view. The body basis is reached by a yaw ψ = 45° about k0 and a roll φ = 180° about i2, with zero pitch: x_B points along the car and k_B points down. The yaw and roll rates are set to the angular velocity found, ω = Ω(√2 i_B − k_B) = Ω(1, 1, 1) in the fixed basis, so at the default angles the view is the solution. The box marks the car; Q is the point A, and its arrow v is ω × GA, equal to v_A − v_G. The arrow v_A is the datum (scaled by 0.3); v_G = −(3/2) Ω L j_B is not drawn: its projection on the plane of this view lies along j0. The view looks along i0, so that ω = Ω(1, 1, 1) is not seen end-on. The dashed axis is drawn through G; the instantaneous axis is parallel to it through I, the tip of the blue arrow GI. Moving an angle turns ω away from the solution.", "params": {"sequence": "321", "shape": "box", "a": 1, "b": 0.5, "c": 0.15, "psidot": 1, "thetadot": 0, "phidot": 1.41421356, "px": 0.5, "py": 0.25, "pz": 0, "extent": 0.9, "Omega": 1, "L": 1, "M": 1}, "defaults": {"psi": 45, "theta": 0, "phi": 180}, "view": "side", "readouts": [{"label": "p = ω · i_B = √2 Ω", "expr": "w1", "unit": "rad/s", "digits": 4}, {"label": "q = ω · j_B = 0", "expr": "w2", "unit": "rad/s", "digits": 4}, {"label": "r = ω · k_B = −Ω", "expr": "w3", "unit": "rad/s", "digits": 4}, {"label": "|ω_B0| = √3 Ω", "expr": "w", "unit": "rad/s", "digits": 4}, {"label": "Slip speed v_G · ω / |ω| with v_G = −(3/2) Ω L j_B (zero: pure rotation)", "expr": "(-1.5*Omega*L*w2)/w", "unit": "m/s", "digits": 4}, {"label": "GI · i_B = (ω × v_G) · i_B / ω² = −L/2", "expr": "-w3*(-1.5*Omega*L)/w^2", "unit": "m", "digits": 4}, {"label": "GI · k_B = (ω × v_G) · k_B / ω² = −√2 L/2", "expr": "w1*(-1.5*Omega*L)/w^2", "unit": "m", "digits": 4}, {"label": "|v_A − v_G| = |ω × GA| = √7 Ω L / 4", "expr": "vQ", "unit": "m/s", "digits": 4}, {"label": "Energy of the translation (1/2) M v_G² = (9/8) M Ω² L²", "expr": "0.5*M*(1.5*Omega*L)^2", "unit": "J", "digits": 4}], "vectors": [{"label": "v_A", "at": ["0.53033", "0.17678", "0.00000"], "comp": ["-1.23744", "1.59099", "-0.35355"], "scale": 0.3, "cls": "m3-acc"}, {"label": "GI", "at": ["0", "0", "0"], "comp": ["-0.35355", "-0.35355", "0.70711"], "scale": 1, "cls": "m3-b1"}, {"label": "axis", "at": ["-0.35355", "-0.35355", "0.70711"], "comp": ["wx", "wy", "wz"], "scale": 0.3, "cls": "m3-w"}]}

---

