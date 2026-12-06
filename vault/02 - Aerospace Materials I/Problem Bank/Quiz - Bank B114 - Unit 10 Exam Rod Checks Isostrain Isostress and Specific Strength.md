---
type: quiz
subject: Aerospace Materials I
topic: "Unit 10: the checks of an exam rod: isostrain along the fibres, isostress across them, load share, phase stresses, rule of mixtures and specific strength units"
bank_id: B114
title: "Exam Rod Checks Isostrain Isostress and Specific Strength"
category: mt3_test_block
unit: 10
concepts:
  - u10-rod-model-choice
  - u10-rod-transverse-deformation
  - u10-rod-load-share-calc
  - u10-rod-stress-ratio
  - u10-rod-specific-strength-units
  - u10-rod-specific-strength-conversion
  - u10-rod-density-mixture
  - u10-rod-strength-matrix-term
  - u10-rod-matrix-modulus-change
  - u10-rod-anisotropy-false
difficulty: 2
sources: "Questions written for the bank in the style of Part I of Assessment Test III, aimed at the 2023-24 paper; not official exercises. Content from Session 21, Slide 43, and Session 22, Slides 19-28 (the unit conversion of Q6 is plain arithmetic, marked as extension)."
tags:
  - problem-bank
  - midterm-3
  - test-block
  - unit-10
---

# Bank B114 — Exam Rod Checks Isostrain Isostress and Specific Strength

> [!info] Practice item, not an official exercise
> Ten test questions written for the bank in the style of Part I of Assessment Test III, aimed at the 2023-24 paper (four options, one right answer; +0.5 right, -0.15 wrong). Content: Session 21, Slide 43, and Session 22, Slides 19-28.

## Q114.1 Which model for a rod loaded along the fibres

- id: B114-Q1
- concept_id: u10-rod-model-choice
- format: true-statement
- asks: classification

Which of the following statements about a unidirectional fibre composite rod pulled along the fibres is TRUE:

a) The fibres and matrix carry the same stress, and $1/E_{1C} = V_f/E_f + V_m/E_m$
b) The fibres and matrix stretch the same amount, and $E_{1C} = V_fE_f + (1-V_f)E_m$
c) The fibres and matrix carry the same stress, and $E_{1C} = V_fE_f + (1-V_f)E_m$
d) The fibres and matrix stretch the same amount, and $1/E_{1C} = V_f/E_f + V_m/E_m$

### Answer

b

### Explanation

Session 22, Slides 21-22: along the fibres, with a good bond, fibre, matrix and composite have the same strain (isostrain) and the forces add, giving the rule of mixtures $E_{1C} = V_fE_f + (1-V_f)E_m$.

- a) Gives the isostress condition and its harmonic formula, which belong to loading across the fibres.
- c) Pairs the right formula with the wrong condition: with equal stress in unequal-stiffness phases the strains could not match.
- d) Pairs the right condition with the harmonic formula of the transverse case.

### Source

Session 22, Slides 21-22.

## Q114.2 Which phase deforms more across the fibres

- id: B114-Q2
- concept_id: u10-rod-transverse-deformation
- format: what-happens
- asks: effect

A unidirectional fibre composite is loaded perpendicular to the fibres. Compared with the fibres, the matrix:

a) deforms less, because the fibres are stiffer and carry more of the stress
b) deforms the same amount, because both phases are bonded at the interface
c) deforms less, because it carries a lower stress than the fibres
d) deforms more, because both phases carry the same stress and the matrix has the lower modulus

### Answer

d

### Explanation

Session 22, Slides 23-25: across the fibres the layers act in series and carry the same stress, so $\varepsilon = \sigma/E$ is larger in the compliant matrix, and $\varepsilon_{2C} = V_f\varepsilon_{2f} + V_m\varepsilon_{2m}$ is dominated by the matrix; this is why the transverse modulus stays close to $E_m$.

- a) Applies the along-the-fibres picture (unequal stresses) to the transverse load.
- b) Equal strain is the longitudinal condition; across the fibres the equal quantity is the stress.
- c) Also assumes unequal stresses; with equal stress the stiffness alone decides the strain.

### Source

Session 22, Slides 23-25.

## Q114.3 Load share of the fibres

- id: B114-Q3
- concept_id: u10-rod-load-share-calc
- format: numeric
- asks: calculation
- calc: 0.4*200/(0.4*200 + 0.6*5)

