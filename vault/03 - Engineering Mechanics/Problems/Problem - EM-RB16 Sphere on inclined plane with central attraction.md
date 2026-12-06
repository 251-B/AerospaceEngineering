---
type: problem
subject: Engineering Mechanics
unit: 8
id: rb-16
title: "Problem RB-16: Sphere on inclined plane with central attraction"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-16: Sphere on inclined plane with central attraction"
heading_solution: "Problem RB-16: Sphere on inclined plane with central attraction"
tags: [engineering-mechanics, problem, topic-8]
---
# Problem RB-16: Sphere on inclined plane with central attraction

## Statement

A homogeneous sphere of mass $m$ and radius $R$, rolls without slipping on a fixed plane. The angle between this plane and the horizontal plane is equal to $\alpha$. The sphere is subject to the action of gravity and an attraction which is directed towards a point of the plane $O$, and it is proportional to the mass of the sphere and the distance to $O$. Analyze the motion of the sphere and compute the reactions on the plane.

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous solid sphere $b$ of mass $m$, radius $R$ and centre $G$, rolling without slipping on a fixed plane inclined at the angle $\alpha$ to the horizontal. Two applied actions: gravity and an attraction towards the point $O$ of the plane, proportional to the mass and to the distance to $O$. The statement gives no figure; the frames below are chosen here.
* **Interpretation of the attraction:** it is read as a field that pulls every mass element towards $O$ with a force per unit mass equal to $-\kappa$ times its position vector from $O$, with $\kappa$ a positive constant in s$^{-2}$. Its resultant on the sphere is then proportional to $m$ and to the distance from $O$ to $G$, as the statement says, and it is computed in the force section.
* **Horizontal frame:** $S_h\{O; \mathbf I, \mathbf j, \mathbf K\}$, with $\mathbf K$ vertical upwards, $\mathbf j$ horizontal and lying in the inclined plane, and $\mathbf I$ horizontal, pointing towards the side where the plane goes down.
* **Fixed frame of the plane:** $S_0\{O; \mathbf i, \mathbf j, \mathbf k\}$, with $\mathbf i$ along the line of maximum slope pointing downhill, $\mathbf j$ the horizontal line of the plane and $\mathbf k$ the normal to the plane, pointing away from it on the side of the sphere. The plane is at rest, so $S_0$ is inertial.
* **Body frame:** any basis fixed to the sphere; it is never needed explicitly, because the inertia tensor of a sphere is the same in every basis (centre of mass section). The rotation of the sphere is described by the components of its angular velocity in $\mathcal B_0$.
* **Coordinates:** the coordinates $x$, $y$ of $G$ along $\mathbf i$ and $\mathbf j$ (its coordinate along $\mathbf k$ is fixed by the contact) and three angles for the orientation (for instance the Euler angles of the course).
* **Degrees of freedom:** a free rigid body has six coordinates. No penetration of the plane (Notes.pdf, Eq. 13.1) fixes the height of $G$ above the plane and leaves five. Rolling without slipping adds two relations among the velocities (Notes.pdf, Eq. 13.5) that cannot be integrated into relations among the coordinates: five coordinates are still needed to place the sphere, but only three velocities are independent.
* **Unknowns of the dynamics:** $x(t)$, $y(t)$, the three components of the angular velocity, the normal reaction $N$ and the two components of the friction force, $F_x$ and $F_y$. Equations: three force components, three moment components and the two rolling conditions.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass of the sphere, homogeneous | $m$ | kg |
| Radius | $R$ | m |
| Inclination of the plane | $\alpha$ | rad |
| Constant of the attraction (force per unit mass and unit distance) | $\kappa$ | s$^{-2}$ |
| Gravity | $g$, along $-\mathbf K$ | m/s$^2$ |
| Contact | rolling without slipping (friction as large as needed) | - |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb16-rot-alpha.svg]]

