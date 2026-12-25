--Step 3 
CREATE TABLE ecommerce_sales(
			Order_id VARCHAR(20),
			Order_date DATE, 
			Customer_id VARCHAR(20),
			Product_name VARCHAR(100),
			Category VARCHAR(50),
			Quantity INT, 
			Unit_price NUMERIC(12,2),
			Discount_pct NUMERIC (5,2),
			Total_amount NUMERIC(12,2),
			Payment_method VARCHAR(50),
			Order_status VARCHAR(30),
			City VARCHAR(50),
			Region VARCHAR(30)
);
SELECT * FROM ecommerce_sales

-- Step 4 : Import CSV into Postgre SQL 
-- Step 5 : Verify Imported Data
-- Q1) Check total records
			SELECT Count(*) FROM ecommerce_sales;
-- Q2) Display the first 10 records
			SELECT * FROM ecommerce_sales 
			LIMIT 10;
-- Q3) Check table columns
			SELECT column_name, data_type 
			FROM Information_schema.columns
			WHERE table_name = 'ecommerce_sales';
-- Q4) Check total columns
			SELECT COUNT(*)
			FROM information_schema.columns
			WHERE table_name = 'ecommerce_sales';
-- DAY 2 
-- 1.Data Cleaning 
-- Step-1) Finding Null values (Check whether the customer_id column contains missing values.)
			SELECT COUNT(*) FROM ecommerce_sales
			WHERE Customer_id IS NULL;
-- Write a SQL query to count how many records have missing product names.
			SELECT COUNT(*) FROM ecommerce_sales
			WHERE Product_name IS NULL;
-- Write a SQL query to count records where the order date is missing.
			SELECT COUNT(*) FROM ecommerce_sales
			WHERE Order_date IS NULL;
-- Check NULL count for every column separately
			SELECT COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    			   COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_date,
    			   COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
   		 		   COUNT(*) FILTER (WHERE product_name IS NULL) AS missing_product_name,
                   COUNT(*) FILTER (WHERE category IS NULL) AS missing_category,
                   COUNT(*) FILTER (WHERE quantity IS NULL) AS missing_quantity,
                   COUNT(*) FILTER (WHERE unit_price IS NULL) AS missing_unit_price,
                   COUNT(*) FILTER (WHERE discount_pct IS NULL) AS missing_discount,
                   COUNT(*) FILTER (WHERE total_amount IS NULL) AS missing_total_amount,
                   COUNT(*) FILTER (WHERE payment_method IS NULL) AS missing_payment_method,
                   COUNT(*) FILTER (WHERE order_status IS NULL) AS missing_order_status,
                   COUNT(*) FILTER (WHERE city IS NULL) AS missing_city,
                   COUNT(*) FILTER (WHERE region IS NULL) AS missing_region
			FROM ecommerce_sales;
-- Q2) Identify Duplicate Records (Check whether any order_id appears more than once).
			SELECT Order_id, COUNT(*) AS Duplicate_orderid
			FROM ecommerce_sales
			GROUP BY Order_id
			HAVING COUNT(*)>1;
-- Step-3) Check for negative or zero quantity.
-- - quantity = 0 → Invalid quantity.
-- - quantity < 0 → Negative quantity.
-- - quantity > 0 → Valid quantity.
-- Check Invalid Quantities
			SELECT * FROM ecommerce_sales
			WHERE quantity >=0;
-- Investigate the negative quantity
			SELECT * FROM ecommerce_sales
			WHERE quantity <0;
-- Step 4) Check Invalid Unit Prices.(check whether any products have zero or negative prices.)
			SELECT * FROM ecommerce_sales
			WHERE unit_price <=0;
-- Step 5) Check Invalid Discount Values (Our discount_pct should be between 0 and 0.20 (20%)).
			SELECT * FROM ecommerce_sales
			WHERE discount_pct < 0
			OR 	  discount_pct >0.20;
-- Step 6: Check Order Status(identify all unique order statuses in our dataset).
			SELECT DISTINCT Order_status
			FROM ecommerce_sales;
-- how many orders belong to each status.
			SELECT DISTINCT Order_status, COUNT(*) AS total_orders
			FROM ecommerce_sales
			GROUP BY Order_status
			ORDER BY total_orders DESC;
-- 2. Data Exploration
-- Step 1: Explore Product Categories (identify how many orders belong to each product category).
			SELECT DISTINCT category, COUNT (*) AS total_orders
			FROM ecommerce_sales
			GROUP BY Category
			ORDER BY Total_orders DESC;
