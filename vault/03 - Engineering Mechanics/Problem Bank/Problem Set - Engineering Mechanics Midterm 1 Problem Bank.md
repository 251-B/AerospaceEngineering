---
type: problem-set
subject: Engineering Mechanics
topic: "Units 1-5: Problem Bank for the Midterm 1 simulator"
tags:
  - problem-bank
  - problem-set
  - engineering-mechanics
---

# Problem Set — Engineering Mechanics Midterm 1 Problem Bank

The bank behind the Extra problems pages (1st Midterm: Concepts and Problems) and the Exam simulator of the portal. Each line is one note in this folder; `python tools/build_mechanics_bank.py` turns them into `subjects/engineering-mechanics/data/problems.json` and the two pages. Every item is checked with SymPy (`python scripts/verify_mechanics_problems.py`) and its sketch is drawn by `tools/figures/em_m1/`.

> [!info] What is official and what is practice
> None of these items is an official exercise. They are written for the portal in the style of the Midterm 1 papers (2011 to 2024) and of the true/false questions of the finals. The structure analysis is in `docs/midterm1_blueprint.md`.

## Midterm problems (10 points)

### Kinematics and coordinates (2)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| P01 | [[Problem - Bank P01 - Bead on a Vertical Helical Wire\|Bead on a vertical helical wire: Frenet triad, constant angular acceleration and the reaction]] | Standard exam level | 60 min | Unit 1 |
| P14 | [[Problem - Bank P14 - Spiral Trajectory at Constant Speed\|A spiral trajectory flown at constant speed: polar and intrinsic kinematics, a non-central force and zero power]] | Standard exam level | 60 min | Unit 1 |

### Dynamics and energy (1)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| P13 | [[Problem - Bank P13 - Capsule Descent with Two Parachute Stages\|Capsule descent under quadratic drag with two parachute stages: terminal speed, quadratures and the work of drag]] | Standard exam level | 60 min | Unit 2 |

### Constraints and reactions (3)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| P11 | [[Problem - Bank P11 - Pendulum Hauled Through a Ring\|Pendulum whose string is hauled through a ring: a rheonomic constraint, angular momentum and the work of the hauling force]] | High difficulty / trap | 60 min | Unit 3 |
| P12 | [[Problem - Bank P12 - Block on an Accelerating Turntable\|Block on an accelerating turntable: the friction cone, the instant of slip and the direction in which the block starts to slide]] | Standard exam level | 60 min | Unit 3 |
| P16 | [[Problem - Bank P16 - Particle on a Free Wedge\|Particle on a free wedge: a moving constraint, the reaction, momentum and energy, and the limit of a massless wedge]] | Standard exam level | 60 min | Unit 3 |

### Angular momentum and central forces (3)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| P02 | [[Problem - Bank P02 - Particle on a Smooth Paraboloid of Revolution\|Particle on a smooth paraboloid of revolution: axial angular momentum, circular orbits and radial oscillations]] | High difficulty / trap | 60 min | Unit 4 |
| P06 | [[Problem - Bank P06 - Precessing Orbit Under an Inverse-Cube Perturbation\|Precessing orbit under an attractive inverse-cube perturbation: Binet equation, circular orbits and apsidal advance]] | Standard exam level | 60 min | Unit 4 |
| P07 | [[Problem - Bank P07 - Insertion Orbit and Circularisation Impulse\|Insertion orbit and circularisation impulse: conic from the energy, apsides, apogee burn and time of flight]] | Standard exam level | 60 min | Unit 4 |

### Relative motion and inertia forces (5)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| P03 | [[Problem - Bank P03 - Bead on a Rotating Parabolic Wire\|Bead on a parabolic wire spinning about its axis: Coriolis side force, Jacobi integral and the critical rate]] | High difficulty / trap | 60 min | Unit 5 |
| P04 | [[Problem - Bank P04 - Radial Tube on a Turntable with Increasing Rate\|Radial tube on a turntable with increasing rate: Euler force, three regimes and the motor torque]] | Standard exam level | 60 min | Unit 5 |
| P05 | [[Problem - Bank P05 - Flight Pendulum on an Accelerating Support\|Flight pendulum on an accelerating support: inertia forces, equilibrium and a change of regime]] | Standard exam level | 60 min | Unit 5 |
| P10 | [[Problem - Bank P10 - Free Fall from a Tower on the Rotating Earth\|Free fall from a tower on the rotating Earth: eastward deflection, the order of the north-south effect and an upward shot]] | Standard exam level | 60 min | Unit 5 |
| P15 | [[Problem - Bank P15 - Relative Orbital Motion Near a Circular Target\|Relative orbital motion near a target on a circular orbit: Clohessy-Wiltshire equations, drift and a counter-intuitive rendezvous]] | High difficulty / trap | 60 min | Unit 5 |

### Equilibrium and oscillations (2)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| P08 | [[Problem - Bank P08 - Seismic Accelerometer on a Vibrating Base\|Seismic accelerometer on a vibrating base: inertia force, frequency response and the two operating regimes]] | Standard exam level | 60 min | Unit 2 |
| P09 | [[Problem - Bank P09 - Bead on a Vertical Hoop Held by a Spring\|Bead on a vertical hoop held by a spring: reaction, equilibria and a pitchfork bifurcation]] | High difficulty / trap | 60 min | Unit 2 |

## Conceptual questions (2 points)

### Kinematics and coordinates (1)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| C01 | [[Problem - Bank C01 - Intrinsic Acceleration on a Parabolic Helix\|Intrinsic acceleration on a parabolic helix: constant angular rate is not constant speed]] | Conceptual / fast | 15 min | Unit 1 |

### Dynamics and energy (2)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| C02 | [[Problem - Bank C02 - Motion in a Cubic Potential\|Motion in a cubic potential: a separatrix that is never crossed and an asymmetric well]] | Conceptual / fast | 15 min | Unit 2 |
| C03 | [[Problem - Bank C03 - Energy of a Pendulum Hanging from a Slider\|Energy of a pendulum hanging from a slider: one particle, the system, and a driven support]] | Conceptual / fast | 15 min | Unit 2 |

### Constraints and reactions (1)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| C06 | [[Problem - Bank C06 - Particle on a Moving Sphere\|Particle on a moving sphere: degrees of freedom, constraint type and the work of a smooth reaction]] | Conceptual / fast | 15 min | Unit 3 |

### Angular momentum and central forces (2)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| C04 | [[Problem - Bank C04 - Angular Momentum Beyond Central Forces\|Angular momentum under a non-central force and about a moving point]] | Conceptual / fast | 15 min | Unit 4 |
| C08 | [[Problem - Bank C08 - Apsidal Speeds and a Perigee Impulse\|Apsidal speeds and a perigee impulse: areal velocity, vis-viva and which apse moves]] | Conceptual / fast | 15 min | Unit 4 |

### Relative motion and inertia forces (1)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| C05 | [[Problem - Bank C05 - Work of Inertia Forces\|Work of inertia forces: the Coriolis force on a rotating rod and a free particle in an accelerating frame]] | Conceptual / fast | 15 min | Unit 5 |

### Equilibrium and oscillations (1)

| ID | Item | Level | Time | Unit |
| :--- | :--- | :--- | ---: | :--- |
| C07 | [[Problem - Bank C07 - Damped and Forced Oscillator\|Damped and forced oscillator: energy decay per period and where the amplitude really peaks]] | Conceptual / fast | 15 min | Unit 2 |

**Back to:** [[Engineering Mechanics MOC]]
