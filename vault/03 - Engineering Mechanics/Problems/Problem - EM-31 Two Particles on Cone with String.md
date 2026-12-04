---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-31
title: "Problem 31: Two Particles on Cone with String"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 31: Two Particles on Cone with String"
heading_solution: "Problem 31: Two Particles on Cone with String"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 31: Two Particles on Cone with String

## Statement

Two heavy point particles $P_1$ and $P_2$ of mass $m$ each are connected by an inextensible, massless string of total length $\ell$. Particle $P_1$ is constrained to move without friction over the surface of a cone of semiangle $\alpha$ (the particle cannot leave the surface of the cone). The string passes through an aperture at the cone vertex $O$, and it can slide through it without friction. Particle $P_2$ hangs along the cone axis, and is constrained to move along it. We define an inertial reference frame $S_0$ as shown in the figure. We call $\xi$ the length of the fraction of string between $O$ and $P_1$, and $\theta$ the angle formed between the $Ox$ axis and the projection onto the $Oxy$ plane of the $\mathbf{OP}_1$ vector. In the following, assume that the string is always tense and that the particles do not reach point $O$ during motion.

![[attachments/EM/T3-P31-figure.png]]
*Figure: Cone with vertex O and axes X, Y, Z; P1 on the cone surface at string length ξ and angle θ, P2 hanging along the axis Source: Problems.pdf, p. 19.*

* **(a)** Write down the general expression of the position, velocity and acceleration vectors of $P_1$ and $P_2$ as a function of $\theta, \xi$ and the parameters of the problem.
* **(b)** Write down the expression of all forces that act on $P_1$ and $P_2$.
* **(c)** Write down the differential equations that, if solved, would yield the time evolution of $\theta, \xi$, the tension on the string, and any other reaction force in the problem.
* **(d)** What is the mathematical condition that the function $\xi(t)$ must satisfy for the string to remain tense all the time?
* **(e)** How fast should $P_1$ rotate in the $\theta$ direction to have a circular trajectory over a cone parallel? What is the value of the string tension and any other reaction force in the problem in that case? Give your answer as a function of $\xi$ and the parameters of the problem.
* **(f)** Taking these equations as the starting point (or based on the physical considerations of the problem) write down two first-integrals of the problem that do not depend on the string tension or any other reaction force in the problem.

---


## Solution

### Reference Frames, Bases and Coordinates

