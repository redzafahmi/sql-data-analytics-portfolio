-- Find the date of the first and last order
SELECT 
	MIN(order_date) AS FirstOrderDate,
    MAX(order_date) AS LastOrderDate,
    -- How many years of sales are available
    TIMESTAMPDIFF(YEAR, MIN(order_date), MAX(order_date)) AS OrderRangeYears
FROM datawarehouseanalytics.fact_sales;

-- Find the youngest and oldest customer
SELECT
	MIN(birthdate) AS OldestBirthdate,
    timestampdiff(YEAR, MIN(birthdate), NOW()) AS OldestAge,
    MAX(birthdate) AS YoungestBirthdate,
	timestampdiff(YEAR, MAX(birthdate), NOW()) AS YoungestAge
FROM datawarehouseanalytics.dim_customers;