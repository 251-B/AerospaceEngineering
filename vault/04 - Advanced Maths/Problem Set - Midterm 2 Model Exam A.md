---
type: problem-set
subject: Advanced Maths
topic: "Second midterm model exam A: nonlinear systems, Fourier series, Sturm-Liouville"
sources: "Practice paper written for the portal (not an official exam); structure predicted in Exam Analysis - Midterm 2 Prediction 2026-27"
difficulty: 2
tags:
  - model-exam
  - midterm-2
  - nonlinear-systems
  - fourier-series
  - sturm-liouville
---

# Problem Set - Midterm 2 Model Exam A

> [!note] Practice paper, not an official exam
> Written for the portal from the predicted structure of the 2026-27 second midterm ([[04 - Advanced Maths/Exam Analysis - Midterm 2 Prediction 2026-27|Exam Analysis - Midterm 2 Prediction 2026-27]]). Every result was checked with SymPy. Model B: [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam B|Model Exam B]]; Model C: [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam C|Model Exam C]]. Hub: [[Advanced Maths MOC]]. PDF: `vault/attachments/AM-MT2-models/AM-MT2-Model-A.pdf`.

## Exam paper

**Advanced Mathematics - Second Midterm Exam (model A).** Bachelor in Aerospace Engineering. Instructions: justify all your answers with the theory seen in class. The duration of the exam is 60 minutes.

**Problem 1 [0.5+1.5+1 = 3 points].** Two species compete for the same resource. Their populations $x(t)\ge 0$ and $y(t)\ge 0$ satisfy

$$x' = x\,(3 - x - 2y), \qquad y' = y\,(2 - x - y).$$

1. Find the stationary points in the closed first quadrant.
2. Linearise the system and classify the stationary points in the linear system. Say which of these classifications also hold for the nonlinear system, and why.
3. Sketch the phase portrait of the nonlinear system in $x, y \ge 0$ and describe the long-term fate of the two species.

**Problem 2 [2+1 = 3 points].** Let $f(x) = x^2$ for $-1 \le x \le 1$.

1. Calculate the Fourier series of $f$ on $[-1, 1]$.
2. Use this series to calculate $\displaystyle S_1 = \sum_{n=1}^{\infty}\frac{1}{n^2}$ and $\displaystyle S_2 = \sum_{n=1}^{\infty}\frac{(-1)^{n+1}}{n^2}$. Justify the value the series takes at the points you use.

**Problem 3 [2+2 = 4 points].**

