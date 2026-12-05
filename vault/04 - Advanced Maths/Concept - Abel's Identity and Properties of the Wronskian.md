---
type: concept
subject: Advanced Maths
unit: 3
topic: "Topic 3: Second-Order Linear ODEs General Theory and Constant Coefficients"
tags:
  - theory
  - key-concept
  - abel-identity
  - liouville-theorem
  - wronskian
  - reduction-of-order
difficulty: 2
sources:
  - "Book ODE's (UC3M Lecture Notes, Chapter 11, J.C. Robinson)"
  - "Lecture Schedule: September 22nd Session"
summary: "Abel's identity for the Wronskian of a second-order linear ODE, its non-circular proof, the zero/non-zero dichotomy, and d'Alembert reduction of order."
---

# 📖 Identidad de Abel y Propiedades del Wronskiano

> **Key idea in one sentence:** Abel's Theorem proves that the Wronskian of any two solutions to $x'' + p(t)x' + q(t)x = 0$ satisfies the first-order differential equation $W' = -p(t)W$, yielding the closed-form identity $W(t) = W(t_0)\exp\left(-\int_{t_0}^t p(s)ds\right)$, which establishes the fundamental dichotomy that the Wronskian of solutions is either non-zero everywhere or identically zero everywhere.

---

## 🎯 1. Statement and Derivation of Abel's Theorem

For any two solutions $x_1, x_2$ of $x'' + p(t)x' + q(t)x = 0$ with continuous $p, q$ on $I$, differentiating $W = x_1 x_2' - x_2 x_1'$ and substituting $x_j'' = -px_j' - qx_j$ yields $W' = -p(t)W$, used to evaluate $W(t)$ without knowing $x_1, x_2$ and to prove the zero/non-zero dichotomy:
$$\boxed{\frac{dW}{dt} = -p(t)W(t), \qquad W(t) = W(t_0)\exp\!\left(-\int_{t_0}^t p(s)\,ds\right)}$$
Course derivation of $W' = -pW$ and note on the class-notes sign slip: [[Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients#3. The Wronskian Notes, p. 5; Robinson, Sec. 11.4, Ex. 11.2|3. The Wronskian]].

```mermaid
flowchart TD
    Wdef["Wronskian Definition: W(t) = x₁ x₂' - x₂ x₁'"] --> Diff["Differentiate with respect to t: W'(t) = x₁ x₂'' - x₂ x₁''"]
    ODE["Solutions satisfy ODE: x'' = -p(t)x' - q(t)x"] --> Sub["Substitute x₁'' and x₂'' into W'(t)"]
    Diff --> Sub
    Sub --> Cancel["q(t) terms cancel: -q x₁ x₂ + q x₂ x₁ = 0"]
    Cancel --> Factor["Factor -p(t): W'(t) = -p(t) [x₁ x₂' - x₂ x₁'] = -p(t) W(t)"]
    Factor --> Int["Integrate: W(t) = W(t₀) exp( -∫ p(s) ds ) (Abel's Identity)"]
```

