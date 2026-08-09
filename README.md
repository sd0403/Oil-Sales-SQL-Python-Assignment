# Oil-Sales-SQL-Python-Assignment
SQL and Python Data Cleaning Assignment using Oil Sales Dataset

# Oil Sales Data Analysis and Cleaning Project

## Project Overview

This project demonstrates the complete workflow of designing a relational database, performing SQL analysis, validating referential integrity, exporting query results, and cleaning the exported data using Python (Pandas).

The project uses a public oil sales dataset containing approximately 2,000 records. The dataset was normalized into multiple relational tables using Primary Key and Foreign Key relationships, analyzed with SQL queries, exported as CSV, and cleaned using Python.

---

# Project Structure

```text
Oil_Sales_Project/
│
├── part1/
│   ├── oil_sales.sql
│   └── README.md
│
├── part2/
│   ├── task4_inner_join.csv
│   └── README.md
│
├── part3/
│   ├── data_cleaning.py
│   ├── oil_sales_cleaned.csv
│   ├── outlier_report.csv
│   └── README.md
│
└── README.md
```

---

# Dataset Information

* Dataset: Oil Sales Dataset (Public Dataset)
* Number of Rows: Approximately 2,000
* Number of Columns: 13 original columns
* Additional Column Created:

  * `sales_date` (DATE)

---

# Database Schema

The database contains two relational tables.

## Products Table (Parent Table)

| Column       | Description                  |
| ------------ | ---------------------------- |
| product_id   | Primary Key (AUTO_INCREMENT) |
| sku          | Product SKU                  |
| brand        | Brand Name                   |
| class        | Product Category             |
| size         | Product Size                 |
| manufacturer | Manufacturer                 |

---

## Sales Table (Child Table)

| Column        | Description                      |
| ------------- | -------------------------------- |
| sales_id      | Primary Key (AUTO_INCREMENT)     |
| product_id    | Foreign Key referencing Products |
| city          | City                             |
| store_name    | Store Name                       |
| price_bracket | Price Category                   |
| sales_date    | Date                             |
| value_sales   | Sales Value                      |
| volume_sales  | Sales Volume                     |
| average_price | Average Price                    |

---

# Primary Key and Foreign Key Relationship

The relationship between the two tables is:

```
Products
---------
product_id (PRIMARY KEY)
        │
        │
        ▼
Sales
---------
product_id (FOREIGN KEY)
```

This creates a **One-to-Many (1:M)** relationship where one product can appear in multiple sales records.

---

# SQL Tasks Completed

## Task 2

The SQL file includes all required query types, including:

* SELECT
* WHERE
* ORDER BY
* Aggregate Functions
* GROUP BY
* HAVING
* Subqueries
* COUNT(DISTINCT)
* Referential Integrity Checks

All queries execute successfully on the project schema.

---

## Task 3 – GROUP BY and HAVING

GROUP BY and HAVING queries were implemented to summarize business metrics and filter grouped results.

Example:

* Total sales by city
* Total sales by product
* HAVING clause to filter aggregated values

---

## Task 4 – JOIN Operations

Two join queries were implemented.

### INNER JOIN

The INNER JOIN combines products and sales where matching product IDs exist in both tables.

Reason for using INNER JOIN:

* Returns only valid matching records.
* Demonstrates the relationship between Primary Key and Foreign Key.
* Suitable for exporting complete sales information.

---

### LEFT JOIN

The LEFT JOIN returns every product, including products without matching sales records.

Reason for using LEFT JOIN:

* Useful for identifying products that have no sales.
* Demonstrates understanding of unmatched records.

---

# Task 5 – Referential Integrity Validation

Three validation queries were executed before performing analysis.

## 1. COUNT(DISTINCT)

A COUNT(DISTINCT product_id) query was executed to determine the number of unique products appearing in the Sales table.

Purpose:

* Initial sanity check
* Confirms product diversity

---

## 2. GROUP BY Child Count

A GROUP BY query counted the number of sales for each product.

Purpose:

* Determine whether the relationship is One-to-One or One-to-Many.

