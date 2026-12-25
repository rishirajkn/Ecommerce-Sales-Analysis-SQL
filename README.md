# Ecommerce-Sales-Analysis-SQL
An end-to-end E-commerce Sales Analysis project using PostgreSQL.

## Project Overview
This project focuses on analyzing e-commerce sales data using PostgreSQL to understand sales performance, product trends, customer purchasing behavior, and regional performance.
The dataset contains 6,000 sales records covering different products, categories, customers, regions, and order statuses.
The analysis involves data exploration, data cleaning, exploratory data analysis (EDA), and advanced SQL analysis to identify meaningful business insights and support data-driven decision-making.

## Business Objectives
The primary objective of this project is to analyze e-commerce sales data using SQL and answer the following business questions:
- What is the total revenue from delivered orders?
- What is the average order value?
- Which product category generates the highest revenue?
- Which region generates the highest revenue?
- What are the top 5 best-selling products?
- Which month recorded the highest revenue?
- How are orders distributed across different value categories?
- Which products generate above-average revenue?
- Who are the top 5 customers based on total spending?

## Dataset Description
- **File:** ecommerce_sales_6000.csv
- **Records:** 6,000
- **Columns:** 13
- **Format:** CSV
- **Source:** Simulated dataset

### Key Columns
`order_id`, `order_date`, `customer_id`, `product_name`, `category`, `quantity`, `unit_price`, `discount_pct`, `total_amount`, `payment_method`, `order_status`, `city`, `region`.

## Tools Used
- PostgreSQL
- pgAdmin

## SQL Concepts Used
- Aggregate Functions: `SUM()`, `AVG()`, `COUNT()`, `MAX()`
- Filtering: `WHERE`, `HAVING`
- Grouping and Sorting: `GROUP BY`, `ORDER BY`
- Conditional Logic: `CASE WHEN`
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions: `RANK()`, `OVER()`, `PARTITION BY`
- Date Functions: `DATE_TRUNC()`

## Key Business Insights
1. **Category Performance:** Electronics generated the highest revenue of ₹8,16,33,674.23.
2. **Regional Performance:** West generated the highest regional revenue of ₹2,97,40,119.45.
3. **Product Performance:** Laptop generated the highest product revenue of ₹4,84,53,413.86.
4. **Best-Selling Product:** T-Shirt recorded the highest sales volume with 809 units.
5. **Monthly Sales Trend:** March 2024 recorded the highest monthly revenue of ₹42,79,093.00.
6. **Order Value Analysis:** 68.6% of orders were classified as High Value.
7. **Customer Analysis:** CUST00959 was the highest-spending customer, with ₹5,40,434.48 in delivered-order revenue.


