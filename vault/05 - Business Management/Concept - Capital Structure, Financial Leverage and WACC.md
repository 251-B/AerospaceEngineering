---
type: concept
subject: Business Management
unit: 3
topic: "Topic 3: Financial Management (I) - Financial Statements"
tags:
  - theory
  - key-concept
  - business-management
  - corporate-finance
difficulty: 2
prerequisites: []
summary: "Covers the cost of equity and debt, debt-to-equity leverage, WACC, financing instruments, and the investment hurdle rate."
---

# 📖 Concept: Capital Structure, Financial Leverage and WACC

> **Core Intuition in One Sentence:** The capital structure combines equity and debt to fund corporate assets, where debt amplifies equity returns through financial leverage at the expense of higher default risk, and the Weighted Average Cost of Capital (WACC) sets the minimum hurdle rate for project viability.

---

## 🎯 1. Fundamental Rationale: The Cost of Capital
Debt carries an explicit contractual interest cost ($K_L$), whereas equity carries an implicit opportunity cost ($K_{EQ}$) demanded by residual-risk bearers, so normally $\boxed{K_{EQ} > K_L}$. Used to price financing sources and compute WACC; see [[Topic 3 - Financial Management I - Financial Statements#19. The cost of capital Slide 37|19. The cost of capital]].

---

## 📐 2. Mathematical Formulations & Leverage Ratios
For total capital $V = E + L$ with weights $w_e = E/(E+L)$ and $w_d = L/(E+L)$ ($w_e + w_d = 1$), financial leverage is measured by the debt-to-equity ratio:
$$\boxed{\text{D/E} = \frac{L}{E}}$$
Used to assess solvency and ROE amplification; see [[Topic 3 - Financial Management I - Financial Statements#18. Measuring the financial structure leverage Slide 36|18. Measuring the financial structure: leverage]] and [[Topic 3 (II) - Financial Management II - Accounting Indicators and Investment Decisions#5. Financial leverage the link between ROA and ROE Slides 8, 17-19|5. Financial leverage: the link between ROA and ROE]].

* **Practical Thresholds:** Low D/E ($< 0.5$) signals a conservative structure leaving leverage unexploited; high D/E ($> 1.5$) magnifies ROE in expansions but raises insolvency risk in downturns.

---

## ⚖️ 3. The Weighted Average Cost of Capital (WACC)
The composite cost of financing the firm's asset base (Course Slide 37) is:
$$\boxed{K_{WACC} = K_{EQ} \cdot \left(\frac{E}{E + L}\right) + K_L \cdot \left(\frac{L}{E + L}\right)}$$
Used as the benchmark financing rate; see [[Topic 3 - Financial Management I - Financial Statements#19. The cost of capital Slide 37|19. The cost of capital]].

### Extended Corporate Finance Formula (with Tax Shield):
Because debt interest expenses are tax-deductible in corporate income statements, the effective after-tax cost of debt is $K_L(1 - t)$:
$$\mathbf{K_{WACC} = K_{EQ} \cdot \left(\frac{E}{E + L}\right) + K_L(1 - t) \cdot \left(\frac{L}{E + L}\right)}$$
where $t$ is the corporate income tax rate (e.g., $30\%$).

---

## 🏢 4. Comprehensive Taxonomy of Financing Instruments
Corporate funding splits into internal equity, external equity, long-term debt, and short-term debt; full descriptions of bonds, loans vs credit lines, leasing, trade credit, discounting, and factoring are in [[Topic 3 - Financial Management I - Financial Statements#11. The map of the financial structure Slides 21-22|11. The map of the financial structure]], [[Topic 3 - Financial Management I - Financial Statements#14. Bonds Slide 29|14. Bonds]], [[Topic 3 - Financial Management I - Financial Statements#15. Long-term loans and bank credits Slide 31|15. Long-term loans and bank credits]], [[Topic 3 - Financial Management I - Financial Statements#16. Leasing Slide 33|16. Leasing]], and [[Topic 3 - Financial Management I - Financial Statements#17. Short-term external resources Slide 35|17. Short-term external resources]].

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                       CORPORATE FINANCING ALTERNATIVES                      │
├──────────────────────────────────────┬──────────────────────────────────────┤
│ 1. INTERNAL EQUITY (Self-Financing)  │ • Retained earnings from net profit  │
│                                      │ • Non-cash depreciation reserves     │
├──────────────────────────────────────┼──────────────────────────────────────┤
│ 2. EXTERNAL EQUITY (Share Capital)   │ • Common Stock (acciones ordinarias) │
│                                      │ • Capital increases (Rights-issues)  │
├──────────────────────────────────────┼──────────────────────────────────────┤
│ 3. LONG-TERM DEBT (Maturity > 1 yr)  │ • Corporate Bonds & Debentures       │
│                                      │ • Long-term bank loans               │
│                                      │ • Financial Leasing (arrendamiento)  │
├──────────────────────────────────────┼──────────────────────────────────────┤
│ 4. SHORT-TERM DEBT (Maturity ≤ 1 yr) │ • Trade Credit (Accounts Payable)    │
│                                      │ • Bank Credit Lines (revolving)      │
│                                      │ • Commercial Bill Discounting        │
│                                      │ • Factoring (monetizing receivables) │
└──────────────────────────────────────┴──────────────────────────────────────┘
```

* **Commercial Paper Discount Proceeds:**
  $$\text{Cash Received} = \text{Nominal Face Value} - \text{Discount Interest} - \text{Commissions}$$
* **Non-Recourse Factoring:** The factor assumes total credit default risk, insulating the firm from customer insolvency.

---

## ⚠️ 5. Strategic Hurdle Rate in Project Appraisal
> [!IMPORTANT] Investment Decision Rule
> General principle for investment decisions (a standard finance rule that is not developed in the Topic 3 slides, which define $K_{WACC}$ only as the weighted cost of the financial resources):
> * A capital expenditure project creates economic value if and only if:
>   $$\text{Expected Project Return} > K_{WACC}$$
> * If a project earns less than $K_{WACC}$, executing the project destroys shareholder wealth, even if the project yields a positive accounting profit.

---

## 🔗 Related Notes
* [[05 - Business Management/Topic 3 - Financial Management I - Financial Statements|Topic 3: Financial Management (I)]]
* [[05 - Business Management/Concept - Financial Statements (Income Statement and Balance Sheet)|Concept: Financial Statements]]
* [[05 - Business Management/Formula Sheet - Business Management and Financial Analysis|Formula Sheet: Financial Ratios]]
* [[05 - Business Management/Business Management MOC|Back to Business Management MOC]]