Two heavy particles of mass $m$ are joined by an inextensible massless string of length $\ell$ that slides without friction through an aperture at the vertex $O$ of a cone of semi-angle $\alpha$. $P_1$ moves without friction on the cone and cannot leave it; $P_2$ hangs inside the cone along its axis and is guided along it (Problems.pdf, p. 19). The coordinates are the length $\xi$ of string between $O$ and $P_1$ and the azimuth $\theta$ of $P_1$. The statement asks for the kinematics, the forces, the equations, the condition for a tense string, the circular motion on a parallel and two first integrals. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ of the figure, origin at the vertex (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$, $\mathbf k$ vertical **upward** (axis $OZ$); the cone opens downwards from $O$ |
| Cylindrical basis | $\mathcal B_1 = \{\mathbf e_R, \mathbf e_\theta, \mathbf k\}$, $\mathcal B_0$ turned by $\theta$ about $\mathbf k$; $\mathbf e_R$ horizontal, towards the meridian of $P_1$ |
| Cone basis | $\mathcal B_2 = \{\mathbf e_\xi, \mathbf e_\theta, \mathbf n\}$: $\mathbf e_\xi$ along the generator from $O$ to $P_1$, $\mathbf n$ the outward normal of the cone; $\mathcal B_1$ turned about $\mathbf e_\theta$ |
| Coordinates | $\xi$ (string length $OP_1$) and $\theta$ (azimuth of the projection of $\overrightarrow{OP_1}$ from $OX$) (statement) |
| Constraints | $P_1$ on the cone (1 equation, holonomic, stationary, smooth, bilateral: it cannot leave the surface); $P_2$ on the axis, $x_2 = y_2 = 0$ (2 equations, holonomic, stationary, smooth, bilateral); string, $\xi + |\overrightarrow{OP_2}| = \ell$ (1 equation joining the two particles, holonomic, stationary, unilateral: a string can only pull) ([Lecture 3, Slide 17]; [Lecture 3, Slide 21]) |
| Degrees of freedom | 6 coordinates of two particles minus 4 constraint equations: 2, namely $\xi(t)$ and $\theta(t)$ |
| Data | $m$ [kg] each, $\ell$ [m], $\alpha$ [rad] with $0 \lt \alpha \lt \pi/2$, $g$ [m s$^{-2}$] |
| Applied forces | weights $-mg\,\mathbf k$ on each particle |
| Constraint forces | on $P_1$: tension $-T\,\mathbf e_\xi$ (towards $O$) and normal reaction $N\,\mathbf n$; on $P_2$: tension $T\,\mathbf k$ and the guide reaction $\mathbf R_2$, normal to the axis (two unknown horizontal components); the same $T$ on both ends (massless string, smooth aperture) |
| Initial conditions | not given: generic $\xi(0)$, $\dot\xi(0)$, $\theta(0)$, $\dot\theta(0)$ |
| Hypotheses | string always tense and particles never at $O$ (statement); $0 \lt \xi \lt \ell$ |

![[attachments/EM-SOL/p31-meridian.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p31-rotation-k.svg]]

> [!derivation] Cylindrical basis: rotation about k
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24
>
> View from above along $\mathbf k$ (⊙): $\mathbf i$ to the right, $\mathbf j$ up, counterclockwise positive. $\mathbf e_R$ is $\mathbf i$ turned by $\theta$: hypotenuse 1, adjacent leg $\cos\theta$ on $\mathbf i$, opposite leg $\sin\theta$ on $\mathbf j$. $\mathbf e_\theta$ is $\mathbf j$ turned by $\theta$: adjacent leg $\cos\theta$ on $\mathbf j$, opposite leg $\sin\theta$ on minus $\mathbf i$ (the upward vector leans to the left: the minus sign).
>
> $$\begin{aligned}
> \mathbf e_R &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \quad \mathbf e_\theta = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(the two right triangles)} \\
> \mathbf e_R\times\mathbf e_\theta &= \left(\cos^2\theta + \sin^2\theta\right)\mathbf k = \mathbf k, \quad \det[{}_0R_1] = \cos^2\theta + \sin^2\theta = 1 \quad &\text{(right-handed; expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{12} &= \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(rows 1 and 2; diagonal entries equal 1)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** dimensionless: $[1]$
> **Meaning:** $\mathbf e_R$ points horizontally from the axis towards the meridian plane of $P_1$.

> [!derivation] Cone basis: rotation about e_theta in the meridian plane
> **Law:** elementary rotation about the second axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.16; Notes.pdf, Eq. 1.19; Notes.pdf, Sec. 6.3
>
> View of the meridian plane of $P_1$ with $\mathbf e_R$ to the right and $\mathbf k$ up: $\mathbf e_\theta$, the cross product of $\mathbf k$ and $\mathbf e_R$, points into the paper (⊗), so a positive rotation about it is clockwise as seen. The generator $OP_1$ makes the semi-angle $\alpha$ with the downward axis, so $\mathbf e_\xi$ is $\mathbf e_R$ turned clockwise by $\pi/2 - \alpha$: a positive rotation of that angle. Its right triangle is the one of $OP_1$: hypotenuse $\xi$, vertical leg $\xi\cos\alpha$ along minus $\mathbf k$ (adjacent to $\alpha$) and horizontal leg $\xi\sin\alpha$ along $\mathbf e_R$ (opposite to $\alpha$); that is the minus sign on $\mathbf k$. The normal $\mathbf n$ is $\mathbf k$ turned by the same angle: it leans towards $\mathbf e_R$, outwards, with components $\cos\alpha$ on $\mathbf e_R$ and $\sin\alpha$ on $\mathbf k$.
>
> $$\begin{aligned}
> \cos\left(\tfrac{\pi}{2} - \alpha\right) &= \sin\alpha, \quad \sin\left(\tfrac{\pi}{2} - \alpha\right) = \cos\alpha \quad &\text{(complementary angles)} \\
> \mathbf e_\xi &= \sin\alpha\,\mathbf e_R - \cos\alpha\,\mathbf k, \quad \mathbf n = \cos\alpha\,\mathbf e_R + \sin\alpha\,\mathbf k \quad &\text{(columns of the rotation about the second axis, angle $\pi/2 - \alpha$)} \\
> \mathbf e_\xi\times\mathbf e_\theta &= \sin\alpha\,\mathbf k - \cos\alpha\left(\mathbf k\times\mathbf e_\theta\right) = \sin\alpha\,\mathbf k + \cos\alpha\,\mathbf e_R = \mathbf n \quad &\text{(right-handed; $\mathbf k\times\mathbf e_\theta = -\mathbf e_R$)} \\
> \det[{}_1R_2] &= \sin\alpha\cdot\sin\alpha - 0 + \cos\alpha\left(0 + \cos\alpha\right) = 1 \quad &\text{(expansion along the first row)} \\
> \left([{}_1R_2][{}_1R_2]^T\right)_{13} &= -\sin\alpha\cos\alpha + \cos\alpha\sin\alpha = 0, \quad \left([{}_1R_2][{}_1R_2]^T\right)_{11} = 1 \quad &\text{(rows 1 and 3)} \\
> \mathbf e_R &= \sin\alpha\,\mathbf e_\xi + \cos\alpha\,\mathbf n, \quad \mathbf k = -\cos\alpha\,\mathbf e_\xi + \sin\alpha\,\mathbf n \quad &\text{(rows 1 and 3 of the matrix)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_2] = \begin{pmatrix} \sin\alpha & 0 & \cos\alpha \cr 0 & 1 & 0 \cr -\cos\alpha & 0 & \sin\alpha \end{pmatrix}, \quad \det[{}_1R_2] = 1, \quad [{}_1R_2][{}_1R_2]^T = I}$$
>
> **Units:** dimensionless: $[1]$
> **Meaning:** $\mathbf e_\xi$ and $\mathbf e_\theta$ span the tangent plane of the cone at $P_1$; $\mathbf n$, normal to the cone, is the only direction of its reaction.

> [!derivation] Position vectors of both particles
> **Law:** position vectors with the constraints substituted
> **Source:** Notes.pdf, Eq. 2.2; [Lecture 3, Slide 17]
>
> $$\begin{aligned}
> \mathbf r_0^{P_1} &= \xi\,\mathbf e_\xi = \xi\sin\alpha\,\mathbf e_R - \xi\cos\alpha\,\mathbf k \quad &\text{(along the generator; legs of the meridian triangle)} \\
> |\overrightarrow{OP_2}| &= \ell - \xi \quad &\text{(inextensible string)} \\
> \mathbf r_0^{P_2} &= -\left(\ell - \xi\right)\mathbf k \quad &\text{(on the axis, below $O$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^{P_1} = \xi\,\mathbf e_\xi, \qquad \mathbf r_0^{P_2} = \left(\xi - \ell\right)\mathbf k}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** when $P_1$ moves away from $O$ along the generator, $P_2$ rises by the same length.

### Kinematics

> [!derivation] Derivatives of the cone basis
> **Law:** derivative of a unit vector of a basis turning about the fixed axis k
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26
>
> $$\begin{aligned}
> \boldsymbol\omega_{20} &= \dot\theta\,\mathbf k \quad &\text{($\alpha$ is constant: the cone basis turns only with $\theta$)} \\
> \dot{\mathbf e}_\xi &= \dot\theta\,\mathbf k\times\left(\sin\alpha\,\mathbf e_R - \cos\alpha\,\mathbf k\right) = \dot\theta\sin\alpha\,\mathbf e_\theta \quad &\text{($\mathbf k\times\mathbf e_R = \mathbf e_\theta$, $\mathbf k\times\mathbf k = \mathbf 0$)} \\
> \dot{\mathbf e}_\theta &= \dot\theta\,\mathbf k\times\mathbf e_\theta = -\dot\theta\,\mathbf e_R = -\dot\theta\left(\sin\alpha\,\mathbf e_\xi + \cos\alpha\,\mathbf n\right) \quad &\text{($\mathbf e_R$ in $\mathcal B_2$)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf e}_\xi = \dot\theta\sin\alpha\,\mathbf e_\theta, \qquad \dot{\mathbf e}_\theta = -\dot\theta\sin\alpha\,\mathbf e_\xi - \dot\theta\cos\alpha\,\mathbf n}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** the generator sweeps round the cone; the azimuthal vector turns inwards, partly along the generator and partly into the cone.

> [!derivation] (a) Position, velocity and acceleration of both particles
> **Law:** time derivatives in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Problems.pdf, p. 19
>
> $$\begin{aligned}
> \mathbf v_0^{P_1} &= \dot\xi\,\mathbf e_\xi + \xi\,\dot{\mathbf e}_\xi = \dot\xi\,\mathbf e_\xi + \xi\dot\theta\sin\alpha\,\mathbf e_\theta \quad &\text{(product rule)} \\
> \mathbf a_0^{P_1} &= \ddot\xi\,\mathbf e_\xi + \dot\xi\dot\theta\sin\alpha\,\mathbf e_\theta + \left(\dot\xi\dot\theta + \xi\ddot\theta\right)\sin\alpha\,\mathbf e_\theta + \xi\dot\theta\sin\alpha\,\dot{\mathbf e}_\theta \quad &\text{(product rule on each term)} \\
> &= \left(\ddot\xi - \xi\dot\theta^2\sin^2\alpha\right)\mathbf e_\xi + \left(2\dot\xi\dot\theta + \xi\ddot\theta\right)\sin\alpha\,\mathbf e_\theta - \xi\dot\theta^2\sin\alpha\cos\alpha\,\mathbf n \quad &\text{(derivative of $\mathbf e_\theta$; grouped)} \\
> \mathbf v_0^{P_2} &= \dot\xi\,\mathbf k, \quad \mathbf a_0^{P_2} = \ddot\xi\,\mathbf k \quad &\text{($\ell$ constant; $\mathbf k$ fixed)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \mathbf r_0^{P_1} = \xi\,\mathbf e_\xi, \quad \mathbf v_0^{P_1} = \dot\xi\,\mathbf e_\xi + \xi\dot\theta\sin\alpha\,\mathbf e_\theta \cr \mathbf a_0^{P_1} = \left(\ddot\xi - \xi\dot\theta^2\sin^2\alpha\right)\mathbf e_\xi + \left(2\dot\xi\dot\theta + \xi\ddot\theta\right)\sin\alpha\,\mathbf e_\theta - \xi\dot\theta^2\sin\alpha\cos\alpha\,\mathbf n \cr \mathbf r_0^{P_2} = \left(\xi - \ell\right)\mathbf k, \quad \mathbf v_0^{P_2} = \dot\xi\,\mathbf k, \quad \mathbf a_0^{P_2} = \ddot\xi\,\mathbf k \end{array}}$$
>
> **Units:** $[\mathrm{L}]$, $[\mathrm{L\,T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$ in every term: e.g. $[\xi\dot\theta^2] = [\dot\xi\dot\theta] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** $\xi\sin\alpha$ is the radius of the parallel of $P_1$; the velocity of $P_1$ has no normal component, as the cone requires, while its acceleration has one: the part of the centripetal acceleration that the normal reaction must supply.

### Forces and Equations of Motion

The free-body diagrams of the two particles show the weights, the tension pulling each one towards the aperture, the normal reaction of the cone on $P_1$ and the reaction of the guide on $P_2$. The frame $S_0$ is inertial.

![[attachments/EM-SOL/p31-fbd.svg]]

> [!derivation] (b) Forces on both particles
> **Law:** weight; tension of a massless string through a smooth aperture; reactions in the normal subspaces
> **Source:** Notes.pdf, Sec. 6.4; Notes.pdf, Sec. 6.5; [Lecture 3, Slide 13]; [Lecture 3, Slide 17]
>
> $$\begin{aligned}
> -mg\,\mathbf k &= mg\cos\alpha\,\mathbf e_\xi - mg\sin\alpha\,\mathbf n \quad &\text{($\mathbf k$ in $\mathcal B_2$)} \\
> \mathbf F^{P_1} &= mg\cos\alpha\,\mathbf e_\xi - mg\sin\alpha\,\mathbf n - T\,\mathbf e_\xi + N\,\mathbf n \quad &\text{(weight, tension towards $O$, normal reaction)} \\
> \mathbf F^{P_2} &= -mg\,\mathbf k + T\,\mathbf k + R_{2x}\,\mathbf i + R_{2y}\,\mathbf j \quad &\text{(weight, tension towards $O$, guide reaction normal to the axis)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F^{P_1} = \left(mg\cos\alpha - T\right)\mathbf e_\xi + \left(N - mg\sin\alpha\right)\mathbf n, \qquad \mathbf F^{P_2} = \left(T - mg\right)\mathbf k + R_{2x}\,\mathbf i + R_{2y}\,\mathbf j}$$
>
> **Units:** every force $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** no force on $P_1$ has an azimuthal component: gravity, the string and the normal all lie in the meridian plane.

> [!derivation] (c) Newton's second law for each particle and the decoupled equations
> **Law:** Newton's second law in an inertial frame with all the constraint forces; elimination of the tension
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 6.11; [Lecture 3, Slide 14]
>
> $$\begin{aligned}
> m\,\mathbf a_0^{P_1} &= \mathbf F^{P_1}, \quad m\,\mathbf a_0^{P_2} = \mathbf F^{P_2} \quad &\text{(all forces of box (b), reactions included)} \\
> P_1,\ \mathbf e_\xi:\ m\left(\ddot\xi - \xi\dot\theta^2\sin^2\alpha\right) &= mg\cos\alpha - T \quad &\text{(along the generator)} \\
> P_1,\ \mathbf e_\theta:\ m\left(2\dot\xi\dot\theta + \xi\ddot\theta\right)\sin\alpha &= 0 \quad &\text{(azimuthal)} \\
> P_1,\ \mathbf n:\ -m\xi\dot\theta^2\sin\alpha\cos\alpha &= N - mg\sin\alpha \quad &\text{(normal to the cone)} \\
> P_2,\ \mathbf k:\ m\ddot\xi &= T - mg \quad &\text{(along the axis)} \\
> P_2,\ \mathbf i,\ \mathbf j:\ 0 &= R_{2x}, \quad 0 = R_{2y} \quad &\text{(normal to the axis)} \\
> m\left(\ddot\xi - \xi\dot\theta^2\sin^2\alpha\right) &= mg\cos\alpha - m\left(\ddot\xi + g\right) \quad &\text{(tension from the equation of $P_2$ substituted)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} 2\ddot\xi - \xi\dot\theta^2\sin^2\alpha + g\left(1 - \cos\alpha\right) = 0, \qquad 2\dot\xi\dot\theta + \xi\ddot\theta = 0 \cr T = m\left(g + \ddot\xi\right), \qquad N = m\sin\alpha\left(g - \xi\dot\theta^2\cos\alpha\right), \qquad \mathbf R_2 = \mathbf 0 \end{array}}$$
>
> **Units:** $[\ddot\xi] = [\xi\dot\theta^2] = [g] = [\mathrm{L\,T^{-2}}]$; $[T] = [N] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** six scalar equations for the six unknowns $\xi$, $\theta$, $T$, $N$ and the two guide components; the first two contain no reaction and give the motion, the others give the tension and the reactions afterwards. The effective inertia of the string motion is $2m$, since both particles move with the rate of $\xi$.

### Answers and Checks

#### (d) Tense string

> [!derivation] Condition for the string to stay tense
> **Law:** a string can only pull: the tension must stay positive (unilateral constraint)
> **Source:** Notes.pdf, Sec. 6.4; [Lecture 3, Slide 21]
>
> $$\begin{aligned}
> T &= m\left(g + \ddot\xi\right) \gt 0 \iff \ddot\xi \gt -g \quad &\text{(equation of $P_2$)} \\
> \ddot\xi &= \tfrac12\left[\xi\dot\theta^2\sin^2\alpha - g\left(1 - \cos\alpha\right)\right] \quad &\text{(decoupled equation of $\xi$)} \\
> T &= m\left[g + \tfrac12\xi\dot\theta^2\sin^2\alpha - \tfrac12 g + \tfrac12 g\cos\alpha\right] = \tfrac{m}{2}\left[g\left(1 + \cos\alpha\right) + \xi\dot\theta^2\sin^2\alpha\right] \quad &\text{(substitution)}
> \end{aligned}$$
>
> $$\boxed{\ddot\xi(t) \gt -g \ \text{for all } t; \qquad T = \tfrac{m}{2}\left[g\left(1 + \cos\alpha\right) + \xi\dot\theta^2\sin^2\alpha\right] \gt 0}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$; $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the hanging particle must never accelerate downwards faster than free fall; along any motion of these equations the tension is a sum of positive terms, so the condition holds automatically while both particles are away from $O$.

> [!warning] Discrepancy with the official solution
> The key (Problems.pdf, p. 74, item 31) states the condition as the second derivative of $\xi$ greater than $g$, with no minus sign. This solution keeps the second derivative greater than minus $g$: the equation of $P_2$ gives the tension as $m$ times the sum of $g$ and that second derivative, and the key's own circular motion of part (e), with the tension $mg$ and a constant $\xi$, would violate the condition as printed.

#### (e) Circular motion on a parallel

> [!derivation] Angular rate, tension and reaction on a parallel
> **Law:** constant generator length in the decoupled equations; the reactions follow
> **Source:** Notes.pdf, Eq. 4.4; Problems.pdf, p. 19
>
> $$\begin{aligned}
> -\xi\dot\theta^2\sin^2\alpha + g\left(1 - \cos\alpha\right) &= 0 \quad &\text{($\dot\xi = \ddot\xi = 0$; the azimuthal equation gives $\ddot\theta = 0$)} \\
> \dot\theta^2 &= \frac{g\left(1 - \cos\alpha\right)}{\xi\sin^2\alpha} = \frac{g}{\xi\left(1 + \cos\alpha\right)} \quad &\text{($\sin^2\alpha = (1 - \cos\alpha)(1 + \cos\alpha)$)} \\
> T &= m\left(g + 0\right) = mg \quad &\text{(equation of $P_2$)} \\
> N &= m\sin\alpha\left(g - \frac{g\cos\alpha}{1 + \cos\alpha}\right) = \frac{mg\sin\alpha}{1 + \cos\alpha} = \frac{mg\left(1 - \cos\alpha\right)}{\sin\alpha} \quad &\text{(reaction formula; same identity)}
> \end{aligned}$$
>
> $$\boxed{\dot\theta = \sqrt{\frac{g}{\xi\left(1 + \cos\alpha\right)}}, \quad -T\,\mathbf e_\xi = mg\left(-\sin\alpha\,\mathbf e_R + \cos\alpha\,\mathbf k\right), \quad N\,\mathbf n = \frac{mg\left(1 - \cos\alpha\right)}{\sin\alpha}\left(\cos\alpha\,\mathbf e_R + \sin\alpha\,\mathbf k\right), \quad \mathbf R_2 = \mathbf 0}$$
>
> **Units:** $[\sqrt{g/\xi}] = [\mathrm{T^{-1}}]$; forces $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** $P_2$ hangs at rest, so the string carries exactly its weight; on $P_1$ the horizontal parts of tension and reaction give the centripetal force and their vertical parts carry the weight. The reaction is positive: the cone pushes outwards on $P_1$.

#### (f) Two first integrals

> [!derivation] Areal integral and energy integral derived from the equations of motion
> **Law:** exact derivatives (product and chain rules); Barrow's rule
> **Source:** Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; [Lecture 3, Slide 17]
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\xi^2\dot\theta\right) &= 2\xi\dot\xi\dot\theta + \xi^2\ddot\theta = \xi\left(2\dot\xi\dot\theta + \xi\ddot\theta\right) = 0 \quad &\text{(product and chain rules; azimuthal equation)} \\
> \left[\xi^2\dot\theta\right]_0^t &= 0 \Rightarrow \xi^2\dot\theta = C_1 \quad &\text{(Barrow's rule)} \\
> 2\dot\xi\ddot\xi - \frac{C_1^2\sin^2\alpha}{\xi^3}\,\dot\xi + g\left(1 - \cos\alpha\right)\dot\xi &= 0 \quad &\text{(equation of $\xi$ times $\dot\xi$; $\xi\dot\theta^2 = C_1^2/\xi^3$)} \\
> \frac{d}{dt}\left(\dot\xi^2\right) &= 2\dot\xi\ddot\xi, \quad \frac{d}{dt}\left(\frac{C_1^2\sin^2\alpha}{2\xi^2}\right) = -\frac{C_1^2\sin^2\alpha}{\xi^3}\,\dot\xi \quad &\text{(chain rule)} \\
> \left[\dot\xi^2 + \frac{C_1^2\sin^2\alpha}{2\xi^2} + g\left(1 - \cos\alpha\right)\xi\right]_0^t &= 0 \quad &\text{(sum of exact derivatives; Barrow's rule)} \\
> 2\dot\xi^2 + \xi^2\dot\theta^2\sin^2\alpha + 2g\xi\left(1 - \cos\alpha\right) &= C_2 \quad &\text{(times 2; $C_1^2/\xi^2 = \xi^2\dot\theta^2$)} \\
> E &= m\dot\xi^2 + \tfrac12 m\xi^2\dot\theta^2\sin^2\alpha - mg\xi\cos\alpha - mg\left(\ell - \xi\right) = \tfrac{m}{2}\,C_2 - mg\ell \quad &\text{(kinetic plus potential energy of both particles)}
> \end{aligned}$$
>
> $$\boxed{\xi^2\dot\theta = C_1, \qquad 2\dot\xi^2 + \xi^2\dot\theta^2\sin^2\alpha + 2g\xi\left(1 - \cos\alpha\right) = C_2}$$
>
> **Units:** $[C_1] = [\mathrm{L^2\,T^{-1}}]$; every term of the second integral $[\mathrm{L^2\,T^{-2}}]$
> **Meaning:** the first is the angular momentum of $P_1$ about the axis divided by $m\sin^2\alpha$, constant because no force has a moment about the axis; the second is the mechanical energy of the pair: the stationary smooth constraints do no work and the string only transfers energy from one particle to the other, its works on the two ends cancelling.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Kinematics | $\mathbf r_0^{P_1} = \xi\,\mathbf e_\xi$; $\mathbf v_0^{P_1} = \dot\xi\,\mathbf e_\xi + \xi\dot\theta\sin\alpha\,\mathbf e_\theta$; $\mathbf a_0^{P_1} = (\ddot\xi - \xi\dot\theta^2\sin^2\alpha)\,\mathbf e_\xi + (2\dot\xi\dot\theta + \xi\ddot\theta)\sin\alpha\,\mathbf e_\theta - \xi\dot\theta^2\sin\alpha\cos\alpha\,\mathbf n$; $\mathbf r_0^{P_2} = (\xi - \ell)\,\mathbf k$, $\mathbf v_0^{P_2} = \dot\xi\,\mathbf k$, $\mathbf a_0^{P_2} = \ddot\xi\,\mathbf k$ |
| (b) Forces | $P_1$: $-mg\,\mathbf k$, $-T\,\mathbf e_\xi$, $N\,\mathbf n$; $P_2$: $-mg\,\mathbf k$, $T\,\mathbf k$, $\mathbf R_2 \perp \mathbf k$ |
| (c) Equations | $2\ddot\xi - \xi\dot\theta^2\sin^2\alpha + g(1 - \cos\alpha) = 0$; $2\dot\xi\dot\theta + \xi\ddot\theta = 0$; $T = m(g + \ddot\xi)$; $N = m\sin\alpha(g - \xi\dot\theta^2\cos\alpha)$; $\mathbf R_2 = \mathbf 0$ |
| (d) Tense string | $\ddot\xi \gt -g$ (always satisfied: $T = \frac m2[g(1 + \cos\alpha) + \xi\dot\theta^2\sin^2\alpha]$) |
| (e) Circular parallel | $\xi\dot\theta^2\sin^2\alpha = g(1 - \cos\alpha)$; $T = mg$; $N = mg(1 - \cos\alpha)/\sin\alpha$ along $\mathbf n = \cos\alpha\,\mathbf e_R + \sin\alpha\,\mathbf k$; $\mathbf R_2 = \mathbf 0$ |
| (f) First integrals | $\xi^2\dot\theta = C_1$; $2\dot\xi^2 + \xi^2\dot\theta^2\sin^2\alpha + 2g\xi(1 - \cos\alpha) = C_2$ |

**Check against the official key:** Problems.pdf, p. 74, item 31, gives two degrees of freedom, the same two first integrals, the same condition for the circular parallel and the same tension and normal force (**match**), with two remarks. The key writes the direction of the normal force with $\mathbf e_\theta$ where this solution has $\mathbf k$: a combination of a horizontal radial and a horizontal azimuthal vector would not be normal to the cone, so the key's symbol is read as the vertical unit vector, and the magnitudes agree. The condition for a tense string differs by a sign (warning box of part (d)).

> [!derivation] Limiting case: a flat table with a hole
> **Law:** the equations with a right semi-angle
> **Source:** Notes.pdf, Eq. 4.4
>
> With a semi-angle of a right angle the cone becomes the horizontal plane through $O$ and $P_1$ moves on a table, with $P_2$ hanging through the hole.
>
> $$\begin{aligned}
> \cos\alpha &\to 0, \quad \sin\alpha \to 1 \quad &\text{($\alpha \to \pi/2$)} \\
> 2\ddot\xi - \xi\dot\theta^2 + g &= 0, \quad \dot\theta^2 \to \frac{g}{\xi}, \quad N \to mg \quad &\text{(equation of $\xi$, circular rate, reaction)}
> \end{aligned}$$
>
> $$\boxed{\alpha \to \tfrac{\pi}{2}:\ m\xi\dot\theta^2 = mg \ \text{on a circle}, \quad N = mg}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the classical table-with-a-hole problem: on a circle the centripetal force of $P_1$ is the weight of $P_2$ carried by the string, and the table carries the weight of $P_1$.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "P1 on the cone, P2 hanging on the axis (Problem 31)", "intro": "The statement gives no numbers: sample values α = 30°, ℓ = 2.5 m, g = 9.81 m/s². The cone opens downwards from the vertex O; the wire of the archetype is the generator through P1, 60° below the horizontal, turning about the vertical k0 with the azimuth θ (frame slider). The slider q is the string length ξ from O to P1, and the blue arrow from O down the axis ends at P2, at the depth ℓ − ξ. The default ξ = 1 m is a sample circular parallel of part (e), and the frame rate, 2.293 rad/s, is the rate of that parallel, so the drag velocity arrow is the velocity of P1 on it. The readouts use that frame rate for θ̇: moving q away from 1 m shows the radial acceleration and the forces for the same θ̇.", "params": {"wire": "line", "beta": -60, "hgt": 0, "Omega": 2.29285, "qdot": 0, "qmin": 0.1, "qmax": 1.9, "extent": 2, "g": 9.81, "alph": 0.523598776, "ell": 2.5}, "defaults": {"psi": 0, "q": 1}, "sliders": {"psi": {"label": "Azimuth θ"}, "q": {"label": "String length ξ from O to P1 (m)", "min": 0.1, "max": 1.9, "step": 0.01}}, "readouts": [{"label": "Distance of P1 to the axis ξ sin α", "expr": "q*sin(alph)", "unit": "m", "digits": 4}, {"label": "(e) Rate of the circular parallel θ̇ = √(g/(ξ(1 + cos α)))", "expr": "sqrt(g/(q*(1 + cos(alph))))", "unit": "rad/s", "digits": 4}, {"label": "(c) ξ̈ = ½[ξθ̇² sin²α − g(1 − cos α)], θ̇ the frame rate", "expr": "0.5*(q*Omega^2*sin(alph)^2 - g*(1 - cos(alph)))", "unit": "m/s²", "digits": 4}, {"label": "(d) Tension T/(mg) = [g(1 + cos α) + ξθ̇² sin²α]/(2g)", "expr": "(g*(1 + cos(alph)) + q*Omega^2*sin(alph)^2)/(2*g)", "unit": "", "digits": 4}, {"label": "(c) Normal reaction N/(mg) = sin α (g − ξθ̇² cos α)/g", "expr": "sin(alph)*(g - q*Omega^2*cos(alph))/g", "unit": "", "digits": 4}, {"label": "(e) Its value on a parallel, (1 − cos α)/sin α", "expr": "(1 - cos(alph))/sin(alph)", "unit": "", "digits": 4}, {"label": "Depth of P2 below O, ℓ − ξ", "expr": "ell - q", "unit": "m", "digits": 4}, {"label": "(f) Areal constant C1 = ξ²θ̇", "expr": "q^2*Omega", "unit": "m²/s", "digits": 4}], "vectors": [{"label": "P2", "at": ["0", "0", "0"], "comp": ["0", "0", "-(ell - q)"], "scale": 1, "cls": "m3-b1"}]}

---

