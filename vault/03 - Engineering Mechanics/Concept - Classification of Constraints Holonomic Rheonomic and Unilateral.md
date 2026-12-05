---
type: concept
subject: Engineering Mechanics
title: "Concept: Classification of Constraints (Holonomic, Rheonomic, Unilateral)"
course_title: "Mechanics Applied to Aerospace Engineering"
course: "251-14165 (UC3M)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/unit-03-constraints-reactions/slides/03_-_Constraints.pdf (Slide 21) & teoria/Notes.pdf (Section 6.4)"
tier: "Atomic Concept Note"
language: "English"
tags:
  - concept
  - constraints
  - holonomic
summary: "Classifies mechanical constraints as holonomic vs non-holonomic, scleronomic vs rheonomic, and bilateral vs unilateral, and defines simple constraints."
---

# 🏷️ Concept: Classification of Constraints (Holonomic, Rheonomic, Unilateral)

## 1. Mathematical Taxonomy of Constraints

In classical aerospace mechanics, kinematic constraints on point particles and rigid bodies are systematically classified according to three fundamental mathematical criteria (Slide 21 & Notes Sec. 6.4):

```
                       KINEMATIC CONSTRAINTS
                                |
        +-----------------------+-----------------------+
        |                       |                       |
   Integrability           Time Dependence         Domain Type
   (Holonomic vs           (Scleronomic vs         (Bilateral vs
   Non-Holonomic)            Rheonomic)              Unilateral)
```

---

## 2. Holonomic vs. Non-Holonomic Constraints
A **holonomic** constraint is algebraic ($f(\mathbf{r}, t) = 0$) and eliminates one configuration degree of freedom ($\boxed{\text{CDOF} = 3N - k}$), whereas a **non-holonomic** constraint is a non-integrable velocity relation ($\sum A_i\dot{x}_i + B = 0$, e.g. pure rolling without slip) that cannot reduce configuration coordinates. See [[Topic 3 - Constraints and Reaction Forces#🚀 8. Advanced Classification of Constraints (Slides 21–23, Notes 6.4)|8. Advanced Classification of Constraints]].

---

## 3. Scleronomic (Stationary) vs. Rheonomic (Time-Dependent) Constraints
A **scleronomic** constraint has $\frac{\partial f}{\partial t} = 0$ (zero smooth reaction work $W_N \equiv 0$), whereas a **rheonomic** constraint depends explicitly on time ($\frac{\partial f}{\partial t} \neq 0$) so reactions can perform work and change mechanical energy. See [[Topic 3 - Constraints and Reaction Forces#🚀 8. Advanced Classification of Constraints (Slides 21–23, Notes 6.4)|8. Advanced Classification of Constraints]].

* **Normal Velocity in Rheonomic Constraints:**
  $$\boxed{\frac{df}{dt} = \nabla f \cdot \mathbf{v}_0^P + \frac{\partial f}{\partial t} = 0 \implies \nabla f \cdot \mathbf{v}_0^P = -\frac{\partial f}{\partial t} \neq 0}$$
* **Examples:** A bead on a rotating wire loop ($\theta = \omega t$), a particle hanging below a spool at the origin, with the string wound in at speed $c$ ($z$ upward, so $z(t) = ct - L_0$, the string length being $L_0 - ct$; worked in [[Topic 3 - Constraints and Reaction Forces#Example 1 Rheonomic Constraint — Spool Reeling String (Slide 22)|Topic 3, Example 1]]).

---

## 4. Bilateral vs. Unilateral Constraints
A **bilateral** constraint ($f(\mathbf{r}, t) = 0$, $N \in \mathbb{R}$) permanently traps the particle, whereas a **unilateral** constraint ($f(\mathbf{r}, t) \ge 0$, $N \ge 0$) bifurcates into attached ($f = 0, N > 0$) and detached ($f > 0, N = 0$) regimes with liftoff at:
$$\boxed{N = 0}$$
Used to detect separation/takeoff thresholds (e.g. runway liftoff $v_{\text{takeoff}} = \sqrt{2mg/(\rho S C_L)}$); full definitions and worked examples are in [[Topic 3 - Constraints and Reaction Forces#🚀 8. Advanced Classification of Constraints (Slides 21–23, Notes 6.4)|8. Advanced Classification of Constraints]].

---

## 5. Definition of a Simple Constraint
A **simple constraint** is **Holonomic + Scleronomic + Bilateral** on a single particle (stationary surfaces or curves); see [[Topic 3 - Constraints and Reaction Forces#🧭 1. Introduction to Constraints & Configuration Degrees of Freedom (Slides 3–4, Notes 6.1–6.2)|1. Introduction to Constraints & Configuration Degrees of Freedom]].

---

## 🔗 Related Notes
* [[Topic 3 - Constraints and Reaction Forces|Topic 3 Master Guide]]
* [[Concept - Normal and Tangent Subspaces for Surfaces and Curves|Normal and Tangent Subspaces]]
* [[Concept - Work and Power of Constraint Forces and Energy Preservation|Work & Power of Constraints]]
