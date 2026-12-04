---
type: problem
subject: Engineering Mechanics
unit: 2
id: prob-17
title: "Problem 17: Linear Central Force"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 17: Linear Central Force"
heading_solution: "Problem 17: Linear Central Force"
tags: [engineering-mechanics, problem, topic-2]
---
# Problem 17: Linear Central Force

## Statement

A force attracts a heavy particle $M$ of mass $m$ to a point $O$. The attractive force is proportional to the mass of the particle and to the distance $OM$. The proportionality coefficient is $k^2$. The coordinate system $Oxyz$ has the origin at the centre of attraction $O$ and the axis $Oz$ is vertically oriented. Initially, the coordinates of $M$ are:

$$ (x_0, y_0, z_0) = \left(\frac{\sqrt{3}g}{k^2}, 0, 0\right) $$

and its initial velocity is:

$$ (\dot{x}_0, \dot{y}_0, \dot{z}_0) = \left(0, \frac{2g}{k}, 0\right) $$

* **(a)** Describe the motion of $M$, specifying clearly the shape of the path.
* **(b)** What is the velocity of the particle as a function of $t$?

---


## Solution

### Reference Frames, Bases and Coordinates

The heavy particle $M$ moves freely in space under two forces: the attraction towards the fixed point $O$, proportional to its mass and to the distance with coefficient $k^2$, and its weight. The statement places the origin at the centre of attraction and the axis $Oz$ vertical, and asks for the shape of the path and for the velocity as a function of time (Problems.pdf, p. 9; parts on p. 10).

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the centre of attraction (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$, $\mathbf k$ vertical **upward**, $\mathbf i$ and $\mathbf j$ horizontal, right-handed |
| Auxiliary basis (part a) | $\mathcal B_1 = \{\mathbf e_1, \mathbf j, \mathbf e_3\}$, the basis of the plane of the path, obtained from $\mathcal B_0$ by a rotation about $\mathbf j$ (defined in the next section) |
| Coordinates | $x(t)$, $y(t)$, $z(t)$, Cartesian coordinates of $M$ in $S_0$ |
| Data | $m$ [kg] mass; $k$ [s$^{-1}$] so that $k^2$ is in s$^{-2}$; $g$ [m s$^{-2}$] gravity |
| Applied forces | attraction $-m k^2\,\mathbf r_0^M$ (proportional to the mass and to the distance $OM$, towards $O$); weight $-m g\,\mathbf k$ |
| Initial conditions | position $(\sqrt3\,g/k^2,\ 0,\ 0)$; velocity $(0,\ 2g/k,\ 0)$ |
| Hypotheses | "vertically oriented" is read as $\mathbf k$ pointing up, so the weight is $-mg\,\mathbf k$ (the reading of the official key, whose orbit lies below $O$) |
| Constraints | none: the particle is free |
| Degrees of freedom | 3, the three Cartesian coordinates |

### Change of Basis and Position Vector

The basis $\mathcal B_0$ needs only the identity check. The auxiliary basis $\mathcal B_1$ is the one in which part (a) reads most simply: its first axis $\mathbf e_1$ lies in the vertical plane $Oxz$, raised by the angle of 30 degrees above $\mathbf i$, and its second axis is $\mathbf j$. The answer of part (a) shows that the path lies in the plane spanned by $\mathbf e_1$ and $\mathbf j$; the basis is built here so that every basis of the problem is defined before the kinematics.

![[attachments/EM-SOL/p17-rotation-j.svg]]

> [!derivation] The fixed basis and its change of basis matrix
> **Law:** change of basis matrix between two bases; orthonormality and unit determinant
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15
>
> $$\begin{aligned}
> \mathbf i &= 1\,\mathbf i + 0\,\mathbf j + 0\,\mathbf k, \quad \mathbf j = 0\,\mathbf i + 1\,\mathbf j + 0\,\mathbf k, \quad \mathbf k = 0\,\mathbf i + 0\,\mathbf j + 1\,\mathbf k \quad &\text{(columns: components of $\mathbf i$, $\mathbf j$, $\mathbf k$ in $\mathcal B_0$)} \\
> \det[{}_0R_0] &= 1\cdot(1\cdot 1 - 0\cdot 0) - 0 + 0 = 1 \quad &\text{(expansion along the first row)} \\
> [{}_0R_0][{}_0R_0]^T &= I\,I = I \quad &\text{(the identity is symmetric and equal to its square)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_0] = \begin{pmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_0] = 1, \quad [{}_0R_0][{}_0R_0]^T = I}$$
>
> **Units:** every entry is a direction cosine: $[1]$
> **Meaning:** $\mathcal B_0$ is orthonormal and right-handed, and its unit vectors are constant in $S_0$.

