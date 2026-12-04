---
type: problem-set
subject: Advanced Maths
topic: "Second midterm model exam B: conservative system by energy, half-range Fourier series, Euler-type Sturm-Liouville problem"
sources: "Practice paper written for the portal (not an official exam); structure predicted in Exam Analysis - Midterm 2 Prediction 2026-27"
difficulty: 2
tags:
  - model-exam
  - midterm-2
  - nonlinear-systems
  - fourier-series
  - sturm-liouville
---

# Problem Set - Midterm 2 Model Exam B

> [!note] Practice paper, not an official exam
> Written for the portal from the predicted structure of the 2026-27 second midterm ([[04 - Advanced Maths/Exam Analysis - Midterm 2 Prediction 2026-27|Exam Analysis - Midterm 2 Prediction 2026-27]]). Every result was checked with SymPy. Other models: [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam A|Model Exam A]], [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam C|Model Exam C]]. Hub: [[Advanced Maths MOC]]. PDF: `vault/attachments/AM-MT2-models/AM-MT2-Model-B.pdf`.

## Exam paper

**Advanced Mathematics - Second Midterm Exam (model B).** Bachelor in Aerospace Engineering. Instructions: justify all your answers with the theory seen in class. The duration of the exam is 60 minutes.

**Problem 1 [0.5+1.5+1 = 3 points].** A particle of unit mass moves on a line under the force $F(x) = 1 - x^2$, so $x'' = 1 - x^2$. Write it as the system $x' = y$, $y' = 1 - x^2$.

1. Find the stationary points.
2. Linearise the system and classify the stationary points in the linear system. (Theory.) State the result of the course that tells you when the linear classification also holds for the nonlinear system, and explain why it does not decide the type of one of the points.
3. Show that $E(x,y) = \frac12 y^2 + \frac13 x^3 - x$ is constant along every solution. Use it to decide the type of that point in the nonlinear system, and sketch the phase portrait, including the trajectory through the other stationary point.

**Problem 2 [1.5+1.5 = 3 points].** Let $f(x) = x(\pi - x)$ for $0 \le x \le \pi$.

1. Calculate the Fourier sine series of $f$ (Fourier series of its odd extension to $[-\pi,\pi]$).
2. (Theory.) State the convergence theorem for the Fourier series of a piecewise smooth function and use it to say what the series of part 1 converges to for every $x \in \mathbb R$. Can the series be differentiated term by term? Justify it with the theorem seen in class. Finally, evaluate the series at $x = \pi/2$ to calculate $\displaystyle\sum_{k=0}^{\infty}\frac{(-1)^k}{(2k+1)^3}$.

**Problem 3 [1+2+1 = 4 points].** Consider

$$x^2\varphi'' + 3x\varphi' + \lambda\varphi = 0, \quad 1 < x < e, \qquad \varphi(1) = 0, \quad \varphi(e) = 0 .$$

1. Write the equation in Sturm-Liouville form, identify $p$, $q$ and $\sigma$, and explain why the problem is regular.
2. Find all the eigenvalues and eigenfunctions. (Hint: try $\varphi = x^r$.)
3. Write the coefficient formula of the expansion $f = \sum a_n\varphi_n$ seen in class and calculate $a_n$ for $f(x) = 1$.

## Solutions

### Problem 1

**Stationary points.** $x' = 0$ gives $y = 0$, and $y' = 0$ gives $x^2 = 1$. The points are $(-1,0)$ and $(1,0)$.

**Linearisation.** $F(x,y) = (y,\ 1 - x^2)$, so

$$J_F(x,y) = \begin{pmatrix} 0 & 1 \\ -2x & 0 \end{pmatrix}.$$

| Point | $J_F$ | Eigenvalues | Linear type |
| :--- | :--- | :--- | :--- |
| $(-1,0)$ | $\begin{pmatrix}0&1\\2&0\end{pmatrix}$ | $\pm\sqrt2$, eigenvectors $(1,\pm\sqrt2)$ | saddle |
| $(1,0)$ | $\begin{pmatrix}0&1\\-2&0\end{pmatrix}$ | $\pm i\sqrt2$ | centre |

