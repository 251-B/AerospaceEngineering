---
type: concept
subject: Engineering Mechanics
title: "Concept: Constraint and Reaction Forces Dynamical Decoupling"
course_title: "Mechanics Applied to Aerospace Engineering"
course: "251-14165 (UC3M)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/unit-03-constraints-reactions/slides/03_-_Constraints.pdf (Slides 13–15) & teoria/Notes.pdf (Sections 6.4–6.5)"
tier: "Atomic Concept Note"
language: "English"
tags:
  - concept
  - reaction-forces
  - dynamical-decoupling
summary: "Explains how projecting Newton's second law onto tangent and normal subspaces decouples equations of motion from unknown constraint reactions."
---

# ⚖️ Concept: Constraint and Reaction Forces Dynamical Decoupling

## 1. Smooth Constraint Reactions and System Closure
A smooth constraint reaction lies strictly in the normal subspace ($\mathbf{N} \in V_N$: 1 unknown scalar for a surface, 2 for a curve), so $n = \text{CDOF}$ and $k = \dim(V_N)$ satisfy $n + k = 3$ unknowns for the 3 scalar equations of $m_P\mathbf{a}_0^P = \mathbf{F}_{\text{applied}} + \mathbf{N}$. Used to decouple motion from unknown reactions; full formulation and the vertical circular wire example are in [[Topic 3 - Constraints and Reaction Forces#⚖️ 4. Constraint Reaction Forces & Dynamical Decoupling (Slides 13–15, Notes 6.4–6.5)|4. Constraint Reaction Forces & Dynamical Decoupling]].

---

## 2. The Dynamical Decoupling Method (Slide 14)

```
               NEWTON'S SECOND LAW: m a = F_app + N
                                 |
        +------------------------+------------------------+
        |                                                 |
  Project onto V_T                                  Project onto V_N
  (N . t = 0)                                       (Solves for reactions)
        |                                                 |
  v                                                 v
PURE EQUATIONS OF MOTION:                         ALGEBRAIC REACTION EQUATIONS:
Solve generalized coordinates q_i(t)              N_1(q, \dot{q}), N_2(q, \dot{q})
```

* **Tangent projection ($\mathbf{N}\cdot\mathbf{t} = 0$):** yields $n$ pure ODEs for $q_i(t)$: $\boxed{m_P\,\mathbf{a}_0^P \cdot \mathbf{t}_i = \mathbf{F}_{\text{applied}} \cdot \mathbf{t}_i}$.
* **Normal projection (Surface Reaction Explicit Formula):** once $q_i(t)$ is known, projecting onto $\mathbf{n}$ gives:
  $$\boxed{N_1 = \frac{(m_P\,\mathbf{a}_0^P - \mathbf{F}_{\text{applied}}) \cdot \mathbf{n}}{\|\mathbf{n}\|^2}}$$
  (and a $2 \times 2$ linear system along $\mathbf{n}_f, \mathbf{n}_g$ for a curve).

---

## 🔗 Related Notes
* [[Topic 3 - Constraints and Reaction Forces|Topic 3 Master Guide]]
* [[Concept - Normal and Tangent Subspaces for Surfaces and Curves|Normal and Tangent Subspaces]]
* [[Concept - Work and Power of Constraint Forces and Energy Preservation|Work & Power of Constraints]]
