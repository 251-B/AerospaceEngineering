---
type: problem
subject: Aerospace Materials I
topic: "Unit 10: composite materials"
bank_id: P40
title: "Test 3 twin: aramid-epoxy rod under axial force"
category: mt3_problem
archetype: composite-test3
level: standard
unit: 10
difficulty: 2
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

# Bank P40 — Test 3 twin: aramid-epoxy rod under axial force

> [!info] Practice item, not an official exercise
> Twin of Problem 1 of Assessment Test 3 (2023-24): same three parts and method, new data and presentation. Method: Session 22, Slides 21–24 and 26–27; Session 21, Slide 43.

## Statement

Consider a aramid fibre-reinforced epoxy matrix composite with a 45% volume fraction of the matrix:

| Material | E (GPa) | σ (MPa) | ρ (g/cm³) |
| :--- | ---: | ---: | ---: |
| Epoxy matrix | 3.2 | 68.0 | 1.20 |
| Aramid (Kevlar 49) fibre | 131.0 | 3600.0 | 1.44 |

(a) Determine the modulus of elasticity in the longitudinal and transverse directions.
(b) Estimate the specific tensile strength of the composite.
(c) If a cylindrical rod with a diameter of 8 mm made of this composite is loaded in the longitudinal direction by a total axial force of 8.0 kN, determine the stress in each phase and the forces carried by the fibre and matrix phases, respectively. Assume isostrain conditions.

## Setup

#### Data table

| Quantity | Symbol | Value given | In SI |
| :--- | :--- | ---: | ---: |
| Matrix volume fraction | $V_m$ | $45\ \%$ | $0.45$ (dimensionless) |
| Fibre volume fraction | $V_f$ | $1 - V_m = 55\ \%$ | $0.55$ (dimensionless) |
| Matrix modulus | $E_m$ | $3.2\ \text{GPa}$ | $3.2\times10^{9}\ \text{Pa}$ |
| Fibre modulus | $E_f$ | $131.0\ \text{GPa}$ | $131\times10^{9}\ \text{Pa}$ |
| Matrix tensile strength | $\sigma_m$ | $68.0\ \text{MPa}$ | $68\times10^{6}\ \text{Pa}$ |
| Fibre tensile strength | $\sigma_f$ | $3600.0\ \text{MPa}$ | $3600\times10^{6}\ \text{Pa}$ |
| Matrix density | $\rho_m$ | $1.20\ \text{g/cm}^3$ | $1200\ \text{kg/m}^3$ |
| Fibre density | $\rho_f$ | $1.44\ \text{g/cm}^3$ | $1440\ \text{kg/m}^3$ |
| Rod diameter (part c) | $d$ | $8\ \text{mm}$ | $0.008\ \text{m}$ |
| Total axial force (part c) | $F_C$ | $8.0\ \text{kN}$ | $8000\ \text{N}$ |

#### Model

- Longitudinal loading is isostrain: $\varepsilon_C = \varepsilon_f = \varepsilon_m$, so $E_{C\parallel} = E_m V_m + E_f V_f$ and $\sigma_C = \sigma_m V_m + \sigma_f V_f$ [Session 22, Slides 21–22 and 26].
- Transverse loading is isostress: $\sigma_C = \sigma_f = \sigma_m$, so $\dfrac{1}{E_{C\perp}} = \dfrac{V_f}{E_f} + \dfrac{V_m}{E_m}$, that is $E_{C\perp} = \dfrac{E_f E_m}{E_m V_f + E_f V_m}$ [Session 22, Slides 23–24].
- Composite density by the rule of mixtures, $\rho_C = \rho_m V_m + \rho_f V_f$ [Session 22, Slide 27]; specific strength $\sigma_C/\rho_C$ [Session 21, Slide 43].
- Hypotheses: no porosity ($V_f + V_m = 1$), continuous aligned fibres, both phases linear elastic, perfect bonding.

## (a) Determine the modulus of elasticity in the longitudinal and transverse directions. [1.0 pts]

### Hint

Along the fibres both phases stretch together (isostrain); across them both carry the same stress (isostress). Get both volume fractions first, with $V_f + V_m = 1$.

### Checkpoint

