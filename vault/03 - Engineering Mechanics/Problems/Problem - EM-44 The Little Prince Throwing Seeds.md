---
type: problem
subject: Engineering Mechanics
unit: 4
id: prob-44
title: "Problem 44: The Little Prince Throwing Seeds"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 44: The Little Prince Throwing Seeds"
heading_solution: "Problem 44: The Little Prince Throwing Seeds"
tags: [engineering-mechanics, problem, topic-4]
---
# Problem 44: The Little Prince Throwing Seeds

## Statement

The little Prince is on his spherical asteroid, which has radius $R$ and mass $M$, and does not rotate. While he sits at the equator, he throws a baobab seed with an initial velocity of magnitude $v_0$ and angle $\gamma = 60^\circ$ with respect to the local horizontal. Knowing that it reaches an apocenter of $r = 3R$ before falling back, determine $v_0$ as a function of the parameters of the problem and the universal gravitational constant $G$.


## Solution

### Reference Frames, Bases and Coordinates

The little Prince throws a baobab seed from the equator of his spherical asteroid, of radius $R$ and mass $M$, which does not rotate; the initial velocity has the magnitude $v_0$ and makes the angle $\gamma$ of 60 degrees with the local horizontal, and the seed reaches the apocentre $3R$ before falling back (Problems.pdf, p. 31). The statement asks for $v_0$ in terms of the data and the gravitational constant $G$. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7, applied to Kepler's problem as in Notes.pdf, Sec. 8.2 to Sec. 8.5.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the centre $O$ of the asteroid (Notes.pdf, Eq. 2.1; Notes.pdf, Sec. 8.2) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ from $O$ through the launch point; $\mathbf j$ along the horizontal part of the launch velocity; $\mathbf k = \mathbf i\times\mathbf j$, perpendicular to the plane of the motion |
| Polar basis | $\mathcal B_1 = \{\mathbf e_r, \mathbf e_\theta, \mathbf k\}$, $\mathcal B_0$ turned by $\theta$ about $\mathbf k$; $\mathbf e_r$ from $O$ towards the seed $P$ (Notes.pdf, Eq. 8.2) |
| Coordinates | $r$, the distance $OP$; $\theta$, the polar angle of $P$ from $\mathbf i$, positive about $\mathbf k$ |
| Hypotheses | modelling hypothesis: the asteroid is modelled as a point mass $M$ at $O$ for every distance $r$ not smaller than $R$, as the Earth is modelled as a point particle in Notes.pdf, Ch. 8 (Fig. 8.1); seed mass $m \ll M$, so the acceleration of $O$ is neglected and $S_0$ is inertial; the asteroid does not rotate, so the launch velocity measured by the Prince is the velocity in $S_0$; no atmosphere; between launch and landing the seed moves outside the asteroid (checked below) |
| Constraints | none in flight: the seed is a free particle; the central force keeps it in the plane of $\mathbf i$ and $\mathbf j$ (Notes.pdf, Sec. 4.8.1) |
| Degrees of freedom | 3 in space; 2 in the plane of the motion ($r$, $\theta$) |
| Data | $R$ [m], $M$ [kg], $G$ [m$^3$ kg$^{-1}$ s$^{-2}$], $\gamma$ of 60 degrees, apocentre $r_a$ equal to $3R$; gravitational parameter $\mu = GM$ [m$^3$ s$^{-2}$] |
| Unknown | the launch speed $v_0$ [m s$^{-1}$] |
| Initial state | $r(0) = R$, $\theta(0) = 0$; velocity $v_0$ at $\gamma$ above the local horizontal, the plane perpendicular to $\mathbf e_r$ at the launch point |
| Applied force | the gravitational attraction of the asteroid, towards $O$ |
| Constraint and inertia forces | none in flight; $S_0$ inertial |

![[attachments/EM-SOL/p44-launch.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p44-rotation-k.svg]]

