---
type: problem
subject: Business Management
unit: 3
topic: "Topic 3: Financial Management - Investment Selection"
sources: "3_II_NPV IRR.pdf, Problem 8, p. 2; solution in 3_II_NPV_NPV IRR_solutions.pdf, p. 5"
difficulty: 1
tags:
  - problem
  - solved
  - wacc
  - irr
---

# ✏️ Problem: Problem 8 — GOFRES, S.A.: return against the cost of capital

## 📄 Statement

The director of the financial department of GOFRES, S.A. raises the possibility of investing in a project with a profitability of 8.5%. GOFRES, S.A. is funded 30% with equity capital, whose cost is estimated at 15%, and the rest with external funds, with an average cost of 8%. What would be your advice to this executive: to carry out the project or not to invest, and why? How does your answer change if you were offered another investment project with a yield of 18.5%?

## Data and model

| Source | Share | Cost |
| :--- | ---: | ---: |
| Equity | 30% | 15% |
| Liabilities (external funds) | 70% | 8% |

The cost of capital is the weighted average cost, $K_{WACC} = K_{EQ}\,\frac{E}{E+L} + K_L\,\frac{L}{E+L}$ [Slide 37 of Topic 3]. A project creates value when its return is above that cost (profitability > cost, Slide 5 of Topic 3).

## Solution

### Step 1. Cost of capital

$$K = 0.30 \times 0.15 + 0.70 \times 0.08 = 0.045 + 0.056 = 0.101 = 10.1\%$$

### Step 2. Project with 8.5%

$8.5\% < 10.1\%$: the project returns less than the funds cost. Advice: **do not invest**.

### Step 3. Project with 18.5%

$18.5\% > 10.1\%$: the project returns more than the funds cost. Advice: **invest**.

## Checks and official key

- **Check against the official key** (3_II_NPV_NPV IRR_solutions.pdf, p. 5): $K = 0.3 \times 0.15 + 0.7 \times 0.08 = 10.1\%$; reject at 8.5%, accept at 18.5%. Same results.

---

**Back to:** [[Problem Set - T3 Investment Selection NPV and IRR]]
