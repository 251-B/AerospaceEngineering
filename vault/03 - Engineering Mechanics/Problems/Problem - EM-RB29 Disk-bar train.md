---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-29
title: "Problem RB-29: Disk-bar train"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-29: Disk-bar train"
heading_solution: "Problem RB-29: Disk-bar train"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-29: Disk-bar train

## Statement

A homogeneous disk $D$ of radius $R$ and mass $m$ can rotate freely about its center $O$, which is fixed to the wall. We define the inertial reference frame $S_0$ as shown in the figure. A homogeneous, heavy bar $B$ of mass $2m$ and length $L$ has a longitudinal groove that allows it to slide without friction over a small knob $K$ fixed to the wall and located at a height $h$ above $O$. One of the end points of the bar is connected to perimeter [sic] of the disk at point $C$ as shown. This connection allows the bar to rotate freely about $C$ with respect to the disk. The other end point $A$ of the bar is attracted to the $Oy$ axis by a force $\mathbf F_A$ that is proportional to its distance to $Oy$. The proportionality constant of this force is $k$.

![[attachments/EM/T8-RB29-figure.png]]
*Figure: Disk $D$ of radius $R$ centred at $O$ on the wall, bar $B$ with its groove over the knob $K$ at height $h$, end $C$ on the disk perimeter, end $A$ pulled towards the $Oy$ axis by $\mathbf F_A$, the frame $S_0$ with axes $x_0$, $y_0$, and the angles $\theta$ and $\phi$ Source: Problems.pdf, p. 59.*

* **(a)** How many degrees of freedom does this planar problem have? Justify your answer.
* **(b)** Find the geometric relation between $\theta$ and $\phi$. Compute $\dot\phi$ and $\ddot\phi$.
* **(c)** Express the general position, velocity, and acceleration of point $A$ and the center of mass of the bar $G$ as a function of $\theta$, $\phi$ and their time derivatives.
* **(d)** Write down the general expression of all forces acting on the bar and on the disk, be they applied or otherwise.
* **(e)** Compute the general expression of the kinetic energy of the bar and the kinetic energy of the disk.
* **(f)** If $\theta_0 = 0$, $\dot\theta_0 = 0$ initially, obtain one equation on $\theta$, $\phi$, $\dot\theta$, $\dot\phi$ to describe the motion of the system that does not depend on any additional unknowns.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** two rigid bodies in the vertical plane of the wall. The disk $D$, homogeneous, of radius $R$ and mass $m$, turns about its centre $O$, fixed to the wall (an ideal pin). The bar $B$, homogeneous and slender, of length $L$ and mass $2m$, with centre of mass $G$ at its midpoint, is pinned to the rim of the disk at its end $C$ (ideal pin) and slides without friction, through its groove, over the knob $K$ fixed at the height $h$ above $O$. Its other end $A$ is pulled towards the axis $Oy_0$ by the force $\mathbf F_A$, horizontal and proportional to the distance of $A$ to that axis, with constant $k$.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$, $\mathbf i_0$ along $Ox_0$ (to the right), $\mathbf j_0$ along $Oy_0$ (up), $\mathbf k_0$ out of the paper (⊙). Gravity is $-g\,\mathbf j_0$; the knob is at $h\,\mathbf j_0$.
* **Disk basis:** $\mathcal B_2\{\mathbf i_2, \mathbf j_2, \mathbf k_0\}$, attached to the disk, with $\mathbf i_2$ along $\overrightarrow{OC}$.
* **Bar frame:** $S_1\{C; \mathcal B_1\}$, attached to the bar, with $\mathbf j_1$ along the bar from $C$ towards $A$ (axis $y_1$ of the figure) and $\mathbf i_1$ normal to it (axis $x_1$).
* **Angles (read from the figure):** $\theta$, from $\mathbf i_0$ to $\overrightarrow{OC}$, counterclockwise about $\mathbf k_0$; $\varphi$, from $\mathbf i_0$ (the horizontal through $C$) to $\mathbf i_1$, counterclockwise. Both arcs of the figure are drawn counterclockwise; the opposite reading of either sense would change the sign of that angle in every formula, not the method.
* **Hypotheses:** the knob stays inside the groove, between $C$ and $A$ (its distance $s$ to $C$ is between 0 and $L$), and it is above the disk at every configuration used, with $h$ larger than $R$ (read from the figure), so that the height of $K$ above $C$ is positive.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Radius and mass of the disk | $R$, $m$ | m, kg |
| Length and mass of the bar | $L$, $2m$ | m, kg |
| Height of the knob above $O$ | $h$ | m |
| Constant of the force on $A$ | $k$ | N/m |
| Force on $A$ | $\mathbf F_A = -k\,x_0^A\,\mathbf i_0$ | N |
| Distance from $C$ to $K$ along the bar | $s$ | m |
| Gravity | $-g\,\mathbf j_0$ | m/s$^2$ |

#### Part (a): degrees of freedom

> [!derivation] Part (a): count of the degrees of freedom
> **Law:** three coordinates per rigid body in planar motion; two equations per planar pin; one per sliding contact
> **Source:** Notes.pdf, Sec. 13.1; Notes.pdf, Sec. 13.4
>
> $$\begin{aligned}
> n_q &= 3 + 3 = 6 \quad &\text{(disk and bar in the plane)} \\
> n_c &= 2 + 2 + 1 = 5 \quad &\text{(pin at $O$; pin at $C$; the line of the bar passes through $K$)} \\
> n_{\mathrm{dof}} &= 6 - 5 = 1 \quad &\text{(independent constraints)}
> \end{aligned}$$
>
> $$\boxed{n_{\mathrm{dof}} = 1, \qquad \text{coordinate } \theta;\ \varphi \text{ is a function of } \theta}$$
>
> **Units:** dimensionless counts
> **Meaning:** the angle of the disk fixes $C$, and the bar must then point from $C$ through $K$: its direction is fixed too. The bar can still slide along the groove only as far as $C$ moves, so nothing is left free.

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb29-bases.svg]]

