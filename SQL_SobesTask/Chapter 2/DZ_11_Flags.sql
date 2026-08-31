--- 1 - Найдите пользователей, которые смотрели видео 101, но не смотрели 202
select user_id
from views
group by user_id
having max(case when video_id = 101 then 1 else 0 end ) = 1
and max(case when video_id = 202 then 1 else 0 end) = 0

--- 2 - Найдите пользователей, у которых есть purchase и нет refund
select user_id
from events 
group by user_id 
having max(case when event_type = purchase then 1 else 0 end) = 1
and max(case when event_type = refund then 1 else 0 end) = 0 

--- 3 - Поставьте флаг просрочки платежа.
select *, case when due_dt < paid_dt then 'просрочен'
when due_dt > paid_dt then 'не просрочен'
when paid_dt is null then 'нет платежа'
when due_dt = paid_dt then 'не просрочен' end
from payments

--- 4 - Найдите учеников, у которых есть пятерка и нет двоек.
select student_id
from marks
group by student_id 
having max(case when mark = 5 then 1 else 0 end) = 1
and max(case when mark = 2 then 1 else 0 end) = 0

--- 5 - Для каждого клиента постройте флаги наличия debit и credit.
select client_id, max(case when operation_type = debit then 1 else 0 end) as has_debit
max(case when operation_type = credit then 1 else 0 end) as has_credit
from operation
group by client_id

--- 6 - Найдите пользователей, дошедших до оплаты.
select user_id, max(case when event_type = pay then 1 else 0 end) as 'дошел'
from events
group by user_id

--- 7 - Найдите клиентов, активных и в web, и в mobile.
select client_id
from activity
group by client_id 
having max(case when channel = 'web' then 1 else 0 end) = 1
and max(case when channel = 'mobile' then 1 else 0 end) = 1

--- 8 - Поставьте флаг, достиг ли клиент суммы покупок 1000
with dd as (
select client_id, sum(amount) as sum
from orders
group by client_id
)
select client_id, case when sum >= 1000 then 1 else 0 end
from dd

--- 9 - Найдите пользователей с регистрацией, но без первого заказа
select user_id
from events
group by user_id 
having max(case when event_type = 'registration' then 1 else 0 end) = 1
and max(case when event_type = 'first_order' then 1 else 0 end) = 0

--- 10 - Отметьте первую покупку клиента.
with dd as (
select client_id, min(order_dt) as minn
from orders 
group by client_id
)
select client_id, order_dt, (case when minn = order_dt then 1 else 0 end) as first_b
from dd
join orders 
on dd.client_id = orders.client_id