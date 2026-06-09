# Task 6 — Sales Trend Analysis Using Aggregations

**Elevate Labs Data Analyst Internship**

---

## Objective

Analyze monthly revenue and order volume from an online sales dataset using SQL aggregation functions.

---

## Tools Used

- **MySQL** (compatible with MySQL 5.7+/8.0+)

---

## Dataset

**Table:** `orders` (inside `online_sales` database)

| Column      | Type           | Description                  |
|-------------|----------------|------------------------------|
| order_id    | INT (PK)       | Unique order identifier      |
| order_date  | DATE           | Date the order was placed    |
| product_id  | VARCHAR(10)    | Product identifier           |
| amount      | DECIMAL(10,2)  | Order amount in currency     |
| customer_id | VARCHAR(10)    | Customer identifier          |

The dataset covers **80 orders** spanning **January 2023 – May 2024** across 6 products and 10 customers.

A ready-to-use CSV is included: `online_sales_dataset.csv`

---

## Files

| File | Description |
|------|-------------|
| `sales_trend_analysis.sql` | Main SQL script — schema, data, and all 7 queries |
| `online_sales_dataset.csv` | Sample dataset (80 rows) |
| `query_results.md` | Expected output tables for all queries |
| `README.md` | This file |

---

## How to Run

1. Open **MySQL Workbench** (or any MySQL client).
2. Run the full `sales_trend_analysis.sql` file:
   ```
   source /path/to/sales_trend_analysis.sql
   ```
   Or paste and execute it directly in the query editor.
3. Each query is clearly labelled — run them individually or all at once.

---

## Queries Covered

| # | Query | Concept |
|---|-------|---------|
| 1 | Monthly Revenue & Order Volume | `EXTRACT`, `GROUP BY`, `SUM`, `COUNT(DISTINCT)` |
| 2 | Yearly Revenue Summary | Annual aggregation |
| 3 | Top 3 Months by Revenue | `ORDER BY ... DESC`, `LIMIT` |
| 4 | 2023 Revenue by Month | `WHERE` with `EXTRACT(YEAR)` |
| 5 | Revenue by Product per Month | Multi-column `GROUP BY` |
| 6 | NULL Handling Demo | `COALESCE`, `COUNT(col)` vs `COUNT(*)` |
| 7 | Month-over-Month Change | Self-join subquery |

---

## Key Insights

- **December 2023** was the highest revenue month (₹18,900)
- **October & December 2023** are the Top 2 months by revenue
- Revenue shows a clear **upward trend** from Jan–Dec 2023
- **P006** consistently appears in high-revenue months

---

## Interview Q&A

**1. How do you group data by month and year?**
Use `EXTRACT(YEAR FROM date_col)` and `EXTRACT(MONTH FROM date_col)` in both `SELECT` and `GROUP BY`.

**2. What's the difference between `COUNT(*)` and `COUNT(DISTINCT col)`?**
`COUNT(*)` counts all rows including duplicates and NULLs. `COUNT(DISTINCT col)` counts only unique non-NULL values in that column.

**3. How do you calculate monthly revenue?**
```sql
SELECT EXTRACT(MONTH FROM order_date), SUM(amount)
FROM orders
GROUP BY EXTRACT(MONTH FROM order_date);
```

**4. What are aggregate functions in SQL?**
Functions that operate on a set of rows and return a single value — e.g., `SUM()`, `COUNT()`, `AVG()`, `MIN()`, `MAX()`. Used with `GROUP BY` to compute metrics per group.

**5. How to handle NULLs in aggregates?**
Most aggregate functions (like `SUM`, `AVG`) ignore NULLs automatically. To explicitly treat NULL as 0, use `COALESCE(col, 0)`. Use `COUNT(col)` (not `COUNT(*)`) to count only non-NULL values.

**6. What's the role of `ORDER BY` and `GROUP BY`?**
- `GROUP BY` collapses rows into groups based on column values — required for aggregation.
- `ORDER BY` sorts the final result set. It does not affect grouping, only presentation.

**7. How do you get the top 3 months by sales?**
```sql
SELECT EXTRACT(YEAR FROM order_date) AS yr,
       EXTRACT(MONTH FROM order_date) AS mo,
       SUM(amount) AS revenue
FROM orders
GROUP BY yr, mo
ORDER BY revenue DESC
LIMIT 3;
```

---

## Author

**Karmveer Kumar**
Data Analyst Intern — Elevate Labs
