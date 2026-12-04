"""Tests for tools/build_problem_bank.py (Business Management problem bank from vault notes)."""
import json
import pathlib
import sys
import tempfile
import unittest

TOOLS = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(TOOLS))

import build_problem_bank as bpb  # noqa: E402

PROBLEM = """---
subject: Business Management
bank_id: P99
title: "Demo"
category: extra_practice_problem
archetype: unordered-items
unit: 3
difficulty: 2
points: 4.0
time_minutes: 30
sources: "test"
tags:
  - problem-bank
  - demo
---

# Demo

> [!info] Practice item
> Not official.

## Statement

A list of balances.

## (a) Prepare the income statement [1.5 pts]

### Hint

Gross profit first.

### Checkpoint

- Net income 10 m.u.

### Solution

#### Step 1. Income statement

$$NI = 10$$

## (b) Prepare the balance sheet [2.5 pts]

### Hint

Assets = liabilities + equity.

### Checkpoint

- Total 100 m.u.

### Solution

| Assets | m.u. | Liabilities and equity | m.u. |
| :--- | ---: | :--- | ---: |
| **Total assets** | **100** | **Total liabilities and equity** | **{total}** |

---

**Back to:** [[Business Management MOC]]
"""

CASE = """---
subject: Business Management
bank_id: C99
title: "Demo case"
category: short_theory_case
theme: demo-theme
unit: 1
difficulty: 1
points: 2.0
time_minutes: 15
sources: "test"
tags:
  - problem-bank
---

# Demo case

## Statement

A short case.

## (a) Explain [2.0 pts]

### Hint

Think.

### Checkpoint

- Concept A

### Solution

Answer.
"""


class BankTests(unittest.TestCase):
    def build(self, files):
        with tempfile.TemporaryDirectory() as tmp:
            for name, text in files.items():
                (pathlib.Path(tmp) / name).write_text(text, encoding="utf-8")
            out = bpb.build(tmp)
        return json.loads(out[bpb.OUT_DIR / "problems.json"])

    def test_valid_notes_become_items(self):
        data = self.build({"Problem - Bank P99 - Demo.md": PROBLEM.replace("{total}", "100"),
                           "Problem - Bank C99 - Demo case.md": CASE})
        self.assertEqual([i["id"] for i in data["items"]], ["C99", "P99"])
        p = data["items"][1]
        self.assertEqual([s["points"] for s in p["subquestions"]], [1.5, 2.5])
        self.assertIn('<h4 class="step-title">Step 1. Income statement</h4>', p["subquestions"][0]["solution_html"])
        self.assertEqual(p["tags"], ["demo"])
        self.assertEqual(data["items"][0]["theme"], "demo-theme")

    def test_unbalanced_balance_sheet_is_refused(self):
        with self.assertRaisesRegex(bpb.BankError, "does not balance"):
            self.build({"Problem - Bank P99 - Demo.md": PROBLEM.replace("{total}", "90")})

    def test_points_must_add_up(self):
        with self.assertRaisesRegex(bpb.BankError, "add up"):
            self.build({"Problem - Bank P99 - Demo.md": PROBLEM.replace("{total}", "100").replace("[2.5 pts]", "[2.0 pts]")})

    def test_european_number_format_is_checked(self):
        eu = PROBLEM.replace("sources: \"test\"", "sources: \"test\"\nnumber_format: eu").replace("**100**", "**1.500,50**")
        self.build({"Problem - Bank P99 - Demo.md": eu.replace("{total}", "1.500,50")})
        with self.assertRaisesRegex(bpb.BankError, "does not balance"):
            self.build({"Problem - Bank P99 - Demo.md": eu.replace("{total}", "1.500,05")})

    def test_case_needs_a_theme(self):
        with self.assertRaisesRegex(bpb.BankError, "theme"):
            self.build({"Problem - Bank C99 - Demo case.md": CASE.replace("theme: demo-theme\n", "")})

    def test_missing_checkpoint_is_refused(self):
        broken = CASE.replace("### Checkpoint\n\n- Concept A\n\n", "")
        with self.assertRaisesRegex(bpb.BankError, "checkpoint"):
            self.build({"Problem - Bank C99 - Demo case.md": broken})

    def test_index_note_must_list_every_item(self):
        with self.assertRaisesRegex(bpb.BankError, "does not list"):
            self.build({"Problem - Bank C99 - Demo case.md": CASE, f"{bpb.INDEX_NOTE}.md": "empty"})

    def test_heading_embed_is_resolved_from_the_vault(self):
        lines = bpb.expand(["![[Problem - T3 Extra 2 - Infopymes Full Cycle Financial Statements and ROA ROE"
                            "#Step 1. Depreciation and interest 2016]]"], "test")
        self.assertEqual(lines[0], "#### Step 1. Depreciation and interest 2016")
        self.assertTrue(any("20{,}000" in x for x in lines))
        with self.assertRaises(bpb.BankError):
            bpb.expand(["![[Problem - T3 Extra 2 - Infopymes Full Cycle Financial Statements and ROA ROE#No such step]]"], "test")


