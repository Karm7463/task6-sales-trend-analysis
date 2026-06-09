-- ============================================================
-- Task 6: Sales Trend Analysis Using Aggregations
-- Tool: MySQL
-- Dataset: online_sales (orders table)
-- Objective: Analyze monthly revenue and order volume
-- ============================================================


-- ============================================================
-- STEP 1: Create Database & Table
-- ============================================================

CREATE DATABASE IF NOT EXISTS online_sales;
USE online_sales;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id     INT PRIMARY KEY,
    order_date   DATE NOT NULL,
    product_id   VARCHAR(10),
    amount       DECIMAL(10, 2),
    customer_id  VARCHAR(10)
);


-- ============================================================
-- STEP 2: Insert Sample Data
-- ============================================================

INSERT INTO orders (order_id, order_date, product_id, amount, customer_id) VALUES
(1001,'2023-01-05','P001',1500.00,'C101'),
(1002,'2023-01-12','P002',2300.50,'C102'),
(1003,'2023-01-18','P003',875.00,'C103'),
(1004,'2023-01-25','P001',1200.00,'C104'),
(1005,'2023-02-03','P004',3200.00,'C105'),
(1006,'2023-02-10','P002',1800.75,'C101'),
(1007,'2023-02-14','P005',950.00,'C106'),
(1008,'2023-02-20','P003',2100.00,'C107'),
(1009,'2023-02-27','P001',1350.00,'C102'),
(1010,'2023-03-04','P006',4500.00,'C108'),
(1011,'2023-03-09','P002',2750.50,'C109'),
(1012,'2023-03-15','P004',1650.00,'C110'),
(1013,'2023-03-21','P001',3100.00,'C103'),
(1014,'2023-03-28','P005',2200.00,'C104'),
(1015,'2023-04-02','P003',1400.00,'C105'),
(1016,'2023-04-08','P006',5200.00,'C106'),
(1017,'2023-04-14','P001',1750.00,'C107'),
(1018,'2023-04-19','P002',2900.00,'C108'),
(1019,'2023-04-25','P004',1100.00,'C109'),
(1020,'2023-05-01','P005',3800.00,'C110'),
(1021,'2023-05-07','P003',2450.00,'C101'),
(1022,'2023-05-13','P006',1600.00,'C102'),
(1023,'2023-05-19','P001',2950.00,'C103'),
(1024,'2023-05-26','P002',1250.00,'C104'),
(1025,'2023-06-02','P004',4100.00,'C105'),
(1026,'2023-06-08','P005',1900.00,'C106'),
(1027,'2023-06-14','P003',3300.00,'C107'),
(1028,'2023-06-20','P006',2600.00,'C108'),
(1029,'2023-06-27','P001',1450.00,'C109'),
(1030,'2023-07-03','P002',5100.00,'C110'),
(1031,'2023-07-10','P004',2800.00,'C101'),
(1032,'2023-07-16','P005',1700.00,'C102'),
(1033,'2023-07-22','P003',3600.00,'C103'),
(1034,'2023-07-29','P006',2200.00,'C104'),
(1035,'2023-08-04','P001',4800.00,'C105'),
(1036,'2023-08-11','P002',1550.00,'C106'),
(1037,'2023-08-17','P004',3900.00,'C107'),
(1038,'2023-08-23','P005',2700.00,'C108'),
(1039,'2023-08-30','P003',1350.00,'C109'),
(1040,'2023-09-06','P006',5600.00,'C110'),
(1041,'2023-09-12','P001',2100.00,'C101'),
(1042,'2023-09-18','P002',3400.00,'C102'),
(1043,'2023-09-24','P004',1800.00,'C103'),
(1044,'2023-10-01','P005',4200.00,'C104'),
(1045,'2023-10-07','P003',2550.00,'C105'),
(1046,'2023-10-13','P006',3100.00,'C106'),
(1047,'2023-10-19','P001',1950.00,'C107'),
(1048,'2023-10-25','P002',5400.00,'C108'),
(1049,'2023-11-02','P004',2300.00,'C109'),
(1050,'2023-11-08','P005',3700.00,'C110'),
(1051,'2023-11-14','P003',1600.00,'C101'),
(1052,'2023-11-20','P006',4900.00,'C102'),
(1053,'2023-11-27','P001',2800.00,'C103'),
(1054,'2023-12-04','P002',3500.00,'C104'),
(1055,'2023-12-10','P004',5800.00,'C105'),
(1056,'2023-12-16','P005',2100.00,'C106'),
(1057,'2023-12-22','P003',4300.00,'C107'),
(1058,'2023-12-28','P006',3200.00,'C108'),
(1059,'2024-01-05','P001',2600.00,'C109'),
(1060,'2024-01-11','P002',1900.00,'C110'),
(1061,'2024-01-17','P004',3800.00,'C101'),
(1062,'2024-01-23','P005',2400.00,'C102'),
(1063,'2024-02-02','P003',5100.00,'C103'),
(1064,'2024-02-08','P006',1700.00,'C104'),
(1065,'2024-02-14','P001',3300.00,'C105'),
(1066,'2024-02-20','P002',2900.00,'C106'),
(1067,'2024-02-27','P004',4600.00,'C107'),
(1068,'2024-03-05','P005',2200.00,'C108'),
(1069,'2024-03-11','P003',3700.00,'C109'),
(1070,'2024-03-17','P006',5200.00,'C110'),
(1071,'2024-03-23','P001',1800.00,'C101'),
(1072,'2024-03-29','P002',4100.00,'C102'),
(1073,'2024-04-04','P004',2700.00,'C103'),
(1074,'2024-04-10','P005',3900.00,'C104'),
(1075,'2024-04-16','P003',1500.00,'C105'),
(1076,'2024-04-22','P006',6100.00,'C106'),
(1077,'2024-04-28','P001',2300.00,'C107'),
(1078,'2024-05-05','P002',4500.00,'C108'),
(1079,'2024-05-11','P004',1950.00,'C109'),
(1080,'2024-05-17','P005',5300.00,'C110');


