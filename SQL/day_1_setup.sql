-- Day 1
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
SELECT * FROM ecommerce_sales;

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
