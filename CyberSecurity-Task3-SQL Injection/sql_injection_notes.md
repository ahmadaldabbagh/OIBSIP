# SQL Injection — Payload Log & Analysis

## Environment
- Target: DVWA (Damn Vulnerable Web Application), running locally on Kali Linux VM
- Security Level: Low
- URL: http://localhost/DVWA/vulnerabilities/sqli/

## Payload 1: Authentication/Filter Bypass
**Input:** `1' OR '1'='1`
**Result:** Returned data for User ID 1 (admin) without needing to know a valid ID.
**Why it worked:** The application builds its SQL query by directly concatenating
user input, likely as:
`SELECT first_name, last_name FROM users WHERE user_id = '$id'`
Injecting `1' OR '1'='1` turns this into:
`SELECT first_name, last_name FROM users WHERE user_id = '1' OR '1'='1'`
Since `'1'='1'` is always true, the WHERE clause matches every row regardless
of the actual user_id value.

## Payload 2: UNION-Based Data Extraction
**Input:** `1' UNION SELECT user, password FROM users-- -`
**Result:** Successfully extracted all 5 usernames and their password hashes
from the `users` table — a table never intended to be exposed by this form:

| Username | Password Hash (MD5) |
|----------|----------------------|
| admin | 5f4dcc3b5aa765d61d8327deb882cf99 |
| gordonb | e99a18c428cb38d5f260853678922e03 |
| 1337 | 8d3533d75ae2c3966d7e0d4fcc69216b |
| pablo | 0d107d09f5bbe40cade3de5c71e0e9b7 |
| smithy | 5f4dcc3b5aa765d61d8327deb882cf99 |

**Why it worked:** UNION SELECT combines results from a second, attacker-controlled
query with the original one, as long as the column count and types match. Since
the original query returns two text columns, `UNION SELECT user, password FROM users`
was appended seamlessly, exposing an entirely unrelated table.

## Root Cause
User input was concatenated directly into a raw SQL string instead of being
passed as a parameter. The database engine could not distinguish attacker-supplied
SQL syntax from the intended query structure.

## Fix: Parameterized Queries (Prepared Statements)
Example in PHP using mysqli prepared statements:
```php
$stmt = $mysqli->prepare("SELECT first_name, last_name FROM users WHERE user_id = ?");
$stmt->bind_param("i", $id);
$stmt->execute();
```
With this approach, user input is always treated as data, never as executable
SQL — even if someone submits `1' OR '1'='1`, it's matched literally against
the user_id column and returns no results.