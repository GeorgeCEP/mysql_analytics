-- Top 10 customers by total revenue
WITH customer_revenue AS (
  SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS customer_name,
    SUM(i.Total) AS total_revenue
  FROM Invoice i
  JOIN Customer c ON c.CustomerId = i.CustomerId
  GROUP BY c.CustomerId
)
SELECT
  customer_name,
  total_revenue,
  RANK() OVER (ORDER BY total_revenue DESC) AS rank_by_revenue
FROM customer_revenue
LIMIT 10;