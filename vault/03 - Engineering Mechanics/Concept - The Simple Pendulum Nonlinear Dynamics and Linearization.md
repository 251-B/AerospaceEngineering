---
type: concept
subject: Engineering Mechanics
unit: 2
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 2 - Point Particle Dynamics
concept: The Simple Pendulum — Nonlinear Dynamics and Linearization
tags:
  - concept
  - simple-pendulum
  - harmonic-oscillator
  - nonlinear-dynamics
  - linearization
summary: "Summarises the simple pendulum nonlinear equation of motion, rod tension, energy integral, equilibrium stability, and small-angle linearization."
---

# Concept: The Simple Pendulum — Nonlinear Dynamics and Linearization

## 1. Nonlinear Dynamics, Energy Integral, and Linearization
For a mass $m$ on a rigid massless rod of length $\ell$ with angle $\theta$ measured from the downward vertical ($\theta_* = 0$ stable, $\theta_* = \pm\pi$ unstable), polar force balance and mechanical energy conservation give:
$$\boxed{\ddot{\theta} + \frac{g}{\ell}\sin\theta = 0, \qquad T = m(g\cos\theta + \ell\dot{\theta}^2), \qquad E_0 = \frac{1}{2}m\ell^2\dot{\theta}^2 + mg\ell(1 - \cos\theta) = \text{const}}$$
For small oscillations ($|\theta| \ll 1$, $\sin\theta \approx \theta$), the equation linearizes to a harmonic oscillator $\ddot{\theta} + \omega_0^2\theta = 0$ with $\boxed{\omega_0 = \sqrt{g/\ell}}$ and period $T_0 = 2\pi\sqrt{\ell/g}$. Used as the benchmark 1-DOF nonlinear oscillator; full step-by-step derivation is in [[Topic 2 - Dynamics of a Point Particle, Equilibrium and Oscillations#🧮 10. Benchmark Case Study The Simple Pendulum (Slide 23 & Notes Sec. 4.7)|10. Benchmark Case Study: The Simple Pendulum]].