-- ============================================================
-- QUERY 1: Monthly Revenue and Order Volume
-- Groups by year and month, calculates total revenue
-- and distinct order count
-- ============================================================

SELECT
    EXTRACT(YEAR  FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(DISTINCT order_id)       AS total_orders,
    SUM(amount)                    AS total_revenue,
    ROUND(AVG(amount), 2)          AS avg_order_value
FROM orders
GROUP BY
    EXTRACT(YEAR  FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY
    order_year ASC,
    order_month ASC;


-- ============================================================
-- QUERY 2: Yearly Revenue Summary
-- Aggregates total revenue and order volume per year
-- ============================================================

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    COUNT(DISTINCT order_id)      AS total_orders,
    SUM(amount)                   AS total_revenue,
    ROUND(AVG(amount), 2)         AS avg_order_value
FROM orders
GROUP BY
    EXTRACT(YEAR FROM order_date)
ORDER BY
    order_year ASC;


-- ============================================================
-- QUERY 3: Top 3 Months by Revenue (across all years)
-- Uses ORDER BY + LIMIT
-- ============================================================

SELECT
    EXTRACT(YEAR  FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(DISTINCT order_id)       AS total_orders,
    SUM(amount)                    AS total_revenue
FROM orders
GROUP BY
    EXTRACT(YEAR  FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY
    total_revenue DESC
LIMIT 3;


-- ============================================================
-- QUERY 4: Revenue for a Specific Time Period
-- Filter: Year 2023 only
-- ============================================================

SELECT
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(DISTINCT order_id)       AS total_orders,
    SUM(amount)                    AS total_revenue
FROM orders
WHERE EXTRACT(YEAR FROM order_date) = 2023
GROUP BY
    EXTRACT(MONTH FROM order_date)
ORDER BY
    order_month ASC;


-- ============================================================
-- QUERY 5: Revenue by Product per Month
-- Shows which products drive monthly revenue
-- ============================================================

SELECT
    EXTRACT(YEAR  FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    product_id,
    COUNT(DISTINCT order_id)       AS total_orders,
    SUM(amount)                    AS total_revenue
FROM orders
GROUP BY
    EXTRACT(YEAR  FROM order_date),
    EXTRACT(MONTH FROM order_date),
    product_id
ORDER BY
    order_year  ASC,
    order_month ASC,
    total_revenue DESC;


-- ============================================================
-- QUERY 6: NULL Handling Demo
-- COALESCE ensures NULLs in amount are treated as 0
-- ============================================================

SELECT
    EXTRACT(YEAR  FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(DISTINCT order_id)                   AS total_orders,
    SUM(COALESCE(amount, 0))                   AS total_revenue,
    COUNT(amount)                              AS non_null_amounts,
    COUNT(*) - COUNT(amount)                   AS null_amount_count
FROM orders
GROUP BY
    EXTRACT(YEAR  FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY
    order_year  ASC,
    order_month ASC;


-- ============================================================
-- QUERY 7: Month-over-Month Revenue Change (2023)
-- Uses a subquery to compute previous month revenue
-- ============================================================

SELECT
    curr.order_month,
    curr.total_revenue                                        AS current_revenue,
    prev.total_revenue                                        AS previous_revenue,
    ROUND(curr.total_revenue - COALESCE(prev.total_revenue,0), 2) AS revenue_change
FROM (
    SELECT
        EXTRACT(MONTH FROM order_date) AS order_month,
        SUM(amount)                    AS total_revenue
    FROM orders
    WHERE EXTRACT(YEAR FROM order_date) = 2023
    GROUP BY EXTRACT(MONTH FROM order_date)
) curr
LEFT JOIN (
    SELECT
        EXTRACT(MONTH FROM order_date) AS order_month,
        SUM(amount)                    AS total_revenue
    FROM orders
    WHERE EXTRACT(YEAR FROM order_date) = 2023
    GROUP BY EXTRACT(MONTH FROM order_date)
) prev ON curr.order_month = prev.order_month + 1
ORDER BY curr.order_month ASC;