> [!derivation] Disk basis and bar basis: rotations by theta and phi about k0
> **Law:** simple rotation about the third axis; right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 12]
>
> View of the wall with $\mathbf k_0$ out of the paper (⊙): positive angles turn counterclockwise. For an angle $\alpha$ ($\theta$ for the disk, $\varphi$ for the bar) the first rotated vector has its adjacent leg along $\mathbf i_0$ (cosine) and its opposite leg along $\mathbf j_0$ (sine); the second one has its adjacent leg along $\mathbf j_0$ (cosine) and the counterclockwise turn carries the tip of $\mathbf j_0$ towards minus $\mathbf i_0$, which is the minus sign of the opposite leg (sine). For the bar, $\mathbf j_1$ is the direction from $C$ to $A$, up and to the left in the figure, which is that second vector.
>
> $$\begin{aligned}
> \mathbf i_2 &= \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0, \qquad \mathbf j_2 = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0 \quad &\text{(legs, angle $\theta$)} \\
> \mathbf i_1 &= \cos\varphi\,\mathbf i_0 + \sin\varphi\,\mathbf j_0, \qquad \mathbf j_1 = -\sin\varphi\,\mathbf i_0 + \cos\varphi\,\mathbf j_0 \quad &\text{(legs, angle $\varphi$)} \\
> [{}_0R_1] &= \begin{bmatrix} \cos\varphi & -\sin\varphi & 0 \cr \sin\varphi & \cos\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_0$ in $\mathcal B_0$; same form for $[{}_0R_2]$ with $\theta$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\varphi + \sin^2\varphi\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_1][{}_0R_1]^T &= \begin{bmatrix} \cos^2\varphi + \sin^2\varphi & \cos\varphi\sin\varphi - \sin\varphi\cos\varphi & 0 \cr \sin\varphi\cos\varphi - \cos\varphi\sin\varphi & \sin^2\varphi + \cos^2\varphi & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products; same with $\theta$)} \\
> \boldsymbol\omega_{D0} &= \dot\theta\,\mathbf k_0, \qquad \boldsymbol\omega_{B0} = \dot\varphi\,\mathbf k_0 \quad &\text{(rates of the angles along their axis)} \\
> \dot{\mathbf i}_1 &= \dot\varphi\,\mathbf k_0\times\mathbf i_1 = \dot\varphi\,\mathbf j_1, \qquad \dot{\mathbf j}_1 = \dot\varphi\,\mathbf k_0\times\mathbf j_1 = -\dot\varphi\,\mathbf i_1 \quad &\text{(Poisson; same for $\mathcal B_2$ with the rate of $\theta$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_2 = \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0, \quad \mathbf i_1 = \cos\varphi\,\mathbf i_0 + \sin\varphi\,\mathbf j_0, \quad \mathbf j_1 = -\sin\varphi\,\mathbf i_0 + \cos\varphi\,\mathbf j_0, \quad \boldsymbol\omega_{D0} = \dot\theta\,\mathbf k_0, \quad \boldsymbol\omega_{B0} = \dot\varphi\,\mathbf k_0}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$
> **Meaning:** both bodies turn about the fixed direction $\mathbf k_0$; the bar points along $\mathbf j_1$ and the knob pushes it along $\mathbf i_1$.

![[attachments/EM-SOL/rb29-knob-triangle.svg]]

> [!derivation] Part (b): geometric relation between theta and phi
> **Law:** the line of the bar passes through the knob; components of a vector in the bar basis
> **Source:** Notes.pdf, Sec. 13.1; Problems.pdf, p. 59
>
> The vector from $C$ to $K$ lies along the bar, so it has no component along $\mathbf i_1$, and its component along $\mathbf j_1$ is the distance $s$. Right triangle $C$-$K$ with the vertical through $K$: horizontal leg $R\cos\theta$ (from the axis $Oy_0$ to $C$), vertical leg $h - R\sin\theta$ (from the height of $C$ up to $K$), hypotenuse $s$. The bar makes the angle $\varphi$ with the vertical (since $\mathbf j_1$ is $\mathbf j_0$ turned by $\varphi$), so the horizontal leg is opposite to $\varphi$ (sine) and the vertical leg adjacent (cosine).
>
> $$\begin{aligned}
> \overrightarrow{CK} &= h\,\mathbf j_0 - R\,\mathbf i_2 = -R\cos\theta\,\mathbf i_0 + \left(h - R\sin\theta\right)\mathbf j_0 \quad &\text{(positions of $K$ and $C$)} \\
> \overrightarrow{CK}\cdot\mathbf i_1 &= -R\cos\theta\cos\varphi + \left(h - R\sin\theta\right)\sin\varphi = 0 \quad &\text{($K$ on the line of the bar)} \\
> s &= \overrightarrow{CK}\cdot\mathbf j_1 = R\cos\theta\sin\varphi + \left(h - R\sin\theta\right)\cos\varphi \quad &\text{(distance from $C$ to $K$)} \\
> s^2 &= R^2\cos^2\theta + \left(h - R\sin\theta\right)^2 = R^2 + h^2 - 2Rh\sin\theta \quad &\text{(Pythagoras in the triangle; $\cos^2 + \sin^2$)} \\
> \sin\varphi &= \frac{R\cos\theta}{s}, \qquad \cos\varphi = \frac{h - R\sin\theta}{s} \quad &\text{(opposite and adjacent legs over the hypotenuse)}
> \end{aligned}$$
>
> $$\boxed{\tan\varphi = \frac{R\cos\theta}{h - R\sin\theta}, \qquad s = \sqrt{R^2 + h^2 - 2Rh\sin\theta}}$$
>
> **Units:** dimensionless; $[\mathrm L]$
> **Meaning:** with $\theta$ zero ($C$ on the right of $O$) the tangent of $\varphi$ is the ratio of $R$ to $h$; with $\theta$ equal to $\pi/2$ ($C$ right below $K$) the bar is vertical and $\varphi$ is zero.

> [!derivation] Part (b): first and second rates of phi
> **Law:** implicit differentiation with the chain rule; quotient rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Sec. 13.1
>
> Write $f(\theta, \varphi)$ for the left side of the condition of the previous box with its sign changed, $R\cos\theta\cos\varphi - (h - R\sin\theta)\sin\varphi$, which is zero at every instant; its time derivative is zero too. Write $N$ for the difference $R - h\sin\theta$.
>
> $$\begin{aligned}
> \frac{df}{dt} &= \frac{\partial f}{\partial\theta}\,\dot\theta + \frac{\partial f}{\partial\varphi}\,\dot\varphi = 0 \quad &\text{(chain rule)} \\
> \frac{\partial f}{\partial\theta} &= -R\sin\theta\cos\varphi + R\cos\theta\sin\varphi = R\sin\left(\varphi - \theta\right) \quad &\text{(sine of a difference)} \\
> \frac{\partial f}{\partial\varphi} &= -R\cos\theta\sin\varphi - \left(h - R\sin\theta\right)\cos\varphi = -s \quad &\text{(previous box)} \\
> \dot\varphi &= \frac{R\sin\left(\varphi - \theta\right)}{s}\,\dot\theta \quad &\text{(solve for the rate)} \\
> \sin\left(\varphi - \theta\right) &= \sin\varphi\cos\theta - \cos\varphi\sin\theta = \frac{R\cos^2\theta - h\sin\theta + R\sin^2\theta}{s} = \frac{N}{s} \quad &\text{(sine and cosine of $\varphi$ from the previous box)} \\
> \dot\varphi &= \frac{R\,N}{s^2}\,\dot\theta \quad &\text{(substitute)} \\
> \dot N &= -h\cos\theta\,\dot\theta, \qquad \frac{d\left(s^2\right)}{dt} = -2Rh\cos\theta\,\dot\theta \quad &\text{(chain rule)} \\
> \frac{d}{dt}\left(\frac{N}{s^2}\right) &= \frac{\dot N s^2 - N\,d(s^2)/dt}{s^4} = \frac{h\cos\theta\,\dot\theta\left(2RN - s^2\right)}{s^4} = \frac{h\left(R^2 - h^2\right)\cos\theta\,\dot\theta}{s^4} \quad &\text{(quotient rule; $2RN - s^2$ equals $R^2 - h^2$)} \\
> \ddot\varphi &= \frac{R\,N}{s^2}\,\ddot\theta + R\,\dot\theta\,\frac{d}{dt}\left(\frac{N}{s^2}\right) \quad &\text{(product rule)}
> \end{aligned}$$
>
> $$\boxed{\dot\varphi = \frac{R\left(R - h\sin\theta\right)}{R^2 + h^2 - 2Rh\sin\theta}\,\dot\theta, \qquad \ddot\varphi = \frac{R\left(R - h\sin\theta\right)}{R^2 + h^2 - 2Rh\sin\theta}\,\ddot\theta + \frac{R h\left(R^2 - h^2\right)\cos\theta}{\left(R^2 + h^2 - 2Rh\sin\theta\right)^2}\,\dot\theta^2}$$
>
> **Units:** $[\mathrm L^2]/[\mathrm L^2]$ times $[\mathrm{T^{-1}}]$ and $[\mathrm{T^{-2}}]$; $[\mathrm L^4]/[\mathrm L^4]$ times $[\mathrm{T^{-2}}]$
> **Meaning:** the bar stops turning when the sine of $\theta$ is $R/h$: then the vector from $O$ to $C$ is normal to the bar (its dot product with the vector from $C$ to $K$ is $R$ times the difference of $h\sin\theta$ and $R$, zero), so the bar is tangent to the disk and $C$ moves along the bar itself.

> [!derivation] Part (c): positions, velocities and accelerations of A and G
> **Law:** velocity and acceleration fields of a rigid body (disk from $O$, bar from $C$); vector products expanded
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 6]
>
> $C$ belongs to both bodies; the disk gives its motion and the bar field carries it to $G$ (at half the length along $\mathbf j_1$) and to $A$ (at the full length). Write $\lambda$ for that distance, $L/2$ or $L$.
>
> $$\begin{aligned}
> \mathbf r_0^C &= R\,\mathbf i_2, \qquad \mathbf v_0^C = \dot\theta\,\mathbf k_0\times R\,\mathbf i_2 = R\dot\theta\,\mathbf j_2 \quad &\text{(Eq. 9.3 from the fixed point $O$)} \\
> \mathbf a_0^C &= \ddot\theta\,\mathbf k_0\times R\,\mathbf i_2 + \dot\theta\,\mathbf k_0\times\left(\dot\theta\,\mathbf k_0\times R\,\mathbf i_2\right) = R\ddot\theta\,\mathbf j_2 + \dot\theta\,\mathbf k_0\times R\dot\theta\,\mathbf j_2 = R\ddot\theta\,\mathbf j_2 - R\dot\theta^2\,\mathbf i_2 \quad &\text{(Eq. 9.4 from $O$; inner product first)} \\
> \mathbf r_0^P &= R\,\mathbf i_2 + \lambda\,\mathbf j_1 \quad &\text{($P$ is $G$ or $A$)} \\
> \mathbf v_0^P &= \mathbf v_0^C + \dot\varphi\,\mathbf k_0\times\lambda\,\mathbf j_1 = R\dot\theta\,\mathbf j_2 - \lambda\dot\varphi\,\mathbf i_1 \quad &\text{(Eq. 9.3 from $C$; $\mathbf k_0\times\mathbf j_1 = -\mathbf i_1$)} \\
> \mathbf a_0^P &= \mathbf a_0^C + \ddot\varphi\,\mathbf k_0\times\lambda\,\mathbf j_1 + \dot\varphi\,\mathbf k_0\times\left(-\lambda\dot\varphi\,\mathbf i_1\right) = \mathbf a_0^C - \lambda\ddot\varphi\,\mathbf i_1 - \lambda\dot\varphi^2\,\mathbf j_1 \quad &\text{(Eq. 9.4 from $C$; $\mathbf k_0\times\mathbf i_1 = \mathbf j_1$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf r_0^G = \left(R\cos\theta - \tfrac L2\sin\varphi\right)\mathbf i_0 + \left(R\sin\theta + \tfrac L2\cos\varphi\right)\mathbf j_0, \qquad \mathbf r_0^A = \left(R\cos\theta - L\sin\varphi\right)\mathbf i_0 + \left(R\sin\theta + L\cos\varphi\right)\mathbf j_0 \\ \mathbf v_0^G = R\dot\theta\,\mathbf j_2 - \tfrac L2\dot\varphi\,\mathbf i_1, \qquad \mathbf v_0^A = R\dot\theta\,\mathbf j_2 - L\dot\varphi\,\mathbf i_1 \\ \mathbf a_0^G = R\ddot\theta\,\mathbf j_2 - R\dot\theta^2\,\mathbf i_2 - \tfrac L2\ddot\varphi\,\mathbf i_1 - \tfrac L2\dot\varphi^2\,\mathbf j_1, \qquad \mathbf a_0^A = R\ddot\theta\,\mathbf j_2 - R\dot\theta^2\,\mathbf i_2 - L\ddot\varphi\,\mathbf i_1 - L\dot\varphi^2\,\mathbf j_1 \end{gathered}}$$
>
> **Units:** $[\mathrm L]$; $[\mathrm L][\mathrm{T^{-1}}]$; $[\mathrm L][\mathrm{T^{-2}}]$ in every term
> **Meaning:** each point of the bar moves with $C$ on the circle of the rim plus a rotation about $C$; the bases $\mathcal B_2$ and $\mathcal B_1$ are those of the box of the rotations, and the rates of $\varphi$ are those of part (b).

### Center of Mass and Inertia Tensor

> [!derivation] Moments of inertia of the disk about O and of the bar about G
> **Law:** moment of inertia as the integral of the squared distance to the axis (polar coordinates with jacobian $\rho$ for the disk; a line integral for the slender bar)
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.6; [Lecture 8, Slide 10]
>
> Disk: surface density $m/(\pi R^2)$, element $\sigma\rho\,d\rho\,d\chi$, distance $\rho$ to the axis through $O$ normal to the wall. Bar: linear density $2m/L$, coordinate $u$ from minus $L/2$ to $L/2$ measured from $G$ along the bar, distance $|u|$ to the axis through $G$ normal to the wall. Both centres of mass are the geometric centres, since the first moments are integrals of odd functions over symmetric ranges.
>
> $$\begin{aligned}
> I_O^D &= \frac{m}{\pi R^2}\int_0^{2\pi}\!\!\int_0^R\rho^2\,\rho\,d\rho\,d\chi = \frac{m}{\pi R^2}\left[\chi\right]_0^{2\pi}\left[\frac{\rho^4}{4}\right]_0^R = \frac{m}{\pi R^2}\cdot 2\pi\cdot\frac{R^4}{4} = \frac{mR^2}{2} \quad &\text{(antiderivatives; Barrow's rule)} \\
> I_G^B &= \frac{2m}{L}\int_{-L/2}^{L/2}u^2\,du = \frac{2m}{L}\left[\frac{u^3}{3}\right]_{-L/2}^{L/2} = \frac{2m}{L}\left(\frac{L^3}{24} + \frac{L^3}{24}\right) = \frac{mL^2}{6} \quad &\text{(antiderivative; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{I_O^D = \frac{mR^2}{2}, \qquad I_G^B = \frac{mL^2}{6}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** only the moments about the normal to the wall enter the planar motion; both axes are principal by the symmetry of each body.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Linear and angular momenta of the disk and of the bar
> **Law:** linear momentum from the centre of mass; angular momentum about a fixed point (disk) and about the centre of mass (bar)
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.13; [Lecture 9, Slide 5]
>
> Both bodies move in the plane normal to $\mathbf k_0$, which is a principal axis of the disk at $O$ and of the bar at $G$ (all products of inertia with $\mathbf k_0$ vanish by planar symmetry).
>
> $$\begin{aligned}
> \mathbf p_0^D &= m\,\mathbf v_0^O = \mathbf 0 \quad &\text{(Eq. 11.3; $O$ is fixed)} \\
> \mathbf p_0^B &= 2m\,\mathbf v_0^G = 2m\left(R\dot\theta\,\mathbf j_2 - \frac L2\dot\varphi\,\mathbf i_1\right) \quad &\text{(Eq. 11.3; velocity of $G$ from part (c))} \\
> \mathbf H_O^D &= I_O^D\,\dot\theta\,\mathbf k_0 = \frac{mR^2}{2}\,\dot\theta\,\mathbf k_0 \quad &\text{(Eq. 11.13; $O$ fixed on a principal axis)} \\
> \mathbf H_G^B &= I_G^B\,\dot\varphi\,\mathbf k_0 = \frac{mL^2}{6}\,\dot\varphi\,\mathbf k_0 \quad &\text{(Eq. 11.12; $G$ centre of mass on a principal axis)}
> \end{aligned}$$
>
> $$\boxed{\mathbf p_0^D = \mathbf 0, \qquad \mathbf p_0^B = 2m\left(R\dot\theta\,\mathbf j_2 - \frac L2\dot\varphi\,\mathbf i_1\right), \qquad \mathbf H_O^D = \frac{mR^2}{2}\,\dot\theta\,\mathbf k_0, \qquad \mathbf H_G^B = \frac{mL^2}{6}\,\dot\varphi\,\mathbf k_0}$$
>
> **Units:** kg m/s for the linear momenta; kg m$^2$/s for the angular momenta
> **Meaning:** both angular momenta stay aligned with the fixed axis $\mathbf k_0$, so their rates in the dynamics section below only differentiate the angular rates.

> [!derivation] Part (e): kinetic energy of the disk and of the bar
> **Law:** kinetic energy about a fixed body point (disk); Koenig's theorem (bar)
> **Source:** Notes.pdf, Eq. 11.32; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 9]
>
> The dot product of $\mathbf j_2$ and $\mathbf i_1$ is minus the sine of $\theta$ times the cosine of $\varphi$ plus the cosine of $\theta$ times the sine of $\varphi$, that is the sine of the difference of $\varphi$ and $\theta$.
>
> $$\begin{aligned}
> T^D &= \frac12\,I_O^D\,\dot\theta^2 = \frac{mR^2}{4}\,\dot\theta^2 \quad &\text{(Eq. 11.32; $O$ fixed)} \\
> \left(v_0^G\right)^2 &= R^2\dot\theta^2 + \frac{L^2}{4}\,\dot\varphi^2 - 2R\dot\theta\,\frac L2\,\dot\varphi\,\mathbf j_2\cdot\mathbf i_1 = R^2\dot\theta^2 + \frac{L^2}{4}\,\dot\varphi^2 - RL\,\dot\theta\dot\varphi\sin\left(\varphi - \theta\right) \quad &\text{(square of the velocity of part (c))} \\
> T^B &= \frac12\,2m\left(v_0^G\right)^2 + \frac12\,\frac{mL^2}{6}\,\dot\varphi^2 = mR^2\dot\theta^2 + \frac{mL^2}{4}\,\dot\varphi^2 - mRL\,\dot\theta\dot\varphi\sin\left(\varphi - \theta\right) + \frac{mL^2}{12}\,\dot\varphi^2 \quad &\text{(Eq. 11.31, Koenig)}
> \end{aligned}$$
>
> $$\boxed{T^D = \frac{mR^2}{4}\,\dot\theta^2, \qquad T^B = mR^2\dot\theta^2 + \frac{mL^2}{3}\,\dot\varphi^2 - mRL\,\dot\theta\dot\varphi\sin\left(\varphi - \theta\right)}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-2}}]$, J in every term
> **Meaning:** the cross term couples the two rotations. It vanishes when $\varphi$ equals $\theta$, that is when the bar is tangent to the disk at $C$: the velocity of $C$ is then along the bar and the rotation part of the velocity of $G$ normal to it.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb29-exploded.svg]]