A rod has $V_f = 0.40$ of continuous fibres with $E_f = 200\text{ GPa}$ in a matrix with $E_m = 5\text{ GPa}$, loaded along the fibres. The fraction of the total load carried by the fibres, $F_f/F_C = V_fE_f/E_{1C}$, is:

a) 0.96
b) 0.40
c) 0.60
d) 0.04

### Answer

a

### Explanation

Session 22, Slide 22 and Topic 10, Section 23: $E_{1C} = 0.40(200)+0.60(5) = 83\text{ GPa}$ and $F_f/F_C = 0.40\times200/83 = 80/83 = 0.96$. Dimensional check: the moduli cancel, the ratio is dimensionless and lies between 0 and 1.

- b) Uses the fibre volume fraction as the load fraction, forgetting that the fibres are 40 times stiffer than the matrix and carry far more than their share of volume.
- c) Gives the matrix volume fraction, mixing up which phase is asked.
- d) Is the matrix share of the load, $0.60\times5/83 = 0.04$.

### Source

Session 22, Slide 22; Topic 10, Section 23.

## Q114.4 Ratio of the phase stresses

- id: B114-Q4
- concept_id: u10-rod-stress-ratio
- format: complete-sentence
- asks: definition

For a composite loaded along continuous fibres, the ratio of the stress in the fibres to the stress in the matrix, $\sigma_f/\sigma_m$, equals:

a) $V_f/V_m$
b) $E_m/E_f$
c) $E_f/E_m$
d) 1

### Answer

c

### Explanation

Session 22, Slide 22: both phases have the same strain, $\sigma_f = E_f\varepsilon$ and $\sigma_m = E_m\varepsilon$, so $\sigma_f/\sigma_m = E_f/E_m$. For $E_f \gg E_m$ the fibres carry almost all the load.

- a) Confuses the stress ratio with the volume-fraction ratio; volume fractions only weight the forces.
- b) Inverts the modulus ratio, which would put the larger stress in the compliant matrix.
- d) Equal stress is the transverse (isostress) condition, not the longitudinal one.

### Source

Session 22, Slide 22; Topic 10, Section 23.

## Q114.5 Units of specific strength

- id: B114-Q5
- concept_id: u10-rod-specific-strength-units
- format: identify
- asks: definition

Specific strength is the strength divided by the density. Written in SI base units, its dimension is equivalent to:

a) N/m
b) m²/s²
c) kg/m²
d) m/s

### Answer

b

### Explanation

Session 21, Slide 43 (the chart is given in MJ/kg = m²/s²): $\text{Pa}/(\text{kg/m}^3) = \text{N}\cdot\text{m}/\text{kg} = \text{J/kg} = \text{m}^2/\text{s}^2$, since $1\text{ N} = 1\text{ kg}\cdot	ext{m/s}^2$.

- a) Is the unit of a surface energy or line load, not of stress divided by density.
- c) Is a mass per area, the unit of an areal density.
- d) Is the square root of the right unit, a velocity; it would apply to a wave speed, not to specific strength.

### Source

Session 21, Slide 43; Topic 10, Section 21.

## Q114.6 The g/cm³ conversion trap

- id: B114-Q6
- concept_id: u10-rod-specific-strength-conversion
- format: complete-sentence
- asks: application

A specific strength is quoted as a strength in MPa divided by a density in g/cm³. One unit of MPa/(g/cm³) is equal to:

a) 1 000 000 J/kg
b) 0.001 J/kg
c) 1 J/kg
d) 1000 J/kg, i.e. 1 kJ/kg

### Answer

d

### Explanation

Unit arithmetic (extension): $1\text{ MPa} = 10^6\text{ Pa}$ and $1\text{ g/cm}^3 = 10^3\text{ kg/m}^3$, so $10^6/10^3 = 10^3\text{ Pa}\cdot	ext{m}^3/\text{kg} = 10^3\text{ J/kg} = 1\text{ kJ/kg}$. Dividing MPa by g/cm³ already gives kJ/kg numerically; the density factor is $10^3$, not $10^6$.

- a) Converts the stress to pascals but leaves the density in g/cm³ as if it were kg/m³.
- b) Applies the density conversion in the wrong direction.
- c) Treats MPa/(g/cm³) as if it were already J/kg.

### Source

Session 21, Slide 43 (specific strength, units); the conversion factors are unit arithmetic (extension).

## Q114.7 Density of a composite

- id: B114-Q7
- concept_id: u10-rod-density-mixture
- format: true-statement
- asks: definition

