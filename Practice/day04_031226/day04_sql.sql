/* ==========================================================================
   Day 04 · 2026-12-03 (Thu)
   Topic : INNER JOIN and LEFT JOIN
   Tables:
     day04_agents        (agent_id, agent_name, region, hire_date)
     day04_support_cases (case_id, agent_id, open_date, product,
                          hours_logged, status)
   ========================================================================== */
USE practice;
GO

/* ==========================================================================
   SQL1 (easy): List every support case that has an assigned agent.
   Show case_id, agent_name, region and product. Sort by region (A-Z),
   then case_id.
   Status:
   ========================================================================== */

-- ✓ FINAL
/* 
select a.[case_id],b.[agent_name],b.[region],a.[product] from [dbo].[day04_support_cases] a
LEFT JOIN [dbo].[day04_agents] b ON a.[agent_id] = b.[agent_id]
WHERE b.[agent_name] IS NOT NULL
order by b.[region],a.[case_id]

-- Observation : excluding agent_name which is NULL makes it look like a INNER JOIN function
*/


/* ==========================================================================
   SQL2 (medium): List ALL agents, and next to each one any OPEN case
   they own (case_id, product). Agents with no open case must still
   appear exactly once, with NULLs in the case columns.
   Sort by agent_name.
   Status:
   ========================================================================== */

-- ✗ ATTEMPT 1 — <all cases are shown including closed cases>
/* */
select a.agent_id ,a.agent_name, b.case_id, b.product from [dbo].[day04_agents]a 
left join [dbo].[day04_support_cases] b
on a.agent_id = b.agent_id
order by a.agent_name


-- ✓ FINAL
select a.agent_id ,a.agent_name, b.case_id, b.product from [dbo].[day04_agents]a 
left join [dbo].[day04_support_cases] b
on a.agent_id = b.agent_id and b.status = 'open'
order by a.agent_name

/*
RULES : ON vs WHERE
ON a.agent_id = b.agent_id and b.status = 'open' => ON checks if the case_id has the specific agent_id and the status is open,if there is no match LEFT JOIN keeps the agent anyway
and mark rest of the fields as blank, which was exacty what was expected
WHERE b.status = 'open' => WHERE command runs last after agent_ids are mapped(using ON), we have all the Open and Closed cases of all agents(LEFT JOIN), now when WHERE commands checks 
if a particular row is not "open" it deletes the row since it doesnt meet the condition.
Its a LEFT Join,hence left table columns stay and the right table column which dont match with agent_id or status will be marked as NULL

How to choose:
ON: use it when the question is "which rows from the other table should attach to each row I'm keeping?"
WHERE: use it when the question is "which rows do I want in the final result?"
*/
