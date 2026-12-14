# Global AI Layoffs & Job Market Pulse

## Project Overview
This project analyzes global company layoffs, AI-related workforce reductions, and labor market indicators using MySQL.

The objective is to identify layoff trends across companies, industries, countries, funding stages, and compare AI companies with non-AI companies.

## Tools & Technologies
- MySQL 8.0
- MySQL Workbench
- SQL
- CSV Datasets
- GitHub

## Datasets
The project uses four datasets:

1. `layoffs_events.csv`
2. `global_labor_indicators.csv`
3. `news_sentiment.csv`
4. `us_labor_indicators.csv`

## Project Structure

```text
Global_AI_Layoffs_Project/
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_exploration.sql
│   ├── 03_data_cleaning.sql
│   ├── 04_exploratory_analysis.sql
│   ├── 05_business_analysis.sql
│   ├── 06_advanced_window_functions.sql
│   └── 07_decile_analysis.sql
│
├── datasets/
│   ├── layoffs_events.csv
│   ├── global_labor_indicators.csv
│   ├── news_sentiment.csv
│   └── us_labor_indicators.csv
│
├── screenshots/
│
└── README.md
```

## SQL Concepts Used
- Database and table creation
- Data exploration
- Data cleaning
- Aggregate functions
- GROUP BY and ORDER BY
- Common Table Expressions (CTEs)
- Subqueries
- Window functions
- RANK() and DENSE_RANK()
- ROW_NUMBER()
- NTILE()
- PERCENT_RANK()
- CUME_DIST()
- LAG() and LEAD()

## Key Findings

- Total layoff events analyzed: 2,470.
- Total known layoffs: 541,293.
- Companies with known layoff counts: 1,255.
- AI companies analyzed: 174.
- Non-AI companies analyzed: 1,081.
- AI companies recorded 149,030 layoffs.
- Non-AI companies recorded 392,263 layoffs.

The analysis also identified that the top 10% company decile contributed approximately 75.13% of total known company layoffs.

## Business Insights
- Compared layoffs between AI and non-AI companies.
- Identified companies with the highest layoffs.
- Analyzed layoffs by industry and country.
- Examined workforce reduction patterns.
- Used decile analysis to understand the concentration of layoffs.

## Project Objective
To strengthen practical SQL skills through a real-world business analysis project and demonstrate data analysis capabilities for entry-level Data Analyst opportunities.

## Author
Sai Karthik

## Note
This project is intended for educational and portfolio purposes. Findings represent descriptive analysis and do not establish causation.
