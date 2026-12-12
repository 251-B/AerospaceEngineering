# Prompt: optional code changes for Lab 3-4 (paste into a new Claude Code session)

Work in `sources/cuatrimestre-1/03-engineering-mechanics/laboratorios/lab-3/Lab3_Hector/` of the AerospaceEngineering repo. This is the UC3M Mechanics Lab 3-4 (compound double pendulum) of group LA. Lab material is never published on the web portal. Do not upload anything.

Files:
- `code_LA_Alvarez_Gonzalez_Hernandez/main_exp.m` (tracking results, Figs 1-3, writes `exp_data.mat`)
- `code_LA_Alvarez_Gonzalez_Hernandez/main_num.m` (model, Figs 4-8; `diffeq` near the end, `ode23s` calls at lines ~44 and ~87; runtime about 5 min)
- `latex_source/Report_LA_Alvarez_Gonzalez_Hernandez.tex` (10 pages, at the limit)
- `Figures/` (the PNGs the report uses), `Group_LA_Alvarez_Gonzalez_Hernandez.zip`

Rules: the code must run with no user input and no edits and produce every figure (`matlab -batch "main_exp"` then `"main_num"` from the code folder). Keep every number already quoted in the report unchanged; if a rerun changes any printed value, stop and report it. Report style: no contractions, no "I/we/our", no "very"/"much", no em dashes, no bold in the body; cite only `mechanics_labs.pdf` and `Lab_3-4_notes.pdf`. Never mention who recorded the video or its duration.

## Changes

1. **Print the initial accelerations (main_num.m).** Right after `X0` is defined for the run that starts from the video angles at rest, evaluate `Xd0 = diffeq(0, X0, g, m1, m2, L1, R1, R2, I1, I2);` and add
   `fprintf('From rest: theta1dd(0) = %.1f rad/s^2, theta2dd(0) = %.1f rad/s^2\n', Xd0(3), Xd0(4));`
   The report already quotes $\ddot\theta_1(0) = -46.3$ rad/s^2 in Sec. 4.1 (the paragraph that starts "The state vector is"); check that the printed value matches, and add the $\ddot\theta_2(0)$ value to that sentence only if it fits without a new line.

2. **x, y axes in Fig 1 (main_exp.m, the block that ends with `exportgraphics(gcf, 'Fig_1.png', ...)` at line ~214).** Draw the axes of the reference frame on the first frame of the video: origin at the pivot $P_1$, $x$ horizontal to the right, $y$ vertically up (the convention of the report, Sec. 2), as two arrows (`quiver`, white or yellow, `LineWidth` 1.5, length about 0.08 m converted to pixels with the scale already computed) with labels `x` and `y`, and mark where $\theta_1$ and $\theta_2$ are measured from (dashed vertical line through $P_1$). Do not cover the markers. Keep the figure size and resolution.

3. **Optional text (only if space allows after 1 and 2):** in Sec. 2 of the report, one sentence that says the matrix form of Eq. (eq:eom) comes from Newton's law and the moment equation of each bar (it is already there), and write out the two moment equations about $G_1$ and $G_2$ only if the report stays at 10 pages. Otherwise skip it.

## After the changes

1. Run `main_exp` then `main_num` with `matlab -batch` (log to a file in the scratchpad, about 6 min); exit code 0, no warnings that matter, compare every printed number with the previous run.
2. Copy the new `Fig_1.png` (and any changed figure) into `Figures/`, open it and check it by eye (labels readable, no overlap).
3. Recompile the report 3 times with pdflatex; check 10 pages and 0 undefined references; delete `.aux`/`.out`.
4. Rebuild the zip with Python `zipfile`: `Report_LA_Alvarez_Gonzalez_Hernandez.pdf` at the root and `code_LA_Alvarez_Gonzalez_Hernandez/{exp_data.mat, main_exp.m, main_num.m, prep_video.m, track_data.mat}`.
5. Commit only these files with `fix(mechanics-lab): Lab 3-4 optional code changes` and push to `origin main` (local main diverges from origin: push through a temporary worktree on `origin/main` and cherry-pick).

## More changes from the second content review (do them before "After the changes")

4. **Converged Task 1 run (main_num.m).** An independent check (RK4, energy error 1e-10 J) agrees with the report up to about 5 s, but then bar 2 of the model turns mostly in the negative direction (theta2 ending near -51 to -59 rad), while the ode23s run with RelTol 1e-8 (energy drift 7.02e-6 J) gives theta2 between -2.88 and 88.78 rad. Run the Task 1 integration also with `optPert` (RelTol 1e-12, AbsTol 1e-14), print until when it agrees with the 1e-8 run, and use the tighter run for Figs 4-6 and the theta2, E1, E2 ranges in Sec. 4.1-4.3. The report already says the turns after about 5 s depend on the integration error: keep that caveat. Every changed number must be updated in the .tex.
5. **Print the grid of c.** In main_num.m print `err` against `cGrid` (one line) to confirm that the fit error is irregular in c; the report now says only the order of magnitude, c ~ 1e-3 N m s, is reliable.
6. **Angular rate against time (slide 15 of Lab_3-4_notes.pdf).** Add a panel of dtheta1/dt and dtheta2/dt against t for the model (for example replacing a less useful panel of Fig 4) without adding a page, and one sentence in Sec. 4.1.
