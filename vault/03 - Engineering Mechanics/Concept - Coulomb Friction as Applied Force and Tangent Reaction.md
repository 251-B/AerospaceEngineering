---
type: concept
subject: Engineering Mechanics
title: "Concept: Coulomb Friction as Applied Force and Tangent Reaction"
course_title: "Mechanics Applied to Aerospace Engineering"
course: "251-14165 (UC3M)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/unit-03-constraints-reactions/slides/03_-_Constraints.pdf (Slides 18–20) & teoria/Notes.pdf (Section 6.6)"
tier: "Atomic Concept Note"
language: "English"
tags:
  - concept
  - friction
  - reaction-forces
summary: "Contrasts dynamic and static Coulomb friction regimes, their switching criteria, and their work-energy effects."
---

# 🛑 Concept: Coulomb Friction as Applied Force and Tangent Reaction

## 1. Classical Coulomb Friction Model

When surfaces or guides are not perfectly smooth, tangential contact forces arise between the body and the constraint manifold. In this course, friction is modeled via the **Coulomb Friction Law** using a single friction coefficient $\mu > 0$ (Slides 18–19 & Notes Sec. 6.6).

Depending on whether there is relative motion between particle $P$ and the constraint, friction behaves according to two completely different mathematical categories:

```
                            FRICTION FORCE F_R
                                     |
         +---------------------------+---------------------------+
         |                                                       |
  RELATIVE REST: v_P* = 0                                 RELATIVE SLIP: v_P* != 0
  - Constraint Reaction Force                             - Applied Force
  - Unknown magnitude in V_T                              - Known magnitude: |F_R| = mu * N
  - Zero power / work                                     - Direction opposes velocity
  - Bounded: |F_R| <= mu * N                              - Strictly dissipative: P < 0
```

---

## 2. Dynamic vs. Static Regimes and Switching Criteria
Under relative slip ($\mathbf{v}_P^* \neq \mathbf{0}$), friction is a dissipative applied force opposing velocity ($P_R = -\mu N \|\mathbf{v}_P^*\| < 0$); at relative rest ($\mathbf{v}_P^* = \mathbf{0}$), it is an unknown zero-work tangential reaction in $V_T$ bounded by the Coulomb threshold:
$$\boxed{\mathbf{F}_R = -\mu N\,\frac{\mathbf{v}_P^*}{\|\mathbf{v}_P^*\|} \quad (\mathbf{v}_P^* \neq \mathbf{0}), \qquad \mathbf{F}_R \in V_T \text{ with } \|\mathbf{F}_R\| \le \mu N \quad (\mathbf{v}_P^* = \mathbf{0})}$$
Slip begins when required tangential equilibrium exceeds $\mu N$, and sticking resumes when $\mathbf{v}_P^* = \mathbf{0}$ with $\|\mathbf{F}_{\text{tangential}}\| \le \mu N$. Used on rough curves and surfaces (including the rough cylinder benchmark); full regimes and derivation are in [[Topic 3 - Constraints and Reaction Forces#🛑 7. Coulomb Friction on Curves and Surfaces (Slides 18–20, Notes 6.6)|7. Coulomb Friction on Curves and Surfaces]].

---

## 🔗 Related Notes
* [[Topic 3 - Constraints and Reaction Forces|Topic 3 Master Guide]]
* [[Concept - Constraint and Reaction Forces Dynamical Decoupling|Dynamical Decoupling]]
* [[Concept - Work and Power of Constraint Forces and Energy Preservation|Work & Power of Constraints]]