The exploded view separates the disk and the bar at the pin $C$. The pin acts on the bar with the force $\mathbf R_C$, of components $X$ and $Y$ in $\mathcal B_0$, and on the disk with minus $\mathbf R_C$ (third law of Newton); being ideal, it transmits no torque. The pin $O$ acts on the disk with $\mathbf R_O$. The knob is frictionless: it can only push the bar normally to the groove, along $\mathbf i_1$, with the unknown $N_K$, and it acts at the bar point that coincides with $K$, at the distance $s$ from $C$. The problem is planar: the out-of-plane supports of the wall are not needed and every load below lies in the plane.

| Load | Body | Point | Expression in $\mathcal B_0$ | Kind |
| :--- | :--- | :--- | :--- | :--- |
| Weight of the disk | $D$ | $O$ | $-mg\,\mathbf j_0$ | applied |
| Pin $O$ on the disk | $D$ | $O$ | $\mathbf R_O = R_{Ox}\,\mathbf i_0 + R_{Oy}\,\mathbf j_0$ | constraint |
| Bar on the disk | $D$ | $C$ | $-\mathbf R_C = -X\,\mathbf i_0 - Y\,\mathbf j_0$ | constraint (pair) |
| Disk on the bar | $B$ | $C$ | $\mathbf R_C = X\,\mathbf i_0 + Y\,\mathbf j_0$ | constraint (pair) |
| Weight of the bar | $B$ | $G$ | $-2mg\,\mathbf j_0$ | applied |
| Knob on the bar | $B$ | $K$ | $N_K\,\mathbf i_1 = N_K(\cos\varphi\,\mathbf i_0 + \sin\varphi\,\mathbf j_0)$ | constraint |
| Force on $A$ | $B$ | $A$ | $\mathbf F_A = -k\,x_0^A\,\mathbf i_0 = -k\left(R\cos\theta - L\sin\varphi\right)\mathbf i_0$ | applied |

