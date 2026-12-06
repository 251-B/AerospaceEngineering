---
type: problem
subject: Aerospace Materials I
topic: "Unit 10: composite materials"
bank_id: P41
title: "Test 3 twin: carbon-PEEK square bar"
category: mt3_problem
archetype: composite-test3
level: standard
unit: 10
difficulty: 1
points: 3.0
time_minutes: 15
official: false
sources: "Problem written for the bank as a twin of Problem 1 of Assessment Test 3 2023-24 (group 45); not an official exercise. Verified with tools/materials_bank/verify_mt3.py"
tags:
  - problem-bank
  - midterm-3
  - unit-10
  - composite-materials
  - rule-of-mixtures
  - isostrain
  - isostress
---

# Bank P41 — Test 3 twin: carbon-PEEK square bar

> [!info] Practice item, not an official exercise
> Twin of Problem 1 of Assessment Test 3 (2023-24): same three parts and method, new data and presentation. Method: Session 22, Slides 21–24 and 26–27; Session 21, Slide 43.

## Statement

Consider a carbon fibre-reinforced PEEK matrix composite with a 60% volume fraction of the fibres:

| Material | E (GPa) | σ (MPa) | ρ (g/cm³) |
| :--- | ---: | ---: | ---: |
| PEEK matrix | 3.6 | 100.0 | 1.30 |
| High-modulus carbon fibre | 390.0 | 2500.0 | 1.85 |

(a) Determine the modulus of elasticity in the longitudinal and transverse directions.
(b) Estimate the specific tensile strength of the composite.
(c) If a bar of square cross-section, 8 mm x 8 mm, made of this composite is stressed in the longitudinal direction to 120 MPa, determine the forces in the fibre and matrix phases, respectively. Assume isostrain conditions.

## Setup

#### Data table

| Quantity | Symbol | Value given | In SI |
| :--- | :--- | ---: | ---: |
| Fibre volume fraction | $V_f$ | $60\ \%$ | $0.60$ (dimensionless) |
| Matrix volume fraction | $V_m$ | $1 - V_f = 40\ \%$ | $0.40$ (dimensionless) |
| Matrix modulus | $E_m$ | $3.6\ \text{GPa}$ | $3.6\times10^{9}\ \text{Pa}$ |
| Fibre modulus | $E_f$ | $390.0\ \text{GPa}$ | $390\times10^{9}\ \text{Pa}$ |
| Matrix tensile strength | $\sigma_m$ | $100.0\ \text{MPa}$ | $100\times10^{6}\ \text{Pa}$ |
| Fibre tensile strength | $\sigma_f$ | $2500.0\ \text{MPa}$ | $2500\times10^{6}\ \text{Pa}$ |
| Matrix density | $\rho_m$ | $1.30\ \text{g/cm}^3$ | $1300\ \text{kg/m}^3$ |
| Fibre density | $\rho_f$ | $1.85\ \text{g/cm}^3$ | $1850\ \text{kg/m}^3$ |
| Bar side (part c) | $a$ | $8\ \text{mm}\times 8\ \text{mm}$ | $0.008\ \text{m}$ |
| Longitudinal stress (part c) | $\sigma_C$ | $120\ \text{MPa}$ | $120\times10^{6}\ \text{Pa}$ |

#### Model

- Longitudinal loading is isostrain: $\varepsilon_C = \varepsilon_f = \varepsilon_m$, so $E_{C\parallel} = E_m V_m + E_f V_f$ and $\sigma_C = \sigma_m V_m + \sigma_f V_f$ [Session 22, Slides 21–22 and 26].
- Transverse loading is isostress: $\sigma_C = \sigma_f = \sigma_m$, so $\dfrac{1}{E_{C\perp}} = \dfrac{V_f}{E_f} + \dfrac{V_m}{E_m}$, that is $E_{C\perp} = \dfrac{E_f E_m}{E_m V_f + E_f V_m}$ [Session 22, Slides 23–24].
- Composite density by the rule of mixtures, $\rho_C = \rho_m V_m + \rho_f V_f$ [Session 22, Slide 27]; specific strength $\sigma_C/\rho_C$ [Session 21, Slide 43].
- Hypotheses: no porosity ($V_f + V_m = 1$), continuous aligned fibres, both phases linear elastic, perfect bonding.

## (a) Determine the modulus of elasticity in the longitudinal and transverse directions. [1.0 pts]

### Hint

Along the fibres both phases stretch together (isostrain); across them both carry the same stress (isostress). Get both volume fractions first, with $V_f + V_m = 1$.

### Checkpoint

- $E_{C\parallel} = 235.44\ \text{GPa}$
- $E_{C\perp} = 8.88\ \text{GPa}$

### Solution

#### Volume fractions

The statement gives the fibre fraction, $V_f = 0.60$, so with no porosity $V_m = 1 - V_f = 1 - 0.60 = 0.40$.

#### Longitudinal modulus (isostrain)

$$E_{C\parallel} = E_m V_m + E_f V_f = (3.6)(0.40) + (390)(0.60) = 1.44 + 234 = 235.44\ \text{GPa}$$

#### Transverse modulus (isostress)

$$E_{C\perp} = \frac{E_f E_m}{E_m V_f + E_f V_m} = \frac{(390)(3.6)}{(3.6)(0.60) + (390)(0.40)} = \frac{1404}{2.16 + 156} = \frac{1404}{158.16} = 8.88\ \text{GPa}$$

Units: $\text{GPa}\cdot\text{GPa}/\text{GPa} = \text{GPa}$. The two moduli differ by a factor $E_{C\parallel}/E_{C\perp} = 26.5$: the composite is strongly anisotropic.

## (b) Estimate the specific tensile strength of the composite. [1.0 pts]