> [!derivation] Basis of the plane of the path: rotation about j
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.19
>
> View of the plane $Oxz$ with $\mathbf i$ to the right and $\mathbf k$ up. Since $\mathbf k\times\mathbf i = \mathbf j$, the axis $\mathbf j$ points into the paper (⊗) in this view, and a positive rotation about $\mathbf j$ (right-hand rule, thumb into the paper) is clockwise as seen. The vector $\mathbf e_1$ is $\mathbf i$ turned counterclockwise by 30 degrees, so it is the rotation of Notes.pdf, Eq. 1.19 with the negative angle $\theta_y = -\pi/6$. Its right triangle has hypotenuse 1, adjacent leg $\cos(\pi/6)$ along $\mathbf i$ and opposite leg $\sin(\pi/6)$ along $\mathbf k$. The vector $\mathbf e_3$ is $\mathbf k$ turned by the same angle: its adjacent leg $\cos(\pi/6)$ lies along $\mathbf k$ and its opposite leg $\sin(\pi/6)$ along minus $\mathbf i$, because turning counterclockwise from the upward vertical leans it to the left; that is the origin of the minus sign.
>
> $$\begin{aligned}
> \mathbf e_1 &= \cos\tfrac{\pi}{6}\,\mathbf i + \sin\tfrac{\pi}{6}\,\mathbf k = \tfrac{\sqrt3}{2}\,\mathbf i + \tfrac12\,\mathbf k \quad &\text{(adjacent leg on $\mathbf i$, opposite leg on $\mathbf k$)} \\
> \mathbf e_2 &= \mathbf j \quad &\text{(axis of the rotation, unchanged)} \\
> \mathbf e_3 &= -\sin\tfrac{\pi}{6}\,\mathbf i + \cos\tfrac{\pi}{6}\,\mathbf k = -\tfrac12\,\mathbf i + \tfrac{\sqrt3}{2}\,\mathbf k \quad &\text{(adjacent leg on $\mathbf k$, opposite leg on $-\mathbf i$)} \\
> \mathbf e_1\times\mathbf j &= \tfrac{\sqrt3}{2}\,\mathbf i\times\mathbf j + \tfrac12\,\mathbf k\times\mathbf j = \tfrac{\sqrt3}{2}\,\mathbf k - \tfrac12\,\mathbf i = \mathbf e_3 \quad &\text{(right-handed: $\mathbf i\times\mathbf j = \mathbf k$, $\mathbf k\times\mathbf j = -\mathbf i$)} \\
> \det[{}_0R_1] &= \tfrac{\sqrt3}{2}\left(1\cdot\tfrac{\sqrt3}{2} - 0\cdot 0\right) - 0 + \left(-\tfrac12\right)\left(0\cdot 0 - 1\cdot\tfrac12\right) \quad &\text{(expansion along the first row)} \\
> &= \tfrac34 + \tfrac14 = 1 \quad &\text{(sum of the two minors)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \tfrac34 + 0 + \tfrac14 = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{33} = \tfrac14 + 0 + \tfrac34 = 1 \quad &\text{(rows 1 and 3 times themselves)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{13} &= \tfrac{\sqrt3}{2}\cdot\tfrac12 + 0 - \tfrac12\cdot\tfrac{\sqrt3}{2} = 0 \quad &\text{(row 1 times row 3; row 2 is the unit row of $\mathbf j$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \tfrac{\sqrt3}{2} & 0 & -\tfrac12 \cr 0 & 1 & 0 \cr \tfrac12 & 0 & \tfrac{\sqrt3}{2} \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** every entry is a direction cosine: $[1]$; the angle $\pi/6$ is in radians, dimensionless
> **Meaning:** the columns are $\mathbf e_1$, $\mathbf j$, $\mathbf e_3$ written in $\mathcal B_0$; $\mathcal B_1$ is a proper rotation of $\mathcal B_0$, and $\mathbf e_3$ will be the normal of the plane of the path.

> [!derivation] Position vector of the particle
> **Law:** position vector of a point in Cartesian components
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5
>
> $$\begin{aligned}
> \mathbf r_0^M &= \overrightarrow{OM} \quad &\text{(definition of the position vector)} \\
> &= x\,\mathbf i + y\,\mathbf j + z\,\mathbf k \quad &\text{(Cartesian components in $\mathcal B_0$)} \\
> \mathbf r_0^M(0) &= \frac{\sqrt3\,g}{k^2}\,\mathbf i \quad &\text{(initial position of the statement)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^M = x\,\mathbf i + y\,\mathbf j + z\,\mathbf k, \qquad \mathbf r_0^M(0) = \frac{\sqrt3\,g}{k^2}\,\mathbf i}$$
>
> **Units:** $[\mathrm{L}]$; $[g/k^2] = [\mathrm{L\,T^{-2}}]/[\mathrm{T^{-2}}] = [\mathrm{L}]$
> **Meaning:** the particle starts on the horizontal axis $Ox$, at the distance $\sqrt3\,g/k^2$ from the centre of attraction.

### Kinematics

> [!derivation] Velocity and acceleration of the particle
> **Law:** velocity and acceleration as time derivatives of the position vector in $S_0$
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \frac{d\mathbf i}{dt} &= \frac{d\mathbf j}{dt} = \frac{d\mathbf k}{dt} = \mathbf 0\times(\cdot) = \mathbf 0 \quad &\text{($\mathcal B_0$ does not rotate in $S_0$)} \\
> \mathbf v_0^M &= \frac{d}{dt}\left(x\,\mathbf i + y\,\mathbf j + z\,\mathbf k\right) = \dot x\,\mathbf i + \dot y\,\mathbf j + \dot z\,\mathbf k \quad &\text{(product rule on each term; constant unit vectors)} \\
> \mathbf a_0^M &= \ddot x\,\mathbf i + \ddot y\,\mathbf j + \ddot z\,\mathbf k \quad &\text{(the same rule once more)} \\
> \mathbf v_0^M(0) &= \frac{2g}{k}\,\mathbf j \quad &\text{(initial velocity of the statement)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^M = \dot x\,\mathbf i + \dot y\,\mathbf j + \dot z\,\mathbf k, \qquad \mathbf a_0^M = \ddot x\,\mathbf i + \ddot y\,\mathbf j + \ddot z\,\mathbf k}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ for the derivatives of the unit vectors (zero); $[\mathrm{L\,T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$; $[g/k] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the initial velocity is horizontal and perpendicular to the initial position vector.

### Forces and Equations of Motion

The free-body diagram shows the attraction towards $O$ and the weight. The particle is free, so no reaction acts, and $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p17-fbd.svg]]

> [!derivation] Newton's second law projected on the fixed basis
> **Law:** Newton's second law in an inertial frame; projection on $\mathcal B_0$
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.5; Problems.pdf, p. 9
>
> $$\begin{aligned}
> m\,\mathbf a_0^M &= \mathbf F_c + \mathbf F_g + \mathbf R \quad &\text{(second law in $S_0$)} \\
> \mathbf F_c &= -m k^2\,\mathbf r_0^M, \quad \mathbf F_g = -m g\,\mathbf k, \quad \mathbf R = \mathbf 0 \quad &\text{(attraction towards $O$; weight; free particle)} \\
> m\left(\ddot x\,\mathbf i + \ddot y\,\mathbf j + \ddot z\,\mathbf k\right) &= -m k^2\left(x\,\mathbf i + y\,\mathbf j + z\,\mathbf k\right) - m g\,\mathbf k \quad &\text{(kinematics and forces in $\mathcal B_0$)} \\
> \mathbf i:\ \ddot x + k^2 x &= 0, \quad \mathbf j:\ \ddot y + k^2 y = 0, \quad \mathbf k:\ \ddot z + k^2 z = -g \quad &\text{(dot products with $\mathbf i$, $\mathbf j$, $\mathbf k$; division by $m$)}
> \end{aligned}$$
>
> $$\boxed{\ddot x + k^2 x = 0, \qquad \ddot y + k^2 y = 0, \qquad \ddot z + k^2 z = -g}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$ in every term: $[k^2][\mathrm{L}] = [\mathrm{T^{-2}}][\mathrm{L}]$; the forces $[\mathrm{M}][\mathrm{T^{-2}}][\mathrm{L}] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** three uncoupled harmonic oscillators of angular frequency $k$ (Notes.pdf, Eq. 5.6 with $\omega_0$ equal to $k$); gravity only adds a constant force to the vertical one.

> [!derivation] Horizontal coordinates: free oscillators
> **Law:** characteristic equation of a linear equation with constant coefficients; general solution of the undamped oscillator and its constants
> **Source:** Notes.pdf, Eq. 5.7; Notes.pdf, Eq. 5.8; Notes.pdf, Eq. 5.9; [Lecture 6, Slide 6]
>
> $$\begin{aligned}
> p^2 + k^2 &= 0 \Rightarrow p = \pm \mathrm{i}\, k \quad &\text{(trial $e^{pt}$ in $\ddot x + k^2 x = 0$)} \\
> x &= C_1\cos kt + C_2\sin kt \quad &\text{(real form of the general solution)} \\
> \dot x &= -k C_1\sin kt + k C_2\cos kt \quad &\text{(chain rule: $\tfrac{d}{dt}\cos kt = -k\sin kt$, $\tfrac{d}{dt}\sin kt = k\cos kt$)} \\
> x(0) &= C_1 = \frac{\sqrt3\,g}{k^2}, \qquad \dot x(0) = k C_2 = 0 \quad &\text{(initial data of $x$)} \\
> y(0) &= C_1' = 0, \qquad \dot y(0) = k C_2' = \frac{2g}{k} \Rightarrow C_2' = \frac{2g}{k^2} \quad &\text{(the same solution for $y$, constants $C_1'$, $C_2'$)}
> \end{aligned}$$
>
> $$\boxed{x(t) = \frac{\sqrt3\,g}{k^2}\cos kt, \qquad y(t) = \frac{2g}{k^2}\sin kt}$$
>
> **Units:** $[\mathrm{L}]$; $[kt] = [\mathrm{T^{-1}}][\mathrm{T}] = [1]$; $p$ in $[\mathrm{T^{-1}}]$
> **Meaning:** seen from above, the particle describes an ellipse of semi-axes $\sqrt3\,g/k^2$ and $2g/k^2$ centred on the vertical through $O$.

> [!derivation] Vertical coordinate: oscillator under a constant force
> **Law:** general solution of the complete equation as homogeneous plus particular solution
> **Source:** Notes.pdf, Sec. 5.4; [Lecture 6, Slide 3]
>
> $$\begin{aligned}
> z_p &= -\frac{g}{k^2} \quad &\text{(constant particular solution: $0 + k^2 z_p = -g$)} \\
> z &= -\frac{g}{k^2} + C_1''\cos kt + C_2''\sin kt \quad &\text{(particular plus homogeneous solution)} \\
> z(0) &= -\frac{g}{k^2} + C_1'' = 0 \Rightarrow C_1'' = \frac{g}{k^2} \quad &\text{(initial height)} \\
> \dot z(0) &= k C_2'' = 0 \Rightarrow C_2'' = 0 \quad &\text{(initial vertical rate, chain rule as above)}
> \end{aligned}$$
>
> $$\boxed{z(t) = \frac{g}{k^2}\left(\cos kt - 1\right)}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** the weight shifts the centre of the vertical oscillation to the equilibrium height $-g/k^2$, where the attraction balances the weight; the particle oscillates between the height of $O$ and twice that depth.

### Answers and Checks

#### (a) Shape of the path

> [!derivation] The path is a great circle of a sphere
> **Law:** a linear relation among the coordinates is a plane; a constant distance to a point is a sphere; their intersection is a circle
> **Source:** Notes.pdf, Eq. 2.5; Problems.pdf, p. 73
>
> $$\begin{aligned}
> \cos kt &= \frac{k^2 x}{\sqrt3\,g} \quad &\text{(from the law of $x$)} \\
> z &= \frac{g}{k^2}\cdot\frac{k^2 x}{\sqrt3\,g} - \frac{g}{k^2} = \frac{x}{\sqrt3} - \frac{g}{k^2} \quad &\text{(substitution in the law of $z$)} \\
> x - \sqrt3\,z &= \frac{\sqrt3\,g}{k^2} \quad &\text{(multiplication by $\sqrt3$; the plane)} \\
> x^2 + y^2 + \left(z + \frac{g}{k^2}\right)^2 &= \frac{g^2}{k^4}\left(3\cos^2 kt + 4\sin^2 kt + \cos^2 kt\right) \quad &\text{(squares of the three laws, with $z + g/k^2 = (g/k^2)\cos kt$)} \\
> &= \frac{4g^2}{k^4}\left(\cos^2 kt + \sin^2 kt\right) = \frac{4g^2}{k^4} \quad &\text{(common factor 4; Pythagorean identity)} \\
> 0 - \sqrt3\left(-\frac{g}{k^2}\right) &= \frac{\sqrt3\,g}{k^2} \quad &\text{(the centre $C = (0, 0, -g/k^2)$ satisfies the plane)}
> \end{aligned}$$
>
> $$\boxed{\text{plane } x - \sqrt3\,z = \frac{\sqrt3\,g}{k^2}; \quad \text{sphere } x^2 + y^2 + \left(z + \frac{g}{k^2}\right)^2 = \frac{4g^2}{k^4}; \quad \text{path: circle of centre } C,\ R = \frac{2g}{k^2}}$$
>
> **Units:** every term of the plane in $[\mathrm{L}]$; every term of the sphere in $[\mathrm{L^2}]$; $[R] = [\mathrm{L}]$
> **Meaning:** the plane passes through the centre of the sphere, so the path is a great circle, of radius $2g/k^2$, centred at the equilibrium point $C$ below $O$.

![[attachments/EM-SOL/p17-path-plane.svg]]

> [!derivation] The motion written in the basis of the plane
> **Law:** change of basis of the position vector relative to the centre $C$
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 2.2
>
> $$\begin{aligned}
> \overrightarrow{CM} &= \mathbf r_0^M - \overrightarrow{OC} = x\,\mathbf i + y\,\mathbf j + \left(z + \frac{g}{k^2}\right)\mathbf k \quad &\text{($\overrightarrow{OC} = -(g/k^2)\,\mathbf k$)} \\
> &= \frac{g}{k^2}\left(\sqrt3\cos kt\,\mathbf i + \cos kt\,\mathbf k\right) + \frac{2g}{k^2}\sin kt\,\mathbf j \quad &\text{(the three laws)} \\
> &= \frac{2g}{k^2}\cos kt\left(\tfrac{\sqrt3}{2}\,\mathbf i + \tfrac12\,\mathbf k\right) + \frac{2g}{k^2}\sin kt\,\mathbf j \quad &\text{(factor 2 taken out of the first bracket)} \\
> &= \frac{2g}{k^2}\left(\cos kt\,\mathbf e_1 + \sin kt\,\mathbf j\right) \quad &\text{(first column of $[{}_0R_1]$)} \\
> \overrightarrow{CM}\cdot\mathbf e_3 &= \frac{2g}{k^2}\cos kt\left(-\tfrac{\sqrt3}{4} + \tfrac{\sqrt3}{4}\right) = 0 \quad &\text{(the path has no component along the normal $\mathbf e_3$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^M = -\frac{g}{k^2}\,\mathbf k + \frac{2g}{k^2}\left(\cos kt\,\mathbf e_1 + \sin kt\,\mathbf j\right)}$$
>
> **Units:** $[\mathrm{L}]$; the trigonometric arguments are dimensionless
> **Meaning:** the particle moves round the circle of centre $C$ and radius $2g/k^2$ in the plane spanned by $\mathbf e_1$ and $\mathbf j$, which is tilted by 30 degrees from the horizontal about $\mathbf j$; it starts at the end of $\mathbf e_1$ and sweeps the angle $kt$ uniformly, once every period $2\pi/k$.

#### (b) Velocity as a function of time

> [!derivation] Velocity and speed
> **Law:** time derivative of each coordinate with the chain rule; modulus from the components
> **Source:** Notes.pdf, Eq. 2.6
>
> $$\begin{aligned}
> \dot x &= \frac{\sqrt3\,g}{k^2}\left(-k\sin kt\right), \quad \dot y = \frac{2g}{k^2}\left(k\cos kt\right), \quad \dot z = \frac{g}{k^2}\left(-k\sin kt\right) \quad &\text{(chain rule on each law)} \\
> \mathbf v_0^M &= -\frac{\sqrt3\,g}{k}\sin kt\,\mathbf i + \frac{2g}{k}\cos kt\,\mathbf j - \frac{g}{k}\sin kt\,\mathbf k \quad &\text{(components assembled)} \\
> &= \frac{2g}{k}\left(-\sin kt\,\mathbf e_1 + \cos kt\,\mathbf j\right) \quad &\text{(first and third components grouped as $-\sin kt$ times $2\mathbf e_1$)} \\
> |\mathbf v_0^M|^2 &= \frac{g^2}{k^2}\left(3\sin^2 kt + 4\cos^2 kt + \sin^2 kt\right) = \frac{4g^2}{k^2} \quad &\text{(sum of squares; Pythagorean identity)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^M(t) = -\frac{\sqrt3\,g}{k}\sin kt\,\mathbf i + \frac{2g}{k}\cos kt\,\mathbf j - \frac{g}{k}\sin kt\,\mathbf k, \qquad |\mathbf v_0^M| = \frac{2g}{k}}$$
>
> **Units:** $[g/k] = [\mathrm{L\,T^{-2}}]/[\mathrm{T^{-1}}] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the speed is constant: the motion is uniform circular motion; at the start the velocity equals the data $(2g/k)\,\mathbf j$.

> [!derivation] Consistency check: energy integral derived from the equation of motion
> **Law:** the equation of motion multiplied by the velocity is an exact time derivative
> **Source:** Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31
>
> $$\begin{aligned}
> \mathbf v_0^M\cdot\left(m\,\mathbf a_0^M + m k^2\,\mathbf r_0^M + m g\,\mathbf k\right) &= 0 \quad &\text{(equation of motion, dot product with the velocity)} \\
> m\,\mathbf v_0^M\cdot\mathbf a_0^M &= \frac{d}{dt}\left(\tfrac12 m\,\mathbf v_0^M\cdot\mathbf v_0^M\right) \quad &\text{(product rule on the dot product)} \\
> m k^2\,\mathbf r_0^M\cdot\mathbf v_0^M &= \frac{d}{dt}\left(\tfrac12 m k^2\,\mathbf r_0^M\cdot\mathbf r_0^M\right), \quad m g\,\mathbf k\cdot\mathbf v_0^M = \frac{d}{dt}\left(m g z\right) \quad &\text{(product rule; chain rule with $\dot z = \mathbf k\cdot\mathbf v_0^M$)} \\
> \tfrac12 m |\mathbf v_0^M|^2 + \tfrac12 m k^2\left(x^2 + y^2 + z^2\right) + m g z &= E_0 \quad &\text{(the sum of the three derivatives vanishes)} \\
> \tfrac12 m k^2\left[x^2 + y^2 + \left(z + \frac{g}{k^2}\right)^2\right] - \frac{m g^2}{2k^2} &= \tfrac12 m k^2\left(x^2 + y^2 + z^2\right) + m g z \quad &\text{(square completed in $z$)} \\
> \tfrac12 m |\mathbf v_0^M|^2 &= E_0 - \tfrac12 m k^2\,\frac{4g^2}{k^4} + \frac{m g^2}{2k^2} \quad &\text{(on the sphere of part (a))}
> \end{aligned}$$
>
> $$\boxed{|\mathbf v_0^M| = \text{const} = |\mathbf v_0^M(0)| = \frac{2g}{k}}$$
>
> **Units:** every energy term $[\mathrm{M\,L^2\,T^{-2}}]$; the speed $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the force is conservative; on a sphere centred at the equilibrium point the potential energy is constant, so the kinetic energy and the speed are constant, as found by differentiation.

> [!derivation] Consistency of the circular motion
> **Law:** acceleration of a uniform circular motion compared with the force per unit mass
> **Source:** Notes.pdf, Eq. 2.17; Notes.pdf, Eq. 4.4
>
> $$\begin{aligned}
> \mathbf a_0^M &= -k^2\,\mathbf r_0^M - g\,\mathbf k = -k^2\left(\mathbf r_0^M + \frac{g}{k^2}\,\mathbf k\right) = -k^2\,\overrightarrow{CM} \quad &\text{(equation of motion; $\overrightarrow{OC} = -(g/k^2)\,\mathbf k$)} \\
> |\mathbf a_0^M| &= k^2 R = k^2\,\frac{2g}{k^2} = 2g \quad &\text{(modulus on the circle)} \\
> \frac{|\mathbf v_0^M|^2}{R} &= \frac{4g^2/k^2}{2g/k^2} = 2g \quad &\text{(normal acceleration $\dot s^2/\rho$ of the intrinsic decomposition with $\rho = R$ and $\ddot s = 0$)}
> \end{aligned}$$
>
> $$\boxed{|\mathbf a_0^M| = \frac{|\mathbf v_0^M|^2}{R} = 2g, \qquad \text{angular rate } \frac{|\mathbf v_0^M|}{R} = k}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$ for the accelerations; $[\mathrm{T^{-1}}]$ for the angular rate
> **Meaning:** the resultant of attraction and weight points from $M$ to the centre $C$ and has exactly the centripetal value of the circle; the particle turns at the angular rate $k$.

> [!derivation] Limiting case: no gravity
> **Law:** behaviour of the laws when the constant force vanishes
> **Source:** Notes.pdf, Eq. 5.7
>
> If gravity is switched off while the initial data keep the same numerical values $X_0$ and $V_0$ (initial distance and initial speed), the vertical oscillation disappears and the horizontal laws remain.
>
> $$\begin{aligned}
> z_p &= -\frac{g}{k^2} \to 0, \qquad z(t) \to 0 \quad &\text{(the vertical equation becomes homogeneous with zero data)} \\
> x &= X_0\cos kt, \qquad y = \frac{V_0}{k}\sin kt \quad &\text{(horizontal laws unchanged)}
> \end{aligned}$$
>
> $$\boxed{g \to 0:\ \text{a horizontal ellipse centred at } O \text{ with semi-axes } X_0 \text{ and } V_0/k}$$
>
> **Units:** $X_0$ and $V_0/k$ in $[\mathrm{L}]$
> **Meaning:** without weight the linear attraction alone gives the classical centred ellipse; the weight is what moves the centre to $C$ and tilts the plane of the path, which with the given data is a circle.

| Part of the statement | Answer |
| :--- | :--- |
| Motion | $\mathbf r_0^M = \frac{\sqrt3 g}{k^2}\cos kt\,\mathbf i + \frac{2g}{k^2}\sin kt\,\mathbf j + \frac{g}{k^2}(\cos kt - 1)\,\mathbf k$ |
| (a) Shape of the path | great circle of centre $C = (0, 0, -g/k^2)$ and radius $2g/k^2$: intersection of the sphere $x^2 + y^2 + (z + g/k^2)^2 = 4g^2/k^4$ with the plane $x - \sqrt3 z = \sqrt3 g/k^2$ (tilted 30 degrees about $\mathbf j$); uniform motion at the angular rate $k$ |
| (b) Velocity | $\mathbf v_0^M = -\frac{\sqrt3 g}{k}\sin kt\,\mathbf i + \frac{2g}{k}\cos kt\,\mathbf j - \frac{g}{k}\sin kt\,\mathbf k$, constant speed $2g/k$ |

**Check against the official key:** Problems.pdf, p. 73, item 17, prints the same position vector, the same sphere and plane (and notes that other pairs of surfaces describe the same curve) and the same constant speed: **match**. A Runge-Kutta integration of the three equations with unit values of gravity and of the constant, over one period, keeps the distance to the centre equal to 2 m and the speed equal to 2 m/s within the error of the method.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Particle attracted to O under its weight (Problem 17)", "intro": "Unit values g = 1 m/s² and k = 1 1/s (the values of the numerical check of the solution: radius 2 m, speed 2 m/s), k0 vertical upward. The slider is the angle kt, and the default kt = 0 is the initial state of the statement, M at (√3 g/k², 0, 0) with velocity (0, 2g/k, 0). The archetype draws a curve in the horizontal plane through O only: the ellipse drawn is the horizontal projection of the path, with the semi-axes √3 g/k² and 2g/k² of x(t) and y(t), and P is the projection of M. The true position of M is the tip of the blue arrow z drawn down from P (zero at the start, where M is in the plane of O), and the pink arrow is its velocity (scaled by 0.5). The path itself is the circle of radius 2g/k² and centre (0, 0, −g/k²) in the plane tilted 30° about j. The speed and accelerations of the archetype are those of the projection.", "params": {"curve": "ellipse", "a": 1.73205081, "b": 2.0, "rate": 1.0, "accel": 0, "umin": 0, "umax": 360, "extent": 2.0, "g": 1.0, "k": 1.0}, "defaults": {"u": 0}, "sliders": {"u": {"label": "Angle kt"}}, "readouts": [{"label": "Time t = (kt)/k", "expr": "u/k", "unit": "s", "digits": 4}, {"label": "x = (√3 g/k²) cos kt", "expr": "sqrt(3)*g/k^2*cos(u)", "unit": "m", "digits": 4}, {"label": "y = (2g/k²) sin kt", "expr": "2*g/k^2*sin(u)", "unit": "m", "digits": 4}, {"label": "z = (g/k²)(cos kt − 1)", "expr": "g/k^2*(cos(u) - 1)", "unit": "m", "digits": 4}, {"label": "(b) v_x = −(√3 g/k) sin kt", "expr": "-sqrt(3)*g/k*sin(u)", "unit": "m/s", "digits": 4}, {"label": "(b) v_y = (2g/k) cos kt", "expr": "2*g/k*cos(u)", "unit": "m/s", "digits": 4}, {"label": "(b) v_z = −(g/k) sin kt", "expr": "-g/k*sin(u)", "unit": "m/s", "digits": 4}, {"label": "(b) Speed |v|, constant 2g/k", "expr": "sqrt((-sqrt(3)*g/k*sin(u))^2 + (2*g/k*cos(u))^2 + (-g/k*sin(u))^2)", "unit": "m/s", "digits": 4}, {"label": "(a) Distance from the centre C = (0, 0, −g/k²), radius 2g/k²", "expr": "sqrt((sqrt(3)*g/k^2*cos(u))^2 + (2*g/k^2*sin(u))^2 + (g/k^2*(cos(u) - 1) + g/k^2)^2)", "unit": "m", "digits": 4}, {"label": "(a) Plane of the path: x − √3 z, constant √3 g/k²", "expr": "sqrt(3)*g/k^2*cos(u) - sqrt(3)*(g/k^2*(cos(u) - 1))", "unit": "m", "digits": 4}, {"label": "|a| = √((k²x)² + (k²y)² + (k²z + g)²), equal to 2g", "expr": "sqrt((k^2*sqrt(3)*g/k^2*cos(u))^2 + (k^2*2*g/k^2*sin(u))^2 + (k^2*(g/k^2*(cos(u) - 1)) + g)^2)", "unit": "m/s²", "digits": 4}], "vectors": [{"label": "z", "at": ["x", "y", "0"], "comp": ["0", "0", "g/k^2*(cos(u) - 1)"], "scale": 1, "cls": "m3-b1"}, {"label": "v", "at": ["x", "y", "g/k^2*(cos(u) - 1)"], "comp": ["-sqrt(3)*g/k*sin(u)", "2*g/k*cos(u)", "-g/k*sin(u)"], "scale": 0.5, "cls": "m3-w"}]}

---