Result:

The database represents a **One-to-Many relationship**, where one product can have multiple sales.

---

## 3. Orphan Check

An orphan check was performed using a LEFT JOIN.

Purpose:

Detect child rows whose foreign key has no matching parent row.

Result:

No orphan records were found.

Therefore, referential integrity was successfully maintained.

---

# Foreign Key Enforcement

This project was implemented using **MySQL**, which enforces foreign key constraints.

An invalid INSERT using a non-existent `product_id` was attempted and correctly rejected by MySQL, confirming that referential integrity is enforced.

> **Note:** The SQLite-specific requirement (`PRAGMA foreign_keys = ON`) is not applicable because this project uses MySQL.

---

# CSV Export

The result of the INNER JOIN query was exported successfully as:

```
task4_inner_join.csv
```

The exported CSV was later loaded into Python using Pandas for data cleaning and analysis.

---

# Python Data Cleaning

The exported CSV was cleaned using Python (Pandas).

The following steps were completed.

## Missing Value Analysis

Missing values were calculated for every column using:

```python
df.isnull().sum()
```

The percentage of missing values for every column was also reported.

---

## Imputation Strategy

### Numeric Columns

Missing values were replaced using the **Median**.

Numeric columns included:

* value_sales
* volume_sales
* average_price

### Justification

Median was selected because business metrics may contain extreme values (outliers). Unlike the mean, the median is less sensitive to these extreme observations and therefore provides a more robust estimate.

---

### Categorical Columns

Missing categorical values were replaced with:

```
unknown
```

This preserves all records while clearly indicating unavailable values.

---

## Validation

After imputation:

```python
df.isnull().sum()
```

returned zero missing values for every column.

---

# Duplicate Removal

Duplicate rows were identified using:

```python
df.drop_duplicates()
```

The script prints:

* Number of rows before duplicate removal
* Number of rows after duplicate removal

This verifies whether duplicate records existed and confirms their removal.

---

# Outlier Analysis

## Filtering Rule

Outlier detection was performed only on **continuous numeric measures**.

Included columns:

* value_sales
* volume_sales
* average_price

Excluded columns:

* product_id
* sales_id
* sku
* city
* manufacturer
* brand
* class
* size
* store_name
* price_bracket
* year
* month

Reason for exclusion:

* ID columns are identifiers and cannot be statistical outliers.
* Text and categorical columns do not support numerical outlier analysis.
* Discrete time fields (`year`, `month`) are not continuous business measures.

---

# IQR Method

For every continuous numeric column:

* Q1
* Q3
* IQR
* Lower Fence
* Upper Fence

were calculated.

Rows outside the lower and upper fences were counted as outliers.

---

# Z-Score Method

For every continuous numeric column:

```
Z = (x - mean) / standard deviation
```

Rows satisfying:

```
|Z| > 3
```

were flagged as outliers.

---

# Comparison of IQR and Z-Score

Both methods were executed for:

* value_sales
* volume_sales
* average_price

The number of outliers detected by each method was reported in `outlier_report.csv`.

### Why the Counts May Differ

The IQR method is based on the middle 50% of the data and is robust to skewed distributions and extreme values.

The Z-score method relies on the mean and standard deviation, making it more sensitive to extreme values and better suited to approximately normal distributions.

Therefore, the two methods may identify different numbers of outliers for the same column.

---

# Technologies Used

* MySQL Workbench
* SQL
* Python
* Pandas
* Visual Studio Code
* Git & GitHub

---

# Repository Contents

This repository includes:

* SQL file containing all required SQL queries
* Exported CSV generated from the INNER JOIN
* Python data cleaning script
* Cleaned dataset
* Outlier analysis report
* README documentation

---

# Conclusion

This project demonstrates:

* Relational database design using Primary and Foreign Keys
* SQL querying and joins
* Referential integrity validation
* Data export to CSV
* Data cleaning using Pandas
* Missing value handling
* Duplicate removal
* Outlier detection using both IQR and Z-score methods
* Documentation of methodology and results
