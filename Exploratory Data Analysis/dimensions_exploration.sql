-- Explore All Countries our customers come from
SELECT DISTINCT country 
FROM datawarehouseanalytics.dim_customers;

-- Explore All Categories in products
SELECT 
	DISTINCT category, 
	subcategory, 
    product_name 
FROM datawarehouseanalytics.dim_products
ORDER BY 1,2,3;