- $E_{C\parallel} = 73.49\ \text{GPa}$
- $E_{C\perp} = 6.90\ \text{GPa}$

### Solution

#### Volume fractions

The statement gives the matrix fraction, $V_m = 0.45$, so with no porosity $V_f = 1 - V_m = 1 - 0.45 = 0.55$.

#### Longitudinal modulus (isostrain)

$$E_{C\parallel} = E_m V_m + E_f V_f = (3.2)(0.45) + (131)(0.55) = 1.44 + 72.05 = 73.49\ \text{GPa}$$

#### Transverse modulus (isostress)

$$E_{C\perp} = \frac{E_f E_m}{E_m V_f + E_f V_m} = \frac{(131)(3.2)}{(3.2)(0.55) + (131)(0.45)} = \frac{419.2}{1.76 + 58.95} = \frac{419.2}{60.71} = 6.90\ \text{GPa}$$

Units: $\text{GPa}\cdot\text{GPa}/\text{GPa} = \text{GPa}$. The two moduli differ by a factor $E_{C\parallel}/E_{C\perp} = 10.6$: the composite is strongly anisotropic.

## (b) Estimate the specific tensile strength of the composite. [1.0 pts]

### Hint

Specific strength is strength divided by density. Get both by the rule of mixtures, then put the density in $\text{kg/m}^3$ so the result comes out in $\text{N}\cdot\text{m/kg}$.

### Checkpoint

- $\sigma_C = 2010.6\ \text{MPa}$
- $\rho_C = 1.332\ \text{g/cm}^3 = 1332\ \text{kg/m}^3$
- $\sigma_C/\rho_C = 1509.5\ \text{kN}\cdot\text{m/kg}$

### Solution

#### Tensile strength of the composite

$$\sigma_C = \sigma_m V_m + \sigma_f V_f = (68)(0.45) + (3600)(0.55) = 30.6 + 1980 = 2010.6\ \text{MPa}$$

#### Density of the composite

$$\rho_C = \rho_m V_m + \rho_f V_f = (1.20)(0.45) + (1.44)(0.55) = 0.54 + 0.792 = 1.332\ \text{g/cm}^3 = 1332\ \text{kg/m}^3$$

#### Specific tensile strength

$$\frac{\sigma_C}{\rho_C} = \frac{2010.6\times10^{6}\ \text{Pa}}{1332\ \text{kg/m}^3} = 1.509	imes10^{6}\ \frac{\text{N}\cdot\text{m}}{\text{kg}} = 1509.5\ \frac{\text{kN}\cdot\text{m}}{\text{kg}}$$

Units: $\text{Pa}/(\text{kg/m}^3) = (\text{N/m}^2)(\text{m}^3/\text{kg}) = \text{N}\cdot\text{m/kg}$.

## (c) If a cylindrical rod with a diameter of 8 mm made of this composite is loaded in the longitudinal direction by a total axial force of 8.0 kN, determine the stress in each phase and the forces carried by the fibre and matrix phases, respectively. Assume isostrain conditions. [1.0 pts]

### Hint

The force is given, so find first the stress $\sigma_C = F_C/A$. Under isostrain each phase carries a share of the force proportional to $E_i V_i$, so $F_f/F_C = E_f V_f/E_{C\parallel}$.

### Checkpoint

- $A = 5.027\times10^{-5}\ \text{m}^2$, $\sigma_C = 159.2\ \text{MPa}$
- $F_f/F_C = 0.9804$
- $F_f = 7843\ \text{N}$, $F_m = 157\ \text{N}$
- $\sigma_f = 283.7\ \text{MPa}$, $\sigma_m = 6.93\ \text{MPa}$

### Solution

#### Area and stress on the rod

$$r = \frac{8}{2} = 4\ \text{mm} = 0.004\ \text{m}, \qquad A = \pi r^2 = \pi(0.004)^2 = 5.027\times10^{-5}\ \text{m}^2$$

The applied force is $F_C = 8.0\ \text{kN} = 8000\ \text{N}$, so the longitudinal stress is

$$\sigma_C = \frac{F_C}{A} = \frac{8000}{5.027\times10^{-5}} = 1.592\times10^{8}\ \text{Pa} = 159.2\ \text{MPa}$$

#### Share of the fibres

