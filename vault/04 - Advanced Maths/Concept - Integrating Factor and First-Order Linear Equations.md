---
type: concept
subject: Advanced Maths
unit: 2
topic: "Topic 2: First-Order ODEs and Qualitative Dynamics"
tags:
  - theory
  - key-concept
  - factor-integrante
  - linear-odes
  - asymptotic-behaviour
difficulty: 2
prerequisites:
  - "Calculus I (Product rule, Leibniz rule, Integration)"
  - "[[04 - Advanced Maths/Concept - Linearity and Order of Differential Equations|Linearity and Order of Differential Equations]]"
summary: "Integrating factor method for first-order linear ODEs, closed-form IVP quadrature, and long-term asymptotic behavior."
---

# 📖 Factor Integrante y Ecuaciones Lineales de Primer Orden

> **Key idea in one sentence:** The method of the integrating factor transforms a first-order linear non-homogeneous differential equation into an exact total derivative of a product, providing a closed-form quadrature that separates the transient homogeneous relaxation from the forced asymptotic response.

---

## 🎯 1. Standard Form of First-Order Linear ODEs

A first-order linear ordinary differential equation in the dependent variable $x(t)$ can always be cast into the **canonical standard form**:

$$ \frac{dx}{dt} + p(t) x(t) = q(t) \tag{1} $$

where $p(t)$ (coefficient function) and $q(t)$ (forcing/source term) are assumed continuous on an open interval $I \subseteq \mathbb{R}$.

> [!IMPORTANT] Normalization Requirement
> If the equation is presented with a coefficient multiplying the derivative, such as $a_1(t) \dot{x} + a_0(t) x = b(t)$, it **must first be divided by $a_1(t)$** (for $a_1(t) \neq 0$) to set the leading coefficient strictly to $1$ before identifying $p(t) = \frac{a_0(t)}{a_1(t)}$ and $q(t) = \frac{b(t)}{a_1(t)}$.

---

## 📐 2. Formal Derivation of the Integrating Factor

The strategy is to find a non-zero auxiliary multiplier function $\mu(t) > 0$ such that multiplying equation $(1)$ transforms the left-hand side into the exact derivative of the product $\mu(t) x(t)$.

```mermaid
flowchart TD
    Std["Standard Form: x' + p(t)x = q(t)"] --> Mult["Multiply by μ(t): μ x' + μ p(t) x = μ q(t)"]
    Mult --> Demand["Demand Product Rule: d/dt [μ x] = μ x' + μ' x"]
    Demand --> Match["Match coefficients of x: μ'(t) = μ(t) p(t)"]
    Match --> SolveMu["Separate variables: μ(t) = exp( ∫ p(t) dt )"]
    SolveMu --> Apply["Total derivative: d/dt [μ x] = μ q(t)"]
    Apply --> Sol["x(t) = [1/μ(t)] [ ∫ μ(t) q(t) dt + C ]"]
```

Multiplying $x' + p(t)x = q(t)$ by $\mu(t)$ chosen so $\mu' = p\mu$ collapses the left-hand side to $(\mu x)' = \mu q(t)$, used to solve any first-order linear ODE (and IVP with $\mu(t_0) = 1$) into a transient homogeneous part plus a forced response:
$$\boxed{\mu(t) = \exp\!\left(\int_{t_0}^t p(s)\,ds\right), \qquad x(t) = \frac{x_0}{\mu(t)} + \frac{1}{\mu(t)}\int_{t_0}^t \mu(s)q(s)\,ds}$$
Full derivation, general solution $\frac{1}{\mu}[\int \mu q\,dt + C]$, and worked examples: [[Topic 2 - First-Order ODEs and Qualitative Dynamics#7. Explicit solutions (2) the integrating factor Notes, p. 3; Robinson, Ch. 9|7. Explicit solutions (2): the integrating factor]].

---

## 📈 4. Long-Term Asymptotic Regimes ($t \to \infty$)

Consider the frequent aerospace system where $p(t)$ and $q(t)$ stabilize asymptotically to non-zero constants:
$$ \lim_{t \to \infty} p(t) = a > 0, \quad \lim_{t \to \infty} q(t) = b $$
Example (Problem 2.3(viii)):
$$ \frac{dx}{dt} + \left( a + \frac{1}{t} \right) x = b \quad (a > 0) $$
1. Integrating factor:
   $$ \int \left( a + \frac{1}{t} \right) dt = at + \ln t \implies \mu(t) = e^{at + \ln t} = t e^{at} $$
2. General solution:
   $$ x(t) = \frac{1}{t e^{at}} \left[ \int b t e^{at} \, dt + C \right] $$
   Using integration by parts ($\int t e^{at} dt = \frac{t e^{at}}{a} - \frac{e^{at}}{a^2}$):
   $$ x(t) = \frac{1}{t e^{at}} \left[ b \left( \frac{t e^{at}}{a} - \frac{e^{at}}{a^2} \right) + C \right] = \frac{b}{a} - \frac{b}{a^2 t} + \frac{C}{t} e^{-at} $$
3. Evaluating the limit as $t \to \infty$:
   Since $a > 0$, $e^{-at} \to 0$ and $\frac{1}{t} \to 0$:
   $$ \lim_{t \to \infty} x(t) = \frac{b}{a} - 0 + 0 = \mathbf{\frac{b}{a}} $$
*Physical Significance:* In any stable linear dissipative system ($a > 0$), memory of the initial state $x_0$ decays exponentially ($\sim e^{-at}$), and the state settles onto the steady-state equilibrium dictated by the ratio of forcing to damping: $x_\infty = \frac{b}{a}$.

---

## ⚠️ 5. Typical Exam Pitfalls

> [!WARNING] Forgetting the Constant Before Inverting
> A classic exam blunder is writing $x(t) = \frac{1}{\mu(t)} \int \mu(t) q(t) dt + C$. The integration constant $C$ **must be inside the bracket multiplied by $\frac{1}{\mu(t)}$**! Thus, $C$ decays as $C / \mu(t)$, rather than remaining as an independent additive constant.

> [!CAUTION] The Minus Sign in Standard Form
> If the equation is given as $x' = -p(t)x + q(t)$, moving terms to the left gives $x' + p(t)x = q(t)$. If given as $x' - p(t)x = q(t)$, then the coefficient is $-p(t)$, and the integrating factor is $\mu(t) = \exp(-\int p dt)$.

---

## 🔗 Related Concepts and Problems
* [[04 - Advanced Maths/Topic 2 - First-Order ODEs and Qualitative Dynamics|Tema 2 Guide]]
* [[04 - Advanced Maths/Concept - First-Order Physical Models|First-Order Physical Models (Newton Cooling, CSTR)]]
* [[04 - Advanced Maths/Problem - Ch2-P3 Integrating Factor Method and Asymptotics|Problem 2.3: 8 Integrating Factor Problems]]
* [[04 - Advanced Maths/Problem - Ch2-P10 Uniqueness via Integrating Transformation|Problem 2.10: Uniqueness Proof via Integrating Transformation]]

## Class notes

The class notes (Notes.pdf, p. 3) derive $I = e^{P}$ from $I' = Ip$ and solve the IVP in three steps with $P(t) = \int_{t_0}^{t}p$, so that $I(t_0) = 1$ and $x(t) = \frac{x_0}{I(t)} + \frac{1}{I(t)}\int_{t_0}^{t}I(\tau)q(\tau)\,d\tau$. See [[04 - Advanced Maths/Topic 2 - First-Order ODEs and Qualitative Dynamics|Topic 2]], Section 7.
