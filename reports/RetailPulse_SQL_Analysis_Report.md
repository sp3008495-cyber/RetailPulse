# RetailPulse
## Brazilian E-Commerce Business Analysis

### 1. Project Overview

RetailPulse is a data analytics project focused on analyzing
Brazilian e-commerce transaction data from the Olist dataset.

The project aims to understand business performance,
customer purchasing behaviour, product category performance,
payment patterns, customer satisfaction, and delivery operations.

The analysis uses Python for data cleaning and preparation
and MySQL for querying and business analysis.

### 1.1 Project Objectives

1. Analyze overall order performance.
2. Evaluate merchandise sales and average order value.
3. Identify top-performing product categories.
4. Understand customer purchasing frequency.
5. Analyze payment methods.
6. Evaluate customer reviews.
7. Investigate delivery delays.
8. Examine seller performance and data quality.

### 1.2 Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning |
| Pandas, NumPy | Data manipulation |
| MySQL | Database and SQL analysis |
| MySQL Workbench | Database management |
| VS Code | Development environment |
| Tableau | Planned business dashboard |

---

## 2. Dataset Overview

### 2.1 Dataset Description

The project uses the Brazilian E-Commerce Public Dataset by Olist.

It contains information about orders, customers, products,
sellers, payments, reviews, and geographical locations.

The original dataset consists of nine CSV files, which were
cleaned and prepared before being imported into MySQL.

### 2.2 Dataset Summary

| Dataset | Records |
|---|---:|
| Orders | 99,441 |
| Order Items | 112,650 |
| Customers | 99,441 |
| Payments | 103,886 |
| Reviews | 99,224 |
| Products | 32,951 |
| Sellers | 3,095 |
| Geolocation (cleaned and aggregated) | 19,011 |
| Category Translation | 71 |

**Total rows across all nine tables: 579,770**

Note: This is the sum of rows across the nine tables,
not the number of unique transactions.

### 2.3 Data Preparation

The following preparation activities were performed:

1. Checked missing values and duplicate records.
2. Converted date columns into appropriate datetime formats.
3. Preserved leading zeros in postal codes.
4. Investigated suspicious geographic coordinates.
5. Standardized product category information using the translation dataset.
6. Created cleaned CSV files.
7. Imported prepared datasets into MySQL.
8. Validated record counts and relationships between tables.

---

## 3. Database Structure

### 3.1 Database Information

- Database Name: `retailpulse`
- Database Management System: MySQL 8.0.46
- Total Final Tables: 9

### 3.2 Database Tables

| Table Name | Primary Key |
|---|---|
| orders_final | order_id |
| order_items_final | order_id, order_item_id |
| customers_final | customer_id |
| payments_final | order_id, payment_sequential |
| reviews_final | review_id, order_id |
| products_final | product_id |
| sellers_final | seller_id |
| geolocation_final | geolocation_zip_code_prefix |
| category_translation_final | product_category_name |

### 3.3 Important Relationships

1. Orders are connected to customers through `customer_id`.
2. Order items are connected to orders through `order_id`.
3. Order items are connected to products through `product_id`.
4. Order items are connected to sellers through `seller_id`.
5. Payments are connected to orders through `order_id`.
6. Reviews are connected to orders through `order_id`.
7. Products are connected to category translations through `product_category_name`.
8. Customers and sellers are connected to geolocation through postal-code prefixes.

These relationships enable analysis across customers, orders,
products, payments, sellers, reviews, and geographical data.

---

## 4. Data Cleaning and Quality Results

### 4.1 Duplicate Record Investigation

Exact duplicate records were checked across the datasets.

- Orders: No exact duplicates.
- Order Items: No exact duplicates.
- Customers: No exact duplicates.
- Payments: No exact duplicates.
- Reviews: No exact duplicates.
- Products: No exact duplicates.
- Sellers: No exact duplicates.

Repeated order IDs, payment records, and review IDs were investigated
using appropriate composite keys rather than being treated as
automatic duplicates.

### 4.2 Missing Value Investigation

Important missing values identified:

| Dataset | Column | Missing Records |
|---|---|---:|
| Orders | Approval timestamp | 160 |
| Orders | Carrier delivery date | 1,783 |
| Orders | Customer delivery date | 2,965 |
| Products | Product category | 610 |
| Products | Product weight | 6 |

Missing values were investigated rather than automatically
replaced with arbitrary values.

### 4.3 Data Standardization

The following standardization steps were performed:

