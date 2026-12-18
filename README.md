# Sales Analysis Project

# Project Overview
This project focuses on analyzing sales data to identify business trends, understand customer behaviour, and generate useful insights.

# Tools Used
- Microsoft Excel
- MySQL
- Power BI
- Git and GitHub

# Project Objectives
- Analyze sales performance.
- Identify top-performing products.
- Understand customer purchasing patterns.
- Track revenue and profit.
- Create interactive dashboards.

# Project Structure
- Data – Raw and cleaned datasets ('Data/Sales_Analysis_Data.xslx').
- Excel – Excel analysis and dashboards ('Excel/Sales_Analysis.xslx').
- SQL – SQL queries and analysis.
- Power-BI – Power BI reports and dashboards.

## SQL Analysis ('sales_project_bd')

- **Database & Table:** 'sales_data' ('city', 'salesperson', 'total_sales', 'total_profit')
- **Queries Covered ('SQL/sales_analysis.sql'):**
  - City-wise total sales and profit
  - Salesperson-wise total sales, profit, and profit margin % (ranked by sales and by margin)
  - Data quality checks ('NULL' count, row count, and duplicate detection)
  - 'HAVING' filter for high-sales cities ('>= 500000')
- **Key Takeaways:** Top city by sales is Bhopal (₹9,72,450.00 sales, ₹1,77,010.00 profit, ~18.20% margin); top salesperson is Diya (₹12,82,310.00 sales, ₹2,59,110.00 profit, 20.21% profit margin); highest city-level margin in the city table is Delhi (~23.57%, ₹1,05,845.00 / ₹4,49,015.00). Data quality check passed with 9 total rows and 0 null rows.
- **Output Proof:** 'screenshots/ (city-wise sales and profit, salesperson profit margin ranking, and row/null quality check)

# Project Status
SQL analysis queries completed; Excel & Power BI in progress 🚀
'''[cite: 2, 3, 4, 5, 6]