class RepositoryTests(unittest.TestCase):
    def test_bank_is_up_to_date(self):
        self.assertEqual(bpb.main(["--check"]), 0)

    def test_extra_problems_hub_links_the_two_midterm_pages(self):
        hub = bpb.HUB.read_text(encoding="utf-8")
        block = hub[hub.index("EXTRA-HUB:START"):hub.index("EXTRA-HUB:END")]
        self.assertIn('id="midterm-1"', block)
        self.assertLess(block.index('href="midterm-1-theory.html"'), block.index('href="midterm-1-problems.html"'))
        mt1 = block[:block.index('id="midterm-2"')] if 'id="midterm-2"' in block else block
        self.assertEqual(mt1.count('class="exercise-item"'), 30)
        if 'id="midterm-2"' in block:   # the 2nd Midterm block follows, with its three pages
            self.assertLess(block.index('href="midterm-2-tf.html"'), block.index('href="midterm-2-test.html"'))
            self.assertLess(block.index('href="midterm-2-test.html"'), block.index('href="midterm-2-problems.html"'))
        self.assertNotIn('class="problem-box"', hub, "the hub lists the items; the solutions live on the two pages")
        self.assertIn('aria-current="page">Extra problems</a>', hub)

    def test_midterm_pages_hold_the_solved_items_with_pdf_buttons(self):
        theory = bpb.THEORY_PAGE.read_text(encoding="utf-8")
        problems = bpb.PROBLEMS_PAGE.read_text(encoding="utf-8")
        for page, first, last, n in ((theory, "C01", "C24", 24), (problems, "P11", "P16", 6)):
            block = page[page.index("EXTRA-PROBLEMS:START"):page.index("EXTRA-PROBLEMS:END")]
            self.assertEqual(block.count('class="problem-box"'), n)
            self.assertLess(block.index(f'id="{first}"'), block.index(f'id="{last}"'))
            self.assertIn("assets/js/pdf-export.js", page)
            self.assertIn("assets/js/ask-ai.js", page)
            for gone in ("bankSearch", "Mastered", "problem-bank.js", 'id="P01"'):
                self.assertNotIn(gone, page)
        self.assertNotIn('id="P11"', theory)
        self.assertNotIn('id="C01"', problems)

    def test_problems_js_carries_the_checked_blueprint(self):
        js = (bpb.OUT_DIR / "problems.js").read_text(encoding="utf-8")
        self.assertIn("window.AE_BM_BANK = ", js)
        self.assertIn("window.AE_BM_BLUEPRINT = ", js)
        blueprint = json.loads((bpb.OUT_DIR / "exam-blueprint.json").read_text(encoding="utf-8"))
        bad = dict(blueprint, total_points=12.0)
        with self.assertRaisesRegex(bpb.BankError, "add up"):
            bpb.check_blueprint(bad, json.loads((bpb.OUT_DIR / "problems.json").read_text(encoding="utf-8"))["items"])

    def test_simulator_page_reads_the_bank_and_the_blueprint(self):
        page = (bpb.REPO / "subjects/business-management/simulator/index.html").read_text(encoding="utf-8")
        self.assertIn('data-blueprint="AE_BM_BLUEPRINT"', page)
        self.assertIn("../data/problems.js", page)
        script = (bpb.REPO / "assets/js/exam-simulator.js").read_text(encoding="utf-8")
        self.assertIn("'ae_bm_exams'", script)
        self.assertNotIn("ae_bm_progress", script, "there is no per-item progress any more")
        self.assertNotIn("simSkipMastered", page)
        self.assertIn('data-bank-dir="../extra-problems/"', page)
        self.assertIn("midterm-1-theory.html", script)
        self.assertIn("midterm-1-problems.html", script)

    def test_bank_matches_the_blueprint(self):
        data = json.loads((bpb.OUT_DIR / "problems.json").read_text(encoding="utf-8"))
        blueprint = json.loads((bpb.OUT_DIR / "exam-blueprint.json").read_text(encoding="utf-8"))
        for part in blueprint["parts"]:
            items = [i for i in data["items"] if i["category"] == part["category"]]
            self.assertTrue(all(i["points"] == part["points_each"] for i in items))
            self.assertGreaterEqual(len({i["unit"] for i in items} if part["category"] == "short_theory_case" else items), part["count"])
        self.assertEqual({k: data["counts"][k] for k in ("short_theory_case", "extra_practice_problem")},
                         {"short_theory_case": 24, "extra_practice_problem": 6})
        problems = [i for i in data["items"] if i["category"] == "extra_practice_problem"]
        new = [i for i in problems if not i["official"]]
        self.assertEqual(new, problems, "the bank holds only items written for it")
        for arch in bpb.ARCHETYPES:
            self.assertGreaterEqual(sum(i["archetype"] == arch for i in new), 1, arch)


if __name__ == "__main__":
    unittest.main()
