---
type: problem
subject: Aerospace Materials I
topic: "Unit 10: composite materials"
bank_id: P42
title: "Test 3 twin: boron-aluminium rod"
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

# Bank P42 — Test 3 twin: boron-aluminium rod

> [!info] Practice item, not an official exercise
> Twin of Problem 1 of Assessment Test 3 (2023-24): same three parts and method, new data and presentation. Method: Session 22, Slides 21–24 and 26–27; Session 21, Slide 43.

## Statement

Consider a boron fibre-reinforced aluminium matrix composite with a 50% volume fraction of the fibres:

| Material | E (GPa) | σ (MPa) | ρ (g/cm³) |
| :--- | ---: | ---: | ---: |
| Aluminium matrix | 70.0 | 90.0 | 2.70 |
| Boron fibre | 390.0 | 3600.0 | 2.35 |

(a) Determine the modulus of elasticity in the longitudinal and transverse directions.
(b) Estimate the specific tensile strength of the composite.
(c) If a cylindrical rod with a diameter of 6 mm made of this composite is stressed in the longitudinal direction to 300 MPa, determine the forces carried by the fibre and matrix phases, respectively, and the percentage of the load taken by the matrix. Assume isostrain conditions.

## Setup

#### Data table

| Quantity | Symbol | Value given | In SI |
| :--- | :--- | ---: | ---: |
| Fibre volume fraction | $V_f$ | $50\ \%$ | $0.50$ (dimensionless) |
| Matrix volume fraction | $V_m$ | $1 - V_f = 50\ \%$ | $0.50$ (dimensionless) |
| Matrix modulus | $E_m$ | $70.0\ \text{GPa}$ | $70\times10^{9}\ \text{Pa}$ |
| Fibre modulus | $E_f$ | $390.0\ \text{GPa}$ | $390\times10^{9}\ \text{Pa}$ |
| Matrix tensile strength | $\sigma_m$ | $90.0\ \text{MPa}$ | $90\times10^{6}\ \text{Pa}$ |
| Fibre tensile strength | $\sigma_f$ | $3600.0\ \text{MPa}$ | $3600\times10^{6}\ \text{Pa}$ |
| Matrix density | $\rho_m$ | $2.70\ \text{g/cm}^3$ | $2700\ \text{kg/m}^3$ |
| Fibre density | $\rho_f$ | $2.35\ \text{g/cm}^3$ | $2350\ \text{kg/m}^3$ |
| Rod diameter (part c) | $d$ | $6\ \text{mm}$ | $0.006\ \text{m}$ |
| Longitudinal stress (part c) | $\sigma_C$ | $300\ \text{MPa}$ | $300\times10^{6}\ \text{Pa}$ |

#### Model

- Longitudinal loading is isostrain: $\varepsilon_C = \varepsilon_f = \varepsilon_m$, so $E_{C\parallel} = E_m V_m + E_f V_f$ and $\sigma_C = \sigma_m V_m + \sigma_f V_f$ [Session 22, Slides 21–22 and 26].
- Transverse loading is isostress: $\sigma_C = \sigma_f = \sigma_m$, so $\dfrac{1}{E_{C\perp}} = \dfrac{V_f}{E_f} + \dfrac{V_m}{E_m}$, that is $E_{C\perp} = \dfrac{E_f E_m}{E_m V_f + E_f V_m}$ [Session 22, Slides 23–24].
- Composite density by the rule of mixtures, $\rho_C = \rho_m V_m + \rho_f V_f$ [Session 22, Slide 27]; specific strength $\sigma_C/\rho_C$ [Session 21, Slide 43].
- Hypotheses: no porosity ($V_f + V_m = 1$), continuous aligned fibres, both phases linear elastic, perfect bonding.

## (a) Determine the modulus of elasticity in the longitudinal and transverse directions. [1.0 pts]

### Hint

Along the fibres both phases stretch together (isostrain); across them both carry the same stress (isostress). Get both volume fractions first, with $V_f + V_m = 1$.

