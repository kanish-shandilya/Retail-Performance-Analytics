# Enterprise Retail Revenue & Customer Intelligence Analytics

## 📌 Project Overview

This project simulates a real-world enterprise business intelligence scenario for an international retail company operating between 2009–2011.

The objective was to design and implement an end-to-end analytics pipeline to:

* Monitor revenue performance
* Measure refund impact
* Analyze customer profitability
* Track geographic revenue concentration
* Evaluate repeat customer behavior

The project was built with a structured analytics workflow, combining data engineering, SQL-based KPI modeling, and executive dashboard reporting.

---

## 🎯 Business Objectives

The simulated retail leadership team wanted to answer:

* What is the company’s true net revenue?
* How much revenue is lost due to refunds?
* Is revenue growing over time?
* Which countries drive the majority of revenue?
* How concentrated is revenue among top customers?
* What is the repeat customer rate?

This project delivers structured answers to those questions.

---

## 🏗 Architecture & Workflow

The project follows a clean analytics pipeline:

**Raw Excel (Online Retail II)**
→ Data Cleaning & Feature Engineering (Python / Pandas)
→ Structured Storage (PostgreSQL)
→ KPI Modeling & SQL Analysis
→ Executive Reporting (Power BI Dashboard)

This reflects a real-world BI workflow.

---

## 📂 Dataset

Source: Online Retail II dataset
Transactions: ~1,076,000+ rows
Time Period: 2009–2011
Granularity: Transaction-level retail sales

Key Columns:

* Invoice
* Stock Code
* Quantity
* Unit Price
* Customer ID
* Country
* Invoice Date



The original dataset is excluded from this repository due to size limitations. A representative sample dataset is included for reference.

---

## 🧹 Data Preparation & Cleaning

Data cleaning was performed in Python using Pandas.

Key cleaning steps included:

* Combining multiple sheets into a unified dataset
* Removing duplicate transactions
* Handling missing Customer IDs
* Identifying refund transactions (negative quantity)
* Removing invalid price entries
* Creating engineered features:

  * Revenue = Quantity × Unit Price
  * Transaction Type (Sale / Return)
  * Customer Type
  * Year, Month, and Date features

The cleaned dataset was exported and loaded into PostgreSQL for structured querying.

---

## 🗄 Database Layer (PostgreSQL)

A dedicated database was created:

`retail_analytics_db`

Primary fact table:

`fact_retail_transactions`

SQL analysis included:

* Net vs Gross Revenue calculation
* Refund impact analysis
* Monthly revenue aggregation
* Average Order Value (AOV)
* Unique & repeat customer calculation
* Country-level revenue contribution
* Customer revenue ranking

The SQL file contains ~15 structured analytical queries demonstrating aggregation, filtering, subqueries, and ranking logic.

---

## 📊 Power BI Dashboard

A two-page executive dashboard was developed:

### Page 1 — Executive Overview

* Net Revenue
* Refund Impact
* Refund Rate
* Monthly Revenue Trend
* Revenue by Country

### Page 2 — Customer Intelligence

* Unique Customers
* Repeat Customers
* Repeat Customer Rate
* Average Order Value (AOV)
* Top 10 Customers by Revenue

The dashboard is designed for stakeholder-level reporting with clean formatting and minimal visual clutter.

---

## 📈 Key Business Insights

* Net revenue over the 3-year period exceeds $19M.
* Refunds account for approximately 7% of gross revenue, representing significant revenue leakage.
* Revenue is heavily concentrated in the UK market, indicating geographic dependency risk.
* A limited number of high-value customers contribute a disproportionate share of revenue.
* Repeat customer rate suggests moderate retention strength but potential for loyalty program improvement.

---

## 🛠 Technology Stack

* Python (Pandas, Jupyter Notebook)
* PostgreSQL
* SQL
* Power BI
* Excel (source data)

---

## 💼 Skills Demonstrated

This project demonstrates:

* Data Cleaning & Transformation
* Feature Engineering
* SQL Querying & KPI Modeling
* Business Metric Definition
* Revenue & Profitability Analysis
* Customer Segmentation Logic
* Dashboard Development
* Executive Reporting

---

## 🚀 Conclusion

This project showcases the ability to:

* Build an end-to-end analytics workflow
* Translate raw transaction data into business insights
* Structure KPIs for executive decision-making
* Combine Python, SQL, and BI tools into a cohesive analytics system

It reflects practical, job-ready skills relevant to:

* Data Analyst
* Business Analyst
* Reporting Analyst
* Retail Analytics Roles


