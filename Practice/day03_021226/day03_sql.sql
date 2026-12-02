/* ==========================================================================
   Day 03 · 2026-12-02 (Wed)
   Topic : INNER JOIN and LEFT JOIN
   Tables:
     day03_agents        (agent_id, agent_name, region, hire_date)
     day03_support_cases (case_id, agent_id, open_date, product, priority,
                          resolution_hours)
   ========================================================================== */
USE practice;
GO

/* ==========================================================================
   SQL1 (easy): List case_id, open_date, agent_name, region and product for
      every case that has an agent assigned. Use an INNER JOIN between
      day03_support_cases and day03_agents (use table aliases). Order by
      open_date.
   Status:solved on attempt 1
   ========================================================================== */
-- ✓ FINAL
select s.[case_id],s.[open_date],a.[agent_name],a.[region],s.[product] from [dbo].[day03_support_cases] s 
inner join [dbo].[day03_agents] a
on s.[agent_id] = a.[agent_id]
order by s.[open_date]

/*
RULES :Inner joins keep only the rows which match in both tables, only the common primary key data is fetched and published
TIP   :type column names by hand for recall in interviews
*/


/* ==========================================================================
   SQL2 (medium): List EVERY agent (agent_name, region) together with the
      case_id of any P1 case they handled. Agents with no P1 case must still
      appear, with NULL in case_id. Order by agent_name. Use a LEFT JOIN and
      think carefully about where the P1 filter goes.
   Status:solved on attempt 2
   ========================================================================== */

-- ✗ ATTEMPT 1 — wrong table on the left 
/*
select s.[case_id],a.[agent_name],a.[region],s.[priority] from [practice].[dbo].[day03_support_cases] s 
left join [practice].[dbo].[day03_agents] a
on s.[agent_id] = a.[agent_id]
and s.[priority] = 'P1'
order by a.[agent_name]

*/

-- ✓ FINAL - noticed the ask "with NULL in case_id"(without the match) hence flipped the tables for the left join
select a.[agent_name],a.[region],s.[case_id] from [practice].[dbo].[day03_agents] a
left join [practice].[dbo].[day03_support_cases] s 
on a.[agent_id] =  s.[agent_id]
and s.[priority] = 'P1'
order by a.[agent_name]

/*
RULES : 1.The table on the left decides which rows are guranteed to appear:"list every agent" was a clue that agents go on the left, also "with NULL in case_id" confirmed cases go on right
        2.A condition in ON never removes rows from the left table. It only decides what gets matched to them.
*/


