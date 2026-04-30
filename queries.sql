USE goit_hw03;

-- 1. Extract year, month, and day from the date attribute
SELECT
    id,
    date,
    YEAR(date) AS order_year,
    MONTH(date) AS order_month,
    DAY(date) AS order_day
FROM orders;


-- 2. Add one day to the date attribute
SELECT
    id,
    date,
    DATE_ADD(date, INTERVAL 1 DAY) AS date_plus_one_day
FROM orders;


-- 3. Show the timestamp value of the date attribute
SELECT
    id,
    date,
    UNIX_TIMESTAMP(date) AS date_timestamp
FROM orders;


-- 4. Count rows where date is between 1996-07-10 00:00:00 and 1996-10-08 00:00:00
SELECT
    COUNT(*) AS orders_count
FROM orders
WHERE date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';


-- 5. Create JSON object with id and date
SELECT
    id,
    date,
    JSON_OBJECT('id', id, 'date', date) AS order_json
FROM orders;