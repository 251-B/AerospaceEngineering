---
type: problem
subject: Engineering Mechanics
unit: 2
id: prob-12
title: "Problem 12: Conservative Force and Potential III"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 12: Conservative Force and Potential III"
heading_solution: "Problem 12: Conservative Force and Potential III"
tags: [engineering-mechanics, problem, topic-2]
---
# Problem 12: Conservative Force and Potential III

## Statement

A particle moving under a conservative force oscillates between $x_1$ and $x_2$. Show that the period of oscillation is:

$$ \tau = 2\int_{x_1}^{x_2} \sqrt{\frac{m}{2[V(x_2) - V(x)]}}\,dx $$

where $V(x)$ is the potential energy function. In particular, if $V(x) = \frac{1}{2}m\omega_0^2(x^2 - bx^4)$, show that the period for oscillations of amplitude $a$ is:

$$ \tau = \frac{2}{\omega_0}\int_{-a}^a \frac{dx}{\sqrt{a^2 - x^2}\sqrt{1 - b(a^2 + x^2)}} $$

---


## Solution

### Reference Frames, Bases and Coordinates

The particle moves along the axis $Ox$ of an inertial frame under a conservative force, so its mechanical energy is constant and the velocity is a known function of the position. The time between two positions is then a quadrature: this is the method that Notes.pdf, Eq. 4.44 applies to the pendulum and [Lecture 6, Slide 7] to the harmonic oscillator. The second part applies the general formula to an anharmonic potential.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ along the line of motion, right-handed |
| Moving frames | none |
| Coordinate | $x(t)$, abscissa on $Ox$ |
| Potential energy | $V(x)$, any smooth function (first part); $V(x) = \tfrac12 m\omega_0^2\left(x^2 - b\,x^4\right)$ (second part) |
| Turning points | $x_1 \lt  x_2$: the particle oscillates between them; $E = V(x_1) = V(x_2)$ |
| Data | $m$ [kg]; $\omega_0 \gt  0$ [s$^{-1}$]; $b$ [m$^{-2}$]; amplitude $a \gt  0$ [m] |
| Unknown | $\tau$ [s], the period of the oscillation |
| Hypotheses | smooth guide (or free motion) along $Ox$, other forces normal to $\mathbf i$ with resultant $\mathbf R_\perp = R_y\,\mathbf j + R_z\,\mathbf k$; inside the interval the potential is below $E$; the turning points are simple, $V'(x_1) \lt  0 \lt  V'(x_2)$ |
| Constraints | $y = 0$, $z = 0$ (holonomic, bilateral, smooth) |
| Degrees of freedom | 1, the coordinate $x$ |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p12-axis-forces.svg]]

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
> $$\boxed{\mathbf r_0^P = x\,\mathbf i}$$
>
> **Units:** $[\mathrm{L}]$
> **Meaning:** the particle sweeps the segment from $x_1$ to $x_2$ back and forth.

### Kinematics

