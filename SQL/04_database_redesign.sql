
-- =====================================================
-- STAGE 4: DATABASE REDESIGN
-- =====================================================

-- 1. Создание справочника типов операций

CREATE TABLE order_type (
    order_type_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    order_type VARCHAR(50)
);


-- 2. Создание справочника категорий товаров

CREATE TABLE product_category (
    product_category_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    product_category VARCHAR(50)
);


-- 3. Создание справочника товаров

CREATE TABLE product (
    product_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    product VARCHAR(50)
);


-- 4. Создание справочника производителей

CREATE TABLE manufacturer (
    manufacturer_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    manufacturer VARCHAR(50)
);


-- 5. Заполнение справочника типов операций

INSERT INTO order_type (order_type)
SELECT DISTINCT order_type
FROM invoice_order_operations
WHERE order_type IS NOT NULL;


-- 6. Заполнение справочника категорий

INSERT INTO product_category (product_category)
SELECT DISTINCT product_category
FROM invoice_order_operations
WHERE product_category IS NOT NULL;


-- 7. Заполнение справочника товаров

INSERT INTO product (product)
SELECT DISTINCT product
FROM invoice_order_operations
WHERE product IS NOT NULL;


-- 8. Заполнение справочника производителей

INSERT INTO manufacturer (manufacturer)
SELECT DISTINCT manufacturer
FROM invoice_order_operations
WHERE manufacturer IS NOT NULL;


-- 9. Создание основной таблицы операций

CREATE TABLE operations_data (
    dt DATE,
    tm_time TIME,
    order_number INT,
    order_type_id INT,
    product_category_id INT,
    product_id INT,
    manufacturer_id INT,
    cnt INT,
    price FLOAT,
    selling_price FLOAT
);


-- 10. Заполнение основной таблицы
-- Объединение исходных данных со справочниками

INSERT INTO operations_data (
    dt,
    tm_time,
    order_number,
    order_type_id,
    product_category_id,
    product_id,
    manufacturer_id,
    cnt,
    price,
    selling_price
)
SELECT
    i.dt,
    i.tm_time,
    i.order_number,
    o.order_type_id,
    pc.product_category_id,
    p.product_id,
    m.manufacturer_id,
    i.cnt,
    i.price,
    i.selling_price

FROM invoice_order_operations AS i

LEFT JOIN order_type AS o
    ON i.order_type = o.order_type

LEFT JOIN product_category AS pc
    ON i.product_category = pc.product_category

LEFT JOIN product AS p
    ON i.product = p.product

LEFT JOIN manufacturer AS m
    ON i.manufacturer = m.manufacturer;


-- 11. Проверка заполнения основной таблицы

SELECT COUNT(*) AS total_rows
FROM operations_data;


-- 12. Проверка диапазонов цен

SELECT
    MIN(price) AS min_price,
    MAX(price) AS max_price,
    AVG(price) AS avg_price
FROM operations_data;


-- 13. Проверка количества

SELECT
    MIN(cnt) AS min_quantity,
    MAX(cnt) AS max_quantity,
    AVG(cnt) AS avg_quantity
FROM operations_data;


-- 14. Количество операций по категориям

SELECT
    product_category_id,
    COUNT(*) AS operations_count
FROM operations_data
GROUP BY product_category_id;


-- 15. Количество операций по производителям

SELECT
    manufacturer_id,
    COUNT(*) AS operations_count
FROM operations_data
GROUP BY manufacturer_id;
