-- Customer segmentation based on total spend
WITH customer_orders AS (
  SELECT
    CustomerId,
    COUNT(InvoiceId) AS total_orders,
    SUM(Total) AS total_spend
  FROM Invoice
  GROUP BY CustomerId
)
SELECT
  CustomerId,
  total_orders,
  total_spend,
  NTILE(4) OVER (ORDER BY total_spend DESC) AS spend_quartile
FROM customer_orders
ORDER BY total_spend DESC;