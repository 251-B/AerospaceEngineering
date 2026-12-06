---
type: problem
subject: Aerospace Materials I
topic: "Unit 8: ceramic materials"
bank_id: P45
title: "Zinc blende ZnS unit cell and density"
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
  - zinc-blende
  - unit-cell
  - density
---

# Bank P45 — Zinc blende ZnS unit cell and density

> [!info] Practice item, not an official exercise
> Twin of Problem 2 of Assessment Test 3 (2023-24, group 45, perovskite BaTiO₃), with a different contact geometry. Method: Session 16, Slide 9; the density formula of Topic 2.

## Statement

ZnS (zinc blende) can be described as an FCC packing of S²⁻ ions, in which Zn²⁺ ions occupy 1/2 of the tetrahedral sites. Calculate:

(a) The volume of the unit cell.

(b) The volumetric density expressed in g/cm³.

Data: $r(\text{Zn}^{2+}) = 0.074\ \text{nm}$, $r(\text{S}^{2-}) = 0.184\ \text{nm}$; $M(\text{Zn}) = 65.38\ \text{g/mol}$, $M(\text{S}) = 32.06\ \text{g/mol}$.

## Setup

#### Data

| Quantity | Symbol | Value given | In SI |
| :--- | :--- | ---: | ---: |
| Radius of Zn²⁺ | $r_{Zn}$ | $0.074\ \text{nm}$ | $7.40\times10^{-11}\ \text{m}$ |
| Radius of S²⁻ | $r_{S}$ | $0.184\ \text{nm}$ | $1.84\times10^{-10}\ \text{m}$ |
| Molar mass of Zn | $M_{Zn}$ | $65.38\ \text{g/mol}$ | $0.06538\ \text{kg/mol}$ |
| Molar mass of S | $M_{S}$ | $32.06\ \text{g/mol}$ | $0.03206\ \text{kg/mol}$ |
| Avogadro's number | $N_A$ | $6.023\times10^{23}\ \text{mol}^{-1}$ | $6.023\times10^{23}\ \text{mol}^{-1}$ |

#### Model

- Zinc blende: S²⁻ at the corners and face centres (FCC packing); Zn²⁺ in 4 of the 8 tetrahedral sites, at $(\frac14,\frac14,\frac14)$ and its equivalents, each at the centre of a small cube of side $a/2$ [Session 16, Slide 9].
- Each Zn²⁺ touches the S²⁻ at the nearest corner, along a quarter of the body diagonal: $\dfrac{\sqrt3\,a}{4} = r_{Zn} + r_S$.
- Density of a crystal: $\rho = \dfrac{\sum_i n_i M_i}{N_A\,V_{cell}}$, with $n_i$ the ions of each kind per cell (Topic 2).

## (a) The volume of the unit cell. [1.0 pts]

### Hint

The body diagonal of the cube has length $\sqrt3\,a$. What fraction of it separates a corner anion from the nearest cation?

### Checkpoint

- $a = 0.596\ \text{nm}$
- $V_{cell} = 0.212\ \text{nm}^3 = 2.12\times10^{-22}\ \text{cm}^3$

### Solution

#### Contact along the body diagonal

The body diagonal is the hypotenuse of a right triangle whose legs are a face diagonal $\sqrt2\,a$ and an edge $a$: $\sqrt{2a^2 + a^2} = \sqrt3\,a$. The cation at $(\frac14,\frac14,\frac14)$ lies a quarter of the way from the corner anion, so the cation–anion contact is $\frac{\sqrt3}{4}a$:

$$\frac{\sqrt3\,a}{4} = r_{Zn} + r_S \;\Rightarrow\; a = \frac{4(0.074 + 0.184)}{\sqrt3} = \frac{1.032}{1.7321} = 0.596\ \text{nm}$$

#### Check that the anions do not overlap

The nearest S²⁻–S²⁻ distance is half a face diagonal, $a/\sqrt2 = 0.421\ \text{nm} \ge 2r_S = 0.368\ \text{nm}$: no overlap, so the Zn–S contact fixes $a$.

#### Volume of the cell

$$V_{cell} = a^3 = (0.596)^3 = 0.212\ \text{nm}^3 = 2.12\times10^{-22}\ \text{cm}^3\quad(1\ \text{nm}^3 = 10^{-21}\ \text{cm}^3)$$

## (b) The volumetric density expressed in g/cm³. [1.0 pts]

### Hint

Count the ions in the cell with the share of each position (corner 1/8, edge 1/4, face 1/2, body centre 1), add their molar masses and divide by $N_A V_{cell}$.

### Checkpoint

- Per cell: 4 S²⁻, 4 Zn²⁺
- $\rho = 3.06\ \text{g/cm}^3$

### Solution

#### Ions in the cell

- S²⁻ at 8 corners and 6 face centres: $8\times\frac18 + 6\times\frac12 = 4$.
- Zn²⁺ in 4 tetrahedral sites fully inside the cell: $4\times1 = 4$ (half of the 8 tetrahedral sites).

Charge: $4(+2) + 4(-2) = 0$, neutral; 4 formula units per cell.

#### Density

$$\rho = \frac{4M_{Zn} + 4M_S}{N_A\,V_{cell}} = \frac{4(65.38) + 4(32.06)}{(6.023\times10^{23})(2.12\times10^{-22})} = \frac{389.76\ \text{g/mol}}{127.40\ \text{cm}^3/\text{mol}} = 3.06\ \text{g/cm}^3$$

Units: $(\text{g/mol})/(\text{mol}^{-1}\cdot\text{cm}^3) = \text{g/cm}^3$.

## Interpretation

- With 4 + 4 ions, the cell is the same as in rock salt but the cations sit in tetrahedral holes, which lowers the coordination from 6 to 4 and calls for a larger cell for the same radii.
- Limiting check: the measured density of ZnS (sphalerite) is about 4.1 g/cm³ (extension); the estimate is low because ionic radii overestimate $r_S$ in a covalent crystal (real $a = 0.541\ \text{nm}$).
- Common mistakes: using the edge as the contact, $a = 2(r_{Zn}+r_S) = 0.516\ \text{nm}$ (density 4.71 g/cm³); using $\sqrt3\,a/2$ instead of $\sqrt3\,a/4$; counting 8 cations (all tetrahedral sites).

## Verification

- a (nm) | 4*(0.074 + 0.184)/3**0.5 | 0.596
- anion distance a/sqrt2 (nm) | 4*(0.074 + 0.184)/3**0.5/2**0.5 | 0.421
- 2 r_S (nm) | 2*0.184 | 0.368
- V_cell (nm^3) | (4*(0.074 + 0.184)/3**0.5)**3 | 0.212
- cell mass (g/mol) | 4*65.38 + 4*32.06 | 389.76
- N_A V (cm^3/mol) | 6.023e23*(4*(0.074 + 0.184)/3**0.5)**3*1e-21 | 127.40
- rho (g/cm^3) | (4*65.38 + 4*32.06)/(6.023e23*(4*(0.074 + 0.184)/3**0.5)**3*1e-21) | 3.06
- wrong edge contact rho (g/cm^3) | (4*65.38 + 4*32.06)/(6.023e23*(2*(0.074 + 0.184))**3*1e-21) | 4.71

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
