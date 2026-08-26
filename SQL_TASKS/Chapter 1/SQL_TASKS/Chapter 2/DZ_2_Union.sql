--- 1 - Получите единый список id из двух таблиц без дублей.
select client_id
from web_clients
union
select client_id
from app_clients

101
102
103
104

--- 2 - Соберите общий лог событий из двух источников, сохранив повторяющиеся события.
select *
from web_events
union all
select *
from mobile_events

--- 3 - Получите уникальные пары client_id + city из двух витрин.
select *
from crm_clients
union 
select *
from billing_clients

--- 4 - Объедините id из двух систем, если в одной системе id хранится строкой.
select cast(user_id as int) as user_id 
from old_users
union
select user_id
from new_users

--- 5 - Получите пользователей, которые сделали покупку в январе или возврат в феврале
select user_id
from payments
where payment_dt >= DATE '2026-01-01' and payment_dt < DATE '2026-02-01'
union
select user_id
from refunds 
where refund_dt >= date '2026-02-01' and refund_dt < date '2026-03-01'

--- 6 - Объедините два списка чисел и выведите результат по возрастанию.
select num
from a
union
select num
from b 
order by num 

--- 7 - Соберите продажи из online/offline и сохраните источник строки
select 'online_sales', sale_id, amount
from online_sales
union all
select 'offline_sales', sale_id, amount
from offline_sales

--- 8 - Найдите клиентов, которые есть в обеих таблицах.
select client_id
from email_clients e join push_clients p
on e.client_id = p.client_id

select client_id
from email_clients
intersect 
select client_id
from push_clients

--- 9 - Найдите клиентов из первой таблицы, которых нет во второй.
select client_id
from all_clients
except
select client_id
from blocked_clients

--- 10 - Сложите продажи из двух таблиц и посчитайте общую выручку по дням.
select sale_dt, sum(amount) as sum
from sales_2025
group by sale_dt 
union all
select sale_dt, sum(amount) as sum
from sales_2026
group by sale_dt