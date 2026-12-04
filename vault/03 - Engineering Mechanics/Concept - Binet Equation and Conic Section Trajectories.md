---
type: concept
subject: Engineering Mechanics
unit: 4
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 4 - Angular Momentum and Central Forces
concept: Binet Equation and Conic Section Trajectories
tags:
  - concept
  - binet-equation
  - conic-sections
  - kepler-first-law
  - orbital-eccentricity
summary: "States the Binet reciprocal-radius ODE, its conic-section orbit solution, and eccentricity classification of orbits."
---

# Concept: Binet Equation and Conic Section Trajectories

## 1. Binet Equation and Conic-Section Solution
Substituting $u(\theta) \equiv 1/r(\theta)$ with $\dot{\theta} = h u^2$ transforms the nonlinear inverse-square radial equation into the linear Binet oscillator, whose solution (with $\theta = 0$ at pericenter, semi-latus rectum $p = h^2/\mu$, and eccentricity $e \ge 0$) is a conic section proving Kepler's 1st Law:
$$\boxed{\frac{d^2 u}{d\theta^2} + u = \frac{\mu}{h^2}, \qquad r(\theta) = \frac{p}{1 + e\cos\theta} = \frac{h^2/\mu}{1 + e\cos\theta}}$$
Used to find orbital shape $r(\theta)$ directly from initial state $(u_i, u_i')$; full derivation and integration constants are in [[Topic 4 - Angular Momentum and Central Forces#🔄 7. The Binet Equation & Proof of Kepler's 1st Law (Slide 13, Notes 8.4)|7. The Binet Equation & Proof of Kepler's 1st Law]].

---

## 2. Geometric Classification of Conic Sections
Eccentricity $e$ classifies orbits into circles ($e = 0$, $a = p$), ellipses ($0 < e < 1$, $a > 0$, bound), parabolas ($e = 1$, $a \to \infty$, escape threshold), and hyperbolas ($e > 1$, $a < 0$, unbound), with ellipse apsides $r_p = a(1 - e) = p/(1 + e)$, $r_a = a(1 + e) = p/(1 - e)$, $a = p/(1 - e^2)$, and $b = a\sqrt{1 - e^2}$. Full classification table and derivations are in [[Topic 4 - Angular Momentum and Central Forces#📉 8. Conic Section Trajectories & Classification (Slide 14, Notes 8.4)|8. Conic Section Trajectories & Classification]].