> [!derivation] Basis of the plane: rotation by alpha about j
> **Law:** simple rotation about the second axis, positive by the right-hand rule
> **Source:** Notes.pdf, Sec. 9.2; Notes.pdf, Eq. 9.16; [Lecture 7, Slide 12]
>
> View with $\mathbf j$ pointing into the paper (⊗), $\mathbf I$ to the right and $\mathbf K$ up; this view is right-handed because the product of $\mathbf K$ and $\mathbf I$ is $\mathbf j$. The plane is seen edge-on as a line going down to the right at the angle $\alpha$. Seen from the tip of $\mathbf j$ (from behind the paper), a positive rotation about $\mathbf j$ is counterclockwise; seen from the front, as drawn, it is clockwise, and it carries $\mathbf I$ downwards. Triangle of $\mathbf i$: hypotenuse 1 along the downhill line, adjacent leg along $\mathbf I$ (cosine of $\alpha$), opposite leg along minus $\mathbf K$ (sine of $\alpha$): the downhill direction drops. Triangle of $\mathbf k$: hypotenuse 1 along the normal, adjacent leg along $\mathbf K$ (cosine), opposite leg along $\mathbf I$ (sine): the normal leans towards the downhill side.
>
> $$\begin{aligned}
> \mathbf i &= \cos\alpha\,\mathbf I - \sin\alpha\,\mathbf K, \qquad \mathbf k = \sin\alpha\,\mathbf I + \cos\alpha\,\mathbf K \quad &\text{(legs of the two triangles)} \\
> [{}_hR_0] &= \begin{bmatrix} \cos\alpha & 0 & \sin\alpha \cr 0 & 1 & 0 \cr -\sin\alpha & 0 & \cos\alpha \end{bmatrix} \quad &\text{(columns: $\mathbf i$, $\mathbf j$, $\mathbf k$ in $\mathcal B_h$)} \\
> \det[{}_hR_0] &= 1\cdot\left(\cos\alpha\cos\alpha - \sin\alpha\,(-\sin\alpha)\right) = \cos^2\alpha + \sin^2\alpha = 1 \quad &\text{(expand along the second row)} \\
> [{}_hR_0][{}_hR_0]^T &= \begin{bmatrix} \cos^2\alpha + \sin^2\alpha & 0 & -\cos\alpha\sin\alpha + \sin\alpha\cos\alpha \cr 0 & 1 & 0 \cr -\sin\alpha\cos\alpha + \cos\alpha\sin\alpha & 0 & \sin^2\alpha + \cos^2\alpha \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \mathbf K &= -\sin\alpha\,\mathbf i + \cos\alpha\,\mathbf k \quad &\text{(third row of the matrix: the inverse is the transpose)} \\
> m\,\mathbf g &= -mg\,\mathbf K = mg\sin\alpha\,\mathbf i - mg\cos\alpha\,\mathbf k \quad &\text{(weight in $\mathcal B_0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf K = -\sin\alpha\,\mathbf i + \cos\alpha\,\mathbf k, \qquad m\,\mathbf g = mg\sin\alpha\,\mathbf i - mg\cos\alpha\,\mathbf k}$$
>
> **Units:** the matrix is dimensionless; the weight in N
> **Meaning:** the weight splits into a component along the plane, pointing downhill, and a component pressing the sphere against the plane; the basis is constant, so $S_0$ is a fixed frame.

![[attachments/EM-SOL/rb16-plane.svg]]

> [!derivation] Position and velocity of G and rolling without slipping
> **Law:** no penetration and no slip at the contact with a fixed plane; velocity field of the rigid body; vector products by determinants
> **Source:** Notes.pdf, Eq. 13.1; Notes.pdf, Eq. 13.5; Notes.pdf, Eq. 9.3; Notes.pdf, Sec. 13.2
>
> The plane is tangent to the sphere at the contact point $P$, and the normal to a sphere passes through its centre, so $P$ is the foot of the perpendicular from $G$ to the plane, at the distance $R$. Write the angular velocity of the sphere as $\omega_x\,\mathbf i + \omega_y\,\mathbf j + \omega_z\,\mathbf k$.
>
> $$\begin{aligned}
> \mathbf r_0^G &= x\,\mathbf i + y\,\mathbf j + R\,\mathbf k, \qquad \mathbf r_G^P = -R\,\mathbf k \quad &\text{(height $R$ above the plane: no penetration)} \\
> \mathbf v_0^G &= \dot x\,\mathbf i + \dot y\,\mathbf j \quad &\text{(derivative in the fixed basis; $R$ constant)} \\
> \boldsymbol\omega_{b0}\times\mathbf r_G^P &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr \omega_x & \omega_y & \omega_z \cr 0 & 0 & -R \end{vmatrix} = \mathbf i\left(-R\,\omega_y - 0\right) - \mathbf j\left(-R\,\omega_x - 0\right) + \mathbf k\,(0 - 0) \quad &\text{(expand along the first row)} \\
> \mathbf v_0^{P(b)} &= \mathbf v_0^G + \boldsymbol\omega_{b0}\times\mathbf r_G^P = \left(\dot x - R\,\omega_y\right)\mathbf i + \left(\dot y + R\,\omega_x\right)\mathbf j \quad &\text{(velocity field from $G$, Eq. 9.3)} \\
> \mathbf v_0^{P(b)} &= \mathbf 0 \quad &\text{(rolling without slipping on a plane at rest, Eq. 13.5)} \\
> \omega_x &= -\frac{\dot y}{R}, \qquad \omega_y = \frac{\dot x}{R} \quad &\text{(components along $\mathbf j$ and $\mathbf i$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^G = \dot x\,\mathbf i + \dot y\,\mathbf j, \qquad \boldsymbol\omega_{b0} = -\frac{\dot y}{R}\,\mathbf i + \frac{\dot x}{R}\,\mathbf j + \omega_z\,\mathbf k}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ for the velocities; $[\mathrm{T^{-1}}]$ for the angular velocity
> **Meaning:** the two tangential components of the angular velocity are tied to the velocity of the centre; the spin about the normal, $\omega_z$, is left free by the contact. The relations involve rates only: they do not give the orientation as a function of $x$ and $y$.

### Center of Mass and Inertia Tensor

![[attachments/EM-SOL/rb16-sphere-element.svg]]

> [!derivation] Centre of mass and inertia tensor of the solid sphere
> **Law:** mass, centre of mass and moments of inertia as volume integrals in spherical coordinates (jacobian $r^2\sin\chi$); relation between the three axial moments and the polar integral
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.13; Notes.pdf, Eq. 10.15; Notes.pdf, Sec. 10.3; [Lecture 8, Slide 21]
>
> Spherical coordinates about $G$: distance $r$ from 0 to $R$, colatitude $\chi$ from 0 to $\pi$, longitude $\lambda$ from 0 to $2\pi$; a point is $r(\sin\chi\cos\lambda, \sin\chi\sin\lambda, \cos\chi)$ and the volume element is $r^2\sin\chi\,dr\,d\chi\,d\lambda$; the density is $\rho$.
>
> $$\begin{aligned}
> V &= \int_0^{2\pi}d\lambda\int_0^{\pi}\sin\chi\,d\chi\int_0^R r^2\,dr = 2\pi\left[-\cos\chi\right]_0^{\pi}\left[\frac{r^3}{3}\right]_0^R \quad &\text{(separable integral; antiderivatives)} \\
> &= 2\pi\left(-\cos\pi + \cos 0\right)\left(\frac{R^3}{3} - 0\right) = 2\pi\cdot 2\cdot\frac{R^3}{3} = \frac{4\pi R^3}{3} \quad &\text{(Barrow's rule)} \\
> \rho &= \frac{m}{V} = \frac{3m}{4\pi R^3} \quad &\text{(homogeneous sphere)} \\
> \mathbf r_G^G &= \mathbf 0 \quad &\text{(every plane through the centre is a plane of symmetry, Sec. 10.3)} \\
> I_x + I_y + I_z &= 2\int r^2\,dm = 2\rho\int_0^{2\pi}d\lambda\int_0^{\pi}\sin\chi\,d\chi\int_0^R r^4\,dr \quad &\text{(Eq. 10.13; squared distance to the centre)} \\
> &= 2\rho\cdot 2\pi\cdot 2\cdot\left[\frac{r^5}{5}\right]_0^R = \frac{8\pi\rho R^5}{5} \quad &\text{(antiderivative; Barrow's rule)} \\
> &= \frac{8\pi R^5}{5}\cdot\frac{3m}{4\pi R^3} = \frac65\,mR^2 \quad &\text{(value of $\rho$)} \\
> I_x &= I_y = I_z = \frac13\cdot\frac65\,mR^2 = \frac25\,mR^2 \quad &\text{(a rotation that exchanges the axes leaves the sphere unchanged)} \\
> \int_0^{2\pi}\cos\lambda\sin\lambda\,d\lambda &= \left[\frac{\sin^2\lambda}{2}\right]_0^{2\pi} = 0, \quad \int_0^{2\pi}\cos\lambda\,d\lambda = \left[\sin\lambda\right]_0^{2\pi} = 0, \quad \int_0^{2\pi}\sin\lambda\,d\lambda = \left[-\cos\lambda\right]_0^{2\pi} = 0 \quad &\text{(longitude factors of the products of inertia, Eq. 10.15)} \\
> [R]\left(\tfrac25 mR^2[U]\right)[R]^T &= \tfrac25 mR^2\,[R][R]^T = \tfrac25 mR^2\,[U] \quad &\text{(change of basis by any rotation, Eq. 10.41)}
> \end{aligned}$$
>
> $$\boxed{G \ \text{at the geometric centre}, \qquad \bar{\bar I}_G = \frac25\,mR^2\begin{bmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{bmatrix} \ \text{in every basis}}$$
>
> **Units:** $\rho$ in kg/m$^3$; moments in $[\mathrm M][\mathrm L^2]$
> **Meaning:** the tensor is isotropic, so the angular momentum about $G$ is parallel to the angular velocity, whatever the orientation of the sphere.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum from the tensor; Koenig's decomposition
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]; [Lecture 9, Slide 10]
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = m\left(\dot x\,\mathbf i + \dot y\,\mathbf j\right) \quad &\text{(Eq. 11.3)} \\
> \mathbf H_{G,0} &= \bar{\bar I}_G\cdot\boldsymbol\omega_{b0} = \frac25\,mR^2\left(\omega_x\,\mathbf i + \omega_y\,\mathbf j + \omega_z\,\mathbf k\right) \quad &\text{(Eq. 11.12; isotropic tensor)} \\
> &= \frac25\,mR\left(-\dot y\,\mathbf i + \dot x\,\mathbf j\right) + \frac25\,mR^2\,\omega_z\,\mathbf k \quad &\text{(rolling relations)} \\
> T_0 &= \frac12\,m\left(\dot x^2 + \dot y^2\right) + \frac12\cdot\frac25\,mR^2\left(\frac{\dot y^2}{R^2} + \frac{\dot x^2}{R^2} + \omega_z^2\right) \quad &\text{(Eq. 11.31)} \\
> &= \left(\frac12 + \frac15\right)m\left(\dot x^2 + \dot y^2\right) + \frac15\,mR^2\omega_z^2 \quad &\text{(collect)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G,0} = \frac25\,mR^2\,\boldsymbol\omega_{b0}, \qquad T_0 = \frac{7}{10}\,m\left(\dot x^2 + \dot y^2\right) + \frac15\,mR^2\,\omega_z^2}$$
>
> **Units:** kg m/s; kg m$^2$/s; J
> **Meaning:** a rolling sphere carries, on top of the translational energy, two fifths of it as rotational energy about the tangential axes; the spin about the normal adds an independent term.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb16-fbd.svg]]

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $mg\sin\alpha\,\mathbf i - mg\cos\alpha\,\mathbf k$ | applied, conservative |
| Central attraction | $G$ (resultant, next box) | $-m\kappa\,\mathbf r_0^G$ | applied, conservative |
| Normal reaction | $P$ | $N\,\mathbf k$ | constraint |
| Friction | $P$ | $F_x\,\mathbf i + F_y\,\mathbf j$ (unknown: rolling without slip) | constraint |

> [!derivation] Resultant and moment of the central attraction
> **Law:** resultant and moment of a distributed force as integrals over the mass; definition of the centre of mass
> **Source:** Notes.pdf, Eq. 12.4; Notes.pdf, Eq. 12.14; Notes.pdf, Eq. 10.6
>
> A mass element at $\mathbf r_0^G + \boldsymbol\rho$, with $\boldsymbol\rho$ measured from $G$, feels the force $-\kappa\left(\mathbf r_0^G + \boldsymbol\rho\right)dm$.
>
> $$\begin{aligned}
> \mathbf F_\kappa &= -\kappa\int\left(\mathbf r_0^G + \boldsymbol\rho\right)dm = -\kappa\,m\,\mathbf r_0^G - \kappa\int\boldsymbol\rho\,dm \quad &\text{(sum over the mass)} \\
> \int\boldsymbol\rho\,dm &= \mathbf 0 \quad &\text{(first moment about the centre of mass, Eq. 10.6)} \\
> \mathbf M_{G,\kappa} &= \int\boldsymbol\rho\times\left(-\kappa\left(\mathbf r_0^G + \boldsymbol\rho\right)\right)dm = -\kappa\left(\int\boldsymbol\rho\,dm\right)\times\mathbf r_0^G - \kappa\int\boldsymbol\rho\times\boldsymbol\rho\,dm \quad &\text{(distribute the product)} \\
> &= \mathbf 0 - \mathbf 0 \quad &\text{(first moment zero; a vector product of a vector with itself is zero)} \\
> \mathbf F_\kappa &= -m\kappa\left(x\,\mathbf i + y\,\mathbf j + R\,\mathbf k\right) \quad &\text{(position of $G$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_\kappa = -m\kappa\left(x\,\mathbf i + y\,\mathbf j + R\,\mathbf k\right) \ \text{acting at } G, \qquad \mathbf M_{G,\kappa} = \mathbf 0}$$
>
> **Units:** $[\mathrm M][\mathrm{T^{-2}}][\mathrm L]$, N
> **Meaning:** the attraction behaves as a single force applied at $G$, with magnitude proportional to the mass and to the distance from $O$ to $G$, as the statement describes it; it pulls $G$ towards $O$ and, through its normal component, presses the sphere against the plane.

> [!derivation] Force equation
> **Law:** Newton's second law for the centre of mass
> **Source:** Notes.pdf, Eq. 12.8; [Lecture 10, Slide 4]
>
> $$\begin{aligned}
> m\,\mathbf a_0^G &= m\,\mathbf g + \mathbf F_\kappa + N\,\mathbf k + F_x\,\mathbf i + F_y\,\mathbf j \quad &\text{(Eq. 12.8)} \\
> \mathbf a_0^G &= \ddot x\,\mathbf i + \ddot y\,\mathbf j \quad &\text{(derivative of the velocity of $G$ in the fixed basis)} \\
> m\,\ddot x &= mg\sin\alpha - m\kappa x + F_x \quad &\text{(component along $\mathbf i$)} \\
> m\,\ddot y &= -m\kappa y + F_y \quad &\text{(component along $\mathbf j$)} \\
> 0 &= -mg\cos\alpha - m\kappa R + N \quad &\text{(component along $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{m\,\ddot x = mg\sin\alpha - m\kappa x + F_x, \qquad m\,\ddot y = -m\kappa y + F_y, \qquad N = m\left(g\cos\alpha + \kappa R\right)}$$
>
> **Units:** N in every term
> **Meaning:** the normal reaction is constant: the normal component of the weight plus the normal component of the attraction, which pulls $G$ towards the plane from the height $R$.

> [!derivation] Moment equation about G
> **Law:** moment equation about the centre of mass; vector product by its determinant
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.14; [Lecture 10, Slide 5]
>
> The weight and the attraction act at $G$ with no moment (previous box); only the contact force at $P$ has an arm. The pole $G$ is allowed because the term of Eq. 12.13 in the velocity of the pole vanishes when the pole is the centre of mass.
>
> $$\begin{aligned}
> \mathbf M_G &= \begin{vmatrix} \mathbf i & \mathbf j & \mathbf k \cr 0 & 0 & -R \cr F_x & F_y & N \end{vmatrix} = \mathbf i\left(0 + R\,F_y\right) - \mathbf j\left(0 + R\,F_x\right) + \mathbf k\,(0 - 0) \quad &\text{(arm $\mathbf r_G^P$; expand along the first row)} \\
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 &= \frac25\,mR^2\left(\dot\omega_x\,\mathbf i + \dot\omega_y\,\mathbf j + \dot\omega_z\,\mathbf k\right) \quad &\text{(constant tensor coefficient; $\mathcal B_0$ fixed)} \\
> \frac25\,mR^2\,\dot\omega_x &= R\,F_y, \qquad \frac25\,mR^2\,\dot\omega_y = -R\,F_x, \qquad \frac25\,mR^2\,\dot\omega_z = 0 \quad &\text{(components of Eq. 12.13 with the pole at $G$)}
> \end{aligned}$$
>
> $$\boxed{\frac25\,mR\,\dot\omega_x = F_y, \qquad \frac25\,mR\,\dot\omega_y = -F_x, \qquad \omega_z = \omega_{z0} \ \text{(constant)}}$$
>
> **Units:** N m in each moment component
> **Meaning:** friction is the only action that changes the rolling rates; the spin about the normal is conserved because no force has a moment about the normal through $G$ (the friction lies in the plane through $P$, whose line meets that normal), and the fixed axis $\mathbf k$ needs no gyroscopic term.

> [!derivation] Equations of motion of the centre
> **Law:** elimination of friction between the force and moment equations with the rolling relations; chain rule
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 13.5
>
> $$\begin{aligned}
> \dot\omega_y &= \frac{\ddot x}{R}, \qquad \dot\omega_x = -\frac{\ddot y}{R} \quad &\text{(time derivative of the rolling relations; $R$ constant)} \\
> F_x &= -\frac25\,mR\,\frac{\ddot x}{R} = -\frac25\,m\,\ddot x, \qquad F_y = \frac25\,mR\left(-\frac{\ddot y}{R}\right) = -\frac25\,m\,\ddot y \quad &\text{(moment equations)} \\
> m\,\ddot x + \frac25\,m\,\ddot x &= mg\sin\alpha - m\kappa x \quad &\text{(substitute $F_x$ in the force equation)} \\
> m\,\ddot y + \frac25\,m\,\ddot y &= -m\kappa y \quad &\text{(substitute $F_y$)} \\
> \ddot x + \frac57\,\kappa\,x &= \frac57\,g\sin\alpha, \qquad \ddot y + \frac57\,\kappa\,y = 0 \quad &\text{(divide by $\tfrac75 m$)}
> \end{aligned}$$
>
> $$\boxed{\ddot x + \Omega^2\left(x - x_E\right) = 0, \qquad \ddot y + \Omega^2\,y = 0, \qquad \Omega^2 = \frac{5\kappa}{7}, \qquad x_E = \frac{g\sin\alpha}{\kappa}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ for the squared frequency; $x_E$ in $[\mathrm{L\,T^{-2}}]/[\mathrm{T^{-2}}] = [\mathrm L]$
> **Meaning:** both coordinates of $G$ perform harmonic oscillations with the same frequency about the point $E$ of the plane at the distance $x_E$ downhill from $O$, where the downhill pull of the weight balances the in-plane part of the attraction. The factor five sevenths comes from the rotational inertia: rolling makes the sphere respond as if its mass were seven fifths of $m$.

> [!derivation] Integration: trajectory of the centre
> **Law:** general solution of the harmonic oscillator, checked by substitution with the chain rule
> **Source:** Notes.pdf, Eq. 5.6; Notes.pdf, Eq. 5.7; Notes.pdf, Eq. 5.8; Notes.pdf, Eq. 5.9
>
> Initial data: position $x_0$, $y_0$ and velocity components $\dot x_0$, $\dot y_0$.
>
> $$\begin{aligned}
> x - x_E &= C_1\cos\Omega t + C_2\sin\Omega t \quad &\text{(Eq. 5.7 for the variable $x - x_E$)} \\
> \frac{d}{dt}\left(C_1\cos\Omega t + C_2\sin\Omega t\right) &= -C_1\Omega\sin\Omega t + C_2\Omega\cos\Omega t \quad &\text{(chain rule: $d(\Omega t)/dt = \Omega$)} \\
> \frac{d^2}{dt^2}\left(C_1\cos\Omega t + C_2\sin\Omega t\right) &= -\Omega^2\left(C_1\cos\Omega t + C_2\sin\Omega t\right) \quad &\text{(chain rule again; it satisfies the equation)} \\
> C_1 &= x_0 - x_E \quad &\text{(the position at $t = 0$, where $\cos 0 = 1$ and $\sin 0 = 0$)} \\
> \dot x_0 &= C_2\,\Omega \;\Rightarrow\; C_2 = \frac{\dot x_0}{\Omega} \quad &\text{(the first derivative at $t = 0$, Eqs. 5.8 and 5.9)} \\
> y &= y_0\cos\Omega t + \frac{\dot y_0}{\Omega}\sin\Omega t \quad &\text{(same steps for $y$, centre 0)}
> \end{aligned}$$
>
> $$\boxed{x(t) = x_E + \left(x_0 - x_E\right)\cos\Omega t + \frac{\dot x_0}{\Omega}\sin\Omega t, \qquad y(t) = y_0\cos\Omega t + \frac{\dot y_0}{\Omega}\sin\Omega t, \qquad \Omega = \sqrt{\frac{5\kappa}{7}}}$$
>
> **Units:** $[\mathrm L]$ in every term; $\Omega t$ dimensionless
> **Meaning:** the two coordinates are combinations of the same cosine and sine, so the vector from $E$ to the projection of $G$ is a fixed linear combination of two constant vectors times the cosine and the sine: $G$ describes an ellipse centred above $E$, run through once per period $2\pi/\Omega$, whatever the inclination. The ellipse degenerates into a segment through $E$ when the initial position relative to $E$ and the initial velocity are parallel (for instance, release from rest), and into a circle for suitable launches.

> [!derivation] Angular velocity and reactions along the motion
> **Law:** rolling relations; friction from the moment equations; normal reaction from the force equation
> **Source:** Notes.pdf, Eq. 13.5; Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 13.2; Notes.pdf, Sec. 6.6
>
> $$\begin{aligned}
> \boldsymbol\omega_{b0} &= -\frac{\dot y}{R}\,\mathbf i + \frac{\dot x}{R}\,\mathbf j + \omega_{z0}\,\mathbf k \quad &\text{(kinematics section and conserved spin)} \\
> F_x &= -\frac25\,m\,\ddot x = -\frac25\,m\cdot\frac57\left(g\sin\alpha - \kappa x\right) = -\frac27\,m\left(g\sin\alpha - \kappa x\right) \quad &\text{(moment equation; equation of motion)} \\
> F_y &= -\frac25\,m\,\ddot y = -\frac25\,m\left(-\frac57\,\kappa y\right) = \frac27\,m\,\kappa\,y \quad &\text{(same for $y$)} \\
> \left|F_x\,\mathbf i + F_y\,\mathbf j\right| &\le \mu\,N \quad &\text{(Coulomb condition for rolling without slip, with $\mu$ the friction coefficient)}
> \end{aligned}$$
>
> $$\boxed{N = m\left(g\cos\alpha + \kappa R\right), \qquad F_x\,\mathbf i + F_y\,\mathbf j = -\frac27\left[m\left(g\sin\alpha - \kappa x\right)\mathbf i - m\kappa y\,\mathbf j\right]}$$
>
> **Units:** N
> **Meaning:** the friction force is always minus two sevenths of the in-plane resultant of the weight and the attraction (the bracket), so it vanishes when $G$ is above $E$ and is largest at the extremes of the ellipse farthest from $E$. The rolling assumption holds while the magnitude of the bracket times two sevenths stays below the friction coefficient times the constant normal reaction.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| Coordinates and degrees of freedom | $x$, $y$ of $G$ plus three angles; no penetration leaves 5 coordinates, rolling leaves 3 independent velocities |
| Equations of motion | $\ddot x + \tfrac57\kappa\,(x - x_E) = 0$, $\ddot y + \tfrac57\kappa\,y = 0$, $\omega_z = \omega_{z0}$, with $x_E = g\sin\alpha/\kappa$ |
| Motion of $G$ | $x = x_E + (x_0 - x_E)\cos\Omega t + (\dot x_0/\Omega)\sin\Omega t$, $y = y_0\cos\Omega t + (\dot y_0/\Omega)\sin\Omega t$, $\Omega = \sqrt{5\kappa/7}$: an ellipse centred above $E$ (period $2\pi\sqrt{7/(5\kappa)}$) |
| Rotation | $\boldsymbol\omega_{b0} = -(\dot y/R)\,\mathbf i + (\dot x/R)\,\mathbf j + \omega_{z0}\,\mathbf k$ |
| Normal reaction | $N = m(g\cos\alpha + \kappa R)$, constant |
| Friction | $-\tfrac27\left[m(g\sin\alpha - \kappa x)\,\mathbf i - m\kappa y\,\mathbf j\right]$; rolling holds while its magnitude does not exceed $\mu N$ |

**Check against the official key:** the key prints no answer for this problem (Problems.pdf, pp. 77 to 81 checked; see [[Problem Set - Rigid Body Official Key]]), so the results are checked with an independent derivation and limiting cases.

> [!derivation] Check: conservation of the mechanical energy
> **Law:** zero power of the contact force at a body point at rest; potential of the weight and of a linear central force; chain rule
> **Source:** Notes.pdf, Eq. 12.31; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; Notes.pdf, Eq. 5.2
>
> $$\begin{aligned}
> V_0 &= -mg\sin\alpha\,x + mg\cos\alpha\,R + \frac12\,m\kappa\left(x^2 + y^2 + R^2\right) \quad &\text{(height of $G$ along $\mathbf K$; potential of the attraction, Eq. 5.2 per unit mass)} \\
> \dot W_P &= \left(N\,\mathbf k + F_x\,\mathbf i + F_y\,\mathbf j\right)\cdot\mathbf v_0^{P(b)} = 0 \quad &\text{(the contact body point is at rest)} \\
> \frac{d}{dt}\left(T_0 + V_0\right) &= \frac75\,m\left(\dot x\ddot x + \dot y\ddot y\right) - mg\sin\alpha\,\dot x + m\kappa\left(x\dot x + y\dot y\right) \quad &\text{(chain rule; $\omega_z$ constant)} \\
> &= \frac75\,m\,\dot x\left(\ddot x + \frac57\,\kappa x - \frac57\,g\sin\alpha\right) + \frac75\,m\,\dot y\left(\ddot y + \frac57\,\kappa y\right) = 0 \quad &\text{(factor; the brackets are the equations of motion)}
> \end{aligned}$$
>
> $$\boxed{\frac{7}{10}\,m\left(\dot x^2 + \dot y^2\right) + \frac15\,mR^2\omega_{z0}^2 + V_0 = E_0 \ \text{(constant)}}$$
>
> **Units:** J in every term
> **Meaning:** the equations of motion obtained from the force and moment equations conserve the energy, as they must with no work of the contact force; the same equations were also confirmed symbolically by solving the six Newton-Euler equations together with the rolling relations.

**Limiting cases and consistency:**

* **No attraction.** With the constant of the attraction tending to zero, $x_E$ grows without bound and the equation for $x$ becomes a uniform acceleration of five sevenths of $g\sin\alpha$ down the slope: the classical sphere rolling down an incline.
* **Horizontal plane.** With zero inclination, $E$ coincides with $O$ and the friction balances two sevenths of the attraction alone; the sphere oscillates about $O$.
* **Equilibrium.** At rest with $G$ above $E$, the in-plane forces cancel, the friction is zero and the normal reaction is the normal part of the weight plus that of the attraction.
* **Smooth plane (comparison).** Without friction the factor seven fifths disappears and the frequency would be the square root of the attraction constant; rolling slows the oscillation by the factor square root of five sevenths.
* **Dimensions.** The squared frequency is in s$^{-2}$ like the constant of the attraction; every term of the energy is in J.

> [!example] Interactive simulator
> sim: {"archetype": "rb-rolling-contact", "title": "Sphere rolling on the incline, attracted towards O (RB-16)", "intro": "The statement has no figure and no numbers: sample values m = 1 kg, R = 0.2 m, α = 30°, κ = 10 s⁻² and g = 9.81 m/s². The view is the vertical plane of the line of maximum slope; the slider is the coordinate x of G down the slope (y = 0: motion along that line), and the origin of the left view is the point O of the plane. Default: a sample release position, G above the point x = 0.5 m down the slope from O, at rest (the statement gives none). The pink arrows are the weight m g and the resultant of the attraction F_a = −m κ r_OG (scaled by 0.02 and 0.05). The sphere rolls without slipping; its equilibrium is at x_E = g sin α / κ.", "params": {"surface": "plane", "beta": 30.0, "shape": "sphere", "r": 0.2, "e": 0, "sdot": 0, "smin": -0.3, "smax": 1.0, "extent": 0.6, "m": 1.0, "R": 0.2, "kappa": 10.0, "g": 9.81}, "defaults": {"s": 0.5}, "sliders": {"s": {"label": "Coordinate x of G down the slope (m)"}}, "readouts": [{"label": "x_E = g sin α / κ", "expr": "g*sin(rad(beta))/kappa", "unit": "m", "digits": 4}, {"label": "Ω = √(5κ/7)", "expr": "sqrt(5*kappa/7)", "unit": "rad/s", "digits": 4}, {"label": "Period 2π √(7/(5κ))", "expr": "2*pi*sqrt(7/(5*kappa))", "unit": "s", "digits": 4}, {"label": "ẍ = −(5/7) κ (x − x_E), at y = 0", "expr": "-5/7*kappa*(s - g*sin(rad(beta))/kappa)", "unit": "m/s²", "digits": 4}, {"label": "Normal reaction N = m (g cos α + κ R)", "expr": "m*(g*cos(rad(beta)) + kappa*R)", "unit": "N", "digits": 4}, {"label": "Friction along i, −(2/7) m (g sin α − κ x)", "expr": "-2/7*m*(g*sin(rad(beta)) - kappa*s)", "unit": "N", "digits": 4}, {"label": "Smooth plane (comparison): Ω = √κ", "expr": "sqrt(kappa)", "unit": "rad/s", "digits": 4}, {"label": "V0 = −m g sin α x + m g cos α R + ½ m κ (x² + R²), at y = 0", "expr": "-m*g*sin(rad(beta))*s + m*g*cos(rad(beta))*R + 0.5*m*kappa*(s^2 + R^2)", "unit": "J", "digits": 4}], "vectors": [{"label": "mg", "at": ["xC", "yC", "0"], "comp": ["0", "-m*g", "0"], "scale": 0.02, "cls": "m3-w"}, {"label": "F_a", "at": ["xC", "yC", "0"], "comp": ["-m*kappa*xC", "-m*kappa*yC", "0"], "scale": 0.05, "cls": "m3-w"}]}

---

