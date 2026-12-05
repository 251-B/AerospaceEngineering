---
type: concept
subject: Advanced Maths
unit: 2
topic: "Topic 2: First-Order ODEs and Qualitative Dynamics"
tags:
  - theory
  - key-concept
  - exact-equations
  - special-integrating-factor
  - potential-function
  - differential-forms
difficulty: 2
prerequisites:
  - "Calculus II (Multivariable partial derivatives, Gradient, Conservative vector fields)"
summary: "Exact differential equations, Schwarz compatibility test, potential reconstruction, special integrating factors, and exactness of separated forms."
---

# 📖 Ecuaciones Exactas y Factores Integrantes Especiales

> **Key idea in one sentence:** A first-order differential equation written in differential form $M(x, y) dx + N(x, y) dy = 0$ is exact if its coefficients represent the gradient of a scalar potential function $F(x, y)$, verifiable by the symmetry of mixed partial derivatives $\frac{\partial M}{\partial y} = \frac{\partial N}{\partial x}$, allowing implicit solutions $F(x, y) = C$ or conversion to exactness via special integrating factors.

---

## 🎯 1. Exactness Criterion and Potential Reconstruction

A first-order ODE in differential form $M(x,y)\,dx + N(x,y)\,dy = 0$ is exact on a simply connected domain $D$ when $M\,dx + N\,dy = dF$ for a $C^2$ potential $F(x,y)$, tested by Schwarz's equality of mixed partials and solved implicitly as $F(x,y) = C$:
$$\boxed{\frac{\partial M}{\partial y} = \frac{\partial N}{\partial x} \quad\Longrightarrow\quad F(x,y) = \int M(x,y)\,dx + h(y) = C, \quad h'(y) = N - \frac{\partial}{\partial y}\!\int M\,dx}$$
Use this whenever a first-order equation is neither separable nor linear, or to reconstruct a conserved quantity directly. Full proof, sufficiency, and worked examples: [[Topic 2 - First-Order ODEs and Qualitative Dynamics#8. Explicit solutions (3) exact equations Notes, p. 4; Robinson, Sec. 10.1|8. Explicit solutions (3): exact equations]].

```mermaid
flowchart TD
    Eq["Differential Form: M(x,y) dx + N(x,y) dy = 0"] --> Test["Test: Compute ∂M/∂y and ∂N/∂x"]
    Test -- "∂M/∂y = ∂N/∂x" --> Exact["EXACT! Exists potential F(x,y) such that dF = 0"]
    Exact --> Int["Integrate: F(x,y) = ∫ M dx + h(y)"]
    Int --> Match["Differentiate ∂F/∂y = N to find h'(y)"]
    Match --> Sol["General Solution: F(x,y) = C"]
    
    Test -- "∂M/∂y ≠ ∂N/∂x" --> NonExact["NOT EXACT"]
    NonExact --> CheckMuX["Compute (M_y - N_x)/N = φ(x)"]
    CheckMuX -- "Depends only on x" --> MuX["μ(x) = exp( ∫ φ(x) dx )"]
    CheckMuX -- "Not only x" --> CheckMuY["Compute (N_x - M_y)/M = ψ(y)"]
    CheckMuY -- "Depends only on y" --> MuY["μ(y) = exp( ∫ ψ(y) dy )"]
```

> [!NOTE] Independence from $x$
> Because the equation is exact ($\frac{\partial M}{\partial y} = \frac{\partial N}{\partial x}$), the right-hand side of $h'(y) = N - \frac{\partial}{\partial y}\int M\,dx$ is **guaranteed to be completely independent of $x$**. If any $x$ remains, an algebraic error was made in previous steps!

---

## 🛠️ 4. Special Integrating Factors for Non-Exact Equations

If $\frac{\partial M}{\partial y} \neq \frac{\partial N}{\partial x}$, we search for a multiplier $\mu(x, y)$ such that:
$$ \mu M \, dx + \mu N \, dy = 0 $$
is exact. This requires:
$$ \frac{\partial(\mu M)}{\partial y} = \frac{\partial(\mu N)}{\partial x} \implies \mu \frac{\partial M}{\partial y} + M \frac{\partial \mu}{\partial y} = \mu \frac{\partial N}{\partial x} + N \frac{\partial \mu}{\partial x} $$
$$ N \frac{\partial \mu}{\partial x} - M \frac{\partial \mu}{\partial y} = \mu \left( \frac{\partial M}{\partial y} - \frac{\partial N}{\partial x} \right) \tag{7} $$

### Case 1: Integrating Factor Depending Only on $x$ ($\mu = \mu(x)$)
If $\mu$ depends only on $x$, then $\frac{\partial \mu}{\partial y} = 0$ and $\frac{\partial \mu}{\partial x} = \frac{d\mu}{dx}$. Equation $(7)$ reduces to:
$$ N \frac{d\mu}{dx} = \mu \left( \frac{\partial M}{\partial y} - \frac{\partial N}{\partial x} \right) \implies \frac{1}{\mu} \frac{d\mu}{dx} = \frac{\frac{\partial M}{\partial y} - \frac{\partial N}{\partial x}}{N} $$
If the fraction depends **solely on $x$**:
$$ \phi(x) \equiv \frac{M_y - N_x}{N} \implies \mathbf{\mu(x) = \exp\left( \int \phi(x) \, dx \right)} \tag{8} $$

### Case 2: Integrating Factor Depending Only on $y$ ($\mu = \mu(y)$)
If $\mu$ depends only on $y$, then $\frac{\partial \mu}{\partial x} = 0$ and $\frac{\partial \mu}{\partial y} = \frac{d\mu}{dy}$. Equation $(7)$ reduces to:
$$ -M \frac{d\mu}{dy} = \mu \left( \frac{\partial M}{\partial y} - \frac{\partial N}{\partial x} \right) \implies \frac{1}{\mu} \frac{d\mu}{dy} = \frac{\frac{\partial N}{\partial x} - \frac{\partial M}{\partial y}}{M} $$
If the fraction depends **solely on $y$**:
$$ \psi(y) \equiv \frac{N_x - M_y}{M} \implies \mathbf{\mu(y) = \exp\left( \int \psi(y) \, dy \right)} \tag{9} $$

---

## ⚡ 5. Universal Exactness of Separated Equations

Consider any separated differential equation:
$$ f(x) + g(y) \frac{dy}{dx} = 0 \iff f(x) \, dx + g(y) \, dy = 0 $$
Here:
$$ M(x, y) = f(x), \quad N(x, y) = g(y) $$
Computing partial derivatives:
$$ \frac{\partial M}{\partial y} = \frac{\partial f(x)}{\partial y} = 0, \quad \frac{\partial N}{\partial x} = \frac{\partial g(y)}{\partial x} = 0 $$
Since $0 = 0$, **any separable equation is automatically and unconditionally an exact differential equation**. Its potential function is simply:
$$ F(x, y) = \int f(x) \, dx + \int g(y) \, dy = C $$

---

## 🔗 Related Concepts and Problems
* [[04 - Advanced Maths/Topic 2 - First-Order ODEs and Qualitative Dynamics|Tema 2 Guide]]
* [[04 - Advanced Maths/Concept - Direct Integration and Separable Equations|Separable Equations]]
* [[04 - Advanced Maths/Problem - Ch2-P4 Exact Differential Equations|Problem 2.4: 4 Exact Equations Solved]]
* [[04 - Advanced Maths/Problem - Ch2-P5 Integrating Factor for Non-Exact Equations|Problem 2.5: Special Integrating Factor μ(x)=x]]
* [[04 - Advanced Maths/Problem - Ch2-P6 Exactness of Separated Differential Forms|Problem 2.6: Exactness of Separated Forms]]

## Class notes

The class notes (Notes.pdf, p. 4) derive the exactness condition from $F(x, y) = C$ and Schwarz's theorem and solve two examples: $x^3 + \frac yx + (y^2 + \ln x)y' = 0$ (implicit solution $\frac{x^4}{4} + \frac{y^3}{3} + y\ln x = C$) and $(1 + e^xy + xe^xy) + (xe^x + 2)y' = 0$ (explicit solution $y = \frac{C - x}{xe^x + 2}$). See [[04 - Advanced Maths/Topic 2 - First-Order ODEs and Qualitative Dynamics|Topic 2]], Section 8.
