-- ============================================================
-- E-COMMERCE SALES ANALYTICS - MySQL QUERY FILE
-- Project: E-commerce Sales Analytics
-- Purpose: Business analysis using cleaned datasets
-- ============================================================
--
-- IMPORTANT:
-- 1. Import the cleaned CSV files into MySQL Workbench first.
-- 2. The table names expected by these queries are:
--      amazon_sales
--      international_sales
--      may_2022
--      pl_march_2021
--      sale_report
--      warehouse_comparison
--      iigf_expenses
--      iigf_received
-- 3. If your actual table names are different, replace them below.
-- 4. This file contains analysis queries; it does not insert the
--    128k+ Amazon rows into the SQL file.
-- 5. Amazon revenue counts only completed sales: status 'Shipped' or
--    'Shipped - Delivered to Buyer'. Amazon-fulfilled orders stay at
--    'Shipped'; only merchant-fulfilled orders are marked delivered.
--    This matches notebooks/03_Exploratory_Data_Analysis.ipynb.
--
-- ============================================================


-- ============================================================
-- SECTION 1: DATABASE / TABLE CHECKS
-- ============================================================

-- Change the database name if your MySQL schema has a different name.
USE amazon_sales;

SHOW TABLES;

-- Basic row counts
SELECT COUNT(*) AS total_amazon_orders
FROM amazon_sales;

SELECT COUNT(*) AS total_international_sales
FROM international_sales;

SELECT COUNT(*) AS total_products_may_2022
FROM may_2022;

SELECT COUNT(*) AS total_products_march_2021
FROM pl_march_2021;

SELECT COUNT(*) AS total_stock_records
FROM sale_report;


-- ============================================================
-- SECTION 2: AMAZON SALES - OVERALL PERFORMANCE
-- ============================================================

