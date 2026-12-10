/* ================================================================================================================================================================
   DAY 09 · 2026-12-08 (Tue) · Topic: CASE WHEN (with LEFT JOIN + aggregation)
   Tables:
     day09_dispatches (dispatch_id, region, part_id, dispatch_date, labor_cost, resolved_hours)
     day09_parts      (part_id, part_name, category, unit_cost)
   ================================================================================================================================================================ */
USE practice;
GO

/* ================================================================================================================================================================
   SQL1 (easy): From day09_dispatches, return dispatch_id, region, resolved_hours and a new column sla_status: 'Met' when resolved_hours is 24 or less, 'At
   risk' when it is 25 to 48, and 'Breached' when it is above 48. Sort by resolved_hours, highest first.
   Status: ✓ Correct after a hint (how to add a column with CASE) + 2 syntax fixes (=< → <=; missing left side after AND)
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — <syntax error becoz of and operator>
/*
select dispatch_id, region, resolved_hours,
case
when resolved_hours <= 24 then 'Met'
when resolved_hours >= 25 and <= 48 then 'At risk'
else 'Breached'
end as [sla_status] 
from [dbo].[day09_dispatches]
*/


-- ✓ FINAL
select dispatch_id, region, resolved_hours,
case
when resolved_hours <= 24 then 'Met'
when resolved_hours >= 25 and resolved_hours <= 48 then 'At risk'
else 'Breached'
end as [sla_status] 
from [dbo].[day09_dispatches]
order by resolved_hours desc

/*
RULES : Operators are <= and >= (never =<). Each side of AND/OR needs a full condition: col >= 25 AND col <= 48. CASE stops at the first true WHEN, so order the
        WHENs and test only the upper bound. Alias comes after END.
TIP   : SSMS runs the whole file if nothing is selected, so comment out failed attempts or highlight the query you want and press F5.
*/


/* ================================================================================================================================================================
   SQL2 (medium): Join day09_dispatches to day09_parts so that labor-only dispatches (no part) are kept. For each region return: dispatches (count), breached
   (number of dispatches with resolved_hours above 48, counted with CASE inside an aggregate), and total_cost = labor_cost + part unit_cost, where a dispatch
   with no part adds 0 part cost. Show only regions whose total_cost is above 200, highest total_cost first.
   Status: ✓ Correct. Built by testing intermediate queries and verifying output first; asked one concept question (what an "expression" is).
   ================================================================================================================================================================ */

-- ✓ FINAL
select a.region,count(dispatch_id) as dispatches,
sum(case when resolved_hours > 48 then 1 else 0 end) as breached,
isnull(sum(a.labor_cost),0) + isnull(sum(b.unit_cost),0) as total_cost
from [dbo].[day09_dispatches] a
left join [dbo].[day09_parts] b on a.part_id = b.part_id
group by a.region
having (isnull(sum(a.labor_cost),0) + isnull(sum(b.unit_cost),0)) > 200
order by total_cost desc

/*
RULES : LEFT JOIN gives NULL for unmatched rows, and col + NULL = NULL, so wrap the nullable side in ISNULL(col, 0) before adding. Count conditionally with
        SUM(CASE WHEN ... THEN 1 ELSE 0 END). HAVING can't use a SELECT alias in T-SQL, so repeat the expression.
TIP   : Prefer row-level SUM(a.labor_cost + ISNULL(b.unit_cost, 0)) over SUM(a) + SUM(b): one expression, and the intent (cost per dispatch) is clear.
*/

