
-- =====================================================
-- Project Name: Retail Sales and Business Performance
-- Technology: MySQL
-- Domain: Retail Sales Analytics
-- Project Type: SQL Data Analysis
-- Database Tables Used in This Project
-- 1. customers   - Stores customer information.
-- 2. employees   - Stores employee information.
-- 3. products    - Stores product details and pricing.
-- 4. orders      - Stores customer order information.
-- 5. order_items - Stores product-wise order details,
--                  quantities, discounts and sales.
-- Description:
-- This project focuses on analysing retail sales,
-- customer behaviour, product performance and revenue.
-- =====================================================

-- Step 1: Create Database

CREATE DATABASE retail_sales_analysis;

-- Step 2: Select Database

USE retail_sales_analysis;
# Create Customers Table
-- =====================================================
-- Step 3: Create Customers Table
-- =====================================================
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    registration_date DATE,
    customer_segment VARCHAR(30),
    email VARCHAR(100)
);

-- =====================================================
-- Step 4: Create Employees Table
-- =====================================================

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    department VARCHAR(50),
    joining_date DATE,
    salary DECIMAL(10,2)
);

-- =====================================================
-- Step 5: Create Products Table
-- =====================================================

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    brand VARCHAR(50),
    unit_price DECIMAL(10,2),
    cost_price DECIMAL(10,2),
    launch_date DATE,
    product_status VARCHAR(20)
);

-- =====================================================
-- Step 6: Create Orders Table
-- =====================================================

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    order_date DATE,
    order_status VARCHAR(30),
    payment_mode VARCHAR(30),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id)
);

-- =====================================================
-- Step 7: Create Order_Items Table
-- =====================================================

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT,
    unit_price DECIMAL(10,2),
    discount_percent DECIMAL(5,2),
    line_total DECIMAL(12,2),

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);

-- =====================================================
-- Step 8: Generate 10,000 Customer Records
-- =====================================================

DELETE FROM customers;

SET SESSION cte_max_recursion_depth = 10000;

INSERT INTO customers
(customer_id, customer_name, gender, city, state, country,
 registration_date, customer_segment, email)

WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 10000
)

SELECT
    100000 + n,

    CONCAT(
        ELT(MOD(n-1,10)+1,
        'Ananya','Rahul','Priya','Arjun','Sneha',
        'Vikram','Meera','Karthik','Divya','Sanjay'),
        '_', n
    ),

    CASE WHEN MOD(n,2)=0 THEN 'Male'
         ELSE 'Female'
    END,

    ELT(MOD(n-1,10)+1,
    'Hyderabad','Bengaluru','Chennai','Mumbai','Pune',
    'Delhi','Kochi','Mysuru','Ahmedabad','Kolkata'),

    ELT(MOD(n-1,10)+1,
    'Telangana','Karnataka','Tamil Nadu','Maharashtra',
    'Maharashtra','Delhi','Kerala','Karnataka',
    'Gujarat','West Bengal'),

    'India',

    DATE_ADD('2022-01-01', INTERVAL MOD(n,1500) DAY),

    CASE
        WHEN MOD(n,20)=0 THEN 'Platinum'
        WHEN MOD(n,10)=0 THEN 'Gold'
        WHEN MOD(n,5)=0 THEN 'Silver'
        ELSE 'Regular'
    END,

    CONCAT('customer',n,'@retailmail.com')

FROM numbers;
-- Step 9: Verify records
SELECT COUNT(*) AS total_customers
FROM customers;

-- =====================================================
-- Step 10: Generate 1,000 Employee Records
-- =====================================================

INSERT INTO employees
(employee_id, employee_name, gender, city, state, country,
 department, joining_date, salary)

WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 1000
)

SELECT
    20000 + n,

    CONCAT(
        ELT(MOD(n-1,10)+1,
        'Aadhya','Tanvi','Ira','Saanvi','Reyansh',
        'Dhruv','Vihaan','Aarohi','Myra','Advait'),
        '_', n
    ),

    CASE WHEN MOD(n,2)=0 THEN 'Male'
         ELSE 'Female'
    END,

    ELT(MOD(n-1,10)+1,
    'Jaipur','Lucknow','Visakhapatnam','Coimbatore','Indore',
    'Bhopal','Surat','Nagpur','Vadodara','Mangaluru'),

    ELT(MOD(n-1,10)+1,
    'Rajasthan','Uttar Pradesh','Andhra Pradesh','Tamil Nadu',
    'Madhya Pradesh','Madhya Pradesh','Gujarat','Maharashtra',
    'Gujarat','Karnataka'),

    'India',

    ELT(MOD(n-1,4)+1,
    'Sales','Marketing','Customer Support','Operations'),

    DATE_ADD('2020-01-01', INTERVAL MOD(n,2000) DAY),

    20000 + MOD(n,30) * 1000

