/* ================================================================================================================================================================
   Day 14 · 2026-12-19 (Sat) · Topic: subqueries + date functions (correlated subquery, DATEDIFF, date-range filter)
   Table: day14_dispatches (dispatch_id, region, part_name, dispatch_date, close_date, part_cost)
   ================================================================================================================================================================ */
USE practice;
GO

/* ================================================================================================================================================================
   SQL1 (medium): Show dispatch_id, region, part_cost and days_to_close (whole days from dispatch_date to close_date, using DATEDIFF) for dispatches that
   were closed in November or December 2026 AND whose part_cost is greater than the average part_cost of their own region (average over all of that region's
   dispatches, open or closed). Sort by days_to_close, highest first. Use a subquery for the regional average.
   Status: ✓ Solved after 3 hints (window AVG in scalar subquery → plain AVG; double quotes → single quotes; FORMAT → half-open date range). Redo on 2026-12-26.
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — A scalar subquery (after = > <) must return 1 row x 1 column. Correlated WHERE (sub.region = main.region) + plain AVG() gives a per-region value; don't add OVER().
/*
select main.dispatch_id, main.region, main.part_cost, datediff(day,dispatch_date,close_date) as days_to_close
from [dbo].[day14_dispatches] main
where main.part_cost >
(select cast(avg(part_cost) over(partition by region)as decimal(10,2)) as reg_avg_cost FROM [dbo].[day14_dispatches] sub where sub.region = main.region)
*/

-- ✗ ATTEMPT 2 — 1. Double Quotes used "NOV 2026" 2. best option would be to use close_date >= '<first day>' AND close_date < '<first day of next period>',sicnce 
-- below format converts every row's date to text before comparing, which is slow and can't use an index
/*
select main.dispatch_id, main.region, main.part_cost, datediff(day,dispatch_date,close_date) as days_to_close,
(select avg(part_cost) FROM [dbo].[day14_dispatches] sub where sub.region = main.region) as region_avg
from [dbo].[day14_dispatches] main
where main.part_cost >
(select avg(part_cost) FROM [dbo].[day14_dispatches] sub where sub.region = main.region)
and format(main.close_date,'MMM yyyy') = "NOV 2026"
*/


-- ✓ FINAL
select main.dispatch_id, main.region, main.part_cost, datediff(day,dispatch_date,close_date) as days_to_close
from [dbo].[day14_dispatches] main
where main.part_cost >
(select avg(part_cost) FROM [dbo].[day14_dispatches] sub where sub.region = main.region)
and (main.close_date >= '2026-11-01' and main.close_date < '2027-01-01')
order by days_to_close desc



/*
RULES : A scalar subquery (after = > <) must return 1 row x 1 column. Correlated WHERE (sub.region = main.region) + plain AVG() gives a per-region value; don't add OVER().
        Text/date literals use single quotes; double quotes mean a column name in T-SQL. Date filter: close_date >= '2026-11-01' AND close_date < '2027-01-01'.
TIP   : Avoid FORMAT()/functions on a column in WHERE (slow, no index). NULL close_date drops out of any comparison automatically.
*/

