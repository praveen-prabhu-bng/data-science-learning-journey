# Mistakes Log

**How to use**
- After each review, paste that day's block at the top of **Daily entries** (newest first).
- On the **Redo on** date, re-solve each item from scratch without looking, then tick the box and add the result:
  - `- [x] ... → ✅ 2026-12-07`
  - `- [ ] ... → ❌ 2026-12-07, redo 2026-12-14` (stays unticked until it sticks)
- Every Sunday, update **Patterns** with any mistake type that keeps coming back.

## Patterns (update on Sundays)
- Reading the question: missing a requirement (filter, sort direction, exact output format). *Fix: tick off each requirement before running.*

## Daily entries

### [Day 01](day01_301126/) · 2026-11-30 · SELECT/WHERE/ORDER BY + strings · Redo on 2026-12-07
- [ ] **[SQL1](day01_301126/day01_sql.sql):** missed the `WHERE region = 'APJ'` filter. *Rule:* re-read the question and tick off every requirement.
- [ ] **[SQL2](day01_301126/day01_sql.sql):** sorted the date oldest-first. *Rule:* `DESC` applies only to the column right before it: `ORDER BY a DESC, b`.
- [ ] **[SQL2](day01_301126/day01_sql.sql):** looked up how to sort two columns in different directions. *Rule:* same as above; write it from memory on the redo.
- [ ] **[PY1 step 2](day01_301126/day01_python.ipynb):** output missed spaces (`Region:APJ|Part:...`). *Rule:* match the expected output exactly, character by character.
- [ ] **[PY1 step 3](day01_301126/day01_python.ipynb):** needed a hint for `type()` / `int()`. *Rule:* check a value's type before doing maths with it; text from `split()` is always `str`.
- [ ] **[PY1 step 1](day01_301126/day01_python.ipynb):** reused one name for two things and split the unstripped string. *Rule:* one name, one meaning (`clean` = stripped string, `parts` = list).