-- 1. Overall order, quantity and sales summary
SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(qty) AS total_units,
    ROUND(SUM(amount), 2) AS total_sales,
    ROUND(SUM(amount) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS avg_order_value
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer');


-- 2. Sales by order status
SELECT
    status,
    COUNT(*) AS order_rows,
    COUNT(DISTINCT order_id) AS unique_orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
GROUP BY status
ORDER BY sales DESC;


-- 3. Cancellation analysis
SELECT
    COUNT(DISTINCT order_id) AS cancelled_orders,
    SUM(qty) AS cancelled_units,
    ROUND(SUM(amount), 2) AS cancelled_value
FROM amazon_sales
WHERE status = 'Cancelled';


-- 4. Cancellation rate
SELECT
    ROUND(
        100.0 * COUNT(DISTINCT CASE WHEN status = 'Cancelled' THEN order_id END)
        / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS cancellation_rate_pct
FROM amazon_sales;


-- ============================================================
-- SECTION 3: TIME-BASED SALES ANALYSIS
-- ============================================================

-- 5. Monthly sales trend
SELECT
    DATE_FORMAT(`date`, '%Y-%m') AS sales_month,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY DATE_FORMAT(`date`, '%Y-%m')
ORDER BY sales_month;


-- 6. Monthly sales with average order value
SELECT
    DATE_FORMAT(`date`, '%Y-%m') AS sales_month,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(amount), 2) AS sales,
    ROUND(SUM(amount) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS avg_order_value
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY DATE_FORMAT(`date`, '%Y-%m')
ORDER BY sales DESC;


-- 7. Day-of-week sales performance
SELECT
    DAYNAME(`date`) AS day_name,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY DAYOFWEEK(`date`), DAYNAME(`date`)
ORDER BY DAYOFWEEK(`date`);


-- ============================================================
-- SECTION 4: PRODUCT / CATEGORY ANALYSIS
-- ============================================================

-- 8. Sales by category
SELECT
    category,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales,
    ROUND(
        100.0 * SUM(amount) /
        NULLIF((SELECT SUM(amount)
                FROM amazon_sales
                WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')), 0),
        2
    ) AS sales_contribution_pct
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY category
ORDER BY sales DESC;


-- 9. Top 10 styles by sales
SELECT
    style,
    category,
    SUM(qty) AS units_sold,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY style, category
ORDER BY sales DESC
LIMIT 10;


-- 10. Top 10 SKUs by sales
SELECT
    sku,
    style,
    category,
    SUM(qty) AS units_sold,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY sku, style, category
ORDER BY sales DESC
LIMIT 10;


-- 11. Category + size performance
SELECT
    category,
    size,
    SUM(qty) AS units_sold,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY category, size
ORDER BY sales DESC;


-- 12. Top products by quantity sold
SELECT
    sku,
    style,
    category,
    SUM(qty) AS units_sold
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY sku, style, category
ORDER BY units_sold DESC
LIMIT 10;


-- ============================================================
-- SECTION 5: GEOGRAPHICAL ANALYSIS
-- ============================================================

-- 13. Sales by state
SELECT
    ship_state,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY ship_state
ORDER BY sales DESC;


-- 14. Top 10 cities by sales
SELECT
    ship_city,
    ship_state,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY ship_city, ship_state
ORDER BY sales DESC
LIMIT 10;


-- 15. State contribution to total sales
SELECT
    ship_state,
    ROUND(SUM(amount), 2) AS sales,
    ROUND(
        100.0 * SUM(amount) /
        NULLIF((SELECT SUM(amount)
                FROM amazon_sales
                WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')), 0),
        2
    ) AS sales_contribution_pct
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY ship_state
ORDER BY sales DESC;


-- ============================================================
-- SECTION 6: FULFILMENT / CHANNEL / DELIVERY ANALYSIS
-- ============================================================

-- 16. Sales by fulfilment method
SELECT
    fulfilment,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales,
    ROUND(SUM(amount) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS avg_order_value
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY fulfilment
ORDER BY sales DESC;


-- 17. Sales by sales channel
SELECT
    sales_channel,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY sales_channel
ORDER BY sales DESC;


-- 18. Courier status analysis
SELECT
    courier_status,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
GROUP BY courier_status
ORDER BY orders DESC;


-- 19. Ship service level performance
SELECT
    ship_service_level,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY ship_service_level
ORDER BY sales DESC;


-- ============================================================
-- SECTION 7: PROMOTION / B2B ANALYSIS
-- ============================================================

-- 20. Promotion vs no promotion
SELECT
    CASE
        WHEN promotion_ids = 'No Promotion'
             OR promotion_ids IS NULL
             OR TRIM(promotion_ids) = ''
        THEN 'No Promotion'
        ELSE 'Promotion Used'
    END AS promotion_status,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY promotion_status
ORDER BY sales DESC;


-- 21. B2B vs B2C sales
SELECT
    CASE
        WHEN b2b = TRUE THEN 'B2B'
        ELSE 'B2C'
    END AS customer_type,
    COUNT(DISTINCT order_id) AS orders,
    SUM(qty) AS units,
    ROUND(SUM(amount), 2) AS sales,
    ROUND(SUM(amount) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS avg_order_value
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY customer_type
ORDER BY sales DESC;


-- ============================================================
-- SECTION 8: INVENTORY / STOCK ANALYSIS
-- ============================================================

-- 22. Current stock by category
SELECT
    category,
    SUM(stock) AS total_stock,
    COUNT(DISTINCT design_no) AS designs
FROM sale_report
GROUP BY category
ORDER BY total_stock DESC;


-- 23. Top 20 SKUs with highest stock
SELECT
    sku_code,
    design_no,
    category,
    size,
    color,
    stock
FROM sale_report
ORDER BY stock DESC
LIMIT 20;


-- 24. Low-stock SKUs
SELECT
    sku_code,
    design_no,
    category,
    size,
    color,
    stock
FROM sale_report
WHERE stock <= 5
ORDER BY stock ASC, category;


-- 25. Stock by size
SELECT
    size,
    SUM(stock) AS total_stock,
    COUNT(*) AS sku_count
FROM sale_report
GROUP BY size
ORDER BY total_stock DESC;


-- ============================================================
-- SECTION 9: PRICE / MRP ANALYSIS
-- ============================================================

-- 26. Average MRP by sales channel/platform - May 2022
SELECT
    ROUND(AVG(ajio_mrp), 2) AS avg_ajio_mrp,
    ROUND(AVG(amazon_mrp), 2) AS avg_amazon_mrp,
    ROUND(AVG(amazon_fba_mrp), 2) AS avg_amazon_fba_mrp,
    ROUND(AVG(flipkart_mrp), 2) AS avg_flipkart_mrp,
    ROUND(AVG(limeroad_mrp), 2) AS avg_limeroad_mrp,
    ROUND(AVG(myntra_mrp), 2) AS avg_myntra_mrp,
    ROUND(AVG(paytm_mrp), 2) AS avg_paytm_mrp,
    ROUND(AVG(snapdeal_mrp), 2) AS avg_snapdeal_mrp
FROM may_2022;


-- 27. Platform price comparison for each SKU - May 2022
SELECT
    sku,
    style_id,
    category,
    ajio_mrp,
    amazon_mrp,
    amazon_fba_mrp,
    flipkart_mrp,
    limeroad_mrp,
    myntra_mrp,
    paytm_mrp,
    snapdeal_mrp
FROM may_2022
ORDER BY sku;


-- 28. Average price difference between Amazon and Flipkart
SELECT
    ROUND(AVG(amazon_mrp - flipkart_mrp), 2) AS avg_amazon_minus_flipkart
FROM may_2022
WHERE amazon_mrp IS NOT NULL
  AND flipkart_mrp IS NOT NULL;


-- 29. Average price difference between March 2021 and May 2022
SELECT
    ROUND(AVG(m.final_mrp_old - p.final_mrp_old), 2) AS avg_mrp_change
FROM may_2022 m
JOIN pl_march_2021 p
    ON m.sku = p.sku
WHERE m.final_mrp_old IS NOT NULL
  AND p.final_mrp_old IS NOT NULL;


-- 30. SKUs with increased MRP between March 2021 and May 2022
SELECT
    m.sku,
    m.style_id,
    m.category,
    p.final_mrp_old AS march_2021_mrp,
    m.final_mrp_old AS may_2022_mrp,
    ROUND(m.final_mrp_old - p.final_mrp_old, 2) AS mrp_change,
    ROUND(
        100.0 * (m.final_mrp_old - p.final_mrp_old)
        / NULLIF(p.final_mrp_old, 0),
        2
    ) AS mrp_change_pct
FROM may_2022 m
JOIN pl_march_2021 p
    ON m.sku = p.sku
WHERE m.final_mrp_old > p.final_mrp_old
ORDER BY mrp_change_pct DESC
LIMIT 20;


-- 31. SKUs with reduced MRP between March 2021 and May 2022
SELECT
    m.sku,
    m.style_id,
    m.category,
    p.final_mrp_old AS march_2021_mrp,
    m.final_mrp_old AS may_2022_mrp,
    ROUND(m.final_mrp_old - p.final_mrp_old, 2) AS mrp_change,
    ROUND(
        100.0 * (m.final_mrp_old - p.final_mrp_old)
        / NULLIF(p.final_mrp_old, 0),
        2
    ) AS mrp_change_pct
FROM may_2022 m
JOIN pl_march_2021 p
    ON m.sku = p.sku
WHERE m.final_mrp_old < p.final_mrp_old
ORDER BY mrp_change_pct
LIMIT 20;


-- ============================================================
-- SECTION 10: INTERNATIONAL SALES
-- ============================================================

-- 32. Overall international sales
SELECT
    COUNT(*) AS sales_records,
    SUM(pcs) AS total_units,
    ROUND(SUM(gross_amt), 2) AS total_gross_sales,
    ROUND(AVG(gross_amt), 2) AS avg_transaction_value
FROM international_sales;


-- 33. International sales by customer
SELECT
    customer,
    SUM(pcs) AS units,
    ROUND(SUM(gross_amt), 2) AS gross_sales
FROM international_sales
GROUP BY customer
ORDER BY gross_sales DESC
LIMIT 20;


-- 34. International sales by month
SELECT
    months,
    SUM(pcs) AS units,
    ROUND(SUM(gross_amt), 2) AS gross_sales
FROM international_sales
GROUP BY months
ORDER BY STR_TO_DATE(CONCAT('01-', months), '%d-%b-%y');


-- 35. International sales by category/style
SELECT
    style,
    SUM(pcs) AS units,
    ROUND(SUM(gross_amt), 2) AS gross_sales
FROM international_sales
GROUP BY style
ORDER BY gross_sales DESC
LIMIT 20;


-- ============================================================
-- SECTION 11: WAREHOUSE COST COMPARISON
-- ============================================================

-- 36. View warehouse comparison data
SELECT *
FROM warehouse_comparison;


-- 37. Simple warehouse cost comparison for common operations.
-- The cleaned file stores costs in the Details and INCREFF columns.
SELECT
    Shiprocket,
    Details,
    INCREFF
FROM warehouse_comparison
WHERE Shiprocket IS NOT NULL;


-- ============================================================
-- SECTION 12: MANAGEMENT / BUSINESS INSIGHTS
-- ============================================================

-- 38. Top 5 states by revenue
SELECT
    ship_state,
    ROUND(SUM(amount), 2) AS revenue
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY ship_state
ORDER BY revenue DESC
LIMIT 5;


-- 39. Top 5 categories by revenue
SELECT
    category,
    ROUND(SUM(amount), 2) AS revenue
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY category
ORDER BY revenue DESC
LIMIT 5;


-- 40. Top 5 categories by units sold
SELECT
    category,
    SUM(qty) AS units_sold
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY category
ORDER BY units_sold DESC
LIMIT 5;


-- 41. Categories with high sales but low unit volume
-- Useful for identifying higher-value product categories.
SELECT
    category,
    SUM(qty) AS units_sold,
    ROUND(SUM(amount), 2) AS revenue,
    ROUND(SUM(amount) / NULLIF(SUM(qty), 0), 2) AS revenue_per_unit
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY category
HAVING SUM(qty) > 0
ORDER BY revenue_per_unit DESC;


-- 42. States with the highest average order value
SELECT
    ship_state,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(amount), 2) AS revenue,
    ROUND(SUM(amount) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS avg_order_value
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY ship_state
HAVING COUNT(DISTINCT order_id) >= 50
ORDER BY avg_order_value DESC;


-- 43. Products with both strong sales and high volume
SELECT
    sku,
    style,
    category,
    SUM(qty) AS units_sold,
    ROUND(SUM(amount), 2) AS revenue,
    ROUND(SUM(amount) / NULLIF(SUM(qty), 0), 2) AS revenue_per_unit
FROM amazon_sales
WHERE status IN ('Shipped', 'Shipped - Delivered to Buyer')
GROUP BY sku, style, category
HAVING SUM(qty) >= 20
ORDER BY revenue DESC
LIMIT 20;


-- 44. Cancellation rate by category
SELECT
    category,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT CASE WHEN status = 'Cancelled' THEN order_id END) AS cancelled_orders,
    ROUND(
        100.0 * COUNT(DISTINCT CASE WHEN status = 'Cancelled' THEN order_id END)
        / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS cancellation_rate_pct
FROM amazon_sales
GROUP BY category
HAVING COUNT(DISTINCT order_id) >= 50
ORDER BY cancellation_rate_pct DESC;


-- 45. Cancellation rate by fulfilment method
SELECT
    fulfilment,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT CASE WHEN status = 'Cancelled' THEN order_id END) AS cancelled_orders,
    ROUND(
        100.0 * COUNT(DISTINCT CASE WHEN status = 'Cancelled' THEN order_id END)
        / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS cancellation_rate_pct
FROM amazon_sales
GROUP BY fulfilment
ORDER BY cancellation_rate_pct DESC;


-- ============================================================
-- END OF FILE
-- ============================================================
