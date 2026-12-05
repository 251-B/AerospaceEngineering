---
type: concept
subject: Advanced Maths
unit: 1
topic: "Topic 1: Introduction, Modeling and Classification of ODEs"
tags:
  - theory
  - key-concept
  - classification
  - linearity
  - orden
difficulty: 2
prerequisites:
  - "Calculus I (Single-variable derivatives)"
  - "Linear Algebra (Linear operators and superposition)"
summary: "Classification of differential equations by type (ODE vs PDE), order, linearity, and homogeneity."
---

# 📖 Linearity and Order of Differential Equations

> **Key idea in one sentence:** An ordinary differential equation (ODE) is linear if and only if the unknown dependent variable and all its derivatives appear exclusively to the first power, are not multiplied together or composed within nonlinear functions, and have coefficients that depend solely on the independent variable.

---

## 🎯 1. Mathematical Intuition & Taxonomy

In engineering systems, modeling physical phenomena yields mathematical relations involving unknown functions and their rates of change. The taxonomy of differential equations rests upon three primary classifications:

```mermaid
graph TD
    DE["Differential Equations"] --> Type["Type"]
    DE --> Ord["Order"]
    DE --> Lin["Linearity"]
    
    Type --> ODE["ODE (1 Independent Variable, e.g., t or x)"]
    Type --> PDE["PDE (≥ 2 Independent Variables, e.g., t and x)"]
    
    Ord --> HighDer["Highest Derivative Present: n-th order"]
    
    Lin --> LinEq["Linear: Superposition Holds, L[c₁y₁+c₂y₂] = c₁L[y₁]+c₂L[y₂]"]
    Lin --> NonLinEq["Nonlinear: Chaos, Bifurcations, Blow-up, Solitons"]
```

### Ordinary (ODE) vs. Partial (PDE) Differential Equations

An ODE involves derivatives with respect to a single independent variable, whereas a PDE involves partial derivatives with respect to two or more independent variables; this distinction decides whether ODE or PDE solution methods apply:
$$\boxed{F\big(x, y, y', \dots, y^{(n)}\big) = 0 \quad (\text{ODE}) \qquad \text{vs.} \qquad F\big(x, t, u, u_t, u_x, u_{xx}, \dots\big) = 0 \quad (\text{PDE})}$$
Full definitions and examples: [[Topic 1 - Introduction, Modeling and Classification of ODEs#1. Differential equations, ODEs and PDEs Notes, p. 2; Robinson, Sec. 3.1, pp. 11-12|1. Differential equations, ODEs and PDEs]].

### Order of a Differential Equation

The order of a differential equation is the order $n$ of the highest derivative present (e.g., $y'+5y=e^x$ is order 1; $m\ddot{x}+c\dot{x}+kx=0$ and $u_t=\alpha u_{xx}$ are order 2), which fixes how many initial conditions are required for a unique solution:
$$\boxed{\text{order} = \max\{k : y^{(k)} \text{ appears}\}}$$
Full discussion: [[Topic 1 - Introduction, Modeling and Classification of ODEs#2. Order Notes, p. 2; Robinson, Sec. 3.2, p. 13|2. Order]].

---

## 📐 2. Rigorous Mathematical Definition of Linearity

An $n$-th order ODE is linear when the unknown $y$ and its derivatives appear only to the first power with coefficients depending solely on the independent variable ($a_n(x)\neq 0$ on $I$), defining a linear operator $L: C^n(I)\to C^0(I)$:
$$\boxed{L[y] = \sum_{k=0}^n a_k(x)\,y^{(k)}(x) = b(x), \qquad L[c_1y_1 + c_2y_2] = c_1L[y_1] + c_2L[y_2]}$$
It is homogeneous when $b(x)\equiv 0$ (where superposition holds on solutions) and inhomogeneous when $b(x)\not\equiv 0$ ($y = y_h + y_p$); use this test to decide whether linear superposition and constant-coefficient methods apply.
Full derivation and superposition criterion: [[Topic 1 - Introduction, Modeling and Classification of ODEs#3.1 The linear form]], [[Topic 1 - Introduction, Modeling and Classification of ODEs#3.2 The superposition criterion of the class notes]], and [[Topic 1 - Introduction, Modeling and Classification of ODEs#3.3 Demonstration 1: a homogeneous linear equation passes the test]].

---

## 🔍 3. Canonical Examples & Non-linear Counterexamples

Standard lecture examples—linear $u'(t) = u(t)$, nonlinear $u''(t) = (u'(t))^2 + 1$, and $y'(x) = 4y(x)^2 + x^2$—are worked out step by step in [[Topic 1 - Introduction, Modeling and Classification of ODEs#3.3 Demonstration 1: a homogeneous linear equation passes the test]], [[Topic 1 - Introduction, Modeling and Classification of ODEs#3.4 Demonstration 2: $u'' = (u')^2 + 1$ fails the test]], and [[Topic 1 - Introduction, Modeling and Classification of ODEs#3.5 Practical reading of form (L)]].

### Example 3: Variable Coefficients vs. Linearity
$$ x^2 y''(x) + \sin(x) y'(x) + e^x y(x) = \ln(x) $$
* **Analysis:** The coefficients $a_2(x) = x^2$, $a_1(x) = \sin(x)$, $a_0(x) = e^x$, and $b(x) = \ln(x)$ are nonlinear functions of the independent variable $x$. However, $y, y', y''$ appear linearly.
* **Conclusion:** **Linear ODE of order 2**.

### Counterexample 3: Product of Dependent Variable and its Derivatives
$$ y(x) y'(x) = 1 $$
* **Analysis:** The term $y \cdot y'$ is a cross-product of the unknown function and its derivative. Testing linearity: $L[c y] = (c y)(c y') = c^2 (y y') \neq c L[y]$.
* **Conclusion:** **Nonlinear ODE of order 1**.

---

## ⚠️ 4. Typical Exam Pitfalls

> [!WARNING] Dependent vs. Independent Nonlinearity
> A frequent student mistake in UC3M examinations is declaring an equation nonlinear because of terms like $\sin(x) y$ or $e^x y''$.
> * **Rule:** Nonlinear functions of the **independent variable** ($x$ or $t$) acting as coefficients $a_k(x)$ or driving terms $b(x)$ **do not affect linearity**.
> * **Rule:** Any nonlinear function involving the **dependent variable** or its derivatives (e.g., $\sin(y)$, $e^{y'}$, $\sqrt{y}$, $y y'$) immediately makes the equation **nonlinear**.

> [!CAUTION] Linearity in Systems
> In coupled systems such as:
> $$ \dot{x} = 4x - 2x^2 - xy, \quad \dot{y} = 9y - 3xy - 3y^2 $$
> the presence of cross terms $xy$ and squared terms $x^2, y^2$ renders the entire system **nonlinear**, even if each derivative appears to the first power.

---

## 🔗 Related Concepts and Problems
* [[04 - Advanced Maths/Topic 1 - Introduction, Modeling and Classification of ODEs|Tema 1 Guide]]
* [[04 - Advanced Maths/Concept - Well-Posed Problems and Picard Theorem|Well-Posed Problems and Picard Theorem]]
* [[04 - Advanced Maths/Problem - Ch1-P1 Classification of Differential Equations|Problem 1.1: Complete Classification of 10 Differential Equations]]
