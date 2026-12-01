---
materia: "Advanced Mathematics"
tipo: "MOC"
tags:
  - moc
  - matematicas-avanzadas
  - grado-aeroespacial
  - uc3m
---

# 📐 Advanced Mathematics — MOC (Map of Content)

> **Course:** Advanced Mathematics (2nd Year, B.Sc. in Aerospace Engineering, UC3M)  
> **NotebookLM Notebook:** `c27033c3-5a64-403f-a517-5847831aabcb`  
> **Master Index Return:** [[00 - Indice Central/Master Index|⬅️ Central Master Index]]  
> **Source files:** [[07 - Sources/04 - Advanced Maths/Sources Index - Advanced Maths|one note per file under `sources/`]]  
> **Interactive Web Portal:** `subjects/advanced-maths/`

---

## 🧭 Overview & Pedagogical Roadmap

The official syllabus of Advanced Mathematics for Aerospace Engineering at Universidad Carlos III de Madrid covers Ordinary Differential Equations (ODEs), dynamic systems modeling, analytical integration and qualitative stability, second-order linear oscillations, linear systems & phase portraits, and classical Partial Differential Equations (PDEs) solved via Fourier methods.

```mermaid
flowchart TD
    B1["Bloque I: 1st-Order ODEs, Modeling, Analytical Methods & Qualitative Theory"] --> B2["Bloque II: 2nd-Order Linear ODEs & Oscillations"]
    B2 --> B3["Bloque III: Linear Systems & Phase Plane Analysis"]
    B3 --> B4["Bloque IV: Classical PDEs & Fourier Analysis"]
    
    style B1 fill:#e0e7ff,stroke:#6366f1,stroke-width:2px;
    style B2 fill:#e0e7ff,stroke:#6366f1,stroke-width:2px;
    style B3 fill:#f1f5f9,stroke:#94a3b8,stroke-width:1px;
    style B4 fill:#f1f5f9,stroke:#94a3b8,stroke-width:1px;
```

---

## 📑 Syllabus Structure & Active Units

### 🚀 Bloque I: First-Order ODEs, Modeling, Analytical Methods and Qualitative Dynamics

#### Unit 1: Introduction, Modeling and Classification of ODEs
* **Unit Guide:** [[04 - Advanced Maths/Topic 1 - Introduction, Modeling and Classification of ODEs|Tema 1: Introduction, Modeling and Classification of ODEs]]
* **Theoretical Concepts:**
  * [[04 - Advanced Maths/Concept - Linearity and Order of Differential Equations|Linearity and Order of Differential Equations]] — Canonical algebraic definition $a_n(x)y^{(n)} + \dots + a_0(x)y = b(x)$, classification criteria, ODEs vs PDEs.
  * [[04 - Advanced Maths/Concept - Well-Posed Problems and Picard Theorem|Well-Posed Problems and Picard-Lindelöf Theorem]] — IVP formulations, local existence and uniqueness, Lipschitz continuity, non-uniqueness and finite-time blow-up.
  * [[04 - Advanced Maths/Concept - First-Order Physical Models|First-Order Physical Models]] — Derivations of Malthusian growth, radioactive decay, Newton's law of cooling, CSTR mixing tanks, and free fall.
  * [[04 - Advanced Maths/Concept - Logistic Equation and Carrying Capacity|Logistic Equation and Carrying Capacity]] — Verhulst model, partial fraction integration, carrying capacity saturation $M$, asymptotic limits.
  * [[04 - Advanced Maths/Concept - Navier-Stokes Poiseuille Flow Reduction|Navier-Stokes Poiseuille Flow Reduction]] — Navier-Stokes reduction to ODE in pipe flow, centerline regularity, no-slip condition, parabolic velocity profile.
