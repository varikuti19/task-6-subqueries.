# Task 6 — Subqueries & Nested Queries (Interview Answers)

1. **What is a subquery?**  
   A subquery is a query nested inside another SQL statement (SELECT, INSERT, UPDATE, or DELETE), often used to provide values to the outer query.

2. **Difference between subquery and join?**  
   Joins combine rows from multiple tables horizontally in the same result set. Subqueries compute values (single value or table) that the outer query uses; they can sometimes be replaced by joins but serve different logical roles.

3. **What is a correlated subquery?**  
   A correlated subquery references columns from the outer query and is re-evaluated for each row of the outer query.

4. **Can subqueries return multiple rows?**  
   Yes. Subqueries can return multiple rows (used with IN, EXISTS, JOINs). Scalar subqueries must return a single value.

5. **How does EXISTS work?**  
   EXISTS returns TRUE if the subquery returns at least one row. It is often used to test existence efficiently.

6. **How is performance affected by subqueries?**  
   Correlated subqueries can be slow because they may run per outer row. Use indexes, rewrite as JOINs or derived tables when necessary to improve performance.

7. **What is a scalar subquery?**  
   A scalar subquery returns exactly one value (one row, one column) and can be used in SELECT or WHERE clauses like a constant.

8. **Where can we use subqueries?**  
   In SELECT lists, WHERE clauses, FROM clauses (derived tables), and HAVING clauses.

9. **Can a subquery be in FROM clause?**  
   Yes — it's called a derived table. It behaves like a temporary table for the outer query.

10. **What is a derived table?**  
   A derived table is the result of a subquery in the FROM clause; it provides a temporary named result set which the outer query can use.