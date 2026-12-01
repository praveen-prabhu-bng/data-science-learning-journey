/*
  Day 02 | 2026-12-01 (Tue)
  Topic: Aggregates (COUNT / SUM / AVG), GROUP BY, HAVING
  Table: day02_dispatches
    dispatch_id, region, part_name, part_cost, labor_cost, dispatch_date, technician
*/
USE practice;
GO


/* ===========================================================================================================================================================================
   SQL1 (easy): Return ONE row showing: the total number of dispatches (total_dispatches), the total part cost across all dispatches (total_part_cost), and the average labor
   cost (avg_labor_cost). Use clear column aliases.
   Status: ✓ solved on attempt 1
   =========================================================================================================================================================================== */
/*
-- ✓ ATTEMPT 1 — correct, but 6 dp
select count([dispatch_id])as[total_dispatches],
sum([part_cost])as[total_part_cost],
avg([labor_cost])as[avg_labor_cost]  from [dbo].[day02_dispatches] */

-- Extra decimals: avg_labor_cost shows 6 decimal places because SQL Server widens the result of AVG on a DECIMAL(10,2) column.
--ROUND(...,2) rounds the value but still shows the trailing zeros.

-- ~ VARIANT: ROUND keeps trailing zeros => avg_labor_cost:53.750000
/*
select count([dispatch_id])as total_dispatches,
sum([part_cost])as total_part_cost,
round(avg([labor_cost]),2)as avg_labor_cost  from [dbo].[day02_dispatches]*/
-- For a cleaner report, wrap it as CAST(AVG(labor_cost) AS DECIMAL(10,2)).

-- ✓ FINAL
select count([dispatch_id])as total_dispatches,
sum([part_cost])as total_part_cost,
cast(avg([labor_cost]) as decimal(10,2))as avg_labor_cost  from [dbo].[day02_dispatches]

/*
RULES : AVG on DECIMAL widens to 6 dp → CAST(... AS DECIMAL(10,2)); ROUND keeps the zeros
TIP : you don't need the square brackets unless a name has spaces or is a reserved word. */

/* ===========================================================================================================================================================================
   SQL2 (medium): For each region, show region, number of dispatches (dispatch_count), total cost where total cost = part_cost + labor_cost (total_cost), and average
   part cost rounded to 2 decimals (avg_part_cost). Keep only regions whose total_cost is greater than 400. Sort by total_cost, highest first.
   Status: ✓ solved on attempt 3
   =========================================================================================================================================================================== */

-- ✗ ATTEMPT 1 — Invalid column name 'total_cost' (filtered in WHERE)
/*
select region, count([dispatch_id])as total_dispatches, (sum([part_cost])+sum([labor_cost]))as [total_cost] ,cast(avg([part_cost]) as decimal(10,2)) as avg_part_cost
from [dbo].[day02_dispatches] 
where [total_cost] > 400
group by region
order by [total_cost] desc */

-- Fix: remove the WHERE line and add a HAVING line after GROUP BY that repeats the expression.


-- ✗ ATTEMPT 2 — Invalid column name 'total_cost' (not using full expression under HAVING)
/*
select region, count([dispatch_id])as dispatch_count, (sum([part_cost])+sum([labor_cost]))as [total_cost] ,cast(avg([part_cost]) as decimal(10,2)) as avg_part_cost
from [dbo].[day02_dispatches] 
--where [total_cost] > 400
group by region
having [total_cost] > 400
order by [total_cost] desc */

--Fix : HAVING runs before SELECT, so the alias doesn't exist yet and you repeat the full expression. ORDER BY runs after SELECT, so the alias works there.


-- ✓ FINAL
select region, count([dispatch_id])as dispatch_count, (sum([part_cost])+sum([labor_cost]))as [total_cost] ,cast(avg([part_cost]) as decimal(10,2)) as avg_part_cost
from [dbo].[day02_dispatches] 
group by region
having (sum([part_cost])+sum([labor_cost])) > 400
order by [total_cost] desc

/*
RULE : In SQL the order of execution does not follow the order in which the code is written.
Using 1st Attempt as reference.. First FROM is executed, followed by WHERE(alias or aggregates dont work here), then GROUP BY followed by HAVING and now comes the SELECT statement ending with ORDER BY
So when you create calculated field with alias "total_cost" in select statement, it gets executed first in WHERE clause "where [total_cost] > 400" and since SELECT is yet to be executed, the compiler cant find the alias 
and throws error "Invalid column name". HAVING gets executed before SELECT, Hence use HAVING with the complete expression "(sum([part_cost])+sum([labor_cost])) > 400" instead of "WHERE [total_cost] > 400"

TIP : SUM(a) + SUM(b) vs SUM(a + b): these give the same answer here, but they differ when there are NULLs.If one row has a NULL labor_cost, a + b is NULL for that row, 
      so SUM(a + b) drops the whole row, while SUM(a) + SUM(b) still counts its part cost

      Some columns might have NULL values which messes up Calculated field like [total_cost] which is dependent on 2 different columns. In such case we can protect the calculation by replacing NULL with 0
Method 1 : ISNULL
example : ISNULL(SUM(part_cost), 0) + ISNULL(SUM(labor_cost), 0) AS total_cost   OR   SUM(ISNULL(part_cost, 0) + ISNULL(labor_cost, 0)) AS total_cost

Method 2 : COALESCE
example : COALESCE(SUM(part_cost), 0) + COALESCE(SUM(labor_cost), 0) AS total_cost  OR   SUM(COALESCE(part_cost, 0) + COALESCE(labor_cost, 0)) AS total_cost
*/
