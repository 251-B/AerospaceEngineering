---
type: formula-sheet
subject: ""        # Fluid Mechanics | Aerospace Materials I | Engineering Mechanics | Advanced Maths | Business Management
unit:              # unit number, or leave empty for a sheet that spans several units
topic: ""
sources: ""        # official files the formulas come from (document and page)
summary: ""        # one line, shown in the vault map
tags:
  - formula-sheet
  - quick-review
---

# Formula Summary: {{title}}

## Fundamental Equations

| Concept / Law | Equation (LaTeX) | Conditions / Hypotheses |
| :--- | :--- | :--- |
| **Continuity** | $ \frac{\partial \rho}{\partial t} + \nabla \cdot (\rho \vec{v}) = 0 $ | General |
| **Navier-Stokes** | $ \rho \frac{D\vec{v}}{Dt} = -\nabla p + \mu \nabla^2 \vec{v} + \rho \vec{g} $ | Newtonian, $\mu = \text{const}$ |
| **Bernoulli** | $ p + \frac{1}{2}\rho v^2 + \rho g z = \text{const} $ | Steady, incompressible, inviscid, along a streamline |

---

## Usual Constants and Conversion Factors
* Gravitational acceleration: $ g = 9.80665 \text{ m/s}^2 $
* Standard air density (ISA, sea level): $ \rho_0 = 1.225 \text{ kg/m}^3 $
* Standard pressure: $ p_0 = 101325 \text{ Pa} = 1 \text{ atm} $

---

## Quick Calculation Shortcuts and Simplifications
* Liquids with moderate height differences: $\Delta p = \rho g h$.
* Flows with $Ma < 0.3$: treat as incompressible with excellent accuracy.
