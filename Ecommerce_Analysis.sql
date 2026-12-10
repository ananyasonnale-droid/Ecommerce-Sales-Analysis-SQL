CREATE DATABASE IF NOT EXISTS ecommerce_analysis;

USE ecommerce_analysis;
SELECT COUNT(*) AS total_records
FROM ecommerce_analysis.customers;

SHOW GLOBAL VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = ON;

SHOW GLOBAL VARIABLES LIKE 'local_infile';
USE ecommerce_analysis;

CREATE TABLE customers_full LIKE customers;
LOAD DATA LOCAL INFILE
'E:/Ecommerce_SQL_Project/olist_customers_dataset.csv'
INTO TABLE customers_full
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id, customer_unique_id,
 customer_zip_code_prefix, customer_city,
 @customer_state)
SET customer_state = TRIM(TRAILING '\r' FROM @customer_state);
SELECT COUNT(*) AS total_records
FROM customers_full;

CREATE TABLE orders (
    order_id VARCHAR(32),
    customer_id VARCHAR(32),
    order_status VARCHAR(30),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);

LOAD DATA LOCAL INFILE
'E:/Ecommerce_SQL_Project/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status,
@purchase, @approved, @carrier,
@delivered, @estimated)
SET
order_purchase_timestamp = NULLIF(@purchase, ''),
order_approved_at = NULLIF(@approved, ''),
order_delivered_carrier_date = NULLIF(@carrier, ''),
order_delivered_customer_date = NULLIF(@delivered, ''),
order_estimated_delivery_date = NULLIF(TRIM(TRAILING '\r' FROM @estimated), '');

SELECT COUNT(*) AS total_orders
FROM orders;

CREATE TABLE order_items (
    order_id VARCHAR(32),
    order_item_id INT,
    product_id VARCHAR(32),
    seller_id VARCHAR(32),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2)
);

LOAD DATA LOCAL INFILE
'E:/Ecommerce_SQL_Project/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, order_item_id, product_id,
 seller_id, shipping_limit_date, price,
 @freight)
SET freight_value = TRIM(TRAILING '\r' FROM @freight);

SELECT COUNT(*) AS total_order_items
FROM order_items;

CREATE TABLE products (
    product_id VARCHAR(32),
    product_category_name VARCHAR(100),
    product_name_lenght INT,
    product_description_lenght INT,
    product_photos_qty INT,
    product_weight_g DECIMAL(10,2),
    product_length_cm DECIMAL(10,2),
    product_height_cm DECIMAL(10,2),
    product_width_cm DECIMAL(10,2)
);

LOAD DATA LOCAL INFILE
'E:/Ecommerce_SQL_Project/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, @category, @name_length,
 @description_length, @photos, @weight,
 @length, @height, @width)
SET
product_category_name = NULLIF(@category, ''),
product_name_lenght = NULLIF(@name_length, ''),
product_description_lenght = NULLIF(@description_length, ''),
product_photos_qty = NULLIF(@photos, ''),
product_weight_g = NULLIF(@weight, ''),
product_length_cm = NULLIF(@length, ''),
product_height_cm = NULLIF(@height, ''),
product_width_cm = NULLIF(TRIM(TRAILING '\r' FROM @width), '');

SELECT COUNT(*) AS total_products
FROM products;

CREATE TABLE order_payments (
    order_id VARCHAR(32),
    payment_sequential INT,
    payment_type VARCHAR(30),
    payment_installments INT,
    payment_value DECIMAL(10,2)
);

LOAD DATA LOCAL INFILE
'E:/Ecommerce_SQL_Project/olist_order_payments_dataset.csv'
INTO TABLE order_payments
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, payment_sequential, payment_type,
 payment_installments, @payment)
SET payment_value = TRIM(TRAILING '\r' FROM @payment);

SELECT COUNT(*) AS total_payments
FROM order_payments;

-- Check duplicate customer IDs

SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers_full
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Check duplicate order IDs

SELECT order_id, COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Check duplicate product IDs

SELECT product_id, COUNT(*) AS duplicate_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

-- Check duplicate order items

SELECT order_id, order_item_id,
       COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

-- Check duplicate payment records

SELECT order_id, payment_sequential,
       COUNT(*) AS duplicate_count
FROM order_payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

-- Check missing values in customers table

SELECT
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(customer_unique_id IS NULL) AS missing_unique_id,
    SUM(customer_zip_code_prefix IS NULL) AS missing_zip_code,
    SUM(customer_city IS NULL) AS missing_city,
    SUM(customer_state IS NULL) AS missing_state
FROM customers_full;

-- Check missing values in orders table

SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(order_status IS NULL) AS missing_status,
    SUM(order_purchase_timestamp IS NULL) AS missing_purchase,
    SUM(order_approved_at IS NULL) AS missing_approval,
    SUM(order_delivered_carrier_date IS NULL) AS missing_carrier,
    SUM(order_delivered_customer_date IS NULL) AS missing_delivery,
    SUM(order_estimated_delivery_date IS NULL) AS missing_estimated
FROM orders;

-- Check missing values in order_items table

SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(order_item_id IS NULL) AS missing_item_id,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(seller_id IS NULL) AS missing_seller_id,
    SUM(shipping_limit_date IS NULL) AS missing_shipping_date,
    SUM(price IS NULL) AS missing_price,
    SUM(freight_value IS NULL) AS missing_freight
FROM order_items;

-- Check missing values in products table

SELECT
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(product_category_name IS NULL) AS missing_category,
    SUM(product_name_lenght IS NULL) AS missing_name,
    SUM(product_description_lenght IS NULL) AS missing_description,
    SUM(product_photos_qty IS NULL) AS missing_photos,
    SUM(product_weight_g IS NULL) AS missing_weight,
    SUM(product_length_cm IS NULL) AS missing_length,
    SUM(product_height_cm IS NULL) AS missing_height,
    SUM(product_width_cm IS NULL) AS missing_width
FROM products;

-- Check missing values in order_payments table

SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(payment_sequential IS NULL) AS missing_sequential,
    SUM(payment_type IS NULL) AS missing_payment_type,
    SUM(payment_installments IS NULL) AS missing_installments,
    SUM(payment_value IS NULL) AS missing_payment_value
FROM order_payments;

-- Check invalid price and freight values

SELECT
    SUM(price <= 0) AS invalid_price,
    SUM(freight_value < 0) AS invalid_freight
FROM order_items;

-- Check invalid payment values

SELECT
    SUM(payment_value < 0) AS invalid_payment,
    SUM(payment_installments < 0) AS invalid_installments
FROM order_payments;

-- Check zero payment values

SELECT
    SUM(payment_value = 0) AS zero_payments,
    SUM(payment_installments = 0) AS zero_installments
FROM order_payments;

-- Investigate zero payments and installments

SELECT *
FROM order_payments
WHERE payment_value = 0
   OR payment_installments = 0;
   
   -- Check order status distribution

SELECT order_status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Check missing delivery dates by order status

SELECT order_status,
       COUNT(*) AS missing_delivery_dates
FROM orders
WHERE order_delivered_customer_date IS NULL
GROUP BY order_status
ORDER BY missing_delivery_dates DESC;

-- Check orders without matching customers

SELECT COUNT(*) AS unmatched_orders
FROM orders o
LEFT JOIN customers_full c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Check order items without matching orders

SELECT COUNT(*) AS unmatched_order_items
FROM order_items oi
LEFT JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Check order items without matching products

SELECT COUNT(*) AS unmatched_products
FROM order_items oi
LEFT JOIN products p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Check payments without matching orders

SELECT COUNT(*) AS unmatched_payments
FROM order_payments op
LEFT JOIN orders o
ON op.order_id = o.order_id
WHERE o.order_id IS NULL;

