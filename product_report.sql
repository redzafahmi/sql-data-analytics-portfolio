/*
==============================================================
Product Report
==============================================================
Purpose:
	- This report consolidates key product metrics and behaviors.alter
    
Highlights:
	1. Gathers essential fields such as product name, category, subcategory and cost.
    2. Segments products by revenue to identify High-Performers, Mid-Range or Low-Performers.
    3. Aggregates product-level metrics:
		- total orders
        - total sales
        - total quantity sold
        - total customers (unique)
        - lifespan (in months)
	4. Calculates valuable KPIs:
		- recency (months since last sale)
        - average order revenue 
        - average monthly revenue
==============================================================
*/
CREATE VIEW datawarehouseanalytics.report_products AS
WITH base_query AS (
	-- 1) Gathers essential fields
	SELECT 
		product_key,
        product_name,
        category,
        subcategory,
        cost
	FROM datawarehouseanalytics.dim_products
)
, product_aggregation AS (
	-- 3) Product aggregation
	SELECT
		bq.product_key,
		bq.product_name,
		bq.category,
		bq.subcategory,
		bq.cost,
		COUNT(DISTINCT fs.order_number) AS total_orders,
        ROUND(AVG(fs.sales_amount / NULLIF(fs.quantity,0)),1) AS avg_selling_price,
		SUM(fs.sales_amount) AS total_sales,
		SUM(fs.quantity) AS total_quantity_sold,
		COUNT(DISTINCT fs.customer_key) AS total_customers,
		MAX(fs.order_date) AS last_order_date,
		TIMESTAMPDIFF(MONTH, MAX(fs.order_date), CURRENT_DATE()) AS lifespan_month
	FROM datawarehouseanalytics.fact_sales AS fs
	LEFT JOIN base_query AS bq
	ON bq.product_key = fs.product_key
	GROUP BY bq.product_name, bq.product_key, bq.category, bq.subcategory, bq.cost
)

SELECT
	*,
    (total_sales - (cost * total_orders)) AS revenue,
    CASE WHEN (total_sales - (cost * total_orders)) > 50000 THEN 'High-Performers'
		 WHEN (total_sales - (cost * total_orders)) >= 10000 THEN 'Mid-Range'
         ELSE 'Low-Performers'
	END AS product_segment,
    -- average order revenue
    CASE WHEN total_sales = 0 THEN 0
		 ELSE FORMAT(((total_sales - (cost * total_orders)) / total_orders), 2)
	END AS avg_order_revenue,
    -- average monthly revenue
    CASE WHEN total_sales = 0 OR lifespan_month = 0 THEN total_sales
		 ELSE FORMAT(((total_sales - (cost * total_orders)) / lifespan_month), 2)
	END AS avg_monthly_revenue
FROM product_aggregation;

SELECT * FROM datawarehouseanalytics.dim_products;
SELECT * FROM datawarehouseanalytics.fact_sales;