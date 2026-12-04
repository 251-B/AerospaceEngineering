---
type: problem-set
subject: Advanced Maths
topic: "Second midterm model exam C: predator-prey system, Fourier series of x, Neumann Sturm-Liouville problem with an integrating factor"
sources: "Practice paper written for the portal (not an official exam); structure predicted in Exam Analysis - Midterm 2 Prediction 2026-27"
difficulty: 3
tags:
  - model-exam
  - midterm-2
  - nonlinear-systems
  - fourier-series
  - sturm-liouville
---

# Problem Set - Midterm 2 Model Exam C

> [!note] Practice paper, not an official exam
> Written for the portal from the predicted structure of the 2026-27 second midterm ([[04 - Advanced Maths/Exam Analysis - Midterm 2 Prediction 2026-27|Exam Analysis - Midterm 2 Prediction 2026-27]]). Every result was checked with SymPy. Other models: [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam A|Model Exam A]], [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam B|Model Exam B]]. Hub: [[Advanced Maths MOC]]. PDF: `vault/attachments/AM-MT2-models/AM-MT2-Model-C.pdf`.

## Exam paper

**Advanced Mathematics - Second Midterm Exam (model C).** Bachelor in Aerospace Engineering. Instructions: justify all your answers with the theory seen in class. The duration of the exam is 60 minutes.

**Problem 1 [0.5+1.5+1 = 3 points].** A prey population $x(t) \ge 0$ and a predator population $y(t) \ge 0$ satisfy

$$x' = x\,(2 - x - y), \qquad y' = y\,(x - 1).$$

1. Find the stationary points in the closed first quadrant.
2. Linearise the system and classify the stationary points in the linear system. Say which classifications hold for the nonlinear system, and why.
3. Draw the nullclines, sketch the phase portrait in $x, y \ge 0$ and describe the long-term behaviour of both populations.

**Problem 2 [1.5+0.5+1 = 3 points].** Let $f(x) = x$ for $-1 \le x \le 1$.

1. Calculate the Fourier series of $f$ on $[-1,1]$.
2. Say what value the series takes at $x = 1$ and at $x = \frac12$, and deduce $\displaystyle 1 - \frac13 + \frac15 - \frac17 + \dots$
3. (Theory.) Can this series be differentiated term by term? Answer with the theorem seen in class and show what happens if you do it.

**Problem 3 [1+2+1 = 4 points].** Consider

$$y'' - 2y' + \lambda y = 0, \quad 0 < x < \pi, \qquad y'(0) = 0, \quad y'(\pi) = 0 .$$

1. Find an integrating factor that writes the equation in Sturm-Liouville form, and identify $p$, $q$ and $\sigma$.
2. Find all the eigenvalues and eigenfunctions. (Treat $\lambda < 1$, $\lambda = 1$ and $\lambda > 1$.)
3. (Theory.) From the Sturm-Liouville form, derive the Rayleigh quotient and use it to prove $\lambda \ge 0$ without the solution of part 2. When is $\lambda = 0$ possible? Check the number of zeros of the first three eigenfunctions against the theorem for regular problems.

## Solutions

### Problem 1

**Stationary points.** $x' = 0$ gives $x = 0$ or $x + y = 2$; $y' = 0$ gives $y = 0$ or $x = 1$.

| Combination | Point |
| :--- | :--- |
| $x = 0$, $y = 0$ | $(0,0)$ |
| $x + y = 2$, $y = 0$ | $(2,0)$ |
| $x + y = 2$, $x = 1$ | $(1,1)$ |

The combination $x = 0$ with $x = 1$ is impossible.

**Linearisation.** $F = (2x - x^2 - xy,\ xy - y)$, so

$$J_F(x,y) = \begin{pmatrix} 2 - 2x - y & -x \\ y & x - 1\end{pmatrix}.$$

| Point | $J_F$ | $\operatorname{tr}$, $\det$ | Eigenvalues | Linear type |
| :--- | :--- | :--- | :--- | :--- |
| $(0,0)$ | $\begin{pmatrix}2&0\\0&-1\end{pmatrix}$ | $1,\ -2$ | $2$ along $(1,0)$; $-1$ along $(0,1)$ | saddle |
| $(2,0)$ | $\begin{pmatrix}-2&-2\\0&1\end{pmatrix}$ | $-1,\ -2$ | $-2$ along $(1,0)$; $1$ along $(-2,3)$ | saddle |
| $(1,1)$ | $\begin{pmatrix}-1&-1\\1&0\end{pmatrix}$ | $-1,\ 1$ | $-\frac12 \pm i\frac{\sqrt3}{2}$ | stable spiral |

At $(2,0)$, for $\mu = 1$ the first row gives $-3v_1 - 2v_2 = 0$, so $v = (-2,3)$, which points into the quadrant. At $(1,1)$ the discriminant is $\operatorname{tr}^2 - 4\det = 1 - 4 = -3 < 0$ and $\operatorname{tr} < 0$: a stable spiral. Its sense: applying $J_F$ to the displacement $(1,0)$ gives $(-1, 1)$, so a point displaced to the right moves up. The rotation is counter-clockwise.

