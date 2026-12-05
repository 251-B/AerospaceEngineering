---
type: concept
subject: Advanced Maths
unit: 3
topic: "Topic 3: Second-Order Linear ODEs General Theory and Constant Coefficients"
tags:
  - theory
  - key-concept
  - constant-coefficients
  - characteristic-equation
  - harmonic-oscillator
  - damping
  - euler-formula
difficulty: 2
sources:
  - "Book ODE's (UC3M Lecture Notes, Chapter 12, J.C. Robinson)"
  - "Lecture Schedule: September 22nd Session"
summary: "Characteristic equation for constant-coefficient second-order homogeneous ODEs, the three root regimes, polar amplitude-phase form, and mechanical damping."
---

# 📖 Ecuaciones Homogéneas con Coeficientes Constantes y Ecuación Característica

> **Key idea in one sentence:** For second-order linear homogeneous ODEs with constant coefficients $a x'' + b x' + c x = 0$, the exponential ansatz $x(t) = e^{kt}$ converts the differential equation into the algebraic characteristic equation $a k^2 + b k + c = 0$, whose discriminant $\Delta = b^2 - 4ac$ uniquely partitions the dynamic response into distinct exponential relaxation ($\Delta > 0$), critically damped quasi-polynomial decay ($\Delta = 0$), or underdamped pseudo-harmonic oscillations ($\Delta < 0$) derived via Euler's formula.

---

## 🎯 1. The Canonical Equation and the Exponential Ansatz

