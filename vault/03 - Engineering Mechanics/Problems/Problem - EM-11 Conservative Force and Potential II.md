---
type: problem
subject: Engineering Mechanics
unit: 2
id: prob-11
title: "Problem 11: Conservative Force and Potential II"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 11: Conservative Force and Potential II"
heading_solution: "Problem 11: Conservative Force and Potential II"
tags: [engineering-mechanics, problem, topic-2]
---
# Problem 11: Conservative Force and Potential II

## Statement

The potential energy function of a particle of mass $m$ is:

$$ V(x) = -\frac{c}{2}(x^2 - a^2)^2 $$

where $c$ and $a$ are positive constants. Sketch this function, and describe the possible types of motion in the three cases:

* **(a)** $E > 0$
* **(b)** $E < -\frac{ca^4}{2}$
* **(c)** $-\frac{ca^4}{2} < E < 0$

---


## Solution

### Reference Frames, Bases and Coordinates

The particle moves along the axis $Ox$ of an inertial frame and its potential energy is given. The study follows the energy method of Notes.pdf, Sec. 4.5 and Notes.pdf, Sec. 4.6 and [Lecture 2, Slide 20]: the force and the equilibrium points come from the derivatives of the potential, the sketch from its extrema and limits, and the types of motion from the allowed regions where the potential does not exceed the mechanical energy.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$, origin at the centre of symmetry of the potential (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ along the line of motion, $\mathbf j$ and $\mathbf k$ normal to it, right-handed |
| Moving frames | none |
| Coordinate | $x(t)$, abscissa of the particle on $Ox$ |
| Potential energy | $V(x) = -\tfrac{c}{2}\left(x^2 - a^2\right)^2$ (statement; it is the $V_0$ of Notes.pdf) |
| Data | $m$ [kg]; $c \gt  0$ [kg m$^{-2}$ s$^{-2}$]; $a \gt  0$ [m]; $E$ [J], the mechanical energy (constant) |
| Auxiliary symbols | $s = \sqrt{2\lvert E\rvert/c}$ [m$^2$] for negative $E$; $x_{\text{in}} = \sqrt{a^2 - s}$, $x_{\text{out}} = \sqrt{a^2 + s}$ [m] |
| Hypotheses | smooth straight guide along $Ox$ (or free motion along it); every force other than the conservative one is normal to $\mathbf i$, with resultant $\mathbf R_\perp = R_y\,\mathbf j + R_z\,\mathbf k$ |
| Constraints | $y = 0$, $z = 0$ (holonomic, bilateral, smooth) |
| Degrees of freedom | 3 minus 2 constraints leave 1, the coordinate $x$ |

### Change of Basis and Position Vector

Only the fixed basis is used. The figure looks along $\mathbf k$, out of the paper (⊙), with $\mathbf i$ to the right and $\mathbf j$ up.

![[attachments/EM-SOL/p11-axis-forces.svg]]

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
> **Meaning:** no rotation is involved; only the coordinate $x$ changes in time.

> [!derivation] Position vector of the particle
> **Law:** position vector in Cartesian components
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5
>
> $$\begin{aligned}
> \mathbf r_0^P &= \overrightarrow{OP} = x\,\mathbf i + y\,\mathbf j + z\,\mathbf k \quad &\text{(definition, components in $\mathcal B_0$)} \\
> &= x\,\mathbf i \quad &\text{(constraints $y = 0$, $z = 0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = x\,\mathbf i}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** the abscissa is a signed distance from the centre of symmetry of the potential.

### Kinematics

> [!derivation] Velocity and acceleration
> **Law:** time derivatives of the position vector in $S_0$; product rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(x\,\mathbf i\right) = \dot x\,\mathbf i + x\,\frac{d\mathbf i}{dt} = \dot x\,\mathbf i \quad &\text{(product rule; $\mathbf i$ constant)} \\
> \mathbf a_0^P &= \frac{d}{dt}\left(\dot x\,\mathbf i\right) = \ddot x\,\mathbf i + \dot x\,\frac{d\mathbf i}{dt} = \ddot x\,\mathbf i \quad &\text{(product rule; $\mathbf i$ constant)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot x\,\mathbf i, \qquad \mathbf a_0^P = \ddot x\,\mathbf i}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** both vectors lie on the axis; the sign of the velocity tells the sense of motion.

### Forces and Equations of Motion

The free-body diagram of the figure above shows the conservative force along $\mathbf i$ (its sign depends on the position) and the resultant of the normal forces. $S_0$ is inertial: no inertia forces.

> [!derivation] Force derived from the potential
> **Law:** in one dimension the force is minus the derivative of the potential; chain rule
> **Source:** Notes.pdf, Eq. 4.16; [Lecture 2, Slide 14]
>
> Write $u$ for the inner function $x^2 - a^2$, whose derivative is $2x$.
>
> $$\begin{aligned}
> V &= -\frac{c}{2}\,u^2, \qquad u = x^2 - a^2 \quad &\text{(composition of functions)} \\
> \frac{dV}{dx} &= \frac{dV}{du}\,\frac{du}{dx} = -\frac{c}{2}\cdot 2u\cdot 2x \quad &\text{(chain rule)} \\
> &= -2c\,x\left(x^2 - a^2\right) \quad &\text{(back to $x$)} \\
> F_x &= -\frac{dV}{dx} = 2c\,x\left(x^2 - a^2\right) \quad &\text{(force from the potential)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F = 2c\,x\left(x^2 - a^2\right)\mathbf i}$$
>
> **Units:** $[\mathrm{M\,L^{-2}\,T^{-2}}][\mathrm{L}][\mathrm{L^2}] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** for $0 \lt x \lt a$ the force is negative (towards the origin) and for $x \gt a$ it is positive (away from it): inside the barriers the force pulls towards $O$, outside them it pushes away from $O$ (symmetrically for negative $x$).

> [!derivation] Equation of motion and energy integral
> **Law:** Newton's second law along $\mathbf i$; multiplication by the velocity and chain rule
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.21; Notes.pdf, Eq. 4.26; Notes.pdf, Eq. 4.27
>
> $$\begin{aligned}
> m\,\ddot x\,\mathbf i &= F_x\,\mathbf i + R_y\,\mathbf j + R_z\,\mathbf k \quad &\text{(second law in $\mathcal B_0$)} \\
> m\,\ddot x &= -\frac{dV}{dx}, \qquad R_y = R_z = 0 \quad &\text{(components along $\mathbf i$, $\mathbf j$, $\mathbf k$)} \\
> \dot x\left(m\,\ddot x + \frac{dV}{dx}\right) &= \frac{d}{dt}\left(\frac12 m\dot x^2\right) + \frac{dV}{dx}\frac{dx}{dt} = 0 \quad &\text{(multiplication by $\dot x$; chain rule twice)} \\
> \frac{d}{dt}\left(\frac12 m\dot x^2 + V(x)\right) &= 0 \quad &\text{(the bracket is a first integral)} \\
> \frac12 m\dot x^2 &= E - V(x) \ge 0 \quad &\text{(kinetic energy is non-negative)}
> \end{aligned}$$
>
> $$\boxed{m\,\ddot x = 2c\,x\left(x^2 - a^2\right), \qquad \tfrac12 m\dot x^2 = E - V(x), \qquad V(x) \le E}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$ in the equation of motion; $[\mathrm{M\,L^2\,T^{-2}}]$ in the integral
> **Meaning:** the particle can only be where the potential does not exceed $E$; it stops (turning point) where the two are equal.

> [!derivation] Equilibrium points and their stability
> **Law:** equilibrium where the force vanishes; stable at a minimum of the potential, unstable at a maximum
> **Source:** Notes.pdf, Eq. 4.32; Notes.pdf, Sec. 4.6; [Lecture 2, Slide 22]
>
> $$\begin{aligned}
> \frac{dV}{dx} &= -2c\,x\left(x - a\right)\left(x + a\right) = 0 \iff x = 0,\ a,\ -a \quad &\text{(difference of squares; product equal to zero)} \\
> \frac{d^2V}{dx^2} &= \frac{d}{dx}\left(-2c\,x^3 + 2c\,a^2x\right) = -6c\,x^2 + 2c\,a^2 \quad &\text{(derivative of a polynomial, term by term)} \\
> &= 2c\left(a^2 - 3x^2\right) \quad &\text{(common factor)} \\
> x = 0:\quad V &= -\frac{c}{2}\left(-a^2\right)^2 = -\frac{c\,a^4}{2}, \qquad \frac{d^2V}{dx^2} = 2c\,a^2 \gt 0 \quad &\text{(local minimum: stable)} \\
> x = \pm a:\quad V &= -\frac{c}{2}\cdot 0^2 = 0, \qquad \frac{d^2V}{dx^2} = 2c\left(a^2 - 3a^2\right) = -4c\,a^2 \lt 0 \quad &\text{(local maxima: unstable)}
> \end{aligned}$$
>
> $$\boxed{x = 0:\ \text{stable},\ V = -\tfrac12 c\,a^4; \qquad x = \pm a:\ \text{unstable},\ V = 0}$$
>
> **Units:** $[\mathrm{M\,L^{-2}\,T^{-2}}][\mathrm{L^4}] = [\mathrm{M\,L^2\,T^{-2}}]$ for the values of the potential
> **Meaning:** a well of depth $\tfrac12 c\,a^4$ at the origin between two barriers of zero height at $\pm a$.

> [!derivation] Shape of the potential: parity, inflections and limits
> **Law:** analysis of a function: symmetry, sign of the second derivative, behaviour at infinity
> **Source:** [Lecture 2, Slide 20]
>
> $$\begin{aligned}
> V(-x) &= -\frac{c}{2}\left((-x)^2 - a^2\right)^2 = V(x) \quad &\text{(even function: the sketch is symmetric about $x = 0$)} \\
> V(x) &\le 0 \ \text{for every}\ x \quad &\text{(minus a positive constant times a square)} \\
> \frac{d^2V}{dx^2} &= 0 \iff x = \pm\frac{a}{\sqrt 3} \quad &\text{(inflection points, between the minimum and the maxima)} \\
> V\!\left(\pm\frac{a}{\sqrt3}\right) &= -\frac{c}{2}\left(\frac{a^2}{3} - a^2\right)^2 = -\frac{2}{9}\,c\,a^4 \quad &\text{(height of the inflection points)} \\
> \lim_{x\to\pm\infty} V &= -\frac{c}{2}\lim_{x\to\pm\infty}\left(x^2 - a^2\right)^2 = -\infty \quad &\text{(the square grows without bound)}
> \end{aligned}$$
>
> $$\boxed{V:\ -\infty \nearrow 0\ (x = -a) \searrow -\tfrac12 c\,a^4\ (x = 0) \nearrow 0\ (x = a) \searrow -\infty}$$
>
> **Units:** $[\mathrm{M\,L^2\,T^{-2}}]$
> **Meaning:** the requested sketch: a W turned upside down, a central well bounded by two barrier tops at zero, falling without bound on both sides.

The sketch, with the three energy ranges of the statement drawn as horizontal levels, is the figure below.

![[attachments/EM-SOL/p11-potential.svg]]

> [!derivation] Turning points: roots of the condition that the potential equals the energy
> **Law:** the kinetic energy vanishes where the potential equals the mechanical energy; the allowed region is where it does not exceed it
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28
>
> For negative $E$ the number $s$ of the table is positive and its square is $-2E/c$.
>
> $$\begin{aligned}
> -\frac{c}{2}\left(x^2 - a^2\right)^2 &= E \quad &\text{(turning point)} \\
> \left(x^2 - a^2\right)^2 &= -\frac{2E}{c} \quad &\text{(multiplication by $-2/c$)} \\
> E \gt 0 &\Rightarrow \text{no real root} \quad &\text{(a square cannot be negative)} \\
> E \lt 0:\quad x^2 - a^2 &= \pm s \quad &\text{(square root of both sides)} \\
> x^2 &= a^2 + s \ \ \text{or}\ \ x^2 = a^2 - s \quad &\text{(two candidate values of $x^2$)} \\
> V(x) \le E &\iff \left(x^2 - a^2\right)^2 \ge s^2 \iff \lvert x^2 - a^2\rvert \ge s \quad &\text{(inequality multiplied by $-2/c$, which reverses it)}
> \end{aligned}$$
>
> $$\boxed{\text{allowed region: } x^2 \ge a^2 + s \ \text{ or } \ x^2 \le a^2 - s \qquad (E \lt 0)}$$
>
> **Units:** $[s] = \left([\mathrm{M\,L^2\,T^{-2}}]/[\mathrm{M\,L^{-2}\,T^{-2}}]\right)^{1/2} = [\mathrm{L^2}]$, like $a^2$
> **Meaning:** the outer branch exists for every negative energy; the inner branch needs $a^2 - s$ to be positive, i.e. an energy above the bottom of the well.

### Answers and Checks

> [!derivation] Case (a): energy above the barriers
> **Law:** allowed region and sign of the velocity from the energy integral
> **Source:** Notes.pdf, Eq. 4.27; Notes.pdf, Eq. 4.28
>
> $$\begin{aligned}
> \frac12 m\dot x^2 &= E - V(x) = E + \frac{c}{2}\left(x^2 - a^2\right)^2 \quad &\text{(energy integral)} \\
> &\ge E \gt 0 \quad &\text{(the added square is non-negative)} \\
> \lvert\dot x\rvert &\ge \sqrt{2E/m} \gt 0 \quad &\text{(the velocity never vanishes, so it keeps its sign)}
> \end{aligned}$$
>
> $$\boxed{E \gt 0:\ \text{no turning point; the particle moves to } +\infty \text{ or to } -\infty \text{ according to the sign of its velocity}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ for the bound on the speed
> **Meaning:** the whole axis is allowed; a particle launched towards the origin crosses the well and both barriers without stopping, and its speed grows without bound as it runs away because the potential falls to minus infinity.

> [!derivation] Case (b): energy below the bottom of the well
> **Law:** allowed regions; direction of the force at a turning point
> **Source:** Notes.pdf, Eq. 4.28; Notes.pdf, Eq. 4.16
>
> $$\begin{aligned}
> E \lt -\frac{c\,a^4}{2} &\Rightarrow s^2 = -\frac{2E}{c} \gt a^4 \Rightarrow s \gt a^2 \quad &\text{(the energy range of the statement)} \\
> a^2 - s &\lt 0 \quad &\text{(the inner branch has no real point)} \\
> x^2 &\ge a^2 + s \iff \lvert x\rvert \ge x_{\text{out}} \quad &\text{(only the outer regions are allowed)} \\
> F_x(x_{\text{out}}) &= 2c\,x_{\text{out}}\left(x_{\text{out}}^2 - a^2\right) = 2c\,x_{\text{out}}\,s \gt 0 \quad &\text{(force at the right turning point: outwards)}
> \end{aligned}$$
>
> $$\boxed{E \lt -\tfrac12 c\,a^4:\ \lvert x\rvert \ge x_{\text{out}} = \sqrt{a^2 + \sqrt{2\lvert E\rvert/c}};\ \text{goes to } \pm\infty \text{ directly, or after a reflection at } \pm x_{\text{out}}}$$
>
> **Units:** $[x_{\text{out}}] = ([\mathrm{L^2}] + [\mathrm{L^2}])^{1/2} = [\mathrm{L}]$
> **Meaning:** a particle in the right region moving outwards goes straight to $+\infty$; moving inwards it slows down, stops at $x_{\text{out}}$, is pushed outwards and then goes to $+\infty$ (and symmetrically on the left). It can never reach the well.

> [!derivation] Case (c): energy between the bottom of the well and the barrier tops
> **Law:** allowed regions; direction of the force at the turning points
> **Source:** Notes.pdf, Eq. 4.28; Notes.pdf, Eq. 4.16; [Lecture 2, Slide 20]
>
> $$\begin{aligned}
> -\frac{c\,a^4}{2} \lt E \lt 0 &\Rightarrow 0 \lt s^2 \lt a^4 \Rightarrow 0 \lt s \lt a^2 \quad &\text{(the energy range of the statement)} \\
> 0 \lt x_{\text{in}}^2 &= a^2 - s \lt a^2 \lt a^2 + s = x_{\text{out}}^2 \quad &\text{(four real turning points, ordered)} \\
> \lvert x\rvert &\le x_{\text{in}} \ \ \text{or}\ \ \lvert x\rvert \ge x_{\text{out}} \quad &\text{(allowed region of the previous box)} \\
> F_x(x_{\text{in}}) &= 2c\,x_{\text{in}}\left(x_{\text{in}}^2 - a^2\right) = -2c\,x_{\text{in}}\,s \lt 0 \quad &\text{(force at the inner right turning point: back towards the origin)}
> \end{aligned}$$
>
> $$\boxed{-\tfrac12 c\,a^4 \lt E \lt 0:\ \text{oscillation in } [-x_{\text{in}}, x_{\text{in}}],\ \text{or as in case (b) in } \lvert x\rvert \ge x_{\text{out}}}$$
>
> **Units:** $[\mathrm{L}]$ for both turning radii
> **Meaning:** which motion happens depends on where the particle starts: inside the well it oscillates for ever about the stable point $x = 0$ (the barriers are higher than its energy); outside it goes to infinity directly or after one reflection.

> [!derivation] Limiting energies and small oscillations
> **Law:** behaviour of the turning points at the ends of each range; linearisation about the stable equilibrium
> **Source:** [Lecture 6, Slide 15]; Notes.pdf, Eq. 5.6
>
> Write $\xi$ for a small displacement of the particle from the origin, so that its abscissa is $\xi$ itself.
>
> $$\begin{aligned}
> E \to -\frac{c\,a^4}{2}:\quad s &\to a^2,\quad x_{\text{in}} \to 0,\quad x_{\text{out}} \to \sqrt2\,a \quad &\text{(the well shrinks to the stable point)} \\
> E \to 0^-:\quad s &\to 0,\quad x_{\text{in}} \to a,\quad x_{\text{out}} \to a \quad &\text{(the turning points merge at the barrier tops)} \\
> m\,\ddot\xi &= F_x(0) + \left.\frac{dF_x}{dx}\right|_0\xi = 0 - \left.\frac{d^2V}{dx^2}\right|_0\xi = -2c\,a^2\,\xi \quad &\text{(first-order expansion of the force about $x = 0$)} \\
> \omega_0^2 &= \frac{2c\,a^2}{m} \quad &\text{(harmonic oscillator form)}
> \end{aligned}$$
>
> $$\boxed{\omega_0 = a\sqrt{2c/m}\ \text{for small oscillations about } x = 0}$$
>
> **Units:** $\left([\mathrm{L^2}][\mathrm{M\,L^{-2}\,T^{-2}}]/[\mathrm{M}]\right)^{1/2} = [\mathrm{T^{-1}}]$
> **Meaning:** at the bottom of the well the oscillation becomes harmonic; at the top ($E$ equal to zero) the turning points reach the unstable equilibria, the separatrix between cases (c) and (a).

| Energy range | Turning points | Allowed region | Possible motions |
| :--- | :--- | :--- | :--- |
| (a) $E \gt  0$ | none | the whole axis | towards $+\infty$ or $-\infty$, never stopping |
| (b) $E \lt  -\tfrac12 c a^4$ | $\pm x_{\text{out}}$ | $\lvert x\rvert \ge x_{\text{out}}$ | towards $\pm\infty$ directly, or reflected once at $\pm x_{\text{out}}$ and then to $\pm\infty$ |
| (c) $-\tfrac12 c a^4 \lt  E \lt  0$ | $\pm x_{\text{in}}$, $\pm x_{\text{out}}$ | $\lvert x\rvert \le x_{\text{in}}$ or $\lvert x\rvert \ge x_{\text{out}}$ | oscillation between $-x_{\text{in}}$ and $x_{\text{in}}$; or towards $\pm\infty$ directly or after one reflection |

with $x_{\text{in}}$ and $x_{\text{out}}$ defined in the table of the first section and computed in the turning-point box.

**Check against the official key:** Problems.pdf, p. 72, item 11, is qualitative: (a) the particle can move towards positive or negative infinity; (b) towards positive or negative infinity directly, or reflected towards positive or negative infinity; (c) the same, or oscillating back and forth. The three cases above agree with it. The derivatives of the potential were also checked by finite differences.

> [!example] Interactive simulator
> sim: {"archetype": "oscillator-phase", "title": "Oscillation inside the well of case (c) (Problem 11)", "intro": "Unit values m = 1 kg, c = 1 kg/(m² s²), a = 1 m. The statement gives no initial state: the sample is a release from rest at x0 = 0.3 m, inside the well, so the energy lies between −c a⁴/2 and 0 (case c) and the inner turning point is x0 itself. The archetype draws the linearised oscillation about the stable point x = 0, with ω0 = a √(2c/m) of the solution; the exact motion has the same turning points ±x_in but a longer period. The readouts are the exact energy, turning points, potential and force of the solution. Keep the damping ratio at zero.", "params": {"mode": "free", "wn": 1.41421356, "zeta": 0, "x0": 0.3, "v0": 0, "tmax": 12, "extent": 1.2, "m": 1.0, "c": 1.0, "a": 1.0}, "defaults": {"t": 0, "zeta": 0}, "readouts": [{"label": "ω0 = a √(2c/m), small oscillations about x = 0", "expr": "a*sqrt(2*c/m)", "unit": "rad/s", "digits": 4}, {"label": "Energy E = V(x0) of the release from rest", "expr": "(-c/2*(x0^2 - a^2)^2)", "unit": "J", "digits": 4}, {"label": "Bottom of the well V(0) = −c a⁴/2", "expr": "-c*a^4/2", "unit": "J", "digits": 4}, {"label": "s = √(2|E|/c)", "expr": "sqrt(2*abs((-c/2*(x0^2 - a^2)^2))/c)", "unit": "m²", "digits": 4}, {"label": "Inner turning point x_in = √(a² − s)", "expr": "sqrt(a^2 - sqrt(2*abs((-c/2*(x0^2 - a^2)^2))/c))", "unit": "m", "digits": 4}, {"label": "Outer turning point x_out = √(a² + s)", "expr": "sqrt(a^2 + sqrt(2*abs((-c/2*(x0^2 - a^2)^2))/c))", "unit": "m", "digits": 4}, {"label": "Potential V = −(c/2)(x² − a²)² at the drawn x", "expr": "-c/2*(x^2 - a^2)^2", "unit": "J", "digits": 4}, {"label": "Force F = 2c x (x² − a²) at the drawn x", "expr": "2*c*x*(x^2 - a^2)", "unit": "N", "digits": 4}]}

---

