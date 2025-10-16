-- Average customer spend by country using CTE + window function
WITH country_avg AS (
  SELECT
    BillingCountry AS country,
    AVG(Total) AS avg_spend
  FROM Invoice
  GROUP BY BillingCountry
)
SELECT
  country,
  avg_spend,
  ROUND(AVG(avg_spend) OVER (), 2) AS global_avg_spend,
  CASE
    WHEN avg_spend > AVG(avg_spend) OVER () THEN 'Above Average'
    ELSE 'Below Average'
  END AS performance
FROM country_avg
ORDER BY avg_spend DESC;