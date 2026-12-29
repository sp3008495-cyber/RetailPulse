-- =====================================================
-- RETAILPULSE
-- DAY 5: SQL BUSINESS ANALYSIS
-- Dataset: Brazilian E-Commerce (Olist)
-- Database: retailpulse
-- =====================================================


-- SECTION 1: ORDER ANALYSIS
-- 1.1: Order status distribution
-- Purpose: Understand how many orders fall into each status.

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders_final),
        2
    ) AS percentage
FROM orders_final
GROUP BY order_status
ORDER BY total_orders DESC;

-- SECTION 2: SALES AND REVENUE ANALYSIS
-- 2.1: Total merchandise sales from delivered orders
-- Purpose: Calculate merchandise sales, excluding freight.

SELECT
    COUNT(DISTINCT oi.order_id) AS delivered_orders,
    COUNT(*) AS delivered_items,
    ROUND(SUM(oi.price), 2) AS total_merchandise_sales,
    ROUND(AVG(oi.price), 2) AS average_item_price
FROM order_items_final oi
JOIN orders_final o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- 2.2: Average Order Value (AOV)
-- Purpose: Calculate average merchandise value per delivered order.

SELECT
    COUNT(DISTINCT oi.order_id) AS total_delivered_orders,
    ROUND(SUM(oi.price), 2) AS total_merchandise_sales,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT oi.order_id),
        2
    ) AS average_order_value
FROM order_items_final oi
JOIN orders_final o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- 2.3: Monthly merchandise sales trend
-- Purpose: Identify monthly sales patterns using delivered orders.

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    ROUND(SUM(oi.price), 2) AS monthly_sales
FROM orders_final o
JOIN order_items_final oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
ORDER BY sales_month;

-- 2.4: Freight contribution to total order-item value
-- Purpose: Understand how much freight contributes to merchandise + freight value.

SELECT
    ROUND(SUM(price), 2) AS merchandise_sales,
    ROUND(SUM(freight_value), 2) AS total_freight,
    ROUND(SUM(price + freight_value), 2) AS combined_value,
    ROUND(
        SUM(freight_value) * 100.0 /
        SUM(price + freight_value),
        2
    ) AS freight_percentage
FROM order_items_final oi
JOIN orders_final o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- SECTION 3: PRODUCT CATEGORY ANALYSIS
-- 3.1: Top 10 product categories by merchandise sales
-- Purpose: Identify which product categories generate the highest sales.

SELECT
    COALESCE(
        ct.product_category_name_english,
        'Unknown'
    ) AS product_category,
    COUNT(*) AS total_items,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_sales
FROM order_items_final oi
JOIN orders_final o
    ON oi.order_id = o.order_id
JOIN products_final p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation_final ct
    ON p.product_category_name = ct.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY product_category
ORDER BY total_sales DESC
LIMIT 10;

-- 3.2: Top 10 categories by average item price
-- Purpose: Identify categories with the highest average selling price.

SELECT
    COALESCE(
        ct.product_category_name_english,
        'Unknown'
    ) AS product_category,
    COUNT(*) AS total_items,
    ROUND(AVG(oi.price), 2) AS average_item_price,
    ROUND(SUM(oi.price), 2) AS total_sales
FROM order_items_final oi
JOIN orders_final o
    ON oi.order_id = o.order_id
JOIN products_final p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation_final ct
    ON p.product_category_name = ct.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY product_category
HAVING COUNT(*) >= 10
ORDER BY average_item_price DESC
LIMIT 10;
-- SECTION 4: CUSTOMER ANALYSIS
-- 4.1: Top 10 customers by delivered merchandise spending
-- Purpose: Identify customers with the highest total merchandise purchases.

SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_spending
FROM customers_final c
JOIN orders_final o
    ON c.customer_id = o.customer_id
JOIN order_items_final oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
ORDER BY total_spending DESC
LIMIT 10;

-- 4.2: Repeat customer analysis
-- Purpose: Identify customers who placed more than one delivered order.

SELECT
    COUNT(*) AS total_repeat_customers
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers_final c
    JOIN orders_final o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
    HAVING COUNT(DISTINCT o.order_id) > 1
) AS repeat_customers;

-- 4.3: Customer order frequency distribution
-- Purpose: Understand how frequently customers place delivered orders.

SELECT
    order_frequency,
    COUNT(*) AS total_customers
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_frequency
    FROM customers_final c
    JOIN orders_final o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
) AS customer_frequency
GROUP BY order_frequency
ORDER BY order_frequency;
-- SECTION 5: PAYMENT ANALYSIS
-- 5.1: Payment method performance
-- Purpose: Compare payment methods by transaction count and payment value.

SELECT
    payment_type,
    COUNT(*) AS total_payment_records,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS average_payment_value
FROM payments_final
GROUP BY payment_type
ORDER BY total_payment_value DESC;

-- SECTION 6: REVIEW AND CUSTOMER SATISFACTION
-- 6.1: Review score distribution
-- Purpose: Understand customer satisfaction through review scores.

SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM reviews_final),
        2
    ) AS percentage
FROM reviews_final
GROUP BY review_score
ORDER BY review_score;

