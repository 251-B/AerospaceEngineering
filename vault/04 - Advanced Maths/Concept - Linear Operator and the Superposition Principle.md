---
type: concept
subject: Advanced Maths
unit: 3
topic: "Topic 3: Second-Order Linear ODEs General Theory and Constant Coefficients"
tags:
  - theory
  - key-concept
  - linear-operator
  - superposition-principle
  - algebra-lineal
  - espacio-vectorial
difficulty: 2
sources:
  - "Book ODE's (UC3M Lecture Notes, Chapter 11, J.C. Robinson)"
  - "Lecture Schedule: September 22nd Session"
summary: "Second-order linear differential operator, superposition for homogeneous and multi-forcing equations, kernel subspace structure, and affine general solution."
---

# 📖 Operador Lineal y Principio de Superposición

> **Key idea in one sentence:** The differential mapping $L[x] = x'' + p(t)x' + q(t)x$ is a linear operator between function spaces, ensuring that any linear combination of solutions to the homogeneous equation is also a solution (the Superposition Principle), making the set of homogeneous solutions a vector space, and establishing that the general non-homogeneous solution is the sum of the complementary homogeneous solution and any particular solution ($x = x_h + x_p$).

---

## 🎯 1. The Differential Operator $L$

Consider the normalized second-order linear differential equation:

$$ x'' + p(t)x' + q(t)x = f(t) \tag{1} $$

where $p(t), q(t)$, and $f(t)$ are continuous functions on an open interval $I \subseteq \mathbb{R}$.

### Definition: Second-Order Linear Differential Operator
Let $C^2(I)$ denote the vector space of real-valued functions on $I$ having continuous second derivatives, and let $C^0(I)$ denote the space of continuous functions on $I$. The **linear differential operator** $L: C^2(I) \to C^0(I)$ is defined by:

$$ L[x](t) \equiv \frac{d^2 x}{dt^2} + p(t) \frac{dx}{dt} + q(t) x(t) = x''(t) + p(t)x'(t) + q(t)x(t) \tag{2} $$

With this operator notation, the differential equation $(1)$ is written concisely as:

$$ L[x] = f \tag{3} $$

* If $f(t) \equiv 0$ on $I$, the equation is **homogeneous**:
  $$ L[x] = 0 \tag{4} $$
* If $f(t) \not\equiv 0$ on $I$, the equation is **non-homogeneous** (or inhomogeneous).

---

## 📐 2. Linearity and the Superposition Principle