FROM numbers;

-- =====================================================
-- Step 11: Generate 2,000 Product Records
-- =====================================================

INSERT INTO products
(product_id, product_name, category, brand,
 unit_price, cost_price, launch_date, product_status)

WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 2000
)

SELECT
    30000 + n,

    CONCAT(
        ELT(MOD(n-1,10)+1,
        'Smartphone','Laptop','Headphones','Smartwatch',
        'Keyboard','Shoes','Backpack','Mixer',
        'Bluetooth_Speaker','Office_Chair'),
        '_', n
    ),

    ELT(MOD(n-1,8)+1,
    'Electronics','Fashion','Home Appliances','Furniture',
    'Sports','Beauty','Grocery','Stationery'),

    ELT(MOD(n-1,10)+1,
    'OnePlus','Dell','Boat','Noise','HP',
    'Puma','Lenovo','Philips','Realme','Ikea'),

    500 + MOD(n,10000),

    ROUND((500 + MOD(n,10000)) * 0.70, 2),

    DATE_ADD('2022-01-01', INTERVAL MOD(n,1500) DAY),

    CASE
        WHEN MOD(n,20)=0 THEN 'Inactive'
        ELSE 'Active'
    END

FROM numbers;

-- =====================================================
-- Step 13: Generate 10,000 Order Records
-- =====================================================

INSERT INTO orders
(order_id, customer_id, employee_id, order_date,
 order_status, payment_mode)

WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 10000
)

SELECT
    40000 + n,

    100000 + MOD(n-1, 10000) + 1,

    20000 + MOD(n-1, 1000) + 1,

    DATE_ADD('2023-01-01', INTERVAL MOD(n,1000) DAY),

    CASE
        WHEN MOD(n,20)=0 THEN 'Returned'
        WHEN MOD(n,15)=0 THEN 'Cancelled'
        ELSE 'Completed'
    END,

    ELT(MOD(n-1,5)+1,
    'Cash','UPI','Credit Card','Debit Card','Net Banking')

FROM numbers;

-- =====================================================
-- Step 14: Generate 20,000 Order Items Records
-- =====================================================

-- Increase recursion limit to 20,000
SET SESSION cte_max_recursion_depth = 20000;

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity,
 unit_price, discount_percent, line_total)

WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 20000
)

SELECT
    50000 + n,

    40000 + MOD(n-1, 10000) + 1,

    30000 + MOD(n-1, 2000) + 1,

    1 + MOD(n,5),

    p.unit_price,

    CASE
        WHEN MOD(n,10)=0 THEN 20
        WHEN MOD(n,5)=0 THEN 10
        ELSE 0
    END,

    ROUND(
        (1 + MOD(n,5)) * p.unit_price *
        (1 - (
            CASE
                WHEN MOD(n,10)=0 THEN 20
                WHEN MOD(n,5)=0 THEN 10
                ELSE 0
            END / 100
        )), 2
    )

FROM numbers
JOIN products p
ON p.product_id = 30000 + MOD(n-1,2000) + 1;

-- =====================================================
-- Step 15: Verify All Table Records
-- =====================================================

SELECT 'Customers' AS table_name, COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT 'Employees', COUNT(*)
FROM employees

UNION ALL

SELECT 'Products', COUNT(*)
FROM products

UNION ALL

SELECT 'Orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'Order Items', COUNT(*)
FROM order_items;

-- =====================================================
-- Step 16: Create Indexes
-- =====================================================

CREATE INDEX idx_orders_order_date
ON orders(order_date);

CREATE INDEX idx_orders_order_status
ON orders(order_status);

CREATE INDEX idx_products_category
ON products(category);

CREATE INDEX idx_customers_segment
ON customers(customer_segment);

-- =====================================================
-- Step 17: Calculate Total Revenue
-- =====================================================

SELECT
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed';

-- =====================================================
-- Step 18: Order Status Analysis
-- =====================================================

SELECT 
    order_status, COUNT(order_id) AS total_orders
FROM
    orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- =====================================================
