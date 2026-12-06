---
type: problem
subject: Aerospace Materials I
topic: "Unit 8: ceramic materials"
bank_id: P46
title: "Fluorite CaF2 unit cell and density"
category: mt3_problem
archetype: ceramic-cell-density
level: standard
unit: 8
difficulty: 2
points: 2.0
time_minutes: 12
official: false
sources: "Problem written for the bank as a twin of Problem 2 of Assessment Test 3 2023-24 (group 45); not an official exercise. Verified with tools/materials_bank/verify_mt3.py"
tags:
  - problem-bank
  - midterm-3
  - unit-8
  - ceramic-materials
  - fluorite
  - unit-cell
  - density
---

# Bank P46 — Fluorite CaF2 unit cell and density

> [!info] Practice item, not an official exercise
> Twin of Problem 2 of Assessment Test 3 (2023-24, group 45, perovskite BaTiO₃), with a different contact geometry. Method: Session 16, Slide 10; the density formula of Topic 2.

## Statement

Fluorite CaF₂ can be described as an FCC packing of Ca²⁺ ions, in which F⁻ ions occupy all the tetrahedral sites. Calculate:

(a) The volume of the unit cell.

(b) The volumetric density expressed in g/cm³.

Data: $r(\text{Ca}^{2+}) = 0.100\ \text{nm}$, $r(\text{F}^{-}) = 0.133\ \text{nm}$; $M(\text{Ca}) = 40.08\ \text{g/mol}$, $M(\text{F}) = 19.00\ \text{g/mol}$.

## Setup

#### Data

| Quantity | Symbol | Value given | In SI |
| :--- | :--- | ---: | ---: |
| Radius of Ca²⁺ | $r_{Ca}$ | $0.100\ \text{nm}$ | $1.00\times10^{-10}\ \text{m}$ |
| Radius of F⁻ | $r_{F}$ | $0.133\ \text{nm}$ | $1.33\times10^{-10}\ \text{m}$ |
| Molar mass of Ca | $M_{Ca}$ | $40.08\ \text{g/mol}$ | $0.04008\ \text{kg/mol}$ |
| Molar mass of F | $M_{F}$ | $19.00\ \text{g/mol}$ | $0.019\ \text{kg/mol}$ |
| Avogadro's number | $N_A$ | $6.023\times10^{23}\ \text{mol}^{-1}$ | $6.023\times10^{23}\ \text{mol}^{-1}$ |

#### Model

- Fluorite: Ca²⁺ at the corners and face centres (FCC packing); F⁻ in all 8 tetrahedral sites, at $(\pm\frac14,\pm\frac14,\pm\frac14)$ from the cube centre, i.e. at $(\frac14,\frac14,\frac14)$ and its equivalents [Session 16, Slide 10].
- Each F⁻ touches the Ca²⁺ at the nearest corner along a quarter of the body diagonal: $\dfrac{\sqrt3\,a}{4} = r_{Ca} + r_F$.
- Density of a crystal: $\rho = \dfrac{\sum_i n_i M_i}{N_A\,V_{cell}}$, with $n_i$ the ions of each kind per cell (Topic 2).

## (a) The volume of the unit cell. [1.0 pts]

### Hint

Same diagonal as in zinc blende, but now all 8 tetrahedral sites are filled. Find $a$, then check that the F⁻ ions along the edge do not overlap.

### Checkpoint

- $a = 0.538\ \text{nm}$
- $V_{cell} = 0.156\ \text{nm}^3 = 1.56\times10^{-22}\ \text{cm}^3$

### Solution

#### Contact along the body diagonal

The body diagonal is the hypotenuse of a right triangle with legs $\sqrt2\,a$ (face diagonal) and $a$ (edge), of length $\sqrt3\,a$. The nearest F⁻ is a quarter of it from the corner Ca²⁺:

$$\frac{\sqrt3\,a}{4} = r_{Ca} + r_F \;\Rightarrow\; a = \frac{4(0.100 + 0.133)}{\sqrt3} = \frac{0.932}{1.7321} = 0.538\ \text{nm}$$

#### Check that the anions do not overlap

Neighbouring F⁻ ions are $a/2$ apart (the cube of side $a/2$ they form): $a/2 = 0.269\ \text{nm} \ge 2r_F = 0.266\ \text{nm}$. It holds by a thin margin (1%); if it failed, the F–F contact would fix $a = 4r_F$ and the Ca–F contact would be loose.

#### Volume of the cell

$$V_{cell} = a^3 = (0.538)^3 = 0.156\ \text{nm}^3 = 1.56\times10^{-22}\ \text{cm}^3\quad(1\ \text{nm}^3 = 10^{-21}\ \text{cm}^3)$$

## (b) The volumetric density expressed in g/cm³. [1.0 pts]

### Hint

Count the ions in the cell with the share of each position (corner 1/8, edge 1/4, face 1/2, body centre 1), add their molar masses and divide by $N_A V_{cell}$.

### Checkpoint

- Per cell: 4 Ca²⁺, 8 F⁻ (4 CaF₂ formula units)
- $\rho = 3.33\ \text{g/cm}^3$

### Solution

#### Ions in the cell

- Ca²⁺ at 8 corners and 6 face centres: $8\times\frac18 + 6\times\frac12 = 4$.
- F⁻ in the 8 tetrahedral sites, all inside the cell: $8\times1 = 8$.

Charge: $4(+2) + 8(-1) = 0$, neutral.

#### Density

$$\rho = \frac{4M_{Ca} + 8M_F}{N_A\,V_{cell}} = \frac{4(40.08) + 8(19.00)}{(6.023\times10^{23})(1.56\times10^{-22})} = \frac{312.32\ \text{g/mol}}{93.84\ \text{cm}^3/\text{mol}} = 3.33\ \text{g/cm}^3$$

Units: $(\text{g/mol})/(\text{mol}^{-1}\cdot\text{cm}^3) = \text{g/cm}^3$.

## Interpretation

- Twice as many anions as cations, as the formula demands; all tetrahedral holes are filled, so the F⁻ form a simple cubic array inside the Ca²⁺ FCC lattice. For Li₂O (antifluorite) the roles swap.
- Limiting check: the measured density of CaF₂ is about 3.18 g/cm³ (extension), within 5% of the estimate.
- Common mistakes: using the edge as the contact, $a = 2(r_{Ca}+r_F) = 0.466\ \text{nm}$ (density 5.12 g/cm³); counting only 4 F⁻ (half of the tetrahedral sites, as in zinc blende); skipping the F–F overlap check.

## Verification

- a (nm) | 4*(0.100 + 0.133)/3**0.5 | 0.538
- anion distance a/2 (nm) | 4*(0.100 + 0.133)/3**0.5/2 | 0.269
- 2 r_F (nm) | 2*0.133 | 0.266
- V_cell (nm^3) | (4*(0.100 + 0.133)/3**0.5)**3 | 0.156
- cell mass (g/mol) | 4*40.08 + 8*19.00 | 312.32
- N_A V (cm^3/mol) | 6.023e23*(4*(0.100 + 0.133)/3**0.5)**3*1e-21 | 93.84
- rho (g/cm^3) | (4*40.08 + 8*19.00)/(6.023e23*(4*(0.100 + 0.133)/3**0.5)**3*1e-21) | 3.33
- wrong edge contact rho (g/cm^3) | (4*40.08 + 8*19.00)/(6.023e23*(2*(0.100 + 0.133))**3*1e-21) | 5.12

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
