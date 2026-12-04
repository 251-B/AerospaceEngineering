# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository. Shared rules are in `AGENTS.md`, imported below.

@AGENTS.md

## Claude Code operating framework

The workspace operates under an **Autonomous Triggering Engine** combining specialised subagents, Claude Code Agent Teams (`CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`), and installed plugins (`superpowers`, `claude-mem`, `ponytail`, `figma`, `claude-code-setup`), all fired automatically by the skill router hook (see "Skill router and learning loop" below).

### Triggering pipeline

Before editing, follow this five-stage pipeline:

```
[ User Prompt Received ]
         │
         ▼
[ Stage 1: Intent & Scope Classification ] ──────────┐
         │                                            │
         ▼                                            ▼
[ Stage 2: Memory & Context Shielding ]       [ Triggers Detected ]
  • claude-mem: recall past decisions           • Bug / Error ──► superpowers:systematic-debugging
  • Explore/source-researcher: filtered reads   • New Feature ──► superpowers:brainstorming + writing-plans
         │                                      • Theory Note ──► source-researcher ──► aerospace-pedagogue
         ▼                                      • Problem Set ──► problem-step-mentor (lecturer's order)
[ Stage 3: Autonomous Routing & Execution ]     • Web Page    ──► subject-web-builder (Obsidian-First)
  • Single Agent / Subagent vs. Agent Teams     • Skill Work  ──► anthropic-skills:skill-creator + writing-skills
  • Enforce Academic Standards (English, SI)    • Sprint/Milestone ──► Agent Teams + superpowers plans
         │
         ▼
[ Stage 4: Mandatory Closing Verification Gate ]
  • REVIEW (Single-task completion): vault_lint + audit_portal at 0 errors, render_check clean on edited pages, relative links, YAML frontmatter
  • ULTRAREVIEW (Milestone / Exam completion): 4-Dimensional adversarial audit (algebraic proof, Barrow rule, SI units)
         │
         ▼
[ Stage 5: State Stash & Completion ]
  • claude-mem: persist key findings / architectural decisions (compact summary, <100 tokens)
```

### Decision matrix

Classify the prompt against this table and trigger the matching tool chain without waiting for explicit instructions:

| Detected trigger / keywords | Primary plugin / workflow | Assigned role / skill | Invariant rules and expected deliverables |
| :--- | :--- | :--- | :--- |
| **"Error", "bug", "falla", "broken math", "404", "no compila"** | `superpowers:systematic-debugging` | `web-qa-reviewer` | 1. Reproduce error. 2. Formulate falsifiable hypothesis. 3. Fix root cause (never patch symptoms blindly). 4. Test and verify live. |
| **"Crea una página", "diseña", "nuevo tema", "nueva feature"** | `superpowers:brainstorming` + `superpowers:writing-plans` | `subject-web-builder` / `aerospace-pedagogue` | Socratic clarification before writing files. Check Obsidian first (`vault/`) before creating HTML in `subjects/`. |
| **"Busca en los PDFs", "qué dice la cátedra", "temario", "fórmulas"** | `source-researcher` (targeted reads, page by page) | `source-researcher` | Read local PDFs in `sources/`. Zero hallucinations. Extract exact math in LaTeX and raw numerical data. Keep context lean. |
| **"Explica la teoría", "desarrolla el tema", "apuntes"** | `aerospace-pedagogue` | `aerospace-study-team` | Derive equations from first principles in academic English. Cite official notes. Write notes to `vault/<asignatura>/` using templates. |
| **"Resuelve el problema", "ejercicio", "hoja de problemas", "examen"** | `problem-step-mentor` | Lecturer's order per subject (`AGENTS.md`) | Continuous development with no "Phase" labels. Mechanics: frames, bases and coordinates → change of basis and position vector, with figures → kinematics → forces and equations of motion → answers and checks. Every sine, cosine and sign justified; chain rule, differentials and Barrow's rule with limits explicit; SI units and limiting cases. The four-step verification checklist is silent. |
| **"Maqueta la web", "pasa a HTML", "estilo", "tema oscuro"** | `subject-web-builder` | Frontend builder | Obsidian is source of truth. KaTeX CDN, dark/light switch via `assets/js/theme.js` (key `ae_theme`, no inline theme code), back-link `../../../index.html`. No lab pages. |
| **"Haz todo el tema", "sprint paralelo", "desarrollo completo"** | Agent Teams (`CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`) | `claude-agents` | Spawn 3–5 teammates with distinct scopes (`vault/`, `teoria/`, `problemas/`). Communicate via `SendMessage`. Coordinate shared tasks. |
| **"Revisa lo hecho", "review", cierre de tarea unitaria** | `review-ultrareview` (mode `review`) | `web-qa-reviewer` | Standard checklist from `AGENTS.md`. |
| **"Ultrareview", "auditoría profunda", fin de capítulo/examen** | `review-ultrareview` (mode `ultrareview`) | Multi-agent adversarial gate | Four-dimension audit from `AGENTS.md`, plus sources cross-check. |
| **"Crea una skill", "evalúa la skill", "optimiza el prompt de la skill"** | `anthropic-skills:skill-creator` | `superpowers:writing-skills` | Draft `SKILL.md` frontmatter, run test cases with its `run_eval.py`, run variance analysis with `improve_description.py`, then add a router rule for the skill. |
| **"Busca en el repositorio", "cuántos archivos hay", "revisa logs"** | `Explore` subagent or a short filtering script | Context preservation | Never dump raw grep/find output into context. Run sandboxed scripts that filter and report summary counts. |
| **Session resume, reconnection, past task context** | `claude-mem` | Auto-memory | Query and integrate recorded observations and past architectural milestones. |