> [!derivation] Part (d): moments of the loads on the bar about G and on the disk about O
> **Law:** moment of a force about a point; vector products expanded along the first row
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 1.37
>
> The arms from $G$ along the bar are minus $L/2$ to $C$, the difference of $s$ and $L/2$ to $K$, and $L/2$ to $A$, all along $\mathbf j_1$; the arm from $O$ to $C$ is $R\,\mathbf i_2$. The weights act at $G$ and at $O$ and have no moment about those points.
>
> $$\begin{aligned}
> -\frac L2\,\mathbf j_1\times\mathbf R_C &= \frac L2\begin{vmatrix} \mathbf i_0 & \mathbf j_0 & \mathbf k_0 \cr \sin\varphi & -\cos\varphi & 0 \cr X & Y & 0 \end{vmatrix} = \frac L2\left(X\cos\varphi + Y\sin\varphi\right)\mathbf k_0 \quad &\text{(minus $\mathbf j_1$ in $\mathcal B_0$; expand along the first row)} \\
> \left(s - \frac L2\right)\mathbf j_1\times N_K\,\mathbf i_1 &= -\left(s - \frac L2\right)N_K\,\mathbf k_0 \quad &\text{($\mathbf j_1\times\mathbf i_1 = -\mathbf k_0$)} \\
> \frac L2\,\mathbf j_1\times\left(-k\,x_0^A\,\mathbf i_0\right) &= \frac L2\begin{vmatrix} \mathbf i_0 & \mathbf j_0 & \mathbf k_0 \cr -\sin\varphi & \cos\varphi & 0 \cr -k\,x_0^A & 0 & 0 \end{vmatrix} = \frac{kL}{2}\,x_0^A\cos\varphi\,\mathbf k_0 \quad &\text{(expand along the first row)} \\
> R\,\mathbf i_2\times\left(-\mathbf R_C\right) &= -R\begin{vmatrix} \mathbf i_0 & \mathbf j_0 & \mathbf k_0 \cr \cos\theta & \sin\theta & 0 \cr X & Y & 0 \end{vmatrix} = R\left(X\sin\theta - Y\cos\theta\right)\mathbf k_0 \quad &\text{(expand along the first row)}
> \end{aligned}$$
>
> $$\boxed{M_G^B = \frac L2\left(X\cos\varphi + Y\sin\varphi\right) - \left(s - \frac L2\right)N_K + \frac{kL}{2}\left(R\cos\theta - L\sin\varphi\right)\cos\varphi, \qquad M_O^D = R\left(X\sin\theta - Y\cos\theta\right)}$$
>
> **Units:** N m in every term
> **Meaning:** the components along $\mathbf k_0$ of the moments that enter the two moment equations below. When $A$ is on the left of the axis (negative abscissa) and the cosine of $\varphi$ is positive, the moment of the pull on $A$ is negative, a clockwise turn: the force then points towards plus $\mathbf i_0$ and acts above $G$, so it tips the upper end of the bar back towards the axis.

