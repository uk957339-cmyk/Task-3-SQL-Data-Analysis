# SQL interview questions

### 1. How do WHERE and HAVING differ?
WHERE filters rows before grouping. HAVING filters groups after aggregation. For example, filter paid orders with WHERE, then keep repeat buyers with HAVING COUNT(*) >= 2.

### 2. What are the main joins?
INNER keeps matches. LEFT and RIGHT also retain unmatched rows from the named side, filling missing columns with NULL. FULL OUTER keeps unmatched rows from both sides. CROSS returns every possible pair. A self-join pairs a table with another alias of itself.

### 3. How do you calculate average revenue per user?
Divide revenue for the period by the number of distinct users in the chosen population. Here all six registered customers count, including nonbuyers. Query 7 uses decimal division and NULLIF to handle a zero denominator. Dividing by the four paying customers instead gives ₹2,120 per paying user.

### 4. What is a subquery?
A query nested inside another statement. Query 6 computes the average paid order value in a subquery and compares each order with that threshold. A correlated subquery references a row from the outer query.

### 5. How do you optimize a query?
Inspect its execution plan, reduce unnecessary rows and columns, and index frequent filters and joins. Query 8 puts the equality column first and the range column second. Compare timings on representative data and consider the added storage and write cost.

### 6. What is a view?
A named query that can be read like a table. SQLite evaluates a regular view from its underlying tables. The paid_orders view centralizes the payment filter and order totals.

### 7. How do you handle NULL?
Use IS NULL or IS NOT NULL for missing values. COUNT(*) counts rows while COUNT(column) ignores NULL. AVG also skips NULL. Use COALESCE only when a replacement has a clear meaning, such as zero sales for an unsold product.
