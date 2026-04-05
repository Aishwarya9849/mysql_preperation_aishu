SELECT *
FROM users
WHERE mail LIKE '%@leetcode.com'
  AND mail REGEXP '^[A-Za-z][A-Za-z0-9._-]*@leetcode\\.com';
  -- ============================================================
SELECT *
FROM users
WHERE mail REGEXP '^[A-Za-z][A-Za-z0-9._-]*@leetcode\\.com$';
--=================
but this wont work  : in leetcode it wont satify the testcases 
SELECT *
FROM users
WHERE name LIKE '%@leetcode.com'
  AND name REGEXP '^[A-Za-z][A-Za-z0-9._-]*@';

LeetCode test cases include such tricky inputs.

👉 Your query allows:

Multiple @
Extra garbage before final domain

👉 Which violates the problem rules.
   
  => Regex stops at '@' → incomplete validation ❌
  Your pattern expects:username@
  But actual data is:username@leetcode.com
REGEXP does NOT need to match the whole string
It only needs to match SOME PART (substring)
for example:
   abc@leetcode.com
   abc@   ← MATCH FOUND ✔
Regex engine says:
"I found a valid match → I'm done ✅"
leetcode.com ❌ (remaining part ignored)

--==================================
how it works: with and without @ in ^[A-Za-z][A-Za-z0-9._-]*@
  Without @ → regex ignores invalid chars after match ❌
With @ → forces full validation before domain ✔
for example: abc#@leetcode.com
Without @:
"I checked first 3 letters, I’m happy 😄"

With @:
"I must reach @, otherwise reject ❌"


IMPORTANT:
-- this is case insensitive by default
winston@leetcode.COM  ->accepted
SELECT *
FROM users
WHERE mail REGEXP '^[A-Za-z][A-Za-z0-9._-]*@leetcode\\.com$';
Solution:
use Binary, Collate 
BINARY forces case-sensitive comparison
compares byte by byte:
'a' ≠ 'A'
'com' ≠ 'COM'
1)SELECT *
  FROM users
  WHERE BINARY mail REGEXP '^[A-Za-z][A-Za-z0-9._-]*@leetcode\\.com$';
 2) SELECT *
  FROM users
  WHERE mail REGEXP '^[A-Za-z][A-Za-z0-9._-]*@leetcode\\.com$'
  COLLATE utf8mb4_bin; 

COLLATE controls how strings are compared and sorted
It defines:
Case sensitivity (A vs a)
Accent sensitivity (é vs e)
Sorting rules