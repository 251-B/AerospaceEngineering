---
type: exam-analysis
subject: Advanced Maths
topic: "Lecturer style of the 2026-27 first midterm and predicted structure of the second midterm"
sources: "M1_46.pdf (first midterm, 29/10/2026, Group 46); sources/cuatrimestre-1/04-advanced-maths/examenes/; problem sheets probls_ch5, probls_ch6; lecture_schedule_2026-27"
tags:
  - exam-analysis
  - midterm-2
  - advanced-maths
---

# Exam Analysis - Midterm 2 Prediction 2026-27

> Analysis of the 2026-27 first midterm and a prediction of the second midterm, which has three exercises: nonlinear systems (Ch. 5), Fourier series and Sturm-Liouville problems (Ch. 6). Every statement is labelled **[evidence]** (read in a source, cited) or **[inference]** (a deduction from that evidence). Statements are never attributed to real exams unless they were read in the file named. Earlier analysis of the archive: [[04 - Advanced Maths/Exam Analysis - Official Papers 2011-2025|Exam Analysis - Official Papers 2011-2025]]. Model exams: [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam A|A]], [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam B|B]], [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam C|C]]. Hub: [[Advanced Maths MOC]].

## 1. The 2026-27 first midterm (M1_46)

**[evidence]** Header: "Advanced Mathematics - First Midterm Exam / Bachelor in Aerospace Engineering / 29/10/2026 / Full Name / Group 46". Instructions: "Justify all your answers. The duration of the exam is 60 minutes." Three problems, 10 points, with the split written as `[a+b=c points]`:

| Problem | Points | Statement (summary) | Answer |
| :--- | :---: | :--- | :--- |
| P1 | 2+1 = 3 | $y' = (y-1)^{1/3}$, $y(0) = \alpha$: (a) find a solution; (b) the $\alpha$ where Picard's theorem does not apply, why, and three solutions | non-uniqueness at $\alpha = 1$ |
| P2 | 3 | general solution of $y'' - y' - 2y = e^{-x}$ | resonance: $x\,e^{-x}$ term |
| P3 | 2+2 = 4 | $\dot{\mathbf x} = A\mathbf x$, $A = \begin{pmatrix}4&1\\-1&2\end{pmatrix}$: (a) eigenvalues and general solution; (b) phase portrait and type of the origin | $\lambda = 3$ double, defective: unstable improper node |

**Style [inference from the evidence above].** Short, dry statements with no narrative or physical context. Each problem is one sheet technique, and the data make the "special" case of that technique appear: the non-Lipschitz point, resonance, a defective double eigenvalue. Theory is asked inside a problem ("why", "justify"), not as a separate essay. Splits are coarse (2+1, 2+2). The paper fits 60 minutes for a well-prepared student.

## 2. Past papers grouped by probable lecturer

No paper in `examenes/` reproduces the 2026 header or the `[a+b=c points]` format, so the 2026-27 lecturer is not identified in the archive **[inference]**. Groups by format and wording:

| Group | Papers | Evidence | Weight |
| :--- | :--- | :--- | :--- |
| G1, closest | `MATHS_FIRSTPARTIAL_2025_G46` (24/10/2025), `MATHS_SECONDPARTIAL_2025_G46_SOL` (05/12/2025), `..._G47_SOL` (04/12/2025); 2021 G45 | three problems totalling 10 with sub-part sums ("Problem 3 (0.5+2+0.5 points)", "Problem 2 (2+2 points)", "Problem 2 (2+1 points)"); dry wording; "explain your answers with the theory seen in class"; the 2025 second midterm is exactly nonlinear system + Sturm-Liouville + Fourier (3+4+3); 2021 G45 "P1 (0.5+3+0.5 points)", 1.5 h | high |
| G2 | 2019-2020 papers ("Total duration: 1 hour"; "PROBLEM 1. (5 points)" with 1.1, 1.2) | 2019 MT3: cosine Fourier series of a piecewise function (4 points) and Laplace on a ring (6) with "justify why zero eigenvalue plays no role"; 2020 G45 MT2: competing species $x(2-x-y)$, $y(3-y-2x)$ and Laplace on a half disc | medium |
| Other lecturer | 2024 papers (marks out of 100, colloquial wording), 2011-2016 papers ("Midterm exam", finals "four out of five"), 2018 practice | different format and tone | low |

