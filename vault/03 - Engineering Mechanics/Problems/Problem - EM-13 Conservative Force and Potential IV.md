---
type: problem
subject: Engineering Mechanics
unit: 2
id: prob-13
title: "Problem 13: Conservative Force and Potential IV"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 13: Conservative Force and Potential IV"
heading_solution: "Problem 13: Conservative Force and Potential IV"
tags: [engineering-mechanics, problem, topic-2]
---
# Problem 13: Conservative Force and Potential IV

## Statement

A particle of mass $m$ moves along the $Ox$ axis under the potential:

$$ V(x) = mgx\left[\left(\frac{x}{a}\right)^2 - 3\right] $$

Compute the evolution of the particle as a function of time, when it is released from $x_0 = a$ with an initial velocity $v_0 = \sqrt{8ga}$ directed along the positive $Ox$ axis.

*(Tip: $\int \frac{dx}{(x+1)\sqrt{2-x}} = -\frac{2}{\sqrt{3}}\text{arctanh}\left(\sqrt{\frac{2-x}{3}}\right)$)*.

---


## Solution

### Reference Frames, Bases and Coordinates

A particle of mass $m$ moves along the axis $Ox$ of an inertial frame under a force that derives from the potential of the statement. The motion is one-dimensional, so the mechanical energy is a first integral and the time law follows from one quadrature, as in Notes.pdf, Sec. 4.5 (one-dimensional conservative motion). The integral given in the tip of the statement is used, and it is verified by differentiation before it is used.

| Symbol | Meaning | Units |
| :--- | :--- | :--- |
| $S_0 = \{O;\ \mathbf i, \mathbf j, \mathbf k\}$ | inertial frame; $O$ the origin of the potential; $\mathbf i$ along the axis $Ox$, positive in the sense of the initial velocity | - |
| $m$ | mass of the particle | kg |
| $g$ | positive constant with units of acceleration (it appears in the potential) | m/s$^2$ |
| $a$ | positive length of the potential | m |
| $V(x) = mgx\left[(x/a)^2 - 3\right]$ | potential energy of the statement | J |
| $x(t)$ | coordinate of the particle on $Ox$ (the only degree of freedom) | m |
| $y = x/a$ | dimensionless coordinate | - |
| $x_0 = a$, $\dot x(0) = v_0 = \sqrt{8ga}$ | initial conditions (statement), velocity along $+\mathbf i$ | m, m/s |
| $\mathbf R_\perp = R_y\,\mathbf j + R_z\,\mathbf k$ | resultant of the forces normal to the axis (unknown) | N |
| $E$ | mechanical energy, kinetic plus potential | J |
| $\lambda = \sqrt{3g/(2a)}$ | rate that appears in the time law | 1/s |
| $\alpha = \operatorname{arctanh}(1/\sqrt 3)$ | constant offset of the time law | - |

Hypotheses and degrees of freedom:

- The particle is kept on the axis $Ox$ by a smooth guide (or moves on it freely). The only force with a component along $\mathbf i$ is the conservative force of the potential; any other force (the reaction of a smooth guide, a weight normal to the axis) is perpendicular to $\mathbf i$ and does no work.
- One degree of freedom, the coordinate $x$; the motion is described with the dimensionless coordinate $y$ to simplify the algebra.
- The statement asks for "the evolution of the particle as a function of time": the answer is the function $x(t)$ for every positive time, written in implicit form on each leg of the motion (as the key does) and inverted to one explicit formula.

![[attachments/EM-SOL/p13-axis-and-forces.svg]]

### Change of Basis and Position Vector

Only one basis is needed: $\mathcal B_0$ is fixed in the inertial frame. The boxes below state this as a (trivial) change of basis, give the position vector and the derivatives of the unit vectors from the angular velocity of the basis.

> [!derivation] Basis of the problem and its change of basis matrix
> **Law:** definition of the change of basis matrix; orthogonality and unit determinant
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15
>
> The motion takes place on one fixed straight line, so the basis in which the position is written is the fixed basis itself: every column of the matrix is a fixed unit vector written in $\mathcal B_0$.
>
> $$\begin{aligned}
> \mathbf i &= 1\,\mathbf i + 0\,\mathbf j + 0\,\mathbf k \quad &\text{(first column)} \\
> \mathbf j &= 0\,\mathbf i + 1\,\mathbf j + 0\,\mathbf k \quad &\text{(second column)} \\
> \mathbf k &= \mathbf i \times \mathbf j \quad &\text{(right-handed basis; $\mathbf k$ points out of the paper ⊙ in the figure)} \\
> \det[{}_0R_0] &= 1\cdot(1\cdot 1 - 0\cdot 0) = 1 \quad &\text{(expansion along the first row)} \\
> [{}_0R_0][{}_0R_0]^T &= I\,I = I \quad &\text{(product of the identity with itself)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_0] = \begin{pmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{pmatrix},\qquad \det[{}_0R_0] = 1,\qquad [{}_0R_0][{}_0R_0]^T = I}$$
>
> **Units:** $[1]$ for every entry
> **Meaning:** no rotation is involved; every vector of the problem has one component, along $\mathbf i$.

