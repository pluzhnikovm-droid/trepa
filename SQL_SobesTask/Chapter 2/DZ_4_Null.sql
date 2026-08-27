--- 1 - Найдите счета без даты закрытия.
select account_id, close_dt
from accounts
where close_dt is null 

--- 2 - Выведите баланс, заменив NULL на 0.
select account_id, coalesce(balance, 0) as balance 
from accounts

--- 3 - Посчитайте все строки и строки с заполненным телефоном
select count(*), count(phone)
from clients c 

--- 4 - Найдите клиентов, у которых нет заказов.
select c.client_id, o.order_id
from clients c left join orders o
on c.client_id = o.client_id
where o.client_id is null 

--- 5 - Найдите клиентов, которых нет в blacklist. Учтите, что в blacklist может быть NULL.
select client_id
from clients c 
where not exists (select b.client_id
from blacklist b
where c.client_id = b.client_id
)

--- 6 - Посчитайте клиентов по городу, заменив NULL на 'unknown'
select count(client_id), coalesce(city, 'unknown') as city
from clients 
group by coalesce(city, 'unknown') 

--- 7 - Посчитайте итоговую сумму как price * qty, если скидка может быть NULL
select sale_id, price, qty, discount,
(price * qty * coalesce(discount, 0)) as sum
from sales

--- 8 - Выведите заявки со статусом error или без статуса.
select ticket_id, status
from tickets
where status is null or status = 'error'

--- 9 - Найдите строки, где old_value и new_value отличаются, включая NULL.
select id, new_value, old_value
from changes
where coalesce(new_value, 'unknown') != coalesce(old_value, 'unknown')

--- 10 - Постройте флаг: заполнен ли email.
select client_id, email,
case when email is not null then 1 else 0 end 
from clients