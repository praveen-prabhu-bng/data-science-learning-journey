/* ================================================================================================================================================================
   Day 13 · 2026-12-16 (Wed) · Topic: window functions — running totals (SUM() OVER with ORDER BY / PARTITION BY) + CTE
   Table: day13_dispatches (dispatch_id, dispatch_date, region, part_category, dispatch_cost)
   ================================================================================================================================================================ */
USE practice;
GO

/* ================================================================================================================================================================
   SQL1 (easy): From day13_dispatches, list every dispatch with dispatch_id, dispatch_date, region, dispatch_cost and a running_cost column: the cumulative
   total of dispatch_cost across all rows, ordered by dispatch_date then dispatch_id (each row adds only its own cost). Sort the output the same way.
   Status: ✓ Solved (1 attempt) · needed hint: window function syntax explained before attempting · redo on 2026-12-24
   ================================================================================================================================================================ */
-- ✓ FINAL
select dispatch_id,dispatch_date, region, dispatch_cost, sum(dispatch_cost) over (order by dispatch_date,dispatch_id) as running_cost
from [dbo].[day13_dispatches]
order by dispatch_date,dispatch_id

/*
RULES : SUM(col) OVER (ORDER BY ...) = running total; the window keeps every row (unlike GROUP BY). The ORDER BY inside OVER sets the order the total adds up in;
        the outer ORDER BY only sorts the output.
TIP   : If the ORDER BY inside OVER has ties, the tied rows share one total (default RANGE frame), so add a unique column (e.g. id) to step row by row.
*/

/* ================================================================================================================================================================
   SQL2 (medium): Using a CTE, first get the total dispatch cost per region per dispatch_date. Then, for each region, show region, dispatch_date, day_cost,
   region_running_cost (cumulative within the region, by date) and pct_of_region (day_cost as a percentage of that region's overall total, rounded to 1
   decimal). Sort by region, then dispatch_date.
   Status: ✓ Solved (1 attempt + 1 GROUP BY error) · needed hints: CTE, GROUP BY vs window order, alias scope · minor: DECIMAL(10,2) instead of 1 dp · redo on 2026-12-24
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — <question asked for 1 decimal place,Redundant region inside OVER:>
/* 
with tab1 as (select region,dispatch_date,sum(dispatch_cost) as day_cost from [dbo].[day13_dispatches] group by dispatch_date,region)
select region,dispatch_date,day_cost, sum(day_cost) over (partition by region order by region, dispatch_date) as region_running_cost,
cast((100.0 * day_cost / sum(day_cost) over (partition by region))as decimal(10,2)) as pct_of_region
from tab1
order by region,dispatch_date
*/

-- ✓ FINAL
;with tab1 as (select region,dispatch_date,sum(dispatch_cost) as day_cost from [dbo].[day13_dispatches] group by dispatch_date,region)
select region,dispatch_date,day_cost, sum(day_cost) over (partition by region order by dispatch_date) as region_running_cost,
cast((100.0 * day_cost / sum(day_cost) over (partition by region))as decimal(10,1)) as pct_of_region -- partition by region else the region_running_cost will keep adding up the cost
from tab1
order by region,dispatch_date

/*
RULES : Group first in a CTE, then apply window functions to the grouped rows. GROUP BY runs before window functions, so after grouping a raw column can't be used inside OVER.
        SUM(x) OVER (PARTITION BY g ORDER BY d) = running total per group; SUM(x) OVER (PARTITION BY g) = the group's full total on every row.
        An alias can't be reused in the same SELECT (only ORDER BY sees it): repeat the expression or add another CTE.
TIP   : Use 100.0 * a / b so INT ÷ INT doesn't drop the decimals. Match the asked precision with CAST(... AS DECIMAL(p,1)). Don't repeat the partition column in the ORDER BY inside OVER.
*/
