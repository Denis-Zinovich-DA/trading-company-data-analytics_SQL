
-- =====================================================
-- STAGE 5: INVENTORY ANALYSIS
-- =====================================================

-- Расчёт складских остатков по каждой товарной позиции.
-- Закупки увеличивают остаток, продажи уменьшают его.

SELECT
    p.product,

    SUM(
        CASE
            WHEN o.order_type_id = 1
            THEN o.cnt
            ELSE 0
        END
    ) -
    SUM(
        CASE
            WHEN o.order_type_id = 2
            THEN o.cnt
            ELSE 0
        END
    ) AS stock_balance

FROM operations_data AS o

LEFT JOIN product AS p
    ON o.product_id = p.product_id

GROUP BY p.product

ORDER BY p.product;
