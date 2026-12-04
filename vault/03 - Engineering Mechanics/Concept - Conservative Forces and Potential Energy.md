---
type: concept
subject: Engineering Mechanics
unit: 2
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 2 - Point Particle Dynamics
concept: Conservative Forces and Potential Energy
tags:
  - concept
  - conservative-forces
  - potential-energy
  - curl-condition
summary: "Defines conservative force fields, scalar potential energy, and the vanishing-curl test in Cartesian and cylindrical coordinates."
---

# Concept: Conservative Forces and Potential Energy

## 1. Conservative Forces and Potential Energy
A force field $\mathbf{F}(\mathbf{r})$ is conservative if its work between two points is path-independent ($\oint_{\mathcal{C}} \mathbf{F}\cdot d\mathbf{r} = 0$), allowing a scalar potential $V_0(\mathbf{r}) = -\int_{\mathbf{r}_*}^{\mathbf{r}} \mathbf{F}\cdot d\mathbf{r}'$:
$$\boxed{\mathbf{F} = -\nabla V_0, \qquad W_{12} = -\Delta V_0, \qquad \nabla \times \mathbf{F} = \mathbf{0}}$$
Used to replace line integrals by endpoint potential differences and test conservatism on simply connected domains; full derivations and cylindrical force examples ($\mathbf{F} = aR\mathbf{e}_R$ conservative, $\mathbf{F} = bR^2\mathbf{e}_\theta$ non-conservative) are in [[Topic 2 - Dynamics of a Point Particle, Equilibrium and Oscillations#🏔️ 6. Conservative Forces and Potential Energy (Slides 14–16)|6. Conservative Forces and Potential Energy]] and [[Topic 2 - Dynamics of a Point Particle, Equilibrium and Oscillations#🔍 7. Analytical Polar/Cylindrical Force Tests (Slides 17–18)|7. Analytical Polar/Cylindrical Force Tests]].

### Cartesian Curl Component Test:
$$ \nabla \times \mathbf{F} = \mathbf{0} \iff \begin{cases}
\frac{\partial F_z}{\partial y} - \frac{\partial F_y}{\partial z} = 0 \\
\frac{\partial F_x}{\partial z} - \frac{\partial F_z}{\partial x} = 0 \\
\frac{\partial F_y}{\partial x} - \frac{\partial F_x}{\partial y} = 0
\end{cases} $$
