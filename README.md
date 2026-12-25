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
The project uses a simulated e-commerce sales dataset containing 6,000 order records. Each row represents one order.
- File format: CSV
- Total records: 6,000
- Total columns: 13
- Data source: Simulated data, not actual company records
Column	                                  Description
order_id	                                Unique order identifier
order_date	                              Date the order was placed
customer_id	                              Unique customer identifier
product_name	                            Name of the product
category	                                Product category
quantity	                                Number of units ordered
unit_price	                              Price per unit
discount_pct	                            Discount rate, stored as a decimal
total_amount	                            Total order value
payment_method	                          Payment method used
order_status	                            Current order status
city	                                    City associated with the order
region	                                  Region associated with the order