* **Problem Sheet 1 (Full 4-Phase Step-by-Step Solutions):**
  1. [[04 - Advanced Maths/Problem - Ch1-P1 Classification of Differential Equations|Problem 1.1: Classification of Differential Equations]] — 10 canonical equations (Bessel, Burgers, Duffing, Newton, wave, logistic, etc.).
  2. [[04 - Advanced Maths/Problem - Ch1-P2 Malthusian Population Dynamics|Problem 1.2: Malthusian Population Dynamics]] — Exponential growth/decay, asymptotic behavior, doubling time $t_d = \frac{\ln 2}{k}$.
  3. [[04 - Advanced Maths/Problem - Ch1-P3 Plutonium 239 Radioactive Decay|Problem 1.3: Plutonium-239 Radioactive Decay]] — Half-life derivation $t_{1/2} = 24{,}000\text{ yr}$, decay constant $k = \frac{\ln 2}{24000}\text{ yr}^{-1}$.
  4. [[04 - Advanced Maths/Problem - Ch1-P4 Newton Law of Cooling Modeling|Problem 1.4: Newton's Law of Cooling Modeling]] — Thermal exchange, dependent/independent variables, parameter modeling.
  5. [[04 - Advanced Maths/Problem - Ch1-P5 Forensic Time of Death Estimation|Problem 1.5: Forensic Time of Death Estimation]] — Cooling in cold ambient $5^\circ\text{C}$, death time back-calculation to $\approx 12:33\text{ pm}$.
  6. [[04 - Advanced Maths/Problem - Ch1-P6 Saline Mixing Tank Dynamics|Problem 1.6: Saline Mixing Tank Dynamics]] — 100 L CSTR mass balance, pure water washout, asymptotic salinity with inlet concentration $s$.
  7. [[04 - Advanced Maths/Problem - Ch1-P7 Free Fall Motion under Gravity|Problem 1.7: Free Fall Motion under Gravity]] — Constant gravity acceleration, successive integrations, kinematic trajectory.
  8. [[04 - Advanced Maths/Problem - Ch1-P8 Simple Pendulum Equation of Motion|Problem 1.8: Simple Pendulum Equation of Motion]] — Newton's 2nd law along arc length and conservation of mechanical energy.
  9. [[04 - Advanced Maths/Problem - Ch1-P9 Logistic Population Growth Model|Problem 1.9: Logistic Population Growth Model]] — Exact separation of variables, partial fractions, initial value matching, $t \to \infty$ and $M \to \infty$ limits.
  10. [[04 - Advanced Maths/Problem - Ch1-P10 Laminar Viscous Poiseuille Flow|Problem 1.10: Laminar Viscous Poiseuille Flow]] — Navier-Stokes cylindrical reduction, double integration, centerline boundedness, no-slip wall condition.

---

#### Unit 2: First-Order ODEs and Qualitative Dynamics
* **Unit Guide:** [[04 - Advanced Maths/Topic 2 - First-Order ODEs and Qualitative Dynamics|Tema 2: First-Order ODEs and Qualitative Dynamics]]
* **Theoretical Concepts:**
  * [[04 - Advanced Maths/Concept - Direct Integration and Separable Equations|Métodos de Integración Directa y Ecuaciones Separables]] — Quadrature, Leibniz chain rule justification, Gaussian integrals, error functions, and finite-time blow-up thresholds.
  * [[04 - Advanced Maths/Concept - Integrating Factor and First-Order Linear Equations|Factor Integrante y Ecuaciones Lineales de Primer Orden]] — Standard form $x' + p(t)x = q(t)$, rigorous integrating factor derivation $\mu(t) = \exp(\int p dt)$, and asymptotic limit $x(t) \to b/a$.
  * [[04 - Advanced Maths/Concept - Exact Equations and Special Integrating Factors|Ecuaciones Exactas y Factores Integrantes Especiales]] — Differential forms $M dx + N dy = 0$, Euler-Cauchy-Schwarz condition $\frac{\partial M}{\partial y} = \frac{\partial N}{\partial x}$, potential surfaces $F(x, y) = C$, and special integrating factors $\mu(x), \mu(y)$.
  * [[04 - Advanced Maths/Concept - Nonlinear Substitutions and the Bernoulli Equation|Sustituciones No Lineales y Ecuación de Bernoulli]] — Linearizing reduction $z = y^{1-\alpha}$ for Bernoulli's ODE $y' - ay = b y^\alpha$, similarity ratios $u = y/x$ for homogeneous equations, and tailored substitutions.
  * [[04 - Advanced Maths/Concept - Qualitative Analysis of Autonomous ODEs and Stability|Análisis Cualitativo de EDOs Autónomas y Estabilidad]] — Autonomous flow $\dot{x} = f(x)$, equilibria $f(x^*) = 0$, linear stability via $f'(x^*)$, 1D phase line portraits, and Picard's No-Crossing Theorem for trajectory confinement.
* **Problem Sheet 2 (Full 4-Phase Step-by-Step Solutions — 17 Problems):**
  1. [[04 - Advanced Maths/Problem - Ch2-P1 Direct Integration General Solutions|Problem 2.1: Direct Integration General Solutions]] — 5 antiderivative solutions.
  2. [[04 - Advanced Maths/Problem - Ch2-P2 Separable ODEs and Asymptotic Integrals|Problem 2.2: Separable ODEs and Asymptotic Integrals]] — 5 separable equations with Gaussian blow-up threshold $y_0 = \frac{2}{\sqrt{\pi}}$.
  3. [[04 - Advanced Maths/Problem - Ch2-P3 Integrating Factor Method and Asymptotics|Problem 2.3: Integrating Factor Method and Asymptotics]] — 8 linear ODEs solved with $\mu(t)$ and $t \to \infty$ limits.
  4. [[04 - Advanced Maths/Problem - Ch2-P4 Exact Differential Equations|Problem 2.4: Exact Differential Equations]] — 4 exact equations and potential reconstruction $F(x, y) = C$.
  5. [[04 - Advanced Maths/Problem - Ch2-P5 Integrating Factor for Non-Exact Equations|Problem 2.5: Integrating Factor for Non-Exact Equations]] — Special integrating factor $\mu(x) = x$.
  6. [[04 - Advanced Maths/Problem - Ch2-P6 Exactness of Separated Differential Forms|Problem 2.6: Exactness of Separated Differential Forms]] — Universal proof that separated equations are exact.
  7. [[04 - Advanced Maths/Problem - Ch2-P7 Nonlinear Change of Variables|Problem 2.7: Nonlinear Change of Variables]] — Substitution $z = y^2$ linearizing $y' = y + x/y$.
  8. [[04 - Advanced Maths/Problem - Ch2-P8 General Bernoulli Equation Reduction|Problem 2.8: General Bernoulli Equation Reduction]] — General transformation $z = y^{1-\alpha}$.
  9. [[04 - Advanced Maths/Problem - Ch2-P9 Solution Uniqueness and Lipschitz Analysis|Problem 2.9: Solution Uniqueness and Lipschitz Analysis]] — Rigorous Lipschitz derivative testing at $x_0 = 0$.
  10. [[04 - Advanced Maths/Problem - Ch2-P10 Uniqueness via Integrating Transformation|Problem 2.10: Uniqueness via Integrating Transformation]] — Non-Picard uniqueness proof via $z(t) = y(t)\exp(\int p ds)$.
  11. [[04 - Advanced Maths/Problem - Ch2-P11 Invariance of Solution Ratios in Linear ODEs|Problem 2.11: Invariance of Solution Ratios in Linear ODEs]] — Quotient rule proof that $\frac{d}{dt}(y_1/y_2) = 0$.
  12. [[04 - Advanced Maths/Problem - Ch2-P12 Trajectory Crossing and Uniqueness Bounds|Problem 2.12: Trajectory Crossing and Uniqueness Bounds]] — No-crossing theorem bounds.
  13. [[04 - Advanced Maths/Problem - Ch2-P13 Multi-Equilibria Autonomous Phase Line Dynamics|Problem 2.13: Multi-Equilibria Autonomous Phase Line Dynamics]] — Confinement across 4 invariant intervals.
  14. [[04 - Advanced Maths/Problem - Ch2-P14 Non-Lipschitz Branching Pathology in Picard Theorem|Problem 2.14: Non-Lipschitz Branching Pathology in Picard Theorem]] — Dual solutions and Picard Lipschitz violation.
  15. [[04 - Advanced Maths/Problem - Ch2-P15 Singular ODE and Domain of Definition|Problem 2.15: Singular ODE and Domain of Definition]] — Coexistence of multiple solutions at $t = 0$ due to domain singularity.
  16. [[04 - Advanced Maths/Problem - Ch2-P16 Pitchfork Phase Line and Stability Regimes|Problem 2.16: Pitchfork Phase Line and Stability Regimes]] — Stationary points and pitchfork bifurcation.
  17. [[04 - Advanced Maths/Problem - Ch2-P17 Direct Difference Method for Uniqueness|Problem 2.17: Direct Difference Method for Uniqueness]] — Solution by inspection and uniqueness via energy functional $E(t) = [w(t)]^2$.

---

### ⚙️ Bloque II: Second-Order Linear ODEs and Oscillations

#### Unit 3: Second-Order Linear ODEs: General Theory and Constant Coefficients
* **Unit Guide:** [[04 - Advanced Maths/Topic 3 - Second-Order Linear ODEs General Theory and Constant Coefficients|Tema 3: Second-Order Linear ODEs General Theory and Constant Coefficients]]
* **Theoretical Concepts:**
  * [[04 - Advanced Maths/Concept - Existence and Uniqueness Theorem for Second-Order ODEs|Teorema de Existencia y Unicidad para EDOs de Segundo Orden]] — Standard normalized form $x'' + p(t)x' + q(t)x = f(t)$, existence and uniqueness (local form: Robinson Theorem 11.1), two initial conditions $x(t_0)=x_0, x'(t_0)=y_0$, global existence without finite-time blow-up, and reduction to $2\times 2$ first-order system.
  * [[04 - Advanced Maths/Concept - Linear Operator and the Superposition Principle|Operador Lineal y Principio de Superposición]] — Differential operator $L[x] = x'' + p(t)x' + q(t)x$, linearity proof, Superposition Principle for homogeneous equations, algebraic structure $\ker(L) \subset C^2(I)$, and general non-homogeneous decomposition $x = x_h + x_p$.
  * [[04 - Advanced Maths/Concept - Linear Independence of Functions and the Wronskian Determinant|Independencia Lineal de Funciones y Determinante Wronskiano]] — Linear independence definition, IVP solvability, the Wronskian determinant $W[x_1, x_2](t) = x_1 x_2' - x_2 x_1'$, fundamental solution sets, and constructive proof that $\dim(\ker(L)) = 2$.
  * [[04 - Advanced Maths/Concept - Abel's Identity and Properties of the Wronskian|Identidad de Abel y Propiedades del Wronskiano]] — Derivation of $W'(t) = -p(t)W(t)$, Abel's identity $W(t) = W(t_0)\exp(-\int p ds)$, the Wronskian Dichotomy (either non-zero everywhere or identically zero), and d'Alembert reduction of order.
  * [[04 - Advanced Maths/Concept - Homogeneous Equations with Constant Coefficients and the Characteristic Equation|Ecuaciones Homogéneas con Coeficientes Constantes y Ecuación Característica]] — Exponential ansatz $x = e^{kt}$, characteristic equation $a k^2 + b k + c = 0$, distinct real roots ($\Delta > 0$), repeated root ($\Delta = 0$) with proof of $t e^{kt}$, complex conjugate roots ($\Delta < 0$) via Euler's formula, polar amplitude-phase form $M e^{\rho t}\cos(\omega t - \phi)$, and mechanical damping regimes.
* **Problem Sheet 3 (Full 4-Phase Step-by-Step Solutions — 11 Problems):**
  1. [[04 - Advanced Maths/Problem - Ch3-P1 Linear Independence via Wronskian|Problem 3.1: Linear Independence via Wronskian]] — Wronskian evaluation for exponential, secular, and oscillatory pairs.
  2. [[04 - Advanced Maths/Problem - Ch3-P2 Abels Identity and Wronskian Dichotomy|Problem 3.2: Abel's Identity and Wronskian Dichotomy]] — Rigorous proof of $W' = -p_1(t)W$ and the zero/non-zero dichotomy.
  3. [[04 - Advanced Maths/Problem - Ch3-P3 Peano Counterexample on Wronskian Vanishing|Problem 3.3: Peano Counterexample on Wronskian Vanishing]] — Non-equivalence of $W \equiv 0$ and dependence for non-ODE functions ($t^2|t|, t^3$).
  4. [[04 - Advanced Maths/Problem - Ch3-P4 Second Order Homogeneous Linear ODEs with IVPs|Problem 3.4: Second-Order Homogeneous Linear ODEs with IVPs]] — 15 complete initial value problems (subproblems i to xv) covering all root configurations.
  5. [[04 - Advanced Maths/Problem - Ch3-P5 Saddle Invariant Manifold and Asymptotic Decay|Problem 3.5: Saddle Invariant Manifold and Asymptotic Decay]] — Stable manifold condition $y_0 = -k_2 x_0$ for asymptotic decay in saddle equilibria.
  6. [[04 - Advanced Maths/Problem - Ch3-P6 Amplitude-Phase Transformation for Oscillations|Problem 3.6: Amplitude-Phase Transformation for Oscillations]] — Derivation of $M = \sqrt{A^2+B^2}$ and $\phi = \arctan(B/A)$.
  7. [[04 - Advanced Maths/Problem - Ch3-P7 Simple Pendulum Energy and Small Oscillations|Problem 3.7: Simple Pendulum Energy and Small Oscillations]] — Mechanical energy conservation, $\ddot{\theta} = -(g/L)\sin\theta$, and small-amplitude frequency $\omega = \sqrt{g/L}$.
  8. [[04 - Advanced Maths/Problem - Ch3-P8 Damped Harmonic Oscillator Regimes|Problem 3.8: Damped Harmonic Oscillator Regimes]] — Underdamped, critically damped ($\mu_c = 2\sqrt{mk}$), and overdamped physical regimes.
  9. [[04 - Advanced Maths/Problem - Ch3-P9 Falling Chain from Table and Hyperbolic Motion|Problem 3.9: Falling Chain from Table and Hyperbolic Motion]] — Newton's 2nd law along table edge, hyperbolic solution $x_0\cosh(\alpha t)$, and detachment time $t^* \approx 1.637\text{ s}$.
  10. [[04 - Advanced Maths/Problem - Ch3-P10 Parachutist Linear Drag and Terminal Velocity|Problem 3.10: Parachutist Linear Drag and Terminal Velocity]] — Velocity ODE with linear aerodynamic drag, terminal speed $v_\infty = mg/c$, and comparison with free fall.
  11. [[04 - Advanced Maths/Problem - Ch3-P11 Euler-Cauchy Equation via Exponential Transformation|Problem 3.11: Euler-Cauchy Equation via Exponential Transformation]] — Chain rule transformation $x = e^z$ and resonant solution for $p=3, q=-3, g=4x$.
* **Problem Sheet 3, part 2 (9 exercises, step by step):** [[04 - Advanced Maths/Problem Set - Chapter 3 Part 2|Problem Set - Chapter 3 Part 2]] - eleven forced IVPs by undetermined coefficients, superposition, beats and resonance, amplitude and phase of the damped forced oscillator, higher-order equations, variation of constants, IVP splitting and reduction of order. Web page: `subjects/advanced-maths/problemas/topic-3-part-2.html`.

---

### 🔄 Bloque III: Linear Systems and Phase Plane Analysis
* **Topics:** First-order systems $\dot{\mathbf{x}} = A\mathbf{x}$, eigenvalues and eigenvectors, classification of critical points (nodes, saddles, spirals, centers), stability analysis, phase portraits, non-linear perturbations and linearization.
* **Unit Guide (Topic 4 — Linear Systems):** [[04 - Advanced Maths/Topic 4 - Systems of Linear ODEs and Phase Portraits|Tema 4: Systems of Linear ODEs and Phase Portraits]] (class notes pp. 9-10).
* **Unit Guide (Topic 5 — Nonlinear Systems):** [[04 - Advanced Maths/Topic 5 - Coupled Nonlinear Systems and the Phase Plane|Tema 5: Coupled Nonlinear Systems and the Phase Plane]] (`Notes03-05-Nov_v2.pdf`, pp. 1-17; `Solved_exer_nonlinear_system.pdf`, pp. 1-5; Robinson Ch. 31-35; Sheet 5). Web page: `subjects/advanced-maths/teoria/topic-5.html`.
* **Concept notes (Oct 13 and Oct 15 lectures, Robinson Ch. 29-30):**
  * [[04 - Advanced Maths/Concept - Planar Systems with Complex Eigenvalues|Planar Systems with Complex Eigenvalues]] — $\mathbf z = Q^{-1}\mathbf x$ with $Q = [\mathbf u \mid \mathbf w]$, $J = \begin{pmatrix} \rho & \omega \\ -\omega & \rho \end{pmatrix}$, polar solution, spirals and centre in the $\mathbf z$- and $\mathbf x$-planes, sense of rotation.
  * [[04 - Advanced Maths/Concept - Planar Systems with a Repeated Eigenvalue|Planar Systems with a Repeated Eigenvalue]] — $m_a$ vs $m_g$, stars ($A = \lambda I$), Jordan chain, $z_1 = (c_1 + c_2t)e^{\lambda t}$, improper nodes with a full worked example.
* **Problem Sheets 4, parts 1 and 2 (19 exercises, step by step):** [[04 - Advanced Maths/Problem Set - Chapter 4 Part 1|Problem Set - Chapter 4 Part 1]] (systems, elimination, real eigenvalues, decoupling) and [[04 - Advanced Maths/Problem Set - Chapter 4 Part 2|Problem Set - Chapter 4 Part 2]] (complex and repeated eigenvalues, canonical forms, nine portraits). Web pages: `topic-4-part-1.html` and `topic-4-part-2.html` in `subjects/advanced-maths/problemas/`.
* **Problem Sheet 5 (10 exercises, step by step):** [[04 - Advanced Maths/Problem Set - Chapter 5|Problem Set - Chapter 5]] (`probls_ch5_2627.pdf`). Web page: `subjects/advanced-maths/problemas/topic-5-problems.html`.
  1. [[04 - Advanced Maths/Problem - Ch5-P1 Linearisation Failure at a Centre|Problem 5.1: Linearisation Failure at a Centre]]
  2. [[04 - Advanced Maths/Problem - Ch5-P2 Seven Two-Species Population Models|Problem 5.2: Seven Two-Species Population Models]]
  3. [[04 - Advanced Maths/Problem - Ch5-P3 Two Cooperative Species Models|Problem 5.3: Two Cooperative Species Models]]
  4. [[04 - Advanced Maths/Problem - Ch5-P4 Conservative Particles in Three Potential Wells|Problem 5.4: Conservative Particles in Three Potential Wells]]
  5. [[04 - Advanced Maths/Problem - Ch5-P5 Particle Moving on a Wire of Height V(x)|Problem 5.5: Particle Moving on a Wire of Height V(x)]]
  6. [[04 - Advanced Maths/Problem - Ch5-P6 Damped Motion in Three Potential Wells|Problem 5.6: Damped Motion in Three Potential Wells]]
  7. [[04 - Advanced Maths/Problem - Ch5-P7 Damped Particle on a Wire Qualitative Equivalence|Problem 5.7: Damped Particle on a Wire Qualitative Equivalence]]
  8. [[04 - Advanced Maths/Problem - Ch5-P8 Simple Pendulum Energy Conservation and Phase Portrait|Problem 5.8: Simple Pendulum Energy Conservation and Phase Portrait]]
  9. [[04 - Advanced Maths/Problem - Ch5-P9 Damped Simple Pendulum Energy Dissipation and Regimes|Problem 5.9: Damped Simple Pendulum Energy Dissipation and Regimes]]
  10. [[04 - Advanced Maths/Problem - Ch5-P10 Quadratically Damped Pendulum and Lyapunov Stability|Problem 5.10: Quadratically Damped Pendulum and Lyapunov Stability]]
* *Status: web pages available (`subjects/advanced-maths/teoria/topic-4.html`, `subjects/advanced-maths/teoria/topic-5.html`, and `subjects/advanced-maths/problemas/topic-5-problems.html`).*

---

### 🌊 Bloque IV: Classical PDEs and Fourier Analysis
* **Unit Guide (Topic 6 — Heat Equation, Sturm-Liouville & Fourier Series):** [[04 - Advanced Maths/Topic 6 - Heat Equation, Sturm-Liouville Problems and Fourier Series|Tema 6: The Heat Equation, Sturm-Liouville Problems and Fourier Series]] (`Notes09-12-Nov.pdf`, pp. 1-14; Haberman Ch. 1-3, 5; Sheet 6). Web page: `subjects/advanced-maths/teoria/topic-6.html`.
* **Topics:** 1D heat equation with zero Dirichlet BCs, separation of variables $u = \phi(x)T(t)$, eigenvalue problems ($\lambda > 0, = 0, < 0$), superposition, Fourier series and periodic extensions, orthogonality and Euler-Fourier coefficients, symmetry and half-range expansions, pointwise convergence, term-by-term differentiation, and Sturm-Liouville extensions (Dirichlet, Neumann, mixed, Robin, Lagrange's identity & Green's formula, integrating factor, Euler equation, Rayleigh quotient).
* **Problem Sheet 6 (9 exercises, step by step):** [[04 - Advanced Maths/Problem Set - Chapter 6|Problem Set - Chapter 6]] (`probls_ch6_2627.pdf`). Web page: `subjects/advanced-maths/problemas/topic-6-problems.html`.
  1. [[04 - Advanced Maths/Problem - Ch6-P1 Sturm-Liouville Eigenvalues under Four Boundary Conditions|Problem 6.1: Sturm-Liouville Eigenvalues under Four Boundary Conditions]]
  2. [[04 - Advanced Maths/Problem - Ch6-P2 Non-Standard Constant-Coefficient Eigenvalue Problems|Problem 6.2: Non-Standard Constant-Coefficient Eigenvalue Problems]]
  3. [[04 - Advanced Maths/Problem - Ch6-P3 Integrating Factor for Sturm-Liouville Self-Adjoint Form|Problem 6.3: Integrating Factor for Sturm-Liouville Self-Adjoint Form]]
  4. [[04 - Advanced Maths/Problem - Ch6-P4 Euler-Cauchy Eigenvalue Problem and Rayleigh Quotient|Problem 6.4: Euler-Cauchy Eigenvalue Problem and Rayleigh Quotient]]
  5. [[04 - Advanced Maths/Problem - Ch6-P5 Fourier Series of Nine Functions|Problem 6.5: Fourier Series of Nine Functions]]
  6. [[04 - Advanced Maths/Problem - Ch6-P6 Fourier Series via Trigonometric Identities without Integrating|Problem 6.6: Fourier Series via Trigonometric Identities without Integrating]]
  7. [[04 - Advanced Maths/Problem - Ch6-P7 Orthogonality Relations of Sine and Cosine Families|Problem 6.7: Orthogonality Relations of Sine and Cosine Families]]
  8. [[04 - Advanced Maths/Problem - Ch6-P8 Sketching Fourier Series and Periodic Extensions|Problem 6.8: Sketching Fourier Series and Periodic Extensions]]
  9. [[04 - Advanced Maths/Problem - Ch6-P9 Fourier Series of Even and Odd Periodic Functions|Problem 6.9: Fourier Series of Even and Odd Periodic Functions]]
* **Problem Sheet 7 (19 exercises, step by step):** [[04 - Advanced Maths/Problem Set - Chapter 7|Problem Set - Chapter 7]] (`probls_ch7_2627.pdf`). Web page: `subjects/advanced-maths/problemas/topic-7-problems.html`.
  1. [[04 - Advanced Maths/Problem - Ch7-P1 Equilibrium Temperature Distributions of a Rod|Problem 7.1: Equilibrium Temperature Distributions of a Rod]]
  2. [[04 - Advanced Maths/Problem - Ch7-P2 Conservation of Thermal Energy in an Insulated Rod|Problem 7.2: Conservation of Thermal Energy in an Insulated Rod]]
  3. [[04 - Advanced Maths/Problem - Ch7-P3 Uniqueness for the Dirichlet Heat Problem by the Energy Method|Problem 7.3: Uniqueness for the Dirichlet Heat Problem by the Energy Method]]
  4. [[04 - Advanced Maths/Problem - Ch7-P4 Uniqueness for the Neumann Heat Problem|Problem 7.4: Uniqueness for the Neumann Heat Problem]]
  5. [[04 - Advanced Maths/Problem - Ch7-P5 Heat Equation with Zero Temperature at the Ends|Problem 7.5: Heat Equation with Zero Temperature at the Ends]]
  6. [[04 - Advanced Maths/Problem - Ch7-P6 Heat Equation with Insulated Ends|Problem 7.6: Heat Equation with Insulated Ends]]
  7. [[04 - Advanced Maths/Problem - Ch7-P7 Heat Equation in a Thin Circular Ring|Problem 7.7: Heat Equation in a Thin Circular Ring]]
  8. [[04 - Advanced Maths/Problem - Ch7-P8 Uniqueness for Laplace and Poisson Problems via the Divergence Theorem|Problem 7.8: Uniqueness for Laplace and Poisson Problems via the Divergence Theorem]]
  9. [[04 - Advanced Maths/Problem - Ch7-P9 Laplace Equation on a Rectangle with Dirichlet Data|Problem 7.9: Laplace Equation on a Rectangle with Dirichlet Data]]
  10. [[04 - Advanced Maths/Problem - Ch7-P10 Laplace Equation on a Rectangle with Neumann Data|Problem 7.10: Laplace Equation on a Rectangle with Neumann Data]]
  11. [[04 - Advanced Maths/Problem - Ch7-P11 Laplace Equation on the Unit Square|Problem 7.11: Laplace Equation on the Unit Square]]
  12. [[04 - Advanced Maths/Problem - Ch7-P12 Laplace Equation in a Half Disc|Problem 7.12: Laplace Equation in a Half Disc]]
  13. [[04 - Advanced Maths/Problem - Ch7-P13 Laplace Equation in a Quarter of a Ring|Problem 7.13: Laplace Equation in a Quarter of a Ring]]
  14. [[04 - Advanced Maths/Problem - Ch7-P14 Uniqueness for the Wave Equation by the Energy Method|Problem 7.14: Uniqueness for the Wave Equation by the Energy Method]]
  15. [[04 - Advanced Maths/Problem - Ch7-P15 Vibrating String with Fixed Ends|Problem 7.15: Vibrating String with Fixed Ends]]
  16. [[04 - Advanced Maths/Problem - Ch7-P16 Vibrations of a Rectangular Membrane|Problem 7.16: Vibrations of a Rectangular Membrane]]
  17. [[04 - Advanced Maths/Problem - Ch7-P17 Vibrations of a Circular Membrane|Problem 7.17: Vibrations of a Circular Membrane]]
  18. [[04 - Advanced Maths/Problem - Ch7-P18 Wave Equation with Damping and Potential Term|Problem 7.18: Wave Equation with Damping and Potential Term]]
  19. [[04 - Advanced Maths/Problem - Ch7-P19 Damped Wave Equation Regimes|Problem 7.19: Damped Wave Equation Regimes]]
* *Status: Topic 6 theory and problem web pages available (`subjects/advanced-maths/teoria/topic-6.html`, `subjects/advanced-maths/problemas/topic-6-problems.html`).*

---

### Exam practice: problem bank and simulator
* **Exam analysis:** [[04 - Advanced Maths/Exam Analysis - Official Papers 2011-2025|Exam Analysis - Official Papers 2011-2025]] - structure, theme frequencies and archetypes of the official first partials, second partials and finals.
* **Second midterm 2026-27:** [[04 - Advanced Maths/Exam Analysis - Midterm 2 Prediction 2026-27|Exam Analysis - Midterm 2 Prediction 2026-27]] - style of the 2026 first midterm, lecturer groups, parents and predicted structure; model exams [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam A|A]], [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam B|B]] and [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam C|C]] (PDFs in `attachments/AM-MT2-models/`).
* **Problem bank (22 exam-style problems, SymPy-verified):** [[04 - Advanced Maths/Problem Bank/Problem Set - Advanced Maths Problem Bank|Problem Set - Advanced Maths Problem Bank]] - P01 to P07 first partial, P08 to P14 second partial, P15 to P22 final. Web pages: `subjects/advanced-maths/extra-problems/`; timed exams: `subjects/advanced-maths/simulator/index.html` (`?exam=midterm-1|midterm-2|final`).
* **Formula sheet (Units 1 to 6, derivations step by step):** [[04 - Advanced Maths/Formula Sheet - Advanced Maths|Formula Sheet - Advanced Maths]] - web page `subjects/advanced-maths/formula-sheet/index.html`, generated by `python tools/build_formula_sheet.py`.

---

## 🔗 Cross-Subject Aerospace Connections
* **Fluid Mechanics (`01 - Fluid Mechanics`):** Direct application of Navier-Stokes simplification to Hagen-Poiseuille pipe flow ([[04 - Advanced Maths/Concept - Navier-Stokes Poiseuille Flow Reduction|Navier-Stokes Reduction]] $\leftrightarrow$ [[01 - Fluid Mechanics/Fluid Mechanics MOC|Fluid Mechanics MOC]]).
* **Engineering Mechanics (`03 - Engineering Mechanics`):** Pendulum and mass-spring dynamics ([[04 - Advanced Maths/Problem - Ch1-P8 Simple Pendulum Equation of Motion|Pendulum Equation]] $\leftrightarrow$ [[03 - Engineering Mechanics/Engineering Mechanics MOC|Engineering Mechanics MOC]]).
* **Aerodynamics & Aeroelastic Stability:** Pitchfork bifurcation and trim stability ([[04 - Advanced Maths/Problem - Ch2-P16 Pitchfork Phase Line and Stability Regimes|Problem 2.16]]).

## Class schedule

* [[04 - Advanced Maths/Schedule - Advanced Maths 2026-27|Schedule - Advanced Maths 2026-27]]: lecture log of the ODE part (what was covered in each lecture), used by the account calendar.
