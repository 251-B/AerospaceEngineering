---
type: concept
subject: Engineering Mechanics
title: "Concept: Constraints on Multi-Particle Systems and Pulleys"
course_title: "Mechanics Applied to Aerospace Engineering"
course: "251-14165 (UC3M)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/unit-03-constraints-reactions/slides/03_-_Constraints.pdf (Slide 17)"
tier: "Atomic Concept Note"
language: "English"
tags:
  - concept
  - constraints
  - pulleys
summary: "Summarises coupled cable-length constraints for multi-particle pulley systems and why internal tension work sums to zero."
---

# 🪢 Concept: Constraints on Multi-Particle Systems and Pulleys

## 1. Coupled Cable Constraints and Zero Net Internal Work
For two particles coupled by a massless inextensible cable of fixed length $L = c_1 s_1 + c_2 s_2 + \text{const}$ (reducing the pair to $\text{CDOF} = 2 - 1 = 1$), differentiating yields coupled velocities and accelerations, while uniform tension $T$ does non-zero work on each mass whose sum vanishes identically:
$$\boxed{c_1\,\dot{s}_1 + c_2\,\dot{s}_2 = 0, \qquad c_1\,\ddot{s}_1 + c_2\,\ddot{s}_2 = 0, \qquad W_{\text{internal}} = W_1 + W_2 = \int T\,d(c_1 s_1 + c_2 s_2) = \int T\,dL = 0}$$
Used to couple accelerations and preserve total mechanical energy ($E_{\text{total}} = T_1 + T_2 + V_1 + V_2 = \text{const}$) in pulley and Atwood-machine systems; worked Atwood derivation is in [[Topic 3 - Constraints and Reaction Forces#🪢 6. Constraints on Systems of Particles The Atwood Machine (Slide 17)|6. Constraints on Systems of Particles: The Atwood Machine]].

---

## 🔗 Related Notes
* [[Topic 3 - Constraints and Reaction Forces|Topic 3 Master Guide]]
* [[Concept - Work and Power of Constraint Forces and Energy Preservation|Work & Power of Constraints]]
* [[Concept - Classification of Constraints Holonomic Rheonomic and Unilateral|Classification of Constraints]]
