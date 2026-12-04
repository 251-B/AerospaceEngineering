---
type: concept
subject: Engineering Mechanics
unit: 2
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 2 - Point Particle Dynamics
concept: Equilibrium Configurations and Stability Criteria
tags:
  - concept
  - equilibrium
  - stability
  - potential-wells
  - lyapunov
summary: "States equilibrium conditions, the formal Lyapunov stability inequalities, and the 1D potential second-derivative stability criterion."
---

# Concept: Equilibrium Configurations and Stability Criteria

## 1. Definition of Equilibrium Configuration
An equilibrium configuration $\mathbf{r}_*$ has zero net force (a critical point of the potential energy):
$$\boxed{\sum \mathbf{F}(\mathbf{r}_*) = \mathbf{0} \iff \nabla V_0(\mathbf{r}_*) = \mathbf{0}}$$
Used to locate rest configurations; see [[Topic 2 - Dynamics of a Point Particle, Equilibrium and Oscillations#🎯 9. Equilibrium Configurations and Stability Criteria (Slides 21–22)|9. Equilibrium Configurations and Stability Criteria]].

---

## 2. Lyapunov Stability Definition
An equilibrium configuration $\mathbf{r}_*$ is **stable** if for any arbitrarily small tolerance $\varepsilon_r, \varepsilon_v > 0$, there exist bounds $\delta_r, \delta_v > 0$ such that initial perturbations $\|\mathbf{r}(0) - \mathbf{r}_*\| < \delta_r$ and $\|\mathbf{v}(0)\| < \delta_v$ ensure that:
$$ \|\mathbf{r}(t) - \mathbf{r}_*\| < \varepsilon_r \quad \text{and} \quad \|\mathbf{v}(t)\| < \varepsilon_v \quad \forall t \ge 0 $$
Otherwise, the equilibrium configuration is **unstable**.

---

## 3. Second-Derivative Curvature Criterion in 1D
Taylor-expanding $V_0(x)$ about $x_*$ yields $F(x) \approx -V_0''(x_*)(x - x_*)$, classifying stability by potential curvature ($> 0$ stable minimum, $< 0$ unstable maximum, $= 0$ neutral/higher-order):
$$\boxed{\left.\frac{d^2V_0}{dx^2}\right|_{x_*} > 0 \implies \text{stable}, \qquad \left.\frac{d^2V_0}{dx^2}\right|_{x_*} < 0 \implies \text{unstable}}$$
Used to classify 1D equilibria; full derivation in [[Topic 2 - Dynamics of a Point Particle, Equilibrium and Oscillations#🎯 9. Equilibrium Configurations and Stability Criteria (Slides 21–22)|9. Equilibrium Configurations and Stability Criteria]].