> [!derivation] Velocity, acceleration and the differential of time
> **Law:** time derivatives of the position vector in $S_0$; product rule; differential of a monotonic function
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(x\,\mathbf i\right) = \dot x\,\mathbf i + x\,\frac{d\mathbf i}{dt} = \dot x\,\mathbf i \quad &\text{(product rule; $\mathbf i$ constant)} \\
> \mathbf a_0^P &= \frac{d}{dt}\left(\dot x\,\mathbf i\right) = \ddot x\,\mathbf i \quad &\text{(product rule; $\mathbf i$ constant)} \\
> dx &= \dot x\,dt \iff dt = \frac{dx}{\dot x} \quad &\text{(differential of $x(t)$, valid while $\dot x \neq 0$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = \dot x\,\mathbf i, \qquad \mathbf a_0^P = \ddot x\,\mathbf i, \qquad dt = \frac{dx}{\dot x}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$ and $[\mathrm{L}]/[\mathrm{L\,T^{-1}}] = [\mathrm{T}]$
> **Meaning:** while the particle moves in one sense, $x$ can be used instead of $t$ as the variable of integration.

### Forces and Equations of Motion

The force along $\mathbf i$ is the conservative one; the normal forces balance (figure above; Notes.pdf, Eq. 4.5). $S_0$ is inertial: no inertia forces.

> [!derivation] Equation of motion and energy integral
> **Law:** Newton's second law in $\mathcal B_0$; multiplication by the velocity and chain rule
> **Source:** Notes.pdf, Eq. 4.21; Notes.pdf, Eq. 4.22; Notes.pdf, Eq. 4.26; Notes.pdf, Eq. 4.27
>
> $$\begin{aligned}
> m\,\ddot x\,\mathbf i &= -\frac{dV}{dx}\,\mathbf i + R_y\,\mathbf j + R_z\,\mathbf k \quad &\text{(second law in $\mathcal B_0$, force from the potential)} \\
> m\,\ddot x &= -\frac{dV}{dx},\quad R_y = R_z = 0 \quad &\text{(components along $\mathbf i$, $\mathbf j$ and $\mathbf k$)} \\
> \frac{d}{dt}\left(\frac12 m\dot x^2 + V(x)\right) &= m\dot x\ddot x + \frac{dV}{dx}\dot x = \dot x\left(m\ddot x + \frac{dV}{dx}\right) = 0 \quad &\text{(chain rule on both terms)} \\
> \frac12 m\dot x^2 + V(x) &= E = V(x_2) \quad &\text{(constant; at the turning point $x_2$ the velocity is zero)} \\
> \dot x^2 &= \frac{2}{m}\left[V(x_2) - V(x)\right] \quad &\text{(solved for the square of the velocity)}
> \end{aligned}$$
>
> $$\boxed{\lvert\dot x\rvert = \sqrt{\frac{2\left[V(x_2) - V(x)\right]}{m}}}$$
>
> **Units:** $\left([\mathrm{M\,L^2\,T^{-2}}]/[\mathrm{M}]\right)^{1/2} = [\mathrm{L\,T^{-1}}]$
> **Meaning:** the speed is a known function of the position; only its sign is not given by the energy.

> [!derivation] Sign of the velocity on each leg of the oscillation
> **Law:** continuity of the velocity; force at a turning point
> **Source:** Notes.pdf, Eq. 4.28; Notes.pdf, Eq. 4.16
>
> Strictly between the turning points the potential is below $E$, so the speed is positive there and the velocity, being continuous, cannot change sign there.
>
> $$\begin{aligned}
> F_x(x_1) &= -V'(x_1) \gt 0 \quad &\text{(at the left turning point the force points to $+\mathbf i$)} \\
> x_1 \to x_2:\quad \dot x &= +\sqrt{2\left[V(x_2) - V(x)\right]/m} \quad &\text{(outward leg)} \\
> F_x(x_2) &= -V'(x_2) \lt 0 \quad &\text{(at the right turning point the force points to $-\mathbf i$)} \\
> x_2 \to x_1:\quad \dot x &= -\sqrt{2\left[V(x_2) - V(x)\right]/m} \quad &\text{(return leg)}
> \end{aligned}$$
>
> $$\boxed{\dot x \gt 0 \text{ from } x_1 \text{ to } x_2, \qquad \dot x \lt 0 \text{ from } x_2 \text{ back to } x_1}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$
> **Meaning:** on each leg $x(t)$ is strictly monotonic, so the change of variable from $t$ to $x$ of the kinematics is valid on each leg separately.

### Answers and Checks

> [!derivation] Duration of the outward leg
> **Law:** change of the variable of integration from $t$ to $x$; Barrow's rule
> **Source:** Notes.pdf, Eq. 4.44; [Lecture 6, Slide 7]
>
> The particle leaves $x_1$ at the instant $t_A$ and reaches $x_2$ at $t_B$.
>
> $$\begin{aligned}
> t_B - t_A &= \int_{t_A}^{t_B} dt \quad &\text{(Barrow's rule: antiderivative $t$)} \\
> &= \int_{x_1}^{x_2}\frac{dx}{\dot x} \quad &\text{(change of variable, $x(t_A) = x_1$, $x(t_B) = x_2$)} \\
> &= \int_{x_1}^{x_2}\frac{dx}{\sqrt{2\left[V(x_2) - V(x)\right]/m}} \quad &\text{(positive root on this leg)} \\
> &= \int_{x_1}^{x_2}\sqrt{\frac{m}{2\left[V(x_2) - V(x)\right]}}\,dx \quad &\text{(the reciprocal of a square root is the square root of the reciprocal)}
> \end{aligned}$$
>
> $$\boxed{t_B - t_A = \int_{x_1}^{x_2}\sqrt{\frac{m}{2\left[V(x_2) - V(x)\right]}}\,dx}$$
>
> **Units:** $[\mathrm{M}/(\mathrm{M\,L^2\,T^{-2}})]^{1/2}[\mathrm{L}] = [\mathrm{L^{-1}\,T}][\mathrm{L}] = [\mathrm{T}]$
> **Meaning:** each element of length is crossed in the time length over speed; summing them gives the duration of the leg.

> [!derivation] Duration of the return leg
> **Law:** change of variable with the negative root; reversal of the limits of a definite integral
> **Source:** Notes.pdf, Eq. 4.44
>
> The particle leaves $x_2$ at $t_B$ and is back at $x_1$ at $t_C$.
>
> $$\begin{aligned}
> t_C - t_B &= \int_{x_2}^{x_1}\frac{dx}{\dot x} \quad &\text{(change of variable, $x(t_B) = x_2$, $x(t_C) = x_1$)} \\
> &= \int_{x_2}^{x_1}\frac{dx}{-\sqrt{2\left[V(x_2) - V(x)\right]/m}} \quad &\text{(negative root on this leg)} \\
> &= \int_{x_1}^{x_2}\frac{dx}{\sqrt{2\left[V(x_2) - V(x)\right]/m}} \quad &\text{(reversing the limits changes the sign)}
> \end{aligned}$$
>
> $$\boxed{t_C - t_B = t_B - t_A}$$
>
> **Units:** $[\mathrm{T}]$
> **Meaning:** the way back takes as long as the way out: at every point the speed is the same on both legs, only the sense is opposite.

> [!derivation] Period of the oscillation
> **Law:** periodicity of the motion; sum of the two legs
> **Source:** Notes.pdf, Eq. 4.44; [Lecture 6, Slide 7]
>
> At $t_C$ the particle is again at $x_1$ with zero velocity, the same state as at $t_A$; the equation of motion is of second order, so the same state is followed by the same motion and the time $t_C - t_A$ is the period.
>
> $$\begin{aligned}
> \tau &= t_C - t_A = \left(t_C - t_B\right) + \left(t_B - t_A\right) \quad &\text{(the period is the sum of the two legs)} \\
> &= 2\left(t_B - t_A\right) \quad &\text{(the two legs last the same)} \\
> &= 2\int_{x_1}^{x_2}\sqrt{\frac{m}{2\left[V(x_2) - V(x)\right]}}\,dx \quad &\text{(duration of the outward leg)}
> \end{aligned}$$
>
> $$\boxed{\tau = 2\int_{x_1}^{x_2}\sqrt{\frac{m}{2\left[V(x_2) - V(x)\right]}}\,dx}$$
>
> **Units:** $[\mathrm{T}]$
> **Meaning:** the first formula of the statement is proved; it holds for any potential with two simple turning points.

> [!derivation] The integral converges at the turning points
> **Law:** first-order expansion of the potential at a simple turning point; Barrow's rule for the improper integral
> **Source:** Notes.pdf, Eq. 4.27
>
> The integrand is unbounded at $x_2$, where the bracket vanishes. Write $\delta$ for a small positive length and $k_2$ for the positive slope $V'(x_2)$.
>
> $$\begin{aligned}
> V(x_2) - V(x) &\approx k_2\left(x_2 - x\right) \quad &\text{(first-order expansion about $x_2$)} \\
> \sqrt{\frac{m}{2\left[V(x_2) - V(x)\right]}} &\approx \sqrt{\frac{m}{2k_2}}\left(x_2 - x\right)^{-1/2} \quad &\text{(integrand near $x_2$)} \\
> \int_{x_2 - \delta}^{x_2}\left(x_2 - x\right)^{-1/2}dx &= \left[-2\left(x_2 - x\right)^{1/2}\right]_{x_2 - \delta}^{x_2} \quad &\text{(antiderivative; check: its derivative is the integrand)} \\
> &= -2\cdot 0 - \left(-2\sqrt\delta\right) = 2\sqrt\delta \quad &\text{(Barrow's rule)}
> \end{aligned}$$
>
> $$\boxed{\text{the period integral is finite at a simple turning point}}$$
>
> **Units:** $[\mathrm{L}]^{1/2}$ for the last integral, times $[\mathrm{M}/(\mathrm{M\,L\,T^{-2}})]^{1/2} = [\mathrm{L^{-1/2}\,T}]$ gives $[\mathrm{T}]$
> **Meaning:** although the particle stops at the turning points, it spends only a finite time near them; the same holds at $x_1$.

> [!derivation] Anharmonic potential: turning points of amplitude a
> **Law:** symmetry of the potential; turning points where the potential equals the energy
> **Source:** Notes.pdf, Eq. 4.28; Problems.pdf, p. 9
>
> $$\begin{aligned}
> V(-x) &= \frac12 m\omega_0^2\left((-x)^2 - b(-x)^4\right) = V(x) \quad &\text{(even potential)} \\
> x_2 &= a, \qquad x_1 = -a, \qquad V(x_1) = V(x_2) \quad &\text{(oscillation of amplitude $a$, symmetric about $O$)} \\
> V'(x) &= \frac12 m\omega_0^2\left(2x - 4b\,x^3\right) = m\omega_0^2\,x\left(1 - 2b\,x^2\right) \quad &\text{(derivative term by term)} \\
> V'(a) &= m\omega_0^2\,a\left(1 - 2b\,a^2\right) \gt 0 \iff b\,a^2 \lt \frac12 \quad &\text{(the turning point $a$ is simple when this holds)}
> \end{aligned}$$
>
> $$\boxed{x_1 = -a,\quad x_2 = a,\qquad 2b\,a^2 \lt 1}$$
>
> **Units:** $[b\,a^2] = [\mathrm{L^{-2}}][\mathrm{L^2}] = [1]$
> **Meaning:** for $b$ positive the potential has two maxima at $x^2$ equal to $1/(2b)$; only amplitudes below them give an oscillation. For $b$ zero or negative every amplitude does.

> [!derivation] Anharmonic potential: the period
> **Law:** the period formula of the first part; factorisation of a difference of fourth powers
> **Source:** Notes.pdf, Eq. 4.44; Problems.pdf, p. 9
>
> $$\begin{aligned}
> V(a) - V(x) &= \frac12 m\omega_0^2\left[\left(a^2 - x^2\right) - b\left(a^4 - x^4\right)\right] \quad &\text{(difference of the two values, grouped by powers)} \\
> a^4 - x^4 &= \left(a^2 - x^2\right)\left(a^2 + x^2\right) \quad &\text{(difference of squares)} \\
> V(a) - V(x) &= \frac12 m\omega_0^2\left(a^2 - x^2\right)\left[1 - b\left(a^2 + x^2\right)\right] \quad &\text{(common factor $a^2 - x^2$)} \\
> \frac{m}{2\left[V(a) - V(x)\right]} &= \frac{m}{m\omega_0^2\left(a^2 - x^2\right)\left[1 - b\left(a^2 + x^2\right)\right]} = \frac{1}{\omega_0^2\left(a^2 - x^2\right)\left[1 - b\left(a^2 + x^2\right)\right]} \quad &\text{(the mass cancels)} \\
> \sqrt{\frac{m}{2\left[V(a) - V(x)\right]}} &= \frac{1}{\omega_0\sqrt{a^2 - x^2}\,\sqrt{1 - b\left(a^2 + x^2\right)}} \quad &\text{(both brackets positive for $\lvert x\rvert \lt a$: for $b \gt 0$, $b(a^2+x^2) \lt 2ba^2 \lt 1$; for $b \le 0$ the bracket is at least 1)} \\
> \tau &= 2\int_{-a}^{a}\frac{dx}{\omega_0\sqrt{a^2 - x^2}\,\sqrt{1 - b\left(a^2 + x^2\right)}} \quad &\text{(period formula with $x_1 = -a$, $x_2 = a$)}
> \end{aligned}$$
>
> $$\boxed{\tau = \frac{2}{\omega_0}\int_{-a}^{a}\frac{dx}{\sqrt{a^2 - x^2}\,\sqrt{1 - b\left(a^2 + x^2\right)}}}$$
>
> **Units:** $[\mathrm{T}]$: the integral is a length over a length, dimensionless, and $1/\omega_0$ is a time
> **Meaning:** the second formula of the statement is proved; the factor with $b$ measures how far the oscillation is from harmonic.

![[attachments/EM-SOL/p12-potential.svg]]

> [!derivation] Harmonic limit: the period does not depend on the amplitude
> **Law:** trigonometric substitution in a definite integral; Barrow's rule
> **Source:** [Lecture 6, Slide 7]; Notes.pdf, Eq. 5.13
>
> For $b$ equal to zero the potential is that of the harmonic oscillator with stiffness $m\omega_0^2$. Substitute $x = a\sin\varphi$: when $x$ runs from $-a$ to $a$, $\varphi$ runs from $-\pi/2$ to $\pi/2$, where $\cos\varphi$ is not negative.
>
> $$\begin{aligned}
> dx &= a\cos\varphi\,d\varphi \quad &\text{(differential of the substitution)} \\
> \sqrt{a^2 - x^2} &= \sqrt{a^2\left(1 - \sin^2\varphi\right)} = a\cos\varphi \quad &\text{(Pythagorean identity; $\cos\varphi \ge 0$ on the interval)} \\
> \int_{-a}^{a}\frac{dx}{\sqrt{a^2 - x^2}} &= \int_{-\pi/2}^{\pi/2}\frac{a\cos\varphi\,d\varphi}{a\cos\varphi} = \int_{-\pi/2}^{\pi/2}d\varphi \quad &\text{(substitution with the new limits)} \\
> &= \left[\varphi\right]_{-\pi/2}^{\pi/2} = \frac{\pi}{2} - \left(-\frac{\pi}{2}\right) = \pi \quad &\text{(Barrow's rule)} \\
> \tau &= \frac{2}{\omega_0}\,\pi \quad &\text{(the second formula with $b$ equal to zero)}
> \end{aligned}$$
>
> $$\boxed{b = 0:\quad \tau = \frac{2\pi}{\omega_0}}$$
>
> **Units:** $[\mathrm{T}]$
> **Meaning:** the result of the course for the harmonic oscillator (isochronous: independent of $a$) is recovered.

> [!derivation] Effect of the amplitude: first-order correction
> **Law:** same substitution in the exact integral; first-order expansion of a power for small anharmonicity; Barrow's rule
> **Source:** Notes.pdf, Eq. 4.44; [Lecture 6, Slide 7]
>
> With the same substitution, $a^2 + x^2$ becomes $a^2(1 + \sin^2\varphi)$. Write $\epsilon$ for $b\,a^2(1 + \sin^2\varphi)$, small when $b\,a^2$ is small.
>
> $$\begin{aligned}
> \tau &= \frac{2}{\omega_0}\int_{-\pi/2}^{\pi/2}\frac{d\varphi}{\sqrt{1 - b\,a^2\left(1 + \sin^2\varphi\right)}} \quad &\text{(exact; the factor $a\cos\varphi$ cancels as before)} \\
> \left(1 - \epsilon\right)^{-1/2} &\approx 1 + \frac{\epsilon}{2} \quad &\text{(first-order expansion, derivative of the power at $\epsilon = 0$ equal to $1/2$)} \\
> \int\cos 2\varphi\,d\varphi &= \frac12\int\cos u\,du = \frac{\sin 2\varphi}{2} \quad &\text{(substitution $u = 2\varphi$, $du = 2\,d\varphi$)} \\
> \int_{-\pi/2}^{\pi/2}\sin^2\varphi\,d\varphi &= \left[\frac{\varphi}{2} - \frac{\sin 2\varphi}{4}\right]_{-\pi/2}^{\pi/2} = \left(\frac{\pi}{4} - 0\right) - \left(-\frac{\pi}{4} - 0\right) = \frac{\pi}{2} \quad &\text{(antiderivative from $\sin^2\varphi = (1 - \cos 2\varphi)/2$; Barrow's rule)} \\
> \tau &\approx \frac{2}{\omega_0}\left[\pi + \frac{b\,a^2}{2}\left(\pi + \frac{\pi}{2}\right)\right] \quad &\text{(term by term, with $\int d\varphi = \pi$)} \\
> &= \frac{2\pi}{\omega_0}\left(1 + \frac{3}{4}\,b\,a^2\right) \quad &\text{(common factor $\pi$)}
> \end{aligned}$$
>
> $$\boxed{\tau \approx \frac{2\pi}{\omega_0}\left(1 + \frac34\,b\,a^2\right)\quad (b\,a^2 \ll 1)}$$
>
> **Units:** $[b\,a^2] = [1]$, so $[\tau] = [\mathrm{T}]$
> **Meaning:** for $b$ positive (a softening force, weaker than the linear one far from $O$) the period grows with the amplitude and tends to infinity as $2b\,a^2$ tends to 1, where the turning points reach the maxima of the potential; for $b$ negative (hardening) it decreases.

| Part of the statement | Answer |
| :--- | :--- |
| Period for oscillation between $x_1$ and $x_2$ | $\tau = 2\int_{x_1}^{x_2}\sqrt{m/(2[V(x_2) - V(x)])}\,dx$, proved from the energy integral and the two legs |
| Period for $V = \tfrac12 m\omega_0^2(x^2 - b x^4)$, amplitude $a$ | $\tau = \dfrac{2}{\omega_0}\int_{-a}^{a}\dfrac{dx}{\sqrt{a^2 - x^2}\sqrt{1 - b(a^2 + x^2)}}$, valid for $2ba^2 \lt  1$ |
| Checks | $b = 0$ gives $2\pi/\omega_0$; small $ba^2$ gives $\tfrac{2\pi}{\omega_0}(1 + \tfrac34 ba^2)$ |

**Check against the official key:** Problems.pdf, p. 72, item 12, gives only the hint to separate variables (the two formulas to prove are in the statement), which is the method used above. Independent numerical check with unit values of $\omega_0$ (1 s$^{-1}$) and $b$ (1 m$^{-2}$): the period from the integral of the second formula (Simpson rule in the variable $\varphi$) and the period measured on a Runge-Kutta integration of the equation of motion agree to four decimals, and the first-order estimate is close only for small amplitudes.

| Amplitude $a$ [m] | Integral formula [s] | Integration of the equation of motion [s] | First-order estimate [s] |
| :--- | :--- | :--- | :--- |
| 0.1 | 6.3309 | 6.3309 | 6.3303 |
| 0.3 | 6.7592 | 6.7592 | 6.7073 |
| 0.5 | 8.0086 | 8.0086 | 7.4613 |
| 0.6 | 9.5549 | 9.5549 | 7.9796 |

> [!example] Interactive simulator
> sim: {"archetype": "oscillator-phase", "title": "Oscillation of amplitude a in the anharmonic potential (Problem 12)", "intro": "Unit values ω0 = 1 rad/s, b = 1 m⁻², m = 1 kg and the sample amplitude a = 0.5 m (a row of the table of the solution). The default is the turning point x = a at t = 0. The archetype draws the harmonic oscillation (b equal to zero), of period 2π/ω0; the readouts compare it with the first-order estimate and with the period of the exact integral of the solution, evaluated with Simpson's rule in the variable φ (12 intervals on each half). Keep the damping ratio at zero.", "params": {"mode": "free", "wn": 1.0, "zeta": 0, "x0": 0.5, "v0": 0, "tmax": 20, "extent": 0.8, "b": 1.0, "a": 0.5, "m": 1}, "defaults": {"t": 0, "zeta": 0}, "readouts": [{"label": "Oscillation condition 2 b a² (below 1)", "expr": "2*b*a^2", "unit": "", "digits": 3}, {"label": "Harmonic period 2π/ω0 (b = 0)", "expr": "2*pi/wn", "unit": "s", "digits": 4}, {"label": "First-order period (2π/ω0)(1 + 3 b a²/4)", "expr": "2*pi/wn*(1 + 0.75*b*a^2)", "unit": "s", "digits": 4}, {"label": "Period of the exact integral (Simpson rule in φ)", "expr": "(2/wn)*2*(0.130899693900/3)*(1/sqrt(1 - b*a^2*(1 + 0.000000000000)) + 4/sqrt(1 - b*a^2*(1 + 0.017037086855)) + 2/sqrt(1 - b*a^2*(1 + 0.066987298108)) + 4/sqrt(1 - b*a^2*(1 + 0.146446609407)) + 2/sqrt(1 - b*a^2*(1 + 0.250000000000)) + 4/sqrt(1 - b*a^2*(1 + 0.370590477449)) + 2/sqrt(1 - b*a^2*(1 + 0.500000000000)) + 4/sqrt(1 - b*a^2*(1 + 0.629409522551)) + 2/sqrt(1 - b*a^2*(1 + 0.750000000000)) + 4/sqrt(1 - b*a^2*(1 + 0.853553390593)) + 2/sqrt(1 - b*a^2*(1 + 0.933012701892)) + 4/sqrt(1 - b*a^2*(1 + 0.982962913145)) + 1/sqrt(1 - b*a^2*(1 + 1.000000000000)))", "unit": "s", "digits": 4}, {"label": "Potential V = (1/2) m ω0² (x² − b x⁴) at the drawn x", "expr": "0.5*m*wn^2*(x^2 - b*x^4)", "unit": "J", "digits": 4}]}

---

