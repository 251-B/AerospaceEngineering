---
type: concept
subject: Advanced Maths
unit: 1
topic: "Topic 1: Introduction, Modeling and Classification of ODEs"
tags:
  - theory
  - key-concept
  - logistic-equation
  - load-capacity
  - partial-fractions
  - retrato-fase-1d
difficulty: 2
prerequisites:
  - "Calculus I (Technique of Partial Fractions, Limits)"
  - "[[04 - Advanced Maths/Concept - First-Order Physical Models|First-Order Physical Models (Malthusian model)]]"
summary: "Verhulst logistic growth model, its qualitative phase-line stability, closed-form partial-fraction solution, and Malthusian saturation limit."
---

# 📖 Logistic Equation and Carrying Capacity

> **Key idea in one sentence:** The Verhulst logistic model refines Malthusian exponential growth by incorporating a quadratic self-limiting environmental resistance term, guaranteeing that populations saturate asymptotically at the carrying capacity $M$, and recovering the classical Malthusian model as $M \to \infty$.

---

## 🎯 1. Physical Motivation: Beyond Unconstrained Growth

In 1798, Thomas Malthus modeled population growth under the assumption of unlimited resources, leading to the linear ODE $\frac{dx}{dt} = kx$ with exponential growth $x(t) = x_0 e^{kt}$. In physical, biological, and aerospace systems (e.g., bacteria in closed life-support habitats, combustion reaction products, or market penetration of launch vehicles), resources (space, nutrients, fuel) are finite.

In 1838, Belgian mathematician Pierre-François Verhulst proposed that the net per-capita growth rate $\frac{1}{p}\frac{dp}{dt}$ is not constant, but decreases linearly as the population density increases:

$$ \frac{1}{p} \frac{dp}{dt} = k \left( 1 - \frac{p}{M} \right) \tag{1} $$

where:
* $p(t)$: Population size at time $t$ (dependent variable).
* $k$: Intrinsic growth rate ($k = \text{birth rate} - \text{death rate} > 0$) $[\text{time}^{-1}]$.
* $M$: Environmental **carrying capacity** (maximum sustainable population) $[\text{individuals}]$.

Multiplying equation $(1)$ by $p$:
$$ \frac{dp}{dt} = k p \left( 1 - \frac{p}{M} \right) = k p - \frac{k}{M} p^2 \tag{2} $$

> [!NOTE] Linearity Classification
> Due to the quadratic term $-\frac{k}{M} p^2$, the logistic equation is a **first-order, autonomous, nonlinear ordinary differential equation**.

---

## 🧭 2. Phase-Line Qualitative Dynamics

