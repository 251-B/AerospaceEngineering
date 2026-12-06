---
type: problem
subject: Aerospace Materials I
topic: "Unit 10: composite materials"
bank_id: P37
title: "Test 3 2023-24, Problem 1: carbon fibre-polyester rod"
category: mt3_problem
archetype: composite-test3
level: standard
unit: 10
difficulty: 1
points: 3.0
time_minutes: 15
official: true
sources: "Problem 1 of Part II of Assessment Test 3, 2023-24, group 45 (key 'Assessment_Test3_2023-2024 G45_AeroMaterials solutions_vfinal.docx', p. 3), transcribed from photographs of the lecturer's projection and blackboard, class of 4 December 2026; not in sources/. Verified with tools/materials_bank/verify_mt3.py"
tags:
  - problem-bank
  - midterm-3
  - unit-10
  - composite-materials
  - rule-of-mixtures
  - isostrain
  - isostress
  - official-exam
---

# Bank P37 — Test 3 2023-24, Problem 1: carbon fibre-polyester rod

> [!info] Includes official exam adaptation
> Problem 1 of Part II of Assessment Test 3 (2023-24, group 45), solved by the lecturer in class on 4 December 2026, who said the 2026-27 test will be very similar. The statement is transcribed word for word from the projected key; the solution follows the key in the course order (data, model, calculation, checks), with the two slips of the key noted. Method: Session 22, Slides 21–24 and 26–27; Session 21, Slide 43.

## Statement

Consider a carbon fiber-reinforced polyester matrix composite with a 40% volume fraction of the matrix:

| Material | E (GPa) | σ (MPa) | ρ (g/cm³) |
| :--- | ---: | ---: | ---: |
| Polyester matrix | 4.0 | 60.0 | 1.15 |
| Carbon fiber | 200.0 | 2000.0 | 1.80 |

## Setup

#### Data

| Quantity | Symbol | Value given | In SI |
| :--- | :--- | ---: | ---: |
| Matrix volume fraction | $V_m$ | $40\ \%$ | $0.40$ (dimensionless) |
| Fibre volume fraction | $V_f$ | $1 - V_m = 60\ \%$ | $0.60$ (dimensionless) |
| Matrix modulus | $E_m$ | $4.0\ \text{GPa}$ | $4.0\times10^{9}\ \text{Pa}$ |
| Fibre modulus | $E_f$ | $200.0\ \text{GPa}$ | $200\times10^{9}\ \text{Pa}$ |
| Matrix tensile strength | $\sigma_m$ | $60.0\ \text{MPa}$ | $60.0\times10^{6}\ \text{Pa}$ |
| Fibre tensile strength | $\sigma_f$ | $2000.0\ \text{MPa}$ | $2.000\times10^{9}\ \text{Pa}$ |
| Matrix density | $\rho_m$ | $1.15\ \text{g/cm}^3$ | $1150\ \text{kg/m}^3$ |
| Fibre density | $\rho_f$ | $1.80\ \text{g/cm}^3$ | $1800\ \text{kg/m}^3$ |
| Rod diameter (part c) | $d$ | $12\ \text{mm}$ | $1.2\times10^{-2}\ \text{m}$ |
| Longitudinal stress (part c) | $\sigma_C$ | $50\ \text{MPa}$ | $50\times10^{6}\ \text{Pa}$ |

#### Model

- Longitudinal loading is isostrain: $\varepsilon_C = \varepsilon_f = \varepsilon_m$, so $E_{C\parallel} = E_m V_m + E_f V_f$ and $\sigma_C = \sigma_m V_m + \sigma_f V_f$ [Session 22, Slides 21–22 and 26].
- Transverse loading is isostress: $\sigma_C = \sigma_f = \sigma_m$, so $\dfrac{1}{E_{C\perp}} = \dfrac{V_f}{E_f} + \dfrac{V_m}{E_m}$, that is $E_{C\perp} = \dfrac{E_f E_m}{E_m V_f + E_f V_m}$ [Session 22, Slides 23–24].
- Composite density by the rule of mixtures, $\rho_C = \rho_m V_m + \rho_f V_f$ [Session 22, Slide 27]; specific strength $\sigma_C/\rho_C$ [Session 21, Slide 43].
- Hypotheses: no porosity ($V_f + V_m = 1$), continuous aligned fibres, both phases linear elastic, perfect bonding.

