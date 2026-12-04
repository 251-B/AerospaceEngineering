---
type: problem
subject: Engineering Mechanics
unit: 2
id: prob-46
title: "Problem 46: Bumpy Taxiway"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 46: Bumpy Taxiway"
heading_solution: "Problem 46: Bumpy Taxiway"
tags: [engineering-mechanics, problem, topic-2]
---
# Problem 46: Bumpy Taxiway

## Statement

An airplane is taxiing over a bumpy runway of vertical profile $y_1 = \sin(x)$ with a horizontal velocity $c$. The vertical motion of the airplane can be modeled as that of a heavy particle $P$ of mass $m$ supported on a landing gear of nominal length $L$ when unloaded. Consider that the landing gear has stiffness constant $k$ and negligible damping.

![[attachments/EM/T2-P46-figure.png]]
*Figure: Mass m on a spring k whose lower end follows the bumpy runway profile y1 = sin x Source: Problems.pdf, p. 31.*

* **(a)** At what taxiing speed is the system in resonance with the bumpy road?
* **(b)** Find the expression of the amplitude of the airplane oscillations when the taxiing velocity $c$ is very high. Hint: the expression depends on $c$.
* **(c)** Consider now that the landing gear has damping constant $\lambda$. How does the results above change? Consider the underdamped, critical, and overdamped cases. What value of $\lambda$ would you choose for this application and why? If the mass of the aircraft changes (e.g. more or less payload), does this affect your conclusion?


## Solution

### Reference Frames, Bases and Coordinates

The airplane is modelled as a heavy particle $P$ of mass $m$ carried by a landing gear: a spring of stiffness $k$ and natural length $L$ (and, in part (c), a damper of constant $\lambda$) whose lower end rolls on the runway. The airplane advances at the constant horizontal speed $c$, so the lower end of the gear follows the profile of the runway and moves up and down in time: the vertical motion of $P$ is that of an oscillator excited through its base. The tools are those of chapters 4 and 5 of Notes.pdf and of Lecture 6 (Problems.pdf, p. 31).

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{O;\ \mathcal B_0\}$ attached to the runway, $O$ on the mean level of the profile, below the position of the wheel at $t = 0$ (Notes.pdf, Eq. 2.1) |
| Fixed basis | $\mathcal B_0 = \{\mathbf i, \mathbf j, \mathbf k\}$: $\mathbf i$ horizontal along the runway in the sense of taxiing, $\mathbf j$ vertical upward, $\mathbf k = \mathbf i\times\mathbf j$ out of the paper (⊙) in the figure |
| Moving frames | none |
| Points | $P$ the airplane; $B$ the lower end of the gear, in contact with the runway |
| Coordinates | $x_P = c\,t$ (prescribed horizontal motion); $y(t)$ height of $P$, the unknown; $y_b(t)$ height of $B$ |
| Profile | $y_1 = h\sin(\kappa x)$ with $h = 1$ m and $\kappa = 1$ rad/m: the statement writes $\sin x$ with lengths in metres, and the two symbols only keep the units visible |
| Data | $m$ [kg]; $k$ [N/m]; $L$ [m]; $c$ [m/s]; $\lambda$ [N s/m] (part c); $g$ [m s$^{-2}$] |
| Derived data | $\Omega = \kappa c$ [rad/s], angular frequency of the excitation; $\omega_0 = \sqrt{k/m}$ [rad/s]; $\gamma = \lambda/(2m)$ [s$^{-1}$] (Notes.pdf, Eq. 5.23) |
| Hypotheses | the wheel is a point that never leaves the runway (the unilateral contact is assumed active); the gear stays vertical, below $P$; the spring and the damper are linear; the gear (spring, damper and wheel) is massless, so the force it exerts on $P$ equals the contact force at $B$; the horizontal speed is constant: the net horizontal force $F_x\,\mathbf i$ (engine thrust, which acts on the airframe, minus the rolling resistance transmitted by the gear) vanishes; gravity acts on $P$ |
| Constraints | $x_P = c\,t$ (prescribed, rheonomic); $z_P = 0$; $B$ on the profile under $P$ |
| Degrees of freedom | 1, the height $y$ |

![[attachments/EM-SOL/p46-taxiway-plane.svg]]

### Change of Basis and Position Vector

> [!derivation] The only basis and its change of basis matrix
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
> **Meaning:** no rotation is involved; the unit vectors of $\mathcal B_0$ are constant in $S_0$.

