# Superstore Business Performance Analysis (SQL)

An end-to-end SQL-based data analysis project focused on auditing data integrity, evaluating financial performance, extracting customer/operational insights, and executing time-series trend analysis on transactional retail data.

## 📌 Project Overview
This project transforms raw transactional data from a standard "Superstore" dataset into actionable business intelligence. The analysis spans six critical business dimensions:
1. **Data Integrity & Quality Checks:** Auditing for missing fields and duplicate line items.
2. **High-Level Financial Metrics:** Calculating aggregate revenue, absolute profit, and calculating sub-category profit margins.
3. **Customer & Operational Insights:** Identifying high-value customers, segment behavior, shipping efficiency, and average fulfillment timelines.
4. **Regional & Geographic Analysis:** Mapping profitability and discount strategy by region and state.
5. **Profit Loss & Risk Analysis:** Isolating unprofitable item configurations and identifying revenue-generating outliers.
6. **Time-Series Trend Analysis:** Tracking year-over-year growth and examining monthly sales seasonality.

---

## 🛠️ Key Optimizations & Technical Fixes
The original analysis script was refactored and optimized to ensure enterprise-grade stability and cross-dialect portability:

* **Safeguarded Against Division-by-Zero:** Implemented `NULLIF(SUM(sales), 0)` within the profit margin calculations to prevent query crashes during zero-sales or full-return edge cases.
* **Accurate Order Metrics:** Corrected a common analytical flaw by switching from `COUNT(*)` to `COUNT(DISTINCT \`order id\`)`. This distinguishes unique customer orders from individual product line items, preventing artificial metric inflation.
* **SQL Dialect Portability:** Refactored `GROUP BY` clauses in time-series queries to group directly by date transformations (`YEAR()` / `MONTH()`) rather than select aliases, ensuring strict ANSI SQL compliance across MySQL, PostgreSQL, and SQL Server.
* **Query Capping Control:** Fixed a logical leak in risk metrics by applying a strict `LIMIT 1` constraint to isolate the exact single transaction yielding the highest revenue.

---

## 📂 Repository Structure
```text
├── SUPERSTORE.sql      # Fully optimized and bug-fixed SQL analysis script
└── README.md           # Documentation and optimization log
