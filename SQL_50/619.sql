SELECT MAX(num) AS num
FROM (
    SELECT num
    FROM mynumbers
    GROUP BY num
    HAVING COUNT(*) = 1
) t;
-- if no unique values :then inner query returns empty table then max(num)  returns NULL ✅
-- 👉 Aggregate functions like:
-- MAX, MIN, AVG
-- 👉 On empty input → return NULL
-- how inner and outer queries work:
-- Step 1: Build full result set  
-- Step 2: Apply MAX once on that set ✅
-- ==================================================