> [!derivation] Position vector and dimensionless coordinate
> **Law:** definition of the position vector in the fixed basis
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} \quad &\text{(definition of the position vector)} \\
> &= x\,\mathbf i + 0\,\mathbf j + 0\,\mathbf k \quad &\text{(the particle stays on the axis $Ox$)} \\
> &= a\,y\,\mathbf i \quad &\text{(dimensionless coordinate, $x$ is $a$ times $y$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = x\,\mathbf i = a\,y\,\mathbf i,\qquad y(0) = 1}$$
>
> **Units:** $[\mathrm{L}]$; $y$ is dimensionless
> **Meaning:** the initial position is the point $x = a$, which turns out to be the bottom of the potential well.

> [!derivation] Derivatives of the unit vectors
> **Law:** derivative of a unit vector of constant magnitude, $\dot{\mathbf u} = \boldsymbol\omega \times \mathbf u$
> **Source:** Notes.pdf, Eq. 1.62
>
> The basis $\mathcal B_0$ does not rotate with respect to $S_0$, so its angular velocity is the zero vector.
>
> $$\begin{aligned}
> \boldsymbol\omega_{B0} &= 0\,\mathbf i + 0\,\mathbf j + 0\,\mathbf k \quad &\text{(fixed basis)} \\
> \dot{\mathbf i} &= \boldsymbol\omega_{B0} \times \mathbf i = \mathbf 0 \times \mathbf i = \mathbf 0 \quad &\text{(every component of $\boldsymbol\omega$ is zero)} \\
> \dot{\mathbf j} &= \boldsymbol\omega_{B0} \times \mathbf j = \mathbf 0 \quad &\text{(same reason)} \\
> \dot{\mathbf k} &= \boldsymbol\omega_{B0} \times \mathbf k = \mathbf 0 \quad &\text{(same reason)}
> \end{aligned}$$
>
> $$\boxed{\dot{\mathbf i} = \dot{\mathbf j} = \dot{\mathbf k} = \mathbf 0}$$
>
> **Units:** $[\mathrm{T^{-1}}]$
> **Meaning:** only the coordinate changes in time; the unit vectors are constants.

### Kinematics

> [!derivation] Velocity and acceleration of the particle
> **Law:** definitions of velocity and acceleration in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.3; Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(x\,\mathbf i\right) \quad &\text{(definition of velocity)} \\
> &= \dot x\,\mathbf i + x\,\dot{\mathbf i} \quad &\text{(product rule)} \\
> &= \dot x\,\mathbf i \quad &\text{(the unit vector is constant)} \\
> &= a\,\dot y\,\mathbf i \quad &\text{($x = a\,y$ with $a$ constant: constant-factor rule)} \\
> \mathbf a_0^P &= \frac{d}{dt}\left(\dot x\,\mathbf i\right) = \ddot x\,\mathbf i + \dot x\,\dot{\mathbf i} \quad &\text{(definition of acceleration; product rule)} \\
> &= \ddot x\,\mathbf i = a\,\ddot y\,\mathbf i \quad &\text{(constant unit vector)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot x\,\mathbf i = a\,\dot y\,\mathbf i,\qquad \mathbf a_0^P = \ddot x\,\mathbf i = a\,\ddot y\,\mathbf i}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the velocity and the acceleration lie on the axis; their sign tells the sense of the motion and of the push.

### Forces and Equations of Motion

![[attachments/EM-SOL/p13-free-body.svg]]

> [!derivation] Conservative force from the potential
> **Law:** force of a one-dimensional potential, minus the derivative of the potential; chain rule
> **Source:** Notes.pdf, Eq. 4.16; Notes.pdf, Eq. 4.15
>
> $$\begin{aligned}
> V &= mgx\left(\frac{x^2}{a^2} - 3\right) = mg\left(\frac{x^3}{a^2} - 3x\right) \quad &\text{(potential of the statement, expanded)} \\
> \frac{dV}{dx} &= mg\left(\frac{3x^2}{a^2} - 3\right) \quad &\text{(derivative of a power, term by term)} \\
> F_x &= -\frac{dV}{dx} = -3mg\left(\frac{x^2}{a^2} - 1\right) \quad &\text{(force from the potential)} \\
> &= -3mg\left(y^2 - 1\right) \quad &\text{(dimensionless coordinate)} \\
> V &= mga\left(y^3 - 3y\right) \quad &\text{(the potential in terms of $y$: $x^3/a^2$ is $a\,y^3$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = -3mg\left(y^2 - 1\right)\mathbf i,\qquad V = mga\left(y^3 - 3y\right)}$$
>
> **Units:** $[\mathrm{M}][\mathrm{L\,T^{-2}}] = [\mathrm{M\,L\,T^{-2}}]$ for the force; $[\mathrm{M}][\mathrm{L\,T^{-2}}][\mathrm{L}] = [\mathrm{M\,L^2\,T^{-2}}]$ for the potential
> **Meaning:** between the points $x = -a$ and $x = a$ the force pushes toward $+\mathbf i$; outside that interval it pushes toward $-\mathbf i$.

> [!derivation] Equilibrium points and their stability
> **Law:** equilibrium where the force vanishes; stable at a minimum of the potential, unstable at a maximum
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6; [Lecture 2, Slide 22]
>
> $$\begin{aligned}
> \frac{dV}{dy} &= mga\left(3y^2 - 3\right) = 3mga\left(y^2 - 1\right) \quad &\text{(derivative term by term)} \\
> 3mga\left(y^2 - 1\right) &= 0 \iff y = 1 \ \text{or}\ y = -1 \quad &\text{(difference of squares, $(y - 1)(y + 1)$)} \\
> \frac{d^2V}{dy^2} &= 6mga\,y \quad &\text{(second derivative)} \\
> V(1) &= mga(1 - 3) = -2mga,\quad \left.\frac{d^2V}{dy^2}\right|_{1} = 6mga \gt 0 \quad &\text{(local minimum: stable)} \\
> V(-1) &= mga(-1 + 3) = 2mga,\quad \left.\frac{d^2V}{dy^2}\right|_{-1} = -6mga \lt 0 \quad &\text{(local maximum: unstable)}
> \end{aligned}$$
>
> $$\boxed{x = a:\ \text{stable, } V = -2mga;\qquad x = -a:\ \text{unstable, } V = 2mga}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-2}}]$ for every value of the potential
> **Meaning:** the particle starts at the bottom of a well whose left wall ends at the barrier top $x = -a$; to the right the potential grows without bound.

