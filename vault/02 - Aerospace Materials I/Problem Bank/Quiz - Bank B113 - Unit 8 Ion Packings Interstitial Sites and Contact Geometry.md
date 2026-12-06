---
type: quiz
subject: Aerospace Materials I
topic: "Unit 8: ionic structures as packings of ions with cations in a fraction of the octahedral or tetrahedral sites, ions per cell and contact geometry"
bank_id: B113
title: "Ion Packings Interstitial Sites and Contact Geometry"
category: mt3_test_block
unit: 8
concepts:
  - u8-pack-perovskite-description
  - u8-pack-perovskite-quarter-reason
  - u8-pack-octahedral-count
  - u8-pack-perovskite-ions-per-cell
  - u8-pack-contact-direction
  - u8-pack-occupancy-pairing
  - u8-pack-tetra-charge
  - u8-pack-perovskite-ci
  - u8-pack-zincblende-full-fill
  - u8-pack-site-counts-compare
difficulty: 2
sources: "Questions written for the bank in the style of Part I of Assessment Test III, aimed at the 2023-24 paper; not official exercises. Content from Session 16, Slides 8-13, and Topic 8 (the contact direction and the site counts are marked as extensions in the note)."
tags:
  - problem-bank
  - midterm-3
  - test-block
  - unit-8
---

# Bank B113 — Ion Packings Interstitial Sites and Contact Geometry

> [!info] Practice item, not an official exercise
> Ten test questions written for the bank in the style of Part I of Assessment Test III, aimed at the 2023-24 paper (four options, one right answer; +0.5 right, -0.15 wrong). Content: Session 16, Slides 8-13.

## Q113.1 Perovskite described as a packing

- id: B113-Q1
- concept_id: u8-pack-perovskite-description
- format: identify
- asks: classification

Which description of the BaTiO₃ perovskite structure as a packing of ions is correct:

a) Ba²⁺ ions alone form the FCC packing and Ti⁴⁺ fills all the octahedral sites
b) O²⁻ ions alone form the FCC packing and Ti⁴⁺ fills half of the tetrahedral sites
c) Ba²⁺ and O²⁻ ions together form the FCC packing and Ti⁴⁺ fills one quarter of the octahedral sites
d) Ti⁴⁺ and O²⁻ ions form an HCP packing and Ba²⁺ fills two thirds of the octahedral sites

### Answer

c

### Explanation

Session 16, Slide 12: in the perovskite ABO₃ the large A cation and the oxygen ions share one FCC packing (A at the corners, O at the face centres) and the small B cation takes 1/4 of the octahedral sites, the body centre, with coordination 6.

- a) Treats the large Ba²⁺ as the only packed ion and fills every octahedral site; with all four sites filled the cell would hold four Ti⁴⁺ and could not be neutral.
- b) Gives the oxygen alone the packing and puts Ti⁴⁺ in tetrahedral sites; that is the pattern of zinc blende (half of the tetrahedral sites), not of perovskite.
- d) Describes corundum (HCP oxygen packing with Al³⁺ in 2/3 of the octahedral sites) with the perovskite ions substituted in.

### Source

Session 16, Slide 12; Topic 8, Section 7.

## Q113.2 Why Ti⁴⁺ takes only one octahedral site in four

- id: B113-Q2
- concept_id: u8-pack-perovskite-quarter-reason
- format: cause-effect
- asks: cause

In BaTiO₃ the Ti⁴⁺ cations occupy only one quarter of the octahedral sites of the FCC packing of Ba²⁺ and O²⁻ because:

a) only the body-centre site is surrounded by oxygen alone, while the edge-centre sites border large Ba²⁺ ions
b) Ti⁴⁺ is larger than Ba²⁺ and fits only the largest hole of the packing
c) the edge-centre octahedral sites are filled by additional O²⁻ ions
d) half of the octahedral sites must stay empty so that the Ba²⁺ ions can touch each other

### Answer

a

### Explanation

Topic 8, Section 7 (extension, site count): an FCC cell has four octahedral sites, the body centre and the 12 edge centres ($1 + 12\times\tfrac14 = 4$). Only the body centre has six oxygen neighbours; the edge centres touch Ba²⁺, so Ti⁴⁺ takes one site per cell, i.e. one in four, and the cell stays neutral ($+2+4-3\times2=0$ for the Ca analogue; $+2+4-6=0$ for Ba).

- b) Reverses the size order: $r_A \gg r_B$, so Ti⁴⁺ is the small cation.
- c) The oxygen ions sit at the face centres only; the edge centres are empty octahedral sites, not oxygen positions.
- d) Invents a "half" occupancy: the fraction is one quarter, and it follows from which sites are surrounded by oxygen, not from contact between the A cations.

### Source

Session 16, Slide 12; Topic 8, Section 7 (the explanation of the quarter is an extension).

## Q113.3 Octahedral sites per FCC cell

- id: B113-Q3
- concept_id: u8-pack-octahedral-count
- format: numeric
- asks: calculation
- calc: 1 + 12*(1/4)

