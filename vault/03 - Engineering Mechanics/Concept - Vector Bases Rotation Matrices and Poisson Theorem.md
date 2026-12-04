---
type: concept
subject: Engineering Mechanics
unit: 1
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 1 - Fundamentals and Particle Kinematics
tags:
  - theory
  - key-concept
  - rotation-matrices
  - change-of-basis
  - time-derivative
difficulty: 2
prerequisites:
  - "Linear Algebra (Orthogonal matrices)"
  - "Vector Calculus"
summary: "Covers orthonormal change-of-basis rotation matrices, elementary axis rotations, infinitesimal commutativity, and Poisson's transport formula."
---

# 📖 Concept: Vector Bases, Rotation Matrices, and Poisson's Theorem

> **Key Takeaway in One Sentence:** Any transformation between orthonormal right-handed bases in $\mathbb{R}^3$ is equivalent to a pure rotation represented by an orthogonal matrix $[{}_0 R_1]$ ($\det = 1, R^{-1} = R^T$), and time differentiation in a rotating reference frame introduces the convective transport term $\boldsymbol{\omega} \times \mathbf{A}$.

---

## 🎯 1. Physical Principle and Intuition

In aerospace dynamics, vectors are routinely expressed across multiple reference frames:
* An Earth-fixed or inertial navigation frame.
* A body-fixed aircraft frame (nose, right wing, belly).
* A wind / aerodynamic frame aligned with the incoming free-stream velocity vector.

Transforming vector components between these frames without changing the physical vector requires **change-of-basis matrices $[{}_0 R_1]$**, which are mathematically identical to **pure spatial rotations**.

---

## 📐 2. Mathematical Formulation
An orthonormal right-handed change-of-basis matrix $[{}_0 R_1]$ transforms components via $[\mathbf{A}]_0 = [{}_0 R_1][\mathbf{A}]_1$, with columns equal to the projections of $\{\mathbf{i}_1, \mathbf{j}_1, \mathbf{k}_1\}$ onto $\mathcal{B}_0$ ($\mathbf{i}_1\cdot\mathbf{i}_0$, etc.):
$$\boxed{[{}_1 R_0] = [{}_0 R_1]^{-1} = [{}_0 R_1]^T, \qquad \det([{}_0 R_1]) = +1}$$
Used to project vectors across Earth, body, and wind frames and compose non-commutative finite rotations $[R] = [R_n]\cdots[R_1]$; full elementary matrices $R_x, R_y, R_z$ and Euler's rotation theorem are in [[Topic 1 - Kinematics of a Point Particle#📐 3. Vector Spaces, Bases, and Rotation Matrices|3. Vector Spaces, Bases, and Rotation Matrices]].

---

## 🔍 3. Infinitesimal Rotations and Poisson's Theorem
Infinitesimal rotations commute ($[R] \approx [U] + [\Omega]\,dt$ with $[\Omega]\mathbf{A} \equiv \boldsymbol{\omega}\times\mathbf{A}$), giving Poisson's transport formula for differentiating any vector $\mathbf{A}(t)$ across frames rotating at $\boldsymbol{\omega}_{10}$:
$$\boxed{\left.\frac{d\mathbf{A}}{dt}\right|_0 = \left.\frac{d\mathbf{A}}{dt}\right|_1 + \boldsymbol{\omega}_{10} \times \mathbf{A}}$$
Used whenever differentiating vectors expressed in a rotating basis; see [[Topic 1 - Kinematics of a Point Particle#📐 3. Vector Spaces, Bases, and Rotation Matrices|3. Vector Spaces, Bases, and Rotation Matrices]] and [[Topic 1 - Kinematics of a Point Particle#⏱️ 4. Reference Frames and Vector Time Differentiation|4. Reference Frames and Vector Time Differentiation]].

---

## ⚠️ 4. Common Exam Pitfalls
> [!WARNING] Exam Precautions
> 1. Omitting the reference frame label: Writing $\dot{\mathbf{A}}$ is ambiguous when multiple frames are present. Always write $\left.\frac{d\mathbf{A}}{dt}\right|_0$ or $\left.\frac{d\mathbf{A}}{dt}\right|_1$.
> 2. Sign error in $R_y(\theta)$: Notice the $-\sin\theta$ term is at entry $(3,1)$ due to the right-hand cross product in the $z-x$ plane ($\mathbf{k} \times \mathbf{i} = \mathbf{j}$).

---

## 🔗 Related Concepts
* [[Topic 1 - Kinematics of a Point Particle|Topic 1: Fundamentals and Particle Kinematics]]
* [[Concept - Intrinsic Frenet-Serret Frame and Intrinsic Acceleration|Concept: Intrinsic Frenet-Serret Frame]]