## (a) Determine the modulus of elasticity in the longitudinal and transverse directions. [1.0 pts]

### Hint

Along the fibres both phases stretch together (isostrain); across them both carry the same stress (isostress). Write $V_f = 1 - V_m$ first.

### Checkpoint

- $E_{C\parallel} = 121.6\ \text{GPa}$
- $E_{C\perp} = 9.71\ \text{GPa}$

### Solution

#### Volume fractions

The statement gives the matrix fraction, $V_m = 0.40$, so with no porosity $V_f = 1 - V_m = 1 - 0.40 = 0.60$.

#### Longitudinal modulus (isostrain)

$$E_{C\parallel} = E_m V_m + E_f V_f = (4.0)(0.40) + (200)(0.60) = 1.6 + 120 = 121.6\ \text{GPa}$$

#### Transverse modulus (isostress)

$$E_{C\perp} = \frac{E_f E_m}{E_m V_f + E_f V_m} = \frac{(200)(4.0)}{(4.0)(0.60) + (200)(0.40)} = \frac{800}{2.4 + 80} = \frac{800}{82.4} = 9.71\ \text{GPa}$$

Units: $\text{GPa}\cdot\text{GPa}/\text{GPa} = \text{GPa}$. The two moduli differ by a factor $121.6/9.71 = 12.5$: the composite is strongly anisotropic.

## (b) Estimate the specific tensile strength of the composite. [1.0 pts]

### Hint

Specific strength is strength divided by density. Get both by the rule of mixtures, then put the density in $\text{kg/m}^3$ so the result comes out in $\text{N}\cdot\text{m/kg}$.

### Checkpoint

- $\sigma_C = 1224\ \text{MPa}$
- $\rho_C = 1.54\ \text{g/cm}^3 = 1540\ \text{kg/m}^3$
- $\sigma_C/\rho_C = 794.8\ \text{kN}\cdot\text{m/kg}$

### Solution

#### Tensile strength of the composite

$$\sigma_C = \sigma_m V_m + \sigma_f V_f = (60)(0.40) + (2000)(0.60) = 24 + 1200 = 1224\ \text{MPa}$$

#### Density of the composite

$$\rho_C = \rho_m V_m + \rho_f V_f = (1.15)(0.40) + (1.80)(0.60) = 0.46 + 1.08 = 1.54\ \text{g/cm}^3 = 1540\ \text{kg/m}^3$$

#### Specific tensile strength

$$\frac{\sigma_C}{\rho_C} = \frac{1224\times10^{6}\ \text{Pa}}{1540\ \text{kg/m}^3} = 7.948\times10^{5}\ \frac{\text{N}\cdot\text{m}}{\text{kg}} = 794.8\ \frac{\text{kN}\cdot\text{m}}{\text{kg}}$$

Units: $\text{Pa}/(\text{kg/m}^3) = (\text{N/m}^2)(\text{m}^3/\text{kg}) = \text{N}\cdot\text{m/kg}$. The key writes the density on the blackboard as $1540\ \text{kg/cm}^3$; the unit is $\text{kg/m}^3$.

## (c) If a cylindrical rod with a diameter of 12 mm made of this composite is stressed in the longitudinal direction to 50 MPa, determine the forces in the fiber and matrix phases, respectively. Assume isostrain conditions. [1.0 pts]

### Hint

Find the total force $F_C = \sigma_C A$. Under isostrain each phase carries a share of the force proportional to $E_i V_i$, so $F_f/F_C = E_f V_f/E_{C\parallel}$.

### Checkpoint

- $A = 1.131\times10^{-4}\ \text{m}^2$, $F_C = 5655\ \text{N}$
- $F_f/F_C = 0.987$
- $F_f = 5580\ \text{N}$, $F_m = 74\ \text{N}$

### Solution

#### Total force on the rod

$$r = \frac{12}{2} = 6\ \text{mm} = 0.006\ \text{m}, \qquad A = \pi r^2 = \pi(0.006)^2 = 1.131\times10^{-4}\ \text{m}^2$$

$$F_C = \sigma_C A = (50\times10^{6})(1.131\times10^{-4}) = 5655\ \text{N}$$

#### Share of the fibres