### Hint

Specific strength is strength divided by density. Get both by the rule of mixtures, then put the density in $\text{kg/m}^3$ so the result comes out in $\text{N}\cdot\text{m/kg}$.

### Checkpoint

- $\sigma_C = 1540.0\ \text{MPa}$
- $\rho_C = 1.63\ \text{g/cm}^3 = 1630\ \text{kg/m}^3$
- $\sigma_C/\rho_C = 944.8\ \text{kN}\cdot\text{m/kg}$

### Solution

#### Tensile strength of the composite

$$\sigma_C = \sigma_m V_m + \sigma_f V_f = (100)(0.40) + (2500)(0.60) = 40 + 1500 = 1540.0\ \text{MPa}$$

#### Density of the composite

$$\rho_C = \rho_m V_m + \rho_f V_f = (1.30)(0.40) + (1.85)(0.60) = 0.52 + 1.11 = 1.63\ \text{g/cm}^3 = 1630\ \text{kg/m}^3$$

#### Specific tensile strength

$$\frac{\sigma_C}{\rho_C} = \frac{1540.0\times10^{6}\ \text{Pa}}{1630\ \text{kg/m}^3} = 9.448	imes10^{5}\ \frac{\text{N}\cdot\text{m}}{\text{kg}} = 944.8\ \frac{\text{kN}\cdot\text{m}}{\text{kg}}$$

Units: $\text{Pa}/(\text{kg/m}^3) = (\text{N/m}^2)(\text{m}^3/\text{kg}) = \text{N}\cdot\text{m/kg}$.

## (c) If a bar of square cross-section, 8 mm x 8 mm, made of this composite is stressed in the longitudinal direction to 120 MPa, determine the forces in the fibre and matrix phases, respectively. Assume isostrain conditions. [1.0 pts]

### Hint

Find the total force $F_C = \sigma_C A$. Under isostrain each phase carries a share of the force proportional to $E_i V_i$, so $F_f/F_C = E_f V_f/E_{C\parallel}$.

### Checkpoint

- $A = 6.400\times10^{-5}\ \text{m}^2$, $F_C = 7680\ \text{N}$
- $F_f/F_C = 0.9939$
- $F_f = 7633\ \text{N}$, $F_m = 47\ \text{N}$

### Solution

#### Total force on the bar

$$A = a^2 = (0.008\ \text{m})^2 = 6.400\times10^{-5}\ \text{m}^2$$

$$F_C = \sigma_C A = (120\times10^{6})(6.400\times10^{-5}) = 7680\ \text{N}$$

#### Share of the fibres

Each phase carries $F_i = \sigma_i A_i$, with $\sigma_i = E_i\varepsilon$ (same strain, isostrain) and $A_i = V_i A$ (aligned fibres: area fraction equals volume fraction). Dividing by $F_C = E_{C\parallel}\varepsilon A$:

$$\frac{F_f}{F_C} = \frac{E_f V_f}{E_{C\parallel}} = \frac{(390)(0.60)}{235.44} = 0.9939$$

#### Forces in fibre and matrix

$$F_f = 0.9939\,F_C = 0.9939 \times 7680 = 7633\ \text{N}$$

Since $F_C = F_f + F_m$:

$$F_m = F_C - F_f = 7680 - 7633 = 47\ \text{N}$$

Check: $F_m/F_C = E_m V_m/E_{C\parallel} = (3.6)(0.40)/235.44 = 0.0061$, and $0.0061 \times 7680 = 47\ \text{N}$.

## Interpretation

- The fibres take 99.4 % of the load although they are 60 % of the volume, because the load splits in proportion to $E_i V_i$, not to $V_i$. The strain is $\varepsilon = \sigma_C/E_{C\parallel} = 5.097	imes10^{-4}$, so the fibre stress is 198.8 MPa and the matrix stress 1.83 MPa, below the strengths 2500 and 100 MPa.
- Limiting cases: with $V_f \to 0$ every result returns to the matrix ($E = 3.6\ \text{GPa}$, $F_m = F_C$); with $E_m \to 0$, $E_{C\parallel} \to V_f E_f = 234\ \text{GPa}$, $F_f \to F_C$ and $E_{C\perp} \to 0$.
- Common mistakes: splitting the force by volume ($F_f = 0.60\,F_C = 4608\ \text{N}$); using the isostrain formula across the fibres (235.44 GPa instead of 8.88 GPa); dividing MPa by $\text{g/cm}^3$ without converting; treating the side as a diameter and using $\pi r^2$ (about 21 % too much area).

## Verification

- E_par (GPa) | 3.6*0.40 + 390*0.60 | 235.44
- E_perp (GPa) | 390*3.6/(3.6*0.60 + 390*0.40) | 8.88
- sigma_C composite (MPa) | 100*0.40 + 2500*0.60 | 1540.0
- rho_C (kg/m^3) | 1300*0.40 + 1850*0.60 | 1630
- specific strength (kN*m/kg) | (100*0.40 + 2500*0.60)*1e6/(1300*0.40 + 1850*0.60)/1e3 | 944.8
- A (m^2) | 0.008*0.008 | 6.400e-05
- F_C (N) | 120e6*0.008*0.008 | 7680
- F_f over F_C | 390*0.60/(3.6*0.40 + 390*0.60) | 0.9939
- F_f (N) | 120e6*0.008*0.008*390*0.60/(3.6*0.40 + 390*0.60) | 7633
- F_m (N) | 120e6*0.008*0.008*3.6*0.40/(3.6*0.40 + 390*0.60) | 47
- anisotropy E_par over E_perp | (3.6*0.40 + 390*0.60)/(390*3.6/(3.6*0.60 + 390*0.40)) | 26.5

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
