---
type: problem
subject: Aerospace Materials I
topic: "Unit 10: composite materials"
bank_id: P39
title: "Test 3 twin: E-glass-epoxy rod"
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

# Bank P39 — Test 3 twin: E-glass-epoxy rod

> [!info] Practice item, not an official exercise
> Twin of Problem 1 of Assessment Test 3 (2023-24): same three parts and method, new data and presentation. Method: Session 22, Slides 21–24 and 26–27; Session 21, Slide 43.

## Statement

Consider a glass fibre-reinforced epoxy matrix composite with a 55% volume fraction of the fibres:

| Material | E (GPa) | σ (MPa) | ρ (g/cm³) |
| :--- | ---: | ---: | ---: |
| Epoxy matrix | 3.2 | 68.0 | 1.20 |
| E-glass fibre | 72.5 | 3450.0 | 2.58 |

(a) Determine the modulus of elasticity in the longitudinal and transverse directions.
(b) Estimate the specific tensile strength of the composite.
(c) If a cylindrical rod with a diameter of 10 mm made of this composite is stressed in the longitudinal direction to 40 MPa, determine the forces in the fibre and matrix phases, respectively. Assume isostrain conditions.

## Setup

#### Data table

| Quantity | Symbol | Value given | In SI |
| :--- | :--- | ---: | ---: |
| Fibre volume fraction | $V_f$ | $55\ \%$ | $0.55$ (dimensionless) |
| Matrix volume fraction | $V_m$ | $1 - V_f = 45\ \%$ | $0.45$ (dimensionless) |
| Matrix modulus | $E_m$ | $3.2\ \text{GPa}$ | $3.2\times10^{9}\ \text{Pa}$ |
| Fibre modulus | $E_f$ | $72.5\ \text{GPa}$ | $72.5\times10^{9}\ \text{Pa}$ |
| Matrix tensile strength | $\sigma_m$ | $68.0\ \text{MPa}$ | $68\times10^{6}\ \text{Pa}$ |
| Fibre tensile strength | $\sigma_f$ | $3450.0\ \text{MPa}$ | $3450\times10^{6}\ \text{Pa}$ |
| Matrix density | $\rho_m$ | $1.20\ \text{g/cm}^3$ | $1200\ \text{kg/m}^3$ |
| Fibre density | $\rho_f$ | $2.58\ \text{g/cm}^3$ | $2580\ \text{kg/m}^3$ |
| Rod diameter (part c) | $d$ | $10\ \text{mm}$ | $0.01\ \text{m}$ |
| Longitudinal stress (part c) | $\sigma_C$ | $40\ \text{MPa}$ | $40\times10^{6}\ \text{Pa}$ |

#### Model

- Longitudinal loading is isostrain: $\varepsilon_C = \varepsilon_f = \varepsilon_m$, so $E_{C\parallel} = E_m V_m + E_f V_f$ and $\sigma_C = \sigma_m V_m + \sigma_f V_f$ [Session 22, Slides 21–22 and 26].
- Transverse loading is isostress: $\sigma_C = \sigma_f = \sigma_m$, so $\dfrac{1}{E_{C\perp}} = \dfrac{V_f}{E_f} + \dfrac{V_m}{E_m}$, that is $E_{C\perp} = \dfrac{E_f E_m}{E_m V_f + E_f V_m}$ [Session 22, Slides 23–24].
- Composite density by the rule of mixtures, $\rho_C = \rho_m V_m + \rho_f V_f$ [Session 22, Slide 27]; specific strength $\sigma_C/\rho_C$ [Session 21, Slide 43].
- Hypotheses: no porosity ($V_f + V_m = 1$), continuous aligned fibres, both phases linear elastic, perfect bonding.

## (a) Determine the modulus of elasticity in the longitudinal and transverse directions. [1.0 pts]

### Hint

Along the fibres both phases stretch together (isostrain); across them both carry the same stress (isostress). Get both volume fractions first, with $V_f + V_m = 1$.

### Checkpoint

- $E_{C\parallel} = 41.31\ \text{GPa}$
- $E_{C\perp} = 6.75\ \text{GPa}$

### Solution

#### Volume fractions

The statement gives the fibre fraction, $V_f = 0.55$, so with no porosity $V_m = 1 - V_f = 1 - 0.55 = 0.45$.

#### Longitudinal modulus (isostrain)

$$E_{C\parallel} = E_m V_m + E_f V_f = (3.2)(0.45) + (72.5)(0.55) = 1.44 + 39.875 = 41.31\ \text{GPa}$$

#### Transverse modulus (isostress)

$$E_{C\perp} = \frac{E_f E_m}{E_m V_f + E_f V_m} = \frac{(72.5)(3.2)}{(3.2)(0.55) + (72.5)(0.45)} = \frac{232}{1.76 + 32.625} = \frac{232}{34.385} = 6.75\ \text{GPa}$$

Units: $\text{GPa}\cdot\text{GPa}/\text{GPa} = \text{GPa}$. The two moduli differ by a factor $E_{C\parallel}/E_{C\perp} = 6.1$: the composite is strongly anisotropic.

## (b) Estimate the specific tensile strength of the composite. [1.0 pts]

### Hint

Specific strength is strength divided by density. Get both by the rule of mixtures, then put the density in $\text{kg/m}^3$ so the result comes out in $\text{N}\cdot\text{m/kg}$.

### Checkpoint