**Theory.** The linearisation theorem of the course (Poincaré / Hartman-Grobman, Notes03-05-Nov_v2.pdf pp. 9-10): if no eigenvalue of $J_F$ at a stationary point has zero real part (a hyperbolic point), then near that point the nonlinear system has the same type and stability as the linear one. $(-1,0)$ is hyperbolic, so it is a saddle of the nonlinear system. At $(1,0)$ the eigenvalues are purely imaginary, so the point is not hyperbolic. The nonlinear terms may turn the centre into a stable or unstable spiral, or keep it a centre, and the linearisation cannot tell which (compare probls_ch5 Ex 1).

**Energy.** By the chain rule,

$$\frac{dE}{dt} = \frac{\partial E}{\partial x}\,x' + \frac{\partial E}{\partial y}\,y' = (x^2 - 1)\,y + y\,(1 - x^2) = 0,$$

so $E$ is constant along solutions and orbits lie on level curves $E = c$. Write $E = \frac12 y^2 + V(x)$ with $V(x) = \frac13 x^3 - x$, so $V'(x) = x^2 - 1$ and $V''(x) = 2x$. At $x = 1$, $V''(1) = 2 > 0$: $V$ has a strict local minimum, $E(1,0) = -\frac23$, and $E$ has a strict local minimum at $(1,0)$. The level curves $E = c$ with $c$ slightly above $-\frac23$ are closed curves around $(1,0)$. Orbits cannot spiral, because $E$ would have to change along them. So $(1,0)$ is a **centre of the nonlinear system** (stable, not asymptotically stable). At $x = -1$, $V$ has a local maximum: this agrees with the saddle.

**Separatrix.** The orbit through the saddle has energy $E(-1,0) = -\frac13 + 1 = \frac23$:

$$\frac12 y^2 = \frac23 - \frac{x^3}{3} + x \quad\Longrightarrow\quad y^2 = \frac23\,(2 + 3x - x^3) = \frac23\,(x+1)^2(2-x).$$

It meets the $x$-axis again at $x = 2$. It is a homoclinic loop: it leaves $(-1,0)$ along $(1,\sqrt2)$, turns at $(2,0)$ and returns along $(1,-\sqrt2)$. Orbits run to the right where $y > 0$ and to the left where $y < 0$.

**Portrait.** Inside the loop ($-\frac23 < E < \frac23$, $x > -1$) every orbit is closed: periodic oscillations about $x = 1$. Outside the loop the motion is unbounded: the particle comes from $x \to -\infty$, turns at most once and returns to $x \to -\infty$, because $V \to -\infty$ there.

### Problem 2

**Sine series.** Let $f_o$ be the odd extension of $f$. Then $a_0 = a_n = 0$ and, since $f_o\sin nx$ is even,

$$b_n = \frac{\int_{-\pi}^{\pi} f_o\sin nx\,dx}{\int_{-\pi}^{\pi}\sin^2 nx\,dx} = \frac{2}{\pi}\int_0^{\pi}(\pi x - x^2)\sin nx\,dx .$$

Let $g = \pi x - x^2$, with $g' = \pi - 2x$, $g'' = -2$ and $g(0) = g(\pi) = 0$. Integrating by parts twice:

$$\begin{aligned}
\int_0^\pi g\sin nx\,dx &= \left[-\frac{g\cos nx}{n}\right]_0^\pi + \frac1n\int_0^\pi g'\cos nx\,dx = 0 + \frac1n\left\{\left[\frac{g'\sin nx}{n}\right]_0^\pi - \frac1n\int_0^\pi g''\sin nx\,dx\right\}\\
&= \frac{2}{n^2}\int_0^\pi \sin nx\,dx = \frac{2}{n^2}\left[-\frac{\cos nx}{n}\right]_0^\pi = \frac{2\,(1-(-1)^n)}{n^3}.
\end{aligned}$$

So $b_n = \dfrac{4(1-(-1)^n)}{\pi n^3}$, which is $\dfrac{8}{\pi n^3}$ for odd $n$ and $0$ for even $n$:

