# Superstore Sales Analysis Using SQL

![Superstore Sales Analysis Cover](Query_Results/cover_image.png)

A complete SQL analytics project that transforms the classic Superstore retail dataset into actionable business insights. The analysis covers customer behavior, product performance, regional trends, and customer ranking using **subqueries, CTEs, joins, aggregate functions, and window functions**.

## Highlights

- Cleaned and modeled raw retail data into a simple analytical schema.
- Built reusable SQL scripts for loading, analysis, and reporting.
- Answered 70 business questions across customer, product, regional, profit, and time-series analysis.
- Produced a final ranked customer report for executive review.
- Captured visual outputs and screenshots in `Query_Results/`.

## Project Overview

This project uses the Superstore dataset to explore:

- Which customers generate the most value
- Which products and categories perform best
- Where sales and profit are strongest or weakest
- How sales evolve over time
- How to rank customers and surface business opportunities

The workbook and SQL scripts are designed to help demonstrate practical analytical SQL skills on a realistic retail dataset.

## Dataset

The source data used in this workspace is the Superstore CSV file located at:

- `dataset/Superstore.csv`

The dataset includes common retail fields such as:

- Order and ship details
- Customer information
- Product details
- Sales, quantity, discount, and profit
- Geography fields such as region, state, and city

## Tools and Technologies

| Technology | Purpose |
|---|---|
| SQL | Data analysis and reporting |
| SQLite / SQL-compatible engine | Query execution and relational modeling |
| Python | Notebook-based workflow and data handling |
| Jupyter Notebook | Interactive analysis and result inspection |
| CSV | Raw source data |
| Git / GitHub | Version control and project sharing |

## Project Workflow

1. Load the raw CSV into a staging table.
2. Create normalized tables for customers, products, and orders.
3. Populate the analytical tables from the raw dataset.
4. Run subquery, CTE, window function, and business analysis scripts.
5. Export key outputs and screenshots into `Query_Results/`.
6. Compile the final customer ranking report.

## Database Design

### Raw staging table

#### `superstore_raw`
Temporary landing table for importing the CSV exactly as received.

### Analytical tables

#### `customers`
Stores customer identity and location details.

#### `products`
Stores product name, category, and sub-category information.

#### `orders`
Stores transactional sales facts such as date, quantity, discount, and profit.

## SQL Scripts

The SQL logic is organized into focused files:

| File | Purpose |
|---|---|
| `SQL_Scripts/01_create_tables.sql` | Create raw and normalized tables |
| `SQL_Scripts/02_insert_data.sql` | Populate normalized tables from the raw staging table |
| `SQL_Scripts/03_subqueries.sql` | Solve analysis questions using subqueries |
| `SQL_Scripts/04_cte_queries.sql` | Solve analysis questions using CTEs |
| `SQL_Scripts/05_window_functions.sql` | Apply ranking and running-total window functions |
| `SQL_Scripts/06_business_queries.sql` | Answer business questions across customers, products, region, profit, and trends |
| `SQL_Scripts/07_final_report_query.sql` | Produce the final ranked customer report |

## Analysis Covered

### Customer analysis

- Top and bottom customers by sales
- Customers with a single order
- Customers with above-average sales
- Highest-profit customer
- Highest-order-value customer
- Customer contribution percentage

### Product analysis

- Top and bottom products by sales
- Top products by profit
- Most and least sold products
- Category and sub-category performance
- Loss-making products

### Regional analysis

- Best and worst performing regions
- State and city performance
- Top cities by sales and profit

### Profit and trend analysis

- Total and average profit
- Monthly and yearly sales trends
- Running sales and profit totals
- Best and worst months

### Advanced SQL techniques

- Correlated and nested subqueries
- Common Table Expressions
- `RANK()`
- `DENSE_RANK()`
- `ROW_NUMBER()`
- Running totals with window functions

## Notebook

The notebook `Superstore_Sales_Analysis_SQL.ipynb` provides an interactive version of the project workflow and analysis. It is useful for:

