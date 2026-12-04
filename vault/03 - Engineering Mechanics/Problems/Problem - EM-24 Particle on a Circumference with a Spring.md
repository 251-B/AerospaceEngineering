---
type: problem
subject: Engineering Mechanics
unit: 3
id: prob-24
title: "Problem 24: Particle on a Circumference with a Spring"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 24: Particle on a Circumference with a Spring"
heading_solution: "Problem 24: Particle on a Circumference with a Spring"
tags: [engineering-mechanics, problem, topic-3]
---
# Problem 24: Particle on a Circumference with a Spring

## Statement

A heavy particle $P$ is constrained to move along a circumference and it is attached to a spring as shown in the figure. The mass of the particle is $m$, and the radius of the circumference is $a$. The other end of the spring is attached to a point of the $y$ axis with coordinates $(0, \beta a)$ and the constant of the spring is equal to $k$.

![[attachments/EM/T3-P24-figure.png]]
*Figure: Particle P on the circumference of radius a centred at O, spring from A = (0, βa) to P, angle θ from the x axis Source: Problems.pdf, p. 12.*

* **(a)** Compute the potential of the forces acting on the particle as a function of the angle $\theta$ (shown in the figure).
* **(b)** Identify the equilibrium positions.

The particle departs from the point $(a, 0)$ of the circumference with an initial velocity $\mathbf{v}_0 = v_0\mathbf{j}$.

* **(c)** Reduce the motion to integrals (i.e., quadratures).
* **(d)** If $\beta = \frac{mg}{ka}$, obtain the position of the particle as a function of time.

Consider now the situation in which an additional force acts on the particle. The force is proportional to, and in the same direction as, the instantaneous velocity. The constant of proportionality is $2m\mu$. The initial conditions are the same as before.

* **(e)** Obtain the position of the particle as a function of time.
* **(f)** Obtain the reaction of the circumference.

---


## Solution

### Reference Frames, Bases and Coordinates

