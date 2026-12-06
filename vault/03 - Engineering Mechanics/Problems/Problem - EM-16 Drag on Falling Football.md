---
type: problem
subject: Engineering Mechanics
unit: 2
id: prob-16
title: "Problem 16: Drag on Falling Football"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 16: Drag on Falling Football"
heading_solution: "Problem 16: Drag on Falling Football"
tags: [engineering-mechanics, problem, topic-2]
---
# Problem 16: Drag on Falling Football

## Statement

A football has frontal surface area $S$, mass $m$, and a drag coefficient $C_D$. It falls vertically through the air of density $\rho$. It is assumed that the forces acting on the ball are only gravity and drag. The drag can be modeled as: $D = \frac{1}{2}\rho v^2 S C_D$, with $v$ the speed of the ball. Compute its terminal speed and its position as a function of time.

You may find the following integrals useful:

$$ \int \frac{dx}{x_0^2 - x^2} = \frac{1}{x_0}\text{atanh}\left(\frac{x}{x_0}\right); \qquad \int \tanh x\,dx = \ln\cosh x $$

---


## Solution

### Reference Frames, Bases and Coordinates

The football is modelled as a point particle $P$ of mass $m$ that falls along a vertical line through air at rest in an inertial frame. Only two forces act on it, as the statement imposes: its weight and the aerodynamic drag of quadratic law. The statement asks for the terminal speed and for the position as a function of time (Problems.pdf, p. 9). The axis of the fall points downward, the convention of the official key, so that the velocity component stays positive and the drag law needs no absolute value.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ attached to the still air, origin $O$ at the release point (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ vertical **downward**, $\mathbf j$ and $\mathbf k$ horizontal, right-handed |
| Moving frames | none |
| Coordinate | $s(t)$, distance fallen along $\mathbf i$; $v = \dot s$ its rate |
| Data | $m$ [kg] mass; $S$ [m$^2$] frontal area; $C_D$ [-] drag coefficient; $\rho$ [kg m$^{-3}$] density of the air; $g$ [m s$^{-2}$] gravity |
| Applied forces | weight $m g\,\mathbf i$; drag of magnitude $D = \tfrac12\rho v^2 S C_D$ opposite to the velocity (statement) |
| Initial conditions | $\mathbf r_0^P(0) = \mathbf 0$, $\mathbf v_0^P(0) = \mathbf 0$, so $s(0) = 0$ and $v(0) = 0$ (reading of "falls": released from rest, the initial condition of the official key) |
| Given integrals | $\int dx/(x_0^2 - x^2) = \operatorname{atanh}(x/x_0)/x_0$ and $\int\tanh x\,dx = \ln\cosh x$ (statement; both checked below) |
| Hypotheses | the air is unbounded and at rest, so the speed in the drag law is the speed of $P$ in $S_0$; $\rho$, $S$ and $C_D$ are constant; no buoyancy and no lift (statement: only gravity and drag) |
| Constraints | none: the ball is free; the horizontal coordinates stay zero because both forces are vertical (box of Newton's law) |
| Degrees of freedom | 3 (free particle); only $s$ varies (rectilinear fall) |

![[attachments/EM-SOL/p16-fall-axis.svg]]

### Change of Basis and Position Vector

The only basis is $\mathcal B_0$. In the view of the figure $\mathbf i$ points down the page and $\mathbf j$ to the right, so $\mathbf k$, the cross product of $\mathbf i$ and $\mathbf j$ (right-hand rule), points out of the paper (⊙).

> [!derivation] The only basis and its change of basis matrix
> **Law:** change of basis matrix between two bases; orthonormality and unit determinant
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15
>
> The matrix that writes $\mathcal B_0$ in itself has as columns the components of $\mathbf i$, $\mathbf j$, $\mathbf k$ in $\mathcal B_0$, so it is the identity; it is checked like any rotation matrix.
>
> $$\begin{aligned}
> \mathbf i &= 1\,\mathbf i + 0\,\mathbf j + 0\,\mathbf k \quad &\text{(first column: components of $\mathbf i$ in $\mathcal B_0$)} \\
> \mathbf j &= 0\,\mathbf i + 1\,\mathbf j + 0\,\mathbf k \quad &\text{(second column)} \\
> \mathbf k &= 0\,\mathbf i + 0\,\mathbf j + 1\,\mathbf k \quad &\text{(third column)} \\
> \det[{}_0R_0] &= 1\cdot(1\cdot 1 - 0\cdot 0) - 0 + 0 = 1 \quad &\text{(expansion along the first row)} \\
> [{}_0R_0][{}_0R_0]^T &= I\,I = I \quad &\text{(the identity is symmetric and equal to its square)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_0] = \begin{pmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_0] = 1, \quad [{}_0R_0][{}_0R_0]^T = I}$$
>
> **Units:** every entry is a direction cosine, dimensionless: $[1]$
> **Meaning:** no rotation is involved; $\mathcal B_0$ is orthonormal and right-handed, and the weight has a positive component along its first axis.

> [!derivation] Position vector of the ball
> **Law:** position vector of a point in Cartesian components
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} \quad &\text{(definition; $O$ is the release point)} \\
> &= s\,\mathbf i + y\,\mathbf j + z\,\mathbf k \quad &\text{(Cartesian components in $\mathcal B_0$)} \\
> &= s\,\mathbf i \quad &\text{(vertical fall: $y = z = 0$, see the box of Newton's law)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = s(t)\,\mathbf i, \qquad s(0) = 0}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** a single function of time, the distance fallen from the release point, describes the whole motion.

### Kinematics

> [!derivation] Velocity and acceleration of the ball
> **Law:** velocity and acceleration as time derivatives of the position vector in $S_0$; derivative of a unit vector of a basis that does not rotate
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \frac{d\mathbf i}{dt} &= \boldsymbol\omega_{B0}\times\mathbf i = \mathbf 0\times\mathbf i = \mathbf 0 \quad &\text{($\mathcal B_0$ is attached to $S_0$)} \\
> \mathbf v_0^P &= \frac{d}{dt}\left(s\,\mathbf i\right) = \dot s\,\mathbf i + s\,\frac{d\mathbf i}{dt} = \dot s\,\mathbf i = v\,\mathbf i \quad &\text{(definition of velocity; product rule; notation $v = \dot s$)} \\
> \mathbf a_0^P &= \frac{d}{dt}\left(v\,\mathbf i\right) = \dot v\,\mathbf i + v\,\frac{d\mathbf i}{dt} = \frac{dv}{dt}\,\mathbf i \quad &\text{(definition of acceleration; product rule; $\mathbf i$ constant)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = v\,\mathbf i, \qquad \mathbf a_0^P = \frac{dv}{dt}\,\mathbf i}$$
>
> **Units:** $[\mathrm{T^{-1}}]$ for the derivative of the unit vector (zero); $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$ for velocity and acceleration
> **Meaning:** velocity and acceleration are vertical; the speed of the ball is the absolute value of $v$, which equals $v$ while the ball falls.

### Forces and Equations of Motion

The free-body diagram shows the weight and the drag, drawn for a ball that moves down. The ball is free, so no reaction acts, and $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p16-fbd.svg]]

