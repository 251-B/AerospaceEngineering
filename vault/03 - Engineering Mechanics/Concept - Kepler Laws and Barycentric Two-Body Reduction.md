---
type: concept
subject: Engineering Mechanics
unit: 4
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 4 - Angular Momentum and Central Forces
concept: Kepler Laws and Barycentric Two-Body Reduction
tags:
  - concept
  - kepler-laws
  - two-body-problem
  - barycenter
  - gravitational-parameter
summary: "Summarises Kepler's three empirical laws, barycentric two-body reduction to an equivalent one-body equation, and constant areal velocity."
---

# Concept: Kepler Laws and Barycentric Two-Body Reduction

## 1. Kepler's Laws and Two-Body Reduction
For two mutually gravitating masses $m^P, m^S$, the barycenter $G$ moves uniformly (inertial frame $S_G$) and the relative vector $\mathbf{r} = \mathbf{r}_0^P - \mathbf{r}_0^S$ obeys the equivalent one-body Kepler equation with reduced mass $m_{\text{red}} = m^P m^S / (m^P + m^S)$ and $\mu = G(m^S + m^P)$ ($\approx G m^S$ when $m^S \gg m^P$; Earth $\mu_\oplus \approx 3.986 \times 10^{14}\,\text{m}^3/\text{s}^2$):
$$\boxed{\frac{d^2\mathbf{r}}{dt^2} = -\frac{\mu}{r^3}\mathbf{r} = -\frac{\mu}{r^2}\mathbf{e}_r}$$
Used to formulate orbital dynamics independent of satellite mass; full empirical laws (ellipses, equal areas, $\tau^2 \propto a^3$) and barycentric reduction are in [[Topic 4 - Angular Momentum and Central Forces#🌌 5. Kepler's Problem and the Two-Body Reduction (Slides 8–11, Notes Ch. 8 intro and 8.1)|5. Kepler's Problem and the Two-Body Reduction]].

---

## 2. Specific Angular Momentum & Kepler's 2nd Law
The transverse polar equation $r\ddot{\theta} + 2\dot{r}\dot{\theta} = 0$ integrates directly to constant specific angular momentum and constant areal velocity:
$$\boxed{h = r^2\dot{\theta} = \text{const}, \qquad \frac{dA}{dt} = \frac{1}{2}r^2\dot{\theta} = \frac{h}{2} = \text{const}}$$
Used to relate orbital time and swept area; full polar derivation is in [[Topic 4 - Angular Momentum and Central Forces#📐 6. Kinematics, Dynamics, and Kepler's 2nd Law (Slide 12, Notes 8.2–8.4)|6. Kinematics, Dynamics, and Kepler's 2nd Law]].
