--- 1 - Для каждого месяца посчитайте изменение выручки относительно прошлого месяца
select month_dt, revenue, revenue - lag(revenue) over (order by month_dt) 
from monthly_revenue 

--- 2 - Для каждого заказа покажите дату следующего заказа этого же клиента.
select client_id, order_id, order_dt, 
lead(order_dt) over (partition by order_id order by order_dt)
from orders

--- 3 - Покажите, как менялась цена товара относительно предыдущей записи.
select product_id, changed_at, price,
lag(price) over (partition by product_id order by changed_at)
from price_gistory

--- 4 - Посчитайте процентный рост метрики к предыдущему дню.
select dt, metric, 
(metric - lag(metric) over (order by dt)) / lag(metric) over (order by dt) * 100.0
from daily_metrics 

--- 5 - Найдите события пользователя, между которыми прошло больше 7 дней.
with dd as (
select user_id, event_dt
lag(event_dt) over (partition by user_id order by edent_dt) as ls
from events
)
select *
from dd
where event_dt - ls > 7

--- 6 - Выведите строки, где статус заявки изменился относительно предыдущего статуса.
with dd as (
select ticket_id, changed_at, status, 
lag(status) over (partition by ticket_id order by changed_at) as st
from ticket_status
)
select *
from dd
where st is null or status != st

--- 7 - Для каждого визита покажите количество дней до следующего визита клиента
select client_id, visit_dt,
lead(visit_dt, 0, 1) over (partition by client_id order by visit_dt) - visit_dt as cnt_d
from visits 

--- 8 - Посчитайте изменение остатка товара относительно предыдущей инвентаризации
select sku_id, stock_dt, stock_cnt,
stock_cnt - lag(stock_cnt) over (partition by sku_id order by stock_dt) as st_dt
from stock 

--- 9 - Найдите дни, когда выручка стала меньше предыдущего дня.
with dd as (
select dt, amount,
lag(amount) over (order by dt) as ld 
from revenue
)
select *
from dd
where amount < ld 

--- 10 - Найдите даты, после которых следующее событие наступило не на следующий день.
with dd as (
select event_dt, lead(event_dt) over (order by event_dt) - event_dt as cnt
from calendar_events
)
select *
from dd 
where cnt > 1