Which of the following statements about the density of a fibre composite is TRUE:

a) It follows the rule of mixtures with volume fractions and lies between the densities of the matrix and the fibres
b) It follows the harmonic (isostress) mean of the densities of the matrix and the fibres
c) It is the mass-fraction average of the densities of the two phases
d) It can exceed that of the denser phase when the interface bond is strong

### Answer

a

### Explanation

Session 22, Slide 27: density is an additive property by volume, $\rho_C = V_f\rho_f + V_m\rho_m$, so a composite density lies between $\rho_m$ and $\rho_f$ and needs no isostrain or isostress assumption.

- b) The harmonic mean belongs to the transverse modulus; mass per unit volume simply adds.
- c) Weights the densities by mass fraction, which would give a wrong result; the weights must be volume fractions.
- d) A strong bond changes stress transfer, not density; a mean of two values cannot exceed the larger one.

### Source

Session 22, Slide 27; Session 21, Slide 4.

## Q114.8 Matrix term in the strength of a rod

- id: B114-Q8
- concept_id: u10-rod-strength-matrix-term
- format: complete-sentence
- asks: definition

In the rule of mixtures for the tensile strength of a unidirectional composite, $\sigma_C = \sigma_fV_f + (\ldots)(1-V_f)$, the matrix term uses:

a) the ultimate tensile strength of the matrix
b) zero, since the matrix does not carry any load
c) the matrix stress at the strain at which the fibres fracture, about its yield stress
d) the fibre strength multiplied by the ratio $E_m/E_f$

### Answer

c

### Explanation

Session 22, Slide 26: the fibres, the more brittle phase, fracture first; at that strain the matrix has only reached about its yield stress, so $\sigma_C = \sigma_fV_f + \sigma_{y,m}(1-V_f)$.

- a) Uses the matrix ultimate strength, which is reached only at a strain far larger than the fibre failure strain.
- b) Ignores the matrix contribution; the matrix still carries about its yield stress over its fraction of the area.
- d) Would give the matrix stress as $\sigma_f E_m/E_f$ at the fibre strength, but the matrix has yielded by then, so the elastic ratio no longer holds.

### Source

Session 22, Slide 26; Topic 10, Section 25.

## Q114.9 Changing the matrix modulus

- id: B114-Q9
- concept_id: u10-rod-matrix-modulus-change
- format: what-happens
- asks: effect

A rod of continuous fibres with $E_f \gg E_m$ and $V_f = 0.6$ is loaded along the fibres. If a stiffer matrix with twice the original $E_m$ is used, the longitudinal modulus $E_{1C}$ will:

a) double
b) be halved
c) stay exactly constant
d) change only slightly, because $E_{1C}\approx V_fE_f$

### Answer

d

### Explanation

Session 22, Slide 22: $E_{1C} = V_fE_f + (1-V_f)E_m \approx V_fE_f$ when $E_f \gg E_m$, so doubling $E_m$ adds only a small term and the fibres still control the longitudinal stiffness.

- a) Treats the composite modulus as proportional to the matrix modulus.
- b) Predicts a decrease for a stiffer matrix, against the additive formula.
- c) Exactly constant would need $V_m=0$; the matrix term is small but not zero.

### Source

Session 22, Slide 22; Topic 10, Section 23.

## Q114.10 Anisotropy of a unidirectional rod

- id: B114-Q10
- concept_id: u10-rod-anisotropy-false
- format: false-statement
- asks: comparison

Which one of the following statements about a unidirectional fibre composite is FALSE:

a) The longitudinal modulus is an upper bound of the modulus for the same fibre content
b) The transverse modulus is controlled by the fibres and is nearly $V_fE_f$
c) The material is anisotropic, with $E_{1C}$ different from $E_{2C}$
d) The transverse modulus stays close to $E_m$ until $V_f$ is large

### Answer

b

### Explanation

Session 22, Slides 25 and 27: isostrain gives the upper bound and isostress the lower bound, so $E_{1C} > E_{2C}$ and the material is anisotropic; across the fibres $E_{2C}\approx E_m/V_m$ and for E-glass/epoxy the curve stays near $E_m$ until $V_f$ is large. Option b describes the longitudinal modulus, so it is false for the transverse one.

- a) True: isostrain is the upper bound ($n=1$).
- c) True: the two moduli differ.
- d) True: this is the isostress behaviour of the E-glass/epoxy example.

### Source

Session 22, Slides 24-27; Topic 10, Sections 24 and 26.

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