### Mandatory closing review (`review-ultrareview`)

Whenever a task changes the repository or the portal (a file created, edited or deleted in `vault/`, `subjects/`, `assets/`, `tools/`, `sources/` or `index.html`, including fixes, new pages and new problems), Claude runs the `review-ultrareview` skill before reporting the task as done, without waiting for the user to ask for it:

- **`review` mode** for a single unit of work (one problem, note, page, fix or small change).
- **`ultrareview` mode** when the work closes a chapter, problem sheet, exam, refactor or milestone, or when the user asks for it.
  - It includes a **cross-review by the other agent**: Claude asks Antigravity for one (`antigravity_delegate`, `role="reviewer"` = Neon high, `mode="read_only"`, `timeout_sec` of 300 or more), passing the diff and the 2 to 5 files that matter; Antigravity asks Claude the same way (`claude_delegate`, Opus high). Check `antigravity_status` first. Re-verify each finding before fixing it. If the bridge is down, in cooldown or returns an empty response, say so in the final message instead of presenting the cross-review as done. The router fires `dual-agent-team` on these prompts (`.claude/skill_rules.json`).
- Run the skill's checklist together with the repository gates listed in `AGENTS.md` (`vault_lint`, `audit_portal`, `render_check` on edited pages, tests). Fix every finding, re-verify it, and then run the gates again.
- The final message states the outcome: what passed, what failed, what was skipped and why. If a check cannot run here (for example, a CDN or font is blocked), say so explicitly and do not present the task as closed.
- Read-only work (answering questions, reading sources without editing anything) does not trigger this rule.

### Mandatory commit and push

Every task that changes files ends with a commit and a push to `origin`, without waiting for the user to ask. Claude stages only the files of its task, uses a `type(scope): summary` message, and leaves no changes uncommitted. Claude pushes to the branch the session names; when none is named, it pushes to `main`.

## Extra problems and Exam Simulator (per subject; pilot: Business Management)

These rules apply to every session that builds or changes a subject's Extra problems page or Exam Simulator. They extend the web page rules of `AGENTS.md`; where the two meet, the reconciliation below is binding.

### Two independent tabs

