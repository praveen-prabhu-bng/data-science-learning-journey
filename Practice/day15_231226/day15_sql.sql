/*
   Day 15 · 2026-12-23 (Wed) · Topic: CTEs + ROW_NUMBER() (window functions)
   Table: day15_dispatches (dispatch_id, region, technician, part_name, dispatch_date, part_cost, labor_hours)
*/
USE practice;
GO

/* ================================================================================================================================================================
   SQL1 (easy): Using a CTE, compute each region's total part_cost from day15_dispatches. From the CTE, return region and total_cost only for regions whose
   total exceeds 300, ordered by total_cost highest first.
   Status:✓ Correct on the first attempt. Minor note: the alias should be total_cost, as the question asked.
   ================================================================================================================================================================ */

-- ✓ FINAL
;with reg_cost as(select region, sum(part_cost) as total_cost from [dbo].[day15_dispatches] group by region)
select region,total_cost from reg_cost where total_cost > 300
order by total_cost desc

/*
RULES : A CTE lets you filter on an aggregate's alias in the outer WHERE (same job as HAVING, but readable and reusable). Start WITH with ; in T-SQL.
TIP   : Name columns exactly as asked and list them explicitly in the final SELECT instead of SELECT *.
*/


/* ================================================================================================================================================================
   SQL2 (medium): Using ROW_NUMBER() inside a CTE, return the single most expensive dispatch (by part_cost) in each region: dispatch_id, region, technician,
   part_name, part_cost. Order the result by region. Then, in a note, say what you would change if two dispatches in a region tied on part_cost and you wanted
   both returned.
   Status: correct output ✓ (after a hint), with unnecessary extra code
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — Drop the GROUP BY and SUM() - each dispatch_id is unique, so SUM(part_cost) just returns part_cost
-- 2. Remove region from the window's ORDER BY. Inside a partition, every row already has the same region, so sorting by it does nothing.
-- 3. Finish the tie note: say what you'd change. Swap ROW_NUMBER() for RANK() (or DENSE_RANK()) and keep = 1, and both tied rows come back.

/* 
;with max_reg_cost as (select dispatch_id, region, technician, part_name, sum(part_cost) as total_cost,row_number() over (partition by region order by region, part_cost desc) as reg_cost
from [dbo].[day15_dispatches] group by dispatch_id, region, technician, part_name,part_cost)
select dispatch_id, region, technician, part_name, total_cost from max_reg_cost
where reg_cost = 1
order by region 
*/

-- ✓ FINAL
;with max_reg_cost as (select dispatch_id, region, technician, part_name, part_cost ,row_number() over (partition by region order by part_cost desc) as reg_cost
from [dbo].[day15_dispatches] group by dispatch_id, region, technician, part_name,part_cost)
select dispatch_id, region, technician, part_name, part_cost from max_reg_cost
where reg_cost = 1
order by region 

/*
RULES : Top-N per group = ROW_NUMBER() OVER (PARTITION BY grp ORDER BY val DESC) in a CTE, then WHERE rn = 1 outside. Window functions keep every row — no GROUP BY needed.
TIP   : For ties use RANK() (1,1,3) or DENSE_RANK() (1,1,2) with = 1 to return all tied rows. Don't repeat the PARTITION BY column in the window's ORDER BY.
*/


