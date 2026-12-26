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
			
			
			
			
		
			
			
			
			
			
