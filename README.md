[README.md](https://github.com/user-attachments/files/36877142/README.md)
# Flight Performance Analysis — August 2024

**Mark Rappaport**  
Georgetown University | M.S. in Data Science & Analytics  
Database Systems & SQL | Fall 2026

## Project Overview
This project, completed for Georgetown's Database Systems & SQL course, analyzes flight delays, cancellations, and performance across airports and airlines in August 2024.

The analysis was conducted using SQL queries against a MySQL database containing 619,025 flight records. The database was originally configured using AWS EC2 and RDS, and the findings were visualized using Python's Matplotlib library.

## Project Website
[View the full analysis and findings](https://mrappaport03.github.io/flight-trends-august-2024/).

## Data Sources
The data were obtained from the **Bureau of Transportation Statistics'** Reporting Carrier On-Time Performance dataset.

- **Time Period:** August 2024
- **Dataset:** 619,025 flight records
- **Database Structure:** One fact table and six dimension tables

Additional information on data sources, field definitions,
and dimension tables can be found in the
[Data README](data/README.md).

## Database Implementation
- **AWS EC2:** Configured a cloud computing instance to access and import flight performance data into MySQL.
- **AWS RDS:** Configured a managed MySQL database hosted on AWS.
- **MySQL Database Configuration:** Implemented a relational database using one fact table and six dimension tables with predefined column names, data types, and lookup table primary keys.
- **Data Ingestion:** Imported a 267 MB flight performance CSV and six dimension CSVs into their respective MySQL tables.
- **Local Implementation:** Recreated the database on a local MySQL server to validate SQL queries and ensure continued access independent of AWS.

## Analytical Methodology
- Used SQL joins, aggregations, common table expressions (CTEs), subqueries, and window functions to analyze flight performance and calculate rolling averages.
- Used Python's pandas library to clean and transform query results and Matplotlib to visualize findings.
- Developed a Quarto website to present analytical findings, hosted through GitHub Pages.

## Repository Structure

| Directory | Description |
|---|---|
| `data/` | Dimension tables, data sources, and official BTS documentation |
| `notebooks/` | Python data processing and visualization notebook |
| `outputs/images/` | Visualizations generated using Matplotlib |
| `outputs/query_results/` | CSV files containing exported SQL query results |
| `sql/` | MySQL table creation scripts and analytical queries |

## Reproducibility
The Python notebook (`notebooks/flight_analysis.ipynb`) can be executed using the exported SQL query results included in this repository, without requiring access
to the original MySQL database. Python, pandas, and Matplotlib are required.

## Technologies
MySQL · SQL · AWS EC2 · AWS RDS · Python · pandas · Matplotlib · Quarto · Git/GitHub