- loading and inspecting the dataset
- validating SQL outputs
- reviewing intermediate analysis tables
- documenting key results with charts and tables

## Screenshots and Outputs

The `Query_Results/` folder contains the project visuals and exported outputs. The gallery below includes the screenshots saved with the project.

### Project cover and final output

- `cover_image.png`

	![Project cover image](Query_Results/cover_image.png)

- `final_report.png`

	![Final report screenshot](Query_Results/final_report.png)

### Setup and table creation

- `database_created.png`

	![Database created screenshot](Query_Results/database_created.png)

- `table_info.png`

	![Table info screenshot](Query_Results/table_info.png)

- `customer_product_table_info.png`

	![Customer and product table info screenshot](Query_Results/customer_product_table_info.png)

- `oredr_table.png`

	![Orders table screenshot](Query_Results/oredr_table.png)

- `final_assignment.png`

	![Final assignment screenshot](Query_Results/final_assignment.png)

### Subquery screenshots

- `subquery_order.png`

	![Subquery order screenshot](Query_Results/subquery_order.png)

- `subquesry_profit_gathering.png`

	![Profit gathering subquery screenshot](Query_Results/subquesry_profit_gathering.png)

- `suqesry3.png`

	![Subquery 3 screenshot](Query_Results/suqesry3.png)

- `subqrey_highest_salry.png`

	![Highest salary subquery screenshot](Query_Results/subqrey_highest_salry.png)

### CTE screenshots

- `cte_1.png`

	![CTE 1 screenshot](Query_Results/cte_1.png)

- `cte_2.png`

	![CTE 2 screenshot](Query_Results/cte_2.png)

- `cte_highest_sales.png`

	![CTE highest sales screenshot](Query_Results/cte_highest_sales.png)

- `cte_row_number.png`

	![CTE row number screenshot](Query_Results/cte_row_number.png)

### Business analysis screenshots

- `business_analysis.png`

	![Business analysis screenshot](Query_Results/business_analysis.png)

- `business_on_product.png`

	![Business on product screenshot](Query_Results/business_on_product.png)

- `business_top_less_performaer.png`

	![Business top / less performer screenshot](Query_Results/business_top_less_performaer.png)

- `business_2.png`

	![Business 2 screenshot](Query_Results/business_2.png)

- `business_3.png`

	![Business 3 screenshot](Query_Results/business_3.png)

- `business_4.png`

	![Business 4 screenshot](Query_Results/business_4.png)

## How to Run

1. Open the project in your SQL tool or Jupyter environment.
2. Load `dataset/Superstore.csv` into `superstore_raw`.
3. Run `SQL_Scripts/01_create_tables.sql`.
4. Run `SQL_Scripts/02_insert_data.sql`.
5. Execute the remaining SQL scripts in order.
6. Review exported query outputs in `Query_Results/`.

## Compatibility Notes

The scripts are written in a mostly portable SQL style, but a few functions may need small adjustments depending on the database engine:

- `FETCH FIRST n ROWS ONLY` may need to become `LIMIT n` in MySQL.
- `FETCH FIRST` may need to become `TOP n` in SQL Server.
- Date functions such as `DATE_TRUNC` and `EXTRACT` can differ slightly between engines.

## Key Insights

- A small group of customers contributes a large share of total sales.
- Technology products and certain sub-categories perform especially well.
- Sales and profit trends are not always perfectly aligned.
- Regional performance varies significantly across states and cities.
- Ranking and window functions make it easy to surface top performers.

## Final Report

The final report query returns:

- Customer Name
- Total Sales
- Rank

This provides a clean ranked view of customer performance for business stakeholders.

## Future Enhancements

- Interactive dashboard in Power BI or Tableau
- Automated refresh and reporting pipeline
- MySQL or SQL Server deployment version
- Predictive sales and profit forecasting

## Author

**Sanni Kumar Gupta**  
B.Tech Computer Science Engineering  
MERN Stack Developer | SQL Developer | Data Analytics Enthusiast

## Project Status

Completed

---

If you found this project useful, feel free to give it a star ⭐