A heavy particle $P$ of mass $m$ slides on a smooth circumference of radius $a$ and centre $O$ in a vertical plane, pulled by a linear spring of constant $k$ anchored at the point $A$ of the vertical axis at height $\beta a$ (Problems.pdf, p. 12). The statement asks for the potential, the equilibria, the quadratures, the motion in the special case of the spring constant matched to the weight, and then the motion and the reaction when an extra force along the velocity acts. The solution follows the Newtonian approach of Notes.pdf, Sec. 7.1 to Sec. 7.7.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the centre of the circumference (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$ of the figure: $\mathbf i$ horizontal to the right, $\mathbf j$ vertical **upward**, $\mathbf k$ the cross product of $\mathbf i$ and $\mathbf j$, out of the paper (⊙) |
| Polar basis | $\mathcal B_1 = \{\mathbf e_R, \mathbf e_\theta, \mathbf k\}$, $\mathcal B_0$ turned by $\theta$ about $\mathbf k$ |
| Coordinate | $\theta$, angle of $OP$ from the axis $Ox$, counterclockwise (figure) |
| Points | $O$ centre; $A$ anchor at $(0, \beta a)$; $P$ particle |
| Constraints | circumference $x^2 + y^2 - a^2 = 0$ and plane $z = 0$: a curve given as the intersection of two surfaces (Notes.pdf, Eq. 6.8); holonomic, stationary, smooth, bilateral (the particle is threaded on the circumference) |
| Degrees of freedom | 3 minus 2: 1, the angle $\theta(t)$ |
| Data | $m$ [kg], $a$ [m], $k$ [N m$^{-1}$], $\beta$ [dimensionless], $g$ [m s$^{-2}$], $v_0$ [m s$^{-1}$], $\mu$ [s$^{-1}$] |
| Applied forces | weight $-mg\,\mathbf j$; spring $-k\,\overrightarrow{AP}$; parts (e) and (f) also $\mathbf F_\mu = 2m\mu\,\mathbf v_0^P$ |
| Reaction | normal subspace of a curve, dimension 2 (Notes.pdf, Eq. 6.16): $\mathbf N = N_R\,\mathbf e_R + N_k\,\mathbf k$ |
| Initial conditions | $\theta(0) = 0$ (the point $(a, 0)$); $\mathbf v_0^P(0) = v_0\,\mathbf j$, hence $a\dot\theta(0) = v_0$ (see the kinematics) |
| Hypotheses | the spring has zero natural length (the statement gives only its constant; with this reading the force is $-k$ times the vector from $A$ to $P$ (it pulls $P$ towards $A$), the zero-length spring of Notes.pdf, Sec. 7.5); in parts (e) and (f) the spring and weight are those of part (d), $\beta = mg/(ka)$, since the statement continues from part (d), and only with this balance does part (e) have a closed-form position; the extra force is taken literally, along the velocity |

![[attachments/EM-SOL/p24-plane.svg]]

### Change of Basis and Position Vector

> [!derivation] Polar basis: rotation about k
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 2.24
>
> View of the figure, $\mathbf k$ out of the paper (⊙), so positive angles are counterclockwise. $\mathbf e_R$ is $\mathbf i$ turned by $\theta$: hypotenuse 1, adjacent leg $\cos\theta$ along $\mathbf i$, opposite leg $\sin\theta$ along $\mathbf j$. $\mathbf e_\theta$ is $\mathbf j$ turned by $\theta$: adjacent leg $\cos\theta$ along $\mathbf j$, opposite leg $\sin\theta$ along minus $\mathbf i$, since the upward vector turned counterclockwise leans to the left (the minus sign).
>
> $$\begin{aligned}
> \mathbf e_R &= \cos\theta\,\mathbf i + \sin\theta\,\mathbf j, \quad \mathbf e_\theta = -\sin\theta\,\mathbf i + \cos\theta\,\mathbf j \quad &\text{(the two right triangles)} \\
> \mathbf e_R\times\mathbf e_\theta &= \left(\cos^2\theta + \sin^2\theta\right)\mathbf k = \mathbf k \quad &\text{(right-handed)} \\
> \det[{}_0R_1] &= 1\cdot\left(\cos\theta\cos\theta - \left(-\sin\theta\right)\sin\theta\right) = 1 \quad &\text{(expansion along the third row)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\theta + \sin^2\theta = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \mathbf i = \cos\theta\,\mathbf e_R - \sin\theta\,\mathbf e_\theta, \quad \mathbf j = \sin\theta\,\mathbf e_R + \cos\theta\,\mathbf e_\theta}$$
>
> **Units:** dimensionless direction cosines: $[1]$
> **Meaning:** $\mathbf e_R$ is normal to the circumference and $\mathbf e_\theta$ tangent to it; the inverse relations (rows of the matrix) project the weight and the spring force.

> [!derivation] Position vector of P and the spring vector
> **Law:** position vectors; vector from the anchor to the particle; its modulus
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5; Problems.pdf, p. 12
>
> The right triangle of $OP$ has hypotenuse $a$, horizontal leg $a\cos\theta$ (adjacent to $\theta$) and vertical leg $a\sin\theta$ (opposite). The vector $\overrightarrow{AP}$ has the same horizontal leg and the vertical leg $a\sin\theta$ minus the height $\beta a$ of $A$.
>
> $$\begin{aligned}
> \mathbf r_0^P &= a\,\mathbf e_R = a\cos\theta\,\mathbf i + a\sin\theta\,\mathbf j \quad &\text{(constraints substituted: radius $a$, plane $z = 0$)} \\
> \overrightarrow{AP} &= \mathbf r_0^P - \beta a\,\mathbf j = a\cos\theta\,\mathbf i + a\left(\sin\theta - \beta\right)\mathbf j \quad &\text{($\overrightarrow{OA} = \beta a\,\mathbf j$)} \\
> |\overrightarrow{AP}|^2 &= a^2\cos^2\theta + a^2\left(\sin^2\theta - 2\beta\sin\theta + \beta^2\right) = a^2\left(1 + \beta^2 - 2\beta\sin\theta\right) \quad &\text{(sum of squares; Pythagorean identity)} \\
> \overrightarrow{AP}\cdot\mathbf e_R &= a\cos^2\theta + a\left(\sin\theta - \beta\right)\sin\theta = a\left(1 - \beta\sin\theta\right) \quad &\text{(components of $\mathbf e_R$)} \\
> \overrightarrow{AP}\cdot\mathbf e_\theta &= -a\cos\theta\sin\theta + a\left(\sin\theta - \beta\right)\cos\theta = -a\beta\cos\theta \quad &\text{(components of $\mathbf e_\theta$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = a\,\mathbf e_R, \qquad \overrightarrow{AP} = a\left(1 - \beta\sin\theta\right)\mathbf e_R - a\beta\cos\theta\,\mathbf e_\theta, \qquad |\overrightarrow{AP}|^2 = a^2\left(1 + \beta^2 - 2\beta\sin\theta\right)}$$
>
> **Units:** $[\mathrm{L}]$ and $[\mathrm{L^2}]$; $\beta$ dimensionless
> **Meaning:** the spring is longest at the bottom and shortest at the top of the circumference.

### Kinematics

> [!derivation] Velocity and acceleration of the particle
> **Law:** derivatives of the polar unit vectors; time derivatives in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.25; Notes.pdf, Eq. 2.26; Notes.pdf, Eq. 4.34; Notes.pdf, Eq. 4.35
>
> $$\begin{aligned}
> \dot{\mathbf e}_R &= \dot\theta\,\mathbf k\times\mathbf e_R = \dot\theta\,\mathbf e_\theta, \quad \dot{\mathbf e}_\theta = \dot\theta\,\mathbf k\times\mathbf e_\theta = -\dot\theta\,\mathbf e_R \quad &\text{($\boldsymbol\omega_{10} = \dot\theta\,\mathbf k$)} \\
> \mathbf v_0^P &= \frac{d}{dt}\left(a\,\mathbf e_R\right) = a\dot\theta\,\mathbf e_\theta \quad &\text{($a$ constant)} \\
> \mathbf a_0^P &= a\ddot\theta\,\mathbf e_\theta + a\dot\theta\,\dot{\mathbf e}_\theta = -a\dot\theta^2\,\mathbf e_R + a\ddot\theta\,\mathbf e_\theta \quad &\text{(product rule)} \\
> \mathbf v_0^P(0) &= a\dot\theta(0)\,\mathbf e_\theta(0) = a\dot\theta(0)\,\mathbf j = v_0\,\mathbf j \Rightarrow \dot\theta(0) = \frac{v_0}{a} \quad &\text{($\mathbf e_\theta(0) = \mathbf j$; data)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = a\dot\theta\,\mathbf e_\theta, \qquad \mathbf a_0^P = -a\dot\theta^2\,\mathbf e_R + a\ddot\theta\,\mathbf e_\theta, \qquad \dot\theta(0) = \frac{v_0}{a}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$; $[v_0/a] = [\mathrm{T^{-1}}]$
> **Meaning:** the velocity is tangent to the circumference; the acceleration has the centripetal part along minus $\mathbf e_R$ and the tangential part along $\mathbf e_\theta$.

### Forces and Equations of Motion

The free-body diagram shows the weight, the spring force towards $A$, the reaction (in the plane along $\mathbf e_R$; out of the plane along $\mathbf k$) and, in parts (e) and (f), the force along the velocity. The frame $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p24-fbd.svg]]

> [!derivation] Newton's second law with all the forces, projected on the polar basis
> **Law:** Newton's second law in an inertial frame with the constraint force of a curve; tangent projection free of the reaction
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 6.13; Notes.pdf, Eq. 6.16; [Lecture 3, Slide 14]
>
> The switch $\epsilon$ is 0 for parts (a) to (d) and 1 for parts (e) and (f).
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= -mg\,\mathbf j - k\,\overrightarrow{AP} + \epsilon\,2m\mu\,\mathbf v_0^P + N_R\,\mathbf e_R + N_k\,\mathbf k \quad &\text{(all forces)} \\
> -mg\,\mathbf j &= -mg\sin\theta\,\mathbf e_R - mg\cos\theta\,\mathbf e_\theta \quad &\text{($\mathbf j$ in $\mathcal B_1$)} \\
> -k\,\overrightarrow{AP} &= -ka\left(1 - \beta\sin\theta\right)\mathbf e_R + ka\beta\cos\theta\,\mathbf e_\theta \quad &\text{(spring vector in $\mathcal B_1$)} \\
> \mathbf e_\theta:\ ma\ddot\theta &= \left(ka\beta - mg\right)\cos\theta + \epsilon\,2m\mu a\dot\theta \quad &\text{(tangent: no reaction)} \\
> \mathbf e_R:\ -ma\dot\theta^2 &= -mg\sin\theta - ka\left(1 - \beta\sin\theta\right) + N_R \quad &\text{(normal in the plane)} \\
> \mathbf k:\ 0 &= N_k \quad &\text{(no motion and no applied force out of the plane)}
> \end{aligned}$$
>
> $$\boxed{ma\ddot\theta = \left(ka\beta - mg\right)\cos\theta + \epsilon\,2m\mu a\dot\theta, \qquad N_R = ka + \left(mg - ka\beta\right)\sin\theta - ma\dot\theta^2, \qquad N_k = 0}$$
>
> **Units:** every term $[\mathrm{M\,L\,T^{-2}}]$: $[ka] = [\mathrm{M\,T^{-2}}][\mathrm{L}]$, $[m\mu a\dot\theta] = [\mathrm{M}][\mathrm{T^{-1}}][\mathrm{L\,T^{-1}}]$
> **Meaning:** the tangent equation is the equation of motion of the single degree of freedom; the radial one gives the reaction afterwards. Weight and spring enter the tangent equation only through the combination $ka\beta - mg$.

### Answers and Checks

#### (a) Potential of the forces

> [!derivation] Potential of the weight and of the spring
> **Law:** a force is conservative when it is minus the gradient of a potential; potential as minus the work along the constraint, with Barrow's rule
> **Source:** Notes.pdf, Eq. 4.14; Notes.pdf, Eq. 4.20; Notes.pdf, Eq. 6.12
>
> $$\begin{aligned}
> -\nabla\left(mgy\right) &= -mg\,\mathbf j, \quad -\nabla\left(\tfrac12 k\,|\mathbf r - \overrightarrow{OA}|^2\right) = -k\left(\mathbf r - \overrightarrow{OA}\right) = -k\,\overrightarrow{AP} \quad &\text{(gradients: both forces derive from a potential)} \\
> V &= mgy + \tfrac12 k\,|\overrightarrow{AP}|^2 = mga\sin\theta + \tfrac12 ka^2\left(1 + \beta^2 - 2\beta\sin\theta\right) \quad &\text{(on the circumference)} \\
> &= \tfrac12 ka^2\left(1 + \beta^2\right) + \left(mg - ka\beta\right)a\sin\theta \quad &\text{(terms in $\sin\theta$ collected)} \\
> V(\theta) - V(0) &= -\int_0^{\theta}\left(\mathbf F_g + \mathbf F_s\right)\cdot\mathbf e_\theta\,a\,d\theta' = -\int_0^{\theta}\left(ka\beta - mg\right)a\cos\theta'\,d\theta' \quad &\text{(work along $d\mathbf r = a\,\mathbf e_\theta\,d\theta'$)} \\
> &= -\left(ka\beta - mg\right)a\left[\sin\theta'\right]_0^{\theta} = \left(mg - ka\beta\right)a\sin\theta \quad &\text{(antiderivative $\sin\theta'$; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{V(\theta) = \tfrac12 ka^2\left(1 + \beta^2\right) + \left(mg - ka\beta\right)a\sin\theta}$$
>
> **Units:** $[mga] = [ka^2] = [\mathrm{M\,L^2\,T^{-2}}]$, an energy
> **Meaning:** the direct sum and the work along the circumference agree; the reaction does no work, so it has no potential and does not enter.

#### (b) Equilibrium positions

> [!derivation] Equilibria and their stability
> **Law:** equilibria are the critical points of the potential; stable at a minimum
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6
>
> $$\begin{aligned}
> \frac{dV}{d\theta} &= \left(mg - ka\beta\right)a\cos\theta = 0 \quad &\text{(also the tangent equation at rest)} \\
> mg \ne ka\beta &\Rightarrow \cos\theta_e = 0 \Rightarrow \theta_e = \tfrac{\pi}{2} \ \text{or} \ \theta_e = -\tfrac{\pi}{2} \quad &\text{(top and bottom)} \\
> \frac{d^2V}{d\theta^2} &= -\left(mg - ka\beta\right)a\sin\theta \quad &\text{(second derivative)} \\
> \frac{d^2V}{d\theta^2}\Big|_{\pi/2} &= \left(ka\beta - mg\right)a, \quad \frac{d^2V}{d\theta^2}\Big|_{-\pi/2} = \left(mg - ka\beta\right)a \quad &\text{(the sign decides the stability)} \\
> mg = ka\beta &\Rightarrow \frac{dV}{d\theta} \equiv 0 \quad &\text{(constant potential)}
> \end{aligned}$$
>
> $$\boxed{\begin{array}{ll} ka\beta \gt mg: & \text{top } \theta_e = \tfrac{\pi}{2} \text{ stable, bottom unstable} \cr ka\beta \lt mg: & \text{bottom } \theta_e = -\tfrac{\pi}{2} \text{ stable, top unstable} \cr ka\beta = mg: & \text{every position is an equilibrium (neutral)} \end{array}}$$
>
> **Units:** $[ka\beta] = [mg] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the spring pulls the particle up with an effective vertical force $ka\beta$ that competes with the weight; when the two balance, nothing drives the particle along the circumference.

#### (c) Reduction to quadratures

> [!derivation] Energy integral and quadrature
> **Law:** the tangent equation multiplied by the angular rate is an exact derivative (chain rule); separation of variables; Barrow's rule
> **Source:** Notes.pdf, Eq. 4.29; Notes.pdf, Eq. 4.31; Notes.pdf, Eq. 4.44
>
> $$\begin{aligned}
> ma^2\dot\theta\ddot\theta - \left(ka\beta - mg\right)a\cos\theta\,\dot\theta &= 0 \quad &\text{(zero $\epsilon$; tangent equation times $a\dot\theta$)} \\
> \frac{d}{dt}\left(\tfrac12 ma^2\dot\theta^2\right) &= ma^2\dot\theta\ddot\theta, \quad \frac{d}{dt}V(\theta) = \frac{dV}{d\theta}\,\dot\theta = \left(mg - ka\beta\right)a\cos\theta\,\dot\theta \quad &\text{(chain rule)} \\
> \left[\tfrac12 ma^2\dot\theta^2 + V(\theta)\right]_0^t &= 0 \quad &\text{(Barrow's rule)} \\
> \tfrac12 ma^2\dot\theta^2 + \left(mg - ka\beta\right)a\sin\theta &= \tfrac12 m v_0^2 \quad &\text{($\theta(0) = 0$, $a\dot\theta(0) = v_0$; constant part of $V$ cancels)} \\
> \dot\theta^2 &= \frac{v_0^2}{a^2} - \frac{2\left(mg - ka\beta\right)}{ma}\sin\theta \quad &\text{(solved for the squared rate)} \\
> \int_0^{\theta}\frac{d\theta'}{\sqrt{\dfrac{v_0^2}{a^2} - \dfrac{2\left(mg - ka\beta\right)}{ma}\sin\theta'}} &= \int_0^t dt' = t \quad &\text{(separation, $\dot\theta \gt 0$ at the start; Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{t = \int_0^{\theta}\frac{d\theta'}{\sqrt{v_0^2/a^2 - 2\left(mg - ka\beta\right)\sin\theta'/(ma)}} \quad \text{(while $\dot\theta \gt 0$; the sign of the root changes at a turning point)}}$$
>
> **Units:** $[v_0^2/a^2] = [\mathrm{T^{-2}}]$; $[(mg - ka\beta)/(ma)] = [\mathrm{M\,L\,T^{-2}}]/[\mathrm{M\,L}] = [\mathrm{T^{-2}}]$; the integral is $[\mathrm{T}]$
> **Meaning:** the mechanical energy is conserved (smooth fixed constraint, conservative forces); the radicand decides whether the particle turns back or goes round the circumference.

#### (d) Motion when the spring balances the weight

> [!derivation] Uniform circular motion
> **Law:** the tangent equation with the balanced coefficient; two integrations with Barrow's rule
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 2.5
>
> $$\begin{aligned}
> ka\beta - mg &= ka\,\frac{mg}{ka} - mg = 0 \quad &\text{($\beta = mg/(ka)$)} \\
> ma\ddot\theta &= 0 \Rightarrow \dot\theta(t) - \dot\theta(0) = \int_0^t 0\,dt' = 0 \Rightarrow \dot\theta = \frac{v_0}{a} \quad &\text{(Barrow's rule)} \\
> \theta(t) - \theta(0) &= \int_0^t \frac{v_0}{a}\,dt' = \left[\frac{v_0}{a}\,t'\right]_0^t = \frac{v_0}{a}\,t \quad &\text{(Barrow's rule, $\theta(0) = 0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P(t) = a\cos\frac{v_0 t}{a}\,\mathbf i + a\sin\frac{v_0 t}{a}\,\mathbf j}$$
>
> **Units:** $[v_0 t/a] = [1]$; position $[\mathrm{L}]$
> **Meaning:** the spring cancels the tangential part of the weight everywhere, so the particle runs round the circumference with the constant speed $v_0$.

#### (e) Motion with the force along the velocity

> [!derivation] Exponentially growing angular rate
> **Law:** the tangent equation with the extra force; separation of variables; substitution and Barrow's rule
> **Source:** Notes.pdf, Eq. 4.4; Problems.pdf, p. 12
>
> Call $\Omega$ the angular rate, the time derivative of $\theta$.
>
> $$\begin{aligned}
> ma\dot\Omega &= 0 + 2m\mu a\,\Omega \Rightarrow \frac{d\Omega}{\Omega} = 2\mu\,dt \quad &\text{(unit $\epsilon$, balanced coefficient; separation)} \\
> \int_{v_0/a}^{\Omega}\frac{d\Omega'}{\Omega'} &= \left[\ln\Omega'\right]_{v_0/a}^{\Omega} = \ln\frac{a\Omega}{v_0} = \int_0^t 2\mu\,dt' = 2\mu t \quad &\text{(antiderivative $\ln$; Barrow's rule on both sides)} \\
> \Omega(t) &= \frac{v_0}{a}\,e^{2\mu t} \quad &\text{(exponential of both sides)} \\
> w &= 2\mu t', \quad dw = 2\mu\,dt', \quad t' = 0 \to w = 0, \quad t' = t \to w = 2\mu t \quad &\text{(substitution and its limits)} \\
> \theta(t) &= \int_0^t \frac{v_0}{a}\,e^{2\mu t'}\,dt' = \frac{v_0}{2\mu a}\int_0^{2\mu t} e^{w}\,dw = \frac{v_0}{2\mu a}\left[e^{w}\right]_0^{2\mu t} \quad &\text{(Barrow's rule, $\theta(0) = 0$)} \\
> &= \frac{v_0}{2\mu a}\left(e^{2\mu t} - 1\right) \quad &\text{(limits substituted)}
> \end{aligned}$$
>
> $$\boxed{\theta(t) = \frac{v_0}{2\mu a}\left(e^{2\mu t} - 1\right), \qquad \mathbf r_0^P(t) = a\cos\theta(t)\,\mathbf i + a\sin\theta(t)\,\mathbf j}$$
>
> **Units:** $[\mu t] = [1]$; $[v_0/(\mu a)] = [\mathrm{L\,T^{-1}}]/([\mathrm{T^{-1}}][\mathrm{L}]) = [1]$, radians
> **Meaning:** a force along the velocity feeds energy into the particle at the rate $2m\mu v^2$, so the angular rate grows exponentially.

#### (f) Reaction of the circumference

> [!derivation] Reaction with the force along the velocity
> **Law:** the normal projections of Newton's law with the motion of part (e)
> **Source:** Notes.pdf, Eq. 6.16; Notes.pdf, Sec. 6.5
>
> $$\begin{aligned}
> N_R &= ka + \left(mg - ka\beta\right)\sin\theta - ma\dot\theta^2 \quad &\text{(radial equation; the extra force is tangent)} \\
> &= ka - ma\,\frac{v_0^2}{a^2}\,e^{4\mu t} \quad &\text{(balanced coefficient; $\dot\theta = (v_0/a)\,e^{2\mu t}$)} \\
> N_k &= 0 \quad &\text{(out-of-plane equation)}
> \end{aligned}$$
>
> $$\boxed{\mathbf N(t) = \left(ka - \frac{m v_0^2}{a}\,e^{4\mu t}\right)\mathbf e_R\big(\theta(t)\big)}$$
>
> **Units:** $[ka] = [m v_0^2/a] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the outward component starts at $ka - m v_0^2/a$ (the radial pull of the spring and weight against the centripetal need) and decreases without bound: the circumference must push the particle inwards harder and harder as it speeds up.

> [!note] Reading of the extra force
> The statement says that the extra force is proportional to the velocity and **in the same direction**, with constant $2m\mu$, and the solution follows it literally. If a viscous damping force opposite to the velocity was meant (the usual model of Notes.pdf, Eq. 5.19), the same steps with the sign of $\mu$ reversed give an angle that grows as $1 - e^{-2\mu t}$ towards the finite limit $v_0/(2\mu a)$, and a radial reaction that tends to $ka$ as the particle comes to rest.

| Part of the statement | Answer |
| :--- | :--- |
| (a) Potential | $V(\theta) = \frac12 ka^2(1 + \beta^2) + (mg - ka\beta)\,a\sin\theta$ |
| (b) Equilibria | $\theta_e = \pm\pi/2$ if $ka\beta \ne mg$ (top stable if $ka\beta \gt mg$, bottom stable if $ka\beta \lt mg$); every $\theta$ if $ka\beta = mg$ |
| (c) Quadrature | $\dot\theta^2 = v_0^2/a^2 - 2(mg - ka\beta)\sin\theta/(ma)$; $t = \int_0^\theta d\theta'/\sqrt{v_0^2/a^2 - 2(mg - ka\beta)\sin\theta'/(ma)}$ |
| (d) Position for $\beta = mg/(ka)$ | $\theta = v_0 t/a$; $\mathbf r_0^P = a\cos(v_0t/a)\,\mathbf i + a\sin(v_0t/a)\,\mathbf j$ |
| (e) Position with the force $2m\mu\,\mathbf v$ | $\theta = \frac{v_0}{2\mu a}(e^{2\mu t} - 1)$; $\mathbf r_0^P = a\cos\theta\,\mathbf i + a\sin\theta\,\mathbf j$ |
| (f) Reaction | $\mathbf N = (ka - \frac{m v_0^2}{a}e^{4\mu t})\,\mathbf e_R$, no component out of the plane |

**Check against the official key:** Problems.pdf, p. 73 lists item 24 with no answer, so there is no key to compare with. Independent checks: the potential obtained as a direct sum and as minus the work along the circumference agree (box of part (a)); and the limiting cases below recover part (d).

> [!derivation] Limiting case: vanishing extra force
> **Law:** first-order expansion of the exponential
> **Source:** Notes.pdf, Eq. 4.4
>
> $$\begin{aligned}
> e^{2\mu t} - 1 &= 2\mu t + \tfrac12\left(2\mu t\right)^2 + \dots \quad &\text{(Taylor series of the exponential)} \\
> \theta(t) &= \frac{v_0}{2\mu a}\left(2\mu t + 2\mu^2 t^2 + \dots\right) \to \frac{v_0 t}{a} \quad &\text{($\mu \to 0$)} \\
> N_R &\to ka - \frac{m v_0^2}{a} \quad &\text{($e^{4\mu t} \to 1$)}
> \end{aligned}$$
>
> $$\boxed{\mu \to 0:\ \theta \to \frac{v_0 t}{a}, \quad N_R \to ka - \frac{m v_0^2}{a}}$$
>
> **Units:** $[\mathrm{rad}]$ and $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** without the extra force the uniform motion of part (d) is recovered, with a constant reaction.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Particle on the circumference pulled by the spring from A = (0, βa) (Problem 24)", "intro": "The statement gives no numbers: sample values m = 1 kg, a = 1 m, k = 20 N/m, β = 0.3, g = 9.81 m/s² and v0 = 2 m/s (kaβ is below mg, so the bottom is the stable equilibrium). The top view is the vertical plane of the figure: i0 to the right and j0 up, as in the statement, so the pink weight arrow points down the page; the other pink arrow is the spring force −k AP, both scaled by 0.04 m/N. The slider is the angle θ of the figure; the default θ = 0 is the start (a, 0), where e_t is the direction of the initial velocity v0 j. The readouts are the potential, the energy integral of part (c) and the radial reaction at the drawn θ; a negative θ̇² means that the angle is not reached. The speed and accelerations of the archetype below them assume a constant rate v0/a, which is the motion of part (d) only.", "params": {"curve": "circle", "R": 1.0, "rate": 2.0, "accel": 0, "umin": -180, "umax": 180, "extent": 1.1, "m": 1.0, "a": 1.0, "ks": 20.0, "beta": 0.3, "g": 9.81, "v0": 2.0}, "defaults": {"u": 0}, "view": "top", "sliders": {"u": {"label": "Angle θ from the axis Ox"}}, "readouts": [{"label": "(a) V − ½ka²(1 + β²) = (mg − kaβ) a sin θ", "expr": "(m*g - ks*a*beta)*a*sin(u)", "unit": "J", "digits": 4}, {"label": "(a) Potential V = ½ka²(1 + β²) + (mg − kaβ) a sin θ", "expr": "0.5*ks*a^2*(1 + beta^2) + (m*g - ks*a*beta)*a*sin(u)", "unit": "J", "digits": 4}, {"label": "Spring length |AP| = a√(1 + β² − 2β sin θ)", "expr": "a*sqrt(1 + beta^2 - 2*beta*sin(u))", "unit": "m", "digits": 4}, {"label": "(b) mg − kaβ (positive: the bottom θ = −90° is stable)", "expr": "m*g - ks*a*beta", "unit": "N", "digits": 4}, {"label": "(c) θ̇² = v0²/a² − 2(mg − kaβ) sin θ/(ma)", "expr": "(v0^2/a^2 - 2*(m*g - ks*a*beta)*sin(u)/(m*a))", "unit": "rad²/s²", "digits": 4}, {"label": "Radial reaction N_R = ka + (mg − kaβ) sin θ − maθ̇²", "expr": "ks*a + (m*g - ks*a*beta)*sin(u) - m*a*(v0^2/a^2 - 2*(m*g - ks*a*beta)*sin(u)/(m*a))", "unit": "N", "digits": 4}, {"label": "(d) Balanced spring β = mg/(ka)", "expr": "m*g/(ks*a)", "unit": "", "digits": 4}], "vectors": [{"label": "mg", "at": ["x", "y", "z"], "comp": ["0", "-m*g", "0"], "scale": 0.04, "cls": "m3-w"}, {"label": "−k AP", "at": ["x", "y", "z"], "comp": ["-ks*x", "-ks*(y - beta*a)", "0"], "scale": 0.04, "cls": "m3-w"}]}

---