> [!derivation] Polar basis: rotation about k
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 8.2
>
> View along $\mathbf k$, which points out of the paper (⊙) because it is the cross product of $\mathbf i$ (to the right) and $\mathbf j$ (up): a positive rotation about $\mathbf k$ is counterclockwise, the sense in which the seed moves away from the launch point. $\mathbf e_r$ is $\mathbf i$ turned by $\theta$: hypotenuse 1, adjacent leg $\cos\theta$ along $\mathbf i$, opposite leg $\sin\theta$ along $\mathbf j$. $\mathbf e_\theta$ is $\mathbf j$ turned by $\theta$: adjacent leg $\cos\theta$ along $\mathbf j$, opposite leg $\sin\theta$ along minus $\mathbf i$ (the upward vector turned counterclockwise leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf e_r &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{(right triangle of $\mathbf e_r$)} \\
> \mathbf e_\theta &= -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(right triangle of $\mathbf e_\theta$: opposite leg on $-\mathbf i$)} \\
> \mathbf e_r\times\mathbf e_\theta &= \cos^2\theta\,\mathbf i\times\mathbf j - \sin^2\theta\,\mathbf j\times\mathbf i \quad &\text{(distributive law; $\mathbf i\times\mathbf i = \mathbf j\times\mathbf j = \mathbf 0$)} \\
> &= \left(\cos^2\theta + \sin^2\theta\right)\mathbf k = \mathbf k \quad &\text{(right-handed; $\mathbf i\times\mathbf j = \mathbf k$, $\mathbf j\times\mathbf i = -\mathbf k$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{12} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(row 1 times row 2; row 3 is the unit row of $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** at the launch point ($\theta = 0$) the basis $\mathcal B_1$ coincides with $\mathcal B_0$: $\mathbf e_r$ is the local vertical and $\mathbf e_\theta$ the local horizontal in the plane of the throw.

> [!derivation] Position vector of the seed
> **Law:** position vector of a point particle; polar coordinates in the plane of the motion
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 8.3
>
> In the plane of the motion the segment $OP$ is the hypotenuse $r$ of the right triangle with the leg $r\cos\theta$ along $\mathbf i$ (adjacent to $\theta$) and the leg $r\sin\theta$ along $\mathbf j$ (opposite).
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} = r\,\mathbf e_r \quad &\text{(definition; $\mathbf e_r$ from $O$ towards $P$)} \\
> &= r\cos\theta\,\mathbf i + r\sin\theta\,\mathbf j \quad &\text{($\mathbf e_r$ in $\mathcal B_0$)} \\
> \mathbf r_0^P(0) &= R\,\mathbf i \quad &\text{(launch point on the surface, $\theta(0) = 0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = r\,\mathbf e_r = r\cos\theta\,\mathbf i + r\sin\theta\,\mathbf j, \qquad \mathbf r_0^P(0) = R\,\mathbf i}$$
>
> **Units:** $[r] = [R] = [\mathrm{L}]$
> **Meaning:** the outward normal of the sphere at the launch point is $\mathbf e_r$, so "local vertical" means $\mathbf e_r$ and "local horizontal" the plane perpendicular to it.

### Kinematics

> [!derivation] Derivatives of the polar unit vectors
> **Law:** derivative of a unit vector turning about a fixed axis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \dot\theta\,\mathbf k \quad &\text{($\mathcal B_1$ turns about the fixed $\mathbf k$ with the angle $\theta$)} \\
> \mathbf k\times\mathbf e_r &= \cos\theta\,\mathbf j - \sin\theta\,\mathbf i = \mathbf e_\theta \quad &\text{($\mathbf k\times\mathbf i = \mathbf j$, $\mathbf k\times\mathbf j = -\mathbf i$)} \\
> \mathbf k\times\mathbf e_\theta &= -\sin\theta\,\mathbf j - \cos\theta\,\mathbf i = -\mathbf e_r \quad &\text{(same products)} \\
> \dot{\mathbf e}_r &= \boldsymbol\omega_{10}\times\mathbf e_r = \dot\theta\,\mathbf e_\theta \quad &\text{(Eq. 1.62)} \\
> \dot{\mathbf e}_\theta &= \boldsymbol\omega_{10}\times\mathbf e_\theta = -\dot\theta\,\mathbf e_r \quad &\text{(Eq. 1.62)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_r = \dot\theta\,\mathbf e_\theta, \qquad \dot{\mathbf e}_\theta = -\dot\theta\,\mathbf e_r}$$
>
> **Units:** $[\dot\theta] = [\mathrm{T^{-1}}]$
> **Meaning:** the polar basis turns with the seed round the centre of the asteroid.

> [!derivation] Velocity and acceleration of the seed
> **Law:** time derivatives of the position vector in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Eq. 8.3
>
> $$\begin{aligned}
> \mathbf v_0^P &= \dot r\,\mathbf e_r + r\,\dot{\mathbf e}_r \quad &\text{(Eq. 2.3; product rule)} \\
> &= \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta \quad &\text{($\dot{\mathbf e}_r = \dot\theta\,\mathbf e_\theta$)} \\
> \mathbf a_0^P &= \ddot r\,\mathbf e_r + \dot r\,\dot{\mathbf e}_r + \dot r\dot\theta\,\mathbf e_\theta + r\ddot\theta\,\mathbf e_\theta + r\dot\theta\,\dot{\mathbf e}_\theta \quad &\text{(Eq. 2.4; product rule on each term)} \\
> &= \ddot r\,\mathbf e_r + \dot r\dot\theta\,\mathbf e_\theta + \dot r\dot\theta\,\mathbf e_\theta + r\ddot\theta\,\mathbf e_\theta - r\dot\theta^2\,\mathbf e_r \quad &\text{(derivatives of the unit vectors substituted)} \\
> &= \left(\ddot r - r\dot\theta^2\right)\mathbf e_r + \left(r\ddot\theta + 2\dot r\dot\theta\right)\mathbf e_\theta \quad &\text{(grouped)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta, \qquad \mathbf a_0^P = \left(\ddot r - r\dot\theta^2\right)\mathbf e_r + \left(r\ddot\theta + 2\dot r\dot\theta\right)\mathbf e_\theta}$$
>
> **Units:** $[\dot r] = [r\dot\theta] = [\mathrm{L\,T^{-1}}]$; every acceleration term $[\mathrm{L\,T^{-2}}]$
> **Meaning:** $\dot r$ is the vertical (radial) part of the velocity and $r\dot\theta$ its horizontal (transverse) part, at every point of the flight.

> [!derivation] Launch velocity and the velocity at the apocentre
> **Law:** components of the launch velocity from its right triangle; a maximum of r has zero rate
> **Source:** Notes.pdf, Eq. 8.3; Notes.pdf, Sec. 8.4; Problems.pdf, p. 31
>
> In the right triangle of the launch velocity the hypotenuse is $v_0$, the leg along the local horizontal $\mathbf e_\theta$ is adjacent to $\gamma$ and the leg along the local vertical $\mathbf e_r$ is opposite to it. The apocentre is the largest distance reached, an interior maximum of the differentiable function $r(t)$.
>
> $$\begin{aligned}
> \mathbf v_0^P(0) &= v_0\sin\gamma\,\mathbf e_r + v_0\cos\gamma\,\mathbf e_\theta \quad &\text{(opposite leg vertical, adjacent leg horizontal)} \\
> \dot r(0) &= v_0\sin\gamma \quad &\text{(component along $\mathbf e_r$ compared with the velocity box at $r = R$)} \\
> &= \frac{\sqrt3}{2}\,v_0 \quad &\text{($\sin 60^\circ = \sqrt3/2$)} \\
> R\,\dot\theta(0) &= v_0\cos\gamma \quad &\text{(component along $\mathbf e_\theta$)} \\
> &= \frac12\,v_0 \quad &\text{($\cos 60^\circ = 1/2$)} \\
> \dot r(t_a) &= 0 \quad &\text{(zero derivative at the maximum of $r$)} \\
> \mathbf v_0^P(t_a) &= r_a\dot\theta(t_a)\,\mathbf e_\theta \quad &\text{(velocity box with $\dot r = 0$)}
> \end{aligned}$$
>
> $$\boxed{\dot r(0) = \frac{\sqrt3}{2}\,v_0, \quad R\,\dot\theta(0) = \frac12\,v_0; \qquad \text{at the apocentre } \dot r = 0, \ v_a = r_a\dot\theta_a}$$
>
> **Units:** $[v_0] = [R\dot\theta] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the seed leaves the surface climbing; at the highest point its velocity is purely horizontal (transverse).

### Forces and Equations of Motion

The free-body diagram of the seed in flight shows only the attraction of the asteroid, directed to its centre. $S_0$ is inertial, so no inertia force acts, and in flight there is no constraint.

![[attachments/EM-SOL/p44-fbd.svg]]

> [!derivation] Gravitational force on the seed
> **Law:** Newton's law of universal gravitation for a spherical body, outside it
> **Source:** Notes.pdf, Eq. 8.1; [Lecture 4, Slide 9]
>
> $$\begin{aligned}
> \mathbf F &= -\frac{G M m}{r^2}\,\mathbf e_r \quad &\text{(attraction towards $O$, Eq. 8.1 with the asteroid as the central body)} \\
> \mu &= G M \quad &\text{(gravitational parameter of the asteroid)} \\
> \mathbf F &= -\frac{\mu m}{r^2}\,\mathbf e_r \quad &\text{(substituted)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = -\frac{\mu m}{r^2}\,\mathbf e_r, \qquad \mu = G M}$$
>
> **Units:** $[\mu] = [G][M] = [\mathrm{L^3\,M^{-1}\,T^{-2}}][\mathrm{M}] = [\mathrm{L^3\,T^{-2}}]$; $[\mu m/r^2] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** a central force (its line of action passes through $O$) of the inverse-square type: the seed solves Kepler's problem about the asteroid.

> [!derivation] Newton's second law projected on the polar basis
> **Law:** Newton's second law in an inertial frame
> **Source:** Notes.pdf, Eq. 8.4; Notes.pdf, Eq. 8.5; Notes.pdf, Eq. 8.6
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -\frac{\mu m}{r^2}\,\mathbf e_r \quad &\text{(the only force)} \\
> \mathbf e_r:\ \ddot r - r\dot\theta^2 &= -\frac{\mu}{r^2} \quad &\text{(dot product with $\mathbf e_r$, divided by $m$)} \\
> \mathbf e_\theta:\ r\ddot\theta + 2\dot r\dot\theta &= 0 \quad &\text{(dot product with $\mathbf e_\theta$, divided by $m$)}
> \end{aligned}$$
>
> $$\boxed{\ddot r - r\dot\theta^2 = -\frac{\mu}{r^2}, \qquad r\ddot\theta + 2\dot r\dot\theta = 0}$$
>
> **Units:** $[\ddot r] = [r\dot\theta^2] = [\mu/r^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the mass of the seed drops out: its flight does not depend on how heavy it is.

> [!derivation] Areal integral: constant angular momentum per unit mass
> **Law:** the transverse equation times r is an exact derivative; Barrow's rule
> **Source:** Notes.pdf, Eq. 8.7; [Lecture 4, Slide 12]
>
> $$\begin{aligned}
> \frac{d}{dt}\left(r^2\dot\theta\right) &= 2r\dot r\dot\theta + r^2\ddot\theta \quad &\text{(product rule; chain rule on $r^2$)} \\
> &= r\left(r\ddot\theta + 2\dot r\dot\theta\right) \quad &\text{(common factor $r$)} \\
> &= 0 \quad &\text{(transverse equation)} \\
> \left[r^2\dot\theta\right]_0^t &= 0 \quad &\text{(Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{h = r^2\dot\theta = r\left(r\dot\theta\right) = \text{const}}$$
>
> **Units:** $[h] = [\mathrm{L^2\,T^{-1}}]$
> **Meaning:** the distance to the centre times the horizontal part of the velocity is the same at every point of the flight (Kepler's second law, Notes.pdf, Eq. 8.8).

> [!derivation] Energy integral (vis-viva equation)
> **Law:** the radial equation times the radial rate is an exact derivative (chain rule); Barrow's rule
> **Source:** Notes.pdf, Eq. 8.5; Notes.pdf, Eq. 8.19; Notes.pdf, Eq. 4.31
>
> $$\begin{aligned}
> \ddot r - \frac{h^2}{r^3} + \frac{\mu}{r^2} &= 0 \quad &\text{(radial equation; $r\dot\theta^2 = h^2/r^3$)} \\
> \dot r\ddot r - \frac{h^2}{r^3}\,\dot r + \frac{\mu}{r^2}\,\dot r &= 0 \quad &\text{(times $\dot r$)} \\
> \frac{d}{dt}\left(\tfrac12\dot r^2\right) &= \dot r\ddot r \quad &\text{(chain rule)} \\
> \frac{d}{dt}\left(\frac{h^2}{2r^2}\right) &= -\frac{h^2}{r^3}\,\dot r \quad &\text{(chain rule; $h$ constant)} \\
> \frac{d}{dt}\left(-\frac{\mu}{r}\right) &= \frac{\mu}{r^2}\,\dot r \quad &\text{(chain rule)} \\
> \frac{d}{dt}\left[\tfrac12\dot r^2 + \frac{h^2}{2r^2} - \frac{\mu}{r}\right] &= 0 \quad &\text{(the second row is this sum of derivatives)} \\
> \left[\tfrac12\dot r^2 + \frac{h^2}{2r^2} - \frac{\mu}{r}\right]_0^t &= 0 \quad &\text{(Barrow's rule)} \\
> \tfrac12\left(\dot r^2 + r^2\dot\theta^2\right) - \frac{\mu}{r} &= \xi \quad &\text{($h^2/r^2 = r^2\dot\theta^2$; $\xi$ the constant)}
> \end{aligned}$$
>
> $$\boxed{\xi = \tfrac12\,\mathbf v_0^P\cdot\mathbf v_0^P - \frac{\mu}{r} = \text{const}}$$
>
> **Units:** $[v^2] = [\mu/r] = [\mathrm{L^2\,T^{-2}}]$
> **Meaning:** the mechanical energy per unit mass, kinetic plus the potential $-\mu/r$ of the attraction with zero at infinity (Notes.pdf, Eq. 8.19): the seed slows down as it climbs.

### Answers and Checks

#### Launch speed

> [!derivation] Angular momentum at launch and at the apocentre
> **Law:** areal integral evaluated at two points of the flight
> **Source:** Notes.pdf, Eq. 8.7; Problems.pdf, p. 31
>
> $$\begin{aligned}
> h &= R\left(R\dot\theta(0)\right) \quad &\text{(launch: $r = R$)} \\
> &= R\,v_0\cos\gamma \quad &\text{(horizontal part of the launch velocity)} \\
> &= \tfrac12\,R\,v_0 \quad &\text{($\cos 60^\circ = 1/2$)} \\
> h &= r_a\left(r_a\dot\theta_a\right) = 3R\,v_a \quad &\text{(apocentre: $r_a = 3R$, $v_a = r_a\dot\theta_a$)} \\
> v_a &= \frac{h}{3R} \quad &\text{(solved)} \\
> &= \frac{R\,v_0/2}{3R} \quad &\text{($h$ at launch)} \\
> &= \frac{v_0}{6} \quad &\text{($R$ cancelled)}
> \end{aligned}$$
>
> $$\boxed{h = \tfrac12\,R\,v_0, \qquad v_a = \frac{v_0}{6}}$$
>
> **Units:** $[R\,v_0] = [\mathrm{L^2\,T^{-1}}]$; $[v_a] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** at three times the distance the horizontal speed is one third of the initial horizontal part, which is itself one half of the launch speed.

> [!derivation] Launch speed from the energy integral
> **Law:** vis-viva equation evaluated at launch and at the apocentre
> **Source:** Notes.pdf, Eq. 8.19; Problems.pdf, p. 31
>
> $$\begin{aligned}
> \tfrac12\,v_0^2 - \frac{\mu}{R} &= \tfrac12\,v_a^2 - \frac{\mu}{3R} \quad &\text{(same $\xi$ at launch and at the apocentre)} \\
> \tfrac12\,v_0^2 - \frac{\mu}{R} &= \frac{v_0^2}{72} - \frac{\mu}{3R} \quad &\text{($v_a = v_0/6$)} \\
> \left(\frac12 - \frac{1}{72}\right)v_0^2 &= \left(1 - \frac13\right)\frac{\mu}{R} \quad &\text{(terms collected)} \\
> \frac{35}{72}\,v_0^2 &= \frac23\,\frac{\mu}{R} \quad &\text{(fractions)} \\
> v_0^2 &= \frac23\cdot\frac{72}{35}\,\frac{\mu}{R} \quad &\text{(times $72/35$)} \\
> &= \frac{48}{35}\,\frac{\mu}{R} \quad &\text{(product)} \\
> v_0 &= \sqrt{\frac{48}{35}\,\frac{G M}{R}} \quad &\text{(positive root; $\mu = GM$)}
> \end{aligned}$$
>
> $$\boxed{v_0 = \sqrt{\frac{48\,G M}{35\,R}} = 4\sqrt{\frac{3\,G M}{35\,R}} \simeq 1.1711\sqrt{\frac{G M}{R}}}$$
>
> **Units:** $[G M/R] = [\mathrm{L^3\,M^{-1}\,T^{-2}}][\mathrm{M}][\mathrm{L^{-1}}] = [\mathrm{L^2\,T^{-2}}]$, so $[v_0] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** a little more than the circular speed at the surface (factor 1.17) and less than the escape speed (factor 1.41, Notes.pdf, Eq. 8.21): the seed is on a closed orbit and comes back.

> [!derivation] Check: 3R is the larger turning radius and the seed falls back
> **Law:** turning radii are the roots of the vis-viva equation with zero radial rate
> **Source:** Notes.pdf, Eq. 4.28; Notes.pdf, Eq. 8.19
>
> $$\begin{aligned}
> \xi &= \tfrac12\cdot\frac{48\,\mu}{35\,R} - \frac{\mu}{R} \quad &\text{(energy at launch)} \\
> &= -\frac{11\,\mu}{35\,R} \lt 0 \quad &\text{(fractions)} \\
> \frac{h^2}{2} &= \frac{R^2v_0^2}{8} \quad &\text{($h = Rv_0/2$)} \\
> &= \frac{6\,\mu R}{35} \quad &\text{($v_0^2 = 48\mu/(35R)$)} \\
> \frac{6\,\mu R}{35\,r^2} - \frac{\mu}{r} &= -\frac{11\,\mu}{35\,R} \quad &\text{(energy integral with $\dot r = 0$)} \\
> 11\,r^2 - 35\,R\,r + 6\,R^2 &= 0 \quad &\text{(times $35Rr^2/\mu$; terms moved to the left)} \\
> r &= \frac{35 \pm \sqrt{35^2 - 4\cdot 11\cdot 6}}{22}\,R \quad &\text{(quadratic formula)} \\
> &= \frac{35 \pm 31}{22}\,R \quad &\text{($1225 - 264 = 961 = 31^2$)} \\
> r_a &= 3R, \quad r_p = \frac{2}{11}\,R \quad &\text{(the two roots)}
> \end{aligned}$$
>
> $$\boxed{\xi = -\frac{11\,\mu}{35\,R} \lt 0, \qquad r_p = \frac{2}{11}\,R \lt R \lt r_a = 3R}$$
>
> **Units:** $[\xi] = [\mu/R] = [\mathrm{L^2\,T^{-2}}]$; $r_p$ and $r_a$ in $[\mathrm{L}]$
> **Meaning:** the energy is negative, so the orbit is an ellipse; $3R$ is its larger turning radius, the apocentre, consistent with the data. The pericentre lies inside the asteroid: after the apocentre the seed comes down and hits the surface before reaching it.

![[attachments/EM-SOL/p44-orbit.svg]]

| Part of the statement | Answer |
| :--- | :--- |
| Launch speed | $v_0 = \sqrt{\dfrac{48\,GM}{35\,R}} \simeq 1.1711\sqrt{GM/R}$ |
| Intermediate results | $h = \frac12 Rv_0$; speed at the apocentre $v_a = v_0/6$; $\xi = -\frac{11}{35}\,GM/R$; pericentre of the full ellipse $\frac{2}{11}R$ (inside the asteroid); eccentricity $\frac{31}{35}$ |

**Check against the official key:** Problems.pdf, p. 76 lists item 44 with no answer, so there is no key to compare with. Independent checks: the orbit equation of Notes.pdf, Eq. 8.13, fitted to the launch data alone, gives back the apocentre $3R$ (box below); the semi-major axis gives back the energy through Notes.pdf, Eq. 8.19 (box below); and a direct fourth-order Runge-Kutta integration of the equations of motion (unit values $\mu$ and $R$ of 1, step $10^{-5}$) from the launch data with the speed found reaches the largest distance $3.0000R$ with the speed $0.16667v_0$, at $42.1^\circ$ from the launch point, and lands after $11.27\sqrt{R^3/(GM)}$.

> [!derivation] Independent check with the conic of Kepler's problem
> **Law:** orbit equation of Kepler's problem and its first integral; launch data as initial conditions
> **Source:** Notes.pdf, Eq. 8.10; Notes.pdf, Eq. 8.13; Notes.pdf, Eq. 8.14
>
> $$\begin{aligned}
> u &= \frac{\mu}{h^2}\left[1 + e\cos\left(\theta + \psi\right)\right], \quad u' = -\frac{\mu e}{h^2}\sin\left(\theta + \psi\right) \quad &\text{(Eq. 8.13 and its derivative; $u = 1/r$)} \\
> \left(u - \frac{\mu}{h^2}\right)^2 + u'^2 &= \left(\frac{\mu e}{h^2}\right)^2 \quad &\text{(squared and added; $\cos^2 + \sin^2 = 1$)} \\
> u_0 &= \frac1R \quad &\text{(launch point)} \\
> u_0' &= -\frac{\dot r(0)}{h} \quad &\text{($\dot r = -h\,u'$, Eq. 8.10)} \\
> &= -\frac{\sqrt3\,v_0/2}{R\,v_0/2} = -\frac{\sqrt3}{R} \quad &\text{(launch data; $v_0/2$ cancelled)} \\
> \frac{\mu}{h^2} &= \frac{\mu}{12\,\mu R/35} \quad &\text{($h^2 = 12\,\mu R/35$, previous box)} \\
> &= \frac{35}{12\,R} \quad &\text{($\mu$ cancelled)} \\
> \left(\frac{\mu e}{h^2}\right)^2 &= \left(\frac{1}{R} - \frac{35}{12R}\right)^2 + \frac{3}{R^2} \quad &\text{(second row with the launch data)} \\
> &= \frac{529 + 432}{144\,R^2} = \frac{961}{144\,R^2} \quad &\text{(common denominator $144R^2$)} \\
> \frac{\mu e}{h^2} &= \frac{31}{12\,R} \quad &\text{(positive square root)} \\
> e &= \frac{31}{12R}\cdot\frac{12R}{35} = \frac{31}{35} \quad &\text{(divided by $\mu/h^2$)} \\
> r_a &= \frac{h^2/\mu}{1 - e} \quad &\text{(Eq. 8.14 at the apocentre, cosine equal to $-1$)} \\
> &= \frac{12R/35}{4/35} = 3R \quad &\text{($h^2/\mu = 12R/35$, $1 - e = 4/35$)}
> \end{aligned}$$
>
> $$\boxed{e = \frac{31}{35}, \qquad p = \frac{h^2}{\mu} = \frac{12}{35}\,R, \qquad r_a = \frac{p}{1 - e} = 3R}$$
>
> **Units:** $[u] = [u'] = [\mu/h^2] = [\mathrm{L^{-1}}]$; $e$ dimensionless
> **Meaning:** the conic through the launch point with the launch velocity has exactly the apocentre of the statement: a second derivation, independent of the energy balance, confirms the speed found.

> [!derivation] Independent check with the semi-major axis
> **Law:** semi-major axis from the apsides; constant of the vis-viva equation
> **Source:** Notes.pdf, Eq. 8.15; Notes.pdf, Eq. 8.19
>
> $$\begin{aligned}
> 2a_o &= r_p + r_a \quad &\text{(Eq. 8.15, $a_o$ the semi-major axis)} \\
> &= \frac{2}{11}\,R + 3R = \frac{35}{11}\,R \quad &\text{(apsides of the turning-radius box)} \\
> -\frac{\mu}{2a_o} &= -\frac{11\,\mu}{35\,R} \quad &\text{(constant of Eq. 8.19)}
> \end{aligned}$$
>
> $$\boxed{-\frac{\mu}{2a_o} = -\frac{11\,\mu}{35\,R} = \xi}$$
>
> **Units:** $[\mu/a_o] = [\mathrm{L^2\,T^{-2}}]$
> **Meaning:** the energy computed from the launch data equals the energy that Kepler's problem assigns to an ellipse with these apsides.

> [!derivation] Check: position of the apocentre and of the landing point
> **Law:** orbit equation of Kepler's problem at the launch point; symmetry of the conic about its apse line
> **Source:** Notes.pdf, Eq. 8.10; Notes.pdf, Eq. 8.13; Notes.pdf, Eq. 8.14
>
> Write $\nu = \theta + \psi$ for the angle measured from the pericentre, so that $\nu_0 = \psi$ at the launch point.
>
> $$\begin{aligned}
> \frac1R &= \frac{1}{p}\left(1 + e\cos\nu_0\right) \quad &\text{(Eq. 8.13 at launch, $p = h^2/\mu$)} \\
> \cos\nu_0 &= \frac{p/R - 1}{e} \quad &\text{(solved for the cosine)} \\
> &= \frac{12/35 - 1}{31/35} = -\frac{23}{31} \quad &\text{($p = 12R/35$, $e = 31/35$)} \\
> \dot r(0) &= h\,\frac{e}{p}\sin\nu_0 \quad &\text{($\dot r = -h\,u'$, Eq. 8.10, with $u'$ of the conic check box)} \\
> \sin\nu_0 &\gt 0 \quad &\text{(the seed climbs at launch: $\dot r(0) = v_0\sin\gamma \gt 0$)} \\
> \sin\nu_0 &= \sqrt{1 - \frac{529}{961}} = \frac{\sqrt{432}}{31} = \frac{12\sqrt3}{31} \quad &\text{(positive root)} \\
> \nu_0 &= \arccos\left(-\frac{23}{31}\right) = 137.9^\circ \quad &\text{(second quadrant: negative cosine, positive sine)} \\
> \theta_a &= 180^\circ - \nu_0 = 42.1^\circ \quad &\text{(apocentre at $\nu = 180^\circ$)} \\
> \nu_L &= 360^\circ - \nu_0 \quad &\text{(second root of $r = R$: the conic is symmetric about its apse line)} \\
> \theta_L &= \nu_L - \nu_0 = 2\,\theta_a = 84.2^\circ \quad &\text{(angle swept from launch to landing)}
> \end{aligned}$$
>
> $$\boxed{\cos\nu_0 = -\frac{23}{31}, \quad \nu_0 = 137.9^\circ, \quad \text{apocentre at } \theta_a = 42.1^\circ, \quad \text{landing at } \theta_L = 84.2^\circ}$$
>
> **Units:** $p/R$ and $e$ dimensionless; angles in degrees
> **Meaning:** the seed reaches its largest distance after turning $42.1^\circ$ about the centre (the value found by the numerical integration) and lands, by symmetry, $84.2^\circ$ away from the Prince; the sine of the launch anomaly agrees with the radial rate of the conic check box, whose $u_0'$ gives the same $12\sqrt3/31$.

> [!derivation] Limiting cases of the general launch speed
> **Law:** the same two first integrals with the apocentre and the launch angle kept as symbols
> **Source:** Notes.pdf, Eq. 8.7; Notes.pdf, Eq. 8.19; Notes.pdf, Eq. 8.20; Notes.pdf, Eq. 8.21
>
> $$\begin{aligned}
> v_a &= \frac{R}{r_a}\,v_0\cos\gamma \quad &\text{(areal integral: $R\,v_0\cos\gamma = r_a v_a$)} \\
> \tfrac12\,v_0^2\left(1 - \frac{R^2}{r_a^2}\cos^2\gamma\right) &= \mu\left(\frac1R - \frac{1}{r_a}\right) \quad &\text{(vis-viva at both points, terms collected)} \\
> v_0^2 &= \frac{2\mu\left(1/R - 1/r_a\right)}{1 - \left(R/r_a\right)^2\cos^2\gamma} \quad &\text{(solved)} \\
> r_a \to \infty:\quad v_0^2 &\to \frac{2\mu}{R} \quad &\text{(escape speed, Eq. 8.21)} \\
> \gamma = 90^\circ:\quad v_0^2 &= 2\mu\left(\frac1R - \frac{1}{r_a}\right) \quad &\text{(vertical throw: $\cos\gamma = 0$)} \\
> \gamma = 0:\quad v_0^2 &= \frac{2\mu\left(r_a - R\right)}{R\,r_a}\cdot\frac{r_a^2}{\left(r_a - R\right)\left(r_a + R\right)} \quad &\text{(common denominators; difference of squares)} \\
> &= \frac{2\mu\,r_a}{R\left(r_a + R\right)} \quad &\text{(common factors cancelled)} \\
> \gamma = 0,\ r_a \to R:\quad v_0^2 &\to \frac{\mu}{R} \quad &\text{(circular speed, Eq. 8.20)} \\
> r_a = 3R,\ \gamma = 60^\circ:\quad v_0^2 &= \frac{2\mu\cdot\frac{2}{3R}}{1 - \frac19\cdot\frac14} \quad &\text{(the case of the statement)} \\
> &= \frac{4\mu/(3R)}{35/36} = \frac{48\,\mu}{35\,R} \quad &\text{(fractions)}
> \end{aligned}$$
>
> $$\boxed{v_0^2 = \frac{2\mu\left(1/R - 1/r_a\right)}{1 - \left(R/r_a\right)^2\cos^2\gamma}: \ \text{escape speed for } r_a \to \infty, \ \text{circular speed for } \gamma = 0,\ r_a \to R}$$
>
> **Units:** $[\mu/R] = [\mathrm{L^2\,T^{-2}}]$; the denominator is dimensionless
> **Meaning:** the general formula reduces to the escape speed when the apocentre goes to infinity, to the energy balance of a vertical flight when the throw is vertical (no horizontal speed at the top), and to the circular speed for a horizontal throw that never climbs; it gives back the result of the statement.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Orbit of the baobab seed, apocentre 3R (Problem 44)", "intro": "Unit values μ = GM = 1 m³/s² and R = 1 m, with γ = 60° and the apocentre 3R of the statement. The archetype draws the orbit centred at the origin of the view: the centre O of the asteroid is the focus, 31R/22 from the centre of the ellipse, and the pink arrow OP goes from O to the seed (the archetype's arrow r starts at the centre of the ellipse). The asteroid itself is not drawn, and the seed flies only on the arc outside it, between the launch point and the landing point. The slider is the parameter of the ellipse; the default is the launch point, where r = R and e_t makes 60° with the local horizontal. The archetype's speed assumes a uniform parameter and is not the orbital speed: use the readouts.", "params": {"curve": "ellipse", "a": 1.590909091, "b": 0.738548946, "rate": 1, "accel": 0, "umin": -114.793862, "umax": 245.206138, "extent": 2.0, "mu": 1.0, "R": 1.0, "ra": 3.0, "gam": 60.0, "fc": 1.409090909, "ecc": 0.885714286, "p": 0.342857143}, "defaults": {"u": 65.206138}, "view": "top", "sliders": {"u": {"label": "Parameter of the ellipse"}}, "readouts": [{"label": "Launch speed v0 = √(48μ/(35R))", "expr": "sqrt(48*mu/(35*R))", "unit": "m/s", "digits": 4}, {"label": "General formula v0² = 2μ(1/R − 1/r_a)/(1 − (R/r_a)² cos²γ)", "expr": "sqrt(2*mu*(1/R - 1/ra)/(1 - (R/ra)^2*cos(rad(gam))^2))", "unit": "m/s", "digits": 4}, {"label": "Areal constant h = R v0 cos γ", "expr": "R*sqrt(48*mu/(35*R))*cos(rad(gam))", "unit": "m²/s", "digits": 4}, {"label": "Speed at the apocentre v_a = v0/6", "expr": "sqrt(48*mu/(35*R))/6", "unit": "m/s", "digits": 4}, {"label": "Energy ξ = −11μ/(35R)", "expr": "-11*mu/(35*R)", "unit": "m²/s²", "digits": 4}, {"label": "Distance r = |OP| from the drawing", "expr": "sqrt((x - fc)^2 + y^2)", "unit": "m", "digits": 4}, {"label": "Conic r = p/(1 + e cos ν), p = 12R/35, e = 31/35", "expr": "p/(1 + ecc*cos(atan2(y, x - fc)))", "unit": "m", "digits": 4}, {"label": "Anomaly ν from the pericentre", "expr": "deg(atan2(y, x - fc))", "unit": "deg", "digits": 2}, {"label": "Angle from the launch point θ = ν − ν0, ν0 = arccos(−23/31)", "expr": "deg(atan2(sin(atan2(y, x - fc) - acos(-23/31)), cos(atan2(y, x - fc) - acos(-23/31))))", "unit": "deg", "digits": 2}, {"label": "Speed from the energy integral √(2(ξ + μ/r))", "expr": "sqrt(2*(-11*mu/(35*R) + mu/sqrt((x - fc)^2 + y^2)))", "unit": "m/s", "digits": 4}, {"label": "Angle of e_t above the local horizontal (60° at launch)", "expr": "deg(asin((-a*sin(u)*(x - fc) + b*cos(u)*y)/(sqrt(a^2*sin(u)^2 + b^2*cos(u)^2)*sqrt((x - fc)^2 + y^2))))", "unit": "deg", "digits": 2}, {"label": "Apocentre at θ_a = 180° − ν0 (landing at 2θ_a)", "expr": "180 - deg(acos(-23/31))", "unit": "deg", "digits": 2}], "vectors": [{"label": "OP", "at": ["fc", "0", "0"], "comp": ["x - fc", "y", "0"], "scale": 1, "cls": "m3-w m3-mid"}]}

