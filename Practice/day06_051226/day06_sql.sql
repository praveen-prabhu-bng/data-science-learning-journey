/* ==========================================================================
   Day 06 · 2026-12-05 (Sat) · INNER/LEFT JOIN + aggregation
   Tables:
     day06_agents (agent_id, agent_name, region)
     day06_cases  (case_id, agent_id, open_date, resolution_hrs, csat)
   ========================================================================== */
USE practice;
GO

/* ===========================================================================================================================================
   SQL1 (medium): For every region, show the region, the number of agents,the number of cases, and the average resolution hours (2 decimals).
   Include regions whose agents have no cases (show 0 cases). Sort by number of cases, highest first, then region A-Z.
   Status: ✓ on attempt 2 — fixed after review (COUNT DISTINCT); looked up AVG + CAST
   =========================================================================================================================================== */

-- ✗ ATTEMPT 1 — COUNT(agent_id) counted joined rows , repeated the same agent twice → used DISTINCT".
/*

select a.region, count(a.agent_id) as [no_of_agents], count(b.case_id) as [no_of_cases],cast(avg(b.resolution_hrs)as decimal(10,2)) as[avg_resol_hours] from
[dbo].[day06_agents] a
left join [dbo].[day06_cases] b
on a.agent_id = b.agent_id
group by a.region
order by [no_of_cases] desc,a.region 

*/


-- ✓ FINAL
select a.region, count(distinct a.agent_id) as [no_of_agents], count(b.case_id) as [no_of_cases],cast(avg(b.resolution_hrs)as decimal(10,2)) as[avg_resol_hours] from
[dbo].[day06_agents] a
left join [dbo].[day06_cases] b
on a.agent_id = b.agent_id
group by a.region
order by [no_of_cases] desc,a.region 


/*
RULES :after a 1-to-many join, count the "one" side with COUNT(DISTINCT …); count the "many" side by its own column so unmatched rows show 0
*/