**What carries over.** All three points are hyperbolic (no eigenvalue with zero real part). By the linearisation theorem (Notes03-05-Nov_v2.pdf pp. 9-10), the nonlinear system has saddles at $(0,0)$ and $(2,0)$ and a stable spiral at $(1,1)$.

**Global portrait.** The axes are invariant. On the $x$-axis, $x' = x(2-x)$ carries $x > 0$ to $2$. On the $y$-axis, $y' = -y$ makes the predators die out without prey. The nullclines are $x = 0$ and the line $x + y = 2$ (where $x' = 0$), and $y = 0$ and the line $x = 1$ (where $y' = 0$). The signs of $(x', y')$ are:

| Region | $x'$ | $y'$ |
| :--- | :---: | :---: |
| $x < 1$, below $x + y = 2$ | $+$ | $-$ |
| $x > 1$, below $x + y = 2$ | $+$ | $+$ |
| $x > 1$, above $x + y = 2$ | $-$ | $+$ |
| $x < 1$, above $x + y = 2$ | $-$ | $-$ |

The flow turns counter-clockwise around $(1,1)$ through the four regions. The unstable manifold of $(2,0)$ enters the quadrant and spirals into $(1,1)$. Every solution with $x(0) > 0$ and $y(0) > 0$ tends to $(1,1)$: **coexistence with damped oscillations** of both populations.