The octahedral interstitial sites of an FCC unit cell are one at the body centre (entirely inside the cell) and one at the centre of each of the 12 edges (each edge shared by four cells). How many octahedral sites belong to one FCC cell:

a) 2 sites
b) 6 sites
c) 8 sites
d) 4 sites

### Answer

d

### Explanation

Topic 8, Section 7 (extension): $N_{oct} = 1 + 12\times\tfrac14 = 1 + 3 = 4$ sites, the same number as lattice points of the FCC cell (4), so rock salt (all octahedral sites filled) has the 1:1 ratio. Dimensional check: dimensionless count of sites.

- a) Weights each edge-centre site by 1/12 instead of 1/4: $1 + 12\times\tfrac1{12} = 2$.
- b) Uses the coordination number 6 of an octahedral site as if it were the number of sites per cell.
- c) Gives the number of tetrahedral sites of the FCC cell (8), a different kind of hole.

### Source

Session 16, Slides 8-9; Topic 8, Sections 5-7 (extension for the site count).

## Q113.4 Ions per cell in BaTiO₃

- id: B113-Q4
- concept_id: u8-pack-perovskite-ions-per-cell
- format: complete-sentence
- asks: application

In the BaTiO₃ unit cell, Ba²⁺ ions sit at the 8 corners, O²⁻ ions at the 6 face centres and one Ti⁴⁺ ion at the body centre, so the cell contains:

a) 1 Ba²⁺, 6 O²⁻ and 1 Ti⁴⁺
b) 1 Ba²⁺, 3 O²⁻ and 1 Ti⁴⁺
c) 8 Ba²⁺, 3 O²⁻ and 1 Ti⁴⁺
d) 1 Ba²⁺, 3 O²⁻ and 4 Ti⁴⁺

### Answer

b

### Explanation

Session 16, Slide 12: a corner ion belongs to 8 cells ($8\times\tfrac18=1$), a face-centre ion to 2 cells ($6\times\tfrac12=3$) and the body-centre ion wholly to the cell (1). Electroneutrality: $+2+4+3(-2)=0$.

- a) Counts each face-centre oxygen as a whole ion ($6$) and breaks neutrality ($+6-12\neq0$).
- c) Counts each corner Ba²⁺ as a whole ion (8), forgetting that a corner is shared by eight cells.
- d) Counts the four octahedral sites as if all were occupied by Ti⁴⁺, which would give a charge of $+2+16-6=+12$.

### Source

Session 16, Slide 12.

## Q113.5 Direction of ion contact

- id: B113-Q5
- concept_id: u8-pack-contact-direction
- format: identify
- asks: cause

In the BaTiO₃ unit cell of edge $a$, the Ba²⁺ and O²⁻ ions that form the FCC packing touch each other along:

a) the face diagonal
b) the cube edge
c) the body diagonal
d) the line joining the cell centre to a face centre

### Answer

a

### Explanation

Topic 8, Section 7 (extension): Ba²⁺ at a corner and O²⁻ at the neighbouring face centre lie on the face diagonal, so $a\sqrt2 = 2(r_{Ba}+r_{O})$. As in any FCC packing, the contact is along the face diagonal.

- b) Along the edge two corner ions are one lattice parameter $a$ apart and no ion sits between them in the packing; the edge is the contact direction of simple cubic packing.
- c) The body diagonal is the contact direction of BCC, and in perovskite the body centre holds the small Ti⁴⁺ ion, not a packed ion.
- d) That line is $a/2$ long and ends in the Ti⁴⁺ site and an O²⁻ ion; the Ti-O distance is set by the size of the octahedral hole, not by the contact of the packing.

### Source

Topic 8, Section 7 (extension); Session 16, Slide 12.

## Q113.6 Structure and site occupancy pairings

- id: B113-Q6
- concept_id: u8-pack-occupancy-pairing
- format: topic-true
- asks: classification

Referring to the filling of the interstitial sites of close-packed anion lattices, which pairing of structure and occupancy is CORRECT:

a) Zinc blende: cations in all the tetrahedral sites of an FCC packing
b) Fluorite: cations in half of the tetrahedral sites of an FCC packing
c) Corundum: Al³⁺ in two thirds of the octahedral sites of an HCP packing
d) Rock salt: cations in half of the octahedral sites of an FCC packing

### Answer

c

### Explanation

Session 16, Slides 8-13: rock salt, all octahedral sites of FCC; zinc blende, 1/2 of the tetrahedral sites; fluorite, all tetrahedral sites; perovskite, 1/4 of the octahedral sites; corundum, 2/3 of the octahedral sites of an HCP packing.

- a) Swaps fluorite and zinc blende: zinc blende fills only half of the tetrahedral sites (4 Zn²⁺ for 8 sites).
- b) Swaps the same pair the other way: fluorite fills all the tetrahedral sites (8 F⁻ for 4 Ca²⁺).
- d) Rock salt fills all the octahedral sites (4 Na⁺ for 4 octahedral sites); half occupancy would give a formula MX₂ with the wrong ratio.

### Source