- Each subject keeps one page per activity, never merged: **Theory** (`teoria/index.html` and its topic pages), **Problems** (`problemas/index.html` and its topic pages: the official exercises, solved), **Extra problems** (`extra-problems/index.html`, a hub like the Problems index, and its pages: short theory cases and exam-style practice problems written for the portal, grouped by exam) and the **Exam simulator** (`simulator/index.html`). Extra problems and the simulator are sections of their own, never embedded in the Problems page.
- The subject's hand-written index pages (`teoria/`, `problemas/`, `extra-problems/` and `simulator/index.html`) show the same tab strip, in this order: `Theory` (`../teoria/index.html`), `Problems` (`../problemas/index.html`), `Extra problems` (`../extra-problems/index.html`), `Exam simulator` (`../simulator/index.html`), `Formula sheet` (`../formula-sheet/index.html`, only where the subject has one), `PDFs` (`../sources/index.html`). The tabs are links: the current one carries `aria-current="page"`, and a section that does not exist yet is a `<span aria-disabled="true">` marked "Soon", never a dead link. The generated `sources/` and `exams/` pages carry the same strip, copied from the subject's `teoria/index.html` by `tools/build_sources_pages.py` (PDFs is the current tab on `sources/`; `exams/` marks none). Generated topic pages are not touched: adding the strip there would reprint their PDFs.
- Reconciliation with the side-menu rule: the tab strip lives **inside `<main>`, below the header**, as `<nav class="subject-tabs" aria-label="...">` styled by `assets/css/subject-tabs.css`. The header still links only to `../../../index.html`, and the strip never uses the forbidden classes (`pill-nav-bar`, `subchapter-nav-bar`, `pills-bar`, `quick-jump`, `quick-nav`) or `class="tabs"` (`tools/tests/test_sidebar.py`).
- The simulator never lives in `exams/index.html`: that page belongs to `tools/build_sources_pages.py` (the "Solved exams" placeholder; the official exam PDFs are listed in the PDF library, `sources/index.html`). `tools/build_nav.py` lists `extra-problems/` as an area of the side menu (`AREAS`, its pages in `tools/nav.json`) and `simulator/` among the `EXTRAS` and each has its own entry on the subject's card in the root `index.html`.
- Formula sheet (`formula-sheet/index.html`; Advanced Maths and Engineering Mechanics, each registered in `SHEETS` of the tool): generated from `vault/<subject>/Formula Sheet - <Subject>.md` by `python tools/build_formula_sheet.py` (block between the `FORMULA-SHEET:START/END` markers; `--check` fails when stale). Cards are `### <Kind>: <title>`, a derivation opens with `In short:`, a `| Step | Why |` table is the step grid. The page has a Deep study / Compact (exam) switch (key `ae_formula_mode`, `?mode=` overrides) and its own `@media print` A4 two-column layout. Listed in `EXTRAS` of `tools/build_nav.py`.
- **No emojis** anywhere on these pages, their scripts or the bank notes: tabs, buttons, filters, labels and headings are plain text (icons, when needed, are the portal's inline SVGs).

### Visual style (clone, never invent)

- Tokens from `assets/css/tokens.css`: `--bg-primary`, `--bg-secondary`, `--bg-card`, `--bg-card-hover`, `--bg-input`, `--border-subtle`, `--border-card`, `--text-primary`, `--text-secondary`, `--text-muted`, `--shadow-card`, `--radius-sm|md|lg|xl`, `--transition-fast|medium`, and the subject accent (`--accent-business`, `--neon-business` in dark). Reading surfaces use the `--study-*` variables of `assets/css/study-surface.css`, so the six reading palettes keep working and every text stays AAA.
- Fonts: Newsreader (body), Abril Fatface (display headings), JetBrains Mono (figures, code, timers), from Google Fonts.
- Extra problems structure: `extra-problems/index.html` is a hub cloned from `problemas/index.html` (tab strip, one block per exam, `1st Midterm`, with one `problem-card` link card per page listing its items). Each exam has two pages, like the topic problem pages (same head and header, no tab strip, `problem-box` cards with a `.statement-box` and `.phase-block`s, Ask AI and the PDF buttons of `pdf-export.js`), and no search, filters or progress buttons: `midterm-1-theory.html` (the short theory cases) and `midterm-1-problems.html` (the exam-style problems written for the bank). Official exercises are not repeated there, they live on the Problems page. The blocks between the `EXTRA-HUB:START/END` (hub) and `EXTRA-PROBLEMS:START/END` (pages) markers are generated by `python tools/build_problem_bank.py` from the vault notes; never edit them by hand. Each card shows the statement, the setup, every part with its solution and a Key results (Key points for cases) box, and the interpretation. The PDFs of both pages are printed by `tools/build_pdfs.py` like any problem page (`assets/pdf/<subject>/extra-problems/`).
- Theme and reading palette through `assets/js/theme.js` only (`#themeToggle` hosts the palette picker; keys `ae_theme`, `ae_surface`); no inline theme code. The light/dark toggle itself was removed: palettes carry their own polarity.
- Keyboard shortcuts on the Simulator: `T` moves to the next reading palette via `AESurface.list()` / `AESurface.set()` (Default → Cream → Sepia → Slate paper → Sage → Charcoal → Default) and announces it in an `aria-live` region, `Esc` closes the help dialog, `?` opens the shortcuts help dialog. They are ignored while focus is in an input, textarea, select or contenteditable, and never fire with Ctrl/Alt/Meta held.
- Simulator history in `localStorage` under `ae_bm_exams` (never a key containing "theme"), always wrapped in try/catch, with the page still working when storage is blocked. There is no per-item progress (no Mastered / Review status).
- The simulator is DOM forms and a timer only: no `<canvas>`, no Three.js (physics simulators live only inside their exercise card, SVG only: see "Exercise simulators" in `AGENTS.md`). Print view through a page `@media print` block; `assets/css/print.css` is not touched.

### Problem banks: real structural variety

- A bank is a hand-written, fully solved static set, not a template with random numbers. Items of one archetype must differ in how the data are given (unordered list of items, statements with gaps and target ratios, a narrative with no table, two-year comparisons), in the unknowns asked for, and in the line of reasoning, not only in the figures.
- Every item has `id`, `category` (`short_theory_case` 2.0 pts | `extra_practice_problem` 4.0 pts), `archetype`, `unit`, `title`, `difficulty` (1–3), `points`, `time_minutes`, `tags`, `statement_html`, and `subquestions[]` with `prompt_html`, `hint_html`, `checkpoint_html` (key figures for problems, concept checklist for cases) and `solution_html`. Subquestion points add up to the item's points.
- Accounting tables must balance (Assets = Equity + Liabilities; the income statement cascade EBITDA → EBIT → EBT → Net income). Use the course's terms and unit (`m.u.`) and its sign and ordering conventions (non-current before current assets; equity, non-current then current liabilities).
- Content integrity still applies: items written for the bank are practice material, labelled as such ("Practice item, not an official exercise"), and anything the course PDFs do not define (three-section cash-flow statement, working capital, current ratio, ROA/ROE definitions) is marked **extension** with its definition stated. The course's own "cash flow" is the cash-account reconciliation (initial cash + collections − payments, `T3_Additional_SOLUTIONS.pdf`).
- Obsidian first: every bank item is one note in `vault/<subject>/Problem Bank/` (`Problem - Bank Pnn - ...` for problems, `Problem - Bank Cnn - ...` for theory cases), indexed by `Problem Set - <Subject> Problem Bank`. `python tools/build_problem_bank.py` turns them into `subjects/<subject>/data/problems.json` (and `problems.js`, the same data for pages opened from disk, with the exam blueprint) and into the Extra problems hub and pages; `--check` fails when any of them is stale. Never edit the JSON by hand. The bank holds only items written for it; official exercises stay in their own solved notes and on the Problems page (the tool still resolves Obsidian heading embeds, `![[Note#Heading]]`, if a note uses them).
- The exam structure lives in `subjects/<subject>/data/exam-blueprint.json` (Business Management Midterm 1: 3 short theory cases × 2.0 + 1 Extra Practice problem × 4.0 = 10.0, 90 min). The simulator reads it; never hard-code the structure in the page.
- **Test banks (Aerospace Materials I, Midterm 2): one note per block of ten questions.** A bank of multiple-choice questions is written as `Quiz - Bank Bnn - Unit N <theme>.md`, one note per **block of ten** (project decision: 520 single notes are not maintainable). Each question is a `## Qnn.k <title>` section with a stable id (`B07-Q3`), `concept_id`, `format`, `asks`, the statement, options `a)` to `d)`, `### Answer` (one letter), `### Explanation` (why the answer is right and one bullet per wrong option naming the mistake behind it) and `### Source` (slide or page). Numeric questions carry `- calc: <expression>`; answers that rest on a hidden computation carry `- check: <condition>`. Part II problems are `Problem - Bank Pnn - ...` notes in the Mechanics/Maths format with a `## Verification` section. `python tools/build_materials_bank.py` (`--check`, `--lint`, `--allow-partial`) validates them (four different options, one answer, every wrong option explained, at most four questions per `concept_id` and those differing in format or question type, text similarity of every pair below 0.80 with the pairs above 0.65 listed, right letter spread over a to d and never four times in a row, unit quotas, numbers recomputed) and writes `subjects/aerospace-materials-1/data/problems.json`, `problems.js` (`window.AE_MAT_BANK`, `window.AE_MAT_BLUEPRINT_MT2`) and the Extra problems hub and pages (`midterm-2-test.html`, `midterm-2-problems.html`). `python tools/materials_bank/verify_mt2.py` recomputes every number. The specification of the bank (structure of the paper, question formats, wrong-option anatomy, quotas) is `vault/02 - Aerospace Materials I/Problem Bank/Rules - MAT Midterm 2 Exam Style Analysis.md`. On the test page each **block** is one `problem-box` (one PDF per block, not per question) and each question is a `.mcq-item` with its own id and its answer in a closed `<details class="mcq-answer">`; the styles are `assets/css/mcq.css`.
- **Multiple-choice parts in the simulator.** A blueprint part with `"type": "multiple_choice"` gives its `points_correct`, `points_wrong`, `points_blank` and `floor` (Materials Midterm 2: +0.5, -0.15, 0, never below 0) and may fix the number of questions per unit (`selection_rules.per_unit`). `assets/js/exam-simulator.js` reads them from the blueprint, never from the page or the script: radio buttons with "Leave blank" as the default, automatic correction, the explanation of every option after grading, and "Practise a block" (one block of ten, corrected as you answer, nothing stored) when the bank lists `blocks`. Materials history lives under `ae_mat_exams`. The blueprint may also list `modes` (practice scopes: the real mix, a mix weighted to Units 6 and 7, and one unit only with the test alone graded out of 5); the simulator shows a scope picker only when `modes` exists, keeps the mode in each history entry, and draws single-unit tests from different blocks.

## Claude Code specifics

- Subagents are defined in `.claude/agents/` (`source-researcher`, `task-runner`, `aerospace-pedagogue`, `problem-step-mentor`, `subject-web-builder`, `web-qa-reviewer`). Delegate to them when the task matches a role; work directly when it is small.

### Model routing (cost per task)

Use the cheapest model that can do the job well. The main session is the orchestrator: it reads the request, plans, decides and hands work to the subagents below. Each agent's model and effort are fixed in its frontmatter; when you spawn a generic agent, pass the `model` of the matching tier.

**Source of truth:** the role table of `~/.agent-bridge/TEAM_PROTOCOL.md` (section 1, built by Antigravity from benchmarks), shared by Claude and Antigravity. The tiers below are its four roles (`fast`, `worker`, `reviewer`, `architect`) mapped to this repo's agents; if the two ever differ, the protocol wins and this table, the agent frontmatter and both copies of the team skills are updated to match. Work delegated to Antigravity uses its model for the same role: Hydrogen medium (`fast`), Hydrogen high (`worker`), Neon high (`reviewer`, `architect`).

| Tier (protocol role) | Model and effort | Work | Agents |
| :--- | :--- | :--- | :--- |
| Read and execute (`fast`) | Haiku 5.5, medium | Reading PDFs, slides and long files; extracting text, formulas, tables and figures verbatim; copying extracted material into notes; running build and check tools; carrying out a plan that already names every file and step (atomic tasks of 1 or 2 steps) | `source-researcher`, `task-runner`, `Explore` |
| Build (`worker`) | Sonnet 5.5, medium (never `max` by default) | Writing code and pages from a decided design, routine decisions, terminal work, tests | `subject-web-builder` |
| Review (`reviewer`) | Opus 5.5, high | Reviewing finished work against the rules and auditing the other agent's diff or derivations (read only) | `web-qa-reviewer` |
| Think and derive (`architect`) | Opus 5.5, high | Planning, splitting work among subagents, choosing between approaches, solving and auditing hard problems, derivations | main session, `aerospace-pedagogue`, `problem-step-mentor` |
| Orchestrate a mission and write its highest-risk code | Fable 5.2 (when the session runs on it) | Orchestrating a multi-milestone mission (plan, split, decide, approve), discrepancies with an official key, the final `ultrareview`, and the code that many pages depend on and is not delegated (e.g. `assets/js/mechanics-3d-sim.js`, reused by every Engineering Mechanics problem card) | main session only |

- When a mission brief gives its own routing table, pass the `model` of that table on every spawn, even where the agent's frontmatter names another one.
- Delegate only when it saves tokens: a few reads or one small edit stay in the main session, because every subagent starts with no context.
- Hand Haiku a complete plan (files, steps, expected result) and ask for verbatim extracts with document and page, never a summary of formulas or data. If it reports something it was not told how to handle, the decision comes back to the orchestrator.
- Never give a Haiku agent work that needs judgement (a derivation, a design choice, a discrepancy with an official key), and never spend Opus on a plain read or a mechanical edit.
- Zero-retry rule (protocol): never use `low` effort for code that spans several files; give each subagent only the 2 to 5 files it needs; keep Haiku prompts under 100k tokens; a subagent that edits code runs a deterministic check (test, lint or build) before it reports back.
- `/model opusplan` is an optional setting for the main session: Opus while in plan mode, Sonnet once the plan is approved and execution starts.
- Project skills live in `.claude/skills/` (`review-ultrareview`, `aerospace-study-team`, `claude-agents`, `humanizer`). Skill creation uses the built-in `anthropic-skills:skill-creator` (kept up to date by claude.ai); there is no project copy. `humanizer` rewrites prose in the author's voice; it must not touch derivations, formulas, or results. Use `review-ultrareview` for chapter- or exam-level audits.
- `.claude/settings.json` enables `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` and the plugins `superpowers`, `claude-mem` and `claude-code-setup` (`humanizer@synced` is disabled: the project skill `humanizer` is the one used). `bm` (GSD), `context-mode` and `headroom` were removed on 2026-11-22 (unused; see `docs/plans/2026-11-22-tooling-cleanup.md`).
- Agent teams: keep to 3–5 members, limit tasks to 5–6 per teammate, and shut teammates down as soon as they finish.
- Ignore `define_subagent` / `manage_subagents` instructions if you find them elsewhere; they belong to the Gemini setup in `GEMINI.md`.
- `task-observer` (meta-skill from `rebelytics/one-skill-to-rule-them-all`) is installed for Claude at user scope (`~/.claude/skills/task-observer/`, so it runs in every project) and for Gemini in `.agents/skills/task-observer/`; keep both copies identical. Invoke it before the first tool call of every main session. Its log is pinned to `~/.agent-bridge/skill-observations/` (one log shared by all projects and by Antigravity); ask "revisa las observaciones de task-observer" to turn it into skill proposals.

### Skill router and learning loop (automatic use of every tool)

The owner does not want to remember skills, plugins or agents: they must fire on their own as the work comes up.

- **Engine:** `~/.claude/hooks/skill_router.py` (per machine, registered in `~/.claude/settings.json` as `UserPromptSubmit` and `SessionStart`). On each prompt it matches the text (lower case, accents removed) against the rules and adds a one-line note naming the skills to invoke and the subagents to delegate to; a prompt with no match, or an explicit `/command`, gets nothing. `--selftest` checks it.
- **Rules are data:** project rules in `.claude/skill_rules.json` (committed: review, problems, theory, PDFs, portal pages, builds, sprints, lab reports), read before the global ones in `~/.claude/skill_rules.json` (debugging, brainstorming, plans, design, animation, documents, research, memory, skills). When a note names a skill, invoke it before acting unless it is plainly irrelevant; process skills (debugging, brainstorming, plans) run first.
- **Learning loop:** at session start the hook asks for `task-observer` (main session only). Its observations (corrections, repeated patterns) become proposals for new or improved skills, built with `anthropic-skills:skill-creator` and `superpowers:writing-skills`; `learn-taste` turns design corrections into rules. **Every skill installed or created gets a rule** in the right `skill_rules.json`, so it fires automatically from then on. A skill with `disable-model-invocation: true` cannot be fired by Claude: set it to `false` or leave it out of the rules.
- Partners without the engine on their machine simply get no notes; nothing else depends on it. A partner installs the whole setup (Claude Code plugins, MCP, router, skills, Antigravity plugins, agent bridge, task-observer) from `partner-setup/`: their Claude follows `partner-setup/AI_SETUP.md`, which runs `python partner-setup/install.py plan|apply|check`.
- **Keep `partner-setup/` current:** after any change to the owner's tooling (a router rule, a global skill, `TEAM_PROTOCOL.md`, an Antigravity plugin of the manifest), run `python partner-setup/export.py` on the owner's computer and commit `payload/` with the change (new plugins or skills go into `partner-setup/manifest.json` first). `export.py --check` fails when the payload is stale and when a personal value would leak into it; `tools/tests/test_partner_setup.py` installs it into a temporary home and runs `install.py check`.

## Ask AI prompt: repository links and location

`assets/js/ask-ai.js` (`buildPrompt`, fed by `context()`) opens every prompt with links, not with summaries of the theory: nothing about a subject's content is hard-coded in the script, so a new topic or subject needs no change there beyond the steps below.

- Header: portal URL `https://251-b.github.io/AerospaceEngineering/`, subject name (`SUBJECTS` map, keyed by the slug read from the path), the production URL of the current page (`portalUrl()`: the `subjects/...` part of the path appended to the portal URL, so a local copy still points to the live site; `#id` of the problem card or nearest heading when it has one), and the URLs of that subject's `teoria/index.html` and `problemas/index.html`.
- Location block: on a problem page, `Problema <number> — "<title>", Apartado <a)>, correspondiente a la Unidad N — <page title>` (`cardNumber`, `cardName`, `partLabel`: the last `a)`/`(b)`/`Part (c)` label before the selection inside the card); on a theory page, `Unidad N — <page title> — Sección: "<nearest h2/h3>"`. `N` comes from the file name `topic-N-*.html`. The selected fragment goes in with formulas as the LaTeX of the KaTeX `annotation[encoding="application/x-tex"]`.
- Guidelines (Spanish, fixed text): open the URLs, take data and derivations from that page, copy the repository's terminology, notation, sign convention and step-by-step style, and fall back to the pasted material when the links cannot be opened. The statement and reference solution are still pasted below as `# Material` (needed for the Socratic and "check my attempt" tasks), followed by `# Task`, `[MI PREGUNTA]` and `# How to answer`.
- Adding a subject: add its slug to `SUBJECTS`. Adding a topic page needs nothing if it follows `topic-N-*.html`, loads `ask-ai.js` and keeps `problem-card` markup and h2/h3 headings. If a new page family labels its sub-questions differently from `a)`, extend `PART_RE`. If the portal moves, change `PORTAL`.
- Scope: the script loads on `teoria/` and `problemas/` topic pages only (`audit_portal` `missing-ask-ai`); the index and generated `exams/`/`sources/` pages do not carry it.

## Herramientas de diseño (instaladas globalmente en mi usuario)
- Modo: GIT (rama base: `main`)
- App local: `python -m http.server 8765` desde la raíz (configuración `portal` de `.claude/launch.json`), URL `http://localhost:8765/index.html`
- Skills: `design-taste-frontend` (criterio anti-genérico; crea `.taste-skill/` y trae checkers que lanzan Chrome), `impeccable` (`init` crea PRODUCT.md, `document` crea DESIGN.md, `critique`, `audit`, `polish`, `shape`, `live`; `craft` está obsoleto), y las de Emil Kowalski: `emil-design-eng`, `animate`, `choreograph`, `review-animations`, `animation-performance`, `gestures`, `mobile-native`, `break-ui`, `remove-animations`.
- MCP: `figma` (diseño de referencia; si pide autenticación, avisarme de que use /mcp), `playwright` con --caps=devtools (abrir la web, redimensionar, capturas, consola y red).
- Antes de cambiar la UI, leer PRODUCT.md y DESIGN.md si existen.

### Flujo
- Una vez por proyecto: A) `/impeccable init` y B) `/impeccable document`.
- Para cada página o sección: C) `/impeccable critique` (solo informe, sin cambios; yo elijo qué se aplica) → D) aplicar las mejoras con `design-taste-frontend` (y Figma si hay enlace) → E) animaciones con `/animate` y `emil-design-eng`, y revisar con `/review-animations` → F) `/impeccable polish` y `/impeccable audit`.
- Tras D, E y F: abrir la app con Playwright a 375, 768 y 1440 px, mirar capturas y consola, y corregir lo que falle antes de decir que está listo.
- Un paso cada vez, explicando en lenguaje simple y esperando mi OK entre pasos.

### Reglas
- Antes de empezar, working tree limpio (si no, preguntarme). Crear una rama `diseno/<tema>` desde la actual y hacer un commit por paso D, E y F con mensaje claro. Nunca push, merge ni PR sin mi permiso.
- No cambiar textos reales (copy) ni añadir afirmaciones sin preguntarme.
- Avisarme ANTES de: el primer uso de Impeccable (puede descargar un binario verificado con checksum), activar hooks (`impeccable hooks on` o el finish gate de Taste) o cualquier cosa que escriba fuera del proyecto.