> [!derivation] Forces on the ball
> **Law:** weight in a uniform gravity field; quadratic drag opposite to the velocity relative to the air
> **Source:** Problems.pdf, p. 9; Notes.pdf, Eq. 4.4
>
> The drag points along minus the unit vector of the velocity. The sign box below proves that the velocity component is positive for every positive time, so that unit vector is $\mathbf i$.
>
> $$\begin{aligned}
> \mathbf F_g &= m\,g\,\mathbf i \quad &\text{(gravity points down, along $+\mathbf i$)} \\
> \mathbf F_D &= -D\,\frac{\mathbf v_0^P}{|\mathbf v_0^P|} = -\tfrac12\rho v^2 S C_D\,\frac{v\,\mathbf i}{|v|} \quad &\text{(drag opposite to the velocity; law of the statement)} \\
> &= -\tfrac12\rho S C_D\,v^2\,\mathbf i \quad &\text{($v \gt 0$ during the fall, so $v/|v| = 1$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_g = m g\,\mathbf i, \qquad \mathbf F_D = -\tfrac12\rho S C_D\,v^2\,\mathbf i}$$
>
> **Units:** $\mathbf F_g$: $[\mathrm{M}][\mathrm{L\,T^{-2}}] = [\mathrm{M\,L\,T^{-2}}]$; $\mathbf F_D$: $[\mathrm{M\,L^{-3}}][\mathrm{L^2}][1][\mathrm{L^2\,T^{-2}}] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** the weight is constant; the drag grows with the square of the speed and points up while the ball falls.

> [!derivation] Newton's second law projected on the fixed basis
> **Law:** Newton's second law in an inertial frame; projection on $\mathcal B_0$
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.5
>
> The ball is free: the constraint reaction is the zero vector. In a general motion the drag would be minus the factor $\tfrac12\rho S C_D$ times the speed times the velocity vector, so its horizontal components are proportional to the horizontal rates.
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= \mathbf F_g + \mathbf F_D + \mathbf R, \quad \mathbf R = \mathbf 0 \quad &\text{(second law in $S_0$; no constraint)} \\
> \mathbf j, \mathbf k:\quad m\,\ddot y &= -\tfrac12\rho S C_D\,|\mathbf v_0^P|\,\dot y, \qquad m\,\ddot z = -\tfrac12\rho S C_D\,|\mathbf v_0^P|\,\dot z \quad &\text{(dot products with $\mathbf j$ and $\mathbf k$)} \\
> y(t) &= z(t) = 0 \quad &\text{(zero initial data; the zero functions solve both equations; uniqueness)} \\
> \mathbf i:\quad m\,\frac{dv}{dt} &= m g - \tfrac12\rho S C_D\,v^2 \quad &\text{(dot product with $\mathbf i$)} \\
> \frac{dv}{dt} &= g - \frac{\rho S C_D}{2m}\,v^2 \quad &\text{(division by $m$)}
> \end{aligned}$$
>
> $$\boxed{\frac{dv}{dt} = g - \frac{\rho S C_D}{2m}\,v^2, \qquad v(0) = 0, \quad s(0) = 0}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$ on both sides: $\frac{[\mathrm{M\,L^{-3}}][\mathrm{L^2}]}{[\mathrm{M}]}[\mathrm{L^2\,T^{-2}}] = [\mathrm{L\,T^{-2}}]$; the reaction $\mathbf R$ would be $[\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** one first-order equation for the one unknown $v$; the position follows from a second integration.

> [!derivation] Terminal speed and the equation written with it
> **Law:** the terminal state is the motion with zero acceleration, where the net force vanishes
> **Source:** Notes.pdf, Eq. 4.4; Problems.pdf, p. 9
>
> $$\begin{aligned}
> 0 &= g - \frac{\rho S C_D}{2m}\,v_t^2 \quad &\text{(zero acceleration at the constant speed $v_t$)} \\
> v_t^2 &= \frac{2 m g}{\rho S C_D} \quad &\text{(solution for the square of the speed)} \\
> v_t &= +\sqrt{\frac{2 m g}{\rho S C_D}} \quad &\text{(positive root: downward velocity)} \\
> \frac{\rho S C_D}{2m} &= \frac{g}{v_t^2} \quad &\text{(first line rearranged: $\tfrac{\rho S C_D}{2m}\,v_t^2 = g$, divided by $v_t^2$)} \\
> \frac{dv}{dt} &= g - \frac{g}{v_t^2}\,v^2 = \frac{g}{v_t^2}\left(v_t^2 - v^2\right) \quad &\text{(substitution in the equation of motion; common factor)}
> \end{aligned}$$
>
> $$\boxed{v_t = \sqrt{\frac{2 m g}{\rho S C_D}}, \qquad \frac{dv}{dt} = \frac{g}{v_t^2}\left(v_t^2 - v^2\right)}$$
>
> **Units:** $[v_t] = \left(\frac{[\mathrm{M}][\mathrm{L\,T^{-2}}]}{[\mathrm{M\,L^{-3}}][\mathrm{L^2}]}\right)^{1/2} = [\mathrm{L\,T^{-1}}]$; the rate equation $\frac{[\mathrm{L\,T^{-2}}]}{[\mathrm{L^2\,T^{-2}}]}[\mathrm{L^2\,T^{-2}}] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** heavy, small and streamlined balls have a high terminal speed; the acceleration is downward while the speed is below it and vanishes at it.

> [!derivation] Sign of the velocity during the fall
> **Law:** Newton's second law with the drag written for either sign of the velocity; uniqueness for a smooth right-hand side (extension, not in Notes.pdf)
> **Source:** Notes.pdf, Eq. 4.6; Problems.pdf, p. 9
>
> The drag of the statement is minus its magnitude times the unit vector of the velocity, so for a velocity $v\,\mathbf i$ of either sign it is minus the factor $\tfrac12\rho S C_D$ times $|v|$ times $v$ along $\mathbf i$. The law below uses no assumption on the sign of $v$.
>
> $$\begin{aligned}
> m\,\frac{dv}{dt} &= m g - \tfrac12\rho S C_D\,|v|\,v \quad &\text{($\mathbf i$ component of the second law; $\mathbf F_D = -\tfrac12\rho v^2 S C_D\,v\,\mathbf i/|v|$)} \\
> \frac{dv}{dt} &= g - \frac{\rho S C_D}{2m}\,|v|\,v \quad &\text{(division by $m$)} \\
> v \le 0 \ \Rightarrow\ \frac{dv}{dt} &= g + \frac{\rho S C_D}{2m}\,v^2 \ge g \gt 0 \quad &\text{($|v|\,v = -v^2$; the velocity cannot become or stay non-positive)} \\
> v(0) = 0,\ \ \frac{dv}{dt}\Big|_{t = 0} &= g \gt 0 \ \Rightarrow\ v(t) \gt 0 \ \text{for small}\ t \gt 0 \quad &\text{(initial condition; positive initial rate)} \\
> v(t_1) = 0,\ t_1 \gt 0 \ \Rightarrow\ \frac{dv}{dt}\Big|_{t_1} &\le 0 \quad &\text{(a first return to zero from positive values; contradicts the third line)} \\
> v(t) \gt 0 \ \Rightarrow\ |v|\,v &= v^2, \quad \frac{dv}{dt} = g - \frac{\rho S C_D}{2m}\,v^2 = \frac{g}{v_t^2}\left(v_t^2 - v^2\right) \quad &\text{(only now the $v^2$ form; terminal speed box)} \\
> v(t) &\equiv v_t \ \text{solves this equation} \quad &\text{(zero right-hand side)} \\
> v(0) = 0 \lt v_t \ \Rightarrow\ v(t) &\lt v_t \ \text{for every}\ t \quad &\text{(two solutions of the same equation cannot cross: uniqueness, extension)} \\
> \frac{dv}{dt} &= \frac{g}{v_t^2}\left(v_t^2 - v^2\right) \gt 0 \quad &\text{(positive right-hand side for $0 \lt v \lt v_t$: the speed grows)}
> \end{aligned}$$
>
> $$\boxed{0 \lt v(t) \lt v_t \quad \text{for every } t \gt 0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ for $v$ and $v_t$; $[\mathrm{L\,T^{-2}}]$ for $g$ and every rate $dv/dt$
> **Meaning:** the ball always falls, so the drag always points up as written in the box of the forces, and the ratio of $v$ to $v_t$ stays inside the interval where the inverse hyperbolic tangent is defined.

### Answers and Checks

#### Terminal speed and velocity as a function of time

> [!derivation] Check of the first given antiderivative
> **Law:** derivative of the inverse hyperbolic tangent and chain rule
> **Source:** Problems.pdf, p. 9
>
> $$\begin{aligned}
> \frac{d}{dw}\operatorname{atanh}w &= \frac{1}{1 - w^2} \quad &\text{(derivative of the inverse of $\tanh$, for $|w| \lt 1$)} \\
> \frac{d}{dx}\left[\frac{1}{x_0}\operatorname{atanh}\frac{x}{x_0}\right] &= \frac{1}{x_0}\cdot\frac{1}{1 - x^2/x_0^2}\cdot\frac{1}{x_0} \quad &\text{(chain rule with $w = x/x_0$, $dw/dx = 1/x_0$)} \\
> &= \frac{1}{x_0^2 - x^2} \quad &\text{(numerator and denominator multiplied by $x_0^2$)}
> \end{aligned}$$
>
> $$\boxed{\int\frac{dx}{x_0^2 - x^2} = \frac{1}{x_0}\operatorname{atanh}\frac{x}{x_0} + C, \qquad |x| \lt x_0}$$
>
> **Units:** both sides have the dimension of the inverse of $x$; $x/x_0$ and $w$ are dimensionless
> **Meaning:** the antiderivative of the statement is correct on the interval where the velocity lives.

> [!derivation] Integration of the velocity
> **Law:** separation of variables and Barrow's rule
> **Source:** Problems.pdf, p. 9; Notes.pdf, Eq. 4.6
>
> $$\begin{aligned}
> \frac{dv}{v_t^2 - v^2} &= \frac{g}{v_t^2}\,dt \quad &\text{(separation of variables; $v_t^2 - v^2 \gt 0$ by the sign box)} \\
> \int_0^{v}\frac{dv'}{v_t^2 - v'^2} &= \frac{g}{v_t^2}\int_0^{t}dt' \quad &\text{(from $t' = 0$, $v' = 0$ to the current state)} \\
> \left[\frac{1}{v_t}\operatorname{atanh}\frac{v'}{v_t}\right]_0^{v} &= \frac{g}{v_t^2}\Big[t'\Big]_0^{t} \quad &\text{(antiderivatives: given integral with $x_0 = v_t$)} \\
> \frac{1}{v_t}\operatorname{atanh}\frac{v}{v_t} - \frac{1}{v_t}\operatorname{atanh}0 &= \frac{g}{v_t^2}\left(t - 0\right) \quad &\text{(Barrow's rule: upper limit minus lower limit)} \\
> \operatorname{atanh}\frac{v}{v_t} &= \frac{g\,t}{v_t} \quad &\text{($\operatorname{atanh}0 = 0$; multiplication by $v_t$)} \\
> v &= v_t\tanh\frac{g\,t}{v_t} \quad &\text{($\tanh$ applied to both sides)}
> \end{aligned}$$
>
> $$\boxed{v(t) = v_t\tanh\left(\frac{g}{v_t}\,t\right)}$$
>
> **Units:** $\left[\frac{g\,t}{v_t}\right] = \frac{[\mathrm{L\,T^{-2}}][\mathrm{T}]}{[\mathrm{L\,T^{-1}}]} = [1]$; $[v] = [v_t] = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the velocity starts at zero and tends to the terminal speed without reaching it; the time scale of the approach is $v_t/g$.

> [!derivation] Check: the velocity law satisfies the equation of motion
> **Law:** time derivative with the chain rule
> **Source:** Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> u &= \frac{g\,t}{v_t}, \qquad \frac{du}{dt} = \frac{g}{v_t} \quad &\text{(argument and its rate)} \\
> \frac{dv}{dt} &= v_t\,\frac{1}{\cosh^2 u}\,\frac{du}{dt} = \frac{g}{\cosh^2 u} \quad &\text{(chain rule; the derivative of $\tanh$ is $1/\cosh^2$)} \\
> &= g\left(1 - \tanh^2 u\right) = \frac{g}{v_t^2}\left(v_t^2 - v^2\right) \quad &\text{(identity $1/\cosh^2 = 1 - \tanh^2$; $v = v_t\tanh u$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^P = \frac{g}{\cosh^2(g t/v_t)}\,\mathbf i = g\left(1 - \frac{v^2}{v_t^2}\right)\mathbf i}$$
>
> **Units:** $u$ dimensionless, its rate $[\mathrm{T^{-1}}]$; the acceleration $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the second form is the equation of motion itself; the acceleration starts at $g$ and decays to zero.

#### Position as a function of time

> [!derivation] Check of the second given antiderivative
> **Law:** derivative of a logarithm and chain rule
> **Source:** Problems.pdf, p. 9
>
> $$\begin{aligned}
> \frac{d}{du}\ln\cosh u &= \frac{1}{\cosh u}\,\frac{d}{du}\cosh u \quad &\text{(chain rule; $\cosh u \gt 0$)} \\
> &= \frac{\sinh u}{\cosh u} = \tanh u \quad &\text{(the derivative of $\cosh$ is $\sinh$)}
> \end{aligned}$$
>
> $$\boxed{\int\tanh u\,du = \ln\cosh u + C}$$
>
> **Units:** $u$, $\tanh u$ and $\ln\cosh u$ are dimensionless
> **Meaning:** the antiderivative of the statement is correct for every real argument.

> [!derivation] Integration of the position
> **Law:** definition of velocity; change of variable and Barrow's rule
> **Source:** Problems.pdf, p. 9; Notes.pdf, Eq. 2.6
>
> $$\begin{aligned}
> s(t) - s(0) &= \int_0^{t} v_t\tanh\frac{g\,t'}{v_t}\,dt' \quad &\text{(the velocity is the rate of the position)} \\
> u &= \frac{g\,t'}{v_t}, \quad du = \frac{g}{v_t}\,dt', \quad dt' = \frac{v_t}{g}\,du \quad &\text{(change of variable and its differential)} \\
> t' &= 0 \Rightarrow u = 0; \qquad t' = t \Rightarrow u = \frac{g\,t}{v_t} \quad &\text{(new limits)} \\
> s(t) &= v_t\,\frac{v_t}{g}\int_0^{g t/v_t}\tanh u\,du \quad &\text{($s(0) = 0$; substitution)} \\
> &= \frac{v_t^2}{g}\Big[\ln\cosh u\Big]_0^{g t/v_t} \quad &\text{(second given antiderivative)} \\
> &= \frac{v_t^2}{g}\left[\ln\cosh\frac{g\,t}{v_t} - \ln\cosh 0\right] \quad &\text{(Barrow's rule)} \\
> &= \frac{v_t^2}{g}\ln\cosh\frac{g\,t}{v_t} \quad &\text{($\cosh 0 = 1$, $\ln 1 = 0$)}
> \end{aligned}$$
>
> $$\boxed{s(t) = \frac{v_t^2}{g}\ln\left[\cosh\left(\frac{g}{v_t}\,t\right)\right], \qquad \mathbf r_0^P = s(t)\,\mathbf i}$$
>
> **Units:** $\left[\frac{v_t^2}{g}\right] = \frac{[\mathrm{L^2\,T^{-2}}]}{[\mathrm{L\,T^{-2}}]} = [\mathrm{L}]$, times a dimensionless logarithm; $u$ dimensionless
> **Meaning:** the distance fallen grows first as in free fall and then linearly at the terminal speed; the length scale is $v_t^2/g$.

![[attachments/EM-SOL/p16-time-laws.svg]]

> [!derivation] Limiting cases: early and late times
> **Law:** Taylor expansions about zero; asymptotic behaviour for a large argument
> **Source:** Notes.pdf, Eq. 4.5
>
> $$\begin{aligned}
> \tanh u &= u + O(u^3), \qquad v \approx v_t\,\frac{g t}{v_t} = g t \quad &\text{(first term of the series, $u \ll 1$)} \\
> \ln\cosh u &= \ln\left(1 + \tfrac{u^2}{2} + O(u^4)\right) = \tfrac{u^2}{2} + O(u^4), \qquad s \approx \frac{v_t^2}{g}\,\frac{g^2 t^2}{2 v_t^2} = \tfrac12 g t^2 \quad &\text{(series of $\cosh$, then $\ln(1 + \epsilon) \approx \epsilon$)} \\
> \tanh u &\to 1, \qquad v \to v_t \quad &\text{($u \to \infty$)} \\
> \cosh u &= \tfrac12\left(e^{u} + e^{-u}\right) \approx \tfrac12 e^{u}, \qquad \ln\cosh u \approx u - \ln 2 \quad &\text{($e^{-u}$ negligible; logarithm of a product)} \\
> s &\approx \frac{v_t^2}{g}\left(\frac{g t}{v_t} - \ln 2\right) = v_t\,t - \frac{v_t^2}{g}\ln 2 \quad &\text{(substitution)}
> \end{aligned}$$
>
> $$\boxed{t \ll \frac{v_t}{g}:\ v \approx g t,\ s \approx \tfrac12 g t^2; \qquad t \gg \frac{v_t}{g}:\ v \to v_t,\ s \approx v_t t - \frac{v_t^2}{g}\ln 2}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ for the velocities, $[\mathrm{L}]$ for the distances; $u$ and $\ln 2$ dimensionless
> **Meaning:** at first the drag is negligible and the ball falls freely; at late times it falls uniformly at the terminal speed, a constant distance behind a ball that had fallen at that speed from the start.

> [!derivation] Independent check: speed as a function of the distance fallen
> **Law:** chain rule to change the independent variable from time to position; separation of variables and Barrow's rule
> **Source:** Notes.pdf, Eq. 4.22; Notes.pdf, Eq. 4.23
>
> $$\begin{aligned}
> \frac{dv}{dt} &= \frac{dv}{ds}\,\frac{ds}{dt} = v\,\frac{dv}{ds} = \frac12\,\frac{d(v^2)}{ds} \quad &\text{(chain rule twice)} \\
> \frac{d(v^2)}{ds} &= \frac{2g}{v_t^2}\left(v_t^2 - v^2\right) \quad &\text{(equation of motion with the terminal speed)} \\
> w &= v^2 \quad &\text{(definition of the new unknown)} \\
> \frac{dw}{v_t^2 - w} &= \frac{2g}{v_t^2}\,ds \quad &\text{(separation of variables; $v_t^2 - w \gt 0$ by the sign box)} \\
> \int_0^{v^2}\frac{dw}{v_t^2 - w} &= \frac{2g}{v_t^2}\int_0^{s}ds' \quad &\text{(integrals from $s' = 0$, $w = 0$ to the current state)} \\
> q &= v_t^2 - w, \ dq = -dw; \quad -\Big[\ln q\Big]_{v_t^2}^{v_t^2 - v^2} = \frac{2g\,s}{v_t^2} \quad &\text{(change of variable with its limits; Barrow's rule on the right)} \\
> \ln\frac{v_t^2}{v_t^2 - v^2} &= \frac{2g\,s}{v_t^2} \quad &\text{(Barrow's rule on the left)} \\
> v_t^2 - v^2 = v_t^2\,e^{-2 g s/v_t^2} \ \Rightarrow\ v^2 &= v_t^2\left(1 - e^{-2 g s/v_t^2}\right) \quad &\text{(exponential of both sides; solved for $v^2$)} \\
> \frac{v_t^2}{v_t^2 - v^2} &= \frac{1}{1 - \tanh^2 u} = \cosh^2 u \quad &\text{(time laws, $u = g t/v_t$)} \\
> \ln\cosh^2 u &= 2\ln\cosh u = \frac{2g}{v_t^2}\,s(t) \quad &\text{(the boxed position law: both sides agree)}
> \end{aligned}$$
>
> $$\boxed{v^2 = v_t^2\left(1 - e^{-2 g s/v_t^2}\right)\ \text{holds identically for the two time laws}}$$
>
> **Units:** $\left[\frac{g\,s}{v_t^2}\right] = \frac{[\mathrm{L\,T^{-2}}][\mathrm{L}]}{[\mathrm{L^2\,T^{-2}}]} = [1]$; $w$ and $q$ in $[\mathrm{L^2\,T^{-2}}]$
> **Meaning:** a route that never uses the time gives the same relation between speed and distance as the two time laws, so they are consistent; the work of the drag is what keeps the kinetic energy below the work of the weight.

| Part of the statement | Answer |
| :--- | :--- |
| Terminal speed | $v_t = \sqrt{2mg/(\rho S C_D)}$ |
| Velocity (downward) | $v(t) = v_t\tanh(g t/v_t)$ |
| Position (distance fallen from rest at $O$) | $s(t) = (v_t^2/g)\ln\cosh(g t/v_t)$ |

**Check against the official key:** Problems.pdf, p. 73, item 16, prints the same terminal velocity and, with the release from rest at the origin and the axis positive downward, the same velocity and position laws as the table above: **match**. A Runge-Kutta integration of the equation of motion with unit gravity and unit terminal speed gives, at the time 1 s, a speed of 0.761594 m/s and a distance of 0.433781 m, the values of the hyperbolic tangent and of the logarithm of the hyperbolic cosine of 1.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Football falling from rest with quadratic drag (Problem 16)", "intro": "Unit values m = 1 kg, g = 1 m/s², ρ = 1 kg/m³, S = 1 m², C_D = 2, so v_t = 1 m/s (the values of the numerical check of the solution, which gives v = 0.761594 m/s and s = 0.433781 m at t = 1 s). The axis of the fall, i of the solution, points down the vertical axis of the view, from the release point O. The slider is the time t, and the default t = 0 is the release from rest. The archetype moves its point P uniformly at the terminal speed; the ball itself is at the height of the tip of the orange arrow s(t), drawn beside the axis: the position law of the solution, with its velocity v(t) in pink.", "params": {"curve": "line", "x0": 0, "y0": 0, "z0": 0, "vx": 0, "vy": 0, "vz": -1.0, "rate": 1, "accel": 0, "umin": 0, "umax": 3, "extent": 2.6, "m": 1.0, "g": 1.0, "rhoa": 1.0, "S": 1.0, "CD": 2.0}, "defaults": {"u": 0}, "view": "front", "sliders": {"u": {"label": "Time t (s)", "step": 0.01}}, "readouts": [{"label": "Terminal speed v_t = √(2mg/(ρ S C_D))", "expr": "sqrt(2*m*g/(rhoa*S*CD))", "unit": "m/s", "digits": 4}, {"label": "v(t) = v_t tanh(g t/v_t)", "expr": "sqrt(2*m*g/(rhoa*S*CD))*((exp((g*u/sqrt(2*m*g/(rhoa*S*CD)))) - exp(-(g*u/sqrt(2*m*g/(rhoa*S*CD)))))/(exp((g*u/sqrt(2*m*g/(rhoa*S*CD)))) + exp(-(g*u/sqrt(2*m*g/(rhoa*S*CD))))))", "unit": "m/s", "digits": 4}, {"label": "s(t) = (v_t²/g) ln cosh(g t/v_t)", "expr": "(sqrt(2*m*g/(rhoa*S*CD))^2/g)*log((exp((g*u/sqrt(2*m*g/(rhoa*S*CD)))) + exp(-(g*u/sqrt(2*m*g/(rhoa*S*CD)))))/2)", "unit": "m", "digits": 4}, {"label": "Acceleration g (1 − v²/v_t²)", "expr": "g*(1 - ((exp((g*u/sqrt(2*m*g/(rhoa*S*CD)))) - exp(-(g*u/sqrt(2*m*g/(rhoa*S*CD)))))/(exp((g*u/sqrt(2*m*g/(rhoa*S*CD)))) + exp(-(g*u/sqrt(2*m*g/(rhoa*S*CD))))))^2)", "unit": "m/s²", "digits": 4}, {"label": "Speed from the distance, v_t √(1 − e^(−2gs/v_t²))", "expr": "sqrt(2*m*g/(rhoa*S*CD))*sqrt(1 - exp(-2*g*(sqrt(2*m*g/(rhoa*S*CD))^2/g)*log((exp((g*u/sqrt(2*m*g/(rhoa*S*CD)))) + exp(-(g*u/sqrt(2*m*g/(rhoa*S*CD)))))/2)/sqrt(2*m*g/(rhoa*S*CD))^2))", "unit": "m/s", "digits": 4}, {"label": "Short times: s ≈ g t²/2", "expr": "g*u^2/2", "unit": "m", "digits": 4}, {"label": "Long times: s ≈ v_t t − (v_t²/g) ln 2", "expr": "sqrt(2*m*g/(rhoa*S*CD))*u - sqrt(2*m*g/(rhoa*S*CD))^2/g*log(2)", "unit": "m", "digits": 4}], "vectors": [{"label": "s(t)", "at": ["-0.5", "0", "0"], "comp": ["0", "0", "-(sqrt(2*m*g/(rhoa*S*CD))^2/g)*log((exp((g*u/sqrt(2*m*g/(rhoa*S*CD)))) + exp(-(g*u/sqrt(2*m*g/(rhoa*S*CD)))))/2)"], "scale": 1, "cls": "m3-acc"}, {"label": "v", "at": ["-0.5", "0", "-(sqrt(2*m*g/(rhoa*S*CD))^2/g)*log((exp((g*u/sqrt(2*m*g/(rhoa*S*CD)))) + exp(-(g*u/sqrt(2*m*g/(rhoa*S*CD)))))/2)"], "comp": ["0", "0", "-sqrt(2*m*g/(rhoa*S*CD))*((exp((g*u/sqrt(2*m*g/(rhoa*S*CD)))) - exp(-(g*u/sqrt(2*m*g/(rhoa*S*CD)))))/(exp((g*u/sqrt(2*m*g/(rhoa*S*CD)))) + exp(-(g*u/sqrt(2*m*g/(rhoa*S*CD))))))"], "scale": 1, "cls": "m3-w"}]}

---

