---
type: problem-set
subject: Advanced Maths
unit: 7
topic: "Topic 7: Heat, Wave and Laplace Equations"
tags:
  - problem-set
  - solved-problems
---

# Problem Set - Chapter 7

Solved exercises of the official sheet `probls_ch7_2627.pdf` (UC3M, Advanced Mathematics 2026/27). Theory: [[Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series]]. Subject map: [[Advanced Maths MOC]]. All results are re-checked symbolically and numerically by `scripts/verify_ch7_all.py`.

1. [[Problem - Ch7-P1 Equilibrium Temperature Distributions of a Rod]]
2. [[Problem - Ch7-P2 Conservation of Thermal Energy in an Insulated Rod]]
3. [[Problem - Ch7-P3 Uniqueness for the Dirichlet Heat Problem by the Energy Method]]
4. [[Problem - Ch7-P4 Uniqueness for the Neumann Heat Problem]]
5. [[Problem - Ch7-P5 Heat Equation with Zero Temperature at the Ends]]
6. [[Problem - Ch7-P6 Heat Equation with Insulated Ends]]
7. [[Problem - Ch7-P7 Heat Equation in a Thin Circular Ring]]
8. [[Problem - Ch7-P8 Uniqueness for Laplace and Poisson Problems via the Divergence Theorem]]
9. [[Problem - Ch7-P9 Laplace Equation on a Rectangle with Dirichlet Data]]
10. [[Problem - Ch7-P10 Laplace Equation on a Rectangle with Neumann Data]]
11. [[Problem - Ch7-P11 Laplace Equation on the Unit Square]]
12. [[Problem - Ch7-P12 Laplace Equation in a Half Disc]]
13. [[Problem - Ch7-P13 Laplace Equation in a Quarter of a Ring]]
14. [[Problem - Ch7-P14 Uniqueness for the Wave Equation by the Energy Method]]
15. [[Problem - Ch7-P15 Vibrating String with Fixed Ends]]
16. [[Problem - Ch7-P16 Vibrations of a Rectangular Membrane]]
17. [[Problem - Ch7-P17 Vibrations of a Circular Membrane]]
18. [[Problem - Ch7-P18 Wave Equation with Damping and Potential Term]]
19. [[Problem - Ch7-P19 Damped Wave Equation Regimes]]

## Statement issues found while solving

- Exercise 1, part 4: no source $Q$ is stated; $Q = 0$ is assumed and flagged.
- Exercise 2: the boundary condition is written for $u_E$; it belongs to $u(x,t)$.
- Exercise 7: the ring has length $2L$; the domain is $-L<x<L$, not $0<x<L$.
- Exercise 9: all four sides are Dirichlet, so the compatibility condition and the free constant of the Neumann template (Exercise 10) do not exist.
