-- Calculate the total sales per month and the running total of sales over time
SELECT
	order_date,
    total_sales,
    SUM(total_sales) OVER (ORDER BY order_date) AS running_total_sales
FROM (
	SELECT
		DATE_FORMAT(order_date, '%Y-%m') as order_date,
		SUM(sales_amount) AS total_sales
	FROM datawarehouseanalytics.fact_sales
	WHERE order_date IS NOT NULL
	GROUP BY DATE_FORMAT(order_date, '%Y-%m')
	ORDER BY DATE_FORMAT(order_date, '%Y-%m')
)t;