-- Step 20: Category-wise Sales Analysis
-- =====================================================

SELECT
    p.category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- =====================================================
-- Step 21: Top 10 Best-Selling Products
-- =====================================================

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_quantity_sold DESC
LIMIT 10;

-- =====================================================
-- Step 22: Top 10 Customers by Revenue
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total), 2) AS total_spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    c.customer_id,
    c.customer_name,
    c.city
ORDER BY total_spending DESC
LIMIT 10;

-- =====================================================
-- Step 23: City-wise Sales Analysis
-- =====================================================

SELECT
    c.city,
    c.state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    c.city,
    c.state
ORDER BY total_revenue DESC;

-- =====================================================
-- Step 24: Payment Mode Analysis
-- =====================================================

SELECT
    payment_mode,
    COUNT(order_id) AS total_orders,
    ROUND(
        COUNT(order_id) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS payment_percentage
FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;

-- =====================================================
-- Step 25: Employee Sales Performance Analysis
-- =====================================================

SELECT
    e.employee_id,
    e.employee_name,
    e.department,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM employees e
JOIN orders o
ON e.employee_id = o.employee_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    e.employee_id,
    e.employee_name,
    e.department
ORDER BY total_revenue DESC;

-- =====================================================
-- Step 26: Customer Segment Analysis
-- =====================================================

SELECT
    c.customer_segment,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_segment
ORDER BY total_revenue DESC;

-- =====================================================
-- Step 27: Average Order Value Analysis
-- =====================================================

SELECT
    COUNT(*) AS total_completed_orders,
    ROUND(SUM(order_revenue), 2) AS total_revenue,
    ROUND(AVG(order_revenue), 2) AS average_order_value
FROM (
    SELECT
        o.order_id,
        SUM(oi.line_total) AS order_revenue
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY o.order_id
) AS order_summary;

-- =====================================================
-- Step 28: Product Profit Analysis
-- =====================================================

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.line_total), 2) AS total_revenue,
    ROUND(SUM(oi.quantity * p.cost_price), 2) AS total_cost,
    ROUND(
        SUM(oi.line_total) -
        SUM(oi.quantity * p.cost_price), 2
    ) AS total_profit
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_profit DESC
LIMIT 10;

-- =====================================================
-- Step 29: Yearly Sales Performance Analysis
-- =====================================================

SELECT
    YEAR(o.order_date) AS sales_year,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.line_total), 2) AS yearly_revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY YEAR(o.order_date)
ORDER BY sales_year;

-- =====================================================
-- Step 30: Cancelled and Returned Orders Analysis
-- =====================================================

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS order_percentage
FROM orders
WHERE order_status IN ('Cancelled', 'Returned')
GROUP BY order_status
ORDER BY total_orders DESC;

-- =====================================================
-- Step 31: Monthly Order Trend Analysis
-- =====================================================

SELECT
    YEAR(order_date) AS order_year,
    MONTHNAME(order_date) AS order_month,
    MONTH(order_date) AS month_number,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    MONTHNAME(order_date)
ORDER BY
    order_year,
    month_number;
    
    -- =====================================================
-- Step 32: Brand-wise Sales Performance Analysis
-- =====================================================

SELECT
    p.brand,
    COUNT(DISTINCT p.product_id) AS total_products,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.brand
ORDER BY total_revenue DESC;

-- =====================================================
-- Step 33: Product Status Analysis
-- =====================================================

SELECT
    product_status,
    COUNT(product_id) AS total_products,
    ROUND(
        COUNT(product_id) * 100.0 /
        (SELECT COUNT(*) FROM products),
        2
    ) AS product_percentage
FROM products
GROUP BY product_status
ORDER BY total_products DESC;

-- =====================================================
-- Step 34: Customer Registration Trend Analysis
-- =====================================================

SELECT
    YEAR(registration_date) AS registration_year,
    COUNT(customer_id) AS new_customers
FROM customers
GROUP BY YEAR(registration_date)
ORDER BY registration_year;

-- =====================================================
-- Step 35: Average Product Price Analysis
-- =====================================================

SELECT
    category,
    COUNT(product_id) AS total_products,
    ROUND(AVG(unit_price), 2) AS average_price,
    ROUND(MAX(unit_price), 2) AS highest_price,
    ROUND(MIN(unit_price), 2) AS lowest_price
FROM products
GROUP BY category
ORDER BY average_price DESC;

