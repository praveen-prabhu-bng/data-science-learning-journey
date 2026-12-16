/* ================================================================================================================================================================
   Day 12 · 2026-12-11 (Fri) · Date functions + CASE WHEN (with join)
   Tables:
     day12_dispatches  (dispatch_id, case_id, region, part, dispatch_date, delivered_date, cost)
     day12_sla_targets (region, sla_days)
   ================================================================================================================================================================ */
USE practice;
GO

/* ================================================================================================================================================================
   SQL1 (easy): For delivered dispatches only, show dispatch_id, region, part, days_to_deliver (days between dispatch_date and delivered_date) and
   dispatch_month formatted like 'Nov 2026'. Sort by days_to_deliver descending, then dispatch_id.
   Status: ✓ Solved on attempt 2 (FORMAT case fix) — redo 2026-12-18
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — <used wrong format for format(YYYY) instead of "yyyy">
/*

select dispatch_id,region,part,datediff(day,dispatch_date,delivered_date)as days_to_deliver,format(dispatch_date,'MMM YYYY')as dispatch_month
from [dbo].[day12_dispatches]
where delivered_date is not null
order by days_to_deliver desc, dispatch_id
*/

-- ✓ FINAL

select dispatch_id,region,part,datediff(day,dispatch_date,delivered_date)as days_to_deliver,format(dispatch_date,'MMM yyyy')as dispatch_month
from [dbo].[day12_dispatches]
where delivered_date is not null
order by days_to_deliver desc, dispatch_id

/*
RULES : FORMAT() codes are case-sensitive: yyyy = year, MM = month number, mm = minutes, MMM = 'Nov', dd = day. Uppercase YYYY/DD print as literal text.
TIP   : Always check one row of FORMAT output by eye; the query runs without error even when the pattern is wrong.
*/

/* ================================================================================================================================================================
   SQL2 (medium): Join day12_dispatches to day12_sla_targets. Treat today as '2026-12-11' (use this fixed date, not GETDATE(), so the output is
   reproducible). A dispatch breaches SLA if it took more than sla_days to deliver, or if it is still undelivered and more than sla_days have passed since
   dispatch_date. Per region, show region, sla_days, total_dispatches, breaches and breach_pct (rounded to 1 decimal). Sort by breach_pct descending.
   Status: ✓ Solved on attempt 2 (after hint) — redo 2026-12-18
   ================================================================================================================================================================ */

-- ✗ ATTEMPT 1 — <grouping not done properly, all 8 rows visible>
/*
select region, sla_days, total_dispatches, Breaches,cast(Breaches*100.0/total_dispatches as decimal(10,1)) as breach_pct
from 
(select a.region, b.sla_days,count(a.dispatch_id) as total_dispatches,
case when (datediff(day,a.dispatch_date,isnull(a.delivered_date,'2026-12-11'))) > b.sla_days then 1 else 0 end as Breaches
from [dbo].[day12_dispatches] a
left join [dbo].[day12_sla_targets] b on a.region = b.region
group by a.region, b.sla_days,a.dispatch_date,a.delivered_date,a.dispatch_id) as sub --- instead of adding date cols in group by, use sum (case when ...)
order by breach_pct desc

Rule: when you get "must be in GROUP BY or an aggregate", first ask what level each output row should be at. If the column is below that level (dispatch-level dates in a region report), 
aggregate it. Add it to GROUP BY only if you really want a row for each value.

 */

-- ✓ FINAL
select region, sla_days, total_dispatches, Breaches,cast(Breaches*100.0/total_dispatches as decimal(10,1)) as breach_pct
from 
(select a.region, b.sla_days,count(a.dispatch_id) as total_dispatches,
sum(case when (datediff(day,a.dispatch_date,isnull(a.delivered_date,'2026-12-11'))) > b.sla_days then 1 else 0 end) as Breaches
from [dbo].[day12_dispatches] a
left join [dbo].[day12_sla_targets] b on a.region = b.region
group by a.region, b.sla_days) as sub
order by breach_pct desc, region

/*
Why 100.0 and not 100
In SQL Server, the result of a calculation has the same type as its inputs. INT with INT gives INT, and integer division throws away the remainder:
1 * 100 / 2 = 100 / 2 = 50 (works here only by luck)
1 * 100 / 3 = 100 / 3 = 33, not 33.3
1 / 2 * 100 = 0 * 100 = 0
100.0 is a decimal, so Breaches * 100.0 becomes a decimal before the division. The division then keeps its fraction (33.333...), and CAST(... AS DECIMAL(10,1)) turns that into 33.3.

/*
RULES : GROUP BY sets the level of each output row; list only the columns that define it. Columns below that level must be aggregated: count flags with
        SUM(CASE WHEN ... THEN 1 ELSE 0 END). A SELECT alias can't be reused in the same SELECT; wrap the query in a subquery and use it in the outer SELECT.
        int / int truncates (1/2 = 0); multiply by 100.0 before dividing so the result is decimal. ROUND needs 2 arguments: ROUND(x, 1). if any side of a division is a decimal, 
        the result is a decimal. Make sure one is before you divide, either with * 100.0 or with CAST(x AS DECIMAL(10,2)).
TIP   : ISNULL(end_date, cutoff) folds "delivered late" and "still open and overdue" into one DATEDIFF. On a "must be in GROUP BY" error, ask what level the
        output row is at before adding columns to GROUP BY. CAST(x AS DECIMAL(10,1)) rounds and shows clean output; no ROUND needed.
*/
