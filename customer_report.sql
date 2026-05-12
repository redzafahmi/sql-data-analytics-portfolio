/*
===============================================================
Customer Report
===============================================================
Purpose: 
	- This report consolidates key customer metrics and behaviors

Highlights:
	1. Gathers essential fields such as names, ages and transaction details.
    2. Segments customers into categories (VIP, Regular, New) and age groups.
    3. Aggregates customer-level metrics:
		- total orders
        - total sales
        - total quantity purchased
        - total products
        - lifespan (in months)
	4. Calculates valuable KPIs:
		- recency (months since last order)
        - average order values
        - average monthly spend
===============================================================
*/
CREATE VIEW datawarehouseanalytics.report_customers AS
WITH base_query AS (
-- 1) Base Query: Retrieves core columns from tables
SELECT
	dc.customer_key,
    dc.customer_number,
	CONCAT(dc.first_name, ' ', dc.last_name) AS customer_name,
    TIMESTAMPDIFF(YEAR, dc.birthdate, CURRENT_DATE()) AS age,
    fs.product_key,
    fs.order_number,
    fs.order_date,
    fs.sales_amount,
    fs.quantity
FROM datawarehouseanalytics.fact_sales AS fs
LEFT JOIN datawarehouseanalytics.dim_customers AS dc
ON dc.customer_key = fs.customer_key
WHERE order_date IS NOT NULL
)
, customer_aggregation AS (
-- 3) customer-level metric aggregation
SELECT 
	customer_key,
    customer_number,
    customer_name,
    age,
    COUNT(DISTINCT order_number) AS total_orders,
    SUM(sales_amount) AS total_sales,
    SUM(quantity) AS total_quantity_purchased,
    COUNT(DISTINCT product_key) AS total_products,
    MAX(order_date) AS last_order_date,
    TIMESTAMPDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan_month
FROM base_query
GROUP BY customer_key, customer_number, customer_name, age
)

-- 2) segments customer into categories (VIP, Regular, New) and age group
SELECT 
	customer_key,
    customer_number,
    customer_name,
    age,
    CASE WHEN age < 20 THEN 'Under 20'
		 WHEN age BETWEEN 20 AND 29 THEN '20-29'
         WHEN age BETWEEN 30 AND 39 THEN '30-39'
         WHEN age BETWEEN 40 AND 49 THEN '40-49'
         ELSE '50 and above'
	END AS age_group,
	CASE WHEN total_sales > 5000 AND lifespan_month >= 12 THEN 'VIP'
			 WHEN total_sales <= 5000 AND lifespan_month >= 12 THEN 'Regular'
			 ELSE 'New'
	END AS customer_segment,
    last_order_date,
    -- recency (months since last order)
    TIMESTAMPDIFF(MONTH, last_order_date, CURRENT_DATE()) AS recency,
    total_sales,
    total_orders,
    total_quantity_purchased,
    total_products,
    lifespan_month,
    -- Compute average order value
    CASE WHEN total_sales = 0 THEN 0
		 ELSE FORMAT((total_sales / total_orders),2)
	END AS avg_order_value,
    -- Compute average monthly spend
    CASE WHEN total_sales = 0 OR lifespan_month = 0 THEN total_sales
		 ELSE FORMAT((total_sales / lifespan_month),2)
	END AS avg_monthly_spend
FROM customer_aggregation;


SELECT * FROM datawarehouseanalytics.report_customers;
