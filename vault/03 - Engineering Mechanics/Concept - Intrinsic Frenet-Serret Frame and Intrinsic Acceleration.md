---
type: concept
subject: Engineering Mechanics
unit: 1
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 1 - Fundamentals and Particle Kinematics
tags:
  - theory
  - key-concept
  - frenet-serret
  - osculating-plane
  - intrinsic-acceleration
difficulty: 2
prerequisites:
  - "Differential Geometry of Curves"
  - "Particle Kinematics"
summary: "Summarises the Frenet-Serret intrinsic triad, curvature and torsion relations, and tangential-normal acceleration decomposition."
---

# 📖 Concept: Intrinsic Frenet-Serret Frame and Intrinsic Acceleration

> **Key Takeaway in One Sentence:** The intrinsic basis $\{\mathbf{e}_t, \mathbf{e}_n, \mathbf{e}_b\}$ views motion directly from the geometric trajectory curve; velocity is strictly tangential ($\mathbf{v} = v\mathbf{e}_t$) and acceleration lies entirely within the osculating plane, split into a tangential component (speed variation) and a centripetal normal component ($\mathbf{a} = \dot{v}\mathbf{e}_t + \frac{v^2}{\rho}\mathbf{e}_n$).

---

## 🎯 1. Physical Principle and Intuition

Any moving aerospace vehicle (aircraft, launch vehicle, reentry capsule) undergoing curvilinear motion experiences two independent kinematic effects:
1. **Accelerating or braking along the flight path:** variation of speed $v(t)$.
2. **Turning or changing flight path direction:** necessitating a transverse centripetal force and acceleration directed toward the instantaneous center of curvature.

The **Frenet-Serret triad** cleanly uncouples these two physical mechanisms without relying on external coordinate frames.

---

## 📐 2. The Intrinsic Frenet-Serret Triad
Parameterized by arc length $s$ ($ds = \|d\mathbf{r}\|$), the moving orthonormal triad $\{\mathbf{e}_t, \mathbf{e}_n, \mathbf{e}_b\}$ satisfies the Frenet-Serret equations with curvature $\kappa = 1/\rho$ and torsion $\tau$:
$$\boxed{\frac{d}{ds}\begin{bmatrix} \mathbf{e}_t \\ \mathbf{e}_n \\ \mathbf{e}_b \end{bmatrix} = \begin{bmatrix} 0 & \kappa & 0 \\ -\kappa & 0 & \tau \\ 0 & -\tau & 0 \end{bmatrix} \begin{bmatrix} \mathbf{e}_t \\ \mathbf{e}_n \\ \mathbf{e}_b \end{bmatrix}}$$
Used to analyze 3D flight paths independent of external axes; full geometric definitions are in [[Topic 1 - Kinematics of a Point Particle#🎢 8. Trajectory and the Intrinsic Frenet-Serret Basis|8. Trajectory and the Intrinsic Frenet-Serret Basis]].

---

## 🔍 3. Intrinsic Velocity and Acceleration
Applying $\frac{d}{dt} = v\frac{d}{ds}$ confines both velocity and acceleration strictly to the osculating plane $\{\mathbf{e}_t, \mathbf{e}_n\}$ ($v_n = v_b = a_b \equiv 0$):
$$\boxed{\mathbf{v} = v\,\mathbf{e}_t, \qquad \mathbf{a} = \dot{v}\,\mathbf{e}_t + \frac{v^2}{\rho}\,\mathbf{e}_n}$$
Used to separate speed changes ($a_t = \ddot{s} = \dot{v}$) from turning ($a_n = \kappa v^2 = v^2/\rho$, zero on straight lines $\rho \to \infty$); full derivation and properties are in [[Topic 1 - Kinematics of a Point Particle#⚡ 9. Tangential and Normal Acceleration|9. Tangential and Normal Acceleration]].

---

## ⚠️ 5. Common Exam Pitfalls
> [!WARNING] Exam Precautions
> 1. Thinking normal acceleration points outwards: $\mathbf{e}_n$ **always points inwards** toward the center of curvature (concave side).
> 2. Assuming binormal acceleration can be non-zero: $\mathbf{a}$ has zero binormal component in any physical motion.

---

## 🔗 Related Concepts
* [[Topic 1 - Kinematics of a Point Particle|Topic 1: Fundamentals and Particle Kinematics]]
* [[Concept - Cartesian Cylindrical and Spherical Coordinate Systems|Concept: Coordinate Systems]]