Setting $f(p) = kp(1 - p/M) = 0$ gives two stationary points whose stability is determined by $f'(p) = k - \frac{2k}{M}p$, used to sketch the sigmoidal saturation (inflection at $p = M/2$) without integrating:
$$\boxed{p = 0 \text{ unstable } (f'(0) = k > 0), \qquad p = M \text{ stable } (f'(M) = -k < 0)}$$
Full qualitative analysis: [[Topic 2 - First-Order ODEs and Qualitative Dynamics#4. Autonomous first-order ODEs and stationary points Notes, p. 3; Robinson, Secs. 7.1-7.3|4. Autonomous first-order ODEs and stationary points]].

```mermaid
stateDiagram-v2
    direction LR
    [*] --> 0: Unstable
    0 --> Increasing: p ∈ (0, M) [dp/dt > 0]
    Increasing --> M: Attractor
    Above_M --> M: p > M [dp/dt < 0]
```

* **Region $0 < p_0 < M$:** $\frac{dp}{dt} > 0$. The population grows monotonically toward $M$. The growth rate $\frac{dp}{dt}$ reaches its maximum at the inflection point $p = \frac{M}{2}$, producing the characteristic S-shaped (sigmoidal) curve.
* **Region $p_0 > M$:** $\frac{dp}{dt} < 0$. The habitat is oversaturated; resource depletion forces mortality to exceed natality, decaying monotonically toward $M$.

---

## 🔢 3. Rigorous Analytical Derivation via Partial Fractions

Separating variables on $\frac{dp}{dt} = kp(1 - p/M)$ with $p(t_0) = p_0 > 0$ ($p_0 \neq M$) and splitting $\frac{1}{p(1 - p/M)} = \frac{1}{p} + \frac{1}{M - p}$ gives the closed-form logistic solution used whenever an explicit population value $p(t)$ is needed:
$$\boxed{p(t) = \frac{M p_0}{p_0 + (M - p_0) e^{-k(t - t_0)}}}$$
Step-by-step partial-fraction integration and algebraic inversion: [[Topic 2 - First-Order ODEs and Qualitative Dynamics#6. Explicit solutions (1) separable equations Notes, p. 3; Robinson, Ch. 8|6. Explicit solutions (1): separable equations]].

---

## 🎯 4. Asymptotic Analysis & The Malthusian Limit

For any $p_0 > 0$ and $k > 0$, $e^{-k(t-t_0)} \to 0$ as $t \to \infty$, giving $\boxed{\lim_{t\to\infty} p(t) = M}$ (see [[Topic 2 - First-Order ODEs and Qualitative Dynamics#6. Explicit solutions (1) separable equations Notes, p. 3; Robinson, Ch. 8|6. Explicit solutions (1): separable equations]]).

### Recovery of the Malthusian Limit as $M \to \infty$
Rearrange the logistic solution above by dividing numerator and denominator by $M$:
$$ p(t) = \frac{p_0}{\frac{p_0}{M} + \left( 1 - \frac{p_0}{M} \right) e^{-k(t - t_0)}} $$
Now take the mathematical limit as the environmental constraints vanish ($M \to \infty$):
$$ \lim_{M \to \infty} \frac{p_0}{M} = 0 $$
$$ \lim_{M \to \infty} p(t) = \frac{p_0}{0 + (1 - 0) e^{-k(t - t_0)}} = \frac{p_0}{e^{-k(t - t_0)}} = \mathbf{p_0 e^{k(t - t_0)}} $$
Thus, Verhulst's nonlinear model reduces strictly and smoothly to Malthus' exponential growth model when the carrying capacity is infinite.

---

## ⚠️ 5. Typical Exam Traps

> [!WARNING] The Negative Sign in the Logarithm
> When integrating $\int \frac{1}{M - u} \, du$, the chain rule introduces an essential negative sign: $-\ln|M - u|$. Omitting this negative sign is the single most common error in student solutions, leading to an incorrect sign in the exponential and impossible physical predictions.

---

## 🔗 Related Concepts and Problems
* [[04 - Advanced Maths/Concept - First-Order Physical Models|First-Order Physical Models]]
* [[04 - Advanced Maths/Concept - Well-Posed Problems and Picard Theorem|Well-Posed Problems and Picard Theorem]]
* [[04 - Advanced Maths/Problem - Ch1-P2 Malthusian Population Dynamics|Problem 1.2: Malthusian Population Dynamics]]
* [[04 - Advanced Maths/Problem - Ch1-P9 Logistic Population Growth Model|Problem 1.9: Full Step-by-Step Logistic Solution]]

## Class notes

The class notes (Notes.pdf, p. 3) treat the logistic equation twice: as the concrete example of stability ($f'(0) = k > 0$ unstable, $f'(M) = -k < 0$ stable) and as the worked separable equation, with $\frac{1}{x(1 - x/M)} = \frac1x + \frac{1/M}{1 - x/M}$ and $x(t) = \frac{Mx_0}{x_0 + (M - x_0)e^{-k(t - t_0)}}$. Both are worked step by step in [[04 - Advanced Maths/Topic 2 - First-Order ODEs and Qualitative Dynamics|Topic 2]], Sections 4 and 6.