-- =====================================================
-- Step 36: Customers Spending Above Average
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    ROUND(SUM(oi.line_total), 2) AS total_spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    c.customer_id,
    c.customer_name
HAVING SUM(oi.line_total) > (
    SELECT AVG(customer_spending)
    FROM (
        SELECT
            o.customer_id,
            SUM(oi.line_total) AS customer_spending
        FROM orders o
        JOIN order_items oi
        ON o.order_id = oi.order_id
        WHERE o.order_status = 'Completed'
        GROUP BY o.customer_id
    ) AS average_spending
)
ORDER BY total_spending DESC;

-- =====================================================
-- Step 37: Category-wise Revenue Using CTE
-- =====================================================

WITH category_sales AS (
    SELECT
        p.category,
        SUM(oi.quantity) AS total_quantity_sold,
        ROUND(SUM(oi.line_total), 2) AS total_revenue
    FROM products p
    JOIN order_items oi
    ON p.product_id = oi.product_id
    JOIN orders o
    ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY p.category
)

SELECT
    category,
    total_quantity_sold,
    total_revenue
FROM category_sales
WHERE total_revenue > 1000000
ORDER BY total_revenue DESC;

-- =====================================================
-- Step 38: Product Revenue Ranking
-- =====================================================

WITH product_revenue AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        ROUND(SUM(oi.line_total), 2) AS total_revenue
    FROM products p
    JOIN order_items oi
    ON p.product_id = oi.product_id
    JOIN orders o
    ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
)

SELECT
    product_id,
    product_name,
    category,
    total_revenue,
    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank
FROM product_revenue
LIMIT 20;

-- =====================================================
-- Step 39: Running Total of Monthly Revenue
-- =====================================================

WITH monthly_sales AS (
    SELECT
        YEAR(o.order_date) AS sales_year,
        MONTH(o.order_date) AS month_number,
        MONTHNAME(o.order_date) AS sales_month,
        SUM(oi.line_total) AS monthly_revenue
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY
        YEAR(o.order_date),
        MONTH(o.order_date),
        MONTHNAME(o.order_date)
)

SELECT
    sales_year,
    sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(
        SUM(monthly_revenue) OVER (
            ORDER BY sales_year, month_number
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ), 2
    ) AS running_total
FROM monthly_sales
ORDER BY sales_year, month_number;

-- =====================================================
-- Step 40: Repeat Customer Analysis
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total), 2) AS total_spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC;

-- =====================================================
-- Step 41: Customer Retention Analysis
-- =====================================================

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS total_orders
    FROM orders
    WHERE order_status = 'Completed'
    GROUP BY customer_id
)

SELECT
    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN total_orders > 1 THEN 1
            ELSE 0
        END
    ) AS repeat_customers,

    ROUND(
        SUM(
            CASE
                WHEN total_orders > 1 THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS retention_percentage

FROM customer_orders;

-- =====================================================
-- Step 42: Revenue by Payment Method
-- =====================================================

SELECT
    o.payment_mode,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total), 2) AS total_revenue,
    ROUND(AVG(oi.line_total), 2) AS average_item_value
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY o.payment_mode
ORDER BY total_revenue DESC;

-- =====================================================
-- Step 43: State-wise Sales Performance Analysis
-- =====================================================

SELECT
    c.state,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.state
ORDER BY total_revenue DESC;

-- =====================================================
-- Step 44: Discount Impact on Sales Analysis
-- =====================================================

SELECT
    discount_percent,
    COUNT(order_item_id) AS total_order_items,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(line_total), 2) AS total_revenue
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY discount_percent
ORDER BY discount_percent;

-- =====================================================
-- Step 45: Top 10 Employees by Completed Orders
-- =====================================================

SELECT
    e.employee_id,
    e.employee_name,
    e.department,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM employees e
JOIN orders o
ON e.employee_id = o.employee_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    e.employee_id,
    e.employee_name,
    e.department
ORDER BY total_orders DESC
LIMIT 10;

-- =====================================================
-- Step 46: Top 10 Cities by Customer Count
-- =====================================================

SELECT
    city,
    state,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY
    city,
    state
ORDER BY total_customers DESC
LIMIT 10;

-- =====================================================
-- Step 47: Most Frequently Purchased Products
-- =====================================================

SELECT
    p.product_id,
    p.product_name,
    p.category,
    COUNT(DISTINCT oi.order_id) AS purchase_count,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY purchase_count DESC
LIMIT 10;

