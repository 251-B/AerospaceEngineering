---
subject: Engineering Mechanics
topic: "Second Midterm (Quiz 2, rigid bodies): exam anatomy, frequency, gaps against the problem sheet and practice route"
type: exam-analysis
estado: active
sources:
  - "sources/cuatrimestre-1/03-engineering-mechanics/examenes/MECHANICS_SECONDPARTIAL_2011.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/examenes/MECHANICS_SECONDPARTIAL_2013.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/examenes/MECHANICS_SECONDPARTIAL_2014.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/examenes/MECHANICS_SECONDPARTIAL_2015.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/examenes/MECHANICS_SECONDPARTIAL_2017.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/examenes/MECHANICS_SECONDPARTIAL_2018.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/examenes/MECHANICS_SECONDPARTIAL_2019.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/examenes/MECHANICS_SECONDPARTIAL_2024.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/examenes/MECHANICS_FINALEXAM_2021_ORD.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/examenes/MECHANICS_FINALEXAM_2024_ORD_PROBLEMS.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
  - "sources/cuatrimestre-1/03-engineering-mechanics/schedule/weekly-planning-mechanics_G46.pdf"
tags:
  - midterm-2
  - exam-analysis
  - rigid-body
  - rules
---

# Engineering Mechanics Midterm 2 (Quiz 2): exam analysis and practice route

Scope: Quiz 2 of group 46 is on 2026-12-11 (1 hour) and covers the rigid-body part of the course: kinematics of rigid bodies, inertia properties, momentum and kinetic energy, rigid-body dynamics, constraints and systems of rigid bodies, and torque-free motion (`weekly-planning-mechanics_G46.pdf`, sessions 15 to 26). Problems solved in class this year: 1, 3, 4 (letter T), 5 (cone), 6, 8, 11, 13, 15, 17, 20, 24, 28, 32, 41 of `Problems.pdf` section 2.

Method: Claude analysed every past second midterm and the rigid-body parts of the finals; Antigravity (Gemini 4 Neon, read only) classified the 42 rigid-body problems of `Problems.pdf` (pp. 37-71) and their keys (pp. 77-81). Each agent then audited the other against the original files; disagreements were settled on the files and are recorded below. Related: [[Problem Set - Rigid Body Official Key]], [[Engineering Mechanics MOC]].

## Key finding: each quiz later becomes a sheet problem

