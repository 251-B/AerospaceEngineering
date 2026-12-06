---
type: problem
subject: Aerospace Materials I
topic: "Unit 8: ceramic materials"
bank_id: P38
title: "Test 3 2023-24, Problem 2: perovskite BaTiO3 unit cell"
category: mt3_problem
archetype: ceramic-cell-density
level: standard
unit: 8
difficulty: 1
points: 2.0
time_minutes: 12
official: true
sources: "Problem 2 of Part II of Assessment Test 3, 2023-24, group 45 (key 'Assessment_Test3_2023-2024 G45_AeroMaterials solutions_vfinal.docx', pp. 3-4), transcribed from photographs of the lecturer's projection and blackboard, class of 4 December 2026; not in sources/. The points of each part are not visible in the photographs (2 points assumed). Verified with tools/materials_bank/verify_mt3.py"
tags:
  - problem-bank
  - midterm-3
  - unit-8
  - ceramic-materials
  - perovskite
  - unit-cell
  - density
  - official-exam
---

# Bank P38 — Test 3 2023-24, Problem 2: perovskite BaTiO3 unit cell

> [!info] Includes official exam adaptation
> Problem 2 of Part II of Assessment Test 3 (2023-24, group 45), solved by the lecturer in class on 4 December 2026, who said the 2026-27 test will be very similar. The statement is transcribed word for word from the projected key; the solution follows the key (the cell drawn on the blackboard, the Ba–O contact along the face diagonal, the ion count and the density formula). The points of the two parts do not show in the photographs; 1 point each is assumed. Method: Session 16, Slide 12 (perovskite); the density formula of Topic 2.

## Statement

The Perovskite structure (BaTiO₃) can be described as an FCC packing of Ba²⁺ and O²⁻ ions, on which Ti⁴⁺ occupies 1/4 of the octahedral sites. Calculate:

Data: $r(\text{Ba}^{2+}) = 0.135\ \text{nm}$, $r(\text{O}^{2-}) = 0.140\ \text{nm}$, $r(\text{Ti}^{4+}) = 0.040\ \text{nm}$; $M(\text{Ba}) = 137.33\ \text{g/mol}$, $M(\text{O}) = 16.00\ \text{g/mol}$, $M(\text{Ti}) = 47.90\ \text{g/mol}$.

## Setup

#### Data

| Quantity | Symbol | Value given | In SI |
| :--- | :--- | ---: | ---: |
| Radius of Ba²⁺ | $r_{Ba}$ | $0.135\ \text{nm}$ | $1.35\times10^{-10}\ \text{m}$ |
| Radius of O²⁻ | $r_{O}$ | $0.140\ \text{nm}$ | $1.40\times10^{-10}\ \text{m}$ |
| Radius of Ti⁴⁺ | $r_{Ti}$ | $0.040\ \text{nm}$ | $4.0\times10^{-11}\ \text{m}$ |
| Molar mass of Ba | $M_{Ba}$ | $137.33\ \text{g/mol}$ | $0.13733\ \text{kg/mol}$ |
| Molar mass of O | $M_{O}$ | $16.00\ \text{g/mol}$ | $0.01600\ \text{kg/mol}$ |
| Molar mass of Ti | $M_{Ti}$ | $47.90\ \text{g/mol}$ | $0.04790\ \text{kg/mol}$ |
| Avogadro's number | $N_A$ | $6.023\times10^{23}\ \text{mol}^{-1}$ | $6.023\times10^{23}\ \text{mol}^{-1}$ |

#### Model

- Perovskite ABO₃: the large Ba²⁺ and the O²⁻ form the FCC packing together, Ba²⁺ at the corners and O²⁻ at the face centres; the small Ti⁴⁺ sits in the octahedral site at the body centre, surrounded only by oxygen, which is 1 of the 4 octahedral sites of the FCC cell [Session 16, Slide 12].
- Ions that form a close packing touch along the close-packed direction, the face diagonal of the FCC cell: $a\sqrt2 = 2r_{Ba} + 2r_O$ (as written on the blackboard).
- Density of a crystal: $\rho = \dfrac{\sum_i n_i M_i}{N_A\,V_{cell}}$, with $n_i$ the ions of each kind per cell (Topic 2).

## (a) The volume of the unit cell. [1.0 pts]

### Hint

Draw the cube: Ba²⁺ at the corners, O²⁻ at the face centres, Ti⁴⁺ at the body centre. Which ions touch along the face diagonal? Get $a$ from that contact and cube it.

### Checkpoint

- $a = 0.389\ \text{nm}$
- $V_{cell} = 0.0588\ \text{nm}^3 \approx 0.059\ \text{nm}^3 = 5.88\times10^{-23}\ \text{cm}^3$

### Solution

#### Contact along the face diagonal

On one face the diagonal runs corner (Ba²⁺) – face centre (O²⁻) – corner (Ba²⁺). The diagonal of a square of side $a$ is the hypotenuse of a right triangle with two legs $a$, so its length is $\sqrt{a^2 + a^2} = \sqrt2\,a$. Along it lie one Ba²⁺ radius, one O²⁻ diameter and another Ba²⁺ radius:

