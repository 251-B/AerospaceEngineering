---
type: problem
subject: Engineering Mechanics
unit: 2
id: prob-14
title: "Problem 14: Conservative Force and Potential V"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 14: Conservative Force and Potential V"
heading_solution: "Problem 14: Conservative Force and Potential V"
tags: [engineering-mechanics, problem, topic-2]
---
# Problem 14: Conservative Force and Potential V

## Statement

A particle of mass $m$ is moving along the $Ox$ axis under the force $\mathbf{F}(x) = mK x e^{x/a}\mathbf{i}$, where $K$ and $a$ are known positive constants. The initial position of the particle is $x = a$ and the initial velocity is $\mathbf{v} = -v_0\mathbf{i}$. Describe the possible types of motion of the particle as a function of $v_0$.

---


## Solution

### Reference Frames, Bases and Coordinates

The particle moves along the axis $Ox$ of an inertial frame under a force that depends only on its abscissa, so the force is conservative and the mechanical energy is constant. The types of motion follow from the shape of the potential and from the level of the energy fixed by the initial velocity (Notes.pdf, Sec. 4.5 and Notes.pdf, Sec. 4.6; [Lecture 2, Slide 20]).

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ along the line of motion, right-handed |
| Moving frames | none |
| Coordinate | $x(t)$, abscissa on $Ox$ |
| Applied force | $\mathbf F = m K x\,e^{x/a}\,\mathbf i$ (statement) |
| Data | $m$ [kg]; $K \gt  0$ [s$^{-2}$]; $a \gt  0$ [m]; $v_0 \gt  0$ [m/s] |
| Initial conditions | $x(0) = a$, $\dot x(0) = -v_0$ (towards the origin) |
| Auxiliary symbols | $V(x)$ potential energy (the $V_0$ of Notes.pdf), reference $V(a) = 0$; $E$ mechanical energy; $v_c = a\sqrt{2K}$ critical speed; $x^*$ turning point |
| Hypotheses | smooth guide (or free motion) along $Ox$; other forces normal to $\mathbf i$, with resultant $\mathbf R_\perp = R_y\,\mathbf j + R_z\,\mathbf k$ |
| Constraints | $y = 0$, $z = 0$ (holonomic, bilateral, smooth) |
| Degrees of freedom | 1, the coordinate $x$ |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p14-axis-forces.svg]]

> [!derivation] The only basis, its matrix and the derivatives of its unit vectors
> **Law:** change of basis matrix (orthonormal, unit determinant); derivative of a unit vector, $\boldsymbol\omega$ cross the vector
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.62
>
> $$\begin{aligned}
> [{}_0R_0] &= \begin{pmatrix} 1 & 0 & 0 \cr 0 & 1 & 0 \cr 0 & 0 & 1 \end{pmatrix} \quad &\text{(columns: $\mathbf i$, $\mathbf j$, $\mathbf k$ written in $\mathcal B_0$)} \\
> \det[{}_0R_0] &= 1\cdot(1\cdot 1 - 0\cdot 0) - 0 + 0 = 1 \quad &\text{(expansion along the first row)} \\
> [{}_0R_0][{}_0R_0]^T &= I\,I = I \quad &\text{(the identity is symmetric and equal to its square)} \\
> \frac{d\mathbf i}{dt} &= \boldsymbol\omega_{B0} \times \mathbf i = \mathbf 0 \times \mathbf i = \mathbf 0 \quad &\text{($\mathcal B_0$ does not rotate in $S_0$; same for $\mathbf j$ and $\mathbf k$)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_0] = I, \qquad \frac{d\mathbf i}{dt} = \frac{d\mathbf j}{dt} = \frac{d\mathbf k}{dt} = \mathbf 0}$$
>
> **Units:** dimensionless entries; $[\mathrm{T^{-1}}]$ for the derivatives, all zero
> **Meaning:** the figure looks along $\mathbf k$, out of the paper (⊙); no rotation is involved.

