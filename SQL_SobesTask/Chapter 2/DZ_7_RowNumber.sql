--- 1 - Для каждого объекта выберите самую свежую запись.
with dd as (
select *, row_number() over (partition by entity_id order by event_dt desc) as rn
from history 
)
select entity_id, event_dt, value, rn 
from dd
where rn = 1

--- 2 - Выведите первые 3 заказа каждого клиента.
with dd as (
select *, row_number() over (partition by client_id order by order_dt asc) as rn
from orders 
)
select *, rn  
from dd
where rn <= 3

--- 3 - Оставьте по одному событию на пару user_id + event_id, самое позднее.
with dd as (
select *, row_number() over (partition by user_id, event_id order by loaded_at desc) as rn
from events
)
select *, rn 
from dd 
where rn = 1 

--- 4 - Найдите самый крупный платеж каждого пользователя.
with dd as (
select *, row_number() over (partition by user_id order by amount desc, payment_id) as rn
from payments
)
select *, rn  
from dd 
where rn = 1

--- 5 - Найдите первую покупку каждого клиента.
with dd as (
select *, row_number() over (partition by client_id order by order_dt, order_id) as rn
from orders 
)
select *, rn 
from dd 
where rn = 1

--- 6 - Выведите последний статус каждой заявки
with dd as (
select *, row_number() over (partition by ticket_id order by changed_at desc) as rn
from ticket_status 
)
select status
from dd
where rn = 1

--- 7 - Оставьте одного пользователя на email: самого нового.
with dd as (
select *, row_number() over (partition by lower(email) order by created_at desc) as rn
from users
)
select email
from dd
where rn = 1

--- 8 - Выведите второй заказ каждого клиента.
with dd as (
select *, row_number() over (partition by client_id order by order_id, order_dt) as rn
from orders
)
select order_id
from dd
where rn = 2

--- 9 - Найдите актуальный адрес на 2026-04-30.
with dd as (
select *, row_number() over (partition by client_id order by valid_from desc) as rn
from address_history 
where valid_from <= date '2026-04-30'
)
select address
from dd
where rn = 1

--- 10 - Выберите одну максимальную транзакцию на клиента, при равенстве суммы берите меньший id
with dd as (
select *, row_number() over (partition by client_id order by amount desc, transaction_id asc) as rn
from transactions
)
select transactiond_id
from dd
where rn = 1