$$\boxed{\,x(\pi - x) \sim \frac{8}{\pi}\sum_{k=0}^{\infty}\frac{\sin(2k+1)x}{(2k+1)^3}\,}$$

**Convergence theorem** (Notes09-12-Nov.pdf p. 13). If $f$ is piecewise smooth on $[-L,L]$, its Fourier series converges to the $2L$-periodic extension of $f$ at every point where that extension is continuous, and to $\frac12[f(x^-) + f(x^+)]$ at every jump. Here $f_o(x) = x(\pi - x)$ on $[0,\pi]$ and $f_o(x) = -f(-x) = x(\pi + x)$ on $[-\pi,0]$. Both pieces vanish at $0$, and $f_o(-\pi) = f_o(\pi) = 0$, so the $2\pi$-periodic extension is continuous on $\mathbb R$. The series converges to it at every $x$: to $x(\pi - x)$ on $[0,\pi]$, to $x(\pi + x)$ on $[-\pi,0]$, repeated with period $2\pi$.

**Term-by-term differentiation** (theorem of Notes09-12-Nov.pdf pp. 13-14). It is allowed when $f$ is continuous, $f'$ is piecewise smooth and the periodic extension is continuous ($f(-L) = f(L)$). All three hold for $f_o$, so

$$f_o'(x) \sim \frac{8}{\pi}\sum_{k=0}^{\infty}\frac{\cos(2k+1)x}{(2k+1)^2},$$

which is $\pi - 2x$ on $(0,\pi)$. As a check, at $x = 0$ it gives $\sum 1/(2k+1)^2 = \pi^2/8$, the sum of the 2025-26 second midterm.

**The sum.** At $x = \pi/2$ the series converges to $f(\pi/2) = \pi^2/4$, and $\sin\big((2k+1)\pi/2\big) = (-1)^k$:

$$\frac{\pi^2}{4} = \frac{8}{\pi}\sum_{k=0}^{\infty}\frac{(-1)^k}{(2k+1)^3}\quad\Longrightarrow\quad \boxed{\sum_{k=0}^{\infty}\frac{(-1)^k}{(2k+1)^3} = \frac{\pi^3}{32}}$$

### Problem 3

**1. Sturm-Liouville form.** Dividing by $x^2$ gives $\varphi'' + \frac3x\varphi' + \frac{\lambda}{x^2}\varphi = 0$. The integrating factor is $\mu = \exp\int \frac3x\,dx = x^3$ (probls_ch6 Ex 3). Multiplying by it:

$$x^3\varphi'' + 3x^2\varphi' + \lambda x\varphi = 0 \iff (x^3\varphi')' + \lambda\,x\,\varphi = 0 .$$

So $p = x^3$, $q = 0$ and $\sigma = x$. These are continuous on $[1,e]$ with $p, \sigma > 0$ there, and the boundary conditions are Dirichlet ($\beta_1 = 1$, $\beta_2 = 0$). The problem is regular.

**2. Eigenvalues.** Substituting $\varphi = x^r$ gives $r(r-1) + 3r + \lambda = r^2 + 2r + \lambda = 0$, so $r = -1 \pm\sqrt{1-\lambda}$.

- $\lambda < 1$, $k = \sqrt{1-\lambda} > 0$: $\varphi = x^{-1}(A x^{k} + B x^{-k})$. Then $\varphi(1) = A + B = 0$ and $\varphi(e) = e^{-1}A(e^{k} - e^{-k}) = 0$. Since $e^k \ne e^{-k}$, $A = B = 0$: trivial.
- $\lambda = 1$, double root $r = -1$: $\varphi = x^{-1}(A + B\ln x)$. Then $\varphi(1) = A = 0$ and $\varphi(e) = e^{-1}B = 0$: trivial.
- $\lambda > 1$, $\omega = \sqrt{\lambda - 1}$: $x^{-1\pm i\omega} = x^{-1}e^{\pm i\omega\ln x}$, so $\varphi = x^{-1}\big(A\cos(\omega\ln x) + B\sin(\omega\ln x)\big)$. Then $\varphi(1) = A = 0$ and $\varphi(e) = e^{-1}B\sin\omega = 0$, so $\omega = n\pi$.