-- PHASE 3: EXPLORATORY DATA ANALYSIS

-- Q1: Calculate total orders

SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;

-- Q2: Calculate total unique customers

SELECT COUNT(DISTINCT customer_unique_id)
       AS total_customers
FROM customers_full;

-- Q3: Calculate total sales revenue

SELECT ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
INNER JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- Q4: Calculate total delivered orders

SELECT COUNT(DISTINCT order_id) AS delivered_orders
FROM orders
WHERE order_status = 'delivered';

-- Q5: Calculate Average Order Value

SELECT ROUND(
    SUM(oi.price) / COUNT(DISTINCT o.order_id), 2
) AS average_order_value
FROM order_items oi
INNER JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- Q6: Calculate order delivery success rate

SELECT ROUND(
    SUM(CASE
        WHEN order_status = 'delivered' THEN 1
        ELSE 0
    END) * 100.0 / COUNT(*), 2
) AS delivery_success_rate
FROM orders;

-- Q7: Calculate order cancellation rate

SELECT ROUND(
    SUM(CASE
        WHEN order_status = 'canceled' THEN 1
        ELSE 0
    END) * 100.0 / COUNT(*), 2
) AS cancellation_rate
FROM orders;

-- Q8: Calculate average delivery time

SELECT ROUND(
    AVG(DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    )), 2
) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL;

-- Q9: Calculate on-time delivery rate

SELECT ROUND(
    SUM(CASE
        WHEN DATE(order_delivered_customer_date)
             <= DATE(order_estimated_delivery_date)
        THEN 1
        ELSE 0
    END) * 100.0 / COUNT(*), 2
) AS on_time_delivery_rate
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL
AND order_estimated_delivery_date IS NOT NULL;

-- Q10: Analyze monthly sales and order trends

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
        AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM orders o
INNER JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY sales_month
ORDER BY sales_month;

-- Q11: Top 10 product categories by revenue

SELECT
    COALESCE(p.product_category_name, 'Unknown')
        AS product_category,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
INNER JOIN products p
ON oi.product_id = p.product_id
INNER JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY product_category
ORDER BY total_revenue DESC
LIMIT 10;

-- Q12: Top 10 states by sales revenue

SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM customers_full c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY total_revenue DESC
LIMIT 10; 

-- Q10: Analyze monthly sales and order trends

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
        AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM orders o
INNER JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY sales_month
ORDER BY sales_month;

-- Q13: Payment method analysis

SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_payment
FROM order_payments
GROUP BY payment_type
ORDER BY total_transactions DESC;

-- Q14: Repeat customer analysis

SELECT
    customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers_full c
INNER JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY customer_unique_id
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC;

-- Q15: Calculate repeat customer rate

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers_full c
    INNER JOIN orders o
    ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)

SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN total_orders = 1
        THEN 1 ELSE 0 END) AS one_time_customers,
    SUM(CASE WHEN total_orders > 1
        THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(
        SUM(CASE WHEN total_orders > 1
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS repeat_customer_rate
FROM customer_orders;

-- Q16: Top 10 customers by revenue

SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM customers_full c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
ORDER BY total_revenue DESC
LIMIT 10;

-- Q17: Month-over-month revenue growth

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
            AS sales_month,
        SUM(oi.price) AS monthly_revenue
    FROM orders o
    INNER JOIN order_items oi
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY sales_month
),

revenue_comparison AS (
    SELECT
        sales_month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)

SELECT
    sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        * 100.0 / NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_percentage
FROM revenue_comparison
ORDER BY sales_month;

-- Q18: Year-wise sales performance

SELECT
    YEAR(o.order_purchase_timestamp) AS sales_year,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM orders o
INNER JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY sales_year
ORDER BY sales_year;

-- Top 10 sellers by revenue

SELECT
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
ORDER BY total_revenue DESC
LIMIT 10;