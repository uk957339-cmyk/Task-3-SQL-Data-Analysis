DROP VIEW IF EXISTS paid_orders;
CREATE VIEW paid_orders AS
SELECT o.id, o.customer_id, o.ordered_on, SUM(i.qty*i.price_inr) AS total_inr
FROM orders o INNER JOIN items i ON i.order_id=o.id
WHERE o.status='Paid'
GROUP BY o.id, o.customer_id, o.ordered_on;

-- 1. Largest paid orders
SELECT p.id, c.name, p.ordered_on, p.total_inr
FROM paid_orders p INNER JOIN customers c ON c.id=p.customer_id
WHERE p.total_inr >= 1000
ORDER BY p.total_inr DESC, p.id;

-- 2. Monthly performance
SELECT substr(ordered_on,1,7) AS month, COUNT(*) AS orders,
       SUM(total_inr) AS sales_inr, ROUND(AVG(total_inr),2) AS avg_inr
FROM paid_orders GROUP BY month ORDER BY month;

-- 3. Repeat buyers
SELECT c.name, COUNT(*) AS purchases, SUM(p.total_inr) AS spend_inr
FROM customers c JOIN paid_orders p ON p.customer_id=c.id
GROUP BY c.id, c.name HAVING COUNT(*) >= 2
ORDER BY spend_inr DESC;

-- 4. Customers without paid orders
SELECT c.name, c.city
FROM customers c LEFT JOIN paid_orders p ON c.id=p.customer_id
WHERE p.id IS NULL ORDER BY c.name;

-- 5. Product revenue including unsold stock
SELECT s.product, COALESCE(SUM(a.amount),0) AS sales_inr
FROM (SELECT i.product_id, i.qty*i.price_inr AS amount
      FROM items i JOIN paid_orders p ON p.id=i.order_id) a
RIGHT JOIN products s ON s.id=a.product_id
GROUP BY s.id, s.product ORDER BY sales_inr DESC;

-- 6. Above-average orders
SELECT id, total_inr FROM paid_orders
WHERE total_inr > (SELECT AVG(total_inr) FROM paid_orders)
ORDER BY total_inr DESC, id;

-- 7. Revenue per registered user
SELECT SUM(total_inr) AS sales_inr, COUNT(*) AS paid_orders,
       ROUND(1.0*SUM(total_inr)/NULLIF((SELECT COUNT(*) FROM customers),0),2) AS arpu_inr
FROM paid_orders;

-- 8. Index lookup
CREATE INDEX IF NOT EXISTS idx_status_date ON orders(status, ordered_on);
EXPLAIN QUERY PLAN SELECT id FROM orders
WHERE status='Paid' AND ordered_on >= '2026-03-01' AND ordered_on < '2026-04-01';
