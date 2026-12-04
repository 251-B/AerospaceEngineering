---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-32
title: "Problem 32: Particle with String on Spool"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 32: Particle with String on Spool"
heading_solution: "Problem 32: Particle with String on Spool"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 32: Particle with String on Spool

## Statement

A heavy particle $P$ of mass $m$ is connected by a string of total length $l = 4\pi a$ to a cylindrical spool of radius $a$ and center at $O$ as shown in the figure. The spool rotates at a known constant angular rate $\omega$ counterclockwise. The string is massless, inelastic, thin, and remains always in tension during the motion of the particle. We define the inertial reference frame $Oxy$ as shown in the figure. The other end of the string is attached to the spool at a point $A$ of its perimeter, and we shall call $B$ the instantaneous point of tangency between the straight segment of the string (the segment $BP$) and the spool. We will denote the angle between the local horizontal (axis $Ox$) and the radius $OB$ as $\phi$. Initially, $\mathbf{OA} = -a\mathbf{i}$, and $B$ never reaches $A$.

![[attachments/EM/T3-P32-figure.png]]
*Figure: Spool of radius a centred at O rotating at ω, string wound from A to the tangency point B and straight segment BP Source: Problems.pdf, p. 20.*

* **(a)** Discuss the number of degrees of freedom of the motion of the particle.
* **(b)** Write down the position, velocity and acceleration vectors of $P$ with respect to $Oxy$ as a function of the constants of the problem, time, the angle $\phi$, and its derivatives.
* **(c)** Write down the mathematical expression of the forces acting on $P$.
* **(d)** Is the mechanical energy of $P$ conserved? If so, write down the equation of conservation of mechanical energy; otherwise, explain why it is not conserved.
* **(e)** Write down a closed set of equations that, if solved, would yield $\phi$ (and the other unknowns of the problem, if any) as a function of time. Note that you do not need to solve the equations.
* **(f)** Consider now that $\omega = 0$. Can you write down a first integral of motion that only involves $\phi$ and $\dot{\phi}$ (but not $\ddot{\phi}$) in this case? You may want to rethink your previous answers for this particular case.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ hangs from a string of length $l$, equal to $4\pi a$, whose other end is fixed at the point $A$ of a spool of radius $a$ and centre $O$; the spool turns counterclockwise at the constant rate $\omega$, and the string leaves it at the tangency point $B$, at the angle $\phi$ from $Ox$ (Problems.pdf, p. 20). The statement asks for the degrees of freedom, the kinematics of $P$, its forces, whether its mechanical energy is conserved, a closed set of equations and, for a spool at rest, a first integral. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ of the figure, origin at the centre of the spool (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ along $Ox$ (to the right), $\mathbf j$ along $Oy$ (vertical, **upward**), $\mathbf k$ out of the paper (right-handed) |
| Basis of the tangency point | $\mathcal B_1 = \{\mathbf i_1, \mathbf j_1, \mathbf k\}$, $\mathcal B_0$ turned by $\phi$ about $\mathbf k$: $\mathbf i_1$ along $OB$, $\mathbf j_1$ tangent to the spool at $B$ in the counterclockwise sense |
| Coordinate | $\phi$, the angle from $Ox$ to the radius $OB$, counterclockwise positive (statement) |
| Spool | turns about $\mathbf k$ at the constant rate $\omega \ge 0$; the attachment $A$ turns with it, from $\overrightarrow{OA} = -a\,\mathbf i$ at $t = 0$, so its polar angle is $\pi + \omega t$ |
| Hypotheses | $P$ moves in the plane $Oxy$ of the figure (the plane of the cross-section of the spool); the string is massless, inextensible, thin and always tense (statement); the wound part runs from $B$ counterclockwise to $A$ (figure), and $B$ never reaches $A$; $P$ never touches the spool |
| Constraints | plane of motion, $\mathbf r_0^P\cdot\mathbf k = 0$ (holonomic, stationary, bilateral); string: the straight segment $BP$ is tangent to the spool and its length is $l$ minus the wound arc $AB$ (holonomic, **rheonomic** when $\omega \ne 0$ because $A$ moves with time, **unilateral**: the string can only pull) ([Lecture 3, Slide 21]) |
| Degrees of freedom (a) | 3 coordinates of $P$ minus 2 constraint equations: one unknown function, $\phi(t)$. For $\omega \ne 0$ the string constraint contains $t$ explicitly (the lecture adds $t$ as an extra coordinate, [Lecture 3, Slide 21]), but $\omega t$ is prescribed, so $\phi$ is the only coordinate to solve for; for $\omega = 0$ the constraint is stationary and the problem has exactly one degree of freedom ([Lecture 3, Slide 4]) |
| Data | $m$ [kg], $a$ [m], $l = 4\pi a$ [m], $\omega$ [rad s$^{-1}$], $g$ [m s$^{-2}$] |
| Applied force | weight $-mg\,\mathbf j$ |
| Constraint force | tension of the string, $T \ge 0$ along $PB$, towards $B$ (Notes.pdf, Sec. 7.5) |

![[attachments/EM-SOL/p32-plane.svg]]

### Change of Basis and Position Vector

![[attachments/EM-SOL/p32-rotation-k.svg]]

> [!derivation] Basis of the tangency point: rotation about k
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20
>
> View along $\mathbf k$, which points out of the paper (⊙) because $\mathbf k$ is the cross product of $\mathbf i$ (to the right) and $\mathbf j$ (up): a positive rotation about $\mathbf k$ is counterclockwise, as $\phi$ in the figure. $\mathbf i_1$ is $\mathbf i$ turned by $\phi$: in its right triangle the hypotenuse is 1, the adjacent leg $\cos\phi$ lies along $\mathbf i$ and the opposite leg $\sin\phi$ along $\mathbf j$. $\mathbf j_1$ is $\mathbf j$ turned by $\phi$: the adjacent leg $\cos\phi$ lies along $\mathbf j$ and the opposite leg $\sin\phi$ along minus $\mathbf i$, because the upward vector turned counterclockwise leans to the left (the minus sign).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\phi\,\mathbf i + \sin\phi\,\mathbf j \quad &\text{(right triangle of $\mathbf i_1$: adjacent leg on $\mathbf i$, opposite leg on $\mathbf j$)} \\
> \mathbf j_1 &= -\sin\phi\,\mathbf i + \cos\phi\,\mathbf j \quad &\text{(right triangle of $\mathbf j_1$: opposite leg on $-\mathbf i$, adjacent leg on $\mathbf j$)} \\
> \mathbf i_1\times\mathbf j_1 &= \cos^2\phi\,\mathbf i\times\mathbf j - \sin^2\phi\,\mathbf j\times\mathbf i = \left(\cos^2\phi + \sin^2\phi\right)\mathbf k = \mathbf k \quad &\text{(right-handed: $\mathbf j\times\mathbf i = -\mathbf k$)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos\phi\cdot\cos\phi - \left(-\sin\phi\right)\sin\phi\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\phi + \sin^2\phi = 1 \quad &\text{(row 1 times row 1)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{12} &= \cos\phi\sin\phi - \sin\phi\cos\phi = 0 \quad &\text{(row 1 times row 2; row 3 is the unit row of $\mathbf k$)} \\
> \mathbf j &= \sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1 \quad &\text{(second row of the matrix, Eq. 1.14)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\phi & -\sin\phi & 0 \cr \sin\phi & \cos\phi & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I, \quad \mathbf j = \sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** $\mathbf i_1$ points from $O$ to the tangency point $B$ and $\mathbf j_1$ along the spool at $B$; the last relation projects the weight on $\mathcal B_1$.

> [!derivation] Free length of the string
> **Law:** inextensible string: total length equals wound arc plus straight segment
> **Source:** [Lecture 3, Slide 17]; [Lecture 3, Slide 21]; Problems.pdf, p. 20
>
> The wound part goes from $B$, at the polar angle $\phi$, counterclockwise to $A$, at the polar angle $\pi + \omega t$; an arc of a circle of radius $a$ is the radius times the angle it spans. The free length is $s = |BP|$.
>
> $$\begin{aligned}
> \text{arc } BA &= a\left(\pi + \omega t - \phi\right) \quad &\text{(radius times the angle spanned from $B$ to $A$)} \\
> s &= l - a\left(\pi + \omega t - \phi\right) \quad &\text{(constant total length $l$)} \\
> &= 4\pi a - \pi a - a\omega t + a\phi \quad &\text{($l = 4\pi a$; brackets removed)} \\
> &= a\left(3\pi - \omega t + \phi\right) \quad &\text{(common factor $a$)}
> \end{aligned}$$
>
> $$\boxed{s(t) = a\left(3\pi - \omega t + \phi\right), \qquad 0 \lt \pi + \omega t - \phi \ (\text{$B$ never reaches $A$})}$$
>
> **Units:** $[a] = [\mathrm{L}]$; $[\omega t] = [\phi] = [1]$, so $[s] = [\mathrm{L}]$
> **Meaning:** turning the spool counterclockwise winds the string ($s$ decreases with $t$), while a larger $\phi$ unwinds it; with $\omega = 0$ the free length depends only on $\phi$.

> [!derivation] Position vector of the particle
> **Law:** position vector as a sum of partial vectors; tangency of the free segment
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Sec. 7.4; Problems.pdf, p. 20
>
> $\overrightarrow{OB}$ has length $a$ along $\mathbf i_1$. The free segment is tangent to the spool at $B$ (right angle at $B$ in the figure), so it is along plus or minus $\mathbf j_1$; the wound part continues from $B$ in the sense of plus $\mathbf j_1$ (counterclockwise, towards $A$), so the free part leaves $B$ along minus $\mathbf j_1$, down and to the right in the figure. Because $BP$ is perpendicular to $OB$, which makes the angle $\phi$ with the horizontal, $BP$ makes the angle $\phi$ with the downward vertical: in the right triangle of $BP$ the hypotenuse is $s$, the vertical leg $s\cos\phi$ (adjacent to $\phi$, downwards) and the horizontal leg $s\sin\phi$ (opposite to $\phi$, to the right).
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OB} + \overrightarrow{BP} \quad &\text{(sum of partial vectors)} \\
> &= a\,\mathbf i_1 - s\,\mathbf j_1 \quad &\text{(radius along $\mathbf i_1$; free segment along $-\mathbf j_1$)} \\
> &= a\left(\cos\phi\,\mathbf i + \sin\phi\,\mathbf j\right) - s\left(-\sin\phi\,\mathbf i + \cos\phi\,\mathbf j\right) \quad &\text{($\mathcal B_1$ in $\mathcal B_0$)} \\
> &= \left(a\cos\phi + s\sin\phi\right)\mathbf i + \left(a\sin\phi - s\cos\phi\right)\mathbf j \quad &\text{(components grouped)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = a\,\mathbf i_1 - a\left(3\pi - \omega t + \phi\right)\mathbf j_1, \qquad y_P = a\sin\phi - a\left(3\pi - \omega t + \phi\right)\cos\phi}$$
>
> **Units:** $[\mathrm{L}]$ in every term
> **Meaning:** $P$ lies on the involute of the spool traced by the end of the string; the horizontal leg $s\sin\phi$ and the vertical leg $s\cos\phi$ of the free segment are the dashed projections of the figure.

### Kinematics

> [!derivation] Derivatives of the basis of the tangency point
> **Law:** derivative of a unit vector turning about a fixed axis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \dot\phi\,\mathbf k \quad &\text{($\mathcal B_1$ turns about the fixed $\mathbf k$ with the angle $\phi$)} \\
> \mathbf k\times\mathbf i_1 &= \cos\phi\,\mathbf j - \sin\phi\,\mathbf i = \mathbf j_1 \quad &\text{($\mathbf k\times\mathbf i = \mathbf j$, $\mathbf k\times\mathbf j = -\mathbf i$)} \\
> \mathbf k\times\mathbf j_1 &= -\sin\phi\,\mathbf j - \cos\phi\,\mathbf i = -\mathbf i_1 \quad &\text{(same products)} \\
> \dot{\mathbf i}_1 &= \boldsymbol\omega_{10}\times\mathbf i_1 = \dot\phi\,\mathbf j_1 \quad &\text{(Eq. 1.62)} \\
> \dot{\mathbf j}_1 &= \boldsymbol\omega_{10}\times\mathbf j_1 = -\dot\phi\,\mathbf i_1 \quad &\text{(Eq. 1.62)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf i}_1 = \dot\phi\,\mathbf j_1, \qquad \dot{\mathbf j}_1 = -\dot\phi\,\mathbf i_1}$$
>
> **Units:** $[\dot\phi] = [\mathrm{T^{-1}}]$
> **Meaning:** the basis follows the tangency point $B$, not the spool: it turns with $\dot\phi$, whatever $\omega$ is.

> [!derivation] Rate of change of the free length
> **Law:** chain rule on the free length; the spool rate is constant
> **Source:** Notes.pdf, Eq. 2.3; Problems.pdf, p. 20
>
> $$\begin{aligned}
> \dot s &= \frac{d}{dt}\left[a\left(3\pi - \omega t + \phi\right)\right] = a\left(0 - \omega + \dot\phi\right) \quad &\text{($a$, $\pi$ and $\omega$ constant; chain rule on $\phi(t)$)} \\
> \ddot s &= a\left(\ddot\phi - 0\right) = a\ddot\phi \quad &\text{(derivative of $\dot s$; $\omega$ constant)}
> \end{aligned}$$
>
> $$\boxed{\dot s = a\left(\dot\phi - \omega\right), \qquad \ddot s = a\ddot\phi}$$
>
> **Units:** $[a\dot\phi] = [a\omega] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the free length grows when $B$ advances counterclockwise faster than the attachment $A$.

> [!derivation] (b) Velocity and acceleration of the particle
> **Law:** time derivatives of the position vector in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.4; Notes.pdf, Sec. 7.4
>
> $$\begin{aligned}
> \mathbf v_0^P &= a\,\dot{\mathbf i}_1 - \dot s\,\mathbf j_1 - s\,\dot{\mathbf j}_1 \quad &\text{(product rule on $s\,\mathbf j_1$; $a$ constant)} \\
> &= a\dot\phi\,\mathbf j_1 - a\left(\dot\phi - \omega\right)\mathbf j_1 + s\dot\phi\,\mathbf i_1 \quad &\text{(derivatives of $\mathbf i_1$, $\mathbf j_1$ and $s$)} \\
> &= s\dot\phi\,\mathbf i_1 + a\omega\,\mathbf j_1 \quad &\text{(the terms in $a\dot\phi\,\mathbf j_1$ cancel)} \\
> \mathbf a_0^P &= \dot s\dot\phi\,\mathbf i_1 + s\ddot\phi\,\mathbf i_1 + s\dot\phi\,\dot{\mathbf i}_1 + a\omega\,\dot{\mathbf j}_1 \quad &\text{(product rule; $a\omega$ constant)} \\
> &= a\left(\dot\phi - \omega\right)\dot\phi\,\mathbf i_1 + s\ddot\phi\,\mathbf i_1 + s\dot\phi^2\,\mathbf j_1 - a\omega\dot\phi\,\mathbf i_1 \quad &\text{(derivatives of $s$, $\mathbf i_1$, $\mathbf j_1$)} \\
> &= \left(s\ddot\phi + a\dot\phi^2 - 2a\omega\dot\phi\right)\mathbf i_1 + s\dot\phi^2\,\mathbf j_1 \quad &\text{(the two terms in $a\omega\dot\phi$ added)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} \mathbf r_0^P = a\,\mathbf i_1 - a\left(3\pi - \omega t + \phi\right)\mathbf j_1 \cr \mathbf v_0^P = a\left(3\pi - \omega t + \phi\right)\dot\phi\,\mathbf i_1 + a\omega\,\mathbf j_1 \cr \mathbf a_0^P = a\left[\left(3\pi - \omega t + \phi\right)\ddot\phi + \dot\phi^2 - 2\omega\dot\phi\right]\mathbf i_1 + a\left(3\pi - \omega t + \phi\right)\dot\phi^2\,\mathbf j_1 \end{array}}$$
>
> **Units:** $[s\dot\phi] = [a\omega] = [\mathrm{L\,T^{-1}}]$; $[s\ddot\phi] = [a\dot\phi^2] = [a\omega\dot\phi] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** $P$ turns about the instantaneous tangency point $B$ on a circle of radius $s$ (the term $s\dot\phi\,\mathbf i_1$, perpendicular to the string) while the spool reels the string in at the speed $a\omega$ along $\mathbf j_1$, from $P$ towards $B$.

### Forces and Equations of Motion

The free-body diagram of $P$ shows its weight and the tension of the string, directed from $P$ to $B$. $S_0$ is inertial, so no inertia force acts; $P$ does not touch the spool, which acts only on the string.

![[attachments/EM-SOL/p32-fbd.svg]]

> [!derivation] (c) Forces on the particle
> **Law:** weight; tension of a massless string along the string, pulling (constraint force of unknown magnitude)
> **Source:** Notes.pdf, Sec. 7.5; [Lecture 3, Slide 13]; [Lecture 3, Slide 17]
>
> $$\begin{aligned}
> \mathbf r_0^B - \mathbf r_0^P &= a\,\mathbf i_1 - \left(a\,\mathbf i_1 - s\,\mathbf j_1\right) = s\,\mathbf j_1 \quad &\text{(the string pulls $P$ towards $B$: unit vector $\mathbf j_1$)} \\
> \mathbf T &= T\,\mathbf j_1, \quad T \ge 0 \quad &\text{(tension, magnitude unknown; a string can only pull)} \\
> -mg\,\mathbf j &= -mg\sin\phi\,\mathbf i_1 - mg\cos\phi\,\mathbf j_1 \quad &\text{($\mathbf j$ in $\mathcal B_1$)} \\
> \mathbf F &= -mg\sin\phi\,\mathbf i_1 + \left(T - mg\cos\phi\right)\mathbf j_1 \quad &\text{(sum: weight plus tension)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = -mg\,\mathbf j + T\,\mathbf j_1 = -mg\sin\phi\,\mathbf i_1 + \left(T - mg\cos\phi\right)\mathbf j_1, \qquad T \ge 0}$$
>
> **Units:** $[mg] = [T] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the tension has no component along $\mathbf i_1$ (perpendicular to the string), so the projection on $\mathbf i_1$ will be free of the unknown $T$.

> [!derivation] (e) Newton's second law: a closed set of equations
> **Law:** Newton's second law in an inertial frame, projected on $\mathcal B_1$; the projection perpendicular to the string is free of the tension
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Sec. 7.6; [Lecture 3, Slide 14]
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -mg\,\mathbf j + T\,\mathbf j_1 \quad &\text{(all the forces; unknowns $\phi$ and $T$)} \\
> \mathbf i_1:\ m\left(s\ddot\phi + a\dot\phi^2 - 2a\omega\dot\phi\right) &= -mg\sin\phi \quad &\text{(dot product with $\mathbf i_1$; no tension)} \\
> \mathbf j_1:\ ms\dot\phi^2 &= -mg\cos\phi + T \quad &\text{(dot product with $\mathbf j_1$)} \\
> a\left[\left(3\pi - \omega t + \phi\right)\ddot\phi - 2\omega\dot\phi + \dot\phi^2\right] &= -g\sin\phi \quad &\text{(first projection divided by $m$; $s$ substituted)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{l} a\left[\left(3\pi - \omega t + \phi\right)\ddot\phi - 2\omega\dot\phi + \dot\phi^2\right] = -g\sin\phi \cr T = ma\left(3\pi - \omega t + \phi\right)\dot\phi^2 + mg\cos\phi \end{array}}$$
>
> **Units:** $[a\ddot\phi] = [a\omega\dot\phi] = [g] = [\mathrm{L\,T^{-2}}]$; $[T] = [ma\dot\phi^2] = [mg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** two scalar equations for the two unknowns $\phi(t)$ and $T(t)$ (the third projection, on $\mathbf k$, is identically zero for planar motion): the first contains only $\phi$ and gives the motion, with a coefficient that depends explicitly on $t$; the second gives the tension afterwards, which must stay positive for the string to be tense.

> [!derivation] (d) Power of the tension and the mechanical energy of P
> **Law:** theorem of kinetic energy (power of the forces); potential of the weight; power of a time-dependent constraint
> **Source:** Notes.pdf, Eq. 4.11; Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; [Lecture 3, Slide 16]; [Lecture 3, Slide 21]
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\tfrac12 m\,\mathbf v_0^P\cdot\mathbf v_0^P\right) &= m\,\mathbf a_0^P\cdot\mathbf v_0^P = \mathbf F\cdot\mathbf v_0^P \quad &\text{(product rule; Newton's second law)} \\
> -mg\,\mathbf j\cdot\mathbf v_0^P &= -mg\,\dot y_P = -\frac{d}{dt}\left(mg\,y_P\right) \quad &\text{(the weight derives from the potential $mg\,y_P$)} \\
> T\,\mathbf j_1\cdot\mathbf v_0^P &= T\,\mathbf j_1\cdot\left(s\dot\phi\,\mathbf i_1 + a\omega\,\mathbf j_1\right) = Ta\omega \quad &\text{(power of the tension; $\mathbf j_1\cdot\mathbf i_1 = 0$)} \\
> \frac{d}{dt}\left(\tfrac12 m\,|\mathbf v_0^P|^2 + mg\,y_P\right) &= Ta\omega \quad &\text{(the two powers moved to their sides)} \\
> |\mathbf v_0^P|^2 &= s^2\dot\phi^2 + a^2\omega^2 \quad &\text{(orthonormal $\mathcal B_1$)}
> \end{aligned}$$
>
> $$\boxed{E = \tfrac12 m\left(s^2\dot\phi^2 + a^2\omega^2\right) + mg\left(a\sin\phi - s\cos\phi\right), \qquad \dot E = Ta\omega \gt 0 \ \text{for } \omega \gt 0: \ E \ \text{not conserved}}$$
>
> **Units:** $[E] = [\mathrm{M\,L^2\,T^{-2}}]$; $[Ta\omega] = [\mathrm{M\,L\,T^{-2}}][\mathrm{L}][\mathrm{T^{-1}}] = [\mathrm{M\,L^2\,T^{-3}}]$, a power
> **Meaning:** the string constraint depends explicitly on time, so the velocity of $P$ is not orthogonal to the tension: the spool, driven at constant rate by its motor, reels $P$ in and works on it at the rate $Ta\omega$; since the string is tense, the mechanical energy of $P$ grows. It is conserved only for $\omega = 0$.

### Answers and Checks

#### (f) Spool at rest

With the spool at rest (zero $\omega$) the attachment $A$ stays at $-a\,\mathbf i$, the string constraint becomes stationary and the free length $a(3\pi + \phi)$ depends on $\phi$ alone. Part (a) becomes exactly one degree of freedom, the velocity of part (b) loses its term along $\mathbf j_1$, and the power of the tension of part (d) vanishes.

> [!derivation] First integral of the motion for a spool at rest
> **Law:** the equation of motion multiplied by a suitable factor is an exact derivative (product and chain rules); Barrow's rule
> **Source:** Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; [Lecture 3, Slide 16]; Problems.pdf, p. 75
>
> $$\begin{aligned}
> a\left[\left(3\pi + \phi\right)\ddot\phi + \dot\phi^2\right] + g\sin\phi &= 0 \quad &\text{(equation of motion with $\omega = 0$)} \\
> a^2\left(3\pi + \phi\right)^2\dot\phi\ddot\phi + a^2\left(3\pi + \phi\right)\dot\phi^3 + ga\left(3\pi + \phi\right)\sin\phi\,\dot\phi &= 0 \quad &\text{(times $a\left(3\pi + \phi\right)\dot\phi$)} \\
> \frac{d}{dt}\left[\tfrac12 a^2\left(3\pi + \phi\right)^2\dot\phi^2\right] &= a^2\left(3\pi + \phi\right)\dot\phi\cdot\dot\phi^2 + a^2\left(3\pi + \phi\right)^2\dot\phi\ddot\phi \quad &\text{(product rule; chain rule on $\left(3\pi + \phi\right)^2$)} \\
> \frac{d}{dt}\left[a\sin\phi - a\left(3\pi + \phi\right)\cos\phi\right] &= a\cos\phi\,\dot\phi - a\dot\phi\cos\phi + a\left(3\pi + \phi\right)\sin\phi\,\dot\phi \quad &\text{(chain and product rules)} \\
> &= a\left(3\pi + \phi\right)\sin\phi\,\dot\phi \quad &\text{(the terms in $a\cos\phi\,\dot\phi$ cancel)} \\
> \frac{d}{dt}\left[\tfrac12 a^2\left(3\pi + \phi\right)^2\dot\phi^2 + g\left(a\sin\phi - a\left(3\pi + \phi\right)\cos\phi\right)\right] &= 0 \quad &\text{(the second line is this sum of derivatives)} \\
> \left[\tfrac12 a^2\left(3\pi + \phi\right)^2\dot\phi^2 + ga\left(\sin\phi - \left(3\pi + \phi\right)\cos\phi\right)\right]_0^t &= 0 \quad &\text{(Barrow's rule between $0$ and $t$)} \\
> \tfrac12 m a^2\left(3\pi + \phi\right)^2\dot\phi^2 + mga\left[\sin\phi - \left(3\pi + \phi\right)\cos\phi\right] &= E \quad &\text{(times $m$; Barrow's rule gives a constant)}
> \end{aligned}$$
>
> $$\boxed{\tfrac12 m\left[a\left(3\pi + \phi\right)\right]^2\dot\phi^2 + mga\left[\sin\phi - \left(3\pi + \phi\right)\cos\phi\right] = E = \text{const}}$$
>
> **Units:** $[m a^2\dot\phi^2] = [mga] = [\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the mechanical energy of part (d) with $\omega = 0$: kinetic energy of the circular motion about $B$ plus the potential of the weight, with the height $y_P$ of the position box. It contains $\phi$ and its rate only, and with the initial data it reduces the motion to a quadrature.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Degrees of freedom | $\omega = 0$: 1 degree of freedom ($\phi$). $\omega \ne 0$: one unknown coordinate $\phi(t)$, plus time as the extra coordinate of a rheonomic constraint (+1 CDOF, [Lecture 3, Slide 21]); $\omega t$ is prescribed |
| (b) Kinematics | $\mathbf r_0^P = a\,\mathbf i_1 - a(3\pi - \omega t + \phi)\,\mathbf j_1$; $\mathbf v_0^P = a(3\pi - \omega t + \phi)\dot\phi\,\mathbf i_1 + a\omega\,\mathbf j_1$; $\mathbf a_0^P = a[(3\pi - \omega t + \phi)\ddot\phi + \dot\phi^2 - 2\omega\dot\phi]\,\mathbf i_1 + a(3\pi - \omega t + \phi)\dot\phi^2\,\mathbf j_1$, with $\mathbf i_1 = \cos\phi\,\mathbf i + \sin\phi\,\mathbf j$, $\mathbf j_1 = -\sin\phi\,\mathbf i + \cos\phi\,\mathbf j$ |
| (c) Forces | weight $-mg\,\mathbf j = -mg(\sin\phi\,\mathbf i_1 + \cos\phi\,\mathbf j_1)$; tension $T\,\mathbf j_1$ towards $B$, $T \ge 0$ |
| (d) Energy | not conserved for $\omega \ne 0$: $\dot E = Ta\omega$ (power of the tension of the moving spool) |
| (e) Closed set | $a[(3\pi - \omega t + \phi)\ddot\phi - 2\omega\dot\phi + \dot\phi^2] = -g\sin\phi$; $T = ma(3\pi - \omega t + \phi)\dot\phi^2 + mg\cos\phi$ |
| (f) Spool at rest | $\frac12 m[a(3\pi + \phi)]^2\dot\phi^2 + mga[\sin\phi - (3\pi + \phi)\cos\phi] = E$ |

**Check against the official key:** Problems.pdf, p. 75, item 32, prints the two projections of Newton's second law along $\mathbf i_1$ and $\mathbf j_1$ exactly as in the box of part (e) (the same equation for $\phi$ and the same equation for the tension $T$), states that the mechanical energy is conserved only for a spool at rest, and prints the same first integral as the box of part (f): **match**, term by term.

> [!derivation] Limiting case: tangency point held fixed
> **Law:** the velocity of the kinematics box with a constant angle
> **Source:** Notes.pdf, Eq. 2.3
>
> If $\phi$ stays constant, $B$ does not move and the spool simply reels the straight string in.
>
> $$\begin{aligned}
> \dot\phi &= 0 \quad &\text{(fixed tangency point)} \\
> \mathbf v_0^P &= 0\cdot\mathbf i_1 + a\omega\,\mathbf j_1 = a\omega\,\mathbf j_1 \quad &\text{(velocity of part (b))} \\
> \dot s &= a\left(0 - \omega\right) = -a\omega \quad &\text{(rate of the free length)}
> \end{aligned}$$
>
> $$\boxed{\dot\phi = 0:\ \mathbf v_0^P = a\omega\,\mathbf j_1, \quad |\mathbf v_0^P| = -\dot s = a\omega}$$
>
> **Units:** $[a\omega] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** $P$ moves straight towards $B$ at the peripheral speed of the spool, exactly the rate at which the string shortens: the kinematics is consistent with the inextensible string.

> [!derivation] Limiting case: small oscillations of the spool at rest
> **Law:** equilibrium of the equation of motion and its linearisation about it
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Eq. 5.6; [Lecture 6, Slide 15]
>
> With $\omega = 0$, the state with constant zero $\phi$ satisfies the equation of motion (the sine vanishes): $B$ is at $(a, 0)$ and $P$ hangs vertically below it at the depth $3\pi a$. For a small $\phi$ the sine is replaced by its argument and the products of $\phi$ with its rate or acceleration, of second order, are dropped.
>
> $$\begin{aligned}
> a\left[\left(3\pi + 0\right)\cdot 0 + 0\right] + g\sin 0 &= 0 \quad &\text{(constant zero $\phi$ is an equilibrium)} \\
> T &= 0 + mg\cos 0 = mg \quad &\text{(tension at the equilibrium)} \\
> 3\pi a\,\ddot\phi + a\phi\ddot\phi + a\dot\phi^2 + g\sin\phi &= 0 \quad &\text{(equation of motion with $\omega = 0$, bracket expanded)} \\
> 3\pi a\,\ddot\phi + g\phi &= 0 \quad &\text{($\sin\phi \simeq \phi$; second-order terms dropped)} \\
> \ddot\phi + \frac{g}{3\pi a}\,\phi &= 0 \quad &\text{(divided by $3\pi a$: the form of Eq. 5.6)}
> \end{aligned}$$
>
> $$\boxed{\omega = 0,\ |\phi| \ll 1:\quad T = mg, \qquad \omega_n = \sqrt{\frac{g}{3\pi a}}}$$
>
> **Units:** $[g/(3\pi a)] = [\mathrm{L\,T^{-2}}]/[\mathrm{L}] = [\mathrm{T^{-2}}]$, so $[\omega_n] = [\mathrm{T^{-1}}]$
> **Meaning:** near the vertical the particle swings like a simple pendulum whose length is the free length $3\pi a$ of the string, hanging from the tangency point; the string carries exactly the weight at rest.

> [!example] Interactive simulator
> sim: {"archetype": "rotating-wire-groove", "title": "String unwinding from the spool, tangency point B at the angle φ (Problem 32)", "intro": "Sample values a = 0.3 m, g = 9.81 m/s², spool rate ω = 0.5 rad/s, drawn at the instant t = 0 with φ̇ = 0 (the statement gives no initial state). The top view is the plane of the figure, i0 to the right and j0 up. The frame slider is the angle φ of B (default 45°, as in the figure), and the blue basis i1, j1 is the basis B1 of the solution, i1 along OB. The wire of the archetype is the tangent to the spool at B, at the distance a from O, and the blue arrow B marks the tangency point; the spool itself is not drawn. The slider q is the coordinate of P along j1, minus the free length s: it must equal −s of the first readout (the default does), and then the dot P is the particle, at the end of the straight string. The relative velocity arrow is aω along j1, the spool reeling the string in at fixed φ; the pink arrow is the weight per unit mass, scaled by 0.1. A is at the angle π + ωt, so B must stay below 180°.", "params": {"wire": "chord", "d": 0.3, "Omega": 0, "qdot": 0.15, "qmin": -4, "qmax": 0, "extent": 3.3, "a": 0.3, "g": 9.81, "w": 0.5, "tt": 0, "phid": 0}, "defaults": {"psi": 45, "q": -3.063053}, "view": "top", "sliders": {"psi": {"label": "Angle φ of the tangency point B", "min": -90, "max": 179}, "q": {"label": "Coordinate of P along j1, minus s (m)", "min": -4, "max": 0, "step": 0.0001}}, "readouts": [{"label": "Free length s = a(3π − ωt + φ)", "expr": "(a*(3*pi - w*tt + psi))", "unit": "m", "digits": 4}, {"label": "Free length drawn, −q (equal to s for the string)", "expr": "-q", "unit": "m", "digits": 4}, {"label": "x_P = a cos φ + s sin φ", "expr": "a*cos(psi) + (a*(3*pi - w*tt + psi))*sin(psi)", "unit": "m", "digits": 4}, {"label": "x of the dot P, read from the drawing", "expr": "x", "unit": "m", "digits": 4}, {"label": "y_P = a sin φ − s cos φ", "expr": "a*sin(psi) - (a*(3*pi - w*tt + psi))*cos(psi)", "unit": "m", "digits": 4}, {"label": "y of the dot P, read from the drawing", "expr": "y", "unit": "m", "digits": 4}, {"label": "(b) Speed |v| = √(s²φ̇² + a²ω²)", "expr": "sqrt((a*(3*pi - w*tt + psi))^2*phid^2 + a^2*w^2)", "unit": "m/s", "digits": 4}, {"label": "(e) Tension per unit mass T/m = sφ̇² + g cos φ", "expr": "(a*(3*pi - w*tt + psi))*phid^2 + g*cos(psi)", "unit": "m/s²", "digits": 4}, {"label": "(e) φ̈ = (2ωφ̇ − φ̇² − (g/a) sin φ)/(3π − ωt + φ)", "expr": "(2*w*phid - phid^2 - (g/a)*sin(psi))/(3*pi - w*tt + psi)", "unit": "rad/s²", "digits": 4}, {"label": "(d) Power of the tension per unit mass, (T/m) a ω", "expr": "((a*(3*pi - w*tt + psi))*phid^2 + g*cos(psi))*a*w", "unit": "W/kg", "digits": 4}, {"label": "(f) ω = 0: E/m = ½[a(3π + φ)]²φ̇² + ga[sin φ − (3π + φ) cos φ]", "expr": "0.5*(a*(3*pi + psi))^2*phid^2 + g*a*(sin(psi) - (3*pi + psi)*cos(psi))", "unit": "J/kg", "digits": 4}, {"label": "Small oscillation of the spool at rest ω_n = √(g/(3πa))", "expr": "sqrt(g/(3*pi*a))", "unit": "rad/s", "digits": 4}], "vectors": [{"label": "B", "at": ["0", "0", "0"], "comp": ["a*cos(psi)", "a*sin(psi)", "0"], "scale": 1, "cls": "m3-b1"}, {"label": "g", "at": ["x", "y", "0"], "comp": ["0", "-g", "0"], "scale": 0.1, "cls": "m3-w"}]}

---

