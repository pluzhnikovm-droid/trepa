--- 1 - Разбейте заказы на low/middle/high по сумме.
select orders, amount,
case when amount < 1000 then 'low'
when amount < 10000 then 'middle'
else 'high' end 
from orders

--- 2 - Разбейте клиентов на возрастные группы
select client_id, age, 
case when age < 27 then 'Зумеры'
when age < 46 then 'Миллениалы'
else 'Бумеры' end 
from clients

--- 3 - Приведите технические статусы платежей к бизнес-статусам.
select payment_id, status,
case when status = 'done' or status = 'ok' then 'успех'
when status = 'error' then 'ошибка'
else 'неизвестный статус' end 
from payments

--- 4 - Определите приоритет заявки по срочности и VIP-флагу.
select *, 
case when is_vip = 'true' then 'high'
when hours_left <= 10 then 'high'
when hours_left <= 20 then 'middle'
when hours_left <= 30 then 'low' 
else 'low' end 
from tickets

--- 5 - Расшифруйте код канала продаж
select sale_id, channel_code,
case when channel_code = 'W' then 'Web'
when channel_code = 'M' then 'Mobile'
when channel_code = 'P' then 'Partner'
else 'Unknown' end 
from sales

--- 6 - Разбейте клиентов по давности активации относительно 2026-04-30
select client_id, activation_date,
case when activation_date >= '2026-04-23' then 'до 7 дней'
when activation_date >= '2026-03-31' then '8-30 дней'
else 'больше 30 дней'end 
from clients

--- 7 - Определите риск по просрочке и сумме долга
select client_id, days_overdue, debt_amount,
case when days_overdue >= 30 and debt_amount >= 5000 then 'high'
when days_overdue >= 7 and debt_amount >= 1000 then 'middle'
else 'low' end as risk
from debts

--- 8 - Сегментируйте клиентов по количеству заказов
select client_id, orders_cnt,
case when orders_cnt = 0 then 'нет заказов'
when orders_cnt <= 5 then 'мало заказов'
else 'много заказов' end
from client_orders

--- 9 - Разбейте товары по уровню остатка.
select sku_id, stock_cnt,
case when stock_cnt = 0 then 'нет в наличии'
when stock_cnt <= 10 then 'низкий остаток'
else 'высокий остаток' end
from stock

--- 10 - Посчитайте сумму успешных и неуспешных платежей
select sum(case when status = 'success' then amount else 0 end) as success_sum,
sum(case when status = 'fail' then amount else 0 end) as fail_sum
from payments