1. Converted date columns into datetime format.
2. Converted postal codes into five-character strings.
3. Normalized geolocation city names.
4. Translated Portuguese product categories into English where mappings existed.
5. Treated four zero product weights as missing values because they were considered invalid or unknown.

### 4.4 Geolocation Data Quality

The original geolocation dataset contained 1,000,163 records.

After duplicate removal, coordinate filtering, and postal-code aggregation,
the final geolocation table contained 19,011 records.

The coordinate filtering used approximate geographic boundaries.
It should be considered a data-quality rule, not independent proof
that every excluded coordinate was invalid.

---

## 5. Key Business Analysis Results

### 5.1 Order Performance

- Total orders: 99,441.
- Delivered orders: 96,478.
- Delivered order percentage: 97.02%.
- Canceled orders: 625.
- Unavailable orders: 609.

Delivered orders represented the largest share of total orders.

### 5.2 Sales Performance

| Metric | Result |
|---|---:|
| Delivered merchandise sales | R$13,221,498.11 |
| Delivered orders | 96,478 |
| Delivered items | 110,197 |
| Average Order Value | R$137.04 |
| Total freight | R$2,198,275.64 |
| Freight contribution | 14.26% |

November 2017 recorded the highest monthly merchandise sales,
at R$987,765.37.

### 5.3 Product Category Performance

- Health & Beauty generated the highest merchandise sales:
  R$1,233,131.72.
- Watches & Gifts ranked second:
  R$1,166,176.98.
- Computers had the highest average item price:
  R$1,098.92.

These findings show that the category with the highest total sales
is not necessarily the category with the highest average item price.

### 5.4 Customer Analysis

- Distinct customers with delivered orders: 93,358.
- Repeat customers: 2,801.
- Repeat customer rate: 3.00%.
- Customers with exactly one delivered order: 90,557.
- Maximum delivered orders by one customer: 15.

The results indicate that most identified customers placed
only one delivered order during the dataset period.

### 5.5 Payment Analysis

Credit cards represented approximately 78.34% of total recorded
payment value.

Total credit card payment value: R$12,542,084.19.

### 5.6 Customer Reviews

- Total reviews: 99,224.
- Average review score: 4.09 out of 5.
- Five-star reviews: 57.78%.
- One- and two-star reviews combined: 14.69%.

Most submitted reviews were positive.

---

## 6. Delivery Performance Analysis

### 6.1 Overall Delivery Performance

The delivery analysis was performed by comparing the actual
customer delivery date with the estimated delivery date.

Key findings:

- Delivered orders with valid delivery dates: 96,470.
- Late deliveries: 7,826.
- Late delivery rate: 8.11%.
- On-time or early delivery rate: 91.89%.

### 6.2 Delivery Delay Analysis

- Average delay among late orders: 8.87 days.
- Maximum recorded delay: 188 days.
- Orders delayed by more than 30 days: 345.

These results indicate that although most delivered orders
arrived on time or early, some customers experienced substantial delays.

### 6.3 Monthly Delivery Performance

March 2018 recorded the highest meaningful monthly late delivery rate:

- March 2018: 21.36%.
- February 2018: 15.99%.
- November 2017: 14.31%.

September 2016 also showed a 100% late delivery rate,
but this was based on only one order and is not representative.

### 6.4 Delivery Performance and Customer Satisfaction

The analysis showed a relationship between delivery timing
and average review scores:

| Delivery Status | Average Review Score |
|---|---:|
| On-Time or Early | 4.29 |
| Late Delivery | 2.57 |

The difference was 1.72 points.

This indicates an association between late delivery
and lower customer review scores. However, it does not
establish that delivery delays alone caused lower ratings.

### 6.5 Regional Delivery Performance

A regional comparison found:

- RJ had an average delay of 12.15 days among late orders.
- SP had an average delay of 6.35 days among late orders.
- SP had more late orders, while RJ had a higher average delay.

This demonstrates why both the number of delayed orders
and the severity of delays should be considered.

---

## 7. Seller and Category Satisfaction Analysis

### 7.1 Product Category Ratings

Product categories were compared using their average customer
review scores.

Office Furniture recorded the lowest average review score
among the categories included in the analysis:

- Average review score: 3.49 out of 5.
- Reviewed orders: 1,263.

The analysis used a minimum review-order threshold of 100
to avoid highlighting categories with very small samples.

### 7.2 Office Furniture Review Distribution

| Review Score | Reviews | Percentage |
|---|---:|---:|
| 1 Star | 227 | 17.90% |
| 2 Stars | 61 | 4.81% |
| 3 Stars | 184 | 14.51% |
| 4 Stars | 294 | 23.19% |
| 5 Stars | 502 | 39.59% |

