---
type: problem
subject: Business Management
unit: 4
topic: "Topic 4: The Production Function"
sources: "BEP  OL Statements.pdf, Exercise 6, p. 2; solution in BEP  OL Statements  Solutions.pdf, p. 6"
difficulty: 1
tags:
  - problem
  - solved
  - operating-leverage
---

# ✏️ Problem: Exercise 6 — Leverage from the break-even point alone

## 📄 Statement

On the financial pages of a Spanish newspaper it was recently announced that a manufacturing company specialized in certain automotive components had sold 100,000 units of its product last year, well above its break-even point, set at 20,000 physical units approximately. What is the degree of operating leverage for this company?

## Data and model

| Symbol | Meaning | Value |
| :--- | :--- | ---: |
| $Q$ | units sold | 100,000 units |
| $Q^*$ | break-even point | 20,000 units |

Price, costs and margin are not given. The form of the leverage that uses only the two volumes is the one of Slide 42.

## Solution

### Step 1. The leverage in terms of the break-even point

From $OL = Q\,m/(Q\,m - FC)$ [Slide 40] and $Q^* = FC/m$, so $FC = Q^*\,m$ [Slide 37]:

$$OL = \frac{Q\,m}{Q\,m - Q^*\,m} = \frac{m\,Q}{m\,(Q - Q^*)} = \frac{Q}{Q - Q^*}$$

The unit margin cancels.

### Step 2. Value

$$OL = \frac{100{,}000}{100{,}000 - 20{,}000} = \frac{100{,}000}{80{,}000} = 1.25$$

A 1% change in sales changes the profit by 1.25%. Being far above the break-even point, the company has a leverage close to 1, a low operating risk.

## Checks and official key

- **Limit:** as $Q$ grows far beyond $Q^*$, $OL \to 1$; as $Q$ approaches $Q^*$ from above, $OL \to \infty$ [Slide 42]. 1.25 fits a volume five times the break-even point.
- **Units:** units/units, dimensionless.
- **Check against the official key** (BEP  OL Statements  Solutions.pdf, p. 6): $AO = 100{,}000/(100{,}000 - 20{,}000) = 1.25$, obtained by the same substitution. Same result.

---

**Back to:** [[Problem Set - T4 Break-Even Point and Operating Leverage]]
