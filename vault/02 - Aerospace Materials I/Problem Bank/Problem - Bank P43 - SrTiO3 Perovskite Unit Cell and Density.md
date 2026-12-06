---
type: problem
subject: Aerospace Materials I
topic: "Unit 8: ceramic materials"
bank_id: P43
title: "Perovskite SrTiO3 unit cell and density"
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
  - perovskite
  - unit-cell
  - density
---

# Bank P43 — Perovskite SrTiO3 unit cell and density

> [!info] Practice item, not an official exercise
> Twin of Problem 2 of Assessment Test 3 (2023-24, group 45, perovskite BaTiO₃), with a different contact geometry. Method: Session 16, Slide 12 (perovskite); the density formula of Topic 2.

## Statement

The perovskite SrTiO₃ can be described as an FCC packing of Sr²⁺ and O²⁻ ions, on which Ti⁴⁺ occupies 1/4 of the octahedral sites. Calculate:

(a) The volume of the unit cell.

(b) The volumetric density expressed in g/cm³.

Data: $r(\text{Sr}^{2+}) = 0.132\ \text{nm}$, $r(\text{O}^{2-}) = 0.140\ \text{nm}$, $r(\text{Ti}^{4+}) = 0.040\ \text{nm}$; $M(\text{Sr}) = 87.62\ \text{g/mol}$, $M(\text{O}) = 16.00\ \text{g/mol}$, $M(\text{Ti}) = 47.90\ \text{g/mol}$.

## Setup

#### Data

| Quantity | Symbol | Value given | In SI |
| :--- | :--- | ---: | ---: |
| Radius of Sr²⁺ | $r_{Sr}$ | $0.132\ \text{nm}$ | $1.32\times10^{-10}\ \text{m}$ |
| Radius of O²⁻ | $r_{O}$ | $0.140\ \text{nm}$ | $1.40\times10^{-10}\ \text{m}$ |
| Radius of Ti⁴⁺ | $r_{Ti}$ | $0.040\ \text{nm}$ | $4.00\times10^{-11}\ \text{m}$ |
| Molar mass of Sr | $M_{Sr}$ | $87.62\ \text{g/mol}$ | $0.08762\ \text{kg/mol}$ |
| Molar mass of O | $M_{O}$ | $16.00\ \text{g/mol}$ | $0.016\ \text{kg/mol}$ |
| Molar mass of Ti | $M_{Ti}$ | $47.90\ \text{g/mol}$ | $0.0479\ \text{kg/mol}$ |
| Avogadro's number | $N_A$ | $6.023\times10^{23}\ \text{mol}^{-1}$ | $6.023\times10^{23}\ \text{mol}^{-1}$ |

#### Model

- Perovskite ABO₃: Sr²⁺ at the corners and O²⁻ at the face centres form the FCC packing; Ti⁴⁺ sits in the octahedral site at the body centre, surrounded only by oxygen, 1 of the 4 octahedral sites of the cell [Session 16, Slide 12].
- The packing ions touch along the face diagonal: $a\sqrt2 = 2r_{Sr} + 2r_O$.
- Density of a crystal: $\rho = \dfrac{\sum_i n_i M_i}{N_A\,V_{cell}}$, with $n_i$ the ions of each kind per cell (Topic 2).

## (a) The volume of the unit cell. [1.0 pts]

### Hint

Which ions touch along the face diagonal? Get $a$ from that contact and cube it.

### Checkpoint

- $a = 0.385\ \text{nm}$
- $V_{cell} = 0.0569\ \text{nm}^3 = 5.69\times10^{-23}\ \text{cm}^3$

### Solution

#### Contact along the face diagonal

On one face the diagonal is the hypotenuse of a right triangle with two legs $a$, so its length is $\sqrt{a^2+a^2} = \sqrt2\,a$. Along it lie one Sr²⁺ radius, one O²⁻ diameter and another Sr²⁺ radius:

$$\sqrt2\,a = 2r_{Sr} + 2r_O \;\Rightarrow\; a = \frac{2(0.132) + 2(0.140)}{\sqrt2} = \frac{0.544}{1.4142} = 0.385\ \text{nm}$$

#### Check that Ti⁴⁺ fits

The Ti–O distance is $a/2 = 0.192\ \text{nm}$ (body centre to face centre). It must be at least $r_{Ti} + r_O = 0.180\ \text{nm}$: it is, so the Sr–O contact fixes $a$.

#### Volume of the cell

$$V_{cell} = a^3 = (0.385)^3 = 0.0569\ \text{nm}^3$$

With $1\ \text{nm} = 10^{-7}\ \text{cm}$, $1\ \text{nm}^3 = 10^{-21}\ \text{cm}^3$, so $V_{cell} = 5.69\times10^{-23}\ \text{cm}^3$.

## (b) The volumetric density expressed in g/cm³. [1.0 pts]

### Hint

Count the ions in the cell with the share of each position (corner 1/8, edge 1/4, face 1/2, body centre 1), add their molar masses and divide by $N_A V_{cell}$.

### Checkpoint

- Per cell: 1 Sr²⁺, 3 O²⁻, 1 Ti⁴⁺ (one SrTiO₃ formula unit)
- $\rho = 5.35\ \text{g/cm}^3$

### Solution

#### Ions in the cell

- Sr²⁺ at the 8 corners: $8\times\frac18 = 1$.
- O²⁻ at the 6 face centres: $6\times\frac12 = 3$.
- Ti⁴⁺ at the body centre: $1$.

Charge: $+2 + 4 - 3\times2 = 0$, neutral.

#### Density

$$\rho = \frac{M_{Sr} + 3M_O + M_{Ti}}{N_A\,V_{cell}} = \frac{87.62 + 3(16.00) + 47.90}{(6.023\times10^{23})(5.69\times10^{-23})} = \frac{183.52\ \text{g/mol}}{34.28\ \text{cm}^3/\text{mol}} = 5.35\ \text{g/cm}^3$$

Units: $(\text{g/mol})/(\text{mol}^{-1}\cdot\text{cm}^3) = \text{g/cm}^3$.

## Interpretation

- One formula unit per cell: the density is the formula mass over $N_A V_{cell}$. The Ti⁴⁺ only fits because $a/2 > r_{Ti}+r_O$; if it did not, the Ti–O contact would fix $a$ and the Sr–O contact would be loose.
- Limiting check: the measured density of SrTiO₃ is about 5.1 g/cm³ (extension), close to the hard-sphere estimate.
- Common mistakes: using the edge as the contact, $a = 2r_{Sr}+2r_O = 0.544\ \text{nm}$ (density 1.89 g/cm³); counting 4 Sr and 4 O as in a plain FCC; forgetting $1\ \text{nm}^3 = 10^{-21}\ \text{cm}^3$.

## Verification

- a (nm) | (2*0.132 + 2*0.140)/2**0.5 | 0.385
- a / 2 (nm) | (2*0.132 + 2*0.140)/2**0.5/2 | 0.192
- r_Ti + r_O (nm) | 0.040 + 0.140 | 0.180
- V_cell (nm^3) | ((2*0.132 + 2*0.140)/2**0.5)**3 | 0.0569
- formula mass (g/mol) | 87.62 + 3*16.00 + 47.90 | 183.52
- N_A V (cm^3/mol) | 6.023e23*((2*0.132 + 2*0.140)/2**0.5)**3*1e-21 | 34.28
- rho (g/cm^3) | (87.62 + 3*16.00 + 47.90)/(6.023e23*((2*0.132 + 2*0.140)/2**0.5)**3*1e-21) | 5.35
- wrong edge contact rho (g/cm^3) | (87.62 + 3*16.00 + 47.90)/(6.023e23*(2*0.132 + 2*0.140)**3*1e-21) | 1.89

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