> [!derivation] Part (d): equations of the bar and of the disk
> **Law:** Newton's second law for the centre of mass; moment equation about the centre of mass (bar) and about a fixed point (disk)
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.9; Notes.pdf, Eq. 13.10
>
> For the bar the pole is its centre of mass $G$, so the term in the velocity of the pole vanishes; for the disk the pole $O$ is fixed and is also its centre of mass, so its acceleration and the pole term are zero. Both angular momenta lie along the fixed $\mathbf k_0$.
>
> $$\begin{aligned}
> 2m\,\mathbf a_0^G &= \mathbf R_C + N_K\,\mathbf i_1 - 2mg\,\mathbf j_0 - k\,x_0^A\,\mathbf i_0 \quad &\text{(Eq. 12.8 for the bar)} \\
> \frac{mL^2}{6}\,\ddot\varphi &= M_G^B \quad &\text{(Eq. 12.13 about $G$)} \\
> \frac{mR^2}{2}\,\ddot\theta &= M_O^D \quad &\text{(Eq. 12.13 about the fixed point $O$)} \\
> \mathbf 0 &= \mathbf R_O - \mathbf R_C - mg\,\mathbf j_0 \quad &\text{(Eq. 12.8 for the disk; $O$ at rest)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} 2m\,\mathbf a_0^G\cdot\mathbf i_0 = X + N_K\cos\varphi - k\left(R\cos\theta - L\sin\varphi\right), \qquad 2m\,\mathbf a_0^G\cdot\mathbf j_0 = Y + N_K\sin\varphi - 2mg \\ \frac{mL^2}{6}\,\ddot\varphi = \frac L2\left(X\cos\varphi + Y\sin\varphi\right) - \left(s - \frac L2\right)N_K + \frac{kL}{2}\left(R\cos\theta - L\sin\varphi\right)\cos\varphi \\ \frac{mR^2}{2}\,\ddot\theta = R\left(X\sin\theta - Y\cos\theta\right), \qquad \mathbf R_O = X\,\mathbf i_0 + \left(Y + mg\right)\mathbf j_0 \end{gathered}}$$
>
> **Units:** N in the force equations; N m in the moment equations
> **Meaning:** six scalar equations for six unknowns: the second rate of $\theta$ (those of $\varphi$ and the acceleration of $G$ follow from it by parts (b) and (c)), the two components of $\mathbf R_C$, the knob force and the two components of $\mathbf R_O$. Part (f) avoids solving them by an energy argument.

