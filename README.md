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


