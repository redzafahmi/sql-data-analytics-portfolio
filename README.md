# sql-data-analytics-portfolio

A complete SQL data analytics project using **MySQL** focused on exploring, analyzing, and generating business insights from sales data.

This project demonstrates both **Exploratory Data Analysis (EDA)** and **Advanced Data Analytics** techniques using SQL queries and reporting.

---

# Project Overview

This project analyzes sales, customer, and product data using SQL.

The analysis is divided into two main sections:

- Exploratory Data Analysis (EDA)
- Advanced Data Analytics

The project also includes:
- Customer performance reports
- Product performance reports
- Raw CSV datasets for reproducibility and practice

---

# Technologies Used

- MySQL
- SQL
- CSV Dataset Files

---

# Dataset Files

| File | Description |
|---|---|
| `dim_customers.csv` | Customer dimension data |
| `dim_products.csv` | Product dimension data |
| `fact_sales.csv` | Sales transaction data |

---

# Project Structure

```bash
├── Exploratory Data Analysis
│   ├── database_exploration.sql
│   ├── dimension_exploration.sql
│   ├── date_exploration.sql
│   ├── measure_exploration.sql
│   ├── magnitude_exploration.sql
│   └── ranking_analysis.sql
│
├── Advanced Data Analytics
│   ├── change_over_time_analysis.sql
│   ├── cumulative_analysis.sql
│   ├── performance_analysis.sql
│   ├── part_to_whole_analysis.sql
│   └── data_segmentation.sql
│
├── customer_report.sql
├── product_report.sql
│
├── dim_customers.csv
├── dim_products.csv
└── fact_sales.csv