> [!tip] Extension (beyond what part 3 asks)
> The claim that every solution tends to $(1,1)$ can be proved with $W = x - 1 - \ln x + y - 1 - \ln y$, which is positive except at $(1,1)$. Along solutions, $\dot W = (x-1)(2-x-y) + (y-1)(x-1) = -(x-1)^2 \le 0$ (Lyapunov's method, as in probls_ch5 Ex 10).

### Problem 2

**Coefficients.** $f$ is odd, so $a_0 = a_n = 0$. With $\int_{-1}^1\sin^2(n\pi x)\,dx = 1$, and because $x\sin(n\pi x)$ is even,

$$b_n = 2\int_0^1 x\sin(n\pi x)\,dx = 2\left\{\left[-\frac{x\cos n\pi x}{n\pi}\right]_0^1 + \frac{1}{n\pi}\int_0^1\cos n\pi x\,dx\right\} = 2\left(-\frac{(-1)^n}{n\pi} + 0\right) = \frac{2(-1)^{n+1}}{n\pi}.$$

$$\boxed{\,x \sim \sum_{n=1}^{\infty}\frac{2(-1)^{n+1}}{n\pi}\sin(n\pi x)\,}$$

**Values.** By the convergence theorem (Notes09-12-Nov.pdf p. 13), the 2-periodic extension of $f$ jumps at $x = \pm1$, from $f(1^-) = 1$ to $f(-1^+) = -1$. At $x = 1$ the series gives the average, $\frac12(1 + (-1)) = 0$; indeed every term has $\sin n\pi = 0$. At $x = \frac12$ the extension is continuous, so the series equals $\frac12$. Using $\sin(n\pi/2) = 0$ for even $n$ and $(-1)^k$ for $n = 2k+1$, where $(-1)^{n+1} = 1$:

$$\frac12 = \frac{2}{\pi}\sum_{k=0}^\infty\frac{(-1)^k}{2k+1}\quad\Longrightarrow\quad \boxed{1 - \frac13 + \frac15 - \dots = \frac{\pi}{4}}$$

**Term-by-term differentiation.** The theorem of Notes09-12-Nov.pdf pp. 13-14 allows it when $f$ is continuous, $f'$ is piecewise smooth and the periodic extension is continuous, which requires $f(-1) = f(1)$. Here $f(-1) = -1 \ne 1 = f(1)$, so the theorem does not apply. Differentiating anyway gives

$$\sum_{n=1}^{\infty} 2(-1)^{n+1}\cos(n\pi x),$$

whose terms do not tend to $0$ (at $x = 0$ they are $\pm 2$). It therefore diverges, while $f' = 1$. This is the counterexample $f(x) = x$ shown in class.

### Problem 3

**1. Integrating factor.** We need $(\mu y')' = \mu y'' + \mu' y' = \mu(y'' - 2y')$, that is $\mu' = -2\mu$, so $\mu = e^{-2x}$. Then

$$(e^{-2x}y')' + \lambda\,e^{-2x}y = 0, \qquad p = e^{-2x},\quad q = 0,\quad \sigma = e^{-2x}.$$

These are continuous with $p, \sigma > 0$ on $[0,\pi]$, and the boundary conditions are Neumann: a regular problem.

**2. Eigenvalues.** The characteristic equation $r^2 - 2r + \lambda = 0$ gives $r = 1 \pm \sqrt{1-\lambda}$.

- $\lambda < 1$, $k = \sqrt{1-\lambda} > 0$: $y = Ae^{(1+k)x} + Be^{(1-k)x}$ and $y' = A(1+k)e^{(1+k)x} + B(1-k)e^{(1-k)x}$. The conditions $y'(0) = y'(\pi) = 0$ form a linear system for $(A,B)$ with determinant
$$(1+k)(1-k)\big[e^{(1-k)\pi} - e^{(1+k)\pi}\big].$$
The bracket is non-zero for $k > 0$, so a non-trivial solution exists only for $k = 1$, that is $\lambda = 0$. Then $y = Ae^{2x} + B$ and $y'(0) = 2A = 0$, giving $\lambda_0 = 0$ with $y_0 = 1$.
- $\lambda = 1$: $y = e^x(A + Bx)$ and $y' = e^x(A + B + Bx)$. Then $y'(0) = A + B = 0$ and $y'(\pi) = e^\pi B\pi = 0$, so $A = B = 0$: trivial.
- $\lambda > 1$, $\omega = \sqrt{\lambda - 1}$: $y = e^x(A\cos\omega x + B\sin\omega x)$ and, by the product rule, $y' = e^x\big[(A + B\omega)\cos\omega x + (B - A\omega)\sin\omega x\big]$. Then $y'(0) = A + B\omega = 0$, so $A = -B\omega$, and $y'(\pi) = e^\pi B(1 + \omega^2)\sin\omega\pi = 0$, so $\omega = n$.

$$\boxed{\lambda_0 = 0,\ y_0 = 1; \qquad \lambda_n = 1 + n^2,\ y_n = e^{x}\big(\sin nx - n\cos nx\big),\ n \ge 1}$$

The eigenvalues are $0 < 2 < 5 < 10 < \dots \to \infty$.

**3. Rayleigh quotient** (Notes_Sturm-Liouville_handwritten.pdf pp. 5-6). Multiply $(p\,y')' + \lambda\sigma y = 0$ by $y$ and integrate over $[0,\pi]$:

$$\int_0^\pi y\,(p\,y')'\,dx + \lambda\int_0^\pi \sigma y^2\,dx = 0 .$$

Integrating the first term by parts, $\int_0^\pi y\,(p\,y')'\,dx = \big[p\,y\,y'\big]_0^\pi - \int_0^\pi p\,(y')^2\,dx$. Hence

$$\lambda = \frac{-\big[p\,y\,y'\big]_0^\pi + \int_0^\pi p\,(y')^2\,dx}{\int_0^\pi \sigma y^2\,dx}.$$

With $y'(0) = y'(\pi) = 0$ the boundary term vanishes, so $\lambda = \dfrac{\int_0^\pi e^{-2x}(y')^2\,dx}{\int_0^\pi e^{-2x}y^2\,dx} \ge 0$, since both integrands are non-negative and $y \not\equiv 0$. $\lambda = 0$ requires $y' \equiv 0$: only constants, which is $\lambda_0$, $y_0 = 1$. For $y_1$ the quotient gives $2 = \lambda_1$ (SymPy check).

**Zeros.** $y_0 = 1$ has no zeros. $y_1 = e^x(\sin x - \cos x)$ vanishes at $x = \pi/4$ only. $y_2$ vanishes where $\tan 2x = 2$, at $x \approx 0.554$ and $x \approx 2.124$. So the $k$-th eigenvalue ($k = 1, 2, 3$) has $k - 1$ zeros in $(0,\pi)$, as the theorem states (p. 2).

## Marking criteria

| Part | Points | Criteria |
| :--- | :---: | :--- |
| P1.1 | 0.5 | three points, impossible combination noted |
| P1.2 | 1.5 | Jacobian 0.25; each point 0.25 (0.75); spiral sense 0.25; theorem cited 0.25 |
| P1.3 | 1 | nullclines and signs 0.25; local pictures 0.25; global sketch 0.25; interpretation 0.25 |
| P2.1 | 1.5 | parity 0.25; $b_n$ by parts 1.0; series 0.25 |
| P2.2 | 0.5 | value at $x = 1$ with the jump 0.25; the sum 0.25 |
| P2.3 | 1 | hypotheses of the theorem and why they fail 0.5; divergence of the differentiated series 0.5 |
| P3.1 | 1 | integrating factor 0.5; $p, q, \sigma$ 0.5 |
| P3.2 | 2 | $\lambda < 1$ including $\lambda_0 = 0$ 0.75; $\lambda = 1$ 0.25; $\lambda > 1$ 0.75; list 0.25 |
| P3.3 | 1 | derivation 0.5; $\lambda \ge 0$ and the case $\lambda = 0$ 0.25; zero count 0.25 |

## Where each problem comes from

| Problem | Parent | Relation |
| :--- | :--- | :--- |
| P1 | probls_ch5 Ex 2(vii), $x(3-x-y)$, $y(-2+x)$, and Ex 2(v); class 3 Nov (populations) | same technique, other data |
| P2 | probls_ch6 Ex 5(ii), $f(x) = x$ (done in class on 12 Nov), and the counterexample $f(x) = x$ of the next class (Notes09-12-Nov.pdf pp. 13-14) | almost identical to the class example, on $[-1,1]$ with a sum added |
| P3 | probls_ch6 Ex 2(iii) ($y'' - 3y' + 3(1+\lambda)y = 0$, Neumann; not logged as done in class), Ex 3 (integrating factor, 26 Nov), Ex 4 (Rayleigh, 24 Nov) | same technique, other data |
