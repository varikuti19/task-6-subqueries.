# Task 6 — Subqueries & Nested Queries (Employees & Departments)

**Name:** <Your Name Here>

## Overview
This repository demonstrates use of scalar and correlated subqueries, subqueries in SELECT/WHERE/FROM, EXISTS, and IN. It is built using SQLite and includes example data, SQL scripts, and screenshots of query outputs.

This package intentionally does NOT include any external submission links — it's self-contained and ready to upload to GitHub.

## Objective
Show practical examples of nested queries and derived tables to filter and transform data using SQL.

## Tools used
- DB Browser for SQLite (GUI) or sqlite3 CLI (free, cross-platform)
- SQLite (database file provided)
- Python (used only to generate screenshots included in the repo; not required to run SQL)

## Files in this repo
- `sql/create_tables.sql` — creates `Departments` and `Employees` tables and inserts sample rows.
- `sql/subqueries.sql` — 10 practical subquery examples (scalar, correlated, EXISTS, derived tables).
- `customers_departments.db` — (SQLite DB) preloaded with the sample data.
- `dataset/` — CSV exports of sample data.
- `screenshots/` — PNG images showing query results (useful for quick verification).
- `solution.md` — concise answers to common interview questions on subqueries.
- `README.md` — this file.

## How to run (GUI)
1. Open **DB Browser for SQLite**.
2. File → Open Database → select `customers_departments.db` (or create a new DB and run `sql/create_tables.sql`).
3. Go to Execute SQL tab and open `sql/subqueries.sql`.
4. Run queries one-by-one and inspect results. Use the screenshots folder to compare expected outputs.

## How to run (CLI)
```bash
# create or recreate DB from SQL (runs create_tables.sql)
sqlite3 customers_departments.db < sql/create_tables.sql
# then run a sample query
sqlite3 customers_departments.db "SELECT name, salary FROM Employees WHERE salary > (SELECT AVG(salary) FROM Employees);"
```

## Notes & tips
- Scalar subqueries must return a single value; if they return multiple rows, the DB will error.
- Correlated subqueries can be expensive on large datasets; consider rewriting as JOINs or derived tables if performance becomes an issue.
- Replace `<Your Name Here>` with your actual name before uploading to GitHub.
- This README intentionally avoids external submission links and is focused on the task content.

## Suggested commit message
```
Task 6: Subqueries & Nested Queries — add SQL, DB, screenshots, and solutions
```

## License
MIT License — feel free to reuse these examples for learning.