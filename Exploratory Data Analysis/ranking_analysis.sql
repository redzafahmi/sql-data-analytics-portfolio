-- Which 5 products generate the highest revenue?
SELECT 
	dp.product_name AS product,
	SUM(fs.sales_amount) AS total_revenue
FROM datawarehouseanalytics.fact_sales AS fs
LEFT JOIN datawarehouseanalytics.dim_products AS dp
ON dp.product_key = fs.product_key
GROUP BY dp.product_name
ORDER BY total_revenue DESC
LIMIT 5;

-- What are the 5 worst-performing products in terms of sales?
SELECT 
	dp.product_name AS product,
	SUM(fs.sales_amount) AS total_revenue
FROM datawarehouseanalytics.fact_sales AS fs
LEFT JOIN datawarehouseanalytics.dim_products AS dp
ON dp.product_key = fs.product_key
GROUP BY dp.product_name
ORDER BY total_revenue 
LIMIT 5;

-- Find the top 10 customers who contributed the highest revenue
SELECT
	dc.customer_key,
    dc.first_name,
    dc.last_name,
    SUM(fs.sales_amount) AS total_revenue
FROM datawarehouseanalytics.fact_sales AS fs
LEFT JOIN datawarehouseanalytics.dim_customers AS dc
ON dc.customer_key = fs.customer_key
GROUP BY dc.customer_key, dc.first_name, dc.last_name
ORDER BY total_revenue DESC
LIMIT 10;