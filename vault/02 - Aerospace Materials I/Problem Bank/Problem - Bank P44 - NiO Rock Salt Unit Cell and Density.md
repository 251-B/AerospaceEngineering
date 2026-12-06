---
type: problem
subject: Aerospace Materials I
topic: "Unit 8: ceramic materials"
bank_id: P44
title: "Rock salt NiO unit cell and density"
category: mt3_problem
archetype: ceramic-cell-density
level: standard
unit: 8
difficulty: 1
points: 2.0
time_minutes: 12
official: false
sources: "Problem written for the bank as a twin of Problem 2 of Assessment Test 3 2023-24 (group 45); not an official exercise. Verified with tools/materials_bank/verify_mt3.py"
tags:
  - problem-bank
  - midterm-3
  - unit-8
  - ceramic-materials
  - rock-salt
  - unit-cell
  - density
---

# Bank P44 — Rock salt NiO unit cell and density

> [!info] Practice item, not an official exercise
> Twin of Problem 2 of Assessment Test 3 (2023-24, group 45, perovskite BaTiO₃), with a different contact geometry. Method: Session 16, Slide 8; the density formula of Topic 2.

## Statement

NiO can be described as an FCC packing of O²⁻ ions, in which Ni²⁺ ions occupy all the octahedral sites. Calculate:

(a) The volume of the unit cell.

(b) The volumetric density expressed in g/cm³.

Data: $r(\text{Ni}^{2+}) = 0.069\ \text{nm}$, $r(\text{O}^{2-}) = 0.140\ \text{nm}$; $M(\text{Ni}) = 58.69\ \text{g/mol}$, $M(\text{O}) = 16.00\ \text{g/mol}$.

## Setup

#### Data

| Quantity | Symbol | Value given | In SI |
| :--- | :--- | ---: | ---: |
| Radius of Ni²⁺ | $r_{Ni}$ | $0.069\ \text{nm}$ | $6.90\times10^{-11}\ \text{m}$ |
| Radius of O²⁻ | $r_{O}$ | $0.140\ \text{nm}$ | $1.40\times10^{-10}\ \text{m}$ |
| Molar mass of Ni | $M_{Ni}$ | $58.69\ \text{g/mol}$ | $0.05869\ \text{kg/mol}$ |
| Molar mass of O | $M_{O}$ | $16.00\ \text{g/mol}$ | $0.016\ \text{kg/mol}$ |
| Avogadro's number | $N_A$ | $6.023\times10^{23}\ \text{mol}^{-1}$ | $6.023\times10^{23}\ \text{mol}^{-1}$ |

#### Model

- Rock salt: O²⁻ at the corners and face centres (FCC packing), Ni²⁺ in all four octahedral sites (body centre and the 12 edge centres) [Session 16, Slide 8].
- Cation and anion touch along the cube edge, which runs anion – cation – anion: $a = 2(r_{Ni} + r_O)$.
- Density of a crystal: $\rho = \dfrac{\sum_i n_i M_i}{N_A\,V_{cell}}$, with $n_i$ the ions of each kind per cell (Topic 2).

## (a) The volume of the unit cell. [1.0 pts]

### Hint

Along an edge the sequence is O²⁻ (corner), Ni²⁺ (edge centre), O²⁻ (corner). Which radii add up to $a$?

### Checkpoint

- $a = 0.418\ \text{nm}$
- $V_{cell} = 0.0730\ \text{nm}^3 = 7.30\times10^{-23}\ \text{cm}^3$

### Solution

#### Contact along the edge

Along one edge of length $a$ lie half an O²⁻ at each corner, and between them one Ni²⁺ at the edge centre: $a = r_O + 2r_{Ni} + r_O = 2(r_{Ni} + r_O)$ (corner to corner measured through the cation, anion–cation touching on both sides):

$$a = 2(0.069 + 0.140) = 0.418\ \text{nm}$$

#### Check that the anions do not overlap

Neighbouring O²⁻ along the face diagonal are separated by $\sqrt2\,a/2$ (the diagonal $\sqrt{a^2+a^2} = \sqrt2\,a$ is the hypotenuse, with two diameters in it): $\sqrt2\,a/2 = 0.296\ \text{nm} \ge 2r_O = 0.280\ \text{nm}$. They do not overlap, so the cation–anion contact fixes $a$.

#### Volume of the cell

$$V_{cell} = a^3 = (0.418)^3 = 0.0730\ \text{nm}^3 = 7.30\times10^{-23}\ \text{cm}^3\quad(1\ \text{nm}^3 = 10^{-21}\ \text{cm}^3)$$

## (b) The volumetric density expressed in g/cm³. [1.0 pts]

### Hint

Count the ions in the cell with the share of each position (corner 1/8, edge 1/4, face 1/2, body centre 1), add their molar masses and divide by $N_A V_{cell}$.

### Checkpoint

- Per cell: 4 Ni²⁺, 4 O²⁻
- $\rho = 6.79\ \text{g/cm}^3$

### Solution

#### Ions in the cell

- O²⁻ at 8 corners and 6 face centres: $8\times\frac18 + 6\times\frac12 = 4$.
- Ni²⁺ at the 12 edge centres and the body centre: $12\times\frac14 + 1 = 4$.

Charge: $4(+2) + 4(-2) = 0$, neutral; 4 formula units per cell.

#### Density

$$\rho = \frac{4M_{Ni} + 4M_O}{N_A\,V_{cell}} = \frac{4(58.69) + 4(16.00)}{(6.023\times10^{23})(7.30\times10^{-23})} = \frac{298.76\ \text{g/mol}}{43.99\ \text{cm}^3/\text{mol}} = 6.79\ \text{g/cm}^3$$

Units: $(\text{g/mol})/(\text{mol}^{-1}\cdot\text{cm}^3) = \text{g/cm}^3$.

## Interpretation

- Four formula units per cell, the same count as NaCl; the contact is along the edge here, not along the face diagonal as in the perovskite.
- Limiting check: the measured density of NiO is about 6.7 g/cm³ (extension), within 2% of the estimate.
- Common mistakes: using the face diagonal as the contact, $a = 2(r_{Ni}+r_O)/\sqrt2 = 0.296\ \text{nm}$ (density 19.2 g/cm³, impossible); counting only 1 formula unit; forgetting the $10^{-21}$ conversion.

## Verification

- a (nm) | 2*(0.069 + 0.140) | 0.418
- anion distance (nm) | 2*(0.069 + 0.140)*2**0.5/2 | 0.296
- 2 r_O (nm) | 2*0.140 | 0.280
- V_cell (nm^3) | (2*(0.069 + 0.140))**3 | 0.0730
- cell mass (g/mol) | 4*58.69 + 4*16.00 | 298.76
- N_A V (cm^3/mol) | 6.023e23*(2*(0.069 + 0.140))**3*1e-21 | 43.99
- rho (g/cm^3) | (4*58.69 + 4*16.00)/(6.023e23*(2*(0.069 + 0.140))**3*1e-21) | 6.79
- wrong face diagonal contact rho (g/cm^3) | (4*58.69 + 4*16.00)/(6.023e23*(2*(0.069 + 0.140)/2**0.5)**3*1e-21) | 19.2

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
