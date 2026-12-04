---
type: problem
subject: Business Management
unit: 5
topic: "Topic 5: Marketing and Sales Management"
sources: "Elasticity exercises STATEMENTS.pdf, Exercise 1, p. 1; solution in PED Exercises SOL.pdf, pp. 1-2"
difficulty: 2
tags:
  - problem
  - solved
  - elasticity
---

# ✏️ Problem: Exercise 1 — Demand curve and midpoint elasticities

## 📄 Statement

The following table presents data concerning the demand for Product X:

| Point | Price | Quantity |
| :--- | ---: | ---: |
| A | 25 | 0 |
| B | 20 | 20 |
| C | 15 | 40 |
| D | 10 | 60 |
| E | 5 | 80 |
| F | 0 | 100 |

A) Draw the demand curve. B) What is elasticity? C) What is the sign of the coefficient of elasticity? D) Calculate the price elasticity at the mid-point of each interval.

## Data and model

Six points of the demand of product X, equally spaced: from one point to the next the price falls by 5 € and the quantity rises by 20 units.

The price elasticity is the percentage change in quantity demanded divided by the percentage change in price (topic 5.2.2.pdf, p. 2). Between two points the percentages are taken with respect to the **midpoint** of the interval, as the statement asks:

$$E_d = \frac{\Delta Q / \bar Q}{\Delta P / \bar P}, \qquad \bar Q = \frac{Q_1 + Q_2}{2}, \quad \bar P = \frac{P_1 + P_2}{2}$$

## Solution

### Step 1. Part (A): the demand curve

Each step of $-5$ € in price adds 20 units, so the slope is constant and the points lie on a straight line. Through A (0, 25): $P = 25 - \frac{5}{20}\,Q = 25 - Q/4$, or $Q = 100 - 4P$.

![[attachments/BM-T5/p1-demand.svg]]

### Step 2. Part (B): what elasticity is

Elasticity is the sensitivity of the quantity demanded to a change in the price of the good, with both changes expressed in relative terms (%) (topic 5.2.2.pdf, p. 2; Slide 17).

### Step 3. Part (C): the sign

**Negative.** By the law of demand, when the price falls the quantity demanded rises, and vice versa: $\Delta Q$ and $\Delta P$ always have opposite signs. The absolute value is used to classify the demand.

### Step 4. Part (D): midpoint elasticity of each interval

In every interval $\Delta Q = +20$ and $\Delta P = -5$. For A-B, $\bar Q = (0 + 20)/2 = 10$ and $\bar P = (25 + 20)/2 = 22.5$:

$$E_{AB} = \frac{20/10}{-5/22.5} = \frac{2}{-0.2222} = -9$$

The same computation for the other intervals:

| Interval | $\bar Q$ | $\bar P$ | $\Delta Q/\bar Q$ | $\Delta P/\bar P$ | $E_d$ | Demand |
| :--- | ---: | ---: | ---: | ---: | ---: | :--- |
| A-B | 10 | 22.5 | 2.0000 | −0.2222 | −9.00 | elastic |
| B-C | 30 | 17.5 | 0.6667 | −0.2857 | −2.33 | elastic |
| C-D | 50 | 12.5 | 0.4000 | −0.4000 | −1.00 | unit elastic |
| D-E | 70 | 7.5 | 0.2857 | −0.6667 | −0.43 | inelastic |
| E-F | 90 | 2.5 | 0.2222 | −2.0000 | −0.11 | inelastic |

Along a straight demand line the slope is constant, but the elasticity is not: it falls in absolute value as we move down the line, because $\bar P/\bar Q$ falls. The demand is elastic on the upper half, unit elastic at the middle (Q = 50, P = 12.5) and inelastic on the lower half.

## Checks and official key

- **Point form:** with $dQ/dP = -4$, the point elasticity $E_d = -4\,P/Q$ at the midpoint of C-D is $-4 \times 12.5/50 = -1$, matching the table.
- **Units:** both ratios are dimensionless.
- **Check against the official key** (PED Exercises SOL.pdf, pp. 1-2): the same demand curve; elasticity as the sensitivity of quantity to price in relative terms; negative sign by the law of demand; midpoint elasticities −9, −2.33, −1, −0.43 and −0.11. Same results.

---

**Back to:** [[Problem Set - T5 Price Elasticity of Demand]]
