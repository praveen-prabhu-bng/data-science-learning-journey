/* Day 01 · 2026-11-30
   Topic: SELECT / WHERE / ORDER BY
   Table: day01_dispatches (dispatch_id, region, part, agent, cost_usd, dispatch_date)
   Load data first: run day01_setup.sql
*/
USE practice;

-- SQL1 (easy): List dispatch_id, part and cost_usd for all APJ dispatches, most expensive first.
-- Status: ⚠️ fixed after review (missed the APJ filter on first try)
SELECT dispatch_id, part, cost_usd
FROM day01_dispatches
WHERE region = 'APJ'
ORDER BY cost_usd DESC;


-- SQL2 (medium): Return dispatches that are either Batteries or Keyboards, cost under $100,
-- and dispatched on or after 2026-11-05. Sort by dispatch_date (newest first), then cost_usd (lowest first).
-- Bonus: write the part filter two ways.
-- Status: ⚠️ fixed after review (forgot DESC on dispatch_date); bonus done with OR
SELECT *
FROM day01_dispatches
WHERE (part = 'Battery' OR part = 'Keyboard')
  AND cost_usd < 100
  AND dispatch_date >= '2026-11-05'
ORDER BY dispatch_date DESC, cost_usd;