Because differentiation is linear, $L[x] = x'' + p(t)x' + q(t)x$ preserves linear combinations, so any linear combination of two solutions of $L[x] = 0$ is again a solution (used to build the general homogeneous solution from two basis functions):
$$\boxed{L[\alpha x_1 + \beta x_2] = \alpha L[x_1] + \beta L[x_2], \qquad L[x_1] = L[x_2] = 0 \implies L[c_1 x_1 + c_2 x_2] = 0}$$
Full proof of operator linearity and homogeneous superposition: [[Topic 1 - Introduction, Modeling and Classification of ODEs#3.3 Demonstration 1: a homogeneous linear equation passes the test]] and [[Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients#2. Superposition, independence, general solution Notes, p. 5; Robinson, Secs. 11.2-11.3|2. Superposition, independence, general solution]].

```mermaid
flowchart TD
    In["Inputs: x₁(t), x₂(t) ∈ C²(I) and scalars α, β ∈ ℝ"] --> Comb["Form Linear Combination: α x₁ + β x₂"]
    Comb --> Op["Apply Operator L[α x₁ + β x₂]"]
    Op --> DiffRules["Apply Derivative Linearity: (α x₁ + β x₂)' = α x₁' + β x₂'"]
    DiffRules --> Regroup["Regroup terms by α and β"]
    Regroup --> Out["Result: α L[x₁] + β L[x₂] (Operator Linearity Proved)"]
```

> [!NOTE] Linear Algebra Interpretation: The Kernel of $L$
> In linear algebra terms, the set of all solutions to the homogeneous equation is precisely the **kernel** (or null space) of the differential operator $L$:
> $$ S_H \equiv \{ x \in C^2(I) : L[x] = 0 \} = \ker(L) $$
> Because $L$ is linear, $\ker(L)$ is an authentic **vector subspace** of the infinite-dimensional function space $C^2(I)$. Closedness under vector addition and scalar multiplication is guaranteed by the Superposition Principle.

---

## 🔄 4. Structure of Solutions to the Non-Homogeneous Equation

When an external forcing term $f(t) \not\equiv 0$ is present ($L[x] = f$), the solution set is no longer a vector subspace (since the zero function is not a solution: $L[0] = 0 \neq f$). Instead, the solution space is an **affine subspace**.

```mermaid
flowchart LR
    NonHom["Non-Homogeneous Problem: L[x] = f(t)"]
    HomSol["Complementary Homogeneous Solution: x_h(t) ∈ ker(L), L[x_h] = 0"]
    PartSol["Particular Solution: x_p(t), L[x_p] = f(t)"]
    
    HomSol --> Sum["General Solution: x(t) = x_h(t) + x_p(t)"]
    PartSol --> Sum
    Sum --> Verify["Verification: L[x_h + x_p] = L[x_h] + L[x_p] = 0 + f(t) = f(t)"]
```

Taking $\Phi = x - x_p$ gives $L[\Phi] = f - f = 0$, so every solution of $L[x] = f(t)$ splits into the complementary homogeneous solution plus any single particular solution (used in every forced linear ODE):
$$\boxed{x(t) = x_h(t) + x_p(t)}$$
Full proof and educated-guess examples: [[Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients#6. Inhomogeneous equations with constant coefficients Notes, p. 6; Robinson, Ch. 14|6. Inhomogeneous equations with constant coefficients]].

---

## 🏗️ 5. Extended Superposition for Multiple External Forcings

In aerospace structural dynamics, aircraft wings and fuselages are subjected to simultaneous independent aerodynamic, acoustic, and propulsion loads.

### Theorem (Superposition of Inhomogeneous Inputs)
Suppose the driving force is composed of a sum of $N$ distinct forcing functions:
$$ L[x] = f_1(t) + f_2(t) + \dots + f_N(t) \tag{9} $$
If $x_{p,k}(t)$ is a particular solution to $L[x] = f_k(t)$ for each $k = 1, \dots, N$:
$$ L[x_{p,k}] = f_k(t) $$
Then a particular solution to the total non-homogeneous equation $(9)$ is:
$$ \mathbf{x_p(t) = \sum_{k=1}^N x_{p,k}(t)} \tag{10} $$

#### Proof:
By linearity of $L$:
$$ L\left[\sum_{k=1}^N x_{p,k}\right] = \sum_{k=1}^N L[x_{p,k}] = \sum_{k=1}^N f_k(t) \quad \blacksquare $$

---

## ⚠️ 6. Typical Exam Pitfalls

> [!CAUTION] Superposition Fails for Non-Linear Equations
> The Superposition Principle is strictly restricted to **linear** differential equations. If an equation contains non-linear terms (e.g., $x'' + x^2 = 0$ or $x'' + \sin x = 0$), the sum of two solutions $x_1 + x_2$ is almost **never** a solution:
> $$ (x_1 + x_2)'' + (x_1 + x_2)^2 = (x_1'' + x_1^2) + (x_2'' + x_2^2) + 2x_1 x_2 = 0 + 0 + 2x_1 x_2 \neq 0 $$

> [!WARNING] Superposition of Particular Solutions
> If $x_1$ and $x_2$ both solve the inhomogeneous equation $L[x] = f(t)$ with $f \neq 0$, their sum $x_1 + x_2$ solves $L[x_1 + x_2] = f + f = 2f(t)$, **not** $f(t)$!

---

## 🔗 Related Concepts and Topics
* [[04 - Advanced Maths/Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients|Tema 3 Guide: Second-Order Linear ODEs]]
* [[04 - Advanced Maths/Concept - Existence and Uniqueness Theorem for Second-Order ODEs|Teorema de Existencia y Unicidad]]
* [[04 - Advanced Maths/Concept - Linear Independence of Functions and the Wronskian Determinant|Independencia Lineal y Determinante Wronskiano]]
* [[04 - Advanced Maths/Concept - Abel's Identity and Properties of the Wronskian|Identidad de Abel]]
* [[04 - Advanced Maths/Concept - Linearity and Order of Differential Equations|Linearity and Order of Differential Equations]]

## Class notes

The class notes (Notes.pdf, p. 6) prove $x = x_H + x_N$ with $\Phi = x - x_N$ (their last line has a sign slip, $x = x_H - x_N$) and solve $x'' + x' - 6x = 12$, $36t$ and $4e^{-2t}$ by educated guesses. See [[04 - Advanced Maths/Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients|Topic 3]], Section 6.
