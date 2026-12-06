---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-26
title: "Problem RB-26: Unbalanced planetary bearings"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-26: Unbalanced planetary bearings"
heading_solution: "Problem RB-26: Unbalanced planetary bearings"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-26: Unbalanced planetary bearings

## Statement

A heavy disk of radius $d$ and mass $2m$ is allowed to rotate inside a circular cavity thanks to three heavy cylindrical bearings with center at $A$, $B$, and $C$, each with a radius $d/4$ and mass $m$, as shown in the figure. The disk-bearing contacts and bearing-cavity contacts allow rolling but no slipping. We define the inertial reference frame $Oxy$ fixed to the cavity. We denote $\theta$ the angular position of $A$ with respect to $Ox$. Initially, $\theta_0 = 0$ and all points of the system have zero velocity.

![[attachments/EM/T8-RB26-figure.png]]
*Figure: Disk of radius $d$ inside a circular cavity, with three bearings $A$, $B$ and $C$ of radius $d/4$, the angle $\theta$ of $A$ from $Ox$, the two $45^\circ$ angles and the gravity $\boldsymbol g$ Source: Problems.pdf, p. 56.*

* **(a)** Discuss the number of degrees of freedom of the system and choose a set of independent parameter(s) to specify its state at any instant of time.
* **(b)** Express the linear velocity of the center of each bearing, and the angular velocity of the disk and the bearings, as a function of your chosen set of parameter(s) and its/their derivatives in a generic instant of time.
* **(c)** Write down the position of the center of mass of the system as a function of your chosen set of parameter(s) in a generic instant of time.
* **(d)** Compute the kinetic energy of each body in the system in a generic instant of time.
* **(e)** Reduce the motion of the system to quadratures (i.e.,integrals) [sic].
* **(f)** Find the equilibrium positions of the system and discuss their stability.
* **(g)** If there are any stable equilibrium positions, compute the angular frequency of the oscillations of the system about it/them, if only very small deviations from equilibrium are allowed.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** four rigid bodies moving in the vertical plane $Oxy$. The disk $D$, homogeneous, of radius $d$ and mass $2m$; the three bearings $A$, $B$, $C$, homogeneous cylinders of radius $d/4$ and mass $m$ each (each body is named after its centre). The cavity is a fixed circle of radius $3d/2$ (read from the figure: the gap between the disk and the cavity is one bearing diameter, so the cavity radius is the sum of $d$ and twice $d/4$). Every contact disk-bearing and bearing-cavity rolls without slipping.
* **Fixed frame:** $S_0\{O; \mathcal B_0\}$ attached to the cavity, $O$ its centre, $\mathbf i$ along $Ox$ (to the right), $\mathbf j$ along $Oy$ (up), $\mathbf k$ out of the paper (⊙). Gravity is $-g\,\mathbf j$.
* **Angles:** $\theta$, angle of $\overrightarrow{OA}$ measured from $Ox$, counterclockwise about $\mathbf k$ (read from the arc of the figure). The two $45^\circ$ arcs of the figure are read as: $\overrightarrow{OB}$ and $\overrightarrow{OC}$ lie $45^\circ$ on either side of the prolongation of $\overrightarrow{AO}$ beyond $O$, so the polar angles of $B$ and $C$ are $\theta + 3\pi/4$ and $\theta + 5\pi/4$. Exchanging the labels $B$ and $C$ would change nothing below, since only the sum of their unit vectors enters.
* **Auxiliary bases:** for each bearing, the polar basis $\{\mathbf e_r(\alpha), \mathbf e_\theta(\alpha), \mathbf k\}$ attached to its centre line, with $\alpha$ the polar angle of that bearing.
* **Spin angles:** $\varphi_D$ for the disk and $\varphi_A$, $\varphi_B$, $\varphi_C$ for the bearings, all measured counterclockwise about $\mathbf k$, with rates $\omega_D$, $\omega_A$, $\omega_B$, $\omega_C$.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Radius of the disk | $d$ | m |
| Mass of the disk | $2m$ | kg |
| Radius of each bearing | $d/4$ | m |
| Mass of each bearing | $m$ | kg |
| Radius of the cavity (read from the figure) | $3d/2$ | m |
| Gravity | $-g\,\mathbf j$ | m/s$^2$ |
| Initial state | $\theta_0 = 0$, everything at rest | rad, - |

#### Part (a): degrees of freedom

