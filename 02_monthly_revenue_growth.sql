-- Monthly revenue growth using window functions
SELECT
  DATE_FORMAT(InvoiceDate, '%Y-%m') AS month,
  SUM(Total) AS monthly_revenue,
  LAG(SUM(Total)) OVER (ORDER BY DATE_FORMAT(InvoiceDate, '%Y-%m')) AS prev_month_revenue,
  ROUND(
    (SUM(Total) - LAG(SUM(Total)) OVER (ORDER BY DATE_FORMAT(InvoiceDate, '%Y-%m'))) /
    LAG(SUM(Total)) OVER (ORDER BY DATE_FORMAT(InvoiceDate, '%Y-%m')) * 100, 2
  ) AS revenue_growth_pct
FROM Invoice
GROUP BY month
ORDER BY month;