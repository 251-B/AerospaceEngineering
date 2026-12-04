---
type: concept
subject: Engineering Mechanics
unit: 2
course_title: "Mechanics Applied to Aerospace Engineering"
topic: 2 - Point Particle Dynamics
concept: Conservation of Mechanical Energy and Energy Diagrams
tags:
  - concept
  - mechanical-energy
  - conservation-laws
  - energy-landscapes
  - turning-points
summary: "States mechanical energy conservation as a first integral and summarises allowed regions, forbidden zones, and turning points in 1D energy diagrams."
---

# Concept: Conservation of Mechanical Energy and Energy Diagrams

## 1. Conservation of Mechanical Energy and 1D Energy Landscapes
For total mechanical energy $E_0 = T_0 + V_0$, its rate of change equals non-conservative power $\frac{dE_0}{dt} = \mathbf{F}_N\cdot\mathbf{v}_0^P$; when $\mathbf{F}_N = \mathbf{0}$ or $\mathbf{F}_N \perp \mathbf{v}_0^P$, energy is a conserved first integral that maps 1D allowed regions ($E_0 \ge V_0(x)$), forbidden zones ($E_0 < V_0(x)$), and turning points ($E_0 = V_0$):
$$\boxed{E_0 = T_0 + V_0 = \text{constant}, \qquad v(x) = \sqrt{\frac{2\left(E_0 - V_0(x)\right)}{m_P}}}$$
Used to extract speeds and bounds of motion without solving the full second-order ODE; full derivation and examples are in [[Topic 2 - Dynamics of a Point Particle, Equilibrium and Oscillations#🔋 8. Conservation of Mechanical Energy and 1D Energy Landscapes (Slides 19–20)|8. Conservation of Mechanical Energy and 1D Energy Landscapes]].