Substituting the exponential trial $x(t) = e^{kt}$ into $ax'' + bx' + cx = 0$ ($a \neq 0$) cancels $e^{kt} \neq 0$ and reduces the ODE to the algebraic characteristic quadratic, whose discriminant $\Delta = b^2 - 4ac$ selects which of the three solution families applies:
$$\boxed{a k^2 + b k + c = 0, \qquad k = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}}$$
Full derivation (in normalized $k^2 + pk + q = 0$ form): [[Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients#4. Homogeneous equations with constant coefficients Notes, p. 5; Robinson, Ch. 12|4. Homogeneous equations with constant coefficients]].

```mermaid
flowchart TD
    ODE["Constant-Coeff ODE: a x'' + b x' + c x = 0"] --> Ansatz["Exponential Trial Ansatz: x(t) = e^(kt)"]
    Ansatz --> Differentiate["Compute Derivatives: x' = k e^(kt), x'' = k² e^(kt)"]
    Differentiate --> Factor["Substitute & Factor: (a k² + b k + c) e^(kt) = 0"]
    Factor --> CharEq["Characteristic Polynomial: a k² + b k + c = 0"]
    CharEq --> Discrim["Evaluate Discriminant: Δ = b² - 4ac"]
    Discrim -- "Δ > 0" --> Case1["Case 1: Two Distinct Real Roots k₁, k₂"]
    Discrim -- "Δ = 0" --> Case2["Case 2: One Repeated Real Root k = -b/(2a)"]
    Discrim -- "Δ < 0" --> Case3["Case 3: Complex Conjugate Roots k = ρ ± iω"]
```

---

## 🟢 2. Case 1: Distinct Real Roots ($\Delta = b^2 - 4ac > 0$)

Two distinct real roots $k_1 \neq k_2$ yield two independent exponentials ($W = (k_2 - k_1)e^{(k_1+k_2)t} \neq 0$), describing monotonic overdamped relaxation or growth without oscillation:
$$\boxed{x(t) = c_1 e^{k_1 t} + c_2 e^{k_2 t} \quad (c_1, c_2 \in \mathbb{R})}$$
See [[Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients#4. Homogeneous equations with constant coefficients Notes, p. 5; Robinson, Ch. 12|4. Homogeneous equations with constant coefficients]].

---

## 🟡 3. Case 2: Repeated Real Root ($\Delta = b^2 - 4ac = 0$)

A double root $k = -b/(2a)$ supplies $e^{kt}$, and direct verification or reduction of order supplies the second independent solution $te^{kt}$ ($W = e^{2kt} \neq 0$), describing critically damped return to equilibrium with no overshoot:
$$\boxed{x(t) = (c_1 + c_2 t)e^{kt}, \qquad k = -\frac{b}{2a}}$$
Full verification and reduction-of-order derivation: [[Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients#4. Homogeneous equations with constant coefficients Notes, p. 5; Robinson, Ch. 12|4. Homogeneous equations with constant coefficients]] and [[Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients#8. Variable coefficients reduction of order Notes, p. 7; Robinson, Ch. 17|8. Variable coefficients: reduction of order]].

---

## 🔵 4. Case 3: Complex Conjugate Roots ($\Delta = b^2 - 4ac < 0$)

Complex conjugate roots $k = \rho \pm i\omega$ ($\rho = -b/(2a)$, $\omega = \sqrt{4ac - b^2}/(2a)$) combine via Euler's formula into a real oscillatory basis ($W = \omega e^{2\rho t} \neq 0$), describing underdamped or undamped oscillations:
$$\boxed{x(t) = e^{\rho t}\big[A\cos(\omega t) + B\sin(\omega t)\big] \quad (A, B \in \mathbb{R})}$$
Full Euler-formula derivation and Wronskian: [[Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients#4. Homogeneous equations with constant coefficients Notes, p. 5; Robinson, Ch. 12|4. Homogeneous equations with constant coefficients]].

---

## 🌊 5. The Amplitude-Phase Polar Representation

For physical vibrations and acoustics, the Case 3 real solution is rewritten in polar form:

$$ x(t) = M e^{\rho t} \cos(\omega t - \phi) \tag{25} $$

where:
* **Initial Amplitude:** $M = \sqrt{A^2 + B^2} \ge 0$
* **Phase Lag:** $\phi = \text{atan2}(B, A) \in (-\pi, \pi]$
* **Quasi-frequency:** $\omega = \frac{\sqrt{4ac - b^2}}{2a}$
* **Quasi-period:** $T = \frac{2\pi}{\omega}$
* **Exponential Envelope:** $\pm M e^{\rho t}$

```mermaid
flowchart LR
    Cart["Cartesian Form: A cos(ωt) + B sin(ωt)"] --> TrigID["Trigonometric Identity: M [cos(ωt)cos(φ) + sin(ωt)sin(φ)]"]
    TrigID --> Match["Match Coefficients: A = M cos(φ), B = M sin(φ)"]
    Match --> Polar["Polar Form: M cos(ωt - φ) where M = √(A² + B²), tan(φ) = B/A"]
```

---

## 📊 6. Summary of Mechanical Damping Regimes ($m \ddot{x} + c \dot{x} + k x = 0$)

| Damping Regime | Discriminant $\Delta = c^2 - 4mk$ | Characteristic Roots $k_{1,2}$ | General Solution $x(t)$ | Physical Motion |
| :--- | :--- | :--- | :--- | :--- |
| **Undamped** ($c = 0$) | $\Delta = -4mk < 0$ | $k = \pm i \omega_0 \quad (\omega_0 = \sqrt{k/m})$ | $x(t) = M \cos(\omega_0 t - \phi)$ | Pure periodic harmonic motion, constant amplitude $M$. |
| **Underdamped** ($c^2 < 4mk$) | $\Delta < 0$ | $k = -\frac{c}{2m} \pm i \omega_d$ | $x(t) = M e^{-\frac{c}{2m}t} \cos(\omega_d t - \phi)$ | Decaying oscillation trapped within exponential envelope $\pm M e^{-\frac{c}{2m}t}$. |
| **Critically Damped** ($c^2 = 4mk$) | $\Delta = 0$ | $k = -\frac{c}{2m}$ (repeated) | $x(t) = (c_1 + c_2 t) e^{-\frac{c}{2m}t}$ | Fastest non-oscillatory return to equilibrium (suspensions). |
| **Overdamped** ($c^2 > 4mk$) | $\Delta > 0$ | $k_1, k_2 \in \mathbb{R}^-$, $k_1 \neq k_2$ | $x(t) = c_1 e^{k_1 t} + c_2 e^{k_2 t}$ | Sluggish monotonic return to equilibrium without oscillation. |

---

## ⚠️ 7. Typical Exam Pitfalls

> [!WARNING] Forgetting the Factor $t$ in Repeated Roots
> Writing $x(t) = c_1 e^{kt} + c_2 e^{kt} = (c_1 + c_2) e^{kt} = C e^{kt}$ collapses the solution to a 1-dimensional subspace. The second term **must** include the factor $t$: $x_2(t) = t e^{kt}$.

> [!CAUTION] Mixing Real and Complex Constants
> In Case 3, write $x(t) = e^{\rho t}(A \cos\omega t + B \sin\omega t)$ with real constants $A, B \in \mathbb{R}$. Do not leave solutions as complex exponentials $c_1 e^{(\rho+i\omega)t} + c_2 e^{(\rho-i\omega)t}$ unless complex initial conditions are explicitly requested.

---

## 🔗 Related Concepts and Topics
* [[04 - Advanced Maths/Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients|Tema 3 Guide: Second-Order Linear ODEs]]
* [[04 - Advanced Maths/Concept - Linear Independence of Functions and the Wronskian Determinant|Independencia Lineal y Determinante Wronskiano]]
* [[04 - Advanced Maths/Concept - Abel's Identity and Properties of the Wronskian|Identidad de Abel]]
* [[04 - Advanced Maths/Concept - Linear Operator and the Superposition Principle|Operador Lineal y Principio de Superposición]]
* [[04 - Advanced Maths/Concept - Existence and Uniqueness Theorem for Second-Order ODEs|Teorema de Existencia y Unicidad]]

## Class notes

The class notes (Notes.pdf, p. 5) write the equation as $x'' + px' + qx = 0$ with characteristic polynomial $k^2 + pk + q = 0$ and call the three cases Case 01, 02 and 03; Case 03 is derived from Euler's formula with complex-conjugate constants. See [[04 - Advanced Maths/Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients|Topic 3]], Section 4.
