# E-Commerce Sales Analysis Using SQL

## Project Overview

This project focuses on analyzing Brazilian e-commerce data using MySQL to understand sales performance, customer purchasing behavior, payment preferences, delivery efficiency and seller performance.

The objective is to transform raw transactional data into meaningful business insights that support data-driven decision-making.

## Project Objectives

- Clean and validate raw e-commerce data.
- Analyze overall sales and revenue performance.
- Identify top-performing product categories.
- Understand customer purchasing behavior.
- Analyze monthly and yearly sales trends.
- Evaluate payment method preferences.
- Measure delivery performance and cancellation rates.
- Identify top-performing sellers and customers.
- Provide actionable business recommendations.

## Tools and Technologies

- MySQL
- MySQL Workbench
- SQL
- Kaggle
- GitHub

## Dataset Overview

The project uses a Brazilian e-commerce dataset containing information about:

- Customers
- Orders
- Order items
- Products
- Sellers
- Payments
- Delivery dates and order statuses

## Project Workflow

1. Dataset collection
2. Database creation
3. Data importing
4. Data cleaning
5. Data validation
6. Exploratory Data Analysis (EDA)
7. KPI calculation
8. Advanced SQL analysis
9. Business insights and recommendations
10. Project documentation

## SQL Concepts Used

- SELECT and DISTINCT
- WHERE and filtering
- GROUP BY and HAVING
- ORDER BY and LIMIT
- INNER JOIN and LEFT JOIN
- Aggregate functions: SUM, COUNT, AVG
- CASE WHEN
- Common Table Expressions (CTEs)
- Window functions using LAG()
- Date functions
- NULL handling
- COALESCE and NULLIF
- ROUND and percentage calculations

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Orders | 99,441 |
| Unique Customers | 96,096 |
| Delivered Item Revenue | R$13,221,498.11 |
| Delivered Orders | 96,478 |
| Average Order Value | R$137.04 |
| Delivery Success Rate | 97.02% |
| Cancellation Rate | 0.63% |
| Average Delivery Time | 12.50 Days |
| On-Time Delivery Rate | 93.23% |
| Repeat Customer Rate | 3.00% |

Revenue represents delivered product sales, excluding freight charges. It does not represent profit.

## Business Questions Analyzed

1. What is the total number of orders?
2. How many unique customers are present?
3. What is the total delivered sales revenue?
4. How many orders were successfully delivered?
5. What is the average order value?
6. What is the delivery success rate?
7. What is the cancellation rate?
8. What is the average delivery time?
9. What percentage of orders arrived on time?
10. How does revenue change across months?
11. Which product categories generate the highest revenue?
12. Which customer states generate the highest sales?
13. Which payment methods are most popular?
14. Who are the repeat customers?
15. What is the repeat customer rate?
16. Who are the highest-value customers?
17. How does monthly revenue growth change?
18. What is the yearly sales performance?
19. Which sellers generate the highest revenue?

## Top 5 Product Categories by Revenue

| Product Category | Revenue (BRL) |
|---|---:|
| Health and Beauty | R$1,233,131.72 |
| Watches and Gifts | R$1,166,176.98 |
| Bed, Table and Bath | R$1,023,434.76 |
| Sports and Leisure | R$954,852.55 |
| Computer Accessories | R$888,724.61 |

## Yearly Revenue Analysis

| Year | Delivered Revenue |
|---|---:|
| 2016 | R$40,470.98 |
| 2017 | R$5,962,902.01 |
| 2018 | R$7,218,125.12 |

Yearly results represent the available dataset periods and may not cover complete calendar years.

## Customer Retention Analysis

| Customer Type | Count |
|---|---:|
| Customers with Delivered Orders | 93,358 |
| One-Time Customers | 90,557 |
| Repeat Customers | 2,801 |
| Repeat Customer Rate | 3.00% |

## Key Business Insights

- Health and Beauty is the highest revenue-generating product category.
- São Paulo is the highest revenue-generating customer state.
- Credit cards are the most frequently used payment method.
- The business achieved a delivery success rate of 97.02%.
- The repeat customer rate is only 3%, indicating an opportunity to improve customer retention.
- Average delivery time is approximately 12.5 days.
- The highest revenue-generating seller contributed R$226,987.93 in delivered item sales.
- Recorded annual revenue was highest in 2018.

## Business Recommendations

- Introduce loyalty programs and personalized offers to encourage repeat purchases.
- Improve inventory planning for high-performing product categories.
- Investigate late deliveries and optimize logistics operations.
- Focus marketing efforts on high-revenue regions while exploring emerging markets.
- Maintain convenient and reliable payment options.
- Monitor seller performance and encourage consistent service quality.
- Track monthly revenue and customer retention metrics regularly.

## Analysis Limitations

- Revenue excludes freight and does not measure profitability.
- Repeat customer analysis considers customers with delivered orders.
- On-time delivery analysis considers delivered orders with valid delivery dates.
- Monthly growth using LAG() compares the previous available month, which may not always be the previous calendar month.
- Historical findings may not represent current market conditions.

## Repository Structure

- Ecommerce_Analysis.sql — SQL queries for data preparation, validation and business analysis.
- README.md — Project documentation, findings and recommendations.

## How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Obtain the original e-commerce dataset.
3. Create and prepare the ecommerce_analysis database.
4. Import the required dataset tables.
5. Open Ecommerce_Analysis.sql in MySQL Workbench.
6. Review and execute the database preparation commands as required.
7. Execute the analytical queries individually.
8. View the output in the MySQL Workbench Result Grid.

## Future Enhancements

- Connect the MySQL database to Power BI.
- Develop an interactive e-commerce dashboard.
- Create automated KPI reporting.
- Perform advanced customer segmentation.
- Explore sales forecasting techniques.

## Conclusion

This project demonstrates the application
