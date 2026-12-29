# RetailPulse — E-Commerce Sales Analysis

An end-to-end data analytics project using the Brazilian E-Commerce Public Dataset by Olist. This project explores e-commerce sales, customer behaviour, product categories, payment methods, seller performance, and delivery trends using Python, SQL, and Tableau Public.

## Live Dashboard

**[View Interactive RetailPulse Dashboard on Tableau Public](https://public.tableau.com/app/profile/satyam.patel5496/viz/Book1_17985653113410/RetailPulseSalesOverview?publish=yes)**

## Project Overview

RetailPulse aims to transform raw e-commerce data into meaningful business insights.

The project follows a complete data analytics workflow, from data cleaning and database preparation to SQL-based business analysis and interactive dashboard development.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas & NumPy | Data manipulation and analysis |
| MySQL | Database management and business queries |
| Tableau Public | Interactive dashboard and visualization |
| Git & GitHub | Version control and project documentation |

## Dataset Overview

- **Dataset:** Brazilian E-Commerce Public Dataset by Olist
- **Total tables:** 9
- **Total records across final tables:** 579,770
- **Delivered order items:** 110,197
- **Delivered orders:** 96,478

The dataset contains information about orders, customers, products, sellers, payments, reviews, and geolocation.

## Project Workflow

1. **Data Understanding:** Inspected the nine raw datasets and examined their structure, missing values, and duplicates.
2. **Data Cleaning:** Used Python and Pandas to handle missing values, standardize data types, investigate duplicates, and prepare clean datasets.
3. **Database Preparation:** Imported the cleaned datasets into MySQL and established relational table structures.
4. **SQL Business Analysis:** Developed 20 SQL queries to investigate sales, orders, categories, customers, payments, reviews, and delivery performance.
5. **Dashboard Development:** Connected the delivered order-item dataset to Tableau Public and created an interactive sales overview.

## Key Business Insights

### Sales Performance
- Delivered merchandise sales: **R$13.22 million**
- Delivered freight value: **R$2.20 million**
- Average Order Value: **R$137.04**
- November 2017 recorded the highest monthly merchandise sales at approximately **R$987,765**.

### Product Category Analysis
- Health & Beauty was the highest-selling category, generating approximately **R$1.23 million**.
- Computers recorded the highest average item price among the analyzed categories.

### Customer Analysis
- 93,358 distinct customer identities placed delivered orders.
- 2,801 customers placed more than one delivered order.
- Repeat customer rate: approximately 3.00%.

### Delivery Performance
- 96,470 delivered orders had valid delivery dates for this analysis.
- 8.11% of these orders were delivered late.
- Late orders experienced an average delay of 8.87 days.

### Customer Satisfaction
- Average review score: **4.09 out of 5**.
- 57.78% of reviews received five stars.
- Late-delivered orders had lower average review scores than on-time or early orders.

## Tableau Dashboard

The dashboard presents key sales performance indicators and visualizations, including:

- Total Merchandise Sales
- Delivered Orders
- Average Order Value
- Total Freight
- Monthly Sales Trend
- Top 10 Product Categories
- Sales by Customer State
- Sales by Seller State

**[Explore the Live Dashboard](https://public.tableau.com/app/profile/satyam.patel5496/viz/Book1_17985653113410/RetailPulseSalesOverview?publish=yes)**

## Project Structure

```text
RetailPulse/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│
├── sql/
│   └── day5_business_analysis.sql
│
├── excel/
│
├── dashboard/
│
├── reports/
│   └── RetailPulse_SQL_Analysis_Report.md
│
└── README.md
```

## Limitations

- The dataset represents historical transactions and does not reflect current e-commerce performance.
- Profitability cannot be calculated because product cost and business expense information are unavailable.
- Some records contain missing information, which was retained or flagged where appropriate rather than arbitrarily imputed.
- Delivery-performance analysis uses only orders with valid delivery dates.
- Relationships between delivery delays and review scores indicate association, not causation.

## Conclusion

RetailPulse demonstrates an end-to-end data analytics workflow using Python, MySQL, and Tableau Public.

The project showcases practical skills in data cleaning, relational databases, SQL business analysis, data visualization, and communicating business insights.

## Author

**Satyam Patel**

B.Tech — Computer Science and Engineering

**Project:** RetailPulse — E-Commerce Sales Analysis