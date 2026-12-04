---
type: concept
subject: Engineering Mechanics
unit: 4
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 4 - Angular Momentum and Central Forces
concept: Conservation Laws and Planar Character of Central Force Fields
tags:
  - concept
  - central-forces
  - angular-momentum-conservation
  - planar-motion
  - polar-coordinates
summary: "Summarises central force fields, angular momentum conservation, strictly planar motion, and the centrifugal origin barrier."
---

# Concept: Conservation Laws and Planar Character of Central Force Fields

## 1. Central Forces, Invariant Angular Momentum, and Planar Motion
A central force $\mathbf{F} = F(r)\,\mathbf{e}_r$ always passes through fixed origin $O$, so $\mathbf{M}_O = \mathbf{r} \times \mathbf{F} \equiv \mathbf{0}$, angular momentum is strictly conserved, and both $\mathbf{r}(t)$ and $\mathbf{v}(t)$ stay permanently in the plane perpendicular to $\mathbf{H}$:
$$\boxed{\mathbf{H}_{O0}^P = \mathbf{r} \times m\mathbf{v}_0^P = \mathbf{H} = \text{const}, \qquad h = r^2\dot{\theta} = \text{const} \implies \dot{\theta} = \frac{h}{r^2}}$$
Used to reduce any 3D central-force problem to polar coordinates $(r, \theta)$ in a fixed plane; for forces weaker than $1/r^3$ (e.g. Newtonian gravity), a particle with $h \neq 0$ cannot reach $r = 0$ due to the centrifugal barrier $mh^2/(2r^2) \to \infty$ (though $F \propto 1/r^3$ with $h^2 < \mu$ and $F \propto 1/r^4$ can reach $O$). Full proofs are in [[Topic 4 - Angular Momentum and Central Forces#🎯 4. Central Force Problems (Slide 7, Notes 4.8.1)|4. Central Force Problems]].
