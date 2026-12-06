---
type: problem
subject: Engineering Mechanics
unit: 4
id: prob-42
title: "Problem 42: Particle Attracted to the Origin (Advanced General Power Law)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 42: Particle Attracted to the Origin (Advanced General Power Law)"
heading_solution: "Problem 42: Particle Attracted to the Origin (Advanced General Power Law)"
tags: [engineering-mechanics, problem, topic-4]
---
# Problem 42: Particle Attracted to the Origin (Advanced General Power Law)

## Statement

*(Advanced problem.)* A point particle $P$ of mass $m$ is attracted by the origin of coordinates $O$ of the inertial reference frame $S_0$ by a force with magnitude

$$ F = \frac{m\mu}{r^\alpha} $$

where $r$ is the distance between $O$ and $P$, and $\mu, \alpha$ are known constants.

> [!note] Notation.
> The official text writes $F = m\alpha/r^\beta$ (strength $\alpha$, exponent $\beta$) and asks for $\beta = 1, 2, 3, 4$. Here the strength is called $\mu$ and the exponent $\alpha$, so the cases "$\alpha = 1, 2, 3, 4$" below are the official $\beta = 1, 2, 3, 4$, and $\mu/h^2$ is the official $\alpha/h^2$.

* **(a)** Show that the angular momentum vector and the mechanical energy of $P$ are conserved quantities of motion, and that the motion of $P$ occurs in a plane.
* **(b)** Using polar coordinates $(r, \theta)$ in the plane of motion, find a second-order differential equation to solve for $u \equiv 1/r$ as a function of $\theta$ (i.e., $u = u(\theta)$).
* **(c)** Find a first integral of this equation and discuss the limits of motion of $u$ as a function of $\mu/h^2$, $\alpha$, and the value of $u$ and $u' \equiv du/d\theta$ at $t = 0$, where $h$ is the magnitude of the angular momentum vector about the origin per unit mass. For $\alpha = 1, 2, 3,$ and $4$, determine under which conditions: (i) the particle escapes to infinity ($u = 0$); (ii) the particle reaches $r = 0$ ($u \to \infty$); (iii) the particle oscillates between two values of $u$.

*Hint: try to solve first the problem with $\alpha = 2$, and then try the other values.*

---


## Solution

### Reference Frames, Bases and Coordinates