-- Explore Regional Distribution (identify how many orders come from each region.)
			SELECT DISTINCT region, COUNT (*) AS total_orders
			FROM ecommerce_sales
			GROUP BY region
			ORDER BY Total_orders DESC;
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
			SELECT Category,SUM(total_amount) AS total_revenue_generates
			FROM ecommerce_sales
			WHERE Order_status = 'Delivered'
			GROUP BY Category
			ORDER BY total_revenue_generates DESC;
-- Task 5: Region-wise Revenue Analysis
-- Business Question: Which region generates the highest revenue?
			SELECT region, SUM(total_amount) AS total_revenue_generates
			FROM ecommerce_sales
			WHERE Order_status = 'Delivered'
			GROUP BY region
			ORDER BY total_revenue_generates DESC;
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
			SELECT DATE_TRUNC('Month',order_date) AS Sales_month,
				   SUM(total_amount) AS Total_revenue
			FROM ecommerce_sales
			WHERE Order_status = 'Delivered'
			GROUP BY DATE_TRUNC('Month',order_date)
			ORDER BY sales_month ASC;
-- DAY 4 Advanced SQL Analysis
SELECT * FROM ecommerce_sales;
-- Task 1: Sales Performance Using CASE WHEN
-- Business Question: How can we classify each order based on its order value?
-- Let's classify orders into three categories:
-- Order Value	Classification
-- Above ₹5,000	High Value
-- ₹2,000–₹5,000	Medium Value
-- Below ₹2,000	Low Value
			SELECT Order_id, total_amount,
				CASE 
					 WHEN total_amount > 5000 THEN 'High Value'
					 WHEN total_amount BETWEEN 2000 AND 5000 THEN 'Medium Value'
					 ELSE 'Low Value'
				END AS Order_category
			FROM ecommerce_sales
				LIMIT 20;
-- Task 2: Count Orders by Value Category
-- Business Question: How many High Value, Medium Value, and Low Value orders are there?
			SELECT  
				CASE
					WHEN total_amount >5000 THEN 'High Value'
					WHEN total_amount BETWEEN 2000 AND 5000 THEN 'Medium Value'
					ELSE 'Low Value'
				END AS Order_category,
			COUNT (*) AS Total_orders
			FROM ecommerce_sales
			GROUP BY 
					CASE
						WHEN total_amount >5000 THEN 'High Value'
						WHEN total_amount BETWEEN 2000 AND 5000 THEN 'Medium Value'
						ELSE 'Low Value'
					END 
			ORDER BY Total_orders DESC;
-- Task 3: Subqueries – Above Average Products
-- Business Question: Which products have a total revenue higher than the average product revenue?
			SELECT Product_name, SUM(total_amount) AS total_revenue
			FROM ecommerce_sales
			WHERE order_status = 'Delivered'
			GROUP BY Product_name
			HAVING SUM(total_amount) > (
					SELECT AVG(product_revenue)
					FROM (
							SELECT SUM(total_amount) AS Product_revenue
							FROM ecommerce_sales
							WHERE Order_status = 'Delivered'
							GROUP BY Product_name
							) AS product_sales
						)
					ORDER BY total_revenue DESC;									
-- Task 4: CTE – Category-wise Revenue
-- Business Question: Which category generates the highest revenue using a CTE?
			WITH category_revenue AS (
				SELECT category , SUM(total_amount) AS total_revenue_bycategory
				FROM ecommerce_sales
				WHERE order_status = 'Delivered'
				GROUP BY category
				)
			SELECT * FROM category_revenue
			ORDER BY total_revenue_bycategory DESC;
-- Task 5 – Window Functions
-- Business Question: How can we rank products based on their total revenue?
			SELECT product_name, SUM(total_amount) AS total_revenue,
			RANK() OVER(
						ORDER BY SUM(total_amount) DESC
					   ) AS revenue_rank
			FROM ecommerce_sales
			WHERE order_status = 'Delivered'
			GROUP BY product_name
			ORDER BY revenue_rank;
-- Task 6 – Rank Products Within Each Category
-- Business Question: Which product ranks first in each product category based on revenue?
			SELECT product_name,category, SUM(total_amount) AS product_revenue,
			RANK() OVER (
    					  PARTITION BY category
    					  ORDER BY SUM(total_amount) DESC
						) AS product_rank
			FROM ecommerce_sales
			WHERE order_status = 'Delivered'
			GROUP BY category, product_name
			ORDER BY category, product_rank;
-- Task 7: Top 5 Customers by Revenue
-- Business Question: Who are the company's top 5 customers based on total spending?
			SELECT customer_id, SUM(total_amount) AS total_spending
			FROM ecommerce_sales
			WHERE order_status = 'Delivered'
			GROUP BY customer_id
			ORDER BY total_spending DESC
			LIMIT 5;
			
			
			
			
		
			
			
			
			
			