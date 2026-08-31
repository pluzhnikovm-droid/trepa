--- 1 - Посчитайте running total операций клиента.
SELECT sum(amount) OVER (PARTITION BY client_id ORDER BY operation_dt)
FROM transactions 

--- 2 - Для каждой категории покажите долю выручки от общей выручки.
SELECT revenue * 1.0 / SUM(revenue) OVER () AS r
FROM category_sales

--- 3 - Покажите долю товара в выручке своей категории.
SELECT revenue * 1.0 / sum(revenue) OVER (PARTITION BY category)
FROM product_sales

--- 4 - Посчитайте сумму за текущий и два предыдущих дня.
SELECT sum(revenue) OVER (ORDER BY dt ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS чёзанахуй
FROM daily_sales

--- 5 - Посчитайте баланс после каждой операции.
SELECT sum(amount) OVER (PARTITION BY account_id ORDER BY operation_dt) AS balance
FROM operations

--- 6 - Покажите рядом с каждым заказом общую сумму заказов клиента
select *, sum(amount) over (partition by client_id ) as s
from orders

--- 7 - Посчитайте накопительную выручку внутри каждого месяца.
select *, sum(amount) over (partition by date_trunc('month', order_dt) order by order_dt)
from orders

--- 8 - Посчитайте накопленные баллы пользователя.
select *, sum(points) over (partition by user_id order by earned_at) as s
from points

--- 9 - По движениям товара посчитайте остаток после каждого движения.
select *, sum(qty_delta) over (partition by sku_id order by movement_dr)
from stock_movements

--- 10 - Сначала посчитайте дневную выручку, затем накопительную дневную выручку.
with dd as (
select *, sum(amount) as s
from orders
group by order_dt
)
select *, sum(s) over(order by order_dt)
from dd