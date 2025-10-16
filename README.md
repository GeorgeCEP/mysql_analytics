## 📂 Project Overview
This project demonstrates usage of SQL queries using **CTEs**, **window functions**, and **advanced joins** on a realistic business dataset.
The goal is to extract actionable insights from sales and customer data — replicating the kind of reporting logic used in production data marts and BI dashboards.

## 🧰 Tech Stack
- **Database:** MySQL 8.4
- **Query Language:** SQL
- **Tools:** MySQL Workbench / DBeaver / VS Code
- **Dataset:** [Chinook Database](https://github.com/lerocha/chinook-database)

## 📊 Example Business Questions
This repository contains SQL scripts that answer key analytical questions such as:
1. Top customers by total revenue
2. Monthly revenue growth with window functions
3. Average customer spend by country
4. Customer segmentation using NTILE ranking

## 🧮 Key Learnings
- Designed modular SQL queries using **CTEs** to simplify complex business logic.
- Leveraged **window functions** for running totals, growth analysis, and customer ranking.
- Practiced building reusable query templates for data marts and analytics dashboards.
- Improved query performance by understanding indexing and filtering best practices.

## 🧑‍💻 How to Run
1. Install MySQL 8.0+
2. Import the [Chinook database](https://github.com/lerocha/chinook-database)
3. Clone this repository:
   ```bash
   git clone https://github.com/GeorgeCEP/mysql_analytics.git
   cd advanced-sql-analytics-practice
   ```
4. Open the `/queries/` folder in your SQL editor and run each file sequentially.

## 📈 Future Improvements
- Add query optimization metrics (EXPLAIN ANALYZE results)
- Create Power BI dashboard connected to the SQL queries
- Expand with a custom dataset and star schema (fact & dimension tables)