### Checkpoint

- $E_{C\parallel} = 230.00\ \text{GPa}$
- $E_{C\perp} = 118.70\ \text{GPa}$

### Solution

#### Volume fractions

The statement gives the fibre fraction, $V_f = 0.50$, so with no porosity $V_m = 1 - V_f = 1 - 0.50 = 0.50$.

#### Longitudinal modulus (isostrain)

$$E_{C\parallel} = E_m V_m + E_f V_f = (70)(0.50) + (390)(0.50) = 35 + 195 = 230.00\ \text{GPa}$$

#### Transverse modulus (isostress)

$$E_{C\perp} = \frac{E_f E_m}{E_m V_f + E_f V_m} = \frac{(390)(70)}{(70)(0.50) + (390)(0.50)} = \frac{27300}{35 + 195} = \frac{27300}{230} = 118.70\ \text{GPa}$$

Units: $\text{GPa}\cdot\text{GPa}/\text{GPa} = \text{GPa}$. The two moduli differ by a factor $E_{C\parallel}/E_{C\perp} = 1.9$: the composite is strongly anisotropic.

## (b) Estimate the specific tensile strength of the composite. [1.0 pts]

### Hint

Specific strength is strength divided by density. Get both by the rule of mixtures, then put the density in $\text{kg/m}^3$ so the result comes out in $\text{N}\cdot\text{m/kg}$.

### Checkpoint

- $\sigma_C = 1845.0\ \text{MPa}$
- $\rho_C = 2.525\ \text{g/cm}^3 = 2525\ \text{kg/m}^3$
- $\sigma_C/\rho_C = 730.7\ \text{kN}\cdot\text{m/kg}$

### Solution

#### Tensile strength of the composite

$$\sigma_C = \sigma_m V_m + \sigma_f V_f = (90)(0.50) + (3600)(0.50) = 45 + 1800 = 1845.0\ \text{MPa}$$

#### Density of the composite

$$\rho_C = \rho_m V_m + \rho_f V_f = (2.70)(0.50) + (2.35)(0.50) = 1.35 + 1.175 = 2.525\ \text{g/cm}^3 = 2525\ \text{kg/m}^3$$

#### Specific tensile strength

$$\frac{\sigma_C}{\rho_C} = \frac{1845.0\times10^{6}\ \text{Pa}}{2525\ \text{kg/m}^3} = 7.307	imes10^{5}\ \frac{\text{N}\cdot\text{m}}{\text{kg}} = 730.7\ \frac{\text{kN}\cdot\text{m}}{\text{kg}}$$

Units: $\text{Pa}/(\text{kg/m}^3) = (\text{N/m}^2)(\text{m}^3/\text{kg}) = \text{N}\cdot\text{m/kg}$.

## (c) If a cylindrical rod with a diameter of 6 mm made of this composite is stressed in the longitudinal direction to 300 MPa, determine the forces carried by the fibre and matrix phases, respectively, and the percentage of the load taken by the matrix. Assume isostrain conditions. [1.0 pts]

### Hint

Find the total force $F_C = \sigma_C A$. Under isostrain each phase carries a share of the force proportional to $E_i V_i$, so $F_f/F_C = E_f V_f/E_{C\parallel}$.

### Checkpoint

- $A = 2.827\times10^{-5}\ \text{m}^2$, $F_C = 8482\ \text{N}$
- $F_f/F_C = 0.8478$
- $F_f = 7192\ \text{N}$, $F_m = 1291\ \text{N}$
- $F_m/F_C = 15.2\ \%$

### Solution

#### Total force on the rod

$$r = \frac{6}{2} = 3\ \text{mm} = 0.003\ \text{m}, \qquad A = \pi r^2 = \pi(0.003)^2 = 2.827\times10^{-5}\ \text{m}^2$$

$$F_C = \sigma_C A = (300\times10^{6})(2.827\times10^{-5}) = 8482\ \text{N}$$