-- 6.2: Delivery performance and customer review scores
-- Purpose: Compare review scores for late and on-time/early deliveries.

SELECT
    CASE
        WHEN o.order_delivered_customer_date >
             o.order_estimated_delivery_date
        THEN 'Late Delivery'
        ELSE 'On-Time or Early'
    END AS delivery_status,
    COUNT(*) AS total_orders,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM orders_final o
JOIN (
    SELECT
        order_id,
        AVG(review_score) AS review_score
    FROM reviews_final
    GROUP BY order_id
) r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY delivery_status;
-- SECTION 7: DELIVERY PERFORMANCE
-- 7.1: Overall late delivery rate
-- Purpose: Calculate the percentage of delivered orders that arrived late.

SELECT
    COUNT(*) AS total_delivered_orders,
    SUM(
        CASE
            WHEN order_delivered_customer_date >
                 order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS late_orders,
    ROUND(
        SUM(
            CASE
                WHEN order_delivered_customer_date >
                     order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_percentage
FROM orders_final
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;

-- 7.2: Average delivery delay in days
-- Purpose: Measure how many days late orders arrive on average.

SELECT
    COUNT(*) AS total_late_orders,
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_estimated_delivery_date
            )
        ),
        2
    ) AS average_delay_days,
    MAX(
        DATEDIFF(
            order_delivered_customer_date,
            order_estimated_delivery_date
        )
    ) AS maximum_delay_days
FROM orders_final
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
  AND order_delivered_customer_date > order_estimated_delivery_date;

-- 7.3: Monthly late delivery percentage
-- Purpose: Identify months with higher late delivery rates.

SELECT
    DATE_FORMAT(
        order_purchase_timestamp,
        '%Y-%m'
    ) AS purchase_month,
    COUNT(*) AS total_delivered_orders,
    SUM(
        CASE
            WHEN order_delivered_customer_date >
                 order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS late_orders,
    ROUND(
        SUM(
            CASE
                WHEN order_delivered_customer_date >
                     order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_percentage
FROM orders_final
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
GROUP BY purchase_month
ORDER BY purchase_month;

-- 7.4: State-wise late delivery performance
-- Purpose: Compare delivery delays across customer states.

SELECT
    c.customer_state,
    COUNT(*) AS total_delivered_orders,
    SUM(
        CASE
            WHEN o.order_delivered_customer_date >
                 o.order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS late_orders,
    ROUND(
        SUM(
            CASE
                WHEN o.order_delivered_customer_date >
                     o.order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_percentage
FROM orders_final o
JOIN customers_final c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY c.customer_state
HAVING COUNT(*) >= 100
ORDER BY late_delivery_percentage DESC;
-- SECTION 8: SELLER PERFORMANCE

-- 8.1: Top 10 sellers by delivered merchandise sales
-- Purpose: Identify sellers generating the highest merchandise sales.

SELECT
    s.seller_id,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_sales
FROM sellers_final s
JOIN order_items_final oi
    ON s.seller_id = oi.seller_id
JOIN orders_final o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY s.seller_id, s.seller_state
ORDER BY total_sales DESC
LIMIT 10;
-- SECTION 9: DATA QUALITY INVESTIGATION

-- 9.1: Products with missing category information
-- Purpose: Measure missing product category data and its impact on sales.

SELECT
    COUNT(*) AS total_products,
    SUM(
        CASE
            WHEN product_category_name IS NULL
            THEN 1
            ELSE 0
        END
    ) AS products_without_category,
    ROUND(
        SUM(
            CASE
                WHEN product_category_name IS NULL
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS missing_category_percentage
FROM products_final;

-- 9.2: Customers without matching geolocation records
-- Purpose: Identify customer postal codes missing from the geolocation table.

SELECT
    COUNT(*) AS total_customers,
    COUNT(g.geolocation_zip_code_prefix) AS matched_customers,
    COUNT(*) - COUNT(g.geolocation_zip_code_prefix)
        AS unmatched_customers,
    ROUND(
        COUNT(g.geolocation_zip_code_prefix) * 100.0 / COUNT(*),
        2
    ) AS match_percentage
FROM customers_final c
LEFT JOIN geolocation_final g
    ON c.customer_zip_code_prefix =
       g.geolocation_zip_code_prefix;
-- SECTION 10: FINAL VALIDATION

-- 10.1: Final row count validation
-- Purpose: Verify that all cleaned final tables contain expected records.

SELECT 'orders_final' AS table_name, COUNT(*) AS total_rows
FROM orders_final

UNION ALL

SELECT 'order_items_final', COUNT(*)
FROM order_items_final

UNION ALL

SELECT 'customers_final', COUNT(*)
FROM customers_final

UNION ALL

SELECT 'payments_final', COUNT(*)
FROM payments_final

UNION ALL

SELECT 'reviews_final', COUNT(*)
FROM reviews_final

UNION ALL

SELECT 'products_final', COUNT(*)
FROM products_final

UNION ALL

SELECT 'sellers_final', COUNT(*)
FROM sellers_final

UNION ALL

SELECT 'geolocation_final', COUNT(*)
FROM geolocation_final

UNION ALL

SELECT 'category_translation_final', COUNT(*)
FROM category_translation_final;