---
type: concept
subject: Engineering Mechanics
unit: 4
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 4 - Angular Momentum and Central Forces
concept: Differential Equation of Angular Momentum with Moving Origins
tags:
  - concept
  - angular-momentum
  - moving-origins
  - differential-equations
  - newton-second-law
summary: "States the angular momentum evolution equation about a moving origin, its canonical reductions, and the conservation condition."
---

# Concept: Differential Equation of Angular Momentum with Moving Origins

## 1. General Equation, Reductions, and Conservation
Differentiating $\mathbf{H}_{A0}^P$ about an arbitrary moving point $A$ in inertial frame $S_0$ yields a transport cross-product term:
$$\boxed{\left.\frac{d\mathbf{H}_{A0}^P}{dt}\right|_0 = \mathbf{M}_A - \mathbf{v}_0^A \times m^P \mathbf{v}_0^P}$$
The extra term vanishes when $A$ is fixed ($\mathbf{v}_0^A = \mathbf{0}$) or moves parallel to $P$ ($\mathbf{v}_0^A \parallel \mathbf{v}_0^P$), giving $\left.d\mathbf{H}_{A0}^P/dt\right|_0 = \mathbf{M}_A$ (and $\left.d\mathbf{H}_{AA}/dt\right|_A = \mathbf{M}_A$ in a constant-velocity translating frame $S_A$); when $\mathbf{M}_A = \mathbf{0}$ about a fixed point, $\mathbf{H}_{A0}^P$ is a constant vector yielding three scalar first integrals. Full derivation in [[Topic 4 - Angular Momentum and Central Forces#⚙️ 2. Differential Evolution Equation for Angular Momentum (Slide 4, Notes 4.8)|2. Differential Evolution Equation for Angular Momentum]] and [[Topic 4 - Angular Momentum and Central Forces#⚖️ 3. Conservation Laws of Angular Momentum (Slide 5, Notes 4.8)|3. Conservation Laws of Angular Momentum]].
