/*
To explore measure in our table:
	- Find the total sales (done)
	- Find how many items are sold (done)
	- Find the average selling price (done)
	- Find the total number of orders (done)
	- Find the total number of products (done)
	- Find the total number of customers (done)
	- Find the total number of customers that has placed an order (done)
*/
SELECT 
	SUM(sales_amount) AS total_sales,
    SUM(quantity) AS total_items_sold,
    FORMAT(AVG(price), 2) AS avg_selling_price,
    COUNT(DISTINCT order_number) AS total_number_of_orders,
	(SELECT COUNT(*) FROM datawarehouseanalytics.dim_products) AS total_number_of_products,
    (SELECT COUNT(*) FROM datawarehouseanalytics.dim_customers) AS total_number_of_customers,
    (SELECT COUNT(DISTINCT customer_key) FROM datawarehouseanalytics.fact_sales) AS total_number_of_customers_that_order
FROM datawarehouseanalytics.fact_sales ;

-- Generate a report that shows all key metrics of the business
SELECT 'Total Sales' AS measure_name, SUM(sales_amount) AS measure_value FROM datawarehouseanalytics.fact_sales
UNION ALL
SELECT 'Total Quantity' AS measure_name, SUM(quantity) AS measure_value FROM datawarehouseanalytics.fact_sales
UNION ALL
SELECT 'Average Price' AS measure_name, FORMAT(AVG(price), 0) AS measure_value FROM datawarehouseanalytics.fact_sales
UNION ALL
SELECT 'Total Number of Orders' AS measure_name, COUNT(DISTINCT order_number) AS measure_value FROM datawarehouseanalytics.fact_sales
UNION ALL
SELECT 'Total Number of Products' AS measure_name, COUNT(*) AS measure_value FROM datawarehouseanalytics.dim_products
UNION ALL
SELECT 'Total Number of Customers' AS measure_name, COUNT(*) AS measure_value FROM datawarehouseanalytics.dim_customers
UNION ALL
SELECT 'Total Number of Customers That Order' AS measure_name, COUNT(DISTINCT customer_key) AS measure_value FROM datawarehouseanalytics.fact_sales;