1. Find all the eigenvalues and eigenfunctions of
$$\varphi'' + \lambda\varphi = 0, \quad 0 < x < 1, \qquad \varphi(0) = 0, \quad \varphi'(1) = 0.$$
2. (Theory.) Consider the regular Sturm-Liouville problem $(p\,\varphi')' + q\,\varphi + \lambda\sigma\varphi = 0$ on $[a,b]$ with $\beta_1\varphi(a) + \beta_2\varphi'(a) = 0$ and $\beta_3\varphi(b) + \beta_4\varphi'(b) = 0$, and write $L(y) = (p\,y')' + q\,y$.
   - (a) Prove Lagrange's identity $u\,L(v) - v\,L(u) = \dfrac{d}{dx}\big[p\,(u v' - v u')\big]$ and deduce Green's formula.
   - (b) Show that the boundary term of Green's formula vanishes when $u$ and $v$ satisfy the boundary conditions above.
   - (c) Prove that eigenfunctions of different eigenvalues are orthogonal with weight $\sigma$, and check it for two eigenfunctions of part 1.

## Solutions

### Problem 1

**Stationary points.** Setting $x' = 0$ gives $x = 0$ or $x + 2y = 3$; setting $y' = 0$ gives $y = 0$ or $x + y = 2$. The four combinations give:

| Combination | Point |
| :--- | :--- |
| $x = 0$, $y = 0$ | $(0,0)$ |
| $x = 0$, $x + y = 2$ | $(0,2)$ |
| $x + 2y = 3$, $y = 0$ | $(3,0)$ |
| $x + 2y = 3$, $x + y = 2$ | subtracting, $y = 1$, then $x = 1$: $(1,1)$ |

**Linearisation.** With $F(x,y) = \big(3x - x^2 - 2xy,\; 2y - xy - y^2\big)$ the Jacobian is

$$J_F(x,y) = \begin{pmatrix} 3 - 2x - 2y & -2x \\ -y & 2 - x - 2y \end{pmatrix}.$$

| Point | $J_F$ | Eigenvalues | Eigenvectors | Linear type |
| :--- | :--- | :--- | :--- | :--- |
| $(0,0)$ | $\begin{pmatrix}3&0\\0&2\end{pmatrix}$ | $3,\ 2$ | $(1,0)$, $(0,1)$ | unstable node |
| $(3,0)$ | $\begin{pmatrix}-3&-6\\0&-1\end{pmatrix}$ | $-3,\ -1$ | $(1,0)$, $(3,-1)$ | stable node |
| $(0,2)$ | $\begin{pmatrix}-1&0\\-2&-2\end{pmatrix}$ | $-1,\ -2$ | $(1,-2)$, $(0,1)$ | stable node |
| $(1,1)$ | $\begin{pmatrix}-1&-2\\-1&-1\end{pmatrix}$ | $-1 \pm \sqrt2$ | $(\sqrt2,-1)$ unstable, $(\sqrt2,1)$ stable | saddle |

At $(1,1)$: $\operatorname{tr} J = -2$ and $\det J = 1 - 2 = -1 < 0$, so the eigenvalues are real and of opposite sign. They are the roots of $\mu^2 + 2\mu - 1 = 0$, that is $\mu = -1 \pm \sqrt 2$. For $\mu = -1 + \sqrt2$, the first row $(-1-\mu)v_1 - 2v_2 = 0$ reads $-\sqrt2\,v_1 - 2v_2 = 0$, giving $v = (\sqrt2, -1)$; for $\mu = -1-\sqrt2$ it reads $\sqrt2\,v_1 - 2v_2 = 0$, giving $v = (\sqrt2, 1)$.

**What carries over.** At all four points no eigenvalue has zero real part, so every point is hyperbolic. By the linearisation theorem of the course (Poincaré / Hartman-Grobman, Notes03-05-Nov_v2.pdf pp. 9-10), near a hyperbolic point the nonlinear system has the same type and stability as its linearisation. So the nonlinear system has an unstable node at $(0,0)$, stable nodes at $(3,0)$ and $(0,2)$, and a saddle at $(1,1)$.

**Global portrait.** Both axes are invariant: if $x = 0$ then $x' = 0$, and if $y = 0$ then $y' = 0$. On the $x$-axis, $x' = x(3-x)$ carries every $x > 0$ to $3$; on the $y$-axis, $y' = y(2-y)$ carries every $y > 0$ to $2$. The nullclines are $x = 0$ and the line $x + 2y = 3$ (where $x' = 0$), and $y = 0$ and the line $x + y = 2$ (where $y' = 0$). They split the open quadrant into four regions:

| Region | Sign of $x'$ | Sign of $y'$ |
| :--- | :--- | :--- |
| below both lines | $+$ | $+$ |
| above both lines | $-$ | $-$ |
| between the lines, near $(3,0)$ | $+$ | $-$ |
| between the lines, near $(0,2)$ | $-$ | $+$ |

The stable manifold of the saddle, tangent to $(\sqrt2, 1)$ at $(1,1)$, comes in from the unstable node at the origin and from infinity. It is the separatrix of the quadrant. Initial states above it go to $(0,2)$ and states below it go to $(3,0)$. The two branches of the unstable manifold, along $(\sqrt2,-1)$, go to these two nodes. **Interpretation:** competitive exclusion. Coexistence at $(1,1)$ is unstable, and which species survives depends on the initial state.

### Problem 2

**Coefficients.** The lecturer's convention (2025-26 second midterm solutions) is $f(x) \sim a_0 + \sum_{n\ge1}\big[a_n\cos(n\pi x) + b_n \sin(n\pi x)\big]$ on $[-1,1]$, with each coefficient a quotient of integrals. $f$ is even, so $f(x)\sin(n\pi x)$ is odd and $b_n = 0$.

$$a_0 = \frac{\int_{-1}^{1} x^2\,dx}{\int_{-1}^{1} dx} = \frac{2/3}{2} = \frac13 .$$

For $n \ge 1$ the denominator is $\int_{-1}^{1}\cos^2(n\pi x)\,dx = 1$. The numerator is $2\int_0^1 x^2\cos(n\pi x)\,dx$ because the integrand is even. Integrating by parts with $u = x^2$ and $dv = \cos(n\pi x)\,dx$, so $du = 2x\,dx$ and $v = \sin(n\pi x)/(n\pi)$:

$$\begin{aligned}
\int_0^1 x^2\cos(n\pi x)\,dx &= \left[\frac{x^2\sin(n\pi x)}{n\pi}\right]_0^1 - \frac{2}{n\pi}\int_0^1 x\sin(n\pi x)\,dx = 0 - \frac{2}{n\pi}\int_0^1 x\sin(n\pi x)\,dx,\\
\int_0^1 x\sin(n\pi x)\,dx &= \left[-\frac{x\cos(n\pi x)}{n\pi}\right]_0^1 + \frac{1}{n\pi}\int_0^1\cos(n\pi x)\,dx = -\frac{(-1)^n}{n\pi} + \left[\frac{\sin(n\pi x)}{n^2\pi^2}\right]_0^1 = -\frac{(-1)^n}{n\pi}.
\end{aligned}$$

Hence $\int_0^1 x^2\cos(n\pi x)\,dx = \dfrac{2(-1)^n}{n^2\pi^2}$ and

$$a_n = \frac{4(-1)^n}{n^2\pi^2}, \qquad \boxed{\,x^2 \sim \frac13 + \sum_{n=1}^{\infty}\frac{4(-1)^n}{n^2\pi^2}\cos(n\pi x)\,}$$

**Sums.** $f$ is piecewise smooth on $[-1,1]$. By the convergence theorem of the course (Notes09-12-Nov.pdf p. 13), the series converges to the 2-periodic extension of $f$ where that extension is continuous, and to the average of the one-sided limits at jumps. Here $f(-1) = f(1) = 1$, so the extension is continuous everywhere and the series equals $x^2$ on the whole of $[-1,1]$.

- At $x = 1$, $\cos(n\pi) = (-1)^n$, so $1 = \frac13 + \frac{4}{\pi^2}\sum \frac{1}{n^2}$, giving $\boxed{S_1 = \pi^2/6}$.
- At $x = 0$, $0 = \frac13 + \frac{4}{\pi^2}\sum\frac{(-1)^n}{n^2}$, so $\sum\frac{(-1)^{n}}{n^2} = -\frac{\pi^2}{12}$ and $\boxed{S_2 = \pi^2/12}$.

### Problem 3

**1. Eigenvalues.** Three cases:

- $\lambda = -k^2 < 0$ ($k>0$): $\varphi = A\cosh kx + B\sinh kx$. Then $\varphi(0) = A = 0$ and $\varphi'(1) = Bk\cosh k = 0$. Since $\cosh k \ge 1$, $B = 0$: only the trivial solution.
- $\lambda = 0$: $\varphi = A + Bx$. Then $\varphi(0) = A = 0$ and $\varphi'(1) = B = 0$: trivial.
- $\lambda = \omega^2 > 0$ ($\omega > 0$): $\varphi = A\cos\omega x + B\sin\omega x$. Then $\varphi(0) = A = 0$ and $\varphi'(1) = B\omega\cos\omega = 0$. A non-trivial solution needs $\cos\omega = 0$, so $\omega = (2n-1)\pi/2$.

$$\boxed{\lambda_n = \left(\frac{(2n-1)\pi}{2}\right)^2, \qquad \varphi_n(x) = \sin\frac{(2n-1)\pi x}{2}, \qquad n = 1, 2, \dots}$$

Check against the theorem for regular problems (Notes_Sturm-Liouville_handwritten.pdf pp. 2-3): the eigenvalues are real, increasing and unbounded, and $\varphi_n$ has its zeros at $x = 2k/(2n-1)$, $k = 1,\dots,n-1$, so it has exactly $n-1$ zeros in $(0,1)$.

**2(a). Lagrange's identity and Green's formula** (Notes_Sturm-Liouville_handwritten.pdf p. 3). The $q$ terms cancel, $u\,q\,v - v\,q\,u = 0$. By the product rule, $(p\,u\,v')' = u'p\,v' + u\,(p\,v')'$ and $(p\,v\,u')' = v'p\,u' + v\,(p\,u')'$. Subtracting, the terms $p\,u'v'$ cancel:

$$u\,L(v) - v\,L(u) = u\,(p\,v')' - v\,(p\,u')' = \frac{d}{dx}\big[p\,(u v' - v u')\big].$$

Integrating over $[a,b]$ with Barrow's rule gives Green's formula:

$$\int_a^b \big[u\,L(v) - v\,L(u)\big]\,dx = \Big[p\,(u v' - v u')\Big]_a^b .$$

**2(b). The boundary term vanishes.** At $x = b$, $\beta_3 u(b) + \beta_4 u'(b) = 0$ and $\beta_3 v(b) + \beta_4 v'(b) = 0$. This is a homogeneous linear system for $(\beta_3,\beta_4) \ne (0,0)$, so its determinant is zero: $u(b)v'(b) - v(b)u'(b) = 0$. The same argument works at $x = a$. Hence $\int_a^b [u\,L(v) - v\,L(u)]\,dx = 0$: the problem is self-adjoint (p. 4).

**2(c). Orthogonality** (pp. 4-5). Let $L(\varphi_n) = -\lambda_n\sigma\varphi_n$ and $L(\varphi_m) = -\lambda_m\sigma\varphi_m$, with both functions satisfying the boundary conditions. Self-adjointness with $u = \varphi_n$ and $v = \varphi_m$ gives

$$0 = \int_a^b\big[\varphi_n(-\lambda_m\sigma\varphi_m) - \varphi_m(-\lambda_n\sigma\varphi_n)\big]dx = (\lambda_n - \lambda_m)\int_a^b\varphi_n\varphi_m\,\sigma\,dx .$$

If $\lambda_n \ne \lambda_m$, then $\int_a^b \varphi_n\varphi_m\sigma\,dx = 0$.

**Check with part 1** ($p = \sigma = 1$, $q = 0$). Let $\alpha = (2n-1)\pi/2$ and $\beta = (2m-1)\pi/2$ with $n \ne m$. Using $2\sin\alpha x\,\sin\beta x = \cos(\alpha-\beta)x - \cos(\alpha+\beta)x$:

$$\int_0^1 \varphi_n\varphi_m\,dx = \frac12\left[\frac{\sin(\alpha-\beta)}{\alpha-\beta} - \frac{\sin(\alpha+\beta)}{\alpha+\beta}\right] = 0,$$

because $\alpha - \beta = (n-m)\pi$ and $\alpha + \beta = (n+m-1)\pi$ are both multiples of $\pi$.

## Marking criteria

| Part | Points | Criteria |
| :--- | :---: | :--- |
| P1.1 | 0.5 | all four points (0.125 each) |
| P1.2 | 1.5 | Jacobian 0.25; each point with eigenvalues and type 0.25 (1.0); hyperbolicity and theorem cited 0.25 |
| P1.3 | 1 | nullclines and signs 0.25; local behaviour at the four points 0.25; separatrix 0.25; interpretation 0.25 |
| P2.1 | 2 | parity, $b_n = 0$ 0.25; $a_0$ 0.5; $a_n$ by parts 1.0; series written 0.25 |
| P2.2 | 1 | convergence justified (continuous extension) 0.25; $S_1$ 0.375; $S_2$ 0.375 |
| P3.1 | 2 | $\lambda<0$ 0.5; $\lambda = 0$ 0.25; $\lambda > 0$ with $\cos\omega = 0$ 1.0; final list 0.25 |
| P3.2 | 2 | Lagrange 0.5; Green 0.25; boundary term 0.5; orthogonality 0.5; check 0.25 |

## Where each problem comes from

| Problem | Parent | Relation |
| :--- | :--- | :--- |
| P1 | probls_ch5 Ex 2(iii), $x(2-x-3y)$, $y(2-2y-3x)$; class 3 Nov (populations); 2025-26 second midterm G46 Problem 3 (wording) | same technique, other data |
| P2 | probls_ch6 Ex 5(v), $f(x) = x^2$ (not done in class; its siblings 5(ii), (iv), (viii) were); 2025-26 second midterm G46/G47 (series then sum) | same technique, other interval |
| P3.1 | probls_ch6 Ex 1(ii), same boundary conditions $\varphi(0) = \varphi'(1) = 0$ on $(0,1)$; not logged as done in class | almost identical |
| P3.2 | Notes_Sturm-Liouville_handwritten.pdf pp. 3-5 (class 24 Nov) | theory from the notes |
