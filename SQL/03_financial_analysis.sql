
-- =====================================================
-- STAGE 3: FINANCIAL ANALYSIS
-- =====================================================


-- 1. Динамика закупок по месяцам

SELECT
    FORMAT(dt, 'M-yyyy') AS month,
    COUNT(*) AS invoice_count,
    SUM(price * cnt) AS total_purchase,
    YEAR(dt) AS year_number,
    MONTH(dt) AS month_number
FROM invoice_order_operations
WHERE order_type = 'purchase order'
GROUP BY
    FORMAT(dt, 'M-yyyy'),
    YEAR(dt),
    MONTH(dt)
ORDER BY
    year_number,
    month_number;


-- 2. Прибыль компании за весь период
-- Расчёт по операциям продажи

SELECT
    SUM(cnt * selling_price) - SUM(cnt * price) AS total_profit
FROM invoice_order_operations
WHERE order_type = 'sales invoice';


-- 3. Динамика количества, выручки и прибыли по месяцам

SELECT
    FORMAT(dt, 'M-yyyy') AS month,

    SUM(cnt) AS total_quantity,

    ROUND(
        SUM(cnt * selling_price), 1
    ) AS revenue,

    ROUND(
        SUM(cnt * (selling_price - price)), 1
    ) AS profit,

    YEAR(dt) AS year_number,
    MONTH(dt) AS month_number

FROM invoice_order_operations
WHERE order_type = 'sales invoice'

GROUP BY
    FORMAT(dt, 'M-yyyy'),
    YEAR(dt),
    MONTH(dt)

ORDER BY
    year_number,
    month_number;


-- 4. Сравнение закупок и продаж по месяцам

SELECT
    FORMAT(dt, 'M-yyyy') AS month,

    SUM(
        CASE
            WHEN order_type = 'purchase order'
            THEN cnt * price
            ELSE 0
        END
    ) AS purchases,

    SUM(
        CASE
            WHEN order_type = 'sales invoice'
            THEN cnt * selling_price
            ELSE 0
        END
    ) AS sales,

    YEAR(dt) AS year_number,
    MONTH(dt) AS month_number

FROM invoice_order_operations

GROUP BY
    FORMAT(dt, 'M-yyyy'),
    YEAR(dt),
    MONTH(dt)

ORDER BY
    year_number,
    month_number;


-- 5. Анализ товарных категорий

SELECT
    product_category,

    SUM(
        CASE
            WHEN order_type = 'sales invoice'
            THEN cnt
            ELSE 0
        END
    ) AS quantity_sold,

    SUM(
        CASE
            WHEN order_type = 'sales invoice'
            THEN cnt * selling_price
            ELSE 0
        END
    ) AS revenue,

    ROUND(
        SUM(
            CASE
                WHEN order_type = 'sales invoice'
                THEN cnt * (selling_price - price)
                ELSE 0
            END
        ), 1
    ) AS profit

FROM invoice_order_operations

GROUP BY product_category

ORDER BY revenue DESC;