> [!derivation] Part (f): power of the reactions and of the force on A
> **Law:** power of a force on a body point; ideal pins; frictionless sliding contact; potential of a force proportional to a distance
> **Source:** Notes.pdf, Eq. 12.29; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 9.3
>
> The bar point at $K$ (call it $K(B)$) is at the distance $s$ from $C$ along $\mathbf j_1$; its velocity follows from the bar field. The first derivative of the geometric relation (part (b)) is used in the last step.
>
> $$\begin{aligned}
> \dot W^{O} &= \mathbf R_O\cdot\mathbf v_0^O = \mathbf R_O\cdot\mathbf 0 = 0 \quad &\text{(pin at a fixed point)} \\
> \dot W^{C} &= \mathbf R_C\cdot\mathbf v_0^{C(B)} - \mathbf R_C\cdot\mathbf v_0^{C(D)} = \mathbf R_C\cdot\left(R\dot\theta\,\mathbf j_2 - R\dot\theta\,\mathbf j_2\right) = 0 \quad &\text{(pair at the pin; same velocity of $C$ on both bodies)} \\
> \mathbf v_0^{K(B)} &= \mathbf v_0^C + \dot\varphi\,\mathbf k_0\times s\,\mathbf j_1 = R\dot\theta\,\mathbf j_2 - s\dot\varphi\,\mathbf i_1 \quad &\text{(Eq. 9.3 from $C$)} \\
> \dot W^{K} &= N_K\,\mathbf i_1\cdot\mathbf v_0^{K(B)} = N_K\left(R\dot\theta\sin\left(\varphi - \theta\right) - s\dot\varphi\right) = N_K\left(s\dot\varphi - s\dot\varphi\right) = 0 \quad &\text{($\mathbf j_2\cdot\mathbf i_1$ from part (e); rate of $\varphi$ from part (b))} \\
> \dot W^{A} &= -k\,x_0^A\,\mathbf i_0\cdot\mathbf v_0^A = -k\,x_0^A\,\dot x_0^A = -\frac{d}{dt}\left(\frac k2\left(x_0^A\right)^2\right) \quad &\text{(first component of the velocity of $A$; chain rule)} \\
> \dot W^{g} &= -2mg\,\mathbf j_0\cdot\mathbf v_0^G - mg\,\mathbf j_0\cdot\mathbf 0 = -\frac{d}{dt}\left(2mg\,y_0^G\right) \quad &\text{(Eq. 12.34; disk weight at the fixed point $O$)}
> \end{aligned}$$
>
> $$\boxed{V = 2mg\left(R\sin\theta + \frac L2\cos\varphi\right) + \frac k2\left(R\cos\theta - L\sin\varphi\right)^2, \qquad \dot W^{O} = \dot W^{C} = \dot W^{K} = 0}$$
>
> **Units:** W in the powers; J in $V$
> **Meaning:** the knob does no work although the bar slides over it, because the bar point at $K$ moves along the groove and the knob force is normal to it; the rest of the reactions act at points with no relative motion.