Each phase carries $F_i = \sigma_i A_i$, with $\sigma_i = E_i\varepsilon$ (same strain, isostrain) and $A_i = V_i A$ (aligned fibres: area fraction equals volume fraction). Dividing by $F_C = E_{C\parallel}\varepsilon A$:

$$\frac{F_f}{F_C} = \frac{\sigma_f A_f}{\sigma_C A_C} = \frac{E_f\varepsilon A_f}{E_C\varepsilon A_C} = \frac{E_f V_f}{E_C} = \frac{(200)(0.60)}{121.6} = 0.987$$

#### Forces in fibre and matrix

$$F_f = 0.987\,F_C = 0.98684 \times 5655 = 5580\ \text{N}$$

Since $F_C = F_f + F_m$:

$$F_m = F_C - F_f = 5655 - 5580 = 74\ \text{N}$$

Check: $F_m/F_C = E_m V_m/E_C = (4.0)(0.40)/121.6 = 0.0132$, and $0.0132 \times 5655 = 74\ \text{N}$.

> [!warning] Discrepancy with the official solution
> The key gives $F_f = 5581\ \text{N}$ and $F_m = 73\ \text{N}$: it rounds the ratio to $0.987$ before multiplying and then subtracts. Kept unrounded, $F_f = 5580\ \text{N}$ and $F_m = 74.4\ \text{N}$. The key also prints "$F_f = 0.0987 \cdot F_c$" and "$F_m = 5664 - 5581$"; both are typing slips for $0.987$ and $5654$, as its own numbers show.

## Interpretation

- The fibres take 98.7 % of the load although they are 60 % of the volume, because the load splits in proportion to $E_i V_i$, not to $V_i$. The stresses show it directly: $\varepsilon = 50\times10^{6}/121.6\times10^{9} = 4.11\times10^{-4}$, so $\sigma_f = E_f\varepsilon = 82.2\ \text{MPa}$ and $\sigma_m = E_m\varepsilon = 1.64\ \text{MPa}$, far below the strengths 2000 and 60 MPa.
- Limiting cases: with $V_f \to 0$ every result returns to the polyester ($E = 4.0\ \text{GPa}$, $F_m = F_C$); with $E_m \to 0$, $E_{C\parallel} \to V_f E_f = 120\ \text{GPa}$, $F_f \to F_C$ and $E_{C\perp} \to 0$.
- Common mistakes: splitting the force by volume ($F_f = 0.60\,F_C = 3393\ \text{N}$); using the isostrain formula across the fibres ($121.6\ \text{GPa}$ instead of $9.71\ \text{GPa}$); dividing MPa by $\text{g/cm}^3$ without converting, which gives $794.8$ with the wrong unit; using the diameter instead of the radius in $\pi r^2$ (four times the area).

## Verification

- E_par (GPa) | 4.0*0.40 + 200*0.60 | 121.6
- E_perp (GPa) | 200*4.0/(4.0*0.60 + 200*0.40) | 9.71
- E_par over E_perp | (4.0*0.40 + 200*0.60)/(200*4.0/(4.0*0.60 + 200*0.40)) | 12.5
- sigma_C (MPa) | 60*0.40 + 2000*0.60 | 1224
- rho_C (kg/m^3) | 1150*0.40 + 1800*0.60 | 1540
- specific strength (kN*m/kg) | (60*0.40 + 2000*0.60)*1e6/(1150*0.40 + 1800*0.60)/1e3 | 794.8
- A (m^2) | pi*0.006**2 | 1.131e-4
- F_C (N) | 50e6*pi*0.006**2 | 5655
- F_f over F_C | 200*0.60/(4.0*0.40 + 200*0.60) | 0.9868
- F_f (N) | 50e6*pi*0.006**2*200*0.60/(4.0*0.40 + 200*0.60) | 5580
- F_m (N) | 50e6*pi*0.006**2*4.0*0.40/(4.0*0.40 + 200*0.60) | 74.4
- strain | 50e6/((4.0*0.40 + 200*0.60)*1e9) | 4.11e-4
- sigma_f (MPa) | 200e9*50e6/((4.0*0.40 + 200*0.60)*1e9)/1e6 | 82.2
- sigma_m (MPa) | 4.0e9*50e6/((4.0*0.40 + 200*0.60)*1e9)/1e6 | 1.64

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