Each phase carries $F_i = \sigma_i A_i$, with $\sigma_i = E_i\varepsilon$ (same strain, isostrain) and $A_i = V_i A$ (aligned fibres: area fraction equals volume fraction). Dividing by $F_C = E_{C\parallel}\varepsilon A$:

$$\frac{F_f}{F_C} = \frac{E_f V_f}{E_{C\parallel}} = \frac{(131)(0.55)}{73.49} = 0.9804$$

#### Forces in fibre and matrix

$$F_f = 0.9804\,F_C = 0.9804 \times 8000 = 7843\ \text{N}$$

Since $F_C = F_f + F_m$:

$$F_m = F_C - F_f = 8000 - 7843 = 157\ \text{N}$$

Check: $F_m/F_C = E_m V_m/E_{C\parallel} = (3.2)(0.45)/73.49 = 0.0196$, and $0.0196 \times 8000 = 157\ \text{N}$.

#### Stress in each phase

Under isostrain both phases have the strain $\varepsilon = \sigma_C/E_{C\parallel} = (159.2\times10^{6})/(73.49\times10^{9}) = 2.166	imes10^{-3}$ (dimensionless), so

$$\sigma_f = E_f\varepsilon = (131\times10^{9})(2.166	imes10^{-3}) = 283.7\ \text{MPa}, \qquad \sigma_m = E_m\varepsilon = (3.2\times10^{9})(2.166	imes10^{-3}) = 6.93\ \text{MPa}$$

Check: $\sigma_f V_f + \sigma_m V_m = (283.7)(0.55) + (6.93)(0.45) = 159.2\ \text{MPa} = \sigma_C$.

## Interpretation

- The fibres take 98.0 % of the load although they are 55 % of the volume, because the load splits in proportion to $E_i V_i$, not to $V_i$. The strain is $\varepsilon = \sigma_C/E_{C\parallel} = 2.166	imes10^{-3}$, so the fibre stress is 283.7 MPa and the matrix stress 6.93 MPa, below the strengths 3600 and 68 MPa.
- Limiting cases: with $V_f \to 0$ every result returns to the matrix ($E = 3.2\ \text{GPa}$, $F_m = F_C$); with $E_m \to 0$, $E_{C\parallel} \to V_f E_f = 72.05\ \text{GPa}$, $F_f \to F_C$ and $E_{C\perp} \to 0$.
- Common mistakes: splitting the force by volume ($F_f = 0.55\,F_C = 4400\ \text{N}$); using the isostrain formula across the fibres (73.49 GPa instead of 6.90 GPa); dividing MPa by $\text{g/cm}^3$ without converting; using the diameter instead of the radius in $\pi r^2$ (four times the area).

## Verification

- E_par (GPa) | 3.2*0.45 + 131*0.55 | 73.49
- E_perp (GPa) | 131*3.2/(3.2*0.55 + 131*0.45) | 6.90
- sigma_C composite (MPa) | 68*0.45 + 3600*0.55 | 2010.6
- rho_C (kg/m^3) | 1200*0.45 + 1440*0.55 | 1332
- specific strength (kN*m/kg) | (68*0.45 + 3600*0.55)*1e6/(1200*0.45 + 1440*0.55)/1e3 | 1509.5
- A (m^2) | pi*0.004**2 | 5.027e-05
- sigma_C applied (MPa) | 8000/(pi*0.004**2)/1e6 | 159.2
- F_C (N) | 8.0e3 | 8000
- F_f over F_C | 131*0.55/(3.2*0.45 + 131*0.55) | 0.9804
- F_f (N) | 8000*131*0.55/(3.2*0.45 + 131*0.55) | 7843
- F_m (N) | 8000*3.2*0.45/(3.2*0.45 + 131*0.55) | 157
- sigma_f (MPa) | 131e9*(8000/(pi*0.004**2))/((3.2*0.45 + 131*0.55)*1e9)/1e6 | 283.7
- sigma_m (MPa) | 3.2e9*(8000/(pi*0.004**2))/((3.2*0.45 + 131*0.55)*1e9)/1e6 | 6.93
- anisotropy E_par over E_perp | (3.2*0.45 + 131*0.55)/(131*3.2/(3.2*0.55 + 131*0.45)) | 10.6

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
