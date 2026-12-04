---
type: concept
subject: Aerospace Materials I
unit: 4
topic: "Topic 4: Phase Diagrams and Solidification"
sources: "Session 7 T4 Phase diagrams I_2025.pdf, Slide 13"
tags:
  - theory
  - key-concept
  - gibbs-phase-rule
  - degrees-of-freedom
difficulty: 2
prerequisites:
  - "[[Concept - Phases, Components and Microconstituents]]"
summary: "States the Gibbs phase rule and lists typical degrees of freedom in unary and constant-pressure binary phase diagrams."
---

# 📖 Concept: Gibbs Phase Rule

> **Key idea in one sentence:** the number of variables you can change freely without changing the phases in equilibrium is the number of components minus the number of phases plus the number of non-compositional variables.

Full explanation: [[Topic 4 - Phase Diagrams and Solidification#5. Gibbs phase rule Session 7 Slide 13|5. Gibbs phase rule]].

## Rule [Session 7 Slide 13]
$$F = C - P + N$$
- $F$: degrees of freedom; $C$: components; $P$: phases; $N$: non-compositional variables (pressure, temperature).
- Pressure and temperature free: $F = C - P + 2$. Pressure fixed at 1 atm (routine processing): $F = C - P + 1$.

![[attachments/T4/gibbs-a.png]]

![[attachments/T4/gibbs-b.png]]
## Typical values
- One component: one phase $F = 2$, a two-phase line $F = 1$, the triple point $F = 0$.
- Two components at 1 atm: L or solid solution $F = 2$; L + solid $F = 1$ (choosing $T$ fixes both phase compositions, the tie line); three phases (eutectic) $F = 0$; a pure metal melting $F = 1 - 2 + 1 = 0$.

**Back to:** [[Topic 4 - Phase Diagrams and Solidification]] · [[Aerospace Materials I MOC]]