### Non-Circular Integration Step (Integrating Factor)
Equation $W' = -p(t)W$ is a first-order linear ODE for $W(t)$. We do **not** divide by $W$: $W$ may vanish, and the dichotomy of Section 3 is deduced from the result, so separating variables would be circular. Define
$$ \mu(t) = \exp\left( \int_{t_0}^t p(s) \, ds \right) $$
By the Fundamental Theorem of Calculus ($p$ continuous) and the chain rule $\frac{d}{dt}e^{u(t)} = e^{u(t)}u'(t)$ with $u(t) = \int_{t_0}^t p(s)\,ds$:
$$ \mu'(t) = p(t)\,\mu(t), \qquad \mu(t_0) = e^{0} = 1, \qquad \mu(t) > 0 $$
By the product rule and $W' = -p(t)W$:
$$ \frac{d}{dt}\left[ \mu(t) W(t) \right] = \mu' W + \mu W' = p\mu W - p\mu W = 0 $$
Integrating from $t_0$ to $t$ (Barrow's rule):
$$ \mu(t) W(t) - \mu(t_0) W(t_0) = \int_{t_0}^t 0 \, ds = 0 \implies \mu(t) W(t) = W(t_0) $$
Dividing by $\mu(t) > 0$, for every value of $W(t_0)$, including $W(t_0) = 0$:
$$ W(t) = \frac{W(t_0)}{\mu(t)} = W(t_0) \exp\left( -\int_{t_0}^t p(s) \, ds \right) \quad \blacksquare $$

---

## 🛡️ 3. The Fundamental Dichotomy of the Wronskian

Because $\exp\left(-\int_{t_0}^t p(s)\,ds\right) > 0$ everywhere on $I$, checking $W$ at any single point $t_0 \in I$ determines independence globally (used to avoid evaluating $W(t)$ for all $t$):
$$\boxed{W(t_0) \neq 0 \iff W(t) \neq 0\ \forall t \in I, \qquad W(t_0) = 0 \iff W(t) \equiv 0\ \text{on } I}$$
See [[Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients#3. The Wronskian Notes, p. 5; Robinson, Sec. 11.4, Ex. 11.2|3. The Wronskian]].

```mermaid
stateDiagram-v2
    direction LR
    Check: Evaluate W(t₀) at any single point t₀ ∈ I
    NonZero: W(t₀) ≠ 0
    Zero: W(t₀) = 0
    
    AllNonZero: W(t) ≠ 0 for ALL t ∈ I (Solutions are Linearly Independent everywhere)
    AllZero: W(t) ≡ 0 for ALL t ∈ I (Solutions are Linearly Dependent everywhere)
    
    Check --> NonZero
    Check --> Zero
    NonZero --> AllNonZero
    Zero --> AllZero
```

> [!IMPORTANT] The "Never Crosses Zero" Rule
> The Wronskian of two solutions to a linear ODE $x'' + p(t)x' + q(t)x = 0$ with continuous coefficients **can NEVER change sign or cross zero**. It is either strictly positive, strictly negative, or identically zero on the whole domain.

---

## 🚀 4. Analytical Application: Reduction of Order (d'Alembert Formula)

Abel's formula provides a powerful direct method to compute a second linearly independent solution $x_2(t)$ whenever one non-zero solution $x_1(t)$ is known.

### Derivation via Quotient Rule on the Wronskian:
Consider the quotient $\frac{x_2(t)}{x_1(t)}$ on an interval where $x_1(t) \neq 0$:
$$ \frac{d}{dt}\left( \frac{x_2}{x_1} \right) = \frac{x_2' x_1 - x_2 x_1'}{x_1^2} = \frac{W(t)}{x_1(t)^2} \tag{8} $$

Substitute Abel's identity $W(t) = C \exp\left(-\int p(s) ds\right)$ into equation $(8)$:
$$ \frac{d}{dt}\left( \frac{x_2}{x_1} \right) = \frac{C \exp\left(-\int p(s) \, ds\right)}{[x_1(t)]^2} $$

Integrating both sides:
$$ \frac{x_2(t)}{x_1(t)} = C \int \frac{\exp\left(-\int p(s) \, ds\right)}{[x_1(t)]^2} \, dt + K $$

Choosing $C = 1$ and $K = 0$ yields the celebrated **d'Alembert Reduction of Order Formula**:

$$ \mathbf{x_2(t) = x_1(t) \int \frac{\exp\left( -\int p(s) \, ds \right)}{[x_1(t)]^2} \, dt} \tag{9} $$

By construction, $W[x_1, x_2](t) = \exp(-\int p ds) \neq 0$, guaranteeing that $\{x_1, x_2\}$ is a fundamental set of solutions.

---

## ⚠️ 5. Typical Exam Pitfalls

> [!WARNING] The Coefficient $p(t)$ Must Come from the Normalized Equation
> In an equation given as $a_2(t) x'' + a_1(t) x' + a_0(t) x = 0$, Abel's identity has $-p(t) = -\frac{a_1(t)}{a_2(t)}$. Forgetting to divide by $a_2(t)$ leads to an incorrect exponent in $W(t)$.

> [!CAUTION] Constant Coefficients Case ($p(t) \equiv p = \text{const}$)
> When $p(t) = \text{const}$, Abel's formula simplifies to:
> $$ W(t) = W(0) e^{-pt} $$
> For undamped harmonic oscillators ($x'' + \omega_0^2 x = 0$), $p = 0$, so $W'(t) \equiv 0 \implies \mathbf{W(t) = \text{constant}}$ for all $t$.

---

## 🔗 Related Concepts and Topics
* [[04 - Advanced Maths/Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients|Tema 3 Guide: Second-Order Linear ODEs]]
* [[04 - Advanced Maths/Concept - Linear Independence of Functions and the Wronskian Determinant|Independencia Lineal y Determinante Wronskiano]]
* [[04 - Advanced Maths/Concept - Linear Operator and the Superposition Principle|Operador Lineal y Principio de Superposición]]
* [[04 - Advanced Maths/Concept - Existence and Uniqueness Theorem for Second-Order ODEs|Teorema de Existencia y Unicidad]]
* [[04 - Advanced Maths/Concept - Homogeneous Equations with Constant Coefficients and the Characteristic Equation|Ecuaciones con Coeficientes Constantes]]

## Class notes

The class notes (Notes.pdf, p. 5) derive $W' = -pW$ and $W = Ce^{-\int p\,dt}$, but box the intermediate result as $W' = pW$ (a dropped minus sign; their own previous line gives $-pW$). The correction and its check are in [[04 - Advanced Maths/Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients|Topic 3]], Section 3.
