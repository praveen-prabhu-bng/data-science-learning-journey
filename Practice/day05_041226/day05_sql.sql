/* ==========================================================================
   Day 05 · 2026-12-04 (Fri)
   Topic : INNER/LEFT JOIN + aggregation (GROUP BY, HAVING)
   Tables:
     day05_technicians (tech_id, tech_name, region, hire_date)
     day05_dispatches  (dispatch_id, tech_id, dispatch_date, part_name,
                        part_cost, labor_hrs)
   ========================================================================== */
USE practice;
GO

/* ================================================================================================================================================================
   SQL1 (easy): For each region, show the number of dispatches and the total part cost. Only include regions that had at least one dispatch. Sort by total part
   cost, highest first.
   Status:2 attempts with 2 hints
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — <invalid...not contained as aggregate fn or groupby clause, also only single row is required by region ,instead we got all 8 rows >
/* 

select a.region, count(*) as [dispatch_count], b.part_cost from [dbo].[day05_technicians] a
inner join [dbo].[day05_dispatches] b on a.tech_id = b.tech_id 
group by a.region
order by [total_part_cost] desc

*/

-- ✓ FINAL
select a.region, count(b.dispatch_id) as [dispatch_count], sum(b.part_cost) as [total_part_cost] from [dbo].[day05_technicians] a
inner join [dbo].[day05_dispatches] b on a.tech_id = b.tech_id 
group by a.region
order by [total_part_cost] desc

/*
RULES : 1. With GROUP BY, every SELECT column must be in GROUP BY or inside an aggregate (COUNT/SUM/AVG...). Error 8120 = this rule broken.
        2. Don't add a column to GROUP BY just to silence the error - it changes what one row means. Ask "what is one output row?" first.    
        3. Logical order: FROM/JOIN(ON) -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY. So ON/WHERE can't use aggregates or
           aliases; aggregate filters go in HAVING; only ORDER BY can use a SELECT alias.
        4. INNER JOIN keeps only matching rows, so "at least one" needs no extra filter.
TIP   : COUNT(*) counts rows; COUNT(col) skips NULLs - matters with LEFT JOIN.
*/

/* =====================================================================================================================================================================================
   SQL2 (medium): List every technician (tech_name, region) with their number of dispatches and total labor hours. Technicians with no dispatches must appear with 0 for both columns, 
   not NULL. Show only technicians with fewer than 2 dispatches. Sort by dispatch count, then tech_name.
   Status:2 attempts with 1 lookup
   =====================================================================================================================================================================================  */

-- ✗ ATTEMPT 1 — (looked up NULL→0)
/*
select a.tech_name, a.region, count(b.dispatch_id)as[Total_dispatches],sum(b.labor_hrs) as[total_labor_hours]
from [dbo].[day05_technicians] a
left join [dbo].[day05_dispatches] b
on a.tech_id = b.tech_id 
group by a.tech_name, a.region
having count(b.dispatch_id) <2
order by [Total_dispatches], a.tech_name */

-- ✓ FINAL
select a.tech_name, a.region, count(b.dispatch_id)as[Total_dispatches],isnull(sum(b.labor_hrs),0) as[total_labor_hours]
from [dbo].[day05_technicians] a
left join [dbo].[day05_dispatches] b
on a.tech_id = b.tech_id 
group by a.tech_id,a.tech_name,a.region --using tech_id to avoid grouping by duplicate names
having count(b.dispatch_id) <2
order by [Total_dispatches], a.tech_name


/*
RULES : 1. LEFT JOIN keeps every left-table row; unmatched right-table columns become NULL.
        2. COUNT(right_table.key) -> 0 for no match; COUNT(*) -> 1 (wrong, counts the NULL row).
        3. SUM/AVG/MIN/MAX over no match -> NULL. Wrap: COALESCE(SUM(col), 0)  [looked this up - redo from memory].
        4. Group by the primary key (tech_id), not only the name - duplicate names would merge.

TIP   : 1. count(*) would have counted null as dispatch for Vikram Das, using sum(dispatch_id) was the right call.
2. With a LEFT JOIN, any aggregate other than COUNT returns NULL for unmatched rows, so wrap it in COALESCE(..., 0), or ISNULL in T-SQL. Use COALESCE by default, since it works everywhere.
*/


