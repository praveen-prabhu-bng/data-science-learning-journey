/* ================================================================================================================================================================
   Day 11 · 2026-12-10 (Thu) · Topic: Date functions (DATEDIFF, FORMAT, ISNULL with dates) + CASE
   Table: day11_dispatches (dispatch_id, region, part_name, open_date, close_date, cost)
   ================================================================================================================================================================ */
USE practice;
GO

/* ================================================================================================================================================================
   SQL1 (easy): From day11_dispatches, return dispatch_id, region, open_date, close_date, days_to_close (calendar days from open_date to close_date) and
   open_month shown as text like 'Nov 2026'. Include only closed dispatches. Sort by days_to_close, highest first.
   Status: ✓ after hint — 2 attempts (needed FORMAT hint; missing space in 'MMM yyyy')
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — <error / what went wrong>
/*
SELECT [dispatch_id],[region],[open_date],[close_date],DATEDIFF(day,[open_date],[close_date])as[days_to_close]
  FROM [practice].[dbo].[day11_dispatches]
  where [close_date] is not null
  order by [days_to_close] desc 
*/

-- ✓ FINAL
SELECT [dispatch_id],[region],[open_date],[close_date],DATEDIFF(day,[open_date],[close_date])as[days_to_close],FORMAT(open_date,'MMM yyyy') as [open_month]
  FROM [practice].[dbo].[day11_dispatches]
  where [close_date] is not null
  order by [days_to_close] desc


/*
RULES : FORMAT(date, 'MMM yyyy') gives 'Nov 2026'. Pattern letters are case-sensitive: MM/MMM = month, mm = minutes. An alias can be used in ORDER BY, but not in WHERE.
TIP   : Add a tiebreaker column to ORDER BY (e.g. dispatch_id) when the sort key has ties, so results are deterministic.
*/

/* ================================================================================================================================================================
   SQL2 (medium): The SLA is 5 days. A dispatch's age is the days from open_date to close_date, or to 2026-12-10 if it is still open (close_date is NULL); use
   that fixed date, not GETDATE(), so the answer stays stable. For each region, return the number of dispatches whose age is more than 5 days, and the total
   cost of those breached dispatches. Show only regions with at least one breach, highest breach count first.
   Status: ✓ after hints — 2 attempts (filter on a calculated value in WHERE; group by region only)
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — <error / what went wrong>
/*
select region, count(dispatch_id) as dispatches,sum(cost) as total_cost,
case
when close_date is null then datediff(day,open_date,'2026-12-10')
else datediff(day,open_date,close_date) end as  SLA

from 
[dbo].[day11_dispatches]
group by region,open_date,close_date
*/

-- ✓ FINAL
select region, count(dispatch_id) as dispatches,sum(cost) as total_cost
from [dbo].[day11_dispatches]
where (case
when close_date is null then datediff(day,open_date,'2026-12-10')
else datediff(day,open_date,close_date) end)>5
group by region
order by dispatches desc



/* Another method using Subquery and ISNULL to replace end_date with '2026-12-10' if its null

SELECT region, COUNT(*) AS breaches, SUM(cost) AS total_cost
FROM (SELECT region, cost, DATEDIFF(day, open_date, ISNULL(close_date, '2026-12-10')) AS age
      FROM day11_dispatches) AS d
WHERE age > 5
GROUP BY region
ORDER BY breaches DESC, region;
*/

/*
RULES : CASE is an expression, not a clause, so it can be used anywhere a value is allowed: SELECT, WHERE, ORDER BY, GROUP BY, inside aggregates, HAVING. Logical order:
        FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY, so a SELECT alias can't be used in WHERE, but the full expression can be repeated there.
TIP   : To avoid repeating an expression, calculate it once in a subquery (derived table) or a CTE, then filter and sort on its alias in the outer query.
        ISNULL(close_date, '2026-12-10') replaces the CASE for "use this date if NULL".
*/