> [!derivation] Part (a): count of the degrees of freedom
> **Law:** three coordinates per body in planar motion; no-penetration and no-slip conditions at each contact
> **Source:** Notes.pdf, Sec. 13.1; Notes.pdf, Eq. 13.1; Notes.pdf, Eq. 13.2; Notes.pdf, Sec. 13.4
>
> Position constraints first. The centre of a bearing touching the cavity lies at the distance from $O$ equal to the cavity radius minus the bearing radius; touching the disk, it lies at the distance from the disk centre $O'$ equal to the disk radius plus the bearing radius. The three centres are on a circle about $O$ and on a circle about $O'$ of the same radius; a circle through three points that do not lie on one line is unique, so $O'$ coincides with $O$ (the three bearings are not on one line: their polar angles differ by $3\pi/4$, $\pi/2$ and $3\pi/4$).
>
> $$\begin{aligned}
> |\overrightarrow{OA}| &= \frac{3d}{2} - \frac d4 = \frac{5d}{4}, \qquad |\overrightarrow{O'A}| = d + \frac d4 = \frac{5d}{4} \quad &\text{(contact of $A$ with the cavity and with the disk)} \\
> O' &\equiv O \quad &\text{(three such points fix the centre of the circle)} \\
> n_{\mathrm{planar}} &= 12 \quad &\text{(disk and three bearings, three planar coordinates each)} \\
> n_{\mathrm{no\text{-}penetration}} &= 6 - 1 = 5 \quad &\text{(six contact conditions, but the centre of the circle through three points needs only two equations for the two coordinates of $O'$, so one condition repeats the others)} \\
> n_q &= \underbrace{1}_{\varphi_D} + \underbrace{3}_{\theta_A, \theta_B, \theta_C} + \underbrace{3}_{\varphi_A, \varphi_B, \varphi_C} = 12 - 5 = 7 \quad &\text{(coordinates left after the position constraints)} \\
> n_{\mathrm{dof}} &= 7 - 3\cdot 2 = 1 \quad &\text{(two independent no-slip conditions per bearing, Eq. 13.2)}
> \end{aligned}$$
>
> $$\boxed{n_{\mathrm{dof}} = 1, \qquad \text{coordinate: } \theta}$$
>
> **Units:** dimensionless counts
> **Meaning:** the whole train moves as one mechanism: the next box shows that the four rates are fixed multiples of the rate of $\theta$, and that the three bearings keep their angular spacing, so $\theta$ alone gives the configuration.

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb26-polar-basis.svg]]

> [!derivation] Polar basis of a bearing: rotation by alpha about k
> **Law:** simple rotation about the third axis; right-hand rule; Poisson's formula
> **Source:** Notes.pdf, Eq. 9.16; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 12]
>
> View of the plane $Oxy$ with $\mathbf k$ out of the paper (⊙): a positive $\alpha$ turns counterclockwise. $\mathbf e_r$ is $\mathbf i$ turned by $\alpha$: hypotenuse 1, adjacent leg along $\mathbf i$ (cosine of $\alpha$), opposite leg along $\mathbf j$ (sine). $\mathbf e_\theta$ is $\mathbf j$ turned by $\alpha$: adjacent leg along $\mathbf j$ (cosine); the counterclockwise turn carries the tip of $\mathbf j$ to the left, towards minus $\mathbf i$, which is the minus sign of the opposite leg (sine). For the bearing $A$ the angle is $\theta$; for $B$ and $C$ it is $\theta$ plus a constant, and its rate is the rate of $\theta$ as soon as the constant spacing of the bearings is shown in the box of part (b) below.
>
> $$\begin{aligned}
> \mathbf e_r(\alpha) &= \cos\alpha\,\mathbf i + \sin\alpha\,\mathbf j, \qquad \mathbf e_\theta(\alpha) = -\sin\alpha\,\mathbf i + \cos\alpha\,\mathbf j \quad &\text{(legs of the two triangles)} \\
> [{}_0R_\alpha] &= \begin{bmatrix} \cos\alpha & -\sin\alpha & 0 \cr \sin\alpha & \cos\alpha & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf e_r$, $\mathbf e_\theta$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_\alpha] &= 1\cdot\left(\cos^2\alpha + \sin^2\alpha\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_\alpha][{}_0R_\alpha]^T &= \begin{bmatrix} \cos^2\alpha + \sin^2\alpha & \cos\alpha\sin\alpha - \sin\alpha\cos\alpha & 0 \cr \sin\alpha\cos\alpha - \cos\alpha\sin\alpha & \sin^2\alpha + \cos^2\alpha & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \dot{\mathbf e}_r &= \dot\theta\,\mathbf k\times\mathbf e_r = \dot\theta\,\mathbf e_\theta, \qquad \dot{\mathbf e}_\theta = \dot\theta\,\mathbf k\times\mathbf e_\theta = -\dot\theta\,\mathbf e_r \quad &\text{(Poisson; rate of $\alpha$ equal to the rate of $\theta$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf e_r(\alpha) = \cos\alpha\,\mathbf i + \sin\alpha\,\mathbf j, \quad \mathbf e_\theta(\alpha) = -\sin\alpha\,\mathbf i + \cos\alpha\,\mathbf j, \quad \dot{\mathbf e}_r = \dot\theta\,\mathbf e_\theta, \quad \dot{\mathbf e}_\theta = -\dot\theta\,\mathbf e_r}$$
>
> **Units:** dimensionless; $[\mathrm{T^{-1}}]$ in the derivatives
> **Meaning:** $\mathbf e_r$ points from $O$ to the centre of the bearing and $\mathbf e_\theta$ along its direction of travel for a growing $\theta$.

![[attachments/EM-SOL/rb26-rolling.svg]]

> [!derivation] Part (b): rolling of a bearing on the cavity and on the disk
> **Law:** velocity field of a rigid body; rolling without slipping on a fixed body and between two moving bodies
> **Source:** Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 13.2; Notes.pdf, Eq. 13.5; [Lecture 10, Slide 11]
>
> Take the bearing $A$, of polar angle $\theta$, centre at the distance $5d/4$ from $O$. Its contact $Q_A$ with the cavity is at the distance $3d/2$ from $O$ (outer side, a bearing radius further along $\mathbf e_r$), and its contact $P_A$ with the disk is at the distance $d$ (inner side, a bearing radius back along $\mathbf e_r$). The cavity is at rest; the disk turns about the fixed point $O$.
>
> $$\begin{aligned}
> \mathbf r_0^A &= \frac{5d}{4}\,\mathbf e_r \quad &\text{(position of the centre)} \\
> \mathbf v_0^A &= \frac{5d}{4}\,\dot{\mathbf e}_r = \frac{5d}{4}\,\dot\theta\,\mathbf e_\theta \quad &\text{(derivative; $d$ constant; Poisson)} \\
> \mathbf v_0^{Q_A(A)} &= \mathbf v_0^A + \omega_A\,\mathbf k\times\frac d4\,\mathbf e_r = \left(\frac{5d}{4}\dot\theta + \frac d4\,\omega_A\right)\mathbf e_\theta \quad &\text{(Eq. 9.3 from $A$ to $Q_A$; $\mathbf k\times\mathbf e_r = \mathbf e_\theta$)} \\
> \frac{5d}{4}\dot\theta + \frac d4\,\omega_A &= 0 \;\Rightarrow\; \omega_A = -5\dot\theta \quad &\text{(Eq. 13.5: no slip on the fixed cavity)} \\
> \mathbf v_0^{P_A(A)} &= \mathbf v_0^A + \omega_A\,\mathbf k\times\left(-\frac d4\,\mathbf e_r\right) = \left(\frac{5d}{4}\dot\theta + \frac{5d}{4}\dot\theta\right)\mathbf e_\theta = \frac{5d}{2}\,\dot\theta\,\mathbf e_\theta \quad &\text{(Eq. 9.3 from $A$ to $P_A$; value of $\omega_A$)} \\
> \mathbf v_0^{P_A(D)} &= \omega_D\,\mathbf k\times d\,\mathbf e_r = d\,\omega_D\,\mathbf e_\theta \quad &\text{(Eq. 9.3 from the fixed point $O$ of the disk)} \\
> d\,\omega_D &= \frac{5d}{2}\,\dot\theta \;\Rightarrow\; \omega_D = \frac52\,\dot\theta \quad &\text{(Eq. 13.2: equal velocities at $P_A$)}
> \end{aligned}$$
>
> $$\boxed{\omega_A = -5\dot\theta, \qquad \omega_D = \frac52\,\dot\theta, \qquad \mathbf v_0^A = \frac{5d}{4}\,\dot\theta\,\mathbf e_\theta(\theta)}$$
>
> **Units:** $[\mathrm{T^{-1}}]$; $[\mathrm L][\mathrm{T^{-1}}]$
> **Meaning:** for a growing $\theta$ the bearing spins clockwise (negative rate) five times faster than its centre goes round, and the disk turns counterclockwise two and a half times faster than the centre of the bearing.

> [!derivation] Part (b): the other two bearings keep their spacing
> **Law:** the same two no-slip conditions for $B$ and $C$; integration of equal rates; Barrow's rule
> **Source:** Notes.pdf, Eq. 13.2; Notes.pdf, Eq. 13.5; Notes.pdf, Eq. 9.3
>
> Repeat the previous box for $B$ with its own polar angle $\theta_B$ in place of $\theta$: the cavity contact gives a bearing rate equal to minus five times the rate of $\theta_B$, and the disk contact gives the disk rate equal to five halves of the rate of $\theta_B$. The disk is one body, so its rate is the same in both results.
>
> $$\begin{aligned}
> \omega_D &= \frac52\,\dot\theta_B = \frac52\,\dot\theta \;\Rightarrow\; \dot\theta_B = \dot\theta \quad &\text{(disk rate from the contact with $B$ and with $A$)} \\
> \int_0^t\left(\dot\theta_B - \dot\theta\right)dt' &= \left[\theta_B - \theta\right]_0^t = 0 \;\Rightarrow\; \theta_B - \theta = \theta_B(0) - \theta_0 = \frac{3\pi}{4} \quad &\text{(antiderivative; Barrow's rule; initial spacing)} \\
> \theta_C - \theta &= \frac{5\pi}{4}, \qquad \omega_B = \omega_C = -5\dot\theta \quad &\text{(same steps for $C$)} \\
> \mathbf v_0^B &= \frac{5d}{4}\,\dot\theta\,\mathbf e_\theta\!\left(\theta + \frac{3\pi}{4}\right), \qquad \mathbf v_0^C = \frac{5d}{4}\,\dot\theta\,\mathbf e_\theta\!\left(\theta + \frac{5\pi}{4}\right) \quad &\text{(previous box with the angles of $B$ and $C$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf v_0^A = \tfrac{5d}{4}\dot\theta\left(-\sin\theta\,\mathbf i + \cos\theta\,\mathbf j\right), \quad \mathbf v_0^B = \tfrac{5d}{4}\dot\theta\left[-\sin\!\left(\theta + \tfrac{3\pi}{4}\right)\mathbf i + \cos\!\left(\theta + \tfrac{3\pi}{4}\right)\mathbf j\right], \quad \mathbf v_0^C = \tfrac{5d}{4}\dot\theta\left[-\sin\!\left(\theta + \tfrac{5\pi}{4}\right)\mathbf i + \cos\!\left(\theta + \tfrac{5\pi}{4}\right)\mathbf j\right] \\ \boldsymbol\omega_{D0} = \tfrac52\,\dot\theta\,\mathbf k, \qquad \boldsymbol\omega_{A0} = \boldsymbol\omega_{B0} = \boldsymbol\omega_{C0} = -5\dot\theta\,\mathbf k \end{gathered}}$$
>
> **Units:** $[\mathrm L][\mathrm{T^{-1}}]$; $[\mathrm{T^{-1}}]$
> **Meaning:** the three bearings travel round together like the planets of a planetary gear whose carrier would turn with the rate of $\theta$; the cavity is the fixed ring and the disk the sun. The spacing of the figure is kept for ever.

### Center of Mass and Inertia Tensor

> [!derivation] Moment of inertia of a homogeneous cylinder about its axis
> **Law:** moment of inertia as the integral of the squared distance to the axis, in polar coordinates (jacobian $\rho$); centre of mass of a symmetric body
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.6; [Lecture 8, Slide 10]
>
> A homogeneous cylinder (or disk) of mass $M$, radius $a$ and length $\ell$ has density $\rho_m$ equal to $M/(\pi a^2\ell)$. With polar coordinates $\rho$ from 0 to $a$ and $\chi$ from 0 to $2\pi$ in the cross section, and the axial coordinate $\zeta$ from 0 to $\ell$, the element of mass is $\rho_m\,\rho\,d\rho\,d\chi\,d\zeta$ and its distance to the axis is $\rho$.
>
> $$\begin{aligned}
> I_{zz} &= \rho_m\int_0^{\ell}\!\!\int_0^{2\pi}\!\!\int_0^{a}\rho^2\,\rho\,d\rho\,d\chi\,d\zeta = \rho_m\left[\zeta\right]_0^{\ell}\left[\chi\right]_0^{2\pi}\left[\frac{\rho^4}{4}\right]_0^{a} \quad &\text{(separable integrand; antiderivatives)} \\
> &= \rho_m\,\ell\cdot 2\pi\cdot\left(\frac{a^4}{4} - 0\right) = \frac{M}{\pi a^2\ell}\cdot\frac{\pi a^4\ell}{2} = \frac{M a^2}{2} \quad &\text{(Barrow's rule; value of $\rho_m$)} \\
> \int\rho\cos\chi\,dm &= \rho_m\,\ell\left[\frac{\rho^3}{3}\right]_0^{a}\left[\sin\chi\right]_0^{2\pi} = 0 \quad &\text{(first moment along $\mathbf i$: centre of mass on the axis; same with the sine)} \\
> I_D &= \frac{2m\,d^2}{2} = m d^2, \qquad I_b = \frac{m}{2}\left(\frac d4\right)^2 = \frac{m d^2}{32} \quad &\text{(disk: $M$ is $2m$, $a$ is $d$; bearing: $M$ is $m$, $a$ is $d/4$)}
> \end{aligned}$$
>
> $$\boxed{I_D = m d^2 \ \text{(disk about } O\text{)}, \qquad I_b = \frac{m d^2}{32} \ \text{(each bearing about its centre)}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** only the moment about the axis $\mathbf k$ enters a planar motion; the centre of mass of each body is its geometric centre.

> [!derivation] Part (c): centre of mass of the system
> **Law:** centre of mass of a system of bodies
> **Source:** Notes.pdf, Eq. 13.11; Notes.pdf, Eq. 10.6
>
> The disk centre is $O$; the bearing centres are at the distance $5d/4$ along their own radial unit vectors. The two unit vectors of $B$ and $C$ make the angles $\pm\pi/4$ with the prolongation of $\overrightarrow{AO}$, that is with minus $\mathbf e_r(\theta)$; their components normal to it cancel and their components along it add (adjacent leg of each triangle: cosine of $\pi/4$).
>
> $$\begin{aligned}
> 5m\,\mathbf r_0^G &= 2m\,\mathbf 0 + m\,\frac{5d}{4}\left[\mathbf e_r(\theta) + \mathbf e_r\!\left(\theta + \frac{3\pi}{4}\right) + \mathbf e_r\!\left(\theta + \frac{5\pi}{4}\right)\right] \quad &\text{(Eq. 13.11; total mass $5m$)} \\
> \mathbf e_r\!\left(\theta + \frac{3\pi}{4}\right) + \mathbf e_r\!\left(\theta + \frac{5\pi}{4}\right) &= 2\cos\frac{\pi}{4}\left(-\mathbf e_r(\theta)\right) = -\sqrt2\,\mathbf e_r(\theta) \quad &\text{(sum of the two adjacent legs along minus $\mathbf e_r$)} \\
> \mathbf r_0^G &= \frac{d}{4}\left(1 - \sqrt2\right)\mathbf e_r(\theta) \quad &\text{(divide by $5m$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = -\frac{\left(\sqrt2 - 1\right)d}{4}\left(\cos\theta\,\mathbf i + \sin\theta\,\mathbf j\right)}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** the system is unbalanced: $G$ is not at $O$ but on the line $AO$, beyond $O$ on the side opposite to $A$, at a distance of about 0.104 times $d$ (the product of 0.25 and 0.4142). This offset is what makes gravity drive the train.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Part (d): kinetic energy of each body
> **Law:** kinetic energy about a fixed body point (disk); Koenig's theorem about the centre of mass (bearings)
> **Source:** Notes.pdf, Eq. 11.32; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 9]
>
> $$\begin{aligned}
> T^D &= \frac12\,I_D\,\omega_D^2 = \frac12\,m d^2\left(\frac52\,\dot\theta\right)^2 = \frac{25}{8}\,m d^2\dot\theta^2 \quad &\text{(Eq. 11.32; $O$ is a fixed point of the disk)} \\
> T^A &= \frac12\,m\left(v_0^A\right)^2 + \frac12\,I_b\,\omega_A^2 = \frac12\,m\,\frac{25 d^2}{16}\dot\theta^2 + \frac12\,\frac{m d^2}{32}\,25\dot\theta^2 \quad &\text{(Eq. 11.31, Koenig)} \\
> &= \frac{50}{64}\,m d^2\dot\theta^2 + \frac{25}{64}\,m d^2\dot\theta^2 = \frac{75}{64}\,m d^2\dot\theta^2 \quad &\text{(common denominator)} \\
> T^B &= T^C = \frac{75}{64}\,m d^2\dot\theta^2 \quad &\text{(same speed of the centre and same spin rate)} \\
> T &= \frac{200}{64}\,m d^2\dot\theta^2 + 3\cdot\frac{75}{64}\,m d^2\dot\theta^2 = \frac{425}{64}\,m d^2\dot\theta^2 \quad &\text{(sum of the four bodies)}
> \end{aligned}$$
>
> $$\boxed{T^D = \frac{25}{8}\,m d^2\dot\theta^2, \qquad T^A = T^B = T^C = \frac{75}{64}\,m d^2\dot\theta^2, \qquad T = \frac{425}{64}\,m d^2\dot\theta^2}$$
>
> **Units:** $[\mathrm M][\mathrm L^2][\mathrm{T^{-2}}]$, J in every term
> **Meaning:** the disk carries 200 of the 425 parts of the kinetic energy (47.1 %, the ratio 200/425), because its moment of inertia about its axis is by far the largest of the three bodies (the bearings spin faster, but their moments are much smaller); in each bearing two thirds of the energy is translation (50 of 75 parts) and one third spin.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb26-exploded.svg]]

The exploded view separates the disk from the three bearings and the bearings from the cavity. At the contact of bearing $i$ with the cavity (point $Q_i$) the cavity pushes the bearing with a normal force $N_i^c$ along minus $\mathbf e_r$ and a friction force $F_i^c$ along $\mathbf e_\theta$; at the contact with the disk (point $P_i$) the disk pushes the bearing with $N_i^d$ along $\mathbf e_r$ and $F_i^d$ along $\mathbf e_\theta$, and the bearing pushes the disk with the opposite pair (third law of Newton). The friction forces are unknowns (no slip: they are not given by Coulomb's law); the signs are those of the components, to be found.

| Load | Body | Point | Expression | Kind |
| :--- | :--- | :--- | :--- | :--- |
| Weight of the disk | $D$ | $O$ | $-2mg\,\mathbf j$ | applied |
| Contact of bearing $i$ on the disk | $D$ | $P_i$ | $-N_i^d\,\mathbf e_r(\theta_i) - F_i^d\,\mathbf e_\theta(\theta_i)$ | constraint (pair) |
| Weight of bearing $i$ | $i$ | $i$ | $-mg\,\mathbf j$ | applied |
| Cavity on bearing $i$ | $i$ | $Q_i$ | $-N_i^c\,\mathbf e_r(\theta_i) + F_i^c\,\mathbf e_\theta(\theta_i)$ | constraint |
| Disk on bearing $i$ | $i$ | $P_i$ | $N_i^d\,\mathbf e_r(\theta_i) + F_i^d\,\mathbf e_\theta(\theta_i)$ | constraint (pair) |

Here $\theta_i$ is $\theta$, $\theta + 3\pi/4$ or $\theta + 5\pi/4$ for $A$, $B$, $C$.

> [!derivation] Equations of bearing i (force along e_theta, and moment about its centre)
> **Law:** Newton's second law for the centre of mass; moment equation about the centre of mass
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.9; [Lecture 10, Slide 5]
>
> The pole of the moment equation is the centre of mass of the bearing, so the term in the velocity of the pole vanishes (the velocity of the centre crossed with the momentum, which is parallel to it). The normal forces and the weight pass through the centre. The second derivative of the velocity of the centre follows from the Poisson relations of the polar basis.
>
> $$\begin{aligned}
> \mathbf a_0^i &= \frac{5d}{4}\left(\ddot\theta\,\mathbf e_\theta + \dot\theta\,\dot{\mathbf e}_\theta\right) = \frac{5d}{4}\,\ddot\theta\,\mathbf e_\theta - \frac{5d}{4}\,\dot\theta^2\,\mathbf e_r \quad &\text{(product rule; Poisson)} \\
> -mg\,\mathbf j\cdot\mathbf e_\theta(\theta_i) &= -mg\cos\theta_i \quad &\text{(second component of $\mathbf e_\theta$)} \\
> m\,\frac{5d}{4}\,\ddot\theta &= F_i^c + F_i^d - mg\cos\theta_i \quad &\text{(Eq. 12.8 along $\mathbf e_\theta$)} \\
> -m\,\frac{5d}{4}\,\dot\theta^2 &= N_i^d - N_i^c - mg\sin\theta_i \quad &\text{(Eq. 12.8 along $\mathbf e_r$; $-mg\,\mathbf j\cdot\mathbf e_r$ is $-mg\sin\theta_i$)} \\
> \frac d4\,\mathbf e_r\times F_i^c\,\mathbf e_\theta + \left(-\frac d4\,\mathbf e_r\right)\times F_i^d\,\mathbf e_\theta &= \frac d4\left(F_i^c - F_i^d\right)\mathbf k \quad &\text{(moments about the centre; $\mathbf e_r\times\mathbf e_\theta = \mathbf k$)} \\
> I_b\,\dot\omega_i &= \frac{m d^2}{32}\left(-5\ddot\theta\right) = \frac d4\left(F_i^c - F_i^d\right) \quad &\text{(Eq. 12.13 along $\mathbf k$; derivative of the spin rate)}
> \end{aligned}$$
>
> $$\boxed{F_i^c + F_i^d = \frac54\,m d\,\ddot\theta + mg\cos\theta_i, \qquad F_i^c - F_i^d = -\frac58\,m d\,\ddot\theta, \qquad N_i^d - N_i^c = mg\sin\theta_i - \frac54\,m d\,\dot\theta^2}$$
>
> **Units:** N in every term
> **Meaning:** three equations per bearing; the third is the radial component of Eq. 12.8, with the weight component along $\mathbf e_r$ equal to minus $mg$ times the sine of the polar angle. The friction forces are fixed by the tangential and moment equations; the radial equation fixes only the difference of the two normal forces.

> [!derivation] Equations of the disk (moment about the fixed point O, and force)
> **Law:** moment equation about a fixed point; Newton's second law; third law of Newton for the contact pairs
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.10
>
> $O$ is a fixed point of the disk and its centre of mass, so the pole term vanishes and the acceleration of the centre of mass is zero. The disk receives minus the contact pair of each bearing at the point $P_i$, at the distance $d$ along $\mathbf e_r(\theta_i)$.
>
> $$\begin{aligned}
> \sum_i d\,\mathbf e_r\times\left(-N_i^d\,\mathbf e_r - F_i^d\,\mathbf e_\theta\right) &= -d\sum_i F_i^d\,\mathbf k \quad &\text{(moment of the three pairs about $O$)} \\
> I_D\,\dot\omega_D &= m d^2\,\frac52\,\ddot\theta = -d\sum_i F_i^d \quad &\text{(Eq. 12.13 along $\mathbf k$)} \\
> \mathbf 0 &= -2mg\,\mathbf j - \sum_i\left(N_i^d\,\mathbf e_r(\theta_i) + F_i^d\,\mathbf e_\theta(\theta_i)\right) \quad &\text{(Eq. 12.8; $O$ at rest)}
> \end{aligned}$$
>
> $$\boxed{\sum_i F_i^d = -\frac52\,m d\,\ddot\theta, \qquad \sum_i\left(N_i^d\,\mathbf e_r(\theta_i) + F_i^d\,\mathbf e_\theta(\theta_i)\right) = -2mg\,\mathbf j}$$
>
> **Units:** N in every term
> **Meaning:** three equations of the disk. With the nine of the bearings: twelve equations for thirteen unknowns (the second rate of $\theta$, six friction forces, six normal forces). One unknown stays free, as shown in the next box.

> [!derivation] Equation of motion of the system
> **Law:** elimination of the contact forces among the twelve equations
> **Source:** Notes.pdf, Sec. 13.4; Notes.pdf, Eq. 12.13
>
> Sum the boxed tangential equations of the three bearings and their moment equations; the sum of the cosines uses the same two adjacent legs as the centre of mass box.
>
> $$\begin{aligned}
> \sum_i\cos\theta_i &= \cos\theta + \cos\!\left(\theta + \frac{3\pi}{4}\right) + \cos\!\left(\theta + \frac{5\pi}{4}\right) = \left(1 - \sqrt2\right)\cos\theta \quad &\text{(first components of the three $\mathbf e_r$)} \\
> \sum_i F_i^c &= \sum_i F_i^d - \frac{15}{8}\,m d\,\ddot\theta \quad &\text{(sum of the three moment equations)} \\
> \sum_i\left(F_i^c + F_i^d\right) &= 2\sum_i F_i^d - \frac{15}{8}\,m d\,\ddot\theta = -5\,m d\,\ddot\theta - \frac{15}{8}\,m d\,\ddot\theta = -\frac{55}{8}\,m d\,\ddot\theta \quad &\text{(disk moment equation)} \\
> \frac{15}{4}\,m d\,\ddot\theta &= -\frac{55}{8}\,m d\,\ddot\theta + \left(\sqrt2 - 1\right)mg\cos\theta \quad &\text{(sum of the tangential equations)} \\
> \frac{85}{8}\,m d\,\ddot\theta &= \left(\sqrt2 - 1\right)mg\cos\theta \quad &\text{(collect: 30/8 plus 55/8)}
> \end{aligned}$$
>
> $$\boxed{\ddot\theta = \frac{8\left(\sqrt2 - 1\right)}{85}\,\frac gd\,\cos\theta}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]/[\mathrm L] = [\mathrm{T^{-2}}]$
> **Meaning:** with the second rate known, the tangential and moment equations of each bearing give its two friction forces, and the disk moment equation is then satisfied. The normal forces enter only the three radial equations and the two force equations of the disk: five equations for six normal forces, so one of them (a preload with which the bearings are squeezed between disk and cavity, shared among the three bearings in the ratio root two to one to one) stays free. This matches the count of part (a), where one of the six no-penetration conditions repeated the others.

> [!derivation] Part (e): reduction to quadratures
> **Law:** first integral by multiplying by the rate (chain rule); separation of variables; Barrow's rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 12.30
>
> Write $\kappa$ for the positive constant $8(\sqrt2 - 1)/85$. The initial values are zero for $\theta$ and for its rate.
>
> $$\begin{aligned}
> \ddot\theta\,\dot\theta &= \kappa\,\frac gd\,\cos\theta\,\dot\theta \quad &\text{(multiply the equation of motion by the rate)} \\
> \frac{d}{dt}\left(\frac12\,\dot\theta^2\right) &= \frac{d}{dt}\left(\kappa\,\frac gd\,\sin\theta\right) \quad &\text{(equal rates of the two sides)} \\
> \dot\theta\,\ddot\theta &= \kappa\,\frac gd\cos\theta\,\dot\theta \quad &\text{(chain rule: $d(\dot\theta^2/2)/dt = \dot\theta\ddot\theta$ and $d(\sin\theta)/dt = \cos\theta\,\dot\theta$)} \\
> \left[\frac12\,\dot\theta^2 - \kappa\,\frac gd\,\sin\theta\right]_0^t &= 0 \;\Rightarrow\; \frac12\,\dot\theta^2 - \kappa\,\frac gd\,\sin\theta = \frac12\cdot 0^2 - \kappa\,\frac gd\,\sin 0 = 0 \quad &\text{(integrate from 0 to $t$; Barrow's rule; initial rest)} \\
> \frac{425}{64}\,m d^2\dot\theta^2 &= \frac{425}{64}\,m d^2\cdot 2\kappa\,\frac gd\,\sin\theta = \frac{5\left(\sqrt2 - 1\right)}{4}\,m g d\,\sin\theta \quad &\text{(multiply by twice the coefficient of $T$; 425 times 16 over 64 times 85 is 5/4)} \\
> \frac{d\theta}{dt} &= \sqrt{2\kappa\,\frac gd\,\sin\theta} \quad &\text{(positive root: the initial second rate is positive)} \\
> t &= \int_0^{\theta}\frac{d\theta'}{\sqrt{2\kappa\,(g/d)\,\sin\theta'}} \quad &\text{(separate the variables and integrate)}
> \end{aligned}$$
>
> $$\boxed{\frac{425}{64}\,m d^2\dot\theta^2 - \frac{5\left(\sqrt2 - 1\right)}{4}\,m g d\,\sin\theta = 0, \qquad t = \sqrt{\frac{85\,d}{16\left(\sqrt2 - 1\right)g}}\int_0^{\theta}\frac{d\theta'}{\sqrt{\sin\theta'}}}$$
>
> **Units:** J in the first equation; $\sqrt{[\mathrm L]/[\mathrm{L\,T^{-2}}]} = [\mathrm T]$ in the second
> **Meaning:** the first equation is the kinetic energy of part (d) equal to the drop of potential energy of $G$; at the start the rate is zero and the second rate is positive (cosine of zero is 1), so $\theta$ grows. The rate vanishes again where the sine vanishes, at $\theta$ equal to $\pi$: the train swings between 0 and $\pi$. The integrand behaves as the inverse square root of $\theta$ near 0, which is integrable, so the time to leave the start is finite.

#### Equilibrium and small oscillations

> [!derivation] Part (f): equilibrium positions and stability
> **Law:** equilibrium: zero second rate with zero rate; stability from the sign of the restoring term
> **Source:** Notes.pdf, Sec. 14.4; Notes.pdf, Eq. 12.34
>
> At rest the equation of motion requires the right-hand side to vanish. Write a position near an equilibrium $\theta_e$ as $\theta_e$ plus a small $\delta$ and expand the cosine to first order.
>
> $$\begin{aligned}
> \cos\theta_e &= 0 \;\Rightarrow\; \theta_e = \frac{\pi}{2} \ \text{or} \ \theta_e = -\frac{\pi}{2} \quad &\text{(zero second rate at rest)} \\
> \cos\left(\theta_e + \delta\right) &= \cos\theta_e\cos\delta - \sin\theta_e\sin\delta \approx -\sin\theta_e\,\delta \quad &\text{(addition formula; first order in $\delta$)} \\
> \ddot\delta &= -\kappa\,\frac gd\,\sin\theta_e\,\delta \quad &\text{(linearized equation of motion)} \\
> V &= 5mg\,\mathbf j\cdot\mathbf r_0^G = -\frac{5\left(\sqrt2 - 1\right)}{4}\,m g d\,\sin\theta \quad &\text{(Eq. 12.34 with the centre of mass of part (c))}
> \end{aligned}$$
>
> $$\boxed{\theta_e = \frac{\pi}{2}\ \text{(stable)}, \qquad \theta_e = -\frac{\pi}{2}\ \text{(unstable)}}$$
>
> **Units:** rad; $[\mathrm{T^{-2}}]$ in the linearized coefficient; J in $V$
> **Meaning:** at $\theta$ equal to $\pi/2$ the sine is 1 and the linearized equation is a harmonic oscillator (restoring term); at minus $\pi/2$ the sine is minus 1 and the deviation grows exponentially. Equivalently, $G$ (opposite to $A$) is at its lowest point when $A$ is at the top, where the potential has its minimum, and at its highest when $A$ is at the bottom.

> [!derivation] Part (g): angular frequency of the small oscillations
> **Law:** harmonic oscillator
> **Source:** Notes.pdf, Sec. 14.4; Notes.pdf, Eq. 5.6
>
> $$\begin{aligned}
> \ddot\delta + \kappa\,\frac gd\,\delta &= 0 \quad &\text{(previous box with the sine of $\pi/2$ equal to 1)} \\
> \omega_0^2 &= \kappa\,\frac gd = \frac{8\left(\sqrt2 - 1\right)}{85}\,\frac gd \quad &\text{(coefficient of the harmonic oscillator)}
> \end{aligned}$$
>
> $$\boxed{\omega_0 = \sqrt{\frac{8\left(\sqrt2 - 1\right)g}{85\,d}} \approx 0.197\sqrt{\frac gd}}$$
>
> **Units:** $\sqrt{[\mathrm{L\,T^{-2}}]/[\mathrm L]} = [\mathrm{T^{-1}}]$, rad/s
> **Meaning:** the number is the square root of 8 times 0.41421 over 85 (0.038984), that is 0.1974. The train oscillates slowly because the restoring moment comes from a small offset of $G$ while the inertia is that of the whole train with its fast spins.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Degrees of freedom | One; coordinate $\theta$ (the disk centre stays at $O$, and six rolling contacts tie the four rates to $\dot\theta$) |
| (b) Velocities and angular velocities | $\mathbf v_0^A = \tfrac{5d}{4}\dot\theta\,\mathbf e_\theta(\theta)$, $\mathbf v_0^B = \tfrac{5d}{4}\dot\theta\,\mathbf e_\theta(\theta + 3\pi/4)$, $\mathbf v_0^C = \tfrac{5d}{4}\dot\theta\,\mathbf e_\theta(\theta + 5\pi/4)$ with $\mathbf e_\theta(\alpha) = -\sin\alpha\,\mathbf i + \cos\alpha\,\mathbf j$; $\boldsymbol\omega_{D0} = \tfrac52\dot\theta\,\mathbf k$; $\boldsymbol\omega_{A0} = \boldsymbol\omega_{B0} = \boldsymbol\omega_{C0} = -5\dot\theta\,\mathbf k$ |
| (c) Centre of mass | $\mathbf r_0^G = -\tfrac{(\sqrt2 - 1)d}{4}(\cos\theta\,\mathbf i + \sin\theta\,\mathbf j)$ |
| (d) Kinetic energies | $T^D = \tfrac{25}{8}md^2\dot\theta^2$; $T^A = T^B = T^C = \tfrac{75}{64}md^2\dot\theta^2$; total $\tfrac{425}{64}md^2\dot\theta^2$ |
| (e) Quadratures | $\tfrac{425}{64}md^2\dot\theta^2 - \tfrac{5(\sqrt2 - 1)}{4}mgd\sin\theta = 0$; $t = \sqrt{\tfrac{85d}{16(\sqrt2 - 1)g}}\int_0^\theta d\theta'/\sqrt{\sin\theta'}$ |
| (f) Equilibria | $\theta = \pi/2$ stable; $\theta = -\pi/2$ unstable |
| (g) Small oscillations about $\theta = \pi/2$ | $\omega_0 = \sqrt{8(\sqrt2 - 1)g/(85d)} \approx 0.197\sqrt{g/d}$ |

> [!derivation] Check: the energy integral from the power of the loads
> **Law:** power of the contact forces under rolling without slipping; energy theorem; potential of the weights
> **Source:** Notes.pdf, Eq. 12.29; Notes.pdf, Eq. 12.30; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34
>
> Second route to the first boxed equation of part (e), without the twelve equations. At a cavity contact the force acts on a bearing point of zero velocity; at a disk contact the pair acts on two body points with the same velocity, so the powers on the bearing and on the disk cancel.
>
> $$\begin{aligned}
> \dot W^{c}_i &= \left(-N_i^c\,\mathbf e_r + F_i^c\,\mathbf e_\theta\right)\cdot\mathbf v_0^{Q_i(i)} = \left(-N_i^c\,\mathbf e_r + F_i^c\,\mathbf e_\theta\right)\cdot\mathbf 0 = 0 \quad &\text{(no slip on the cavity)} \\
> \dot W^{d}_i &= \left(N_i^d\,\mathbf e_r + F_i^d\,\mathbf e_\theta\right)\cdot\left(\mathbf v_0^{P_i(i)} - \mathbf v_0^{P_i(D)}\right) = 0 \quad &\text{(pair on the bearing and on the disk; equal velocities)} \\
> V &= 2mg\,\mathbf j\cdot\mathbf 0 + mg\,\mathbf j\cdot\left(\mathbf r_0^A + \mathbf r_0^B + \mathbf r_0^C\right) = 5mg\,\mathbf j\cdot\mathbf r_0^G = -\frac{5\left(\sqrt2 - 1\right)}{4}\,m g d\,\sin\theta \quad &\text{(Eq. 12.34; part (c))} \\
> \left[T + V\right]_0^t &= 0 \;\Rightarrow\; \frac{425}{64}\,m d^2\dot\theta^2 - \frac{5\left(\sqrt2 - 1\right)}{4}\,m g d\,\sin\theta = 0 + 0 \quad &\text{(Eq. 12.33 integrated; Barrow's rule; initial rest at zero angle)}
> \end{aligned}$$
>
> $$\boxed{\frac{425}{64}\,m d^2\dot\theta^2 + \frac{5\left(\sqrt2 - 1\right)}{4}\,m g d\left(1 - \sin\theta\right) = \frac{5\left(\sqrt2 - 1\right)}{4}\,m g d}$$
>
> **Units:** J in every term
> **Meaning:** the same integral as part (e), written with the constant on the right as in the key; the rolling contacts do no work, so the energy of the train is the kinetic energy of part (d) plus the potential of its unbalanced centre of mass.

**Check against the official key:** the key (Problems.pdf, pp. 80-81) prints the energy equation with the coefficient 425/64 for the kinetic energy and the potential term five times $mg$ times the factor of the square root of 2 minus 1 over 4 times $d$ times one minus the sine of $\theta$, equal to the same constant; the two equilibria at plus and minus $\pi/2$, the first one stable; and the angular frequency equal to the square root of $8g/(85d)$ times the square root of 2 minus 1. The boxes of parts (d), (e), (f) and (g) and the check box give the same expressions: **match**. The key prints no expressions for parts (a) to (c).

**Limiting cases and consistency:**

* **Balanced train.** If the three bearings were at $120^\circ$ from each other the sum of their unit vectors would vanish, $G$ would sit at $O$ and every position would be an equilibrium; the coefficient of the square root of 2 minus 1 comes only from the spacing of the figure.
* **Carrier at rest.** If the bearing centres were held still (rate of $\theta$ zero), the two no-slip conditions of part (b) would give a zero spin of every bearing and a zero rate of the disk: with the ring fixed, a planetary train cannot turn its sun without moving its planets.
* **Equilibrium position.** At $\theta$ equal to $\pi/2$ the bearing $A$ is at the top and $B$, $C$ are symmetric below, at $45^\circ$ on either side of the downward vertical: the configuration is symmetric about $Oy$, as an equilibrium of a symmetric heavy system should be.
* **Dimensions.** Every term of the equation of motion is an angular acceleration, every term of the energy equation an energy and the frequency is in rad/s.

> [!example] Interactive simulator
> sim: {"archetype": "rb-rolling-contact", "title": "Bearing A rolling inside the cavity (RB-26)", "intro": "Unit values: m = 1 kg, d = 1 m, g = 9.81 m/s². The default is the initial state of the statement: θ0 = 0 (A on the axis Ox), all at rest. The view is the plane Oxy, with O, the centre of the cavity of radius 3d/2, at the origin. The archetype draws one rolling body: the bearing A, of radius d/4, labelled C (its centre) and K (its contact with the cavity); it measures the position angle from the upward vertical, so the slider shows θ − 90°, and its rolling relation turns the bearing by −5θ, as in part (b). The disk D (radius d, centre O) and the bearings B and C are not drawn: the blue arrows go from O to the centres of B and C, and the orange arrow to the centre of mass G of the system (scaled by 4). The rates follow the energy equation of part (e) from rest at θ = 0.", "params": {"surface": "inner", "shape": "disk", "R": 1.5, "r": 0.25, "e": 0, "sdot": 0, "extent": 1.8, "d": 1.0, "m": 1.0, "g": 9.81}, "defaults": {"s": -90}, "sliders": {"s": {"label": "θ − 90° (as position angle θ)", "min": -90, "max": 90}}, "readouts": [{"label": "Angle θ of OA from Ox", "expr": "deg(theta + pi/2)", "unit": "deg", "digits": 1}, {"label": "(c) x_G = −((√2 − 1)d/4) cos θ", "expr": "-(sqrt(2) - 1)*d/4*cos(theta + pi/2)", "unit": "m", "digits": 5}, {"label": "(c) y_G = −((√2 − 1)d/4) sin θ", "expr": "-(sqrt(2) - 1)*d/4*sin(theta + pi/2)", "unit": "m", "digits": 5}, {"label": "I_D = m d² (disk about O)", "expr": "m*d^2", "unit": "kg m²", "digits": 4}, {"label": "I_b = m d²/32 (each bearing)", "expr": "m*d^2/32", "unit": "kg m²", "digits": 5}, {"label": "(e) θ̇ = √(16(√2 − 1) g sin θ / (85 d)), from rest at θ = 0", "expr": "sqrt(16*(sqrt(2) - 1)*g*sin((theta + pi/2))/(85*d))", "unit": "rad/s", "digits": 4}, {"label": "(b) ω_D = (5/2) θ̇", "expr": "2.5*sqrt(16*(sqrt(2) - 1)*g*sin((theta + pi/2))/(85*d))", "unit": "rad/s", "digits": 4}, {"label": "(b) ω_A = ω_B = ω_C = −5 θ̇", "expr": "-5*sqrt(16*(sqrt(2) - 1)*g*sin((theta + pi/2))/(85*d))", "unit": "rad/s", "digits": 4}, {"label": "(b) |v_A| = (5d/4) θ̇", "expr": "5*d/4*sqrt(16*(sqrt(2) - 1)*g*sin((theta + pi/2))/(85*d))", "unit": "m/s", "digits": 4}, {"label": "(d) T = (425/64) m d² θ̇²", "expr": "425/64*m*d^2*sqrt(16*(sqrt(2) - 1)*g*sin((theta + pi/2))/(85*d))^2", "unit": "J", "digits": 4}, {"label": "θ̈ = (8(√2 − 1)/85)(g/d) cos θ", "expr": "8*(sqrt(2) - 1)/85*g/d*cos(theta + pi/2)", "unit": "rad/s²", "digits": 4}, {"label": "(g) ω0 = √(8(√2 − 1) g / (85 d)), about θ = 90°", "expr": "sqrt(8*(sqrt(2) - 1)*g/(85*d))", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "OB", "at": ["0", "0", "0"], "comp": ["5*d/4*cos((theta + pi/2) + 3*pi/4)", "5*d/4*sin((theta + pi/2) + 3*pi/4)", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "OC", "at": ["0", "0", "0"], "comp": ["5*d/4*cos((theta + pi/2) + 5*pi/4)", "5*d/4*sin((theta + pi/2) + 5*pi/4)", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "G", "at": ["0", "0", "0"], "comp": ["-(sqrt(2) - 1)*d/4*cos(theta + pi/2)", "-(sqrt(2) - 1)*d/4*sin(theta + pi/2)", "0"], "scale": 4, "cls": "m3-acc"}]}

---

