---
type: concept
subject: Engineering Mechanics
unit: 1
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 1 - Fundamentals and Particle Kinematics
tags:
  - theory
  - key-concept
  - cylindrical-coordinates
  - spherical-coordinates
  - particle-kinematics
difficulty: 2
prerequisites:
  - "Multivariable Calculus"
  - "Orthonormal Vector Bases"
summary: "Summarises cylindrical and latitude-convention spherical velocity and acceleration formulas and common coordinate exam pitfalls."
---

# 📖 Concept: Cartesian, Cylindrical, and Spherical Coordinate Systems

> **Key Takeaway in One Sentence:** Choosing the appropriate orthogonal curvilinear coordinate system tailors the mathematical description to the physical symmetries of the motion; the time-dependent rotation of moving unit vectors introduces characteristic inertial terms such as centripetal acceleration and Coriolis acceleration.

---

## 🎯 1. Physical Principle and Intuition

* **Cylindrical Coordinates $\{R, \theta, z\}$:** Naturally match problems with axisymmetry (turbomachinery, helicopter rotors, spin-stabilized rockets, vortex cores).
* **Spherical Coordinates $\{r, \theta, \phi\}$:** Naturally match central force problems and celestial mechanics (planetary orbits, ballistic trajectories, satellite ground tracks).

---

## 📐 2. Cylindrical Coordinates $\{R, \theta, z\}$
In the moving axisymmetric basis $\{\mathbf{e}_R, \mathbf{e}_\theta, \mathbf{e}_z\}$ ($\dot{\mathbf{e}}_R = \dot{\theta}\mathbf{e}_\theta$, $\dot{\mathbf{e}}_\theta = -\dot{\theta}\mathbf{e}_R$), particle velocity and acceleration combine linear, centripetal ($-R\dot{\theta}^2$), angular ($R\ddot{\theta}$), and Coriolis ($2\dot{R}\dot{\theta}$) terms:
$$\boxed{\mathbf{v}_0^P = \dot{R}\,\mathbf{e}_R + R\dot{\theta}\,\mathbf{e}_\theta + \dot{z}\,\mathbf{e}_z, \qquad \mathbf{a}_0^P = (\ddot{R} - R\dot{\theta}^2)\,\mathbf{e}_R + (R\ddot{\theta} + 2\dot{R}\dot{\theta})\,\mathbf{e}_\theta + \ddot{z}\,\mathbf{e}_z}$$
Used for rotors, vortices, and helical trajectories; full basis projections and derivations are in [[Topic 1 - Kinematics of a Point Particle#🌐 6. Orthogonal Curvilinear Coordinate Systems|6. Orthogonal Curvilinear Coordinate Systems]].

---

## 📐 3. Spherical Coordinates $\{r, \theta, \phi\}$
Using the course latitude convention ($\phi \in [-\pi/2, \pi/2]$ measured from the $Oxy$ equatorial plane, $\theta \in [0, 2\pi)$), the velocity and acceleration components in $\{\mathbf{e}_r, \mathbf{e}_\theta, \mathbf{e}_\phi\}$ are:
$$\boxed{\mathbf{v}_0^P = \dot{r}\,\mathbf{e}_r + r\dot{\theta}\cos\phi\,\mathbf{e}_\theta + r\dot{\phi}\,\mathbf{e}_\phi}$$
$$\boxed{a_r = \ddot{r} - r\dot{\theta}^2\cos^2\phi - r\dot{\phi}^2, \quad a_\theta = 2\dot{r}\dot{\theta}\cos\phi + r\ddot{\theta}\cos\phi - 2r\dot{\theta}\dot{\phi}\sin\phi, \quad a_\phi = 2\dot{r}\dot{\phi} + r\ddot{\phi} + r\dot{\theta}^2\cos\phi\sin\phi}$$
Used for central gravitational fields and 3D navigation; full basis vectors and derivatives are in [[Topic 1 - Kinematics of a Point Particle#🌐 6. Orthogonal Curvilinear Coordinate Systems|6. Orthogonal Curvilinear Coordinate Systems]].

---

## ⚠️ 4. Common Exam Pitfalls
> [!WARNING] Exam Precautions
> 1. Confusing radial cylindrical acceleration $a_R = \ddot{R} - R\dot{\theta}^2$ with intrinsic normal acceleration $a_n = v^2/\rho$. They only coincide for pure planar circles centered at the origin ($\dot{R}=0, R=\text{const}$).
> 2. Forgetting the factor 2 in the Coriolis term ($2\dot{R}\dot{\theta}$).
> 3. Confusing latitude $\phi$ with co-latitude $\psi = \pi/2 - \phi$: always check whether the angle is measured from the equator or the pole.

---

## 🔗 Related Concepts
* [[Topic 1 - Kinematics of a Point Particle|Topic 1: Fundamentals and Particle Kinematics]]
* [[Concept - Intrinsic Frenet-Serret Frame and Intrinsic Acceleration|Concept: Intrinsic Frenet-Serret Frame]]