- $\sigma_C = 1928.1\ \text{MPa}$
- $\rho_C = 1.959\ \text{g/cm}^3 = 1959\ \text{kg/m}^3$
- $\sigma_C/\rho_C = 984.2\ \text{kN}\cdot\text{m/kg}$

### Solution

#### Tensile strength of the composite

$$\sigma_C = \sigma_m V_m + \sigma_f V_f = (68)(0.45) + (3450)(0.55) = 30.6 + 1897.5 = 1928.1\ \text{MPa}$$

#### Density of the composite

$$\rho_C = \rho_m V_m + \rho_f V_f = (1.20)(0.45) + (2.58)(0.55) = 0.54 + 1.419 = 1.959\ \text{g/cm}^3 = 1959\ \text{kg/m}^3$$

#### Specific tensile strength

$$\frac{\sigma_C}{\rho_C} = \frac{1928.1\times10^{6}\ \text{Pa}}{1959\ \text{kg/m}^3} = 9.842	imes10^{5}\ \frac{\text{N}\cdot\text{m}}{\text{kg}} = 984.2\ \frac{\text{kN}\cdot\text{m}}{\text{kg}}$$

Units: $\text{Pa}/(\text{kg/m}^3) = (\text{N/m}^2)(\text{m}^3/\text{kg}) = \text{N}\cdot\text{m/kg}$.

## (c) If a cylindrical rod with a diameter of 10 mm made of this composite is stressed in the longitudinal direction to 40 MPa, determine the forces in the fibre and matrix phases, respectively. Assume isostrain conditions. [1.0 pts]

### Hint

Find the total force $F_C = \sigma_C A$. Under isostrain each phase carries a share of the force proportional to $E_i V_i$, so $F_f/F_C = E_f V_f/E_{C\parallel}$.

### Checkpoint

- $A = 7.854\times10^{-5}\ \text{m}^2$, $F_C = 3142\ \text{N}$
- $F_f/F_C = 0.9651$
- $F_f = 3032\ \text{N}$, $F_m = 109\ \text{N}$

### Solution

#### Total force on the rod

$$r = \frac{10}{2} = 5\ \text{mm} = 0.005\ \text{m}, \qquad A = \pi r^2 = \pi(0.005)^2 = 7.854\times10^{-5}\ \text{m}^2$$

$$F_C = \sigma_C A = (40\times10^{6})(7.854\times10^{-5}) = 3142\ \text{N}$$

#### Share of the fibres

Each phase carries $F_i = \sigma_i A_i$, with $\sigma_i = E_i\varepsilon$ (same strain, isostrain) and $A_i = V_i A$ (aligned fibres: area fraction equals volume fraction). Dividing by $F_C = E_{C\parallel}\varepsilon A$:

$$\frac{F_f}{F_C} = \frac{E_f V_f}{E_{C\parallel}} = \frac{(72.5)(0.55)}{41.31} = 0.9651$$

#### Forces in fibre and matrix

$$F_f = 0.9651\,F_C = 0.9651 \times 3142 = 3032\ \text{N}$$

Since $F_C = F_f + F_m$:

$$F_m = F_C - F_f = 3142 - 3032 = 109\ \text{N}$$

Check: $F_m/F_C = E_m V_m/E_{C\parallel} = (3.2)(0.45)/41.31 = 0.0349$, and $0.0349 \times 3142 = 109\ \text{N}$.

## Interpretation

- The fibres take 96.5 % of the load although they are 55 % of the volume, because the load splits in proportion to $E_i V_i$, not to $V_i$. The strain is $\varepsilon = \sigma_C/E_{C\parallel} = 9.682	imes10^{-4}$, so the fibre stress is 70.2 MPa and the matrix stress 3.10 MPa, below the strengths 3450 and 68 MPa.
- Limiting cases: with $V_f \to 0$ every result returns to the matrix ($E = 3.2\ \text{GPa}$, $F_m = F_C$); with $E_m \to 0$, $E_{C\parallel} \to V_f E_f = 39.875\ \text{GPa}$, $F_f \to F_C$ and $E_{C\perp} \to 0$.
- Common mistakes: splitting the force by volume ($F_f = 0.55\,F_C = 1728\ \text{N}$); using the isostrain formula across the fibres (41.31 GPa instead of 6.75 GPa); dividing MPa by $\text{g/cm}^3$ without converting; using the diameter instead of the radius in $\pi r^2$ (four times the area).

## Verification

- E_par (GPa) | 3.2*0.45 + 72.5*0.55 | 41.31
- E_perp (GPa) | 72.5*3.2/(3.2*0.55 + 72.5*0.45) | 6.75
- sigma_C composite (MPa) | 68*0.45 + 3450*0.55 | 1928.1
- rho_C (kg/m^3) | 1200*0.45 + 2580*0.55 | 1959
- specific strength (kN*m/kg) | (68*0.45 + 3450*0.55)*1e6/(1200*0.45 + 2580*0.55)/1e3 | 984.2
- A (m^2) | pi*0.005**2 | 7.854e-05
- F_C (N) | 40e6*pi*0.005**2 | 3142
- F_f over F_C | 72.5*0.55/(3.2*0.45 + 72.5*0.55) | 0.9651
- F_f (N) | 40e6*pi*0.005**2*72.5*0.55/(3.2*0.45 + 72.5*0.55) | 3032
- F_m (N) | 40e6*pi*0.005**2*3.2*0.45/(3.2*0.45 + 72.5*0.55) | 109
- anisotropy E_par over E_perp | (3.2*0.45 + 72.5*0.55)/(72.5*3.2/(3.2*0.55 + 72.5*0.45)) | 6.1

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
