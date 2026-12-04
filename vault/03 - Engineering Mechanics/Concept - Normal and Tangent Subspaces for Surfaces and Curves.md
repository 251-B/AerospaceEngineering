---
type: concept
subject: Engineering Mechanics
title: "Concept: Normal and Tangent Subspaces for Surfaces and Curves"
course_title: "Mechanics Applied to Aerospace Engineering"
course: "251-14165 (UC3M)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/unit-03-constraints-reactions/slides/03_-_Constraints.pdf (Slides 7–12) & teoria/Notes.pdf (Section 6.3)"
tier: "Atomic Concept Note"
language: "English"
tags:
  - concept
  - constraints
  - tangent-subspaces
summary: "Summarises the orthogonal decomposition of 3D space into tangent and normal subspaces for surface and curve constraints."
---

# 📐 Concept: Normal and Tangent Subspaces for Surfaces and Curves

## 1. Direct Sum Decomposition of 3D Space
At any regular point $P$ of a smooth constraint manifold, $\mathbb{R}^3$ splits orthogonally into the normal subspace $V_N$ and tangent subspace $V_T$ ($\dim V_N + \dim V_T = 3$):
$$\boxed{\mathbb{R}^3 = V_N \oplus V_T, \qquad V_N \perp V_T}$$
For a **surface** ($f=0$), $\mathbf{n} = \nabla f$ or $\mathbf{t}_\alpha \times \mathbf{t}_\beta$ spans $V_N$ ($\dim 1$) and $\mathbf{t}_\alpha, \mathbf{t}_\beta$ span $V_T$ ($\dim 2$); for a **curve** ($f=g=0$), $\mathbf{n}_f = \nabla f, \mathbf{n}_g = \nabla g$ span $V_N$ ($\dim 2$) and $\mathbf{t} = d\mathbf{r}/d\alpha$ or $\nabla f \times \nabla g$ spans $V_T$ ($\dim 1$). Used to construct local bases for dynamical projection; full derivations and worked examples are in [[Topic 3 - Constraints and Reaction Forces#📐 3. Tangent and Normal Vector Subspaces (Slides 7–12, Notes 6.3)|3. Tangent and Normal Vector Subspaces]].

---

## 4. Duality Summary Table

| Property | Surface Constraint | Curve Constraint |
| :--- | :--- | :--- |
| **Constraint Equations** | $1$ ($f(x,y,z)=0$) | $2$ ($f(x,y,z)=0, g(x,y,z)=0$) |
| **CDOFs** | $2$ (parameters $\alpha, \beta$) | $1$ (parameter $\alpha$) |
| **$\dim(V_N)$** | $1$ | $2$ |
| **$\dim(V_T)$** | $2$ | $1$ |
| **Normal Vector Source** | $\mathbf{n} = \nabla f$ or $\mathbf{t}_\alpha \times \mathbf{t}_\beta$ | $\mathbf{n}_f = \nabla f, \mathbf{n}_g = \nabla g$ |
| **Tangent Vector Source** | $\mathbf{t}_\alpha = \frac{\partial\mathbf{r}}{\partial\alpha}, \mathbf{t}_\beta = \frac{\partial\mathbf{r}}{\partial\beta}$ | $\mathbf{t} = \frac{d\mathbf{r}}{d\alpha}$ or $\nabla f \times \nabla g$ |
| **Unknown Reactions** | $1$ scalar ($N_1$) | $2$ scalars ($N_1, N_2$) |

---

## 🔗 Related Notes
* [[Topic 3 - Constraints and Reaction Forces|Topic 3 Master Guide]]
* [[Concept - Constraint and Reaction Forces Dynamical Decoupling|Dynamical Decoupling]]
* [[Concept - Work and Power of Constraint Forces and Energy Preservation|Work & Power of Constraints]]