> [!derivation] Part (f): equation of motion free of unknown reactions
> **Law:** energy theorem with workless constraints; initial conditions; Barrow's rule
> **Source:** Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 12.33
>
> Initial values: $\theta_0$ is zero and the rate of $\theta$ is zero. The first derivative of part (b) gives the initial rate of $\varphi$; the relation of part (b) with $\theta$ zero gives $\varphi_0$, with the hypotenuse $s_0$ equal to the square root of the sum of the squares of $R$ and $h$.
>
> $$\begin{aligned}
> \dot\varphi_0 &= \frac{R\left(R - h\sin 0\right)}{R^2 + h^2 - 2Rh\sin 0}\,\dot\theta_0 = \frac{R^2}{R^2 + h^2}\cdot 0 = 0 \quad &\text{(first rate of part (b) at the initial instant)} \\
> \sin\varphi_0 &= \frac{R}{\sqrt{R^2 + h^2}}, \qquad \cos\varphi_0 = \frac{h}{\sqrt{R^2 + h^2}} \quad &\text{(part (b) with $\theta$ zero)} \\
> \frac{d}{dt}\left(T^D + T^B + V\right) &= \dot W^{O} + \dot W^{C} + \dot W^{K} = 0 \quad &\text{(Eq. 12.29 summed over both bodies; previous box)} \\
> \left[T^D + T^B + V\right]_0^t &= 0 \;\Rightarrow\; T^D + T^B + V = \left(T^D + T^B + V\right)\big|_{t = 0} \quad &\text{(integrate from 0 to $t$; Barrow's rule)} \\
> \left(T^D + T^B + V\right)\big|_{t = 0} &= 0 + 2mg\,\frac L2\cdot\frac{h}{\sqrt{R^2 + h^2}} + \frac k2\left(R - \frac{LR}{\sqrt{R^2 + h^2}}\right)^2 \quad &\text{(zero rates; sine of 0 is 0, cosine of 0 is 1)}
> \end{aligned}$$
>
> $$\boxed{\frac54\,mR^2\dot\theta^2 + \frac{mL^2}{3}\,\dot\varphi^2 - mRL\,\dot\theta\dot\varphi\sin(\varphi - \theta) + 2mgR\sin\theta + mgL\cos\varphi + \frac k2\left(R\cos\theta - L\sin\varphi\right)^2 = \frac{mgLh}{\sqrt{R^2 + h^2}} + \frac{kR^2}{2}\left(1 - \frac{L}{\sqrt{R^2 + h^2}}\right)^2}$$
>
> **Units:** J in every term
> **Meaning:** one equation in $\theta$, $\varphi$ and their rates, with no reaction in it; with the relation of part (b) and its first derivative it becomes a first order equation in $\theta$ alone, which can be separated and integrated.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Degrees of freedom | One ($\theta$): six planar coordinates minus two pins (two equations each) minus the knob (one) |
| (b) Relation and rates | $\tan\varphi = R\cos\theta/(h - R\sin\theta)$; $\dot\varphi = \dfrac{R(R - h\sin\theta)}{R^2 + h^2 - 2Rh\sin\theta}\dot\theta$; $\ddot\varphi = \dfrac{R(R - h\sin\theta)}{R^2 + h^2 - 2Rh\sin\theta}\ddot\theta + \dfrac{Rh(R^2 - h^2)\cos\theta}{(R^2 + h^2 - 2Rh\sin\theta)^2}\dot\theta^2$ |
| (c) Kinematics of $A$ and $G$ | $\mathbf r_0^A = (R\cos\theta - L\sin\varphi)\,\mathbf i_0 + (R\sin\theta + L\cos\varphi)\,\mathbf j_0$; $\mathbf v_0^A = R\dot\theta\,\mathbf j_2 - L\dot\varphi\,\mathbf i_1$; $\mathbf a_0^A = R\ddot\theta\,\mathbf j_2 - R\dot\theta^2\,\mathbf i_2 - L\ddot\varphi\,\mathbf i_1 - L\dot\varphi^2\,\mathbf j_1$; the same for $G$ with $L/2$ in place of $L$; $\mathbf i_2 = \cos\theta\,\mathbf i_0 + \sin\theta\,\mathbf j_0$, $\mathbf j_2 = -\sin\theta\,\mathbf i_0 + \cos\theta\,\mathbf j_0$, $\mathbf i_1 = \cos\varphi\,\mathbf i_0 + \sin\varphi\,\mathbf j_0$, $\mathbf j_1 = -\sin\varphi\,\mathbf i_0 + \cos\varphi\,\mathbf j_0$ |
| (d) Forces | Disk: $-mg\,\mathbf j_0$ and $\mathbf R_O$ at $O$, $-\mathbf R_C$ at $C$. Bar: $\mathbf R_C$ at $C$, $-2mg\,\mathbf j_0$ at $G$, $N_K\,\mathbf i_1$ at $K$, $\mathbf F_A = -k(R\cos\theta - L\sin\varphi)\,\mathbf i_0$ at $A$; six equations of the bar and the disk in the boxes above |
| (e) Kinetic energies | $T^D = \tfrac{mR^2}{4}\dot\theta^2$; $T^B = mR^2\dot\theta^2 + \tfrac{mL^2}{3}\dot\varphi^2 - mRL\dot\theta\dot\varphi\sin(\varphi - \theta)$ |
| (f) Equation free of unknowns | $\tfrac54 mR^2\dot\theta^2 + \tfrac{mL^2}{3}\dot\varphi^2 - mRL\dot\theta\dot\varphi\sin(\varphi - \theta) + 2mgR\sin\theta + mgL\cos\varphi + \tfrac k2(R\cos\theta - L\sin\varphi)^2 = \tfrac{mgLh}{\sqrt{R^2 + h^2}} + \tfrac{kR^2}{2}\left(1 - \tfrac{L}{\sqrt{R^2 + h^2}}\right)^2$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked).

**Limiting cases and consistency:**

* **Bar tangent to the disk.** Where the sine of $\theta$ equals $R/h$, part (b) gives a zero rate of $\varphi$: the bar is then tangent to the disk at $C$ (shown in the Meaning line of part (b)), so $C$ moves along the line of the bar and the bar slides over the knob without turning. In the same configuration $\varphi$ equals $\theta$ and the cross term of part (e) vanishes, consistently.
* **Bar vertical.** With $\theta$ equal to $\pi/2$, $C$ is right below $K$ and part (b) gives $\varphi$ zero, with the distance $s$ equal to the difference of $h$ and $R$.
* **No pull on A.** With $k$ zero the spring terms disappear on both sides of part (f); the force on $A$ enters only through its potential, as the power box shows.
* **Dimensions.** Every term of the energy equation is an energy: $mR^2$ times a squared rate, $mgR$, and $k$ times a squared length.

> [!example] Interactive simulator
> sim: {"archetype": "rb-inertia-principal", "title": "Disk turning about O and driving the bar over the knob (RB-29)", "intro": "Sample values: m = 1 kg, R = 1 m, h = 2 m, L = 4 m, k = 2 N/m, g = 9.81 m/s². The default is the initial state of part (f): θ0 = 0, at rest, with C on the axis x0. The view is the plane of the wall, k0 out of the paper. The archetype turns the axes of a body: the circle is the disk D, its centre O is labelled G, and the rotated axes x′ and y′ are i2 (along OC) and j2, turned by θ, with the matrix of that change of basis on the right. The bar is the blue arrow from C to its end A; the orange arrow marks the knob K, at the height h on Oy0, pointing along i1, the direction of its reaction; the pink arrow is F_A (scaled by 0.25). The principal axes I, II, III and the tensor readouts of the archetype belong to the disk alone and are not used.", "params": {"shape": "disk", "R": 1.0, "m": 1.0, "axis": "z", "extent": 4.6, "h": 2.0, "L": 4.0, "k": 2.0, "g": 9.81}, "view": "top", "defaults": {"alpha": 0}, "sliders": {"alpha": {"label": "Angle θ of OC (as α)", "min": -60, "max": 60}}, "readouts": [{"label": "(b) φ = arctan(R cos θ / (h − R sin θ))", "expr": "deg(atan(R*cos(alpha)/(h - R*sin(alpha))))", "unit": "deg", "digits": 2}, {"label": "(b) s = √(R² + h² − 2Rh sin θ)", "expr": "sqrt(R^2 + h^2 - 2*R*h*sin(alpha))", "unit": "m", "digits": 4}, {"label": "(b) φ̇ / θ̇ = R(R − h sin θ) / (R² + h² − 2Rh sin θ)", "expr": "(R*(R - h*sin(alpha))/(R^2 + h^2 - 2*R*h*sin(alpha)))", "unit": "", "digits": 4}, {"label": "(c) x_A = R cos θ − L sin φ", "expr": "R*cos(alpha) - L*sin(atan(R*cos(alpha)/(h - R*sin(alpha))))", "unit": "m", "digits": 4}, {"label": "(c) y_A = R sin θ + L cos φ", "expr": "R*sin(alpha) + L*cos(atan(R*cos(alpha)/(h - R*sin(alpha))))", "unit": "m", "digits": 4}, {"label": "(c) x_G = R cos θ − (L/2) sin φ", "expr": "R*cos(alpha) - L/2*sin(atan(R*cos(alpha)/(h - R*sin(alpha))))", "unit": "m", "digits": 4}, {"label": "(c) y_G = R sin θ + (L/2) cos φ", "expr": "R*sin(alpha) + L/2*cos(atan(R*cos(alpha)/(h - R*sin(alpha))))", "unit": "m", "digits": 4}, {"label": "I_O^D = m R²/2", "expr": "m*R^2/2", "unit": "kg m²", "digits": 4}, {"label": "I_G^B = m L²/6", "expr": "m*L^2/6", "unit": "kg m²", "digits": 4}, {"label": "(d) F_A · i0 = −k (R cos θ − L sin φ)", "expr": "-k*(R*cos(alpha) - L*sin(atan(R*cos(alpha)/(h - R*sin(alpha)))))", "unit": "N", "digits": 4}, {"label": "V = 2mg(R sin θ + (L/2) cos φ) + (k/2)(R cos θ − L sin φ)²", "expr": "(2*m*g*(R*sin(alpha) + L/2*cos(atan(R*cos(alpha)/(h - R*sin(alpha))))) + k/2*(R*cos(alpha) - L*sin(atan(R*cos(alpha)/(h - R*sin(alpha)))))^2)", "unit": "J", "digits": 4}, {"label": "(f) Right-hand side, the value of V at θ0 = 0", "expr": "(m*g*L*h/sqrt(R^2 + h^2) + k*R^2/2*(1 - L/sqrt(R^2 + h^2))^2)", "unit": "J", "digits": 4}, {"label": "(f) |θ̇| from the energy equation, released at rest at θ0 = 0", "expr": "sqrt(max(0, ((m*g*L*h/sqrt(R^2 + h^2) + k*R^2/2*(1 - L/sqrt(R^2 + h^2))^2) - (2*m*g*(R*sin(alpha) + L/2*cos(atan(R*cos(alpha)/(h - R*sin(alpha))))) + k/2*(R*cos(alpha) - L*sin(atan(R*cos(alpha)/(h - R*sin(alpha)))))^2))/(5/4*m*R^2 + m*L^2/3*(R*(R - h*sin(alpha))/(R^2 + h^2 - 2*R*h*sin(alpha)))^2 - m*R*L*(R*(R - h*sin(alpha))/(R^2 + h^2 - 2*R*h*sin(alpha)))*sin(atan(R*cos(alpha)/(h - R*sin(alpha))) - alpha))))", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "A", "at": ["R*cos(alpha)", "R*sin(alpha)", "0"], "comp": ["-L*sin(atan(R*cos(alpha)/(h - R*sin(alpha))))", "L*cos(atan(R*cos(alpha)/(h - R*sin(alpha))))", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "K", "at": ["0", "h", "0"], "comp": ["0.5*cos(atan(R*cos(alpha)/(h - R*sin(alpha))))", "0.5*sin(atan(R*cos(alpha)/(h - R*sin(alpha))))", "0"], "scale": 1, "cls": "m3-acc"}, {"label": "F_A", "at": ["R*cos(alpha) - L*sin(atan(R*cos(alpha)/(h - R*sin(alpha))))", "R*sin(alpha) + L*cos(atan(R*cos(alpha)/(h - R*sin(alpha))))", "0"], "comp": ["-k*(R*cos(alpha) - L*sin(atan(R*cos(alpha)/(h - R*sin(alpha)))))", "0", "0"], "scale": 0.25, "cls": "m3-w"}]}

---