-- =====================================================
-- Step 48: Highest and Lowest Revenue Month Analysis
-- =====================================================

WITH monthly_revenue AS (
    SELECT
        YEAR(o.order_date) AS sales_year,
        MONTH(o.order_date) AS month_number,
        MONTHNAME(o.order_date) AS sales_month,
        ROUND(SUM(oi.line_total), 2) AS total_revenue
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY
        YEAR(o.order_date),
        MONTH(o.order_date),
        MONTHNAME(o.order_date)
)

SELECT
    sales_year,
    sales_month,
    total_revenue,
    CASE
        WHEN total_revenue = MAX(total_revenue) OVER ()
            THEN 'Highest Revenue'
        WHEN total_revenue = MIN(total_revenue) OVER ()
            THEN 'Lowest Revenue'
    END AS revenue_status
FROM monthly_revenue
WHERE total_revenue = (SELECT MAX(total_revenue) FROM monthly_revenue)
   OR total_revenue = (SELECT MIN(total_revenue) FROM monthly_revenue);
   
   -- =====================================================
-- Step 49: Gender-wise Sales Analysis
-- =====================================================

SELECT
    c.gender,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.gender
ORDER BY total_revenue DESC;

-- =====================================================
-- Step 50: Average Discount by Product Category
-- =====================================================

SELECT
    p.category,
    COUNT(oi.order_item_id) AS total_order_items,
    ROUND(AVG(oi.discount_percent), 2) AS average_discount,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.category
ORDER BY average_discount DESC;

-- =====================================================
-- Step 50: Average Discount by Product Category
-- =====================================================

SELECT
    p.category,
    COUNT(oi.order_item_id) AS total_order_items,
    ROUND(AVG(oi.discount_percent), 2) AS average_discount,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.category
ORDER BY average_discount DESC;

-- =====================================================
-- Step 51: Overall Business Performance Summary
-- =====================================================

SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,

    (SELECT COUNT(*) FROM employees) AS total_employees,

    (SELECT COUNT(*) FROM products) AS total_products,

    (SELECT COUNT(*) FROM orders) AS total_orders,

    (SELECT COUNT(*)
     FROM orders
     WHERE order_status = 'Completed') AS completed_orders,

    (SELECT ROUND(SUM(oi.line_total), 2)
     FROM orders o
     JOIN order_items oi
     ON o.order_id = oi.order_id
     WHERE o.order_status = 'Completed') AS total_revenue,

    (SELECT SUM(oi.quantity)
     FROM orders o
     JOIN order_items oi
     ON o.order_id = oi.order_id
     WHERE o.order_status = 'Completed') AS total_quantity_sold;
     
     -- =====================================================
-- PROJECT DOCUMENTATION
-- =====================================================

-- Project Name:
-- Retail Sales and Business Performance Analysis Using MySQL

-- Technology:
-- MySQL

-- Domain:
-- Retail Sales Analytics

-- Project Objective:
-- To analyse retail sales data and identify business
-- performance, customer behaviour, product performance,
-- revenue trends and employee performance.

-- Database Tables:
-- 1. Customers
-- 2. Employees
-- 3. Products
-- 4. Orders
-- 5. Order_Items

-- Total Records:
-- Customers: 10,000
-- Employees: 1,000
-- Products: 2,000
-- Orders: 10,000
-- Order_Items: 20,000

-- SQL Concepts Used:
-- 1. DDL and DML
-- 2. Primary Keys and Foreign Keys
-- 3. Joins
-- 4. Aggregate Functions
-- 5. GROUP BY and ORDER BY
-- 6. Subqueries
-- 7. CTE
-- 8. Window Functions
-- 9. RANK()
-- 10. Indexes

-- Key Analysis:
-- 1. Total Revenue Analysis
-- 2. Monthly and Yearly Sales Analysis
-- 3. Product Category Analysis
-- 4. Top Customers Analysis
-- 5. Employee Performance Analysis
-- 6. Payment Mode Analysis
-- 7. Customer Retention Analysis
-- 8. Product Profit Analysis
-- =====================================================

-- Verify the Final Database

SELECT
    COUNT(*) AS total_records
FROM customers;

SELECT
    COUNT(*) AS total_records
FROM employees;

SELECT
    COUNT(*) AS total_records
FROM products;

SELECT
    COUNT(*) AS total_records
FROM orders;

SELECT
    COUNT(*) AS total_records
FROM order_items;

