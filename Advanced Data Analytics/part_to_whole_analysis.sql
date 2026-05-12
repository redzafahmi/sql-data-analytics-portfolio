-- Which categories contribute the most to overall sale
WITH group_product_sales AS (
	SELECT 
		dp.category AS category,
		SUM(fs.sales_amount) AS sales_by_category,
        (SELECT SUM(sales_amount) FROM datawarehouseanalytics.fact_sales) AS total_sales
	FROM datawarehouseanalytics.fact_sales AS fs
    LEFT JOIN datawarehouseanalytics.dim_products AS dp
    ON fs.product_key = dp.product_key
    GROUP BY dp.category
)
-- Main Query
SELECT 
	category,
    sales_by_category,
    total_sales,
    CONCAT(ROUND((sales_by_category / total_sales) * 100, 2), '%') AS percentage_of_total 
FROM group_product_sales
ORDER BY sales_by_category DESC;
