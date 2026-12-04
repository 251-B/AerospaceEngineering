---
type: concept
subject: Engineering Mechanics
unit: 2
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 2 - Point Particle Dynamics
concept: Newton's Laws and Equations of Motion
tags:
  - concept
  - newton-laws
  - inertial-frames
  - equations-of-motion
summary: "Summarises Newton's three laws in inertial frames and their projection into a six-state initial value problem."
---

# Concept: Newton's Laws of Motion and Equations of Motion

## 1. Newton's Laws and Inertial Frames
Valid exclusively in inertial reference frames (where a free particle has zero acceleration), Newton's three laws link resultant force to momentum evolution and enforce collinear action-reaction pairs ($\mathbf{F}_{PQ} = -\mathbf{F}_{QP}$):
$$\boxed{\mathbf{F} = \left.\frac{d\mathbf{p}_0}{dt}\right|_0 = m_P\,\mathbf{a}_0^P}$$
Used to formulate equations of motion for point particles of constant mass; full statements and derivations are in [[Topic 2 - Dynamics of a Point Particle, Equilibrium and Oscillations#⚖️ 2. Newton's Three Laws of Motion (Slides 4–6)|2. Newton's Three Laws of Motion]].

---

## 2. Projection and Initial Value Problem
Projecting $\mathbf{F} = m_P\mathbf{a}_0^P$ onto three basis axes yields three second-order ODEs—equivalently six first-order state-space ODEs ($\dot{\mathbf{x}} = \mathbf{v}$, $\dot{\mathbf{v}} = \frac{1}{m_P}\mathbf{F}$)—uniquely determined by 6 initial conditions $(\mathbf{r}_0^P(0), \mathbf{v}_0^P(0))$. See [[Topic 2 - Dynamics of a Point Particle, Equilibrium and Oscillations#📐 4. Equations of Motion and Trajectory Integration (Slides 9–12)|4. Equations of Motion and Trajectory Integration]].
