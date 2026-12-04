---
type: concept
subject: Engineering Mechanics
title: "Concept: Work and Power of Constraint Forces and Energy Preservation"
course_title: "Mechanics Applied to Aerospace Engineering"
course: "251-14165 (UC3M)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/unit-03-constraints-reactions/slides/03_-_Constraints.pdf (Slide 16) & teoria/Notes.pdf (Section 6.4)"
tier: "Atomic Concept Note"
language: "English"
tags:
  - concept
  - energy
  - constraint-forces
summary: "States the zero-work theorem for smooth scleronomic constraints, energy conservation, and the rheonomic and friction exceptions."
---

# ⚡ Concept: Work and Power of Constraint Forces and Energy Preservation

## 1. Zero-Work Theorem and Energy Preservation
For any smooth stationary (scleronomic) constraint, $\mathbf{N} \in V_N$ is orthogonal to $\mathbf{v}_0^P \in V_T$ (equivalently $\delta W_N = \lambda\,df \equiv 0$), so constraint power and work vanish identically and mechanical energy is conserved whenever active applied forces are conservative:
$$\boxed{P_N = \mathbf{N} \cdot \mathbf{v}_0^P \equiv 0 \implies W_N \equiv 0, \qquad E_0 = T_0 + V_0 = \text{constant}}$$
Used to justify energy conservation on smooth fixed wires and surfaces; full geometric and differential-form proofs are in [[Topic 3 - Constraints and Reaction Forces#⚡ 5. Power, Work, and Conservation of Mechanical Energy (Slide 16, Notes 6.4)|5. Power, Work, and Conservation of Mechanical Energy]].

---

## 4. When Do Constraint Forces Perform Work?

Constraint forces perform non-zero work under two specific conditions:
1. **Rheonomic (Moving) Constraints:** If the constraint evolves explicitly with time ($f(x, y, z, t) = 0$), then:
   $$ \frac{df}{dt} = \nabla f \cdot \mathbf{v}_0^P + \frac{\partial f}{\partial t} = 0 \implies \mathbf{v}_0^P \cdot \nabla f = -\frac{\partial f}{\partial t} \neq 0 $$
   The velocity has a normal component, so $\mathbf{N} \cdot \mathbf{v}_0^P = -\lambda \frac{\partial f}{\partial t} \neq 0$. Energy is transferred between the driving mechanism and the particle.
2. **Rough Contacts (Friction):** If friction is present, the tangential contact force dissipates mechanical energy into heat ($P_R = -\mu N v_P^* < 0$).

---

## 🔗 Related Notes
* [[Topic 3 - Constraints and Reaction Forces|Topic 3 Master Guide]]
* [[Concept - Classification of Constraints Holonomic Rheonomic and Unilateral|Classification of Constraints]]
* [[Concept - Constraint and Reaction Forces Dynamical Decoupling|Dynamical Decoupling]]