> [!derivation] Position vector of the particle
> **Law:** position vector in Cartesian components
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} = x\,\mathbf i + y\,\mathbf j + z\,\mathbf k \quad &\text{(definition, components in $\mathcal B_0$)} \\
> &= x\,\mathbf i \quad &\text{(constraints $y = 0$, $z = 0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = x\,\mathbf i, \qquad \mathbf r_0^P(0) = a\,\mathbf i}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** the particle starts at a distance $a$ to the right of $O$.

### Kinematics

> [!derivation] Velocity and acceleration
> **Law:** time derivatives of the position vector in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(x\,\mathbf i\right) = \dot x\,\mathbf i + x\,\frac{d\mathbf i}{dt} = \dot x\,\mathbf i \quad &\text{(product rule; $\mathbf i$ constant)} \\
> \mathbf a_0^P &= \frac{d}{dt}\left(\dot x\,\mathbf i\right) = \ddot x\,\mathbf i + \dot x\,\frac{d\mathbf i}{dt} = \ddot x\,\mathbf i \quad &\text{(product rule; $\mathbf i$ constant)} \\
> \mathbf v_0^P(0) &= -v_0\,\mathbf i \quad &\text{(initial velocity of the statement)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot x\,\mathbf i, \qquad \mathbf a_0^P = \ddot x\,\mathbf i, \qquad \dot x(0) = -v_0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the particle is launched towards the origin.

### Forces and Equations of Motion

The free-body diagram (figure above) shows the applied force along $\mathbf i$, positive for positive $x$ and negative for negative $x$, and the resultant of the normal forces. $S_0$ is inertial: no inertia forces.

> [!derivation] Equation of motion
> **Law:** Newton's second law in an inertial frame, projected on $\mathcal B_0$
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.5
>
> $$\begin{aligned}
> m\,\ddot x\,\mathbf i &= mK x\,e^{x/a}\,\mathbf i + R_y\,\mathbf j + R_z\,\mathbf k \quad &\text{(sum of the forces in $\mathcal B_0$)} \\
> \ddot x &= K x\,e^{x/a}, \qquad R_y = R_z = 0 \quad &\text{(components; division by $m$)}
> \end{aligned}$$
>
> $$\boxed{\ddot x = K\,x\,e^{x/a}}$$
>
> **Units:** $[\mathrm{T^{-2}}][\mathrm{L}] = [\mathrm{L\,T^{-2}}]$; the exponent is dimensionless
> **Meaning:** the force pushes the particle away from the origin on both sides: $O$ is an equilibrium point that repels.

> [!derivation] Potential energy by integration by parts
> **Law:** potential of a one-dimensional force, defined by its work; integration by parts and Barrow's rule
> **Source:** Notes.pdf, Eq. 4.15; Notes.pdf, Eq. 4.16; [Lecture 2, Slide 14]
>
> The force depends only on $x$, so the potential exists. The reference is the initial point, $V(a) = 0$. In the integral take the factor $x'$ to differentiate and the exponential to integrate: the exponential is integrated with the substitution of the next rows.
>
> $$\begin{aligned}
> V(x) &= -\int_a^x mK x'\,e^{x'/a}\,dx' \quad &\text{(definition of the potential, reference at $x' = a$)} \\
> \int_a^x a\,e^{x'/a}\,dx' &= a^2\int_1^{x/a} e^{u}\,du = a^2\left[e^u\right]_1^{x/a} \quad &\text{(substitution $u = x'/a$, $du = dx'/a$; limits $1$ and $x/a$)} \\
> \int_a^x x'\,e^{x'/a}\,dx' &= \left[a\,x'\,e^{x'/a}\right]_a^x - \int_a^x a\,e^{x'/a}\,dx' \quad &\text{(integration by parts; $a\,e^{x'/a}$ has derivative $e^{x'/a}$ by the chain rule)} \\
> &= \left(a\,x\,e^{x/a} - a^2 e\right) - a^2\left[e^u\right]_1^{x/a} \quad &\text{(Barrow's rule on the first term; the substitution above for the second)} \\
> &= a\,x\,e^{x/a} - a^2 e - a^2 e^{x/a} + a^2 e = a\left(x - a\right)e^{x/a} \quad &\text{(Barrow's rule; the constants cancel)} \\
> V(x) &= -mKa\left(x - a\right)e^{x/a} = mKa\left(a - x\right)e^{x/a} \quad &\text{(times $-mK$)} \\
> -\frac{dV}{dx} &= -mKa\left[-e^{x/a} + \left(a - x\right)\frac{1}{a}e^{x/a}\right] = mK x\,e^{x/a} \quad &\text{(check by the product and chain rules)}
> \end{aligned}$$
>
> $$\boxed{V(x) = mKa\left(a - x\right)e^{x/a}}$$
>
> **Units:** $[\mathrm{M}][\mathrm{T^{-2}}][\mathrm{L}][\mathrm{L}] = [\mathrm{M\,L^2\,T^{-2}}]$, an energy
> **Meaning:** the potential is positive to the left of $a$ and negative to its right; its derivative returns the force of the statement.

> [!derivation] Shape of the potential: the barrier at the origin
> **Law:** equilibrium where the force vanishes; stability from the second derivative; limits at infinity
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6; [Lecture 2, Slide 22]
>
> $$\begin{aligned}
> \frac{dV}{dx} &= -mK x\,e^{x/a} = 0 \iff x = 0 \quad &\text{(the exponential never vanishes)} \\
> \frac{dV}{dx} &\gt 0 \ \text{for}\ x \lt 0, \qquad \frac{dV}{dx} \lt 0 \ \text{for}\ x \gt 0 \quad &\text{(sign of minus $x$; increasing, then decreasing)} \\
> \frac{d^2V}{dx^2} &= -mK\left(e^{x/a} + x\,\frac{1}{a}e^{x/a}\right) = -mK\,e^{x/a}\left(1 + \frac{x}{a}\right) \quad &\text{(product rule; chain rule on the exponential)} \\
> V(0) &= mKa^2, \qquad \left.\frac{d^2V}{dx^2}\right|_0 = -mK \lt 0 \quad &\text{(a maximum: unstable equilibrium, the barrier)} \\
> \lim_{x\to-\infty}V &= \lim_{u\to+\infty} mKa^2\left(1 + u\right)e^{-u} = 0^+ \quad &\text{(with $u = -x/a$; the exponential decays faster than any polynomial grows)} \\
> \lim_{x\to+\infty}V &= -\infty \quad &\text{(the factor $a - x$ tends to $-\infty$ and the exponential to $+\infty$)}
> \end{aligned}$$
>
> $$\boxed{V:\ 0^+\ (x \to -\infty) \nearrow mKa^2\ (x = 0) \searrow 0\ (x = a) \searrow -\infty\ (x \to +\infty)}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** a single barrier of height $mKa^2$ at the origin; to its left the potential stays positive and decays to zero, to its right it falls without bound.

![[attachments/EM-SOL/p14-potential.svg]]

> [!derivation] Mechanical energy and the critical initial speed
> **Law:** conservation of mechanical energy; comparison of the energy with the height of the barrier
> **Source:** Notes.pdf, Eq. 4.26; Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> \frac{d}{dt}\left(\frac12 m\dot x^2 + V(x)\right) &= \dot x\left(m\ddot x + \frac{dV}{dx}\right) = 0 \quad &\text{(chain rule; equation of motion)} \\
> E &= \frac12 m\left(-v_0\right)^2 + V(a) = \frac12 m v_0^2 \quad &\text{(initial state; reference $V(a) = 0$)} \\
> \frac12 m\dot x^2 &= \frac12 m v_0^2 - V(x) \quad &\text{(energy integral at any position)} \\
> E = V(0) &\iff \frac12 m v_c^2 = mKa^2 \iff v_c = a\sqrt{2K} \quad &\text{(energy equal to the barrier top)}
> \end{aligned}$$
>
> $$\boxed{E = \tfrac12 m v_0^2, \qquad v_c = a\sqrt{2K}}$$
>
> **Units:** $[\mathrm{L}][\mathrm{T^{-2}}]^{1/2} = [\mathrm{L\,T^{-1}}]$ for the critical speed
> **Meaning:** the particle starts on the right slope, below the barrier top, moving towards it; whether it crosses depends only on the comparison of $v_0$ with $v_c$.

### Answers and Checks

> [!derivation] Case 1: initial speed below the critical one
> **Law:** turning point where the potential equals the energy; direction of the force there
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28; Notes.pdf, Eq. 4.16
>
> On the segment from $0$ to $a$ the potential is continuous and strictly decreasing, from $mKa^2$ down to $0$; the energy lies strictly between these two values, so the potential takes the value $E$ at exactly one point $x^*$ of the segment.
>
> $$\begin{aligned}
> 0 \lt v_0 \lt a\sqrt{2K} &\Rightarrow 0 \lt E \lt mKa^2 = V(0) \quad &\text{(energy below the barrier top)} \\
> mKa\left(a - x^*\right)e^{x^*/a} &= \frac12 m v_0^2 \iff \left(1 - \frac{x^*}{a}\right)e^{x^*/a} = \frac{v_0^2}{2Ka^2} \quad &\text{(turning point; division by $mKa^2$)} \\
> F_x(x^*) &= mK x^*\,e^{x^*/a} \gt 0 \quad &\text{(at the turning point the force points to $+\mathbf i$)} \\
> x \gt x^*:\quad \frac12 m\dot x^2 &= E - V(x) \gt E - V(x^*) = 0 \quad &\text{(the potential decreases to the right of $x^*$: no other stop)} \\
> x \ge a:\quad \dot x &\ge v_0 \quad &\text{(there the potential is not positive)}
> \end{aligned}$$
>
> $$\boxed{v_0 \lt a\sqrt{2K}:\ \text{stops at } x^* \in (0, a),\ \text{turns back and moves towards } +\infty}$$
>
> **Units:** both sides of the turning-point equation are dimensionless
> **Meaning:** the particle decelerates before reaching the origin, is reflected by the barrier and then runs away to the right faster and faster, since the potential falls without bound.

> [!derivation] Case 2: initial speed equal to the critical one
> **Law:** energy integral; Taylor expansion of the potential with remainder about the barrier top; separation of variables and Barrow's rule
> **Source:** Notes.pdf, Eq. 4.27; [Lecture 6, Slide 15]
>
> Now the energy equals the barrier top. On the segment from $0$ to $a$ the potential is below $V(0)$ except at $0$, so the velocity stays negative and does not vanish before the origin. Expand the potential about $0$ with the remainder at an intermediate point $\xi$ between $0$ and $x$; since $\xi$ lies between $0$ and $a$, the factor $e^{\xi/a}(1 + \xi/a)$ is at most $2e$.
>
> $$\begin{aligned}
> V(0) - V(x) &= -V'(0)\,x - \frac12 V''(\xi)\,x^2 = \frac12 mK\,e^{\xi/a}\left(1 + \frac{\xi}{a}\right)x^2 \quad &\text{(Taylor with remainder; $V'(0) = 0$)} \\
> &\le e\,mK\,x^2 \quad &\text{(bound of the factor)} \\
> \dot x^2 &= \frac{2}{m}\left[V(0) - V(x)\right] \le 2eK\,x^2 \quad &\text{(energy integral with $E = V(0)$)} \\
> t(x) &= \int_x^a\frac{dx'}{\lvert\dot x\rvert} \ge \frac{1}{\sqrt{2eK}}\int_x^a\frac{dx'}{x'} \quad &\text{(time from $a$ to $x$; the speed is at most $\sqrt{2eK}\,x'$)} \\
> &= \frac{1}{\sqrt{2eK}}\left[\ln x'\right]_x^a = \frac{1}{\sqrt{2eK}}\ln\frac{a}{x} \quad &\text{(antiderivative; Barrow's rule)} \\
> \lim_{x\to 0^+}t(x) &= +\infty \quad &\text{(the logarithm grows without bound)}
> \end{aligned}$$
>
> $$\boxed{v_0 = a\sqrt{2K}:\ \text{the particle tends to } x = 0 \text{ but needs an infinite time to reach it}}$$
>
> **Units:** $[\mathrm{T^{-2}}]^{-1/2} = [\mathrm{T}]$ for the factor in front of the logarithm
> **Meaning:** the particle creeps up to the unstable equilibrium at the barrier top. The linearised equation there, $\ddot x$ equal to $K x$, gives the exponential approach $x$ proportional to $e^{-\sqrt K\,t}$ on the separatrix.

> [!derivation] Case 3: initial speed above the critical one
> **Law:** energy integral; lower bound of the speed
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28
>
> For every $x$ up to $a$ the potential is at most its maximum $V(0)$.
>
> $$\begin{aligned}
> v_0 \gt a\sqrt{2K} &\Rightarrow E \gt V(0) \ge V(x)\ \text{for}\ x \le a \quad &\text{(energy above the barrier top)} \\
> \dot x^2 &= v_0^2 - \frac{2V(x)}{m} \ge v_0^2 - 2Ka^2 \gt 0 \quad &\text{(energy integral and the bound on the potential)} \\
> \dot x(x = 0) &= -\sqrt{v_0^2 - 2Ka^2} \quad &\text{(at the barrier top; negative sign kept from the start)} \\
> \lim_{x\to-\infty}\dot x^2 &= v_0^2 - 0 = v_0^2 \quad &\text{(the potential tends to zero on the left)}
> \end{aligned}$$
>
> $$\boxed{v_0 \gt a\sqrt{2K}:\ \text{crosses } x = 0 \text{ with speed } \sqrt{v_0^2 - 2Ka^2} \text{ and moves towards } -\infty,\ \lvert\dot x\rvert \to v_0}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** the speed never falls below the value at the top, so the abscissa decreases at least linearly in time and the particle goes to minus infinity; far to the left the force vanishes and it recovers its launch speed.

> [!derivation] Limiting cases and a numerical example
> **Law:** behaviour of the results at the ends of the ranges; solution of the turning-point equation
> **Source:** Notes.pdf, Eq. 4.28; Problems.pdf, p. 9
>
> $$\begin{aligned}
> v_0 \to 0:\quad \left(1 - \frac{x^*}{a}\right)e^{x^*/a} &\to 0 \Rightarrow x^* \to a \quad &\text{(launched without speed it turns at once)} \\
> v_0 \to a\sqrt{2K}^{\,-}:\quad \left(1 - \frac{x^*}{a}\right)e^{x^*/a} &\to 1 \Rightarrow x^* \to 0 \quad &\text{(the turning point climbs to the barrier top)} \\
> K \to 0:\quad v_c &= a\sqrt{2K} \to 0 \quad &\text{(no barrier: every launch reaches minus infinity)} \\
> m = K = a = 1,\ v_0 = 1.2:\quad \left(1 - x^*\right)e^{x^*} &= 0.72 \Rightarrow x^* = 0.6080 \quad &\text{(bisection; case 1 because $1.2 \lt \sqrt2$)}
> \end{aligned}$$
>
> $$\boxed{x^* \to a \ (v_0 \to 0), \qquad x^* \to 0 \ (v_0 \to v_c), \qquad x^* = 0.6080\,\mathrm{m} \ \text{in the example}}$$
>
> **Units:** $[\mathrm{L}]$ for the turning point, $[\mathrm{L\,T^{-1}}]$ for $v_c$
> **Meaning:** the three regimes join continuously: the turning point moves from the launch point to the barrier top as the launch speed grows to its critical value.

| Initial speed | Type of motion |
| :--- | :--- |
| $v_0 \lt  a\sqrt{2K}$ | decelerates, stops at $x^* \in (0, a)$ with $(1 - x^*/a)e^{x^*/a} = v_0^2/(2Ka^2)$, is reflected and moves towards $+\infty$ |
| $v_0 = a\sqrt{2K}$ | approaches the unstable equilibrium $x = 0$ asymptotically: it needs an infinite time to reach it |
| $v_0 \gt  a\sqrt{2K}$ | crosses $x = 0$ with speed $\sqrt{v_0^2 - 2Ka^2}$ and moves towards $-\infty$, its speed tending to $v_0$ |

**Check against the official key:** Problems.pdf, p. 72, item 14 (with the constant written $k$): if the initial speed exceeds $a\sqrt{2k}$ the particle moves towards minus infinity; if it is smaller, the particle moves towards infinity after decelerating before arriving at $x$ equal to zero; if it is equal, it takes an infinite time to reach $x$ equal to zero. The three regimes above agree with it: **match**. The potential and its derivatives were also checked by finite differences, and the turning point of the example by bisection.

> [!example] Interactive simulator
> sim: {"archetype": "curvilinear-3d", "title": "Particle launched towards the barrier at the origin (Problem 14)", "intro": "Values of the numerical example of the solution: m = 1 kg, K = 1 s⁻², a = 1 m, v0 = 1.2 m/s (case 1, below the critical speed a √(2K)). The top view shows the axis Ox; the slider is the position x and the default x = a is the launch point of the statement, with the velocity −v0 i. The pink arrow, drawn just below the axis, is the force m K x e^(x/a) (scaled by 0.3). The readouts are the potential, the energy and the squared speed of the solution at that position: the particle turns back where the squared speed reaches zero, at x* = 0.6080 m. The speed and accelerations of the archetype below them assume a uniform motion along the axis and are not this motion.", "params": {"curve": "line", "x0": 0, "y0": 0, "z0": 0, "vx": 1, "vy": 0, "vz": 0, "rate": 1, "accel": 0, "umin": -3, "umax": 1.5, "extent": 3.2, "m": 1.0, "K": 1.0, "a": 1.0, "v0": 1.2}, "defaults": {"u": 1}, "view": "top", "sliders": {"u": {"label": "Position x on the axis (m)"}}, "readouts": [{"label": "Potential V = m K a (a − x) e^(x/a)", "expr": "m*K*a*(a - u)*exp(u/a)", "unit": "J", "digits": 4}, {"label": "Force F = m K x e^(x/a)", "expr": "m*K*u*exp(u/a)", "unit": "N", "digits": 4}, {"label": "Energy E = m v0²/2", "expr": "m*v0^2/2", "unit": "J", "digits": 4}, {"label": "Barrier top V(0) = m K a²", "expr": "m*K*a^2", "unit": "J", "digits": 4}, {"label": "Critical speed v_c = a √(2K)", "expr": "a*sqrt(2*K)", "unit": "m/s", "digits": 4}, {"label": "Squared speed ẋ² = v0² − 2V/m (negative: not reached)", "expr": "v0^2 - 2*m*K*a*(a - u)*exp(u/a)/m", "unit": "m²/s²", "digits": 4}, {"label": "Turning-point function (1 − x/a) e^(x/a) − v0²/(2Ka²), zero at x*", "expr": "(1 - u/a)*exp(u/a) - v0^2/(2*K*a^2)", "unit": "", "digits": 4}], "vectors": [{"label": "F", "at": ["x", "-1.2", "z"], "comp": ["m*K*u*exp(u/a)", "0", "0"], "scale": 0.3, "cls": "m3-w"}]}

---