Session 16, Slides 8-13; Topic 8, Sections 4-8.

## Q113.7 Charge of a cation in all the tetrahedral sites

- id: B113-Q7
- concept_id: u8-pack-tetra-charge
- format: complete-sentence
- asks: application

A cation M fills all the tetrahedral sites of an FCC packing of O²⁻ ions (8 tetrahedral sites per 4 oxygen ions). For the compound to be electrically neutral the cation charge must be:

a) 4+
b) 3+
c) 2+
d) 1+

### Answer

d

### Explanation

Topic 8, Section 6 (anti-fluorite, Li₂O): 8 M ions per 4 O²⁻ ions give the formula M₂O, so $2z - 2 = 0$ and $z = 1$. Check with Li⁺ in Li₂O.

- a) Assumes the formula MO₂ (as in fluorite with the roles reversed); that needs one M per two oxygens, i.e. half of the sites empty.
- b) Corresponds to M₂O₃ (as in corundum), where the cations fill octahedral sites in a 2:3 ratio.
- c) Assumes a 1:1 ratio (MO, rock-salt-like), which would need only 4 of the 8 tetrahedral sites.

### Source

Session 16, Slide 11; Topic 8, Section 6.

## Q113.8 Coordination numbers in perovskite

- id: B113-Q8
- concept_id: u8-pack-perovskite-ci
- format: identify
- asks: classification

In the perovskite ABO₃ structure, the coordination numbers of the large A cation and of the small B cation are, respectively:

a) 6 and 12
b) 12 and 6
c) 8 and 6
d) 12 and 4

### Answer

b

### Explanation

Session 16, Slide 12: the A cation sits in the FCC packing and touches 12 oxygens (C.I. = 12); the B cation sits in an octahedral site surrounded by six oxygens (C.I. = 6), as the table of structures also lists.

- a) Swaps the two cations: the large cation has the larger coordination number.
- c) Uses 8, the coordination number of the large ion in the fluorite structure.
- d) Pairs the right 12 with 4, the coordination of a tetrahedral site, which Ti⁴⁺ does not occupy.

### Source

Session 16, Slide 12; Topic 8, Section 7 (table of structures).

## Q113.9 Filling every tetrahedral site in zinc blende

- id: B113-Q9
- concept_id: u8-pack-zincblende-full-fill
- format: what-happens
- asks: effect

In zinc blende, ZnS, the S²⁻ ions form an FCC packing and Zn²⁺ occupies half of the tetrahedral sites. If Zn²⁺ ions filled all the tetrahedral sites of the same packing, the cell would:

a) keep the formula ZnS because the packing is unchanged
b) contain 4 Zn²⁺ for 8 S²⁻ ions and become anion-deficient
c) contain 8 Zn²⁺ for 4 S²⁻ ions, an excess of positive charge not balanced by S²⁻
d) contain 8 Zn²⁺ for 4 S²⁻ ions and remain neutral through Zn⁺ ions

### Answer

c

### Explanation

Session 16, Slide 9: zinc blende has 4 Zn²⁺ and 4 S²⁻ per cell. With all 8 tetrahedral sites filled the cell holds $8\times(+2) + 4\times(-2) = +8$, a formula Zn₂S that violates electroneutrality.

- a) Confuses the packing with its occupancy: doubling the number of cations changes the Zn:S ratio from 1:1 to 2:1.
- b) Inverts the counts: the number of tetrahedral sites (8) is twice the number of S²⁻ ions (4), so cations, not anions, would double.
- d) Changes the charge of the cation to rescue neutrality; the question keeps Zn²⁺, and a lower charge is not a consequence of site filling.

### Source

Session 16, Slide 9; Topic 8, Section 5.

## Q113.10 Tetrahedral versus octahedral sites of an FCC packing

- id: B113-Q10
- concept_id: u8-pack-site-counts-compare
- format: topic-true
- asks: comparison

Regarding the interstitial sites of one FCC packing cell, which one of the following statements is TRUE:

a) There are twice as many tetrahedral sites as octahedral sites, and a cation in a tetrahedral site has four anion neighbours
b) There are as many tetrahedral sites as octahedral sites, and both give coordination number 6
c) There are half as many tetrahedral sites as octahedral sites, and a cation in a tetrahedral site has eight neighbours
d) There are twice as many tetrahedral sites as octahedral sites, and a cation in a tetrahedral site has six neighbours

### Answer

a

### Explanation

Topic 8, Sections 5-6 (extension for the counts): an FCC cell has 8 tetrahedral sites (all lie inside the cell) and 4 octahedral sites, and a tetrahedral site has four nearest anions (C.I. = 4) while an octahedral site has six (C.I. = 6).

- b) Equal numbers and equal coordination ignore that the two holes differ in size and in number.
- c) Reverses the ratio and gives the 8-fold coordination of the large ion in fluorite.
- d) Right ratio, but six neighbours is the octahedral coordination number.

### Source

Session 16, Slides 8-10; Topic 8, Sections 4-6 (extension).

**Back to:** [[Problem Set - Aerospace Materials I Problem Bank]]