**What G1 says about the second midterm [evidence, 2025 G46 SOL]:** nonlinear system $x' = y$, $y' = x^2 - 2x - y$ in three parts, "Find the stationary points / Linearise the system and classify the stationary points in the linear system / Sketch the phase portrait of the original nonlinear system", with a stable spiral and a saddle; $y'' + \lambda y = 0$, $y(-1) = y(1) = 0$, $\lambda \ge 0$, eigenpairs and $\int y_n y_m$; Fourier series of $f = 0$ on $[-1,0]$ and $x$ on $[0,1]$, then $\sum 1/(2n-1)^2 = \pi^2/8$. The 2025 solution writes $a_n = \int f\cos / \int\cos^2$, the convention the model exams follow. No duration is printed.

## 3. Parents of the first-midterm problems

| Problem | Parent in the sheets | Done in class? (schedule) | Relation |
| :--- | :--- | :--- | :--- |
| P1 | ProblemsCh2 Ex 14 ($y' = 3y^{2/3}$, $y(0) = 0$, "Does this contradict Picard's theorem?") and Ex 9(iii) ($\dot x = x^{1/3}$) | Ex 14 yes (15 Sep) | same technique, other data |
| P2 | probls_ch3-ii Ex 1(iv), $\ddot x + \dot x - 2x = e^{t}$: becomes the exam equation under $t \to -x$ | no; its sibling 1(iii), same operator without resonance, was done (29 Sep) | almost identical |
| P3 | probls_ch4-ii Ex 6(i), $\begin{pmatrix}5&-4\\1&1\end{pmatrix}$: $\lambda = 3$ double, trace 6, determinant 9, as in the exam | yes (27 Oct, last class before the exam) | same technique, other data |

**Pattern [inference]:** the lecturer takes a sheet exercise of the same family as one done in class, sometimes the undone sibling (P2), and changes the data so the special case appears.

## 4. Classes since the first midterm

The schedule (`schedule/lecture_schedule_2026-27`) logs classes up to 12 Nov **[evidence]**. The later classes come from the lecture log the student copied from the course (English, same style as the schedule file), not from a file in `sources/`. 3 Nov: nonlinear coupled systems, populations, Newtonian dynamics by energy, pendulum, steps 1-2. 5 Nov: steps 3-4, simple pendulum, damped pendulum steps 1-2. 9 Nov: damped pendulum local and global, Ex 5.4(ii), Ex 5.2(ii) started. 10 Nov: Ex 5.2(ii), 5.4(ii), introduction to PDEs and Fourier.

| Class | Content (lecture log) |
| :--- | :--- |
| 12 Nov | Fourier series from the heat equation with zero Dirichlet data; the three questions for a general $f$ (does the series converge, and to $f$? can it be differentiated term by term? how are the coefficients calculated?); derivation of $a_0$, $a_n$, $b_n$; Ex 6.5(ii), $f(x) = x$ |
| next class (headed "November 24th" in the log, like the following one; real date not given) | even and odd extensions and the simplified series; piecewise smooth functions; convergence theorem; term-by-term differentiation theorem; counterexample $f(x) = x$; Ex 6.5(iv), 6.5(viii) |
| 24 Nov | Ex 6.6; Sturm-Liouville equation, regular problems; theorem (real eigenvalues; infinitely many, a smallest and no largest; one eigenfunction with $n-1$ zeros; generalised Fourier basis and orthogonality); Lagrange's identity, Green's formula, self-adjointness; coefficients $a_n$; Rayleigh quotient to estimate eigenvalues (Ex 6.4, "but don't calculate the eigenvalues and eigenfunctions"); hint for Ex 6.2(i) |
| 26 Nov | Ex 6.2(i), 6.3, 6.2(ii) |
| 1 Dec | Ex 6.1(iii) |

Not done in class: Ex 6.1(i), (ii), (iv); 6.2(iii); the eigenpairs of 6.4; 6.5(i), (iii), (v)-(vii), (ix); 6.7-6.9. No Ch. 7 (heat, wave, Laplace) class is logged.

The theory of the Sturm-Liouville class is written out in Notes_Sturm-Liouville_handwritten.pdf **[evidence, read page by page]**: regular form and general separated boundary conditions (pp. 1-2), the theorem (real eigenvalues, $\lambda_1 < \lambda_2 < \dots \to \infty$, one eigenfunction per eigenvalue with $n-1$ zeros, generalised Fourier basis with $\sigma$-orthogonality, pp. 2-3), Lagrange's identity and Green's formula (p. 3), self-adjointness and the proof of orthogonality (pp. 4-5), the coefficient formula $a_n = \int f\varphi_n\sigma / \int\varphi_n^2\sigma$ (p. 5), and the Rayleigh quotient (pp. 5-6). The nonlinear four-step method and the linearisation theorem are in Notes03-05-Nov_v2.pdf (Poincaré p. 9, Hartman-Grobman p. 10). The Fourier convergence theorem is in Notes09-12-Nov.pdf p. 13 and the term-by-term theorem on pp. 13-14.

**Exercise 1 is nonlinear systems [evidence + inference].** All post-midterm system classes are Ch. 5 (nonlinear). Non-homogeneous linear systems (Ch. 4-I Ex 5, 7) are not logged as done in class, and the 2025 second midterm paired a nonlinear system with Fourier and Sturm-Liouville. The student's note "no homogéneos" is read as "no lineales".

## 5. Blind independent review and reconciliation

A reviewer that received only the sources and the task, not this analysis (Antigravity, Gemini, read-only, 468 s), produced its own prediction. It agrees on: a new lecturer; the 2025 group as the closest; exercise 1 being the Ch. 5 nonlinear system; the first-midterm parents, including P2 as almost identical to 3-2.1(iv).

| Point | This analysis | Blind review | Resolution (evidence) |
| :--- | :--- | :--- | :--- |
| Points split | 3 + 3 + 4 | 3 + 3 + 4 (alternative: system 4) | 2025 G46 gave the system 3, Sturm-Liouville 4 and Fourier 3, and M1_46 also had one 4-point problem: **system 3, Fourier 3, Sturm-Liouville 4** |
| Sub-parts of the system | 0.5 + 2 + 0.5 (2025) | 0.5 + 1.5 + 1 | both fit; the 2026 lecturer gives coarse splits, so the models use 0.5 + 1.5 + 1 **[inference]** |
| Where the theory goes | Sturm-Liouville first, Fourier theorems second | Sturm-Liouville most likely | the 24 Nov class is all theory with proofs written in the notes (pp. 3-6); the Fourier theorems were a whole class: **Sturm-Liouville first, Fourier second, linearisation theorem third** **[inference]** |
| System type | populations or energy | potential or population | classes split between both (3-10 Nov): both covered by the models |
| Duration | 60 min | 60 min | M1_46 prints 60 min, 2025 second midterm prints none: **60 min [inference]** |
| Page citations of the reviewer | - | S-L notes pp. 2-6 boxed theorems; Notes09-12-Nov pp. 12-14 | S-L pages checked and correct (section 4); Notes09-12-Nov theorems on pp. 13-14 |
| Unverifiable claims of the reviewer | - | colour logo and department name in the 2026 header; external author metadata of the 2018 practice final | not visible in the text layer; not used |

## 6. Final prediction

| Item | Prediction | Basis |
| :--- | :--- | :--- |
| Duration | 60 minutes | [inference] M1_46 |
| Structure | 3 problems, 10 points: nonlinear system 3, Fourier 3, Sturm-Liouville 4 | [evidence] 2025 G46/G47 second midterm, M1_46 4-point problem |
| Nonlinear system | stationary points (0.5), linearisation and classification with the theorem (about 1.5), global portrait with nullclines or energy (about 1); a population model or a Newtonian system with a potential; at least one non-hyperbolic point or a saddle plus spiral or node | [evidence] 2025 G46 P3, probls_ch5 Ex 2, 4, 8, 9; [inference] split |
| Fourier | series of a piecewise or half-range function (about 2), then a numerical sum or a convergence or differentiation question (about 1) | [evidence] 2025 G46/G47; class on the theorems |
| Sturm-Liouville | eigenvalues by cases $\lambda <, =, > $ (about 2); theory or a second part (about 2): orthogonality proof, Rayleigh quotient, S-L form by integrating factor, or a coefficient $a_n$ | [evidence] 2025 G46 P2 (2+2), notes pp. 3-6 |
| Likely parents | undone siblings of class exercises: 5.2 other items, 5.4(i) or (iii), 6.5 (iii), (v), (vi), (vii), (ix), 6.1(i), (ii) or (iv), 6.2(iii), and the eigenpairs of 6.4 (the class did only its Rayleigh part, "don't calculate the eigenvalues and eigenfunctions") | [inference] pattern of section 3 + lecture log |
| Theory questions | the "three questions" of 12 Nov (convergence, term-by-term differentiation, coefficients) and the S-L theorem, Green and Rayleigh of 24 Nov are each taught as a named result | [evidence] lecture log; [inference] that they are examined |
| Low probability | a heat, wave or Laplace problem as a full exercise: no Ch. 7 class is logged and it is not in the announced list; the heat equation may appear only as the origin of a Fourier or Sturm-Liouville problem | [inference] |

## 7. The model exams

| Model | Nonlinear system | Fourier | Sturm-Liouville | Theory |
| :--- | :--- | :--- | :--- | :--- |
| [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam A\|A]] | competition: unstable node, two stable nodes, saddle | $x^2$ on $[-1,1]$, sums $\pi^2/6$ and $\pi^2/12$ | $\varphi(0) = \varphi'(1) = 0$ | Lagrange, Green, orthogonality proof |
| [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam B\|B]] | $x'' = 1 - x^2$: saddle and nonlinear centre by energy, homoclinic loop | sine series of $x(\pi - x)$, sum $\pi^3/32$ | Euler type, Dirichlet on $[1,e]$, $a_n$ of $f = 1$ | linearisation theorem, convergence and differentiation theorems |
| [[04 - Advanced Maths/Problem Set - Midterm 2 Model Exam C\|C]] | predator-prey: two saddles and a stable spiral | $x$ on $[-1,1]$, Leibniz sum, failure of differentiation | $y'' - 2y' + \lambda y = 0$, Neumann, $\lambda_0 = 0$ | Rayleigh quotient, zero count |

SymPy checked every Jacobian and eigenvalue, every Fourier coefficient and sum, each eigenfunction (equation, boundary conditions, weighted orthogonality), the coefficients $a_n$ of model B and the Rayleigh quotient of model C. PDFs: `vault/attachments/AM-MT2-models/`.

## 8. Limits

- The classes after 12 Nov come from the lecture log the student copied (two entries are headed "November 24th"; the date of the first is unknown); the schedule file in `sources/` stops at 12 Nov.
- Duration and lecturer are inferences. The split could be 4 + 3 + 3 with the system at 4 points (the reviewer's alternative).
- The scanned notes (Notes03-05-Nov_v2, Notes09-12-Nov, the S-L notes) have no text layer; page numbers were read from page images.