$$\boxed{\lambda_n = 1 + n^2\pi^2, \qquad \varphi_n(x) = \frac{\sin(n\pi\ln x)}{x}, \qquad n = 1,2,\dots}$$

$\varphi_n$ vanishes where $\ln x = j/n$, that is at $n-1$ points inside $(1,e)$, as the theorem for regular problems requires (Notes_Sturm-Liouville_handwritten.pdf p. 2).

**3. Coefficients.** From the notes (Notes_Sturm-Liouville_handwritten.pdf p. 5):

$$a_n = \frac{\int_a^b f\,\varphi_n\,\sigma\,dx}{\int_a^b \varphi_n^2\,\sigma\,dx}.$$

Numerator, with $t = \ln x$, $x = e^t$, $dx = e^t\,dt$ and $x: 1 \to e \Rightarrow t: 0 \to 1$:

$$\int_1^e 1\cdot\frac{\sin(n\pi\ln x)}{x}\,x\,dx = \int_0^1 e^t\sin(n\pi t)\,dt = \left[\frac{e^t\big(\sin n\pi t - n\pi\cos n\pi t\big)}{1 + n^2\pi^2}\right]_0^1 = \frac{n\pi\big(1 - (-1)^n e\big)}{1 + n^2\pi^2}.$$

Denominator, with $dt = dx/x$:

$$\int_1^e x\,\frac{\sin^2(n\pi\ln x)}{x^2}\,dx = \int_0^1\sin^2(n\pi t)\,dt = \frac12 .$$

$$\boxed{a_n = \frac{2n\pi\big(1 - (-1)^n e\big)}{1 + n^2\pi^2}}, \qquad 1 = \sum_{n=1}^{\infty} a_n\,\frac{\sin(n\pi\ln x)}{x}\quad (1 < x < e).$$

In the variable $t$ this is the sine series of $e^t$ on $(0,1)$, which converges in the open interval. At $x = 1$ and $x = e$ every term vanishes.

## Marking criteria

| Part | Points | Criteria |
| :--- | :---: | :--- |
| P1.1 | 0.5 | both points |
| P1.2 | 1.5 | Jacobian 0.25; saddle 0.25; linear centre 0.25; theorem stated 0.5; why it fails at a centre 0.25 |
| P1.3 | 1 | $dE/dt = 0$ by the chain rule 0.25; minimum of $E$ gives a nonlinear centre 0.25; homoclinic loop and sketch 0.5 |
| P2.1 | 1.5 | odd extension, $a_n = 0$ 0.25; two integrations by parts 1.0; series 0.25 |
| P2.2 | 1.5 | convergence theorem stated 0.5; continuity of the extension and its values 0.25; differentiation hypotheses and series 0.5; the sum 0.25 |
| P3.1 | 1 | integrating factor 0.25; S-L form 0.25; $p, q, \sigma$ and regularity 0.5 |
| P3.2 | 2 | indicial equation 0.25; $\lambda<1$ 0.5; $\lambda = 1$ 0.25; $\lambda > 1$ 0.75; final list 0.25 |
| P3.3 | 1 | formula 0.25; numerator 0.5; denominator and $a_n$ 0.25 |

## Where each problem comes from

| Problem | Parent | Relation |
| :--- | :--- | :--- |
| P1 | probls_ch5 Ex 4 (potentials, e.g. (ii) $\frac12x^4 - x^2$) and Ex 1 (failure at a centre); classes 3, 5 and 9 Nov (Newtonian dynamics by energy, pendulum) | same technique, other data |
| P2 | probls_ch6 Ex 5 and Ex 9 (half-range and even/odd extensions); class after 12 Nov (convergence and term-by-term theorems) | same technique, new function |
| P3 | probls_ch6 Ex 4 ($x^2\varphi'' + x\varphi' + \lambda\varphi = 0$ on $[1,2]$; in class on 24 Nov only its Rayleigh part, without the eigenvalues and eigenfunctions), Ex 3 (integrating factor, 26 Nov); coefficient formula of 24 Nov | same technique, other data |