A point particle $P$ of mass $m$ is attracted by the origin $O$ of the inertial frame $S_0$ by a force of magnitude $m\mu/r^\alpha$, where $r$ is the distance from $O$ to $P$ (Problems.pdf, p. 29; the official text calls the strength $\alpha$ and the exponent $\beta$, see the notation note of the Problem Set). The statement asks to prove that the angular momentum and the mechanical energy are conserved and that the motion is planar, to find the second-order equation of $u$ as a function of $\theta$, and to discuss with a first integral when the particle escapes, reaches $O$ or oscillates, for the exponents 1, 2, 3 and 4. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7, and the derivation of the central force problem of Notes.pdf, Sec. 4.8.1 and Notes.pdf, Sec. 8.3, with the general exponent in place of the inverse square.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the attracting centre (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$, right-handed; $\mathbf k$ is taken along the angular momentum $\mathbf H_{O,0}$, which part (a) proves to be constant, so that the plane of the motion is the plane $Oxy$ (Notes.pdf, Sec. 8.2) |
| Polar basis | $\mathcal B_1 = \{\mathbf e_r, \mathbf e_\theta, \mathbf k\}$, $\mathcal B_0$ turned by $\theta$ about $\mathbf k$; $\mathbf e_r$ points from $O$ towards $P$ (Notes.pdf, Eq. 8.2) |
| Coordinates | $r$, the distance $OP$; $\theta$, the polar angle of $P$ measured from $\mathbf i$, counterclockwise about $\mathbf k$; $u = 1/r$ and $u' = du/d\theta$ (statement) |
| Hypotheses | $S_0$ inertial; $\mu \gt 0$ (attraction) and the exponent $\alpha$ constant, discussed for $\alpha = 1, 2, 3, 4$; no other force acts; $h \ne 0$ in parts (b) and (c) (with zero angular momentum the motion is radial: last limiting case) |
| Constraints | none: $P$ is a free particle ([Lecture 3, Slide 4]) |
| Degrees of freedom | 3 in space; 2 in the plane of the motion ($r$, $\theta$) once part (a) has proved that the motion is planar |
| Data | $m$ [kg], $\mu$ [m$^{\alpha+1}$ s$^{-2}$], $\alpha$ [1]; initial values $u_0 = u(0)$ [m$^{-1}$] and $u_0' = u'(0)$ [m$^{-1}$] |
| Derived constants | $h = \lvert\mathbf r_0^P\times\mathbf v_0^P\rvert$, angular momentum about $O$ per unit mass [m$^2$ s$^{-1}$]; $K = \mu/h^2$ [m$^{\alpha-3}$], the parameter of the discussion (the "$\mu/h^2$" of the statement) |
| Applied force | the attraction $\mathbf F = -\dfrac{m\mu}{r^\alpha}\,\mathbf e_r$, from $P$ towards $O$ |
| Constraint and inertia forces | none: no constraint, and $S_0$ is inertial |

![[attachments/EM-SOL/p42-plane.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p42-rotation-k.svg]]

> [!derivation] Polar basis: rotation about k
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 8.2
>
> View along $\mathbf k$, which points out of the paper (⊙) because it is the cross product of $\mathbf i$ (to the right) and $\mathbf j$ (up): a positive rotation about $\mathbf k$ is counterclockwise, as $\theta$ in the figure. $\mathbf e_r$ is $\mathbf i$ turned by $\theta$: in its right triangle the hypotenuse is 1, the adjacent leg $\cos\theta$ lies along $\mathbf i$ and the opposite leg $\sin\theta$ along $\mathbf j$. $\mathbf e_\theta$ is $\mathbf j$ turned by $\theta$: the adjacent leg $\cos\theta$ lies along $\mathbf j$ and the opposite leg $\sin\theta$ along minus $\mathbf i$, because the upward vector turned counterclockwise leans to the left (the minus sign).
>
> $$\begin{aligned}
> \mathbf e_r &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j \quad &\text{(right triangle of $\mathbf e_r$: adjacent leg on $\mathbf i$, opposite leg on $\mathbf j$)} \\
> \mathbf e_\theta &= -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(right triangle of $\mathbf e_\theta$: opposite leg on $-\mathbf i$, adjacent leg on $\mathbf j$)} \\
> \mathbf e_r\times\mathbf e_\theta &= \cos^2\theta\,\mathbf i\times\mathbf j - \sin^2\theta\,\mathbf j\times\mathbf i \quad &\text{(distributive law; $\mathbf i\times\mathbf i = \mathbf j\times\mathbf j = \mathbf 0$)} \\
> &= \left(\cos^2\theta + \sin^2\theta\right)\mathbf k = \mathbf k \quad &\text{(right-handed: $\mathbf j\times\mathbf i = -\mathbf k$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos\theta\cdot\cos\theta - \left(-\sin\theta\right)\sin\theta\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\theta + \sin^2\theta = 1 \quad &\text{(row 1 times row 1)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{12} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(row 1 times row 2; row 3 is the unit row of $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** the columns of the matrix are $\mathbf e_r$, $\mathbf e_\theta$ and $\mathbf k$ written in $\mathcal B_0$; $\mathbf e_r$ follows the particle and $\mathbf e_\theta$ is perpendicular to it in the plane of the motion.

> [!derivation] Position vector of the particle
> **Law:** position vector of a point particle; polar coordinates in the plane of the motion
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 8.3
>
> In the plane of the motion the segment $OP$ is the hypotenuse $r$ of the right triangle whose leg along $\mathbf i$ is $r\cos\theta$ (adjacent to $\theta$) and whose leg along $\mathbf j$ is $r\sin\theta$ (opposite to $\theta$).
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} \quad &\text{(definition, Eq. 2.2)} \\
> &= r\,\mathbf e_r \quad &\text{($\mathbf e_r$ is the unit vector from $O$ towards $P$)} \\
> &= r\cos\theta\,\mathbf i + r\sin\theta\,\mathbf j \quad &\text{($\mathbf e_r$ in $\mathcal B_0$)} \\
> \mathbf r_0^P\cdot\mathbf r_0^P &= r^2\cos^2\theta + r^2\sin^2\theta \quad &\text{(components squared and added)} \\
> &= r^2 \quad &\text{($\cos^2\theta + \sin^2\theta = 1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = r\,\mathbf e_r = r\cos\theta\,\mathbf i + r\sin\theta\,\mathbf j, \qquad \lvert\mathbf r_0^P\rvert = r}$$
>
> **Units:** $[r] = [\mathrm{L}]$
> **Meaning:** the position has only a radial component; the attraction acts along minus $\mathbf e_r$, that is along the line $PO$: it is a central force.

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
> **Meaning:** both unit vectors turn with the particle at the rate $\dot\theta$; $\mathbf k$ is fixed.

> [!derivation] Velocity and acceleration of the particle
> **Law:** time derivatives of the position vector in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Eq. 8.3
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(r\,\mathbf e_r\right) \quad &\text{(definition, Eq. 2.3)} \\
> &= \dot r\,\mathbf e_r + r\,\dot{\mathbf e}_r \quad &\text{(product rule)} \\
> &= \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta \quad &\text{($\dot{\mathbf e}_r = \dot\theta\,\mathbf e_\theta$)} \\
> \mathbf a_0^P &= \ddot r\,\mathbf e_r + \dot r\,\dot{\mathbf e}_r + \dot r\dot\theta\,\mathbf e_\theta + r\ddot\theta\,\mathbf e_\theta + r\dot\theta\,\dot{\mathbf e}_\theta \quad &\text{(Eq. 2.4; product rule on each term)} \\
> &= \ddot r\,\mathbf e_r + \dot r\dot\theta\,\mathbf e_\theta + \dot r\dot\theta\,\mathbf e_\theta + r\ddot\theta\,\mathbf e_\theta - r\dot\theta^2\,\mathbf e_r \quad &\text{(derivatives of the unit vectors substituted)} \\
> &= \left(\ddot r - r\dot\theta^2\right)\mathbf e_r + \left(r\ddot\theta + 2\dot r\dot\theta\right)\mathbf e_\theta \quad &\text{(grouped along $\mathbf e_r$ and $\mathbf e_\theta$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta, \qquad \mathbf a_0^P = \left(\ddot r - r\dot\theta^2\right)\mathbf e_r + \left(r\ddot\theta + 2\dot r\dot\theta\right)\mathbf e_\theta}$$
>
> **Units:** $[\dot r] = [r\dot\theta] = [\mathrm{L\,T^{-1}}]$; $[\ddot r] = [r\dot\theta^2] = [\dot r\dot\theta] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** $\dot r$ is the rate at which $P$ moves away from $O$ and $r\dot\theta$ the speed at which it turns round $O$; these are the expressions of Notes.pdf, Eq. 8.3.

> [!derivation] Angular momentum per unit mass in polar form
> **Law:** angular momentum about a point, per unit mass; cross products of the polar basis
> **Source:** Notes.pdf, Eq. 4.48; Notes.pdf, Eq. 8.7
>
> $$\begin{aligned}
> \mathbf h &= \mathbf r_0^P\times\mathbf v_0^P \quad &\text{(Eq. 4.48 about $O$, divided by $m$)} \\
> &= r\,\mathbf e_r\times\left(\dot r\,\mathbf e_r + r\dot\theta\,\mathbf e_\theta\right) \quad &\text{(position and velocity substituted)} \\
> &= r\dot r\,\mathbf e_r\times\mathbf e_r + r^2\dot\theta\,\mathbf e_r\times\mathbf e_\theta \quad &\text{(distributive law)} \\
> &= r^2\dot\theta\,\mathbf k \quad &\text{($\mathbf e_r\times\mathbf e_r = \mathbf 0$, $\mathbf e_r\times\mathbf e_\theta = \mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf h = \frac{\mathbf H_{O,0}}{m} = r^2\dot\theta\,\mathbf k, \qquad h = r^2\dot\theta}$$
>
> **Units:** $[r^2\dot\theta] = [\mathrm{L^2\,T^{-1}}]$
> **Meaning:** with $\mathbf k$ along $\mathbf H_{O,0}$ the rate $\dot\theta$ is positive: the particle turns counterclockwise about $\mathbf k$, never backwards.

### Forces and Equations of Motion

The free-body diagram of $P$ shows a single force, the attraction towards $O$. $S_0$ is inertial, so no inertia force acts, and there is no constraint.

![[attachments/EM-SOL/p42-fbd.svg]]

> [!derivation] (a) Torque about O and conservation of the angular momentum
> **Law:** theorem of the angular momentum about a fixed point; moment of a central force
> **Source:** Notes.pdf, Eq. 4.48; Notes.pdf, Eq. 4.53; Notes.pdf, Eq. 4.57; Notes.pdf, Eq. 4.58; [Lecture 4, Slide 5]
>
> The proof uses vectors of $S_0$ in any basis, not the polar coordinates, so it does not assume that the motion is planar. $O$ is fixed, so its velocity is zero.
>
> $$\begin{aligned}
> \mathbf H_{O,0} &= \mathbf r_0^P\times m\,\mathbf v_0^P \quad &\text{(definition, Eq. 4.48)} \\
> \left.\frac{d\mathbf H_{O,0}}{dt}\right|_0 &= \mathbf v_0^P\times m\,\mathbf v_0^P + \mathbf r_0^P\times m\,\mathbf a_0^P \quad &\text{(product rule for the cross product; $O$ fixed)} \\
> &= \mathbf r_0^P\times m\,\mathbf a_0^P \quad &\text{($\mathbf v_0^P\times\mathbf v_0^P = \mathbf 0$)} \\
> &= \mathbf r_0^P\times\mathbf F \quad &\text{(Newton's second law, Notes.pdf, Eq. 4.4)} \\
> &= r\,\mathbf e_r\times\left(-\frac{m\mu}{r^\alpha}\,\mathbf e_r\right) \quad &\text{(position vector and force)} \\
> &= -m\mu\,r^{1-\alpha}\left(\mathbf e_r\times\mathbf e_r\right) \quad &\text{(scalars taken out of the product)} \\
> &= \mathbf 0 \quad &\text{($\mathbf e_r\times\mathbf e_r = \mathbf 0$)} \\
> \left[\mathbf H_{O,0}\right]_0^t &= \int_0^t\mathbf 0\,dt' = \mathbf 0 \quad &\text{(Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\mathbf M_O = \mathbf r_0^P\times\mathbf F = \mathbf 0, \qquad \mathbf H_{O,0} = m\,\mathbf r_0^P\times\mathbf v_0^P = \mathbf H_{O,0}(0) = \text{const}}$$
>
> **Units:** $[\mathbf H_{O,0}] = [\mathrm{M\,L^2\,T^{-1}}]$; $[\mathbf M_O] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the line of action of the attraction always passes through $O$, so it has no moment about $O$: the three components of the angular momentum are conserved (three scalar laws), for any exponent.

> [!derivation] (a) The motion is planar
> **Law:** the angular momentum is perpendicular to the position vector; scalar triple product
> **Source:** Notes.pdf, Sec. 4.8.1; [Lecture 4, Slide 7]
>
> $$\begin{aligned}
> \mathbf r_0^P\cdot\mathbf H_{O,0} &= \mathbf r_0^P\cdot\left(\mathbf r_0^P\times m\,\mathbf v_0^P\right) \quad &\text{(definition of $\mathbf H_{O,0}$)} \\
> &= m\,\mathbf v_0^P\cdot\left(\mathbf r_0^P\times\mathbf r_0^P\right) \quad &\text{(cyclic permutation of the triple product)} \\
> &= 0 \quad &\text{($\mathbf r_0^P\times\mathbf r_0^P = \mathbf 0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P(t)\cdot\mathbf H_{O,0} = 0 \ \text{for all } t, \ \text{with } \mathbf H_{O,0} \ \text{constant}: \ P \ \text{moves in the fixed plane through } O \ \text{perpendicular to } \mathbf H_{O,0}}$$
>
> **Units:** $[\mathrm{L}][\mathrm{M\,L^2\,T^{-1}}]$ on both sides of the zero
> **Meaning:** the vector $\mathbf H_{O,0}$ is fixed by the previous box, and the position stays perpendicular to it: this is the plane $Oxy$ of the table, with $\mathbf k$ along $\mathbf H_{O,0}$. If $\mathbf H_{O,0}$ is zero the velocity is parallel to the position and the particle moves on a fixed line through $O$ (last limiting case).

> [!derivation] (a) Elementary work of the attraction: an exact differential
> **Law:** elementary work of a force; potential energy exists when the work is an exact differential
> **Source:** Notes.pdf, Eq. 4.13; Notes.pdf, Eq. 4.14; Notes.pdf, Sec. 4.4
>
> $$\begin{aligned}
> d\mathbf r_0^P &= dr\,\mathbf e_r + r\,d\mathbf e_r \quad &\text{(differential of $r\,\mathbf e_r$, product rule)} \\
> \mathbf e_r\cdot d\mathbf e_r &= \tfrac12\,d\left(\mathbf e_r\cdot\mathbf e_r\right) \quad &\text{(product rule on the dot product)} \\
> &= \tfrac12\,d(1) = 0 \quad &\text{($\mathbf e_r$ is a unit vector)} \\
> \delta W_0 &= \mathbf F\cdot d\mathbf r_0^P \quad &\text{(Eq. 4.13)} \\
> &= -\frac{m\mu}{r^\alpha}\,\mathbf e_r\cdot\left(dr\,\mathbf e_r + r\,d\mathbf e_r\right) \quad &\text{(force and displacement substituted)} \\
> &= -\frac{m\mu}{r^\alpha}\,dr \quad &\text{($\mathbf e_r\cdot\mathbf e_r = 1$, $\mathbf e_r\cdot d\mathbf e_r = 0$)}
> \end{aligned}$$
>
> $$\boxed{\delta W_0 = -m\mu\,r^{-\alpha}\,dr: \ \text{a function of } r \text{ alone times } dr, \ \text{an exact differential}}$$
>
> **Units:** $[m\mu\,r^{-\alpha}\,dr] = [\mathrm{M}][\mathrm{L^{\alpha+1}\,T^{-2}}][\mathrm{L^{-\alpha}}][\mathrm{L}] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** only the change of the distance to $O$ costs work; the work between two positions depends only on their distances to $O$, not on the path, so the attraction is conservative.

> [!derivation] (a) Potential energy of the attraction
> **Law:** potential energy as minus the work from a reference position; antiderivative and Barrow's rule
> **Source:** Notes.pdf, Eq. 4.14
>
> The work of the previous box is integrated from a reference radius $r_*$, where the potential energy is zero, to the radius $r$; $s$ is the integration variable.
>
> $$\begin{aligned}
> V_0(r) &= -\int_{r_*}^{r}\left(-m\mu\,s^{-\alpha}\right)ds \quad &\text{(Eq. 4.14 with the work of the previous box)} \\
> &= m\mu\int_{r_*}^{r}s^{-\alpha}\,ds \quad &\text{(the two minus signs cancel)} \\
> \alpha \ne 1:\quad V_0(r) &= m\mu\left[\frac{s^{1-\alpha}}{1-\alpha}\right]_{r_*}^{r} \quad &\text{(antiderivative of $s^{-\alpha}$)} \\
> &= m\mu\,\frac{r^{1-\alpha} - r_*^{1-\alpha}}{1-\alpha} \quad &\text{(Barrow's rule)} \\
> \alpha \gt 1,\ r_*\to\infty:\quad V_0(r) &= \frac{m\mu\,r^{1-\alpha}}{1-\alpha} \quad &\text{($r_*^{1-\alpha}\to 0$ because $1-\alpha \lt 0$)} \\
> &= -\frac{m\mu}{(\alpha-1)\,r^{\alpha-1}} \quad &\text{(sign moved to the denominator)} \\
> \alpha = 1:\quad V_0(r) &= m\mu\left[\ln s\right]_{r_*}^{r} \quad &\text{(antiderivative of $s^{-1}$)} \\
> &= m\mu\ln\frac{r}{r_*} \quad &\text{(Barrow's rule; difference of logarithms)} \\
> \alpha \gt 1:\quad \frac{dV_0}{dr} &= -\frac{m\mu}{\alpha-1}\left(1-\alpha\right)r^{-\alpha} \quad &\text{(derivative of the power $r^{1-\alpha}$)} \\
> &= m\mu\,r^{-\alpha} \quad &\text{($(1-\alpha)/(\alpha-1) = -1$)} \\
> \alpha = 1:\quad \frac{dV_0}{dr} &= \frac{m\mu}{r} \quad &\text{(derivative of the logarithm)}
> \end{aligned}$$
>
> $$\boxed{V_0(r) = -\frac{m\mu}{(\alpha-1)\,r^{\alpha-1}} \ (\alpha = 2, 3, 4), \qquad V_0(r) = m\mu\ln\frac{r}{r_*} \ (\alpha = 1), \qquad \frac{dV_0}{dr} = m\mu\,r^{-\alpha}}$$
>
> **Units:** $[m\mu\,r^{1-\alpha}] = [\mathrm{M}][\mathrm{L^{\alpha+1}\,T^{-2}}][\mathrm{L^{1-\alpha}}] = [\mathrm{M\,L^2\,T^{-2}}]$; the logarithm is of a ratio of lengths
> **Meaning:** minus the derivative of the potential is the radial component of the force, as it must be. For the exponents above 1 the potential tends to zero far away; for the exponent 1 it grows without bound with $r$, which will forbid the escape.

> [!derivation] (a) Conservation of the mechanical energy
> **Law:** theorem of the kinetic energy; the attraction derives from the potential of the previous box; Barrow's rule
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\tfrac12 m\,\mathbf v_0^P\cdot\mathbf v_0^P\right) &= m\,\mathbf a_0^P\cdot\mathbf v_0^P \quad &\text{(product rule on the dot product)} \\
> &= \mathbf F\cdot\mathbf v_0^P \quad &\text{(Newton's second law, Eq. 4.11)} \\
> &= -\frac{m\mu}{r^\alpha}\,\mathbf e_r\cdot\mathbf v_0^P \quad &\text{(force substituted)} \\
> \mathbf r_0^P\cdot\mathbf v_0^P &= \tfrac12\,\frac{d}{dt}\left(\mathbf r_0^P\cdot\mathbf r_0^P\right) \quad &\text{(product rule on the dot product)} \\
> &= \tfrac12\,\frac{d}{dt}\left(r^2\right) \quad &\text{($\mathbf r_0^P\cdot\mathbf r_0^P = r^2$)} \\
> &= r\dot r \quad &\text{(chain rule)} \\
> \mathbf e_r\cdot\mathbf v_0^P &= \dot r \quad &\text{(divided by $r$; $\mathbf e_r$ is $\mathbf r_0^P/r$)} \\
> \frac{d}{dt}\left(\tfrac12 m\,\mathbf v_0^P\cdot\mathbf v_0^P\right) &= -m\mu\,r^{-\alpha}\,\dot r \quad &\text{(substituted)} \\
> &= -\frac{dV_0}{dr}\,\dot r \quad &\text{(derivative of the potential, previous box)} \\
> &= -\frac{d}{dt}V_0\big(r(t)\big) \quad &\text{(chain rule)} \\
> \frac{d}{dt}\left(\tfrac12 m\,\mathbf v_0^P\cdot\mathbf v_0^P + V_0\right) &= 0 \quad &\text{(both terms on the left)} \\
> \left[\tfrac12 m\,\mathbf v_0^P\cdot\mathbf v_0^P + V_0\right]_0^t &= 0 \quad &\text{(Barrow's rule between $0$ and $t$)}
> \end{aligned}$$
>
> $$\boxed{E_0 = \tfrac12 m\,\mathbf v_0^P\cdot\mathbf v_0^P + V_0(r) = \text{const}}$$
>
> **Units:** $[\tfrac12 m v^2] = [V_0] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the only force does work that depends on the distance to $O$ alone, so the kinetic energy gained when $P$ falls towards $O$ is exactly the potential energy lost: the mechanical energy is a second conserved quantity. This completes part (a).

> [!derivation] Newton's second law in the plane of the motion
> **Law:** Newton's second law in an inertial frame, projected on the polar basis
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 8.4; Notes.pdf, Eq. 8.5; Notes.pdf, Eq. 8.6
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -\frac{m\mu}{r^\alpha}\,\mathbf e_r \quad &\text{(the only force; Eq. 4.4)} \\
> \mathbf e_r:\ m\left(\ddot r - r\dot\theta^2\right) &= -\frac{m\mu}{r^\alpha} \quad &\text{(dot product with $\mathbf e_r$)} \\
> \mathbf e_\theta:\ m\left(r\ddot\theta + 2\dot r\dot\theta\right) &= 0 \quad &\text{(dot product with $\mathbf e_\theta$)} \\
> \mathbf k:\ 0 &= 0 \quad &\text{(planar motion: no component along $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{\ddot r - r\dot\theta^2 = -\frac{\mu}{r^\alpha}, \qquad r\ddot\theta + 2\dot r\dot\theta = 0}$$
>
> **Units:** $[\ddot r] = [r\dot\theta^2] = [\mu\,r^{-\alpha}] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** two equations for the two unknown functions $r(t)$ and $\theta(t)$; with the exponent 2 they are Notes.pdf, Eq. 8.5 and Eq. 8.6.

> [!derivation] Areal integral: the angular momentum per unit mass is constant
> **Law:** the transverse equation times r is an exact derivative; Barrow's rule
> **Source:** Notes.pdf, Eq. 8.6; Notes.pdf, Eq. 8.7; [Lecture 4, Slide 12]
>
> $$\begin{aligned}
> \frac{d}{dt}\left(r^2\dot\theta\right) &= 2r\dot r\dot\theta + r^2\ddot\theta \quad &\text{(product rule; chain rule on $r^2$)} \\
> &= r\left(r\ddot\theta + 2\dot r\dot\theta\right) \quad &\text{(common factor $r$)} \\
> &= 0 \quad &\text{(transverse equation)} \\
> \left[r^2\dot\theta\right]_0^t &= 0 \quad &\text{(Barrow's rule)} \\
> \dot\theta &= \frac{h}{r^2} = h\,u^2 \quad &\text{(the constant is $h$, kinematics box; $u = 1/r$)}
> \end{aligned}$$
>
> $$\boxed{r^2\dot\theta = h = \text{const}, \qquad \dot\theta = h\,u^2}$$
>
> **Units:** $[h] = [\mathrm{L^2\,T^{-1}}]$; $[h\,u^2] = [\mathrm{L^2\,T^{-1}}][\mathrm{L^{-2}}] = [\mathrm{T^{-1}}]$
> **Meaning:** the $\mathbf k$ component of the conserved angular momentum of part (a), per unit mass; the angular rate grows as the particle approaches $O$.

> [!derivation] (b) Second-order equation for u as a function of theta
> **Law:** change of independent variable from t to theta (chain rule); radial equation of motion
> **Source:** Notes.pdf, Eq. 8.9; Notes.pdf, Eq. 8.10; Notes.pdf, Eq. 8.11; Notes.pdf, Eq. 8.12; [Lecture 4, Slide 13]
>
> With $h$ nonzero the rate $\dot\theta = hu^2$ never vanishes, so $\theta$ grows monotonically with $t$ and can replace it as the independent variable: $u = u(\theta(t))$, and primes are derivatives with respect to $\theta$.
>
> $$\begin{aligned}
> \dot r &= \frac{d}{dt}\left(u^{-1}\right) = -u^{-2}\,\dot u \quad &\text{(chain rule on $r = u^{-1}$)} \\
> \dot u &= u'\,\dot\theta \quad &\text{(chain rule on $u(\theta(t))$)} \\
> \dot r &= -u^{-2}\,u'\,h\,u^2 \quad &\text{($\dot\theta = hu^2$ substituted)} \\
> &= -h\,u' \quad &\text{($u^{-2}u^2 = 1$)} \\
> \ddot r &= -h\,\frac{d}{dt}\left(u'\right) \quad &\text{($h$ constant)} \\
> &= -h\,u''\,\dot\theta \quad &\text{(chain rule on $u'(\theta(t))$)} \\
> &= -h^2u^2\,u'' \quad &\text{($\dot\theta = hu^2$)} \\
> r\dot\theta^2 &= u^{-1}\left(h\,u^2\right)^2 \quad &\text{($r = u^{-1}$, $\dot\theta = hu^2$)} \\
> &= h^2u^3 \quad &\text{(powers of $u$ collected)} \\
> -h^2u^2\,u'' - h^2u^3 &= -\mu\,u^\alpha \quad &\text{(radial equation; $r^{-\alpha} = u^\alpha$)} \\
> u'' + u &= \frac{\mu}{h^2}\,u^{\alpha-2} \quad &\text{(divided by $-h^2u^2$)}
> \end{aligned}$$
>
> $$\boxed{u'' + u = K\,u^{\alpha-2}, \qquad K = \frac{\mu}{h^2}}$$
>
> **Units:** $[u''] = [u] = [\mathrm{L^{-1}}]$ ($\theta$ is dimensionless); $[K\,u^{\alpha-2}] = [\mathrm{L^{\alpha+1}\,T^{-2}}][\mathrm{L^{-4}\,T^{2}}][\mathrm{L^{2-\alpha}}] = [\mathrm{L^{-1}}]$
> **Meaning:** the equation of the orbit, free of time. For the exponent 2 it is the linear equation of a forced harmonic oscillator, Notes.pdf, Eq. 8.12; for 3 it is linear and homogeneous; for 1 and 4 it is nonlinear.

### Answers and Checks

#### (c) First integral and limits of the motion

> [!derivation] First integral of the equation of u
> **Law:** the equation multiplied by 2u' is an exact derivative (chain rule); Barrow's rule between 0 and theta
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 8.12
>
> Write $\Phi(u)$ for an antiderivative of $u^{\alpha-2}$: $\Phi(u) = u^{\alpha-1}/(\alpha-1)$ for $\alpha \ne 1$ and $\Phi(u) = \ln(u/u_0)$ for $\alpha = 1$; in both cases its derivative is $u^{\alpha-2}$.
>
> $$\begin{aligned}
> 2u'u'' + 2u\,u' &= 2K\,u^{\alpha-2}\,u' \quad &\text{(equation of part (b) times $2u'$)} \\
> \frac{d}{d\theta}\left(u'^2\right) &= 2u'u'' \quad &\text{(chain rule)} \\
> \frac{d}{d\theta}\left(u^2\right) &= 2u\,u' \quad &\text{(chain rule)} \\
> \frac{d}{d\theta}\,\Phi(u) &= u^{\alpha-2}\,u' \quad &\text{(chain rule; $\Phi'(u) = u^{\alpha-2}$)} \\
> \frac{d}{d\theta}\left[u'^2 + u^2 - 2K\,\Phi(u)\right] &= 0 \quad &\text{(the first row is this sum of derivatives)} \\
> \left[u'^2 + u^2 - 2K\,\Phi(u)\right]_0^\theta &= 0 \quad &\text{(Barrow's rule)} \\
> u'^2 + W(u) &= u_0'^2 + W(u_0) \quad &\text{(with $W(u) \equiv u^2 - 2K\,\Phi(u)$)}
> \end{aligned}$$
>
> $$\boxed{u'^2 + W(u) = E^*, \qquad W(u) = u^2 - 2K\,\Phi(u), \qquad E^* = u_0'^2 + W(u_0)}$$
>
> **Units:** $[u'^2] = [u^2] = [\mathrm{L^{-2}}]$; $[K\,\Phi] = [\mathrm{L^{\alpha-3}}][\mathrm{L^{1-\alpha}}] = [\mathrm{L^{-2}}]$ (for the exponent 1, $K$ is in $\mathrm{L^{-2}}$ and $\Phi$ is dimensionless)
> **Meaning:** a first-order equation for $u(\theta)$: $u'$ is known from $u$ alone, and the constant $E^*$ is fixed by the values $u_0$ and $u_0'$ at the initial instant, as the statement asks.

> [!derivation] The first integral is the mechanical energy (check, exponents 2, 3, 4)
> **Law:** energy of part (a) written with the change of variable of part (b)
> **Source:** Notes.pdf, Eq. 4.31; Notes.pdf, Eq. 8.10; Notes.pdf, Eq. 8.19
>
> $$\begin{aligned}
> \dot r &= -h\,u' \quad &\text{(box of part (b))} \\
> r\dot\theta &= u^{-1}\,h\,u^2 \quad &\text{($r = u^{-1}$, $\dot\theta = hu^2$)} \\
> &= h\,u \quad &\text{(powers of $u$ collected)} \\
> \mathbf v_0^P\cdot\mathbf v_0^P &= \dot r^2 + \left(r\dot\theta\right)^2 \quad &\text{($\mathcal B_1$ orthonormal)} \\
> &= h^2\left(u'^2 + u^2\right) \quad &\text{(the two rates substituted)} \\
> \frac{E_0}{m} &= \tfrac12 h^2\left(u'^2 + u^2\right) - \frac{\mu\,u^{\alpha-1}}{\alpha-1} \quad &\text{(energy of part (a); $r^{1-\alpha} = u^{\alpha-1}$)} \\
> \frac{2E_0}{m h^2} &= u'^2 + u^2 - \frac{2K\,u^{\alpha-1}}{\alpha-1} \quad &\text{(times $2/h^2$; $K = \mu/h^2$)} \\
> &= u'^2 + W(u) \quad &\text{(definition of $W$, $\alpha \ne 1$)}
> \end{aligned}$$
>
> $$\boxed{E^* = \frac{2E_0}{m h^2} \quad (\alpha = 2, 3, 4)}$$
>
> **Units:** $[E_0/(m h^2)] = [\mathrm{L^2\,T^{-2}}][\mathrm{L^{-4}\,T^2}] = [\mathrm{L^{-2}}]$
> **Meaning:** the first integral is the energy of part (a) per unit of $m h^2/2$, and $W$ is the effective potential: the centrifugal term $u^2$ (it comes from the kinetic energy of the turning) minus the attraction. For the exponent 1 the constant differs only by the reference of the logarithm.

> [!derivation] Allowed values of u and turning points
> **Law:** a square cannot be negative; derivative of the first integral
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> u'^2 &= E^* - W(u) \ge 0 \quad &\text{(first integral; square of a real number)} \\
> 2u'u'' + W'(u)\,u' &= 0 \quad &\text{(derivative of the first integral with respect to $\theta$; chain rule)} \\
> u'' &= -\tfrac12\,W'(u) \quad &\text{(divided by $2u'$ where $u' \ne 0$)} \\
> W'(u) &= 2u - 2K\,u^{\alpha-2} \quad &\text{(derivative of $W$; $\Phi'(u) = u^{\alpha-2}$)} \\
> u'' &= -u + K\,u^{\alpha-2} \quad &\text{(substituted: the equation of part (b) is recovered)}
> \end{aligned}$$
>
> $$\boxed{W(u) \le E^* \ \text{along the motion}; \ \text{at a root } u_t \text{ of } W(u_t) = E^* \text{ with } W'(u_t) \ne 0, \ u' = 0 \text{ and } u'' = -\tfrac12 W'(u_t) \ne 0}$$
>
> **Units:** $[W] = [E^*] = [\mathrm{L^{-2}}]$; $[W'] = [u''] = [\mathrm{L^{-1}}]$
> **Meaning:** $u$ can only take the values where the curve $W$ lies below the level $E^*$; at a simple root $u'$ vanishes and $u''$ pushes $u$ back into the allowed region (a turning point, Notes.pdf, Eq. 4.28). Since $\dot\theta = hu^2$ is positive, $u'$ has the sign of $\dot u$: a growing $u$ means $P$ approaching $O$. Hence (i) escape ($u \to 0$) needs the allowed region to reach $u = 0$; (ii) reaching $O$ ($u \to \infty$) needs it to be unbounded above; (iii) oscillation needs $u_0$ inside a bounded interval of positive values limited by two simple roots.

![[attachments/EM-SOL/p42-weff.svg]]

#### Exponent 2: inverse square

> [!derivation] Exponent 2: conic orbits
> **Law:** first integral with the general solution of the linear equation of the orbit
> **Source:** Notes.pdf, Eq. 8.12; Notes.pdf, Eq. 8.13; Notes.pdf, Eq. 8.14; [Lecture 4, Slide 14]
>
> $$\begin{aligned}
> W(u) &= u^2 - 2K\,u \quad &\text{($\Phi(u) = u$)} \\
> &= \left(u - K\right)^2 - K^2 \quad &\text{(square completed)} \\
> E^* &= u_0'^2 + u_0^2 - 2K\,u_0 \quad &\text{(initial data)} \\
> u &= K + A\cos\left(\theta - \theta_p\right) \quad &\text{(general solution of $u'' + u = K$, Eq. 8.13; $A \ge 0$)} \\
> u' &= -A\sin\left(\theta - \theta_p\right) \quad &\text{(derivative)} \\
> A^2\sin^2\left(\theta - \theta_p\right) + A^2\cos^2\left(\theta - \theta_p\right) &= E^* + K^2 \quad &\text{(substituted in $u'^2 + (u - K)^2 = E^* + K^2$)} \\
> A^2 &= E^* + K^2 \quad &\text{($\cos^2 + \sin^2 = 1$)} \\
> e &= \frac{A}{K} \quad &\text{(eccentricity of Eq. 8.13, where $A = Ke$)} \\
> &= \sqrt{1 + \frac{E^*}{K^2}} \quad &\text{($A$ of the previous row)} \\
> u_{\min} &= K\left(1 - e\right), \quad u_{\max} = K\left(1 + e\right) \quad &\text{(cosine at $-1$ and $+1$)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} u = K\left[1 + e\cos\left(\theta - \theta_p\right)\right], \quad e = \sqrt{1 + E^*/K^2}, \quad E^* = u_0'^2 + u_0^2 - 2Ku_0 \cr \text{(i) escape} \iff E^* \ge 0 \ (e \ge 1); \quad \text{(ii) never}; \cr \text{(iii) oscillation between } K(1-e) \text{ and } K(1+e) \iff -K^2 \lt E^* \lt 0; \ \text{circle } u = K \text{ for } E^* = -K^2 \end{array}}$$
>
> **Units:** $[K] = [\mathrm{L^{-1}}]$ for the exponent 2; $e$ is dimensionless
> **Meaning:** $u$ reaches zero only if the cosine can reach $-1/e$, that is if $e \ge 1$ (parabola or hyperbola): the particle escapes, even if it first moves inward and passes the pericentre. $u$ never exceeds $K(1 + e)$, so $O$ is never reached. For $e$ below 1 (negative energy) $u$ oscillates between the pericentre and the apocentre of an ellipse, Kepler's first law.

#### Exponent 1

> [!derivation] Exponent 1: every orbit is bounded
> **Law:** first integral; shape of the effective potential (derivatives and limits)
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> W(u) &= u^2 - 2K\ln\frac{u}{u_0} \quad &\text{($\Phi(u) = \ln(u/u_0)$)} \\
> E^* &= u_0'^2 + u_0^2 \quad &\text{($\ln 1 = 0$)} \\
> W'(u) &= 2u - \frac{2K}{u} \quad &\text{(derivative)} \\
> 2u_c - \frac{2K}{u_c} &= 0 \quad &\text{(stationary point)} \\
> u_c &= \sqrt{K} \quad &\text{(times $u_c/2$; positive root)} \\
> W''(u) &= 2 + \frac{2K}{u^2} \gt 0 \quad &\text{(second derivative: $W$ is strictly convex)} \\
> \lim_{u\to 0^+}W(u) &= +\infty \quad &\text{($-\ln(u/u_0) \to +\infty$)} \\
> \lim_{u\to\infty}W(u) &= +\infty \quad &\text{($u^2$ grows faster than the logarithm)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} W \text{ has a single minimum at } u_c = \sqrt{K} = \sqrt{\mu}/h \text{ and tends to } +\infty \text{ at both ends} \cr \text{(i) never}; \quad \text{(ii) never}; \quad \text{(iii) always, between the two roots } u_1 \lt u_c \lt u_2 \text{ of } W = E^*; \cr \text{circle } r = h/\sqrt{\mu} \text{ when } u_0 = \sqrt{K} \text{ and } u_0' = 0 \end{array}}$$
>
> **Units:** $[K] = [\mathrm{L^{-2}}]$ for the exponent 1, so $[\sqrt K] = [\mathrm{L^{-1}}]$
> **Meaning:** the potential well is infinitely deep on both sides: the logarithmic potential grows without bound far away and the centrifugal term near $O$. Any level above the minimum cuts the convex curve exactly twice, so every motion with nonzero angular momentum oscillates between two radii.

#### Exponent 3

> [!derivation] Exponent 3: the orbit equation
> **Law:** first integral and equation of part (b) with the exponent 3
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 8.9; Notes.pdf, Eq. 8.11
>
> $$\begin{aligned}
> W(u) &= u^2 - K\,u^2 \quad &\text{($\Phi(u) = u^2/2$)} \\
> &= \left(1 - K\right)u^2 \quad &\text{(common factor $u^2$)} \\
> u'' + \left(1 - K\right)u &= 0 \quad &\text{(equation of part (b): $u^{\alpha-2} = u$)} \\
> E^* &= u_0'^2 + \left(1 - K\right)u_0^2 \quad &\text{(initial data)}
> \end{aligned}$$
>
> $$\boxed{u'' + \left(1 - K\right)u = 0, \qquad u'^2 + \left(1 - K\right)u^2 = E^*, \qquad K = \frac{\mu}{h^2} \ \text{dimensionless}}$$
>
> **Units:** $[K] = [\mathrm{L^{4}\,T^{-2}}]/[\mathrm{L^4\,T^{-2}}] = [1]$ for the exponent 3
> **Meaning:** the attraction and the centrifugal term both vary as $u^3$ in the radial equation, so the sign of $1 - K$ alone decides the type of motion; the three cases follow.

> [!derivation] Exponent 3 with K below 1: the particle always escapes
> **Law:** harmonic solution of the linear equation; initial conditions
> **Source:** Notes.pdf, Eq. 5.6; Notes.pdf, Eq. 5.10
>
> Write $\lambda = \sqrt{1 - K}$, positive.
>
> $$\begin{aligned}
> u &= A\cos\left(\lambda\theta + \delta\right) \quad &\text{(general solution of $u'' + \lambda^2u = 0$; $A \ge 0$)} \\
> u_0 &= A\cos\delta \quad &\text{(value at $\theta = 0$)} \\
> u_0' &= -\lambda A\sin\delta \quad &\text{(derivative at $\theta = 0$)} \\
> A^2\cos^2\delta + A^2\sin^2\delta &= u_0^2 + \frac{u_0'^2}{\lambda^2} \quad &\text{(the two rows squared and added)} \\
> A^2 &= u_0^2 + \frac{u_0'^2}{\lambda^2} \quad &\text{($\cos^2 + \sin^2 = 1$)} \\
> u &= 0 \ \text{at} \ \lambda\theta_e + \delta = \frac{\pi}{2} \quad &\text{(first zero of the cosine after $\theta = 0$)}
> \end{aligned}$$
>
> $$\boxed{K \lt 1: \ u \le A = \sqrt{u_0^2 + u_0'^2/(1 - K)}, \ u \text{ reaches } 0 \text{ at a finite angle}: \ \text{(i) always; (ii) never; (iii) never}}$$
>
> **Units:** $[A] = [u_0] = [u_0'] = [\mathrm{L^{-1}}]$; $\lambda$ dimensionless
> **Meaning:** the centrifugal term wins: $W$ is an upward parabola with its minimum at $u = 0$, so the particle reaches infinity along an asymptote; if it starts moving inward it is first reflected at the closest distance $1/A$.

> [!derivation] Exponent 3 with K above 1: escape or fall, decided by the initial data
> **Law:** exponential solution of the linear equation (characteristic equation with two real roots); initial conditions
> **Source:** Notes.pdf, Eq. 5.21; Notes.pdf, Sec. 5.3.2; Notes.pdf, Eq. 5.30
>
> Write $\lambda = \sqrt{K - 1}$, positive.
>
> $$\begin{aligned}
> u'' - \lambda^2 u &= 0 \quad &\text{(equation with $1 - K = -\lambda^2$)} \\
> p^2e^{p\theta} - \lambda^2e^{p\theta} &= 0 \quad &\text{(trial solution $u = e^{p\theta}$ substituted, as in Eq. 5.21)} \\
> p^2 - \lambda^2 &= 0 \quad &\text{(divided by $e^{p\theta} \ne 0$: characteristic equation)} \\
> p &= \pm\lambda \quad &\text{(two real roots)} \\
> u &= C_1e^{\lambda\theta} + C_2e^{-\lambda\theta} \quad &\text{(superposition of the two real exponentials, as in Eq. 5.30)} \\
> u_0 &= C_1 + C_2 \quad &\text{(value at $\theta = 0$)} \\
> u_0' &= \lambda\left(C_1 - C_2\right) \quad &\text{(derivative at $\theta = 0$)} \\
> C_1 &= \tfrac12\left(u_0 + \frac{u_0'}{\lambda}\right), \quad C_2 = \tfrac12\left(u_0 - \frac{u_0'}{\lambda}\right) \quad &\text{(sum and difference of the two rows)} \\
> E^* &= u_0'^2 - \lambda^2u_0^2 \quad &\text{(first integral with $1 - K = -\lambda^2$)} \\
> &= -\lambda^2\left(u_0 + \frac{u_0'}{\lambda}\right)\left(u_0 - \frac{u_0'}{\lambda}\right) \quad &\text{(difference of squares)} \\
> &= -4\lambda^2C_1C_2 \quad &\text{($C_1$ and $C_2$ substituted)} \\
> C_1 \lt 0:\quad e^{2\lambda\theta_e} &= \frac{C_2}{-C_1} \quad &\text{(zero of $u$; $C_2 = u_0 - C_1 \gt -C_1 \gt 0$)} \\
> \theta_e &= \frac{1}{2\lambda}\ln\frac{C_2}{-C_1} \gt 0 \quad &\text{(logarithm; the ratio exceeds 1)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} K \gt 1: \ \text{(ii) } u \to \infty \iff C_1 \gt 0 \iff u_0' \gt -\sqrt{K - 1}\,u_0; \cr \text{(i) escape at } \theta_e \iff C_1 \lt 0 \iff u_0' \lt -\sqrt{K - 1}\,u_0; \ \text{limit } C_1 = 0: \ u = u_0e^{-\lambda\theta} \to 0 \text{ as } \theta \to \infty; \ \text{(iii) never} \end{array}}$$
>
> **Units:** $[C_1] = [C_2] = [\mathrm{L^{-1}}]$; $\lambda\theta$ dimensionless
> **Meaning:** the attraction wins over the centrifugal term: with $C_1$ positive the growing exponential dominates and $P$ spirals into $O$ (when $C_2$ is negative, $u$ starts at $u_0$ with a positive slope and keeps growing); with $C_1$ negative $u$ falls to zero at the finite angle $\theta_e$. The energy row agrees with the shape of $W$, a downward parabola with its top at $u = 0$: a negative $E^*$ means $C_1$ and $C_2$ of the same sign, both positive, and a fall into $O$.

> [!derivation] Exponent 3 with K above 1: boundary case C1 equal to zero
> **Law:** general solution of the previous box with the growing term removed; areal integral for the time; Barrow's rule
> **Source:** Notes.pdf, Eq. 5.30; Notes.pdf, Eq. 8.7
>
> $$\begin{aligned}
> \tfrac12\left(u_0 + \frac{u_0'}{\lambda}\right) &= 0 \quad &\text{(the coefficient $C_1$ of the previous box set to zero)} \\
> u_0' &= -\lambda\,u_0 = -\sqrt{K - 1}\,u_0 \quad &\text{(solved for $u_0'$)} \\
> C_2 &= u_0 \quad &\text{($C_2 = u_0 - C_1$)} \\
> u &= u_0\,e^{-\lambda\theta} \quad &\text{(general solution with $C_1 = 0$)} \\
> E^* &= 0 \quad &\text{($E^* = -4\lambda^2C_1C_2$, previous box)} \\
> dt &= \frac{d\theta}{h\,u^2} \quad &\text{(areal integral: $\dot\theta = h/r^2 = h\,u^2$)} \\
> &= \frac{e^{2\lambda\theta}}{h\,u_0^2}\,d\theta \quad &\text{($u$ substituted)} \\
> t(\theta) &= \left[\frac{e^{2\lambda\bar\theta}}{2\lambda\,h\,u_0^2}\right]_0^\theta \quad &\text{(antiderivative of $e^{2\lambda\bar\theta}$; Barrow's rule from $0$ to $\theta$)} \\
> &= \frac{e^{2\lambda\theta} - 1}{2\lambda\,h\,u_0^2} \quad &\text{(limits substituted)}
> \end{aligned}$$
>
> $$\boxed{u_0' = -\sqrt{K - 1}\,u_0: \ u = u_0\,e^{-\lambda\theta} \to 0 \ \text{and} \ t \to \infty \ \text{as} \ \theta \to \infty: \ \text{outward spiral that reaches infinity only asymptotically}}$$
>
> **Units:** $[\lambda\,h\,u_0^2] = [\mathrm{L^2\,T^{-1}}][\mathrm{L^{-2}}] = [\mathrm{T^{-1}}]$, so $[t] = [\mathrm{T}]$
> **Meaning:** on the boundary between fall and escape the particle sits on top of the flat-topped barrier of zero level: it spirals outwards with infinitely many turns, and $u$ reaches zero only as $\theta$ grows without bound, whereas for $C_1$ negative it vanishes at the finite angle $\theta_e$. Infinity is reached only as $t$ grows without bound in both cases, as in every escape; it neither falls nor oscillates.

> [!derivation] Exponent 3 with K equal to 1: reciprocal spiral
> **Law:** equation of part (b) with the linear term cancelled; Barrow's rule twice
> **Source:** Notes.pdf, Eq. 8.9; Notes.pdf, Eq. 8.11
>
> $$\begin{aligned}
> u'' &= 0 \quad &\text{(equation with $1 - K = 0$)} \\
> u' &= u_0' \quad &\text{(Barrow's rule from $0$ to $\theta$)} \\
> u &= u_0 + u_0'\,\theta \quad &\text{(Barrow's rule again)}
> \end{aligned}$$
>
> $$\boxed{K = 1: \ u = u_0 + u_0'\theta; \ u_0' \gt 0: \text{(ii)}; \ u_0' \lt 0: \text{(i) at } \theta_e = u_0/\lvert u_0'\rvert; \ u_0' = 0: \text{circle}; \ \text{(iii) never}}$$
>
> **Units:** $[u_0'\theta] = [\mathrm{L^{-1}}]$
> **Meaning:** the attraction exactly balances the centrifugal term for every radius: the circle exists for any radius but any radial push makes the particle spiral in or out.

#### Exponent 4

> [!derivation] Exponent 4: shape of the effective potential
> **Law:** derivatives, stationary points and limits of W
> **Source:** Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> W(u) &= u^2 - \tfrac23 K\,u^3 \quad &\text{($\Phi(u) = u^3/3$)} \\
> W'(u) &= 2u - 2K\,u^2 \quad &\text{(derivative)} \\
> &= 2u\left(1 - K\,u\right) \quad &\text{(common factor $2u$)} \\
> W'(u) &\gt 0 \ \text{for} \ 0 \lt u \lt \tfrac1K, \quad W'(u) \lt 0 \ \text{for} \ u \gt \tfrac1K \quad &\text{(sign of $1 - Ku$)} \\
> W\left(\tfrac1K\right) &= \frac{1}{K^2} - \frac{2}{3K^2} \quad &\text{(value at the maximum $u_b = 1/K$)} \\
> &= \frac{1}{3K^2} \quad &\text{(fractions added)} \\
> u_z^2\left(1 - \tfrac23 K\,u_z\right) &= 0 \quad &\text{(zeros of $W$)} \\
> u_z &= \frac{3}{2K} \quad &\text{(the nonzero root)} \\
> \lim_{u\to\infty}W(u) &= -\infty \quad &\text{(the cubic term dominates)}
> \end{aligned}$$
>
> $$\boxed{W: 0 \text{ at } u = 0, \ \text{increasing to } W_{\max} = \frac{1}{3K^2} \text{ at } u_b = \frac1K, \ \text{then decreasing through } 0 \text{ at } u_z = \frac{3}{2K} \text{ to } -\infty}$$
>
> **Units:** $[K] = [\mathrm{L}]$ for the exponent 4; $[u_b] = [u_z] = [\mathrm{L^{-1}}]$, $[W_{\max}] = [\mathrm{L^{-2}}]$
> **Meaning:** a barrier, not a well: there is no minimum at a positive $u$, only the unstable circular orbit $u = u_b$ on top of the barrier.

> [!derivation] Exponent 4: motion for each level of the first integral
> **Law:** allowed region below the level E* (previous boxes); W is monotonic on each side of the barrier
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28
>
> $E^*$ is fixed by the data, $E^* = u_0'^2 + u_0^2 - \tfrac23 K u_0^3$, and $u_0$ lies in the allowed region.
>
> $$\begin{aligned}
> E^* \gt W_{\max}:\quad W(u) &\lt E^* \ \text{for all} \ u \gt 0 \quad &\text{($W \le W_{\max}$): no turning point; the sign of $u_0'$ decides} \\
> E^* = W_{\max}:\quad W(u) &= E^* \ \text{only at} \ u_b \quad &\text{(double root): unstable circle, or asymptotic approach to $u_b$} \\
> 0 \lt E^* \lt W_{\max}:\quad W(u_1) &= W(u_2) = E^*, \ 0 \lt u_1 \lt u_b \lt u_2 \lt u_z \quad &\text{(one root on each monotonic branch)} \\
> 0 \lt E^* \lt W_{\max}:\quad u &\in \left(0, u_1\right] \ \text{or} \ u \in \left[u_2, \infty\right) \quad &\text{(the barrier between $u_1$ and $u_2$ is forbidden)} \\
> E^* = 0:\quad u &\in \{0\}\cup\left[u_z, \infty\right) \quad &\text{(roots $0$, double, and $u_z$)} \\
> E^* \lt 0:\quad u &\in \left[u_2, \infty\right), \ u_2 \gt u_z \quad &\text{(single root on the decreasing branch)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \text{(i) escape: } 0 \lt E^* \lt W_{\max},\ u_0 \lt u_b; \ \text{or } E^* = W_{\max},\ u_0 \lt u_b,\ u_0' \lt 0; \ \text{or } E^* \gt W_{\max},\ u_0' \lt 0 \cr \text{(ii) reaches } O\text{: } E^* \le 0; \ \text{or } 0 \lt E^* \lt W_{\max},\ u_0 \gt u_b; \ \text{or } E^* = W_{\max},\ u_0 \gt u_b,\ u_0' \gt 0; \ \text{or } E^* \gt W_{\max},\ u_0' \gt 0 \cr \text{(iii) never: } W \text{ has no minimum at positive } u; \ \text{only the unstable circle } u_0 = u_b = h^2/\mu,\ u_0' = 0 \end{array}}$$
>
> **Units:** $[E^*] = [W_{\max}] = [\mathrm{L^{-2}}]$
> **Meaning:** a particle below the barrier stays on its side: outside it escapes (after a reflection at $u_1$ if it was moving in), inside it falls to $O$ (after a reflection at $u_2$ if it was moving out). Above the barrier nothing reflects it, so it escapes if it moves outward and falls if it moves inward. On the separatrix $E^* = W_{\max}$ the cases moving towards $u_b$ approach the unstable circle without reaching it.

> [!derivation] Exponent 4 on the separatrix: asymptotic approach to the unstable circle
> **Law:** first integral with the level of the top of the barrier; factorisation of the double root; Barrow's rule
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28; Notes.pdf, Eq. 8.7
>
> $$\begin{aligned}
> u'^2 &= W_{\max} - W(u) \quad &\text{(first integral with $E^* = W_{\max}$)} \\
> &= \frac{1}{3K^2} - u^2 + \tfrac23 K\,u^3 \quad &\text{($W_{\max}$ and $W$ of the shape box)} \\
> &= \tfrac23 K\left(u^3 - \frac{3}{2K}\,u^2 + \frac{1}{2K^3}\right) \quad &\text{(common factor $\tfrac23 K$)} \\
> \left(u - u_b\right)^2\left(u + \tfrac12 u_b\right) &= u^3 - \tfrac32 u_b\,u^2 + \tfrac12 u_b^3 \quad &\text{(product expanded)} \\
> u'^2 &= \tfrac23 K\left(u - u_b\right)^2\left(u + \tfrac12 u_b\right) \quad &\text{(the bracket is this product with $u_b = 1/K$: a double root at $u_b$)} \\
> u' &= -\left(u - u_b\right)\sqrt{\tfrac23 K\left(u + \tfrac12 u_b\right)} \quad &\text{(branches moving towards $u_b$: $u' \gt 0$ below $u_b$, $u' \lt 0$ above it)} \\
> \tfrac23 K\left(u_b + \tfrac12 u_b\right) &= K\,u_b = 1 \quad &\text{(the root at $u = u_b$)} \\
> \theta - \theta_* &= -\int_{u_*}^{u}\frac{d\bar u}{\left(\bar u - u_b\right)\sqrt{\tfrac23 K\left(\bar u + \tfrac12 u_b\right)}} \quad &\text{(separation of variables; Barrow's rule from a point $u_*$ of the branch)} \\
> \theta - \theta_* &\approx -\left[\ln\left|\bar u - u_b\right|\right]_{u_*}^{u} \to +\infty \ \text{as} \ u \to u_b \quad &\text{(near $u_b$ the square root tends to 1: logarithmic divergence)} \\
> dt &= \frac{d\theta}{h\,u^2} \ge \frac{d\theta}{h\,\max\left(u_0, u_b\right)^2} \quad &\text{(areal integral; $u$ stays between $u_0$ and $u_b$)}
> \end{aligned}$$
>
> $$\boxed{E^* = W_{\max}, \ \left(u_0 \lt u_b,\ u_0' \gt 0\right) \text{ or } \left(u_0 \gt u_b,\ u_0' \lt 0\right): \ u \to u_b = \frac{h^2}{\mu} \ \text{as} \ \theta \to \infty \ \text{and} \ t \to \infty; \ \text{none of (i), (ii), (iii)}}$$
>
> **Units:** $[K\,u^3] = [\mathrm{L}][\mathrm{L^{-3}}] = [\mathrm{L^{-2}}] = [u'^2]$; $[K\,u_b] = [1]$
> **Meaning:** on the separatrix the particle climbs to the top of the barrier and approaches the unstable circular orbit of radius $\mu/h^2$ with infinitely many turns, never reaching it in a finite time: it neither escapes, nor falls, nor oscillates.

#### Answers

| Part of the statement | Answer |
| :--- | :--- |
| (a) Conserved quantities, planar motion | $\mathbf M_O = \mathbf r_0^P\times\mathbf F = \mathbf 0$, so $\mathbf H_{O,0} = m\,\mathbf r_0^P\times\mathbf v_0^P$ is constant; $\delta W_0 = -m\mu r^{-\alpha}dr$ is exact, $V_0 = -m\mu/[(\alpha - 1)r^{\alpha-1}]$ ($\alpha \ne 1$), $V_0 = m\mu\ln(r/r_*)$ ($\alpha = 1$), and $E_0 = \frac12 m v^2 + V_0$ is constant; $\mathbf r_0^P\cdot\mathbf H_{O,0} = 0$, so $P$ moves in the fixed plane through $O$ perpendicular to $\mathbf H_{O,0}$ |
| (b) Equation for $u(\theta)$ | $u'' + u = \dfrac{\mu}{h^2}\,u^{\alpha-2}$, with $h = r^2\dot\theta$ constant |
| (c) First integral | $u'^2 + W(u) = E^*$, $W(u) = u^2 - \dfrac{2\mu}{h^2}\Phi(u)$, $\Phi = \dfrac{u^{\alpha-1}}{\alpha - 1}$ ($\alpha \ne 1$) or $\ln(u/u_0)$ ($\alpha = 1$), $E^* = u_0'^2 + W(u_0)$ ($= 2E_0/(mh^2)$ for $\alpha = 2, 3, 4$); motion only where $W(u) \le E^*$, turning points at $W(u) = E^*$ |
| (c) $\alpha = 1$ | (i) never; (ii) never; (iii) always, between the two roots of $u^2 - \frac{2\mu}{h^2}\ln(u/u_0) = u_0'^2 + u_0^2$ (circle $r = h/\sqrt\mu$ if $u_0 = \sqrt\mu/h$, $u_0' = 0$) |
| (c) $\alpha = 2$ | $u = \frac{\mu}{h^2}[1 + e\cos(\theta - \theta_p)]$, $e = \sqrt{1 + E^*h^4/\mu^2}$, $E^* = u_0'^2 + u_0^2 - 2\frac{\mu}{h^2}u_0$: (i) iff $E^* \ge 0$; (ii) never; (iii) iff $-\mu^2/h^4 \lt E^* \lt 0$, between $\frac{\mu}{h^2}(1 \mp e)$; circle $u = \mu/h^2$ iff $E^* = -\mu^2/h^4$ |
| (c) $\alpha = 3$ | $\mu/h^2 \lt 1$: (i) always. $\mu/h^2 \gt 1$: (ii) iff $u_0' \gt -\sqrt{\mu/h^2 - 1}\,u_0$, (i) iff $u_0' \lt -\sqrt{\mu/h^2 - 1}\,u_0$; boundary $u_0' = -\sqrt{\mu/h^2 - 1}\,u_0$: $u = u_0e^{-\sqrt{\mu/h^2 - 1}\,\theta}$, outward spiral reaching infinity only as $\theta \to \infty$ (the time is infinite, as in every escape; here the angle is unbounded too). $\mu/h^2 = 1$: (ii) if $u_0' \gt 0$, (i) if $u_0' \lt 0$, circle if $u_0' = 0$. (iii) never |
| (c) $\alpha = 4$ | with $E^* = u_0'^2 + u_0^2 - \frac{2\mu}{3h^2}u_0^3$, $W_{\max} = \frac{h^4}{3\mu^2}$, $u_b = \frac{h^2}{\mu}$: (i) if $0 \lt E^* \lt W_{\max}$ and $u_0 \lt u_b$, or $E^* \ge W_{\max}$ and $u_0' \lt 0$ (with $u_0 \lt u_b$ when $E^* = W_{\max}$); (ii) if $E^* \le 0$, or $0 \lt E^* \lt W_{\max}$ and $u_0 \gt u_b$, or $E^* \ge W_{\max}$ and $u_0' \gt 0$ (with $u_0 \gt u_b$ when $E^* = W_{\max}$); separatrix $E^* = W_{\max}$ with $u_0 \lt u_b$, $u_0' \gt 0$ or $u_0 \gt u_b$, $u_0' \lt 0$: asymptotic approach to the unstable circle $u = u_b$ (none of the three); circle if $u_0 = u_b$, $u_0' = 0$; (iii) never |

**Check against the official key:** Problems.pdf, p. 76 lists item 42 with no answer, so there is no key to compare with. Independent checks: the first integral was obtained from the equation of part (b) itself and agrees with the energy of part (a) (check box above); the classification is confirmed by integrating the equation of part (b) numerically (fourth-order Runge-Kutta, step $10^{-4}$ rad, the ratio $\mu/h^2$ set to 1 unless stated, "blow-up" meaning $u$ above $10^6$):

| Exponent | Data $(u_0, u_0')$ | Predicted | Numerical result |
| :---: | :--- | :--- | :--- |
| 2 | $(1.5, 0)$, $E^* = -0.75$ | (iii) between $0.5$ and $1.5$ | $u \in [0.5000, 1.5000]$ over 60 rad |
| 2 | $(0.5, -0.9)$, $E^* = 0.06$ | (i) | $u = 0$ at $\theta = 0.823$ |
| 1 | $(0.5, 0.3)$, $E^* = 0.34$ | (iii) | $u \in [0.4714, 1.6526]$ over 100 rad |
| 3, $\mu/h^2 = 1/2$ | $(1, 0)$ | (i) at $\theta_e = \pi/(2\sqrt{1/2}) = 2.2214$ | $u = 0$ at $\theta = 2.2214$ |
| 3, $\mu/h^2 = 2$ | $(1, -1.5)$, $C_1 = -0.25$ | (i) at $\theta_e = \frac12\ln 5 = 0.8047$ | $u = 0$ at $\theta = 0.8047$ |
| 3, $\mu/h^2 = 1$ | $(1, -0.1)$ | (i) at $\theta_e = 10$ | $u = 0$ at $\theta = 10.000$ |
| 4 | $(0.5, 0)$, $E^* = 1/6 \lt 1/3$, $u_0 \lt u_b = 1$ | (i) | $u = 0$ at $\theta = 2.078$ |
| 4 | $(1.2, 0)$, $E^* = 0.288 \lt 1/3$, $u_0 \gt u_b$ | (ii) | blow-up near $\theta = 4.06$ |
| 4 | $(0.5, \pm 0.9)$, $E^* = 0.977 \gt 1/3$ | (ii) for $+$, (i) for $-$ | blow-up near $\theta = 3.60$; $u = 0$ at $\theta = 0.524$ |

> [!derivation] Limiting case: circular orbits and their stability
> **Law:** a circular orbit is a stationary point of W; a minimum is stable, a maximum unstable
> **Source:** Notes.pdf, Sec. 4.6; Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> W'(u_c) &= 2u_c - 2K\,u_c^{\alpha-2} = 0 \quad &\text{(circular orbit: $u$ constant, so $u'' = 0$)} \\
> K\,u_c^{\alpha-3} &= 1 \quad &\text{(divided by $2u_c$)} \\
> W''(u) &= 2 - 2K\left(\alpha - 2\right)u^{\alpha-3} \quad &\text{(derivative of $W'$)} \\
> W''(u_c) &= 2 - 2\left(\alpha - 2\right) \quad &\text{(the previous condition substituted)} \\
> &= 2\left(3 - \alpha\right) \quad &\text{(simplified)}
> \end{aligned}$$
>
> $$\boxed{u_c = K^{1/(3-\alpha)} \ (\alpha \ne 3), \qquad W''(u_c) = 2\left(3 - \alpha\right): \ \text{minimum (stable) for } \alpha \lt 3, \ \text{maximum (unstable) for } \alpha \gt 3}$$
>
> **Units:** $[K\,u_c^{\alpha-3}] = [\mathrm{L^{\alpha-3}}][\mathrm{L^{3-\alpha}}] = [1]$; $W''$ is dimensionless
> **Meaning:** the three cases worked above agree: $u_c = \sqrt K$ for the exponent 1 and $u_c = K$ for 2 are minima, with bounded oscillations around them; $u_b = 1/K$ for 4 is the top of the barrier; for 3 the curvature is zero and circles exist only when $K$ equals 1.

> [!derivation] Limiting case: zero angular momentum (radial motion)
> **Law:** equations of motion and energy with h equal to zero
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Sec. 4.8.1
>
> $$\begin{aligned}
> \dot\theta &= \frac{h}{r^2} = 0 \quad &\text{(areal integral with $h = 0$: fixed direction)} \\
> \ddot r &= -\mu\,r^{-\alpha} \lt 0 \quad &\text{(radial equation with $\dot\theta = 0$)} \\
> \tfrac12\dot r^2 + \frac{V_0(r)}{m} &= \frac{E_0}{m} \quad &\text{(energy with $\mathbf v_0^P = \dot r\,\mathbf e_r$)}
> \end{aligned}$$
>
> $$\boxed{h = 0: \ \text{motion on a fixed line through } O; \ \text{(i) only if } \alpha \gt 1,\ \dot r_0 \gt 0,\ E_0 \ge 0; \ \text{otherwise (ii)}; \ \text{(iii) never}}$$
>
> **Units:** $[\ddot r] = [\mu\,r^{-\alpha}] = [\mathrm{L\,T^{-2}}]$; $[\dot r^2] = [V_0/m] = [\mathrm{L^2\,T^{-2}}]$
> **Meaning:** without angular momentum there is no centrifugal barrier: the acceleration always points to $O$. Moving inward, the particle reaches $O$; moving outward, it escapes only if its energy reaches the value zero of the potential at infinity (impossible for the exponent 1, whose potential is unbounded), and otherwise it stops and falls back to $O$, because the radial acceleration of the second row is negative at every distance.

> [!warning] Erratum to Notes.pdf, Sec. 4.8.1, property 5
> Property 5 of the list of properties of central force motion in Notes.pdf, Sec. 4.8.1 states that the particle $P$ can never reach $O$ unless the angular momentum $\mathbf H_{O,0}$ is zero. The list is written for any central force, but the property holds only under an extra hypothesis: the effective potential $W$ must grow without bound as $u$ grows, that is, the centrifugal barrier must dominate the attraction near $O$. For the power law of this problem that is the case for every exponent below 3 (gravity, the exponent 2 of Notes.pdf, Ch. 8, included) and for the exponent 3 with $K$ below 1. With nonzero angular momentum the particle does reach $O$, in a finite time, for the exponent 3 with $K$ of at least 1 and for the exponent 4 (boxes of part (c) and the box below). Zero angular momentum is not sufficient either: the radial motion of the previous box escapes for some data.

> [!derivation] Property 5 tested on the power law
> **Law:** first integral of part (c); behaviour of W for large u; time along the orbit from the areal integral; Barrow's rule
> **Source:** Notes.pdf, Sec. 4.8.1; Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 8.7
>
> $$\begin{aligned}
> u'^2 &= E^* - W(u), \quad W(u) = u^2 - 2K\,\Phi(u) \quad &\text{(first integral of part (c))} \\
> \alpha \lt 3:\quad \lim_{u\to\infty}W(u) &= +\infty \quad &\text{($u^2$ grows faster than $u^{\alpha-1}$, and than $\ln u$ for $\alpha = 1$)} \\
> \alpha = 3:\quad W(u) &= \left(1 - K\right)u^2 \quad &\text{(box of the exponent 3)} \\
> \alpha = 3,\ K \lt 1:\quad \lim_{u\to\infty}W(u) &= +\infty \quad &\text{(positive coefficient)} \\
> \alpha \gt 3:\quad \lim_{u\to\infty}W(u) &= \lim_{u\to\infty}\left(-\frac{2K\,u^{\alpha-1}}{\alpha - 1}\right) = -\infty \quad &\text{(the highest power dominates)} \\
> \alpha = 3,\ K = 1,\ u_0' \gt 0:\quad u &= u_0 + u_0'\,\theta \quad &\text{(box of $K$ equal to 1)} \\
> dt &= \frac{d\theta}{h\,u^2} \quad &\text{(areal integral: $\dot\theta = h\,u^2$)} \\
> t_O &= \int_0^\infty\frac{d\theta}{h\left(u_0 + u_0'\theta\right)^2} \quad &\text{(time to reach $u \to \infty$)} \\
> &= \left[-\frac{1}{h\,u_0'\left(u_0 + u_0'\theta\right)}\right]_0^\infty \quad &\text{(antiderivative, with $d(u_0 + u_0'\theta) = u_0'\,d\theta$; Barrow's rule)} \\
> &= \frac{1}{h\,u_0\,u_0'} \quad &\text{(limits substituted)} \\
> \alpha = 3,\ K \gt 1,\ C_1 \gt 0:\quad \frac{1}{h\,u^2} &\le \frac{4\,e^{-2\lambda\theta}}{h\,C_1^2} \ \text{for large } \theta \quad &\text{($u \ge \tfrac12 C_1e^{\lambda\theta}$ once $C_2e^{-\lambda\theta}$ is small: the integral of $dt$ converges)} \\
> \alpha = 4,\ \text{cases (ii)}:\quad \int^{\infty}\frac{du}{u'} &\approx \int^{\infty}\frac{du}{\sqrt{\tfrac23 K}\,u^{3/2}} \lt \infty \quad &\text{($u'^2 \approx \tfrac23 K u^3$ for large $u$: $u \to \infty$ at a finite angle, so in a finite time)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \text{property 5 holds when } W \to +\infty \text{ as } u \to \infty: \ \alpha \lt 3, \text{ or } \alpha = 3 \text{ with } K \lt 1; \cr h \ne 0 \text{ and } P \text{ reaches } O \text{ in a finite time: } \alpha = 3,\ K \ge 1,\ u_0' \gt -\sqrt{K - 1}\,u_0; \ \alpha = 4 \text{ in the cases (ii) of its box} \end{array}}$$
>
> **Units:** $[t_O] = [h\,u_0\,u_0']^{-1} = \left([\mathrm{L^2\,T^{-1}}][\mathrm{L^{-1}}][\mathrm{L^{-1}}]\right)^{-1} = [\mathrm{T}]$
> **Meaning:** the angular momentum protects $O$ only if the centrifugal term, which grows as the square of $u$ in $W$, beats the attraction; an attraction as strong as the inverse cube with $K$ of at least 1, or stronger, overcomes it and the particle spirals into $O$ in a finite time, as for $K$ equal to 1, where the time is finite even though the angle grows without bound.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Exponent 2: bounded orbit of the first integral (Problem 42)", "intro": "Unit values from the first row of the solution's numerical table: μ/h² = K = 1 1/m, u0 = 1.5 1/m and u0' = 0, so E* = −0.75 and the orbit of the exponent 2 is an ellipse of eccentricity 0.5. The archetype draws the ellipse centred at the origin of the view; the attracting point O is its focus, at a distance a e from the centre, and the pink arrow OP goes from O to the particle (the archetype's own arrow r starts at the centre of the ellipse instead). The slider is the parameter of the ellipse, not the polar angle; the default, 180°, is the pericentre on the side of O, the start u = u0 with u0' = 0. The readouts compare u read from the drawing with the solution's u(θ); the archetype's speed assumes a uniform parameter and is not the orbital speed. The exponents 1, 3 and 4 are not drawn.", "params": {"curve": "ellipse", "a": 1.333333333, "b": 1.154700538, "rate": 1, "accel": 0, "umin": 0, "umax": 360, "extent": 1.6, "K": 1.0, "u0": 1.5, "up0": 0.0, "ecc": 0.5}, "defaults": {"u": 180}, "view": "top", "sliders": {"u": {"label": "Parameter of the ellipse"}}, "readouts": [{"label": "E* = u0'² + u0² − 2Ku0 (exponent 2)", "expr": "up0^2 + u0^2 - 2*K*u0", "unit": "1/m²", "digits": 4}, {"label": "Eccentricity e = √(1 + E*/K²)", "expr": "sqrt(1 + (up0^2 + u0^2 - 2*K*u0)/K^2)", "unit": "", "digits": 4}, {"label": "u_min = K(1 − e), apocentre", "expr": "K*(1 - ecc)", "unit": "1/m", "digits": 4}, {"label": "u_max = K(1 + e), pericentre", "expr": "K*(1 + ecc)", "unit": "1/m", "digits": 4}, {"label": "Distance r = |OP| from the focus O", "expr": "sqrt((x + a*ecc)^2 + y^2)", "unit": "m", "digits": 4}, {"label": "Polar angle θ − θ_p from the pericentre", "expr": "deg(atan2(-y, -(x + a*ecc)))", "unit": "deg", "digits": 2}, {"label": "u = 1/r from the drawing", "expr": "1/sqrt((x + a*ecc)^2 + y^2)", "unit": "1/m", "digits": 4}, {"label": "u = K[1 + e cos(θ − θ_p)] of the solution", "expr": "K*(1 + ecc*cos(atan2(-y, -(x + a*ecc))))", "unit": "1/m", "digits": 4}, {"label": "u'² = E* − W(u), W(u) = u² − 2Ku", "expr": "(up0^2 + u0^2 - 2*K*u0) - ((1/sqrt((x + a*ecc)^2 + y^2))^2 - 2*K/sqrt((x + a*ecc)^2 + y^2))", "unit": "1/m²", "digits": 4}, {"label": "Stability of circular orbits W''(u_c) = 2(3 − α), α = 2", "expr": "2*(3 - 2)", "unit": "", "digits": 0}, {"label": "Exponent 4: top of the barrier W_max = 1/(3K²)", "expr": "1/(3*K^2)", "unit": "1/m²", "digits": 4}], "vectors": [{"label": "OP", "at": ["-a*ecc", "0", "0"], "comp": ["x + a*ecc", "y", "0"], "scale": 1, "cls": "m3-w m3-mid"}]}

---