> [!derivation] Position vectors of the airplane and of the wheel; length of the gear
> **Law:** position vector in Cartesian components; composition of a function of the abscissa with the prescribed motion
> **Source:** Notes.pdf, Eq. 2.2; Notes.pdf, Eq. 2.5; Problems.pdf, p. 31
>
> $$\begin{aligned}
> \mathbf r_0^P &= x_P\,\mathbf i + y\,\mathbf j = c\,t\,\mathbf i + y\,\mathbf j \quad &\text{(prescribed abscissa, unknown height)} \\
> \mathbf r_0^B &= c\,t\,\mathbf i + y_b\,\mathbf j, \quad y_b(t) = h\sin\left(\kappa\,x_P(t)\right) = h\sin\left(\kappa c\,t\right) = h\sin\Omega t \quad &\text{($B$ on the profile, vertically below $P$)} \\
> \overrightarrow{BP} &= \mathbf r_0^P - \mathbf r_0^B = \left(y - y_b\right)\mathbf j \quad &\text{(difference of the two position vectors)} \\
> \ell_s &= \left|\overrightarrow{BP}\right| = y - y_b \quad &\text{($P$ above $B$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^P = c\,t\,\mathbf i + y\,\mathbf j, \qquad y_b = h\sin\Omega t, \qquad \ell_s = y - h\sin\Omega t}$$
>
> **Units:** $[\mathrm{L}]$ for the position vectors, $y$, $y_b$, $h$ and $\ell_s$; $[\kappa c\,t] = [\mathrm{L^{-1}}][\mathrm{L\,T^{-1}}][\mathrm{T}] = [1]$; $[\Omega] = [\mathrm{T^{-1}}]$
> **Meaning:** the wheel rises and falls with the bumps at the angular frequency $\Omega$, which grows with the taxiing speed; the gear is compressed when its length is below $L$.

### Kinematics

> [!derivation] Velocities and accelerations
> **Law:** velocity and acceleration as time derivatives in $S_0$; chain rule
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 2.7
>
> $$\begin{aligned}
> \mathbf v_0^P &= \frac{d}{dt}\left(c\,t\,\mathbf i + y\,\mathbf j\right) = c\,\mathbf i + \dot y\,\mathbf j \quad &\text{(constant $c$ and constant unit vectors)} \\
> \mathbf a_0^P &= \ddot y\,\mathbf j \quad &\text{(derivative once more)} \\
> \dot y_b &= h\cos\left(\Omega t\right)\frac{d}{dt}\left(\Omega t\right) = h\,\Omega\cos\Omega t \quad &\text{(chain rule)} \\
> \dot\ell_s &= \dot y - \dot y_b = \dot y - h\,\Omega\cos\Omega t \quad &\text{(rate of the length of the gear)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_0^P = c\,\mathbf i + \dot y\,\mathbf j, \qquad \mathbf a_0^P = \ddot y\,\mathbf j, \qquad \dot y_b = h\,\Omega\cos\Omega t}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ for $\mathbf v_0^P$, $c$, $\dot y$, $\dot y_b$ and $\dot\ell_s$; $[\mathrm{L\,T^{-2}}]$ for $\mathbf a_0^P$
> **Meaning:** the horizontal motion is uniform, so all the acceleration is vertical; the wheel moves vertically faster when the airplane taxies faster.

### Forces and Equations of Motion

The free-body diagram of $P$ shows the weight, the force of the spring and the force of the damper (both along the gear), and the net horizontal force (engine thrust, acting on the airframe, minus the rolling resistance transmitted by the gear). $S_0$ is inertial, so no inertia force acts.

![[attachments/EM-SOL/p46-fbd.svg]]

> [!derivation] Forces on the airplane
> **Law:** linear spring and linear damper along the gear; weight
> **Source:** Notes.pdf, Eq. 5.19; [Lecture 6, Slide 5]
>
> The spring pushes $P$ up when it is compressed (length below $L$) and pulls it down when it is stretched; the damper opposes the rate of change of the length of the gear.
>
> $$\begin{aligned}
> \mathbf F_g &= -m g\,\mathbf j \quad &\text{(weight)} \\
> \mathbf F_k &= -k\left(\ell_s - L\right)\mathbf j = -k\left(y - y_b - L\right)\mathbf j \quad &\text{(spring: minus the stiffness times the elongation)} \\
> \mathbf F_\lambda &= -\lambda\,\dot\ell_s\,\mathbf j = -\lambda\left(\dot y - \dot y_b\right)\mathbf j \quad &\text{(damper: minus its constant times the rate of elongation)} \\
> \mathbf F_x &= F_x\,\mathbf i \quad &\text{(net horizontal force: engine thrust minus the rolling resistance transmitted by the gear, unknown)}
> \end{aligned}$$
>
> $$\boxed{\mathbf F_g = -m g\,\mathbf j, \quad \mathbf F_k = -k\left(y - y_b - L\right)\mathbf j, \quad \mathbf F_\lambda = -\lambda\left(\dot y - \dot y_b\right)\mathbf j, \quad \mathbf F_x = F_x\,\mathbf i}$$
>
> **Units:** $[\mathrm{M\,L\,T^{-2}}]$ for every force: $[k][\mathrm{L}] = [\mathrm{M\,T^{-2}}][\mathrm{L}]$, $[\lambda][\mathrm{L\,T^{-1}}] = [\mathrm{M\,T^{-1}}][\mathrm{L\,T^{-1}}]$
> **Meaning:** the road acts on the airplane only through the gear: through the spring by the position of the wheel and through the damper by its vertical speed.

> [!derivation] Newton's second law and the equation about the static equilibrium
> **Law:** Newton's second law in an inertial frame; projection on $\mathcal B_0$; change of variable to the static equilibrium
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 4.5; Notes.pdf, Eq. 5.32
>
> $$\begin{aligned}
> m\,\mathbf a_0^P &= \mathbf F_g + \mathbf F_k + \mathbf F_\lambda + \mathbf F_x \quad &\text{(second law with every force)} \\
> \mathbf i:\quad 0 &= F_x \quad &\text{(dot product with $\mathbf i$: no horizontal acceleration)} \\
> \mathbf j:\quad m\ddot y &= -m g - k\left(y - y_b - L\right) - \lambda\left(\dot y - \dot y_b\right) \quad &\text{(dot product with $\mathbf j$)} \\
> y_e &= L - \frac{m g}{k} \quad &\text{(static equilibrium on flat ground: $0 = -m g - k(y_e - L)$)} \\
> y &= y_e + z, \quad \dot y = \dot z, \quad \ddot y = \ddot z \quad &\text{(new unknown $z$; $y_e$ is constant)} \\
> m\ddot z + \lambda\dot z + k z &= k\,y_b + \lambda\,\dot y_b \quad &\text{(substitution: the weight and $k(y_e - L)$ cancel)} \\
> \ddot z + 2\gamma\dot z + \omega_0^2 z &= \omega_0^2 h\sin\Omega t + 2\gamma h\,\Omega\cos\Omega t \quad &\text{(division by $m$; $k/m = \omega_0^2$, $\lambda/m = 2\gamma$)}
> \end{aligned}$$
>
> $$\boxed{\ddot z + 2\gamma\dot z + \omega_0^2 z = \omega_0^2 h\sin\Omega t + 2\gamma h\,\Omega\cos\Omega t, \qquad y = L - \frac{m g}{k} + z, \qquad F_x = 0}$$
>
> **Units:** $[\mathrm{L\,T^{-2}}]$ for every term of the scalar equation ($[\gamma] = [\Omega] = [\omega_0] = [\mathrm{T^{-1}}]$, $[h] = [\mathrm{L}]$); $[y_e] = [\mathrm{L}]$; $[F_x] = [\mathrm{M\,L\,T^{-2}}]$
> **Meaning:** about its static position the airplane is a damped harmonic oscillator forced at the frequency of the bumps; the weight only lowers the equilibrium by the static deflection $mg/k$.

### Answers and Checks

#### (a) Resonance without damping

> [!derivation] Forced response without damping
> **Law:** particular solution of the forced oscillator by undetermined coefficients
> **Source:** Notes.pdf, Sec. 5.4; [Lecture 6, Slide 3]; [Lecture 6, Slide 11]
>
> With the damping negligible the equation is the undamped one, and the general solution is the free oscillation at $\omega_0$ plus a particular solution at the frequency of the forcing.
>
> $$\begin{aligned}
> \ddot z + \omega_0^2 z &= \omega_0^2 h\sin\Omega t \quad &\text{(equation with $\gamma = 0$)} \\
> z_p &= A\sin\Omega t, \quad \dot z_p = A\Omega\cos\Omega t, \quad \ddot z_p = -A\Omega^2\sin\Omega t \quad &\text{(trial function; chain rule twice)} \\
> \left(\omega_0^2 - \Omega^2\right)A\sin\Omega t &= \omega_0^2 h\sin\Omega t \quad &\text{(substitution)} \\
> A &= \frac{\omega_0^2 h}{\omega_0^2 - \Omega^2} \quad &\text{(coefficients equated, $\Omega \neq \omega_0$)} \\
> z &= C_1\cos\omega_0 t + C_2\sin\omega_0 t + A\sin\Omega t \quad &\text{(free plus forced oscillation)}
> \end{aligned}$$
>
> $$\boxed{z_p = \frac{\omega_0^2 h}{\omega_0^2 - \Omega^2}\sin\Omega t, \qquad \Omega = \kappa c}$$
>
> **Units:** $[A] = [\mathrm{T^{-2}}][\mathrm{L}]/[\mathrm{T^{-2}}] = [\mathrm{L}]$; $C_1$, $C_2$ and $z$ in $[\mathrm{L}]$
> **Meaning:** the forced amplitude grows without limit as the frequency of the bumps approaches the natural frequency of the airplane on its gear.

> [!derivation] Resonant taxiing speed
> **Law:** resonance: the forcing frequency equals the natural frequency; particular solution with a factor $t$
> **Source:** Notes.pdf, Sec. 5.4; [Lecture 6, Slide 3] (trial with a factor $t$, as for a double root; extension of the damped analysis of Sec. 5.4.1)
>
> At equal frequencies the trial of the previous box solves the homogeneous equation and fails; the trial with a factor $t$ is used, with the product rule and the chain rule.
>
> $$\begin{aligned}
> \Omega &= \omega_0 \Leftrightarrow \kappa c = \sqrt{k/m} \quad &\text{(denominator of the amplitude equal to zero)} \\
> z_p &= D\,t\cos\omega_0 t \quad &\text{(trial function with a factor $t$)} \\
> \dot z_p &= D\cos\omega_0 t - D\omega_0 t\sin\omega_0 t \quad &\text{(product rule; chain rule)} \\
> \ddot z_p &= -2D\omega_0\sin\omega_0 t - D\omega_0^2 t\cos\omega_0 t \quad &\text{(the same rules once more)} \\
> \ddot z_p + \omega_0^2 z_p &= -2D\omega_0\sin\omega_0 t = \omega_0^2 h\sin\omega_0 t \quad &\text{(the terms in $t\cos\omega_0 t$ cancel)} \\
> D &= -\frac{\omega_0 h}{2} \quad &\text{(coefficients of $\sin\omega_0 t$ equated)}
> \end{aligned}$$
>
> $$\boxed{c_{\text{res}} = \frac{1}{\kappa}\sqrt{\frac{k}{m}}\ \ (\text{numerically } \sqrt{k/m} \text{ in m/s}), \qquad z_p = -\frac{\omega_0 h}{2}\,t\cos\omega_0 t}$$
>
> **Units:** $[c_{\text{res}}] = [\mathrm{L}][\mathrm{T^{-1}}] = [\mathrm{L\,T^{-1}}]$; $[D] = [\mathrm{T^{-1}}][\mathrm{L}]$, so $D\,t$ and $z_p$ are in $[\mathrm{L}]$
> **Meaning:** at this speed one bump arrives every natural period of the airplane on its gear, and without damping the oscillation grows linearly in time.

Contact requires the force of the gear on the airplane to stay compressive, that is, to push $P$ upward. Near the undamped resonance the amplitude grows until this condition fails, and from then on the hypothesis of permanent contact breaks down: the wheel would have to pull on the runway.

> [!derivation] Permanent contact of the wheel
> **Law:** unilateral contact: the runway can only push the wheel; the massless gear transmits the contact force to $P$
> **Source:** Notes.pdf, Eq. 4.4; Notes.pdf, Eq. 5.23; Problems.pdf, p. 31
>
> $$\begin{aligned}
> N &= k\left(L - \ell_s\right) + \lambda\left(\dot y_b - \dot y\right) \ge 0 \quad &\text{(upward component of $\mathbf F_k + \mathbf F_\lambda$: compressive gear)} \\
> \ell_s - L &= y_e + z - y_b - L = z - y_b - \frac{m g}{k} \quad &\text{(box of the position vectors; $y = y_e + z$ with $y_e = L - m g/k$)} \\
> N &= m g - k\left(z - y_b\right) - \lambda\left(\dot z - \dot y_b\right) \quad &\text{(substitution; $\dot y = \dot z$ because $y_e$ is constant)} \\
> \lambda = 0,\ \Omega = \omega_0:\quad N &= m g - k\left(z_h - \frac{\omega_0 h}{2}\,t\cos\omega_0 t - h\sin\omega_0 t\right) \quad &\text{(undamped resonance: $z = z_h + z_p$ of the previous box)} \\
> \frac{\omega_0 h}{2}\,t &\gt \frac{g}{\omega_0^2} + h + \max|z_h| \ \Rightarrow\ N \lt 0 \ \text{where}\ \cos\omega_0 t = -1 \quad &\text{(the secular term exceeds every bounded term; $k/m = \omega_0^2$)}
> \end{aligned}$$
>
> $$\boxed{N = m g - k\left(z - y_b\right) - \lambda\left(\dot z - \dot y_b\right) \ge 0 \ \text{required; it fails at undamped resonance once}\ t \gt \frac{2}{\omega_0 h}\left(\frac{g}{\omega_0^2} + h + \max|z_h|\right)}$$
>
> **Units:** $[N] = [m g] = [k][\mathrm{L}] = [\lambda][\mathrm{L\,T^{-1}}] = [\mathrm{M\,L\,T^{-2}}]$; $\left[\frac{g}{\omega_0^2}\right] = [\mathrm{L}]$; $\left[\frac{2}{\omega_0 h}\right][\mathrm{L}] = [\mathrm{T}]$
> **Meaning:** the static deflection $m g/k$ is the margin of the contact: while the dynamic compression stays below it the wheel keeps touching the runway; at undamped resonance the growing oscillation exhausts this margin in finite time, so the linear model of part (a) is valid only for the first cycles.

#### (b) Amplitude at very high taxiing speed

> [!derivation] Forced amplitude for a very high speed
> **Law:** limit of the forced amplitude when the forcing frequency is much larger than the natural one
> **Source:** Notes.pdf, Sec. 5.4.1; [Lecture 6, Slide 13]
>
> Without damping the free part keeps the amplitude fixed by the initial conditions and does not depend on the speed; the amplitude asked for is that of the forced part.
>
> $$\begin{aligned}
> |A| &= \frac{\omega_0^2 h}{\left|\omega_0^2 - \kappa^2 c^2\right|} \quad &\text{(previous box with $\Omega = \kappa c$)} \\
> &= \frac{\omega_0^2 h}{\kappa^2 c^2 - \omega_0^2} = \frac{\omega_0^2 h}{\kappa^2 c^2}\cdot\frac{1}{1 - \omega_0^2/(\kappa^2 c^2)} \quad &\text{($\kappa c \gt \omega_0$; factor $\kappa^2 c^2$ taken out)} \\
> &\approx \frac{\omega_0^2 h}{\kappa^2 c^2} = \frac{k\,h}{m\,\kappa^2 c^2} \quad &\text{($\omega_0^2/(\kappa^2 c^2) \ll 1$)}
> \end{aligned}$$
>
> $$\boxed{|A| \approx \frac{k\,h}{m\,\kappa^2 c^2}\ \ (\text{numerically } \frac{k}{m c^2} \text{ in metres}), \qquad A \lt 0}$$
>
> **Units:** $\frac{[\mathrm{M\,T^{-2}}][\mathrm{L}]}{[\mathrm{M}][\mathrm{L^{-2}}][\mathrm{L^2\,T^{-2}}]} = [\mathrm{L}]$
> **Meaning:** the airplane cannot follow fast bumps: its forced amplitude decays as the inverse square of the speed and moves in opposition to the road, as a free mass shaken through a soft spring.

#### (c) Landing gear with damping

> [!derivation] Transient: the three damping regimes
> **Law:** characteristic equation of the damped oscillator; underdamped, critical and overdamped solutions
> **Source:** Notes.pdf, Eq. 5.22; Notes.pdf, Eq. 5.23; Notes.pdf, Eq. 5.26; Notes.pdf, Eq. 5.30; Notes.pdf, Eq. 5.31; [Lecture 6, Slide 8]; [Lecture 6, Slide 9]; [Lecture 6, Slide 10]
>
> $$\begin{aligned}
> p^2 + 2\gamma p + \omega_0^2 &= 0 \Rightarrow p = -\gamma \pm \sqrt{\gamma^2 - \omega_0^2} \quad &\text{(trial $e^{pt}$ in the homogeneous equation)} \\
> \gamma \lt \omega_0:\quad z_h &= a\,e^{-\gamma t}\cos\left(\omega t + \phi\right), \quad \omega = \sqrt{\omega_0^2 - \gamma^2} \quad &\text{(underdamped: complex roots)} \\
> \gamma = \omega_0:\quad z_h &= \left(a + b\,t\right)e^{-\gamma t} \quad &\text{(critical: double root)} \\
> \gamma \gt \omega_0:\quad z_h &= A_+ e^{-\gamma_+ t} + A_- e^{-\gamma_- t}, \quad \gamma_\pm = \gamma \pm \sqrt{\gamma^2 - \omega_0^2} \quad &\text{(overdamped: two negative real roots)} \\
> \gamma = \frac{\lambda}{2m} \lesseqgtr \omega_0 = \sqrt{\frac{k}{m}} \ &\Leftrightarrow\ \lambda \lesseqgtr 2\sqrt{k m} \quad &\text{(definitions of $\gamma$ and $\omega_0$; multiplication by $2m$)}
> \end{aligned}$$
>
> $$\boxed{\lambda \lt 2\sqrt{k m}:\ \text{underdamped}; \quad \lambda = 2\sqrt{k m}:\ \text{critical}; \quad \lambda \gt 2\sqrt{k m}:\ \text{overdamped}; \quad z_h \to 0 \text{ in the three cases}}$$
>
> **Units:** $[p] = [\gamma] = [\gamma_\pm] = [\omega] = [\mathrm{T^{-1}}]$; $a$, $A_\pm$, $z_h$ in $[\mathrm{L}]$, $b$ in $[\mathrm{L\,T^{-1}}]$; $[\lambda] = [\sqrt{k m}] = [\mathrm{M\,T^{-1}}]$
> **Meaning:** with any damping the free oscillation dies out: oscillating within the time $1/\gamma$ when underdamped, fastest without oscillation when critical, slowly (time $1/\gamma_-$) when overdamped; afterwards only the forced response remains.

> [!derivation] Steady response with damping
> **Law:** complex representation of the forced oscillator; the imaginary part of a complex solution is a solution
> **Source:** Notes.pdf, Eq. 5.18; Notes.pdf, Eq. 5.35; Notes.pdf, Eq. 5.37; [Lecture 6, Slide 11]
>
> The forcing is the imaginary part of $(\omega_0^2 + 2\mathrm{i}\gamma\Omega)\,h\,e^{\mathrm{i}\Omega t}$, because $\mathrm{Im}\,e^{\mathrm{i}\Omega t} = \sin\Omega t$ and $\mathrm{Im}\,(\mathrm{i}\,e^{\mathrm{i}\Omega t}) = \cos\Omega t$. The complex equation is solved and its imaginary part taken.
>
> $$\begin{aligned}
> \ddot{\tilde z} + 2\gamma\dot{\tilde z} + \omega_0^2\tilde z &= \left(\omega_0^2 + 2\mathrm{i}\gamma\Omega\right)h\,e^{\mathrm{i}\Omega t} \quad &\text{(complex equation)} \\
> \tilde z &= H\,h\,e^{\mathrm{i}\Omega t}, \quad \dot{\tilde z} = \mathrm{i}\Omega\,\tilde z, \quad \ddot{\tilde z} = -\Omega^2\tilde z \quad &\text{(trial at the forcing frequency; chain rule)} \\
> \left(\omega_0^2 - \Omega^2 + 2\mathrm{i}\gamma\Omega\right)H &= \omega_0^2 + 2\mathrm{i}\gamma\Omega \quad &\text{(substitution; division by $h\,e^{\mathrm{i}\Omega t}$)} \\
> |H|^2 &= \frac{\omega_0^4 + 4\gamma^2\Omega^2}{\left(\omega_0^2 - \Omega^2\right)^2 + 4\gamma^2\Omega^2} \quad &\text{(modulus of a quotient: quotient of the moduli)} \\
> z_p &= \mathrm{Im}\,\tilde z = |H|\,h\sin\left(\Omega t + \arg H\right) \quad &\text{(imaginary part; $H = |H|e^{\mathrm{i}\arg H}$)}
> \end{aligned}$$
>
> $$\boxed{z_p = |H|\,h\sin\left(\Omega t + \arg H\right), \qquad |H| = \sqrt{\frac{\omega_0^4 + 4\gamma^2\Omega^2}{\left(\omega_0^2 - \Omega^2\right)^2 + 4\gamma^2\Omega^2}}, \qquad \Omega = \kappa c}$$
>
> **Units:** $[\omega_0^4] = [\gamma^2\Omega^2] = [\mathrm{T^{-4}}]$, so $H$ is dimensionless and $z_p$, $\tilde z$ are in $[\mathrm{L}]$
> **Meaning:** the steady amplitude is the height of the bumps times the factor $|H|$, finite for every speed; it is the same formula in the three damping regimes, which differ only in the transient.

> [!derivation] How the results of (a) and (b) change
> **Law:** value of the amplitude factor at resonance, its maximum and its high-speed limit
> **Source:** Notes.pdf, Eq. 5.41; Notes.pdf, Eq. 5.46; [Lecture 6, Slide 14]
>
> With the ratios $r = \Omega/\omega_0$ and $\zeta = \gamma/\omega_0$ (notation of this solution; critical damping is $\zeta = 1$) and $u = r^2$, the amplitude factor is a function of $u$ whose derivative is taken with the quotient rule. Unlike the force-driven peak of Notes.pdf, Eq. 5.46, which disappears for $\gamma \ge \omega_0/\sqrt2$, the base-excitation factor $|H|$ keeps a maximum for every damping ($u_p \gt 0$); the analysis of $|H|$ is an extension built with the method of Notes.pdf, Sec. 5.4.
>
> $$\begin{aligned}
> |H|^2 &= \frac{1 + 4\zeta^2 u}{\left(1 - u\right)^2 + 4\zeta^2 u} \quad &\text{(numerator and denominator divided by $\omega_0^4$)} \\
> r = 1:\quad |H|^2 &= \frac{1 + 4\zeta^2}{4\zeta^2} = 1 + \frac{1}{4\zeta^2} \quad &\text{(finite at the former resonance)} \\
> \frac{d|H|^2}{du} &= \frac{4\zeta^2\left[(1 - u)^2 + 4\zeta^2 u\right] - \left(1 + 4\zeta^2 u\right)\left[-2(1 - u) + 4\zeta^2\right]}{\left[(1 - u)^2 + 4\zeta^2 u\right]^2} \quad &\text{(quotient rule; chain rule on $(1 - u)^2$)} \\
> &= \frac{2\left(1 - u - 2\zeta^2 u^2\right)}{\left[(1 - u)^2 + 4\zeta^2 u\right]^2} \quad &\text{(numerator expanded: the terms in $\zeta^2$, $\zeta^2 u$ and $\zeta^4 u$ cancel)} \\
> u_p &= \frac{\sqrt{1 + 8\zeta^2} - 1}{4\zeta^2} \gt 0 \quad &\text{(positive root of $2\zeta^2 u^2 + u - 1 = 0$: the derivative changes from positive to negative there, a maximum)} \\
> \left.\left(2\zeta^2 u^2 + u - 1\right)\right|_{u = 0} &= -1, \quad \left.\left(2\zeta^2 u^2 + u - 1\right)\right|_{u = 1} = 2\zeta^2 \gt 0 \ \Rightarrow\ u_p \lt 1 \quad &\text{(change of sign between $u = 0$ and $u = 1$, so its positive root lies below 1)} \\
> u = 2:\quad |H|^2 &= \frac{1 + 8\zeta^2}{1 + 8\zeta^2} = 1 \quad &\text{(the same value for every damping)} \\
> \Omega \gg \omega_0,\ \Omega \gg \frac{\omega_0^2}{2\gamma}:\quad |H| &\approx \frac{2\gamma\Omega}{\Omega^2} = \frac{2\gamma}{\Omega} = \frac{\lambda}{m\kappa c} \quad &\text{(the damping terms dominate the numerator, $\Omega^4$ the denominator)}
> \end{aligned}$$
>
> $$\boxed{|H(\omega_0)| = \sqrt{1 + \frac{\omega_0^2}{4\gamma^2}}, \qquad \Omega_p = \omega_0\sqrt{u_p} \lt \omega_0, \qquad |H(\sqrt2\,\omega_0)| = 1, \qquad |H| \approx \frac{\lambda}{m\kappa c}\ \text{at very high speed}}$$
>
> **Units:** $r$, $\zeta$, $u$, $u_p$ and $|H|$ dimensionless; $[\Omega_p] = [\mathrm{T^{-1}}]$; $\frac{[\mathrm{M\,T^{-1}}]}{[\mathrm{M}][\mathrm{L^{-1}}][\mathrm{L\,T^{-1}}]} = [1]$
> **Meaning:** damping removes the infinite resonance and moves the peak below the natural frequency; below $\sqrt2\,\omega_0$ it reduces the transmitted amplitude, above it increases it, and at very high speed the amplitude decays only as the inverse of the speed, through the force the damper transmits.

> [!derivation] Numerical values of the amplitude factor
> **Law:** evaluation of the formulas of the previous box
> **Source:** Notes.pdf, Eq. 5.41
>
> $$\begin{aligned}
> \zeta = 0.5:\quad u_p &= \sqrt3 - 1 = 0.732, \quad |H|_{\max}^2 = \frac{1.732}{0.8038} = 2.1547, \quad |H|_{\max} = 1.468, \quad |H(\omega_0)| = 1.414 \quad &\text{(underdamped)} \\
> \zeta = 1:\quad u_p &= \frac{3 - 1}{4} = 0.5, \quad |H|_{\max} = \sqrt{\frac{3}{2.25}} = 1.155, \quad |H(\omega_0)| = 1.118 \quad &\text{(critical)} \\
> \zeta = 2:\quad u_p &= \frac{\sqrt{33} - 1}{16} = 0.297, \quad |H|_{\max}^2 = \frac{5.7446}{5.2394} = 1.0964, \quad |H|_{\max} = 1.047, \quad |H(\omega_0)| = 1.031 \quad &\text{(overdamped)}
> \end{aligned}$$
>
> $$\boxed{|H|_{\max} = 1.468,\ 1.155,\ 1.047 \ \text{ for } \zeta = 0.5,\ 1,\ 2}$$
>
> **Units:** every quantity dimensionless
> **Meaning:** the more damping, the lower and flatter the peak; but every curve passes through $|H| = 1$ at $\Omega = \sqrt2\,\omega_0$ and decays more slowly beyond it when the damping is larger.

> [!derivation] Choice of the damping and effect of the payload
> **Law:** critical damping gives the shortest response time; dependence of the damping ratio on the mass
> **Source:** Notes.pdf, Sec. 5.3.3; Notes.pdf, Eq. 5.23
>
> The choice is a design judgement built on the results above: the critical value kills the transient fastest without oscillation (Notes.pdf, Sec. 5.3.3) and keeps the resonant peak low; more damping would lower the peak only slightly further while transmitting more of the fast bumps. The damper is fixed hardware, so its ratio to the critical value changes with the mass.
>
> $$\begin{aligned}
> \lambda_c &= 2 m\omega_0 = 2m\sqrt{\frac{k}{m}} = 2\sqrt{k m} \quad &\text{(critical: $\gamma = \omega_0$, with $\gamma = \lambda/(2m)$)} \\
> \zeta &= \frac{\gamma}{\omega_0} = \frac{\lambda}{2m}\sqrt{\frac{m}{k}} = \frac{\lambda}{2\sqrt{k m}} \propto m^{-1/2} \quad &\text{(damping ratio of a given damper)} \\
> c_{\text{res}} &= \frac{1}{\kappa}\sqrt{\frac{k}{m}} \propto m^{-1/2} \quad &\text{(resonant speed of part (a))} \\
> \lambda &= 2\sqrt{k\,m_{\max}} \Rightarrow \zeta = \sqrt{\frac{m_{\max}}{m}} \ge 1 \quad &\text{(damper critical at the largest mass)}
> \end{aligned}$$
>
> $$\boxed{\lambda = 2\sqrt{k\,m_{\max}}: \ \text{critical at full load, slightly overdamped for lighter loads}}$$
>
> **Units:** $[\lambda_c] = [\mathrm{M\,T^{-1}}]$; $\zeta$ dimensionless; $[c_{\text{res}}] = [\mathrm{L\,T^{-1}}]$; $m$ and $m_{\max}$ in $[\mathrm{M}]$
> **Meaning:** yes, the payload matters: a heavier airplane has a lower resonant speed and a smaller damping ratio. A damper sized at the critical value of the largest mass never lets the transient oscillate; a lighter airplane is then overdamped, with a slower return and somewhat more transmission at high speed, which is the price of never being underdamped.

| Part of the statement | Answer |
| :--- | :--- |
| Equation of motion (about the static equilibrium $y_e = L - mg/k$) | $\ddot z + 2\gamma\dot z + \omega_0^2 z = \omega_0^2 h\sin\Omega t + 2\gamma h\Omega\cos\Omega t$, with $\Omega = \kappa c$ |
| (a) Resonant taxiing speed | $c_{\text{res}} = \sqrt{k/m}/\kappa$, numerically $\sqrt{k/m}$ in m/s |
| (b) Amplitude at very high speed (undamped) | $\lvert A\rvert \approx k h/(m\kappa^2 c^2)$, numerically $k/(mc^2)$ in metres, in opposition to the road |
| (c) Transient | underdamped for $\lambda \lt 2\sqrt{km}$, critical for $\lambda = 2\sqrt{km}$, overdamped above; it dies out in the three cases |
| (c) Steady amplitude | $h\lvert H\rvert$, finite for every speed; at $c_{\text{res}}$ it is $h\sqrt{1 + \omega_0^2/(4\gamma^2)}$; peak below $c_{\text{res}}$; equal to $h$ at $\sqrt2\,c_{\text{res}}$; about $\lambda h/(m\kappa c)$ at very high speed |
| (c) Choice of $\lambda$ and payload | critical damping, $\lambda = 2\sqrt{k m_{\max}}$; the payload changes $\zeta$ and $c_{\text{res}}$ as $m^{-1/2}$, so the damper is sized for the heaviest airplane |

**Check against the official key:** the solution keys of the course (Problems.pdf, p. 76) print no answer for Problem 46: the entry is empty. The results above are checked independently: a Runge-Kutta integration of the damped equation (natural frequency 1.7 rad/s, damping rate 0.3 1/s, excitation 2.3 rad/s, bump height 1 m, 120 s) settles on the amplitude 1.1568 m given by the formula of the amplitude factor; the undamped integration at the resonant frequency grows linearly, as the secular solution predicts; and the maxima of the amplitude factor in the table of numerical values agree with a direct scan of the formula.

> [!example] Interactive simulator
> sim: {"archetype": "oscillator-phase", "title": "Airplane on the bumpy taxiway (Problem 46)", "intro": "Unit values m = 1 kg, k = 1 N/m (ω0 = 1 rad/s), bump height h = 1 m, κ = 1 rad/m, so the taxiing speed c in m/s equals Ω = κc in rad/s. The ratio slider is c/c_res = Ω/ω0 (default 0.5, a sample speed below resonance) and the damping ratio ζ = λ/(2√(km)) starts at zero, the negligible damping of the statement. The mass of the archetype is the height z of the airplane about its static equilibrium. The archetype forces the mass, not its base: without damping the two give the same amplitude, and its start on the steady solution places the time origin a quarter of a period before the statement's (the trace starts at a crest). With damping the trace is not the base excitation of the problem: use the readout h|H| of the solution.", "params": {"mode": "forced", "wn": 1, "zeta": 0, "r": 0.5, "x0": 1.33333333, "v0": 0, "delta": 1, "tmax": 40, "extent": 3, "m": 1, "k": 1, "h": 1, "kappa": 1}, "defaults": {"t": 0, "zeta": 0, "r": 0.5}, "sliders": {"r": {"label": "Speed ratio c/c_res = Ω/ω0"}}, "readouts": [{"label": "Taxiing speed c", "expr": "(r*sqrt(k/m))/kappa", "unit": "m/s", "digits": 4}, {"label": "Excitation frequency Ω = κc", "expr": "(r*sqrt(k/m))", "unit": "rad/s", "digits": 4}, {"label": "(a) Resonant speed c_res = √(k/m)/κ", "expr": "sqrt(k/m)/kappa", "unit": "m/s", "digits": 4}, {"label": "Undamped steady amplitude ω0² h/|ω0² − Ω²|", "expr": "sqrt(k/m)^2*h/abs(sqrt(k/m)^2 - (r*sqrt(k/m))^2)", "unit": "m", "digits": 4}, {"label": "(b) High-speed estimate k h/(m κ² c²), for c much above c_res", "expr": "k*h/(m*kappa^2*((r*sqrt(k/m))/kappa)^2)", "unit": "m", "digits": 4}, {"label": "(c) Damper constant λ = 2ζ√(km)", "expr": "2*zeta*sqrt(k*m)", "unit": "N s/m", "digits": 4}, {"label": "(c) Steady amplitude h|H|, |H| = √((ω0⁴ + 4γ²Ω²)/((ω0² − Ω²)² + 4γ²Ω²))", "expr": "h*sqrt((sqrt(k/m)^4 + 4*(zeta*sqrt(k/m))^2*(r*sqrt(k/m))^2)/((sqrt(k/m)^2 - (r*sqrt(k/m))^2)^2 + 4*(zeta*sqrt(k/m))^2*(r*sqrt(k/m))^2))", "unit": "m", "digits": 4}, {"label": "(c) High-speed estimate with damping λh/(mκc) = 2γh/Ω", "expr": "2*(zeta*sqrt(k/m))*h/(r*sqrt(k/m))", "unit": "m", "digits": 4}]}