| Quiz | Sheet problem | Solved in class 2026 | Complete official solution |
| :--- | :--- | :--- | :--- |
| 2011 (triangle, spring, G on a vertical guide) | P8 | yes | `MECHANICS_SECONDPARTIAL_2011.pdf`, pp. 2-4 |
| 2013 ("One Ring", attraction to Mordor) | P7 | no | only the partial key, `Problems.pdf` p. 78 |
| 2015 (plate with a hole rolling on a knob) | P23 | no | `MECHANICS_SECONDPARTIAL_2015.pdf`, pp. 1-2 |
| 2017 (Euler's coin) | P28 | yes | `MECHANICS_SECONDPARTIAL_2017.pdf`, pp. 1-3 |
| 2018 (free asteroid, Poinsot) | P30 | no | `MECHANICS_SECONDPARTIAL_2018.pdf`, pp. 2-3 |
| 2019 (two wheels of radius $a$ and $2a$ on one axle) | P33 | no | `MECHANICS_SECONDPARTIAL_2019.pdf`, pp. 1-3 |
| 2024 (ball rolling inside a fixed hollow hemisphere) | none | no | none in the repository |

Consequence: this year's quiz is most likely a new system, as in 2024, not a copy of a sheet problem. Prepare the method, not the solutions.

The same holds for the finals: 2012 EXTRA P3 = P9, 2013 ORD P2 = P19, 2015 ORD P2 = P22, 2016 EXTRA P2 = P24 (pegtop), 2016 ORD P2 = P25, 2018 ORD P2 = P29, 2019 ORD P2 = P31, and 2019 ORD (photo paper) Q3 = P35 (2018 ORD Q5 is a half-scale version of it). These finals carry complete official solutions for problems whose key in `Problems.pdf` is blank or partial.

## A. Exam anatomy and the 60-minute plan

Format: one problem, 10 points, 60 minutes ("10 points, 60 minutes", `SECONDPARTIAL_2015.pdf` p. 1), guided by 4 to 8 sub-questions. The quizzes have no true/false items; those appear in the finals.

| Year | Marks per sub-question |
| :--- | :--- |
| 2011 | G 1 · $I_G$ by integration 2 · equations of motion 2 · initial conditions and instantaneous axis 1 · equilibrium 3 · small oscillations 1 |
| 2013 | instantaneous axis · $T$ and $\mathbf H_G$ · force and moment of an attraction · inertia tensor from two conditions (no marks printed) |
| 2015 | $I_z$ · $\mathbf v_G$, $\mathbf a_G$ · rolling relation · equations of motion · reaction-free ODE · initial conditions (no marks printed) |
| 2017 | degrees of freedom 0.5 · kinematics 3.5 · no-slip constraint 1.5 · forces 1 · six equations and conservation laws 2 · steady case 1.5 |
| 2018 | basis 1.5 · angular velocity 1 · $T$ and inertia ellipsoid 2.5 · $\mathbf H_G$ and invariable plane 2 · tangency 1.5 · qualitative motion 1.5 |
| 2019 | mass, G and $I_G$ 1.5 · kinematics 2 · relation between the angles 1.5 · forces reduced to G 1.5 · six equations 1.5 · lift-off 1 · energy 0.5 · closed system 0.5 |
| 2024 | kinematics 3 · constraints and integrability 3 · forces reduced to G 2 · count equations and unknowns, hyperstatic 1 · energy 1 |

Time plan:

1. 0-7 min: read, draw one figure per simple rotation, write the chain of bases $B_0 \to B_1 \to B_2 \to B_b$, each in terms of the previous one.
2. 7-22 min: kinematics ($\mathbf r_G$, $\mathbf v_G$, $\mathbf a_G$, $\boldsymbol\omega$, $\boldsymbol\alpha$). Kinematics and constraints carry 35 to 60 % of the marks.
3. 22-30 min: constraints (no slip: velocity of the body point at contact is zero, projected in a basis) and whether they are integrable.
4. 30-37 min: forces and their moment about G.
5. 37-50 min: Newton-Euler equations.
6. 50-57 min: closing sub-questions (energy, degrees of freedom, closed system, particular case). They are cheap and independent: answer them even when the equations are unfinished.
7. 57-60 min: dimensional check.

Where time is lost:

- Expressing everything in $B_0$. The official solutions use mixed bases; the 2017 solution says it is not necessary to write the result in $B_0$.
- Differentiating in a moving basis: use the derivative in that basis plus the angular velocity of the basis crossed with the vector.
- The derivative of $\mathbf H_G$: project it in the basis where the inertia tensor is constant, as $\mathbf I_G\,\boldsymbol\alpha$ plus $\boldsymbol\omega$ crossed with $\mathbf I_G\,\boldsymbol\omega$.
- Expanding inertia components into numbers: name them $A$, $B$ (allowed in 2019).

Evolution: 2011-2015 are mostly planar (one angle, inertia by integration, equilibrium and small oscillations in 2011, reaction elimination in 2015); 2013 is 3D but instantaneous kinematics only. From 2017 on the quiz is 3D with chains of Euler angles (3-2-1 in 2017, 1-2-3 in 2018, 3-1-3 in 2024), rolling as a vector constraint, and questions on degrees of freedom, closure, hyperstaticity and energy. Exceptions: 2018 is torque-free motion only, and 2024 asks to count the equations, not to write them.

## B. Frequency matrix (7 quizzes: 2011, 2013, 2015, 2017, 2018, 2019, 2024)

| Block | Frequency | Years |
| :--- | :--- | :--- |
| 3D kinematics (chain of bases, angular velocity and acceleration, $\mathbf v_G$, $\mathbf a_G$) | 7/7 | all |
| Forces and their reduction to G | 6/7 | all but 2018 |
| Rolling without slip as a constraint | 5/7 | 2013, 2015, 2017, 2019, 2024 |
| Inertia tensor and Steiner (computed, not given) | 4/7 | 2011, 2013, 2015, 2019 |
| Newton-Euler equations written out | 4/7 | 2011, 2015, 2017, 2019 |
| Energy and first integrals, with justification | 4/7 | 2017, 2018, 2019, 2024 |
| Degrees of freedom, closed system, hyperstatic | 3/7 | 2017, 2019, 2024 |
| Instantaneous axis of rotation and velocity field | 2/7 | 2011, 2013 |
| Steady motion or lift-off | 2/7 | 2017, 2019 |
| Initial conditions | 2/7 | 2011, 2015 |
| Equilibrium and small oscillations | 1/7 | 2011 (and 2024 final, Problem 2) |
| Torque-free motion (Poinsot) | 1/7 | 2018 |
| Lagrange's equations | 0/7 | none in any exam or key (both agents checked) |

## C. Gaps between the exams and the class problems

| Exam | Class | Reason |
| :--- | :--- | :--- |
| 2011 = P8 | Direct | solved in class |
| 2017 = P28 | Direct | solved in class |
| 2015 = P23 | Variation with a twist | of P13 (class): internal rolling, the two angles turn at different rates |
| 2013 = P7 | Variation | of P1 and P6: instantaneous axis and $\mathbf H_G$ from data, with rolling |
| 2018 = P30 | Hybrid | 1-2-3 chain plus Poinsot; only session 24 (theory) covers it |
| 2019 = P33 | Hybrid | composite inertia, conical 3D rolling, lift-off and a system that is not closed; closest class problem is P11 |
| 2024 | Blind spot | see below |

Blind spots, by priority:

1. No-pivoting constraint and integrability (2024 quiz, sub-question 2, 3 points). Write the no-slip condition at the contact point (3 scalar equations) plus the component of the angular velocity along the contact normal equal to zero. A constraint is integrable when it reduces to a relation between coordinates (2019: $2\psi = \varphi$); the coin of 2017 is not.
2. Counting equations and unknowns, closed or hyperstatic (2019 Q8, 2024 Q4). In the sheet only P25, P31 and P33 ask it. Six equations per body plus the constraints, against coordinates plus reaction unknowns; two collinear reactions cannot be separated (2019).
3. Qualitative torque-free motion (2021 final, Q8, true/false): $\mathbf H_G$ is constant in $S_0$ but not in $S_b$; an axisymmetric body precesses with constant nutation (the statement "precession and nutation" is false); sign of spin and precession rates for an oblate body; stability about the major, minor and intermediate axes. The sheet has only P30, and the topic was taught in session 24, so it is a strong candidate this year.
4. Non-unique Euler angles and gimbal lock (2019 final Q5 with 3-2-1 angles, 2021 final Q7 with 2-1-3 angles). Not in the sheet.
5. Helical (screw) constraint (2024 final, Problem 2): the axial position and the angle are tied by the thread pitch, and the axial reaction force and the reaction torque about the bar are tied because together they do no work. No solution in the repository.
6. Inertia by symmetry tricks (finals: 2018 Q6 tetrahedron, 2019 Q6 two tangent spheres, 2021 Q6 half cube).
7. Central axis of a force system (2018 final Q7) and a rigid body carrying a moving particle (2020 EXTRA final, Problem 3: ring and bead).

## D. Archetypes, short questions and fatal errors

| Archetype | Problems | Fastest strategy |
| :--- | :--- | :--- |
| Velocity field and instantaneous axis | P1, P34, P35, P6, P7 | velocity field of the rigid body; rigidity check: the relative velocity of two points has no component along the segment joining them; minimum speed is the projection of any velocity on the angular velocity direction |
| 3D Euler chain | P2, P3, P11, P28, P30, P33 | angular velocity as the sum of the simple rotations, each along its own axis; project in the last intermediate basis |
| Inertia | P4, P5, P13, P15, P23, P33 | a hole is a negative mass; Steiner always through G, subtracting when moving towards G |
| Planar plates with spring, guide or rolling | P8, P9, P12, P13, P14, P23, P37, P39, P40 | moments about G, then eliminate the reactions (2015); with one degree of freedom and workless reactions, the energy integral gives the equation directly |
| 3D rolling | P11, P16, P18, P19, P22, P28, P31, P33, P42, 2024 quiz | no slip at the contact point in the contact basis; Euler equations about G in the basis where the inertia tensor is constant |
| Tops and gyroscopes | P17, P24, P32, P38 | with a fixed point, moments about it with Steiner to that point; first integrals: energy and the two conserved components of angular momentum |
| Torque-free bodies in space | P20, P21, P30 | $\mathbf H_G$ and $T$ constant; inertia ellipsoid and invariable plane |

Formulation: vector Newton-Euler always (the course method); the energy integral only to obtain a one-degree-of-freedom equation without reactions, or when the exam asks whether energy is conserved.

Recurring short questions: degrees of freedom with and without slip (coin: 5 against 3); is the constraint integrable; is mechanical energy conserved (yes when the reactions act on body points with zero velocity and the applied forces are conservative); is a component of the angular momentum conserved (2017: along $\mathbf k_3$); is the system closed; describe the motion qualitatively (Poinsot, lift-off when the normal reaction vanishes).

Fatal errors:

- Confusing the geometric contact point with the body point at contact: its velocity is zero but its acceleration is not (P11).
- Adding relative angular velocities without the one of the carrying body (P21).
- Steiner through a point other than G, or adding instead of subtracting.
- Differentiating $\mathbf H_G$ in a moving basis without the cross product term.
- Applying a spring force at G instead of at its attachment point (P8).
- Using bases that are not defined in terms of $\mathbf i_0, \mathbf j_0, \mathbf k_0$ (required in 2019).
- Errata of the key, `Problems.pdf` p. 78: P8 prints $y_G = \sqrt3/6$ without the factor $a$ (the 2011 solution, p. 2, has it); P7 writes the force as $+\beta M\,\mathbf r_0^G$ although the statement says Mordor attracts, which needs $-\beta$.

## E. Practice route

Level 1 (base):

- P1: instantaneous axis and sliding velocity.
- P35, and its half-scale version in the 2018 final Q5: rigidity and minimum speed.
- P34: pure rotation.
- P4 (letter T) and P5 (cone): Steiner towards G.
- P2: angular velocity with two bases.
- P6: $T$, $\mathbf H_G$ and change of pole.
- P10: curvilinear translation with zero angular velocity.

Level 2 (quiz level):

- P8 = 2011 quiz (full solution): equations of motion, equilibrium, small oscillations.
- P23 = 2015 quiz: internal rolling and reaction elimination.
- P13: hole and the two friction limits.
- P11: acceleration of the contact point.
- P30 = 2018 quiz: Poinsot.
- P24: pegtop (solution in the 2016 EXTRA final, pp. 6-8).
- P19: sphere and spring (solution in the 2013 ORD final).
- P20: conservation integrals.

Level 3 (timed, 60 minutes):

- P28 = 2017 quiz and P33 = 2019 quiz.
- P22 (solution in the 2015 ORD final) and P31 (solution in the 2019 ORD final): hyperstatic systems.
- P17 and P32: gyroscopic reactions.
- P42.
- The 2024 quiz in full (no solution: check it by counting equations and unknowns).
- The 2024 final, Problem 2 (screw constraint).
- The 2021 final, Q7 and Q8 (Euler angles and torque-free true/false).

Mock exams with a solution for self-marking: 2015, 2017, 2018 and 2019 quizzes.

## F. Coverage check

| Item | Status |
| :--- | :--- |
| `SECONDPARTIAL` 2011, 2013, 2015, 2017, 2018 (and V2), 2019 (and V2), 2024 | audited; the V2 files are copies with a one-page cover |
| `SECONDPARTIAL_2014` | mislabelled: it is the statement of the 2015-16 quiz (v.20151119) |
| 2024 quiz | no solution in the repository |
| Quizzes of 2012, 2016, 2020-2023 and 2025 | not in the repository |
| `Problems.pdf` P1-P42 and keys pp. 77-81 | audited; blank keys: 9, 12, 14-16, 19, 21-24, 28, 29, 31, 32, 34, 35, 37-42; several have complete solutions in the exam files (see the key finding) |
| Finals 2011-2024, rigid-body parts | audited; the 2021 and 2024 scans have no solution |
| 2020 EXTRA final (photos), 2019 ORD photo paper, 2011 ORD Problem 3 (helicopter blade) | read only by Antigravity |
| First midterms and `other-universities/` | out of scope |