$$\sqrt2\,a = r_{Ba} + 2r_O + r_{Ba} = 2r_{Ba} + 2r_O$$

$$a = \frac{2(0.135) + 2(0.140)}{\sqrt2} = \frac{0.550}{1.4142} = 0.389\ \text{nm}$$

#### Check that Ti⁴⁺ fits

The Ti⁴⁺–O²⁻ distance runs from the body centre to a face centre, of length $a/2 = 0.1945\ \text{nm}$. It must be at least $r_{Ti} + r_O = 0.040 + 0.140 = 0.180\ \text{nm}$: it is ($0.1945 > 0.180$), so the Ba–O contact, not the Ti–O one, fixes $a$.

#### Volume of the cell

$$V_{cell} = a^3 = (0.389)^3 = 0.0588\ \text{nm}^3 \approx 0.059\ \text{nm}^3$$

With $1\ \text{nm} = 10^{-7}\ \text{cm}$, $1\ \text{nm}^3 = 10^{-21}\ \text{cm}^3$, so $V_{cell} = 5.88\times10^{-23}\ \text{cm}^3$.

## (b) The volumetric density expressed in g/cm³. [1.0 pts]

### Hint

Count the ions in the cell with the share of each position (corner 1/8, face 1/2, body centre 1), add their molar masses and divide by $N_A V_{cell}$.

### Checkpoint

- Per cell: 1 Ba²⁺, 3 O²⁻, 1 Ti⁴⁺ (one BaTiO₃ formula unit)
- $\rho = 6.58\ \text{g/cm}^3$ (the key, with $V_{cell}$ rounded to $5.9\times10^{-23}\ \text{cm}^3$: $6.56\ \text{g/cm}^3$)

### Solution

#### Ions in the cell

- Ba²⁺ at the 8 corners, each shared by 8 cells: $8\times\frac18 = 1$.
- O²⁻ at the 6 face centres, each shared by 2 cells: $6\times\frac12 = 3$.
- Ti⁴⁺ at the body centre, not shared: $1$.

The cell holds one BaTiO₃ unit and is neutral: $+2 + 4 - 3\times2 = 0$.

#### Density

$$\rho = \frac{1\cdot M_{Ba} + 3\cdot M_O + 1\cdot M_{Ti}}{N_A\,V_{cell}} = \frac{137.33 + 3(16.00) + 47.90}{(6.023\times10^{23})(5.88\times10^{-23})} = \frac{233.23\ \text{g/mol}}{35.43\ \text{cm}^3/\text{mol}} = 6.58\ \text{g/cm}^3$$

Units: $(\text{g/mol})/(\text{mol}^{-1}\cdot\text{cm}^3) = \text{g/cm}^3$.

> [!warning] Discrepancy with the official solution
> The key rounds the cell volume to $0.059\ \text{nm}^3$ before dividing and gets $\rho = 6.56\ \text{g/cm}^3$. Kept unrounded ($a = 0.3889\ \text{nm}$, $V_{cell} = 5.882\times10^{-23}\ \text{cm}^3$) the density is $6.58\ \text{g/cm}^3$. Both answers come from the same method; the difference is rounding only.

## Interpretation

- The cell holds exactly one formula unit, so the density is just the formula mass over $N_A$ times the cell volume. Only one of the four octahedral sites of the FCC cell is filled because the other three, at the edge centres, would sit next to Ba²⁺; filling one in four also keeps the charge balance of BaTiO₃.
- Limiting checks: the measured density of BaTiO₃ is about 6.0 g/cm³ (extension), close to the hard-sphere estimate; the contact model slightly overestimates the density when the real cell is a little larger.
- Common mistakes: using the edge as the contact, $a = 2r_{Ba} + 2r_O = 0.550\ \text{nm}$ (a cell 2.8 times larger in volume, density 2.33 g/cm³); taking 4 Ba and 4 O as in a plain FCC of one kind of ion; forgetting $1\ \text{nm}^3 = 10^{-21}\ \text{cm}^3$.

## Verification

- a (nm) | (2*0.135 + 2*0.140)/2**0.5 | 0.389
- a / 2 (nm) | (2*0.135 + 2*0.140)/2**0.5/2 | 0.1945
- V_cell (nm^3) | ((2*0.135 + 2*0.140)/2**0.5)**3 | 0.0588
- formula mass (g/mol) | 137.33 + 3*16.00 + 47.90 | 233.23
- N_A V (cm^3/mol) | 6.023e23*((2*0.135 + 2*0.140)/2**0.5)**3*1e-21 | 35.43
- rho (g/cm^3) | (137.33 + 3*16.00 + 47.90)/(6.023e23*((2*0.135 + 2*0.140)/2**0.5)**3*1e-21) | 6.58
- rho key rounding (g/cm^3) | (137.33 + 3*16.00 + 47.90)/(6.023e23*5.9e-23) | 6.56
- wrong edge contact rho (g/cm^3) | (137.33 + 3*16.00 + 47.90)/(6.023e23*(2*0.135 + 2*0.140)**3*1e-21) | 2.33

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
