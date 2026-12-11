/* ================================================================================================================================================================
   Day 10 · 2026-12-09 (Wed) · SQL topic: Subqueries (WHERE IN / NOT IN, correlated)
   Tables:
     day10_parts      (part_id, part_name, category, unit_cost)
     day10_dispatches (dispatch_id, region, part_id, qty, dispatch_date, labor_cost)
   Run day10_setup.sql first.
   ================================================================================================================================================================ */
USE practice;
GO


/* ================================================================================================================================================================
   SQL1 (easy): List the part_id, part_name and unit_cost of parts that have never been dispatched. Use a subquery on day10_dispatches inside the WHERE
   clause (no JOIN). Sort by unit_cost, highest first.
   Status: ✓ Solved, attempt 1, after hint (clarified the ask + which dispatches column to use)
   ================================================================================================================================================================ */

-- ✓ FINAL

select part_id, part_name, unit_cost from [dbo].[day10_parts]
where part_id not in 
(select part_id from [dbo].[day10_dispatches])
order by unit_cost desc

/*
RULES : NOT IN (subquery) keeps rows whose value is absent from the list; the subquery must return exactly one column.
TIP   : If the subquery can return NULL, NOT IN returns zero rows (x <> NULL is UNKNOWN). Filter IS NOT NULL inside the subquery or use NOT EXISTS instead.
*/


/* ================================================================================================================================================================
   SQL2 (medium): For each dispatch, show dispatch_id, region, labor_cost and the average labor_cost of that dispatch's own region (column name
   region_avg_labor, rounded to 2 decimals). Return only dispatches whose labor_cost is above their own region's average. Use correlated subqueries (no GROUP
   BY in the outer query, no JOIN, no CTE). Sort by region.
   Status: ✓ Solved, attempt 3, after several hints (concept of correlated subquery)
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — <not familiar with subquery, still figuring out>
/*
select d2.region, cast(avg(labor_cost) as decimal(10,2)) as avg_region_cost from [dbo].[day10_dispatches]d2
group by region


select d.dispatch_id, d.region, d.labor_cost  from [dbo].[day10_dispatches] d
where d.labor_cost >
(select cast(avg(labor_cost) as decimal(10,2)) as avg_region_cost from [dbo].[day10_dispatches]d2
where d2.region =d.region)
*/


-- ✗ ATTEMPT 2 — < bare AVG(labor_cost) in outer SELECT → "not contained in aggregate or GROUP BY" error.
/*
select d.dispatch_id, d.region, d.labor_cost,avg(labor_cost) as region_avg_labor  from [dbo].[day10_dispatches] d
where d.labor_cost >
(select cast(avg(labor_cost) as decimal(10,2)) as avg_region_cost from [dbo].[day10_dispatches]d2
where d2.region =d.region)
order by d.region
*/


-- ✓ FINAL - Region_avg_labor is derived using the same data as main query and also within main query to compare and filter data
select d.dispatch_id, d.region, d.labor_cost,
(select cast(avg(labor_cost) as decimal(10,2)) as avg_region_cost from [dbo].[day10_dispatches]d2
where d2.region =d.region) as region_avg_labor  

from [dbo].[day10_dispatches] d
where d.labor_cost > -- A column alias from SELECT can't be used in WHERE, so repeating the same subquery here again.
(select cast(avg(labor_cost) as decimal(10,2)) as avg_region_cost from [dbo].[day10_dispatches]d2
where d2.region =d.region)
order by d.region

/*
RULES : A correlated subquery references the outer row (d2.region = d.region) and re-runs per outer row, returning one value each time. No GROUP BY needed —
        the correlation does the grouping. A column alias from SELECT can't be used in WHERE, so repeat the subquery there.
TIP   : Think of it as a function call per row: region_avg(d.region). Round only the displayed copy; compare against the unrounded value in WHERE.
*/