#### Share of the fibres

Each phase carries $F_i = \sigma_i A_i$, with $\sigma_i = E_i\varepsilon$ (same strain, isostrain) and $A_i = V_i A$ (aligned fibres: area fraction equals volume fraction). Dividing by $F_C = E_{C\parallel}\varepsilon A$:

$$\frac{F_f}{F_C} = \frac{E_f V_f}{E_{C\parallel}} = \frac{(390)(0.50)}{230.00} = 0.8478$$

#### Forces in fibre and matrix

$$F_f = 0.8478\,F_C = 0.8478 \times 8482 = 7192\ \text{N}$$

Since $F_C = F_f + F_m$:

$$F_m = F_C - F_f = 8482 - 7192 = 1291\ \text{N}$$

Check: $F_m/F_C = E_m V_m/E_{C\parallel} = (70)(0.50)/230.00 = 0.1522$, and $0.1522 \times 8482 = 1291\ \text{N}$.

#### Percentage of the load taken by the matrix

$$\frac{F_m}{F_C} = \frac{1291}{8482} = 15.2\ \% \quad\left(= \frac{E_m V_m}{E_{C\parallel}} = \frac{(70)(0.50)}{230.0}\right)$$

The matrix is 50 % of the volume but carries only 15.2 % of the load.

## Interpretation

- The fibres take 84.8 % of the load although they are 50 % of the volume, because the load splits in proportion to $E_i V_i$, not to $V_i$. The strain is $\varepsilon = \sigma_C/E_{C\parallel} = 1.304	imes10^{-3}$, so the fibre stress is 508.7 MPa and the matrix stress 91.30 MPa. The fibre is far below its strength of 3600 MPa, but the aluminium is just above its 90 MPa: at 300 MPa the matrix starts to yield, so the elastic load share holds only up to about 296 MPa, and beyond that the fibres take an even larger part of the load. Always compare the phase stresses with the phase strengths.
- Limiting cases: with $V_f \to 0$ every result returns to the matrix ($E = 70\ \text{GPa}$, $F_m = F_C$); with $E_m \to 0$, $E_{C\parallel} \to V_f E_f = 195\ \text{GPa}$, $F_f \to F_C$ and $E_{C\perp} \to 0$.
- Common mistakes: splitting the force by volume ($F_f = 0.50\,F_C = 4241\ \text{N}$); using the isostrain formula across the fibres (230.00 GPa instead of 118.70 GPa); dividing MPa by $\text{g/cm}^3$ without converting; using the diameter instead of the radius in $\pi r^2$ (four times the area).

## Verification

- E_par (GPa) | 70*0.50 + 390*0.50 | 230.00
- E_perp (GPa) | 390*70/(70*0.50 + 390*0.50) | 118.70
- sigma_C composite (MPa) | 90*0.50 + 3600*0.50 | 1845.0
- rho_C (kg/m^3) | 2700*0.50 + 2350*0.50 | 2525
- specific strength (kN*m/kg) | (90*0.50 + 3600*0.50)*1e6/(2700*0.50 + 2350*0.50)/1e3 | 730.7
- A (m^2) | pi*0.003**2 | 2.827e-05
- F_C (N) | 300e6*pi*0.003**2 | 8482
- F_f over F_C | 390*0.50/(70*0.50 + 390*0.50) | 0.8478
- F_f (N) | 300e6*pi*0.003**2*390*0.50/(70*0.50 + 390*0.50) | 7192
- F_m (N) | 300e6*pi*0.003**2*70*0.50/(70*0.50 + 390*0.50) | 1291
- matrix share (%) | 100*70*0.50/(70*0.50 + 390*0.50) | 15.2
- anisotropy E_par over E_perp | (70*0.50 + 390*0.50)/(390*70/(70*0.50 + 390*0.50)) | 1.9
- sigma_C at matrix yield onset (MPa) | 90*(0.5*390 + 0.5*70)/70 | 296

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
