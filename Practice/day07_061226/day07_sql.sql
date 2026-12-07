/* ================================================================================================================================================================
   Day 07 · 2026-12-06 (Sun) · Week 1 wrap-up
   Topic: SQL joins + aggregation (LEFT JOIN, COUNT, SUM, ISNULL)  |  Python: functions with dicts and loops  |  + Week 1 recap quiz

   Tables:
     day07_engineers  (engineer_id, engineer_name, region, hire_date)
     day07_dispatches (dispatch_id, engineer_id, dispatch_date, part_name, part_cost, labor_cost)
   ================================================================================================================================================================ */
USE practice;
GO

/* ================================================================================================================================================================
   SQL1 (medium): For EVERY engineer in day07_engineers, including those with no dispatches, show engineer_name, region, the number of dispatches they
   handled (dispatch_count) and their total dispatch cost, where total cost = part_cost + labor_cost (total_cost). Engineers with no dispatches must show 0,
   not NULL, in both columns. Sort by total_cost, highest first; break ties by engineer_name A–Z.

   Status: ✓ Correct on attempt 1 — asked 2 clarifications (tie-break meaning, NULL vs 0); used COALESCE + COUNT(b.col). 
   Tip: also GROUP BY engineer_id.
   ================================================================================================================================================================ */

-- ✓ FINAL

select a.engineer_name, a.region, count(distinct b.dispatch_id) as dispatch_count, (coalesce(sum(b.part_cost),0)+ coalesce(sum(b.labor_cost),0)) as total_cost 
from [dbo].[day07_engineers]a
left join [dbo].[day07_dispatches] b on a.engineer_id = b.engineer_id
group by a.engineer_name, a.region
order by total_cost desc, a.engineer_name


/*
RULES : LEFT JOIN + aggregate → COUNT(right_table.col), never COUNT(*), so unmatched rows count 0; wrap SUM in COALESCE/ISNULL to turn NULL into 0.
TIP   : GROUP BY the key (engineer_id), then add display columns — names aren't unique. Tie-break = second column in ORDER BY with its own ASC/DESC.
*/

/* ================================================================================================================================================================
   RECAP QUIZ — Week 1 (answer from memory, no lookups)

   Q1: In one line each — what is the difference between WHERE and HAVING, and why can't you write WHERE COUNT(*) > 1?
   -- Answer: Both filter the data but the order of execution differs. HAVING allows to include calculated fields, aggregation while WHERE gets executed before select statement 

   Q1: partly right. The idea is right but too vague. The exact version:
       WHERE filters rows before GROUP BY.
       HAVING filters groups after GROUP BY.
       WHERE COUNT(*) > 1 fails because counts don't exist yet when WHERE runs. They're only calculated during grouping. The useful step to remember is GROUP BY, not SELECT.



   Q2: How many rows does day07_engineers INNER JOIN day07_dispatches ON engineer_id return? How many does day07_engineers LEFT JOIN day07_dispatches return?
   Name the row(s) that cause the difference.
   -- Answer: 4 rows for Inner join & 6 rows for Left Join

   Q2: wrong. You counted engineers, not rows. A join returns one row per match:
        INNER JOIN = 7 rows. Arjun has 2 dispatches, Karan 3, Rohit 1 and Meera 1.
        LEFT JOIN = 9 rows. That's the same 7 plus Fatima (E04) and Sneha (E06), who have no dispatches. Their dispatch columns come back as NULL.
        D708 (engineer E09) appears in neither result, because it has no match in the left table
    Rule: when one row on the left matches several rows on the right, a join multiplies rows. That's exactly why SQL1 needed GROUP BY.



   Q3: After a LEFT JOIN from day07_engineers to day07_dispatches, what happens to the unmatched engineers if you add WHERE d.part_cost > 5000? Give the fix.
   -- Answer: unmatched engineers will be removed with where condition

   Q3: half right. You're right that the unmatched engineers disappear: their part_cost is NULL, and NULL > 5000 isn't true. You didn't give the fix, though. Move the condition into the join 
       so it filters dispatches instead of engineers:
       LEFT JOIN day07_dispatches d ON e.engineer_id = d.engineer_id AND d.part_cost > 5000



   Q4 (Python): What do s[::-1], s[2:5] and s.split(',') return for s = 'SSD,Fan,Battery'? Which of str and list are mutable?
   -- Answer:s[::-1]=yrettaB,naF,DSS ; s[2:5]=D,F  split(',')= 'SSD' 'Fan' 'Battery'. Both Str and list are mutable

   Q4: mostly right, but one mistake to fix.
        s[::-1] and s[2:5] are correct. s[2:5] gives 'D,F'.
        split returns a list: ['SSD', 'Fan', 'Battery']. Write the brackets and quotes so it's clear it's a list.
        str is immutable and list is mutable. You can't do s[0] = 'X', but every string method returns a new string. This one is a common interview question.



   Q5 (Python): For costs = {'E01': 19700, 'E03': 7000}, what do costs['E09'] and costs.get('E09', 0) each do? When would you prefer each?
   -- Answer:both return the value for key"E09", however costs['E09'] will give error when key not found , while costs.get('E09', 0) return 0 when not found.For this query 
             i would prefer .get() since there is no key "E09"

   Q5: correct. To add some detail: costs['E09'] raises a KeyError. Use [] when the key must exist, so a missing key fails loudly as a bug. Use .get(key, default) when a missing 
       key is normal and expected, which is exactly the situation in PY1.

   

   /*
RULES : WHERE filters rows before GROUP BY; HAVING filters groups after it — aggregates don't exist yet at WHERE time.
        A join returns one row per MATCH, not per left-table row: 1 engineer × 3 dispatches = 3 rows. LEFT JOIN adds unmatched left rows with NULLs.
        Filtering the right table of a LEFT JOIN in WHERE turns it into an INNER JOIN — put that condition in the ON clause instead.
        str is immutable (methods return a new string); list is mutable. split() returns a list.
TIP   : Before aggregating, run the bare join with SELECT * and count the rows — it shows you exactly what GROUP BY will collapse.
*/
   ================================================================================================================================================================ */
