# Mistakes Log

## How to use 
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

### [Day 02](day02_011226/) · 2026-12-01 · GROUP BY/HAVING + lists, loops, functions · Redo on 2026-12-08
- [ ] **[SQL1](day02_011226/day02_sql.sql):** CAST to `DECIMAL(3,2)` overflowed on 53.75. *Rule:* `DECIMAL(p,s)`: p = total digits, s = decimals, so digits before the point = p − s.
- [ ] **[SQL2](day02_011226/day02_sql.sql):** filtered the `SUM` alias in `WHERE`, then used the alias in `HAVING` → "Invalid column name". *Rule:* WHERE = rows, HAVING = groups; order is FROM→WHERE→GROUP BY→HAVING→SELECT→ORDER BY, so only ORDER BY sees aliases.
- [ ] **[PY1](day02_011226/day02_python.ipynb):** used `print()` instead of `return`, so no tuple came back. *Rule:* `return a, b, c` returns a tuple; print where you call the function.
- [ ] **[PY1](day02_011226/day02_python.ipynb):** used `>=` for "above". *Rule:* "above" means `>`; read comparison words literally.
- [ ] **[PY1](day02_011226/day02_python.ipynb):** looped over the global `part_costs` instead of the parameter `costs`. *Rule:* inside a function use only its parameters; test with a different input.

### [Day 03](day03_021226/) · 2026-12-02 · INNER/LEFT JOIN + dicts & loops · Redo on 2026-12-09
- [ ] **[PY1](day03_021226/day03_python.ipynb):** Needed hints: looped over agent_region to find a key (always hit 101); returned only the counts, with unmapped cases in the dict as "Not Mapped" instead of a separate list. *Rule:* Look up with dict.get(key), never a loop; store the lookup in a variable once; return several results as a tuple (return a, b).

