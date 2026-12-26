-- DAY 3 
SELECT * FROM ecommerce_sales;
-- Calculate Total Revenue
-- Task 1: Business Question: How much revenue did the company generate from successfully delivered orders?
			SELECT SUM(total_amount) AS Total_revenue
			FROM ecommerce_sales
			WHERE Order_status = 'Delivered';
-- Task 2:Calculate Average Order Value (AOV)
-- Business Question: What is the average order value of delivered orders?
			SELECT AVG(total_amount) AS Avg_order_value
			FROM ecommerce_sales
			WHERE Order_status = 'Delivered';
-- Task 3: Identify the Highest Order Value
-- Business Question: What is the highest order amount among delivered orders?
			SELECT MAX(total_amount) AS Highest_order_value
			FROM ecommerce_sales
			WHERE Order_status ='Delivered';
-- Task 4: Category-wise Revenue Analysis
-- Business Question: How much revenue did each product category generate from delivered orders?
			SELECT Category,SUM(total_amount) AS total_revenue
			FROM ecommerce_sales
			WHERE Order_status = 'Delivered'
			GROUP BY Category
			ORDER BY total_revenue DESC;
-- Task 5: Region-wise Revenue Analysis
-- Business Question: Which region generates the highest revenue?
			SELECT region, SUM(total_amount) AS total_revenue
			FROM ecommerce_sales
			WHERE Order_status = 'Delivered'
			GROUP BY region
			ORDER BY total_revenue DESC;
-- Task 6: Top 5 Best-Selling Products
-- Business Question: Which 5 products have the highest total quantity sold?
			SELECT product_name, SUM(quantity) AS total_quantity
			FROM ecommerce_sales
			WHERE Order_status = 'Delivered'
			GROUP BY product_name
			ORDER BY total_quantity DESC
			LIMIT 5;
-- Task 7: Monthly Sales Trend
-- Business Question: How much revenue did the company generate each month from delivered orders?
			SELECT 
				   DATE_TRUNC('Month',order_date) AS Sales_month,
				   SUM(total_amount) AS Total_revenue
			FROM ecommerce_sales
			WHERE Order_status = 'Delivered'
			GROUP BY sales_month
			ORDER BY sales_month ASC;
			
			
			
