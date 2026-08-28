--- 1 - Посчитайте выручку и количество заказов по категориям
SELECT sum(amount), count(order_id), category 
FROM orders
GROUP BY category

--- 2 - Найдите пользователей, у которых были заказы во всех трех месяцах.
SELECT user_id
FROM orders
WHERE order_dt >= DATE '2026-01-01' AND order_dt < DATE '2026-04-01'
GROUP BY user_id
HAVING COUNT(DISTINCT DATE_TRUNC('month', order_dt)) = 3

--- 3 - Посчитайте средний чек по тарифу, оставив тарифы с минимум двумя платежами.
SELECT tariff, avg(amount)
FROM payments
GROUP BY tariff
HAVING count(*) >= 2

--- 4 - Посчитайте количество уникальных товаров в каждом заказе.
SELECT count(DISTINCT sku_id)
FROM order_items
GROUP BY order_id

--- 5 - По каждому клиенту посчитайте успешные и неуспешные платежи.
SELECT client_id,
count(*) FILTER (WHERE status = 'success') AS success_cnt,
count(*) FILTER (WHERE status != 'succes') AS fail_cnt
FROM payments
GROUP BY client_id

--- 6 - Для каждого клиента найдите первую и последнюю дату заказа.
SELECT client_id, min(order_dt), max(order_dt)
FROM orders
GROUP BY client_id

--- 7 - Посчитайте месячную выручку
SELECT date_trunc('month', orders_dt), sum(amount)
FROM orders
GROUP BY date_trunc('month', orders_dt)

--- 8 - Найдите клиентов с суммарными покупками больше 1000.
SELECT client_id, sum(amount)
FROM orders
GROUP BY client_id
HAVING sum(amount) > 1000

--- 9 - Посчитайте выручку по категориям и долю категории от общей выручки.
WITH dd AS( 
SELECT sum(amount) AS revenue, category
FROM orders
GROUP BY category 
)
SELECT category, revenue, revenue * 1.0 / sum(revenue)
FROM dd

--- 10 - Разбейте заказы на крупные и мелкие, посчитайте количество.
SELECT 
CASE WHEN amount >= 1000 THEN 'big' ELSE 'small' END AS order_size,
COUNT(*) AS orders_cnt
FROM orders
GROUP BY CASE WHEN amount >= 1000 THEN 'big' ELSE 'small' END