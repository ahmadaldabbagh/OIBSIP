# Task 3 · SQL Injection on DVWA (Low Security)

**Track:** Cyber Security (Beginner Level)
**Intern:** Ahmad [Last Name]
**Tools:** DVWA (self-hosted on Kali via Apache + MariaDB), Firefox

## Objective
Demonstrate a classic SQL Injection vulnerability by exploiting the login form
of DVWA on its Low security setting, and document the attack with an
explanation of how it works and how to prevent it.

## Setup
1. Installed Apache, MariaDB, and PHP on Kali Linux
2. Cloned DVWA from GitHub into `/var/www/html/DVWA`
3. Configured `config.inc.php` with database credentials
4. Created the `dvwa` database and user in MariaDB
5. Ran DVWA's setup script to initialize the database
6. Logged in with default credentials (admin/password)
7. Set DVWA Security Level to **Low**

## What is SQL Injection?
SQL Injection occurs when user input is inserted directly into a SQL query
without proper sanitization or parameterization, allowing an attacker to alter
the query's logic or extract unintended data.

## Attack Summary
Two payloads were tested against the SQL Injection module (full details and
raw output in `sql_injection_notes.md`):

1. **`1' OR '1'='1`** — bypassed the intended single-ID lookup by making the
   WHERE clause always evaluate true
2. **`1' UNION SELECT user, password FROM users-- -`** — used UNION SELECT to
   extract all usernames and password hashes from the `users` table, a table
   never meant to be exposed by this form

## What Data Was Exposed
All 5 DVWA user accounts and their MD5 password hashes were successfully
extracted (see `sql_injection_notes.md` for the full table).

## How to Fix It
Replace direct string concatenation with **parameterized queries / prepared
statements**, so user input is always treated as data and never as executable
SQL. Example (PHP/mysqli) and further detail in `sql_injection_notes.md`.

## ⚠️ Ethics Note
This exploitation was performed exclusively against DVWA running locally on
my own Kali VM. SQL injection must never be attempted against real websites
or services without explicit written authorization.

## Files in this repo
- `README.md` — this file
- `sql_injection_notes.md` — payload log, extracted data, and remediation detail
- `screenshots/` — evidence of both successful injection payloads

## Demo Video
[Link to LinkedIn post]