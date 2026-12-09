/* ================================================================================================================================================================
   Day 08 · 2026-12-07 (Mon)
   Topic : Multi-table joins (3 tables, INNER + LEFT chains)
   Tables:
     day08_dispatches  (dispatch_id, case_id, part_id, tech_id, dispatch_date)
     day08_parts       (part_id, part_name, unit_cost)
     day08_technicians (tech_id, tech_name, region)
   ================================================================================================================================================================ */
USE practice;
GO


/* ================================================================================================================================================================
   SQL1 (easy): List every dispatch with dispatch_id, dispatch_date, part_name, unit_cost, tech_name and region by joining all three tables. Sort by
   dispatch_date (oldest first).
   Status: ✓ Solved on attempt 1 (used LEFT JOIN; INNER JOIN fits the question better, same 8 rows here)
   ================================================================================================================================================================ */

-- ✓ FINAL
select a.dispatch_id,a.dispatch_date,b.part_name,b.unit_cost,c.tech_name,c.region
from [dbo].[day08_dispatches]a
left join [dbo].[day08_parts] b on a.part_id=b.part_id
left join [dbo].[day08_technicians] c on a.tech_id = c.tech_id
order by a.dispatch_date 

/*
RULES : INNER JOIN keeps only rows that match in every table; LEFT JOIN keeps every row from the left table. When every key matches, both give the same rows, so pick the one that states 
        your intent.
TIP   : use aliases that mean something, like d, p and t instead of a, b and c. With three or more tables, p.unit_cost tells you which table a column comes from without scrolling up.
*/


/* ================================================================================================================================================================
   SQL2 (medium): Show total part cost per region (sum of unit_cost of parts dispatched by that region's technicians) along with the number of dispatches. Every
   region in day08_technicians must appear — a region with no dispatches shows 0 for both (not NULL). Sort by total cost, highest first.
   Status: ✓ Solved on attempt 3, with hints (Attempt 1: East missing, FROM dispatches. Attempt 2: "d.part_id could not be bound", wrong join order. Final: ISNULL for East's 0)
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — (East missing) 
/* 
select t.region,count(d.dispatch_id) as dispatch_count,sum(p.unit_cost) as total_cost
from [dbo].[day08_dispatches]d
left join [dbo].[day08_parts] p on d.part_id=p.part_id
left join [dbo].[day08_technicians] t on d.tech_id = t.tech_id
group by t.region
order by total_cost
*/

/* SQL builds joins in the order you write them, from top to bottom. When it reaches ON d.part_id = p.part_id, d hasn't been joined yet, so SQL doesn't know what d is.
Think about how the tables connect:
- technicians link to dispatches through tech_id
- dispatches link to parts through part_id
- parts and technicians share no column
So the joins have to follow that chain. Reorder your two joins and keep both as LEFT JOIN.
*/

-- ✗ ATTEMPT 2 — join order error
/*
select t.region,count(d.dispatch_id) as dispatch_count, sum(p.unit_cost) as total_cost
from [dbo].[day08_technicians] t
left join [dbo].[day08_parts] p on d.part_id=p.part_id
left join [dbo].[day08_dispatches]d on d.tech_id = t.tech_id
group by t.region
order by total_cost desc
*/

-- ✓ FINAL
select t.region,count(d.dispatch_id) as dispatch_count, isnull(sum(p.unit_cost),0) as total_cost
from [dbo].[day08_technicians] t
left join [dbo].[day08_dispatches]d on d.tech_id = t.tech_id
left join [dbo].[day08_parts] p on d.part_id=p.part_id
group by t.region
order by total_cost desc


/*
RULES : To keep rows with no matches, start FROM the table whose rows must all appear, then LEFT JOIN outward. Joins run top to bottom, so an ON clause can only use tables already joined; 
        follow the key chain (technicians → dispatches → parts).
TIP   : COUNT(column) skips NULLs and gives 0,but SUM gives NULL when there's nothing to add up.Use ISNULL(SUM(col),0).Avoid COUNT(*)after a LEFT JOIN,because it counts the empty row as 1.
*/

