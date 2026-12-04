---
type: concept
subject: Engineering Mechanics
unit: 1
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 1 - Fundamentals and Particle Kinematics
tags:
  - theory
  - key-concept
  - mechanical-modeling
  - physical-quantities
difficulty: 1
prerequisites:
  - "Linear Algebra"
  - "Physics I"
summary: "Summarises point-particle and rigid-body idealizations, scalar/vector/tensor classifications, observer invariance, and exam pitfalls."
---

# 📖 Concept: Mechanical Modeling and Physical Quantities

> **Key Takeaway in One Sentence:** Classical mechanics does not attempt to solve physical reality directly, but operates on an idealized mathematical model (point particle or rigid body) described by physical quantities (scalars, free/sliding/bound vectors, and tensors) whose intrinsic meaning is strictly invariant under coordinate and observer changes.

---

## 🎯 1. Physical Principle and Intuition
Aerospace mechanics abstracts physical hardware into **point particles** ($3$ DOF, negligible size), **rigid bodies** ($6$ DOF, invariant internal distances $\|\mathbf{r}^{P_i} - \mathbf{r}^{P_j}\| = \text{const}$), or **deformable bodies** (elastic strains such as wing flutter). Used to select the minimal valid dynamical model; see [[Topic 1 - Kinematics of a Point Particle#🧭 1. Introduction and Mechanical Modeling Philosophy|1. Introduction and Mechanical Modeling Philosophy]].

---

## 📐 2. Classification of Physical Quantities
Physical quantities are classified by tensorial order—scalars (order 0), vectors (order 1, norm $v = \|\mathbf{v}\|$), and second-order tensors (order 2, e.g. inertia tensor $\boxed{\mathbf{H}_0 = \bar{\bar{I}}_0 \cdot \boldsymbol{\omega}}$)—and vectors are further grouped by application point into free, sliding, and bound vectors. Full definitions are in [[Topic 1 - Kinematics of a Point Particle#📊 2. Physical Quantities Scalars, Vectors, and Tensors|2. Physical Quantities: Scalars, Vectors, and Tensors]].

| Vector Class | Parallel Translation Property | Aerospace Examples |
| :--- | :--- | :--- |
| **Free Vector** | Can be translated anywhere in space without altering its physical effect. | Angular velocity $\boldsymbol{\omega}$, pure torque couple $\mathbf{M}$. |
| **Sliding Vector** | Can be translated along its **line of action** without altering its effect on a rigid body. | External force $\mathbf{F}$ applied to a rigid body (Principle of Transmissibility). |
| **Bound Vector** | Bound to a specific application point; shifting its origin changes the physical problem. | Position vector $\mathbf{r}_0^P = \vec{OP}$, or concentrated load on a deformable elastic wing skin. |

---

## 🔍 3. The Observer Invariance Principle
Physical vectors and tensors are independent of the basis chosen to express their components:
$$\boxed{\mathbf{A} = A_{x0}\mathbf{i}_0 + A_{y0}\mathbf{j}_0 + A_{z0}\mathbf{k}_0 = A_{x1}\mathbf{i}_1 + A_{y1}\mathbf{j}_1 + A_{z1}\mathbf{k}_1}$$
Used whenever projecting equations across multiple bases; see [[Topic 1 - Kinematics of a Point Particle#📊 2. Physical Quantities Scalars, Vectors, and Tensors|2. Physical Quantities: Scalars, Vectors, and Tensors]].

---

## ⚠️ 4. Common Exam Pitfalls
> [!WARNING] Exam Precautions
> 1. Confusing a vector with its scalar magnitude: Writing $v = \dot{x}\mathbf{i} + \dot{y}\mathbf{j}$ instead of $\mathbf{v}$ (or mixing up vector velocity $\mathbf{v}$ and scalar speed $v = \|\mathbf{v}\|$) is considered a severe error at UC3M.
> 2. Treating a concentrated load on an elastic or deformable structure as a sliding vector: in elasticity, moving the point of load application fundamentally alters internal stresses.

---

## 🔗 Related Concepts
* [[Topic 1 - Kinematics of a Point Particle|Topic 1: Fundamentals and Particle Kinematics]]
* [[Concept - Vector Bases Rotation Matrices and Poisson Theorem|Concept: Vector Bases, Rotation Matrices, and Poisson's Theorem]]
