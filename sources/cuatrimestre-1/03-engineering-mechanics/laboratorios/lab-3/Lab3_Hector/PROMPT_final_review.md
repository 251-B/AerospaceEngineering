# Prompt: final in-depth review of language and grade, Lab 3-4 (paste into a new Claude Code session)

Work in `sources/cuatrimestre-1/03-engineering-mechanics/laboratorios/lab-3/Lab3_Hector/` of the AerospaceEngineering repo. This is the UC3M "Mechanics Applied to Aerospace Engineering" Lab 3-4 (compound double pendulum: video tracking and numerical model) of group LA (Aimar Alvarez Iglesias, Hector Gonzalez Rodriguez, Santiago Hernandez Bejarano). Lab material is never published on the web portal. Upload nothing.

## Files

The group's deliverable:
- `latex_source/Report_LA_Alvarez_Gonzalez_Hernandez.tex` and its compiled `.pdf`. It has 10 pages, which is the limit.
- `code_LA_Alvarez_Gonzalez_Hernandez/`: `main_exp.m`, `main_num.m`, `prep_video.m`, `exp_data.mat`, `track_data.mat`.
- `Figures/`.
- `Group_LA_Alvarez_Gonzalez_Hernandez.zip`: the PDF at the root, plus the code folder.

The professor's material, which is the ground truth (paths relative to `laboratorios/`):
- `general-instructions/mechanics_labs.pdf`: the Laboratory Guidelines. Read the general rules and all of Chapter 3.
- `lab-3/material_profesor/Lab_3-4_notes.pdf`: the session slides.
- `lab-3/material_profesor/Track_Video_DoublePendulum_v2.m` and `lab-3/material_profesor/video_preproc.m`: the professor's two scripts.

Do not read `lab-3/Lab3-Ismael/` (another group).

LMS rules:
- One student submits.
- The report has at most 10 pages.
- The MATLAB code is submitted and must run with no user input and no edits, and produce the figures.

## Step 1: two independent reviewers in parallel (read-only, unbiased)

Spawn two `general-purpose` subagents at the same time on the Opus model, both read-only. Each one must give every change as the EXACT current text, copied so it can be found by search, together with the exact replacement.

### Agent A: language

Ask for an exhaustive word-level and sentence-level audit of how likely the prose is to be judged AI-generated (skip equations, tables and figure code). It must be grounded in the research:
- Kobak et al. 2024/2025 (excess vocabulary such as delve, intricate, showcase, underscore, pivotal, crucial, notably, comprehensive, robust, highlight, enhance, additionally, furthermore);
- Liang et al. 2024 (adjective and adverb shifts in scientific writing);
- Liang et al. 2023, on detector bias against non-native writers. Plain non-native English must not be penalised, and its idiosyncratic phrasing should be kept;
- GPTZero/DetectGPT burstiness and perplexity;
- Wikipedia "Signs of AI writing": negative parallelism "not X but Y", rule of three, signposting, summary closers, punchy antithesis, explanatory colons, "serves as".

The agent must compute real counts with Python:
- sentences, and the mean, standard deviation and coefficient of variation of sentence length;
- sentences over 30 and over 45 words;
- each marker word;
- ", so", "therefore", "however", "while", "instead", "which means that";
- colons, semicolons and parentheses;
- sentence openers.

It must give:
- a calibrated verdict, with the probability of a detector flag and the probability that a professor suspects AI;
- a ranked list of every tell, each with its replacement.

### Agent B: grade

Ask for a calibrated grade out of 10, with a breakdown per criterion and a task-by-task check against the guidelines and the slides (done, partly or missing, with the section of the report). It must also cover:
- **The professor's two scripts:** compare the pipeline with them (preprocessing, tracking, angle definitions, frame rate, units, sign conventions) and say which departures are justified in the report.
- **Equations and numbers:** check every equation and every number in the text against what the code computes. It may read the `.mat` files with Python and re-integrate the equations, but must not run MATLAB.
- **Physics and claims:** check the physical reasoning, and look for over-claims and figures that do not match their captions.
- **Fixes:** list the must-fix items and the optional ones. Mark separately any fix that needs a code change and a MATLAB rerun.

### Constraints for every replacement (give them to both agents)

- No contractions, no "I/we/our", no "very"/"much", no em dashes, and no `\textbf` in the body.
- Cite only `mechanics_labs.pdf` and `Lab_3-4_notes.pdf`.
- Write in plain English, as a careful but inexperienced 2nd-year student would, with no filler. Keep the friction and air-drag part.
- Never mention who recorded the video or how long it is.
- `\date{30 December 2026}` stays.
- The report must not grow past 10 pages. If something is added, say what to cut.

## Step 2: apply everything

- Apply every change from both agents, using a Python script with `str.replace` that asserts each old text occurs exactly once.
- On sentence length, follow Agent A (the AI detector), not Agent B. Split only the longest, nested sentences. Do not even out the rest, and do not add short punchy sentences.
- If the two agents conflict on a sentence, keep Agent B's physics in Agent A's wording.
- Never change a number unless Agent B proves from the code that it is wrong.
- **If a fix needs a code change:**
  1. Make it in the `.m` file.
  2. Run `matlab -batch "main_exp"` and then `matlab -batch "main_num"` from the code folder, logging to the scratchpad (about 6 minutes in total).
  3. Check that the exit code is 0 and compare every printed number with the report.
  4. Copy the changed `Fig_*.png` into `Figures/`, then open each one and check it by eye: labels readable, nothing overlapping.

## Step 3: verify, package, publish

1. Run `pdflatex` 3 times. Check that the report has 10 pages or fewer and no undefined references. If it is over 10 pages, cut the least useful sentence. Delete the `.aux` and `.out` files.
2. Check that none of these appear: "we", "our", "very", "much", "n't", em dashes, `\textbf` in the body.
3. Rebuild the zip with Python `zipfile`:
   - `Report_LA_Alvarez_Gonzalez_Hernandez.pdf` at the root;
   - `code_LA_Alvarez_Gonzalez_Hernandez/{exp_data.mat, main_exp.m, main_num.m, prep_video.m, track_data.mat}`.
4. Commit only the files of this lab with the message `fix(mechanics-lab): Lab 3-4 final language and grade review`, ending with `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.
5. Push to `origin main`. Local main diverges from origin, so push through a temporary worktree:
   1. `git fetch origin`.
   2. `git worktree add --detach <scratchpad>/pushwt origin/main`.
   3. Cherry-pick the commit.
   4. `git push origin HEAD:main`.
   5. `git worktree remove --force`.
6. Reply in Spanish with:
   - both verdicts (the AI probability and the grade);
   - what was changed;
   - what was skipped and why;
   - anything not verified.
