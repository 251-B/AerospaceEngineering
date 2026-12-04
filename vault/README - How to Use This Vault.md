---
type: readme
subject: Vault
tags:
  - vault
  - guide
---

# Second Brain: 2nd Year Aerospace Engineering (UC3M)

This vault is the source of truth for the study portal. Notes are written here first; the web pages under
`subjects/` are generated from them (Obsidian first, web second).

---

## Opening the vault in Obsidian

1. Open **Obsidian**.
2. Choose **Open folder as vault**.
3. Select the folder `AerospaceEngineering/vault`.
4. The knowledge graph, links and notes are now available.

---

## Vault structure

* `00 - Map/`: [[Master Index]] (the study path, written by hand) and the generated maps: [[Vault Map]] (entry
  point: subjects, note types, which tool builds which page) and one `Map - <Subject>` per subject (every note by
  unit, one line each). Agents start at [[Vault Map]] instead of reading folders.
* `01 - Fluid Mechanics/`: Fluid Mechanics.
* `02 - Aerospace Materials I/`: Aerospace Materials I.
* `03 - Engineering Mechanics/`: Mechanics Applied to Aerospace Engineering.
* `04 - Advanced Maths/`: Advanced Mathematics (ordinary and partial differential equations).
* `05 - Business Management/`: Business Management.
* `06 - Repository/`: notes on the tools, agents and rules of the repository, and work logs.
* `07 - Sources/`: one generated note per file under `sources/` (status: referenced, published on the portal, or
  not referenced yet), indexed per subject.
* `06 - Repository/`, `07 - Sources/` and `Templates/` are hidden from Obsidian search and graph (`userIgnoreFilters`).
* `Templates/`: reusable templates for theory concepts, solved problems and formula sheets.
* `attachments/`: embedded files.

---

## Conventions

* **Links:** use bidirectional links whenever a note mentions a law, theorem or property. Write them as real
  links, never inside backticks (inline code is not a link and breaks the graph). Syntax:

  ```text
  [[Note name]]            link to a note
  [[Folder/Note name|text]] link with a display text
  ```

* **Math (KaTeX):** `$...$` inline and `$$...$$` for display equations. Inside `\text{...}` escape ampersands
  as `\&`.
* **Frontmatter:** one schema in English for every note (`tools/vault_schema.py`): `type` (topic, concept,
  problem, problem-set, solution-set, quiz, formula-sheet, moc, schedule, lab, practical, rules, log, ...),
  `subject` (the canonical name of its folder), `tags`, and where they apply `unit` (number), `topic` (label),
  `sources`, `difficulty` (1, 2 or 3), `prerequisites` and `summary` (one line shown in the maps). Generator keys
  (`bank_id`, `id`, `pill`, `sim`, ...) stay as their tool needs them. `vault_lint` rejects legacy Spanish keys.
* **Sources:** cite official material by path under `sources/cuatrimestre-1/` with page or equation numbers.
  Never adjust a result to match an official answer: if they differ, show the honest result in a callout
  `> [!warning] Discrepancy with the official solution`.
* **Language:** academic English.
* **Tags:** English, kebab-case: `#theory`, `#exam-problem`, `#key-concept`, `#solved-problem`.

---

## Checking the vault

From the repository root:

```text
python tools/vault_lint.py          report problems
python tools/vault_lint.py --fix    apply the safe automatic fixes
python tools/vault_schema.py --check frontmatter schema only
python tools/build_vault_map.py      rebuild the maps in 00 - Map/ after adding or editing notes
```
