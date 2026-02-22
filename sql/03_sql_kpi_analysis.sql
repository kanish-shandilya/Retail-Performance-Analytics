/* ============================================================
   PROJECT: Enterprise Retail Revenue & Customer Intelligence
   DATABASE: retail_analytics_db
   TABLE: fact_retail_transactions

   OBJECTIVE:
   Perform structured KPI analysis using PostgreSQL.

   This script demonstrates:
   - Data validation
   - Revenue KPIs
   - Refund analysis
   - Time-based performance
   - Customer analytics
   - Ranking & contribution logic

   Author: Kanish Shandilya
   ============================================================ */


/* 1.1 Confirm total row count
   Purpose: Ensure data loaded correctly */

SELECT COUNT(*) AS total_rows
FROM fact_retail_transactions;


/* 1.2 Revenue integrity check
   Purpose:
   - Ensure refunds exist (negative revenue)
   - Validate overall revenue range */

SELECT 
    MIN(revenue) AS min_revenue,
    MAX(revenue) AS max_revenue,
    SUM(revenue) AS total_net_revenue
FROM fact_retail_transactions;


/* 2.1 Net Revenue
   Definition: Total revenue including refunds */

SELECT SUM(revenue) AS net_revenue
FROM fact_retail_transactions;


/* 2.2 Gross Revenue
   Definition: Revenue from positive transactions only */

SELECT SUM(revenue) AS gross_revenue
FROM fact_retail_transactions
WHERE revenue > 0;


/* 2.3 Total Refund Impact
   Definition: Revenue lost due to returns */

SELECT SUM(revenue) AS total_refund_impact
FROM fact_retail_transactions
WHERE revenue < 0;


/* 2.4 Refund Transaction Rate (%)
   Definition:
   Percentage of transactions that were refunds */

SELECT 
    ROUND(
        (SUM(CASE WHEN revenue < 0 THEN 1 ELSE 0 END)::decimal
        / COUNT(*)) * 100,
    2) AS refund_transaction_rate_percent
FROM fact_retail_transactions;


/* 3.1 Monthly Revenue Trend
   Purpose: Track revenue growth over time */

SELECT 
    year_month,
    SUM(revenue) AS monthly_revenue
FROM fact_retail_transactions
GROUP BY year_month
ORDER BY year_month;


/* 3.2 Monthly Order Volume
   Definition: Count of unique invoices per month */

SELECT 
    year_month,
    COUNT(DISTINCT invoice) AS total_orders
FROM fact_retail_transactions
GROUP BY year_month
ORDER BY year_month;


/* 3.3 Average Order Value (AOV)
   Definition:
   Total revenue per month / total orders per month */

SELECT 
    year_month,
    SUM(revenue) / COUNT(DISTINCT invoice) AS average_order_value
FROM fact_retail_transactions
GROUP BY year_month
ORDER BY year_month;


/* 4.1 Unique Customers
   Only known customers are counted */

SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM fact_retail_transactions
WHERE customer_id IS NOT NULL;


/* 4.2 Top 10 Customers by Revenue */

SELECT 
    customer_id,
    SUM(revenue) AS total_customer_revenue
FROM fact_retail_transactions
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY total_customer_revenue DESC
LIMIT 10;


/* 4.3 Repeat Customers
   Definition:
   Customers with more than one unique invoice */

SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT customer_id
    FROM fact_retail_transactions
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
    HAVING COUNT(DISTINCT invoice) > 1
) sub;


/* 5.1 Revenue by Country */

SELECT 
    country,
    SUM(revenue) AS country_revenue
FROM fact_retail_transactions
GROUP BY country
ORDER BY country_revenue DESC;


/* 5.2 Country Contribution %
   Definition:
   Country revenue / total revenue */

SELECT 
    country,
    SUM(revenue) AS country_revenue,
    ROUND(
        (SUM(revenue) / 
         (SELECT SUM(revenue) FROM fact_retail_transactions)
        )::decimal * 100,
    2) AS contribution_percent
FROM fact_retail_transactions
GROUP BY country
ORDER BY country_revenue DESC;


/* 6 Rank Top Customers by Revenue */

SELECT 
    customer_id,
    SUM(revenue) AS total_revenue,
    RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank
FROM fact_retail_transactions
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY revenue_rank
LIMIT 10;


/* ------------------------------------------------------------
  7 Rank Top Customers by Revenue
   Purpose:
   Identify highest revenue-generating customers
------------------------------------------------------------ */

SELECT 
    customer_id,
    SUM(revenue) AS total_customer_revenue,
    RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank
FROM fact_retail_transactions
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY revenue_rank
LIMIT 10;