### [Day 04](day04_031226/) · 2026-12-03 · INNER/LEFT JOIN + Dictionaries & loops · Redo on 2026-12-10
- [ ] **[SQL1](day04_031226/day04_sql.sql):** Used LEFT JOIN + WHERE agent_name IS NOT NULL instead of INNER JOIN; correct result but roundabout and fragile. *Rule:* Only matched rows wanted → INNER JOIN; if testing for "no match", check the join key IS NULL.
- [ ] **[SQL2](day04_031226/day04_sql.sql):** Needed the question explained; attempt 1 had no status filter, so closed cases showed. *Rule:* In a LEFT JOIN, filters on the right table go in ON; in WHERE they drop unmatched rows and turn it into an INNER JOIN.
- [ ] **[PY1](day04_031226/day04_python.ipynb):** Needed hints on combining duplicate keys (add, don't replace); wrote top-level prints instead of a function that returns. *Rule:* Accumulate with d[k] = d.get(k, 0) + v; "write a function" means def + return, test it in a separate call.

### [Day 05](day05_041226/) · 2026-12-04 · Joins + aggregation + Functions (loops + dicts) · Redo on 2026-12-11
- [ ] **[SQL1](day05_041226/day05_sql.sql):** Selected raw part_cost alongside GROUP BY region (error 8120). *Rule:* Every SELECT column must be in GROUP BY or inside an aggregate.
- [ ] **[SQL1](day05_041226/day05_sql.sql):** Fixed 8120 by adding part_cost to GROUP BY, which split regions into 8 rows. *Rule:* Decide "what is one output row?" first; that alone is the GROUP BY.
- [ ] **[SQL2](day05_041226/day05_sql.sql):** Looked up how to turn NULL into 0. *Rule:* After a LEFT JOIN, SUM/AVG/MIN/MAX over no match = NULL; wrap in COALESCE(..., 0).
- [ ] **[PY1](day05_041226/day05_python.ipynb):** Needed a hint on accumulating totals into a dict. *Rule:* if key in d: d[key] += v, else: d[key] = v (or d[key] = d.get(key, 0) + v).
- [ ] **[PY1](day05_041226/day05_python.ipynb):** Counted regions whose total ≥ threshold instead of dispatches. *Rule:* Check the unit the question counts (rows vs groups); row-level checks go in the loop over rows.

### [Day 06](day06_051226/) · 2026-12-05 · INNER/LEFT JOIN + aggregation + Functions with dicts and loops · Redo on 2026-12-12
- [ ] **[SQL1](day06_051226/day06_sql.sql):** COUNT(a.agent_id) after LEFT JOIN counted joined rows (APJ 4 agents instead of 2). *Rule:* after a 1-to-many join, count the "one" side with COUNT(DISTINCT …).
- [ ] **[SQL1](day06_051226/day06_sql.sql):** Looked up AVG and CAST; ROUND seemed to do nothing (AVG returns 6 decimals). *Rule:* CAST(AVG(x) AS DECIMAL(10,2)) sets the type and rounds; ROUND keeps the trailing zeros.
- [ ] **[PY1](day06_051226/day06_python.ipynb):** Highest part was found by comparing single dispatch cost, not the part's total; correct only by coincidence. *Rule:* find the max on the aggregated value (total_cost[part]), not on the raw row.

### [Day 07](day07_061226/) · 2026-12-06 · Joins + aggregation + Functions with dicts and loops · Redo on 2026-12-13
- [ ] **[SQL1](day07_061226/day07_sql.sql):** Correct, but needed a hint on turning NULL into 0 after a LEFT JOIN; grouped by name instead of the key. *Rule:* LEFT JOIN + aggregate → COUNT(right_table.col) and COALESCE(SUM(...), 0); GROUP BY the key column (engineer_id) plus the display columns.
- [ ] **[PY1](day07_061226/day07_python.ipynb):** Found the top region from single dispatch cost inside the accumulation loop (right answer only by luck); needed hints on unpacking tuples and adding to a dict. *Rule:* Build the totals first, then compare them in a second loop; running total = d[k] = d.get(k, 0) + value.
- [ ] **[Quiz Q1](day07_061226/day07_sql.sql):** Vague on WHERE vs HAVING. *Rule:* WHERE filters rows before GROUP BY; HAVING filters groups after it, so aggregates can't go in WHERE.
- [ ] **[Quiz Q2](day07_061226/day07_sql.sql):** Counted engineers (4/6) instead of joined rows (7/9). *Rule:* A join returns one row per match; LEFT JOIN adds the unmatched left rows with NULLs.
- [ ] **[Quiz Q3](day07_061226/day07_sql.sql):** Gave no fix for the WHERE filter on the right table of a LEFT JOIN. *Rule:* Put the filter in the ON clause, or WHERE turns the query into an INNER JOIN.
- [ ] **[Quiz Q4](day07_061226/day07_sql.sql):** Said str is mutable. *Rule:* str is immutable (methods return a new string); list is mutable.

### [Day 08](day08_071226/) · 2026-12-07 · Multi-table joins + List/dict comprehensions · Redo on 2026-12-14
- [ ] **[SQL2](day08_071226/day08_sql.sql):** Started FROM dispatches, so East (no dispatches) was missing; then joined parts before dispatches ("could not be bound"); SUM gave NULL for East. *Rule:* Start FROM the table whose rows must all appear and LEFT JOIN outward along the key chain; wrap SUM in ISNULL(..., 0).
- [ ] **[PY1](day08_071226/day08_python.ipynb):** Needed hints for the dict comprehension syntax and used SQL CAST instead of round(). *Rule:* {key: value for ...} builds a dict; round(x, 2) for rounding in Python.
- [ ] **[PY1](day08_071226/day08_python.ipynb):** Filtered with reg == reg, which is always True, so the region filter did nothing. *Rule:* Compare the loop variable with the parameter, and give them clearly different names.

### [Day 09](day09_081226/) · 2026-12-08 · CASE WHEN + Functions with defaults & *args · Redo on 2026-12-15
- [ ] **[SQL1](day09_081226/day09_sql.sql):** Needed a hint on adding a derived column with CASE; wrote =< instead of <=; wrote `>= 25 and <= 48` with no column on the right side of AND. *Rule:* Operators are <= / >=; every condition after AND/OR needs its own column; CASE stops at the first true WHEN, so only test the upper bound.
- [ ] **[SQL2](day09_081226/day09_sql.sql):** Asked what an "expression" is before building the query. *Rule:* An expression is anything that returns one value per row (arithmetic, function, CASE, ISNULL); wrap the nullable side of a LEFT JOIN in ISNULL(col, 0) before adding.
- [ ] **[PY1](day09_081226/day09_python.ipynb):** Needed a block-by-block walkthrough of *args/defaults/unpacking; hit 'float' object is not iterable (sum on a single float); returned tax unrounded (7.625). *Rule:* *args = tuple of extras; params after *args go by name; *list unpacks in a call; sum() needs a collection; round once at return.

### [Day 10](day10_091226/) · 2026-12-09 · Subqueries + Error handling (try/except) · Redo on 2026-12-16
- [ ] **[SQL1](day10_091226/day10_sql.sql):** Needed the ask clarified and which dispatches column to use in the subquery. *Rule:* NOT IN (subquery) needs a one-column list; filter IS NOT NULL inside or use NOT EXISTS, since one NULL makes NOT IN return nothing.
- [ ] **[SQL2](day10_091226/day10_sql.sql):** Needed several hints; tried GROUP BY + 2 columns in a scalar subquery, then a bare AVG in the outer SELECT. *Rule:* A correlated subquery (d2.region = d.region) returns one value per outer row; no GROUP BY needed; repeat it in WHERE since aliases can't be used there.
- [ ] **[PY1](day10_091226/day10_python.ipynb):** Needed the solution; used bare except and missed that float(None) raises TypeError. *Rule:* Catch named exceptions, e.g. except (ValueError, TypeError):, and keep only the risky line inside try.

### [Day 11](day11_101226/) · 2026-12-10 · Date functions (DATEDIFF, FORMAT, ISNULL) + File reading & try/except · Redo on 2026-12-17
- [ ] **[SQL1](day11_101226/day11_sql.sql):** Needed a hint for FORMAT; then 'MMMyyyy' gave 'Nov2026' (no space); no tiebreaker on tied sort keys. *Rule:* FORMAT(date, 'MMM yyyy'); MM = month, mm = minutes; other characters in the pattern are copied as-is; add a tiebreaker column to ORDER BY.
- [ ] **[SQL2](day11_101226/day11_sql.sql):** Grouped by the dates (one row per dispatch) and tried to filter on a SELECT alias; didn't know CASE can go in WHERE. *Rule:* Any expression (CASE, DATEDIFF…) can go in WHERE; order is FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY; GROUP BY only the output grain; ISNULL(close_date, '2026-12-10') replaces the CASE.
- [ ] **[PY1](day11_101226/day11_python.ipynb):** Needed hints on the basics: '\n' left after split, file values are str (int/float), ValueError. *Rule:* line.strip().split(','); convert before doing maths; int()/float() on bad text raise ValueError.
- [ ] **[PY1](day11_101226/day11_python.ipynb):** Ignored skip_header and used global file_path; compared skip_header to "True" (a string); rounded inputs, then pieces, instead of the whole total. *Rule:* A function uses only its parameters; booleans go straight into conditions (if flag:); round once, wrapping the whole sum.

### [Day 12](day12_171226/) · 2026-12-11 · Date functions + CASE WHEN + File reading + error handling · Redo on 2026-12-18
- [ ] **[SQL1](day12_111226/day12_sql.sql):** Used FORMAT(date, 'MMM YYYY'), which prints "Nov YYYY". *Rule:* FORMAT codes are case-sensitive: yyyy = year, MMM = month name, mm = minutes.
- [ ] **[SQL2](day12_111226/day12_sql.sql):** Needed a hint to reuse the Breaches alias in the same SELECT; ROUND missing its 2nd argument; int/int division before *100.0. *Rule:* Wrap in a subquery to reuse aliases; ROUND(x, 1); put 100.0 before the division.
- [ ] **[SQL2](day12_111226/day12_sql.sql):** Grouped by dispatch_id and dates, giving one row per dispatch, and the CASE wasn't wrapped in SUM. *Rule:* GROUP BY only the reporting level (region, sla_days); count flags with SUM(CASE ... THEN 1 ELSE 0 END).
- [ ] **[PY1](day12_111226/day12_python.ipynb):** New to try/except; attempt 1 used a bare except and needed the reference answer. *Rule:* Keep only the risky line in try and catch the named error (ValueError, FileNotFoundError).
- [ ] **[PY1](day12_111226/day12_python.ipynb):** Attempt 2 counted the blank line as bad ("".split(",") = ['']), had no FileNotFoundError handling and didn't round the totals. *Rule:* Strip, then if not line: continue before the try; wrap open() in try/except FileNotFoundError with return {}, 0; round each total once at return.

### [Day 13](day13_181226/) · 2026-12-17 · Window functions: running totals + CTE + pandas filter/select · Redo on 2026-12-24
- [ ] **[SQL1](day13_161226/day13_sql.sql):** Needed window function syntax explained before attempting. *Rule:* SUM(col) OVER (ORDER BY ...) = running total; add a unique column (id) to the ORDER BY inside OVER to break ties.
- [ ] **[SQL2](day13_161226/day13_sql.sql):** Needed CTE explained; used a window function with GROUP BY (error); 2 dp instead of 1. *Rule:* Group in a CTE, then apply window functions; PARTITION BY with ORDER BY = running total, PARTITION BY only = group total.
- [ ] **[SQL2](day13_161226/day13_sql.sql):** Unsure how to reuse an alias. *Rule:* An alias can't be reused in the same SELECT — repeat the expression or add another CTE step.
- [ ] **[PY1](day13_161226/day13_python.ipynb):** Needed the question clarified and pandas basics explained. *Rule:* df.loc[(cond1) & (cond2), [cols]] filters and selects in one step; .sort_values(col, ascending=False).

### [Day 14](day14_191226/) · 2026-12-19 · Subqueries + date functions + File reading + error handling · Redo on 2026-12-26
- [ ] **[SQL1](day14_191226/day14_sql.sql):** Used AVG() OVER(PARTITION BY) inside a scalar subquery → "returned more than 1 value". *Rule:* scalar subquery must return 1 row × 1 col; correlated WHERE + plain AVG() already gives the per-group value.
- [ ] **[SQL1](day14_191226/day14_sql.sql):** Wrote "NOV 2026" in double quotes. *Rule:* single quotes for text/dates; double quotes or [brackets] for names.
- [ ] **[SQL1](day14_191226/day14_sql.sql):** Filtered dates with FORMAT(close_date,'MMM yyyy') (needed hint). *Rule:* use a half-open range on the raw date: >= start AND < next period's start.
- [ ] **[PY1](day14_191226/day14_python.ipynb):** Error message used global bad_path instead of the path parameter. *Rule:* inside a function use only its parameters/locals, never test-cell globals.

### [Day 15](day15_221226/) · 2026-12-22 · CTEs + ROW_NUMBER() + Intro NumPy (vectorised ops, boolean masks) · Redo on 2026-12-29
- [ ] **[SQL1](day15_221226/day15_sql.sql):** Aliased the column total_part_cost instead of the asked total_cost; used SELECT * in the final query. *Rule:* Name columns exactly as asked and list them explicitly in the final SELECT.
- [ ] **[SQL2](day15_221226/day15_sql.sql):** Needed a hint on ROW_NUMBER(); added an unneeded GROUP BY/SUM and repeated region in the window ORDER BY; tie note didn't say what to change. *Rule:* Top-N per group = ROW_NUMBER() OVER (PARTITION BY grp ORDER BY val DESC) in a CTE, filter rn = 1 outside; window functions need no GROUP BY; use RANK()/DENSE_RANK() to keep ties.
- [ ] **[PY1](day15_221226/day15_python.ipynb):** Computed (costs + hours) * rate instead of costs + hours * rate; left two lines whose results were thrown away; needed hints on array conversion and masks. *Rule:* Check operator precedence against the business formula; array > number gives a boolean mask, mask.sum() counts and arr[mask] filters.
