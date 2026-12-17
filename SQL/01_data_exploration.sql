
-- =====================================================
-- PROJECT: Trading Company Data Analytics
-- STAGE 1: DATA EXPLORATION
-- TABLE: invoice_order_operations
-- =====================================================

-- 1. Просмотр структуры и примеров записей

SELECT TOP 10 *
FROM invoice_order_operations;


-- 2. Определение количества записей

SELECT COUNT(*) AS total_rows
FROM invoice_order_operations;


-- 3. Исследование диапазона дат

SELECT
    MIN(dt) AS min_date,
    MAX(dt) AS max_date
FROM invoice_order_operations;


-- 4. Исследование диапазона времени

SELECT
    MIN(tm_time) AS min_time,
    MAX(tm_time) AS max_time
FROM invoice_order_operations;


-- 5. Уникальные типы операций

SELECT DISTINCT order_type
FROM invoice_order_operations;


-- 6. Уникальные номера заказов

SELECT DISTINCT order_number
FROM invoice_order_operations;


-- 7. Уникальные категории товаров

SELECT DISTINCT product_category
FROM invoice_order_operations;


-- 8. Уникальные товары

SELECT DISTINCT product
FROM invoice_order_operations;


-- 9. Уникальные производители

SELECT DISTINCT manufacturer
FROM invoice_order_operations;


-- 10. Основные характеристики количества

SELECT
    MIN(cnt) AS min_quantity,
    MAX(cnt) AS max_quantity,
    AVG(cnt) AS avg_quantity
FROM invoice_order_operations
WHERE cnt <> 999999999;


-- 11. Основные характеристики закупочной цены

SELECT
    MIN(price) AS min_price,
    MAX(price) AS max_price,
    AVG(price) AS avg_price
FROM invoice_order_operations;


-- 12. Основные характеристики продажной цены

SELECT
    MIN(selling_price) AS min_selling_price,
    MAX(selling_price) AS max_selling_price,
    AVG(selling_price) AS avg_selling_price
FROM invoice_order_operations;


-- 13. Проверка пропущенных значений

SELECT
    COUNT(*) AS total_rows,
    COUNT(selling_price) AS filled_selling_price,
    COUNT(*) - COUNT(selling_price) AS missing_selling_price
FROM invoice_order_operations;


-- 14. Распределение количества по категориям

SELECT
    product_category,
    COUNT(*) AS records_count
FROM invoice_order_operations
GROUP BY product_category
ORDER BY records_count DESC;


-- 15. Распределение количества по производителям

SELECT
    manufacturer,
    COUNT(*) AS records_count
FROM invoice_order_operations
GROUP BY manufacturer
ORDER BY records_count DESC;
