-- Top 10 prodotti per quantità venduta
SELECT product_name, SUM(quantity) AS total_sold
FROM sales
GROUP BY product_name
ORDER BY total_sold DESC
LIMIT 10;

-- Ricavi mensili
SELECT DATE_TRUNC('month', order_date) AS month, SUM(total_amount) AS revenue
FROM sales
GROUP BY month
ORDER BY month;
