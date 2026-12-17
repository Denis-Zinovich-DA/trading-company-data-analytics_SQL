
-- =====================================================
-- STAGE 2: DATA CLEANING
-- =====================================================

-- ВАЖНО:
-- Перед выполнением UPDATE и DELETE
-- необходимо создать резервную копию данных.
-- Работать только с копией исходной таблицы.


-- 1. Проверка уникальных текстовых значений

SELECT DISTINCT order_type
FROM invoice_order_operations;

SELECT DISTINCT product_category
FROM invoice_order_operations;

SELECT DISTINCT product
FROM invoice_order_operations;

SELECT DISTINCT manufacturer
FROM invoice_order_operations;


-- 2. Исправление ошибок в категориях товаров

UPDATE invoice_order_operations
SET product_category = 'Insulation Materials'
WHERE product_category = 'Insulation Material';


-- 3. Исправление названия производителя

UPDATE invoice_order_operations
SET manufacturer = 'Tikkurila'
WHERE manufacturer = 'Tikurila';


-- 4. Поиск записей с отрицательной ценой

SELECT *
FROM invoice_order_operations
WHERE price < 0;

-- Удаление некорректных записей
-- Выполнять только после проверки

DELETE FROM invoice_order_operations
WHERE price < 0;


-- 5. Поиск некорректных дат

SELECT DISTINCT dt
FROM invoice_order_operations
ORDER BY dt;

SELECT *
FROM invoice_order_operations
WHERE YEAR(dt) < 2000;

-- Удаление некорректных записей

DELETE FROM invoice_order_operations
WHERE YEAR(dt) < 2000;


-- 6. Поиск аномальных значений количества

SELECT *
FROM invoice_order_operations
WHERE cnt = 999999999;

-- Удаление аномальных записей

DELETE FROM invoice_order_operations
WHERE cnt = 999999999;


-- 7. Повторная проверка количества записей

SELECT COUNT(*) AS total_rows
FROM invoice_order_operations;


-- 8. Повторная проверка характеристик цен

SELECT
    MIN(price) AS min_price,
    MAX(price) AS max_price,
    AVG(price) AS avg_price
FROM invoice_order_operations;


-- 9. Повторная проверка количества

SELECT
    MIN(cnt) AS min_quantity,
    MAX(cnt) AS max_quantity,
    AVG(cnt) AS avg_quantity
FROM invoice_order_operations;


-- 10. Проверка категорий товаров

SELECT
    product_category,
    COUNT(*) AS records_count
FROM invoice_order_operations
GROUP BY product_category;


-- 11. Проверка производителей

SELECT
    manufacturer,
    COUNT(*) AS records_count
FROM invoice_order_operations
GROUP BY manufacturer;