![[attachments/EM-SOL/p13-potential.svg]]

> [!derivation] Equation of motion
> **Law:** Newton's second law in the inertial frame, projected on $\mathbf i$, $\mathbf j$ and $\mathbf k$
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.21
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= \mathbf F + \mathbf R_\perp \quad &\text{(Newton's second law; $\mathbf R_\perp = R_y\,\mathbf j + R_z\,\mathbf k$)} \\
> 0 &= R_y, \qquad 0 = R_z \quad &\text{(dot products with $\mathbf j$ and $\mathbf k$)} \\
> m\,a\,\ddot y &= -3mg\left(y^2 - 1\right) \quad &\text{(projection on $\mathbf i$, with the kinematics above)} \\
> \ddot y &= -\frac{3g}{a}\left(y^2 - 1\right) \quad &\text{(division by $m\,a$)}
> \end{aligned}$$
>
> $$\boxed{\ddot y + \frac{3g}{a}\left(y^2 - 1\right) = 0,\qquad y(0) = 1,\quad \dot y(0) = \sqrt{8g/a}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ on both sides
> **Meaning:** a non-linear equation of second order; it is integrated once with the energy, then by quadrature.

> [!derivation] Mechanical energy of the motion
> **Law:** conservation of mechanical energy of a particle under a conservative force
> **Source:** Notes.pdf, Eq. 4.26; Notes.pdf, Eq. 4.27
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\tfrac12 m\dot x^2 + V(x)\right) &= \dot x\left(m\ddot x + \frac{dV}{dx}\right) = 0 \quad &\text{(chain rule on both terms; equation of motion)} \\
> E &= \tfrac{1}{2}m\dot x^2 + V(x) \quad &\text{(definition: kinetic plus potential energy, constant)} \\
> &= \tfrac{1}{2}m(8ga) + mga\left(1^3 - 3\cdot 1\right) \quad &\text{(initial state, $y$ equal to 1)} \\
> &= 4mga - 2mga = 2mga \quad &\text{(arithmetic)} \\
> E - V(-a) &= 2mga - 2mga = 0 \quad &\text{(comparison with the barrier top)}
> \end{aligned}$$
>
> $$\boxed{E = 2mga = V(-a)}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the energy equals exactly the height of the barrier: the motion is the separatrix, and the particle can reach the top of the barrier only in the limit of infinite time.

> [!derivation] First integral in factorised form
> **Law:** energy equation solved for the squared speed; factorisation of a cubic by one known root
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> \tfrac{1}{2}m a^2\dot y^2 &= E - V = 2mga - mga\left(y^3 - 3y\right) \quad &\text{(energy equation with $\dot x$ equal to $a\dot y$)} \\
> \dot y^2 &= \frac{2g}{a}\left(2 + 3y - y^3\right) \quad &\text{(multiplication by $2/(m a^2)$)} \\
> y^3 - 3y - 2\big|_{y = -1} &= -1 + 3 - 2 = 0 \quad &\text{(so $y + 1$ is a factor)} \\
> (y + 1)(y^2 - y - 2) &= y^3 - y^2 - 2y + y^2 - y - 2 = y^3 - 3y - 2 \quad &\text{(the quotient, checked by expansion)} \\
> y^2 - y - 2 &= (y + 1)(y - 2) \quad &\text{(roots $-1$ and $2$ of the quadratic)} \\
> 2 + 3y - y^3 &= -(y + 1)^2(y - 2) = (y + 1)^2(2 - y) \quad &\text{(change of sign of the cubic)}
> \end{aligned}$$
>
> $$\boxed{\dot y^2 = \frac{2g}{a}\,(y + 1)^2\,(2 - y)}$$
>
> **Units:** $[\mathrm{T^{-2}}]$ on both sides
> **Meaning:** the allowed region is every $y$ up to 2, past the barrier top too; $x = 2a$ is a simple root (a turning point reached in finite time), while $x = -a$ is a double root: the speed vanishes there, but a particle coming from the right reaches it only as $t \to \infty$, so it never goes beyond it.

> [!derivation] Verification of the integral of the tip
> **Law:** an antiderivative is checked by differentiating it; chain rule
> **Source:** Problems.pdf, p. 9
>
> Let $u$ be the square root of the quantity $(2 - y)/3$. For $y$ between $-1$ and $2$ it lies between 0 and 1, where the inverse hyperbolic tangent is defined.
>
> $$\begin{aligned}
> u^2 &= \frac{2 - y}{3} \quad &\text{(definition of $u$)} \\
> 2u\,du &= -\frac{dy}{3} \implies \frac{du}{dy} = -\frac{1}{6u} \quad &\text{(differential of both sides)} \\
> \frac{d}{dy}\left[-\frac{2}{\sqrt 3}\operatorname{arctanh}u\right] &= -\frac{2}{\sqrt 3}\,\frac{1}{1 - u^2}\,\frac{du}{dy} \quad &\text{(chain rule; the derivative of arctanh is $1/(1 - u^2)$)} \\
> &= \frac{2}{\sqrt 3}\,\frac{1}{1 - u^2}\,\frac{1}{6u} = \frac{1}{3\sqrt 3\,u\,(1 - u^2)} \quad &\text{(substitution of $du/dy$)} \\
> 1 - u^2 &= \frac{3 - 2 + y}{3} = \frac{y + 1}{3} \quad &\text{(definition of $u$)} \\
> 3\sqrt 3\,u\,(1 - u^2) &= 3\sqrt 3\,\frac{\sqrt{2 - y}}{\sqrt 3}\,\frac{y + 1}{3} = (y + 1)\sqrt{2 - y} \quad &\text{(product of the factors)}
> \end{aligned}$$
>
> $$\boxed{\int\frac{dy}{(y + 1)\sqrt{2 - y}} = -\frac{2}{\sqrt 3}\operatorname{arctanh}\sqrt{\frac{2 - y}{3}} + C}$$
>
> **Units:** dimensionless
> **Meaning:** the tip of the statement is correct on the whole allowed interval of $y$ between $-1$ and $2$.

> [!derivation] Outgoing leg: from the bottom of the well to the turning point
> **Law:** separation of variables and Barrow's rule
> **Source:** Notes.pdf, Eq. 4.27; Problems.pdf, p. 9
>
> On this leg the velocity is positive (it starts positive and can change sign only where the right-hand side of the first integral vanishes), and the factor $y + 1$ is positive, so the positive square root is taken. $\lambda$ and $\alpha$ are defined in the table.
>
> $$\begin{aligned}
> \frac{dy}{dt} &= \sqrt{\frac{2g}{a}}\,(y + 1)\sqrt{2 - y} \quad &\text{(positive root of the first integral)} \\
> \int_1^{y}\frac{dy'}{(y' + 1)\sqrt{2 - y'}} &= \sqrt{\frac{2g}{a}}\int_0^{t}dt' \quad &\text{(separation of variables, from $y(0)$ equal to 1)} \\
> \left[-\frac{2}{\sqrt 3}\operatorname{arctanh}\sqrt{\frac{2 - y'}{3}}\right]_1^{y} &= \sqrt{\frac{2g}{a}}\,\bigl[t'\bigr]_0^{t} \quad &\text{(antiderivatives)} \\
> -\frac{2}{\sqrt 3}\operatorname{arctanh}\sqrt{\frac{2 - y}{3}} + \frac{2}{\sqrt 3}\operatorname{arctanh}\frac{1}{\sqrt 3} &= \sqrt{\frac{2g}{a}}\,(t - 0) \quad &\text{(Barrow's rule; at $y'$ equal to 1 the root is $1/\sqrt 3$)} \\
> \operatorname{arctanh}\sqrt{\frac{2 - y}{3}} &= -\frac{\sqrt 3}{2}\sqrt{\frac{2g}{a}}\,t + \operatorname{arctanh}\frac{1}{\sqrt 3} \quad &\text{(multiplication by $-\sqrt 3/2$)} \\
> \frac{\sqrt 3}{2}\sqrt{\frac{2g}{a}} &= \sqrt{\frac{3\cdot 2g}{4a}} = \sqrt{\frac{3g}{2a}} = \lambda \quad &\text{(simplification of the rate)}
> \end{aligned}$$
>
> $$\boxed{\operatorname{arctanh}\sqrt{\frac{2 - y}{3}} = -\sqrt{\frac{3g}{2a}}\,t + \operatorname{arctanh}\frac{1}{\sqrt 3},\qquad 0 \le t \le t_1}$$
>
> **Units:** $[\lambda\,t] = [\mathrm{T^{-1}}][\mathrm{T}] = [1]$; both sides are dimensionless
> **Meaning:** as time grows the left side decreases from its initial value toward zero: the particle climbs the right wall of the well and slows down.

> [!derivation] Time to reach the turning point
> **Law:** the speed vanishes at the right end of the allowed region
> **Source:** Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> 2 - y(t_1) &= 0 \implies x(t_1) = 2a \quad &\text{(simple root of the first integral)} \\
> \operatorname{arctanh}0 &= 0 = -\lambda\,t_1 + \alpha \quad &\text{(outgoing leg at $t_1$)} \\
> t_1 &= \frac{\alpha}{\lambda} = \sqrt{\frac{2a}{3g}}\operatorname{arctanh}\frac{1}{\sqrt 3} \quad &\text{(solution for $t_1$)} \\
> \alpha &= \frac{1}{2}\ln\frac{1 + 1/\sqrt 3}{1 - 1/\sqrt 3} = \frac{1}{2}\ln\left(2 + \sqrt 3\right) \approx 0.6585 \quad &\text{(logarithmic form of arctanh; $(\sqrt3 + 1)^2/2$ is $2 + \sqrt 3$)} \\
> F_x(2a) &= -3mg\left(2^2 - 1\right) = -9mg \lt 0 \quad &\text{(force at the turning point)}
> \end{aligned}$$
>
> $$\boxed{x(t_1) = 2a,\qquad t_1 = \sqrt{\frac{2a}{3g}}\operatorname{arctanh}\frac{1}{\sqrt 3} \approx 0.5376\sqrt{a/g}}$$
>
> **Units:** $\sqrt{[\mathrm{L}]/[\mathrm{L\,T^{-2}}]} = [\mathrm{T}]$
> **Meaning:** the turning point is reached in finite time (simple root), and there the force points toward $-\mathbf i$, so the particle comes back.

> [!derivation] Return leg: toward the barrier top
> **Law:** separation of variables and Barrow's rule, restarted at the turning point
> **Source:** Notes.pdf, Eq. 4.27; Problems.pdf, p. 9
>
> After the turning point the velocity is negative, so the negative square root is taken; it cannot change sign again before the next zero of the right-hand side, the double root $y = -1$ (the barrier top), which the boxes below show is approached only as $t \to \infty$.
>
> $$\begin{aligned}
> \frac{dy}{dt} &= -\sqrt{\frac{2g}{a}}\,(y + 1)\sqrt{2 - y} \quad &\text{(negative root)} \\
> \int_2^{y}\frac{dy'}{(y' + 1)\sqrt{2 - y'}} &= -\sqrt{\frac{2g}{a}}\int_{t_1}^{t}dt' \quad &\text{(separation of variables, from $y(t_1)$ equal to 2)} \\
> -\frac{2}{\sqrt 3}\operatorname{arctanh}\sqrt{\frac{2 - y}{3}} + \frac{2}{\sqrt 3}\operatorname{arctanh}0 &= -\sqrt{\frac{2g}{a}}\,(t - t_1) \quad &\text{(Barrow's rule with the antiderivative of the tip)} \\
> \operatorname{arctanh}\sqrt{\frac{2 - y}{3}} &= \lambda\,(t - t_1) \quad &\text{(arctanh of 0 is 0; multiplication by $-\sqrt 3/2$)} \\
> &= \lambda\,t - \alpha \quad &\text{($\lambda\,t_1$ equals $\alpha$)}
> \end{aligned}$$
>
> $$\boxed{\operatorname{arctanh}\sqrt{\frac{2 - y}{3}} = \sqrt{\frac{3g}{2a}}\,t - \operatorname{arctanh}\frac{1}{\sqrt 3},\qquad t \ge t_1}$$
>
> **Units:** dimensionless on both sides
> **Meaning:** the left side grows without bound as time grows, which happens only as its argument tends to 1: the particle tends to the barrier top.

### Answers and Checks

> [!derivation] Answer: the position as a function of time
> **Law:** inversion of the two legs; parity of the squared hyperbolic tangent
> **Source:** Problems.pdf, p. 9
>
> $$\begin{aligned}
> \sqrt{\frac{2 - y}{3}} &= \tanh(\alpha - \lambda t) \ \text{on the first leg},\quad \tanh(\lambda t - \alpha) \ \text{on the second} \quad &\text{(tanh of both sides)} \\
> \frac{2 - y}{3} &= \tanh^2(\lambda t - \alpha) \quad &\text{(squaring; $\tanh^2$ is even, so both legs give the same expression)} \\
> y &= 2 - 3\tanh^2(\lambda t - \alpha) \quad &\text{(solution for $y$)} \\
> x &= a\,y \quad &\text{(back to the dimensional coordinate)}
> \end{aligned}$$
>
> $$\boxed{x(t) = a\left[2 - 3\tanh^2\left(\sqrt{\frac{3g}{2a}}\,t - \operatorname{arctanh}\frac{1}{\sqrt 3}\right)\right],\qquad t \ge 0}$$
>
> **Units:** $[\mathrm{L}]$; the argument of tanh is dimensionless
> **Meaning:** one smooth formula covers the whole motion: out from $x = a$ to $x = 2a$ and back, then toward $x = -a$.

> [!derivation] Check: initial conditions recovered
> **Law:** evaluation of the answer and of its time derivative at the initial instant; chain rule
> **Source:** Problems.pdf, p. 9
>
> $$\begin{aligned}
> \tanh(-\alpha) &= -\frac{1}{\sqrt 3},\quad \operatorname{sech}^2(-\alpha) = 1 - \frac{1}{3} = \frac{2}{3} \quad &\text{(tanh is odd; $\operatorname{sech}^2$ is $1 - \tanh^2$)} \\
> y(0) &= 2 - 3\cdot\frac{1}{3} = 1 \quad &\text{(answer at zero time)} \\
> \dot y &= -6\tanh(\lambda t - \alpha)\operatorname{sech}^2(\lambda t - \alpha)\,\lambda \quad &\text{(chain rule; the derivative of tanh is $\operatorname{sech}^2$)} \\
> \dot y(0) &= -6\left(-\frac{1}{\sqrt 3}\right)\frac{2}{3}\sqrt{\frac{3g}{2a}} = \frac{4}{\sqrt 3}\sqrt{\frac{3g}{2a}} = \sqrt{\frac{8g}{a}} \quad &\text{(evaluation at zero time)} \\
> \dot x(0) &= a\,\dot y(0) = \sqrt{8ga} \quad &\text{(back to the dimensional velocity)}
> \end{aligned}$$
>
> $$\boxed{x(0) = a,\qquad \dot x(0) = \sqrt{8ga}}$$
>
> **Units:** $[\mathrm{L}]$ and $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the formula satisfies the two initial conditions of the statement.

> [!derivation] Independent check: the answer satisfies the first integral
> **Law:** substitution of the answer into the energy equation
> **Source:** Notes.pdf, Eq. 4.27
>
> Write $\sigma$ for the argument of tanh, $\lambda t$ minus $\alpha$.
>
> $$\begin{aligned}
> \dot y^2 &= 36\,\lambda^2\tanh^2\sigma\,\operatorname{sech}^4\sigma = 54\,\frac{g}{a}\tanh^2\sigma\,\operatorname{sech}^4\sigma \quad &\text{(square of the derivative; $36\cdot 3/2$ is 54)} \\
> y + 1 &= 3 - 3\tanh^2\sigma = 3\operatorname{sech}^2\sigma \quad &\text{(identity $1 - \tanh^2$ equal to $\operatorname{sech}^2$)} \\
> 2 - y &= 3\tanh^2\sigma \quad &\text{(answer)} \\
> \frac{2g}{a}(y + 1)^2(2 - y) &= \frac{2g}{a}\,9\operatorname{sech}^4\sigma\,3\tanh^2\sigma = 54\,\frac{g}{a}\tanh^2\sigma\,\operatorname{sech}^4\sigma \quad &\text{(product of the factors)}
> \end{aligned}$$
>
> $$\boxed{\dot y^2 = \frac{2g}{a}(y + 1)^2(2 - y)\ \text{holds identically}}$$
>
> **Units:** $[\mathrm{T^{-2}}]$
> **Meaning:** the explicit answer has the energy of the motion at every instant; with the initial conditions it is the solution.

> [!derivation] Limiting case: long times and the barrier top
> **Law:** limit of the answer; speed from the energy equation
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.32
>
> $$\begin{aligned}
> \lim_{t\to\infty}\tanh^2(\lambda t - \alpha) &= 1 \quad &\text{(tanh tends to 1)} \\
> \lim_{t\to\infty}x &= a(2 - 3) = -a \quad &\text{(answer)} \\
> \lim_{t\to\infty}\dot y &= -6\cdot 1\cdot 0\cdot\lambda = 0 \quad &\text{($\operatorname{sech}^2$ tends to 0)} \\
> \dot x\big|_{x = a,\ \text{return}} &= -\sqrt{\frac{2}{m}\left[E - V(a)\right]} = -\sqrt{\frac{2}{m}\,4mga} = -\sqrt{8ga} \quad &\text{(energy at the bottom of the well on the way back)}
> \end{aligned}$$
>
> $$\boxed{x \to -a,\qquad \dot x \to 0\quad (t \to \infty);\qquad \max|\dot x| = \sqrt{8ga}\ \text{at}\ x = a}$$
>
> **Units:** $[\mathrm{L}]$ and $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the particle approaches the unstable equilibrium $x = -a$ asymptotically and never crosses it, as the separatrix energy demands; its largest speed is the initial one, reached again at the bottom of the well.

![[attachments/EM-SOL/p13-position-time.svg]]

| Part of the statement | Answer |
| :--- | :--- |
| Energy of the motion | $E = 2mga$, equal to the barrier top $V(-a)$ (separatrix) |
| Outward leg, $0 \le t \le t_1$ | $\operatorname{arctanh}\sqrt{(2 - y)/3} = -\sqrt{3g/(2a)}\,t + \operatorname{arctanh}(1/\sqrt3)$, with $y = x/a$ |
| Turning point | $x = 2a$ at $t_1 = \sqrt{2a/(3g)}\operatorname{arctanh}(1/\sqrt3) \approx 0.5376\sqrt{a/g}$ |
| Return leg, $t \ge t_1$ | $\operatorname{arctanh}\sqrt{(2 - y)/3} = \sqrt{3g/(2a)}\,t - \operatorname{arctanh}(1/\sqrt3)$ |
| Explicit law, all $t \ge 0$ | $x(t) = a\left[2 - 3\tanh^2\left(\sqrt{3g/(2a)}\,t - \operatorname{arctanh}(1/\sqrt3)\right)\right]$ |
| Long times | $x \to -a$ and $\dot x \to 0$: the particle approaches the unstable equilibrium without reaching it |

**Check against the official key:** Problems.pdf, p. 72, item 13, gives the two legs in exactly the implicit form of the boxes above, the first one for times up to the turning instant (written there as the square root of $2a/(3g)$ times the arctanh of one over root three, as here) and the second one after it: **match** (the key does not define $y$; it is read as $x/a$, the only reading that makes its expressions dimensionless). The key also states that "the terminal velocity is" the square root of $8ga$; the warning and the box below explain that this value is the initial and largest speed. A Runge-Kutta integration of the equation of motion with unit values of $g$ and $a$ reproduces the explicit law ($y$ equal to 1.759553 at $t$ equal to 0.3 s, the turning point at 0.537646 s, $y$ equal to -0.683994 at 2 s).

> [!warning] Discrepancy with the official solution
> The key calls the root of $8ga$ "the terminal velocity". In this motion the velocity tends to zero at long times (the particle approaches the barrier top, the unstable equilibrium at minus $a$), so there is no terminal velocity in the usual sense; the root of $8ga$ is the initial speed and the largest speed, reached at the bottom of the well, at the launch point. The position law of the key agrees with the computed one. The box below supports the reading.

> [!derivation] Speed as a function of position: largest value
> **Law:** energy equation; maximum of the kinetic energy at the minimum of the potential
> **Source:** Notes.pdf, Eq. 4.27
>
> $$\begin{aligned}
> \tfrac{1}{2}m\dot x^2 &= E - V(x) = 2mga - V(x) \quad &\text{(energy equation)} \\
> \min_{-a \le x \le 2a} V &= V(a) = -2mga \quad &\text{(stable equilibrium, the only minimum on the interval swept)} \\
> \max\dot x^2 &= \frac{2}{m}\,(2mga + 2mga) = 8ga \quad &\text{(largest kinetic energy)}
> \end{aligned}$$
>
> $$\boxed{\max|\dot x| = \sqrt{8ga},\qquad \lim_{t\to\infty}\dot x = 0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the value printed in the key is the peak speed of the motion; the terminal (long-time) speed is zero.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Particle on the axis Ox in the potential m g x((x/a)² − 3) (Problem 13)", "intro": "Sample values: a = 1 m, g = 9.81 m/s², m = 1 kg. The top view shows the axis Ox over the interval swept by the motion, from the unstable point −a to the turning point 2a. The slider is the position x of the particle and the default x = a is the launch point of the statement, with v0 = √(8ga) along +i. The pink arrow, drawn just below the axis, is the force of the potential (scaled by 0.03; zero at the launch point, the bottom of the well). The readouts are the potential, force, speed and time law of the solution at that position; the speed and accelerations of the archetype below them assume a uniform motion along the axis and are not this motion.", "params": {"curve": "line", "x0": 0, "y0": 0, "z0": 0, "vx": 1, "vy": 0, "vz": 0, "rate": 1, "accel": 0, "umin": -1, "umax": 2, "extent": 2.4, "g": 9.81, "a": 1.0, "m": 1.0}, "defaults": {"u": 1}, "view": "top", "sliders": {"u": {"label": "Position x on the axis (m)"}}, "readouts": [{"label": "Potential V = m g a (y³ − 3y), y = x/a", "expr": "m*g*a*((u/a)^3 - 3*(u/a))", "unit": "J", "digits": 4}, {"label": "Force F = −3 m g (y² − 1)", "expr": "-3*m*g*((u/a)^2 - 1)", "unit": "N", "digits": 4}, {"label": "Energy E = 2 m g a, the barrier top V(−a)", "expr": "2*m*g*a", "unit": "J", "digits": 4}, {"label": "Speed a ẏ = a √(2g/a) (y + 1) √(2 − y)", "expr": "a*sqrt(2*g/a)*((u/a) + 1)*sqrt(max(2 - (u/a), 0))", "unit": "m/s", "digits": 4}, {"label": "Outward leg: t = (arctanh(1/√3) − arctanh √((2 − y)/3))/λ", "expr": "(0.5*log((1 + 1/sqrt(3))/(1 - 1/sqrt(3))) - 0.5*log((1 + sqrt(max(2 - (u/a), 0)/3))/(1 - sqrt(max(2 - (u/a), 0)/3))))/sqrt(3*g/(2*a))", "unit": "s", "digits": 4}, {"label": "Turning point x = 2a reached at t1 = √(2a/(3g)) arctanh(1/√3)", "expr": "sqrt(2*a/(3*g))*0.5*log((1 + 1/sqrt(3))/(1 - 1/sqrt(3)))", "unit": "s", "digits": 4}, {"label": "Largest speed √(8ga), at x = a", "expr": "sqrt(8*g*a)", "unit": "m/s", "digits": 4}], "vectors": [{"label": "F", "at": ["x", "-0.5", "z"], "comp": ["-3*m*g*((u/a)^2 - 1)", "0", "0"], "scale": 0.03, "cls": "m3-w"}]}

---