A total of 22.71% of these reviews were 1- or 2-star ratings.

**Note:** The review distribution contains 1,268 distinct review ID–order ID pairs, while the category comparison counts 1,263 distinct orders. These figures use different counting units and should not be treated as interchangeable.
### 7.3 Seller-Level Office Furniture Analysis

Seller performance was also examined using average review scores
for office furniture orders.

The analysis included sellers with at least 10 reviewed orders.

This comparison helps identify differences in customer feedback
across sellers, but review scores alone do not establish
the underlying reason for those differences.

### 7.4 Category Data Quality

- Total products: 32,951.
- Products with missing categories: 610.
- Products with categories lacking an English translation: 13.
- Delivered merchandise sales from products with missing categories:
  R$170,726.63.

Missing and untranslated categories were retained rather than
assigned invented category names.

---

## 8. Business Insights and Recommendations

### 8.1 Customer Retention

**Insight:** Only 3.00% of customers placed more than one delivered order.

**Recommendation:** Investigate customer retention strategies, repeat-purchase patterns, and post-purchase engagement.

### 8.2 Delivery Operations

**Insight:** The overall late delivery rate was 8.11%, while March 2018 recorded a 21.36% late delivery rate.

**Recommendation:** Investigate logistics performance during high-delay periods and identify regions requiring operational improvements.

### 8.3 Customer Satisfaction

**Insight:** Late deliveries were associated with lower average review scores (2.57 compared with 4.29 for on-time or early deliveries).

**Recommendation:** Examine delivery-related complaints and improve communication about delayed shipments.

### 8.4 Product Category Performance

**Insight:** Health & Beauty generated the highest total merchandise sales, while Computers had the highest average item price.

**Recommendation:** Evaluate category-specific inventory, pricing, and marketing strategies using sales volume and average selling price together.

### 8.5 Office Furniture Satisfaction

**Insight:** Office Furniture recorded an average review score of 3.49.

**Recommendation:** Investigate customer feedback, product descriptions, seller performance, and delivery experiences in this category.

### 8.6 Data Quality

**Insight:** Some products lacked category information, and some customer postal codes had no matching geolocation records.

**Recommendation:** Improve data validation and address-quality checks to support more reliable business reporting.

**Note:** These recommendations are based on observed patterns. Their effectiveness would need to be tested using additional business data.

---

## 9. Limitations of the Analysis

The following limitations should be considered when interpreting
the results of this project.

1. **Historical data:** The dataset represents historical e-commerce activity and may not reflect current market conditions.

2. **Missing information:** Some records contain missing product categories, delivery dates, and geographical information.

3. **Geolocation accuracy:** The geolocation dataset was filtered using approximate geographic boundaries and aggregated by postal-code prefix. Some valid postal codes had no matching location records.

4. **Customer retention:** Repeat-customer analysis measures multiple delivered orders within the available dataset. It is not a formal cohort-retention analysis.

5. **Causality:** Relationships between delivery delays and review scores indicate associations, not proven cause-and-effect relationships.

6. **Profitability:** Merchandise sales and payment values do not represent net profit because product costs, operating expenses, commissions, and other costs are not available.

7. **Category translation:** Some product categories were missing or did not have an English translation.

8. **Incomplete business context:** The dataset does not provide enough information to explain every customer decision or operational issue.

Therefore, the findings should be interpreted as descriptive insights from the available data rather than definitive explanations of business performance.

---

## 10. Conclusion

The RetailPulse project involved cleaning, preparing, storing,
and analyzing Brazilian e-commerce transaction data using
Python, Pandas, NumPy, and MySQL.

The analysis covered order performance, merchandise sales,
product categories, customer purchasing behaviour, payment
methods, customer reviews, delivery performance, and seller activity.

The findings highlighted several important patterns:

- A high proportion of orders were successfully delivered.
- Health & Beauty generated the highest merchandise sales.
- Repeat purchasing was relatively uncommon.
- Credit cards accounted for the largest share of recorded payment value.
- Late deliveries were associated with lower customer review scores.
- Some regional and product-category data quality issues remained.

This project provided practical experience in data cleaning,
relational database management, SQL querying, data validation,
business analysis, and interpreting analytical results.

The next phase of RetailPulse will focus on developing an
interactive Tableau dashboard to communicate key business
performance indicators and analytical findings effectively.

Overall, RetailPulse demonstrates an end-to-end data analytics
workflow, from raw dataset preparation to SQL-based business insights.