/* 
Segment products into cost ranges and 
count how many products fall into each segment
*/
SELECT 
	cost_range,
    COUNT(*) as number_of_products
FROM (
SELECT 
	product_key,
    product_name,
    cost,
    -- Segment products into cost ranges 
    CASE WHEN cost < 100 THEN 'Below 100'
		 WHEN cost BETWEEN 100 AND 500 THEN '100-500'
         WHEN cost BETWEEN 500 AND 1000 THEN '500-1000'
         ELSE 'Above 1000' 
	END cost_range
FROM datawarehouseanalytics.dim_products
)t
GROUP BY cost_range
ORDER BY COUNT(*) DESC;



/*
Group customers into three segments based on their spending behavior:
	- VIP: customers with at least 12 months of history and spending more than $5,000
    - Regular: customers with at least 12 months of history and spending $5,000 or less
    - New: Customers with a lifespan less than 12 months
And find the total number of customrs by each group
*/

WITH total_spending AS (
SELECT
	dc.customer_key,
    dc.first_name,
    dc.last_name,
    SUM(fs.sales_amount) AS total_spending,
    MIN(fs.order_date) AS earliest_order_date,
	MAX(fs.order_date) AS latest_order_date,
	TIMESTAMPDIFF(MONTH, MIN(fs.order_date), MAX(fs.order_date)) AS number_of_months
FROM datawarehouseanalytics.fact_sales AS fs
LEFT JOIN datawarehouseanalytics.dim_customers AS dc
ON fs.customer_key = dc.customer_key
GROUP BY dc.customer_key, dc.first_name, dc.last_name
)
, grouping_customer AS (
	-- Group customers into three segments (VIP, Regular, New)
	SELECT 
		customer_key,
        first_name,
        last_name,
        total_spending,
        number_of_months,
		CASE WHEN total_spending > 5000 AND number_of_months >= 12 THEN 'VIP'
			 WHEN total_spending <= 5000 AND number_of_months >= 12 THEN 'Regular'
			 ELSE 'New'
		END group_customer
	FROM total_spending 
)
-- Main Query
-- find the total number of customrs by each group
SELECT 
	group_customer,
    COUNT(customer_key) AS total_number_of_customer_by_group
FROM grouping_customer
GROUP BY group_customer
ORDER BY COUNT(customer_key) DESC;