--- 1 - Выведите oid и amount оплаченных заказов с суммой не меньше 200. Порядок: oid по возрастанию.
select oid, amount 
from orders
where status = 'paid' and amount >= 200
order by oid asc 

--- 2 - Выведите разные city в алфавитном порядке.
select distinct city
from users
order by city asc 

--- 3 - Выведите oid, day всех заказов января 2026 года, включая отмены и возвраты. Порядок: oid.
select oid, day
from orders
where day >= '2026-01-01' and day < '2026-02-01'
order by oid

---  4 - Для клиентов с оплаченными заказами выведите uid, revenue — сумму amount только paid. Порядок: uid.
select uid, sum(amount) as revenue
from orders
where status = 'paid'
group by uid
order by uid

--- 5 - Выведите uid, n клиентов минимум с тремя paid-заказами. Порядок: uid.
select uid, count(uid) as cnt_paid
from orders 
where status = 'paid'
group by uid 
having count(id) >= 3
order by uid

--- 6 - Для каждого клиента с paid-заказами выведите uid, aov — среднее amount, без округления. Порядок: uid.
select uid, avg(amount) as aov
from orders
where status = 'paid'
group by uid 
order by uid

--- 7 - Выведите ровно два paid-заказа: oid, amount. Сортируйте по amount убыванию, при равенстве по oid возрастанию.
select oid, amount
from orders
where status = 'paid'
order by amount desc, oid ASC
limit 2

--- 8 - Выведите status, n для каждого присутствующего статуса, по status.
select status, count(status) as n     
from orders
group by status
order by status

--- 9 - Выведите city, n городов, где зарегистрировано минимум два пользователя. Порядок: city.
select city, count(registered) as cnt
from users
group by city
having count(registered) >= 2
order by city

--- 10 - Для каждого uid, имеющего заказы любого статуса, выведите spread = максимум amount минус минимум. Порядок: uid.
select disinct uid, max(amount) - min(amount) as spread
from orders
group by uid 
order by uid  

--- 10.1 - Напиши SQL-запрос, который найдет сотрудников, входящих в топ-2 по зарплате внутри своего отдела.
with dd as (
    select id, name, department_id, salary, row_number() over (partition by department_id order by salary desc) as rn
from employees
)
select department_id, name, salary
from dd 
where rn <= 2

--- 10.2 - 
with dd as (
    select user_id, order_date, lag(order_date) over (partition by user_id order by order_date) as prev_order_date
    from orders
)
select user_id, order_date, prev_order_date, order_date - prev_order_date as days_since_prev
from dd

--- 11 - 
select u.uid 
from users u
where not exists (
    select o.uid 
    from orders o  
    where u.uid = o.uid
)
order by uid 

--- 12 - 
select u.uid, coalesce(sum(o.amount), 0)
from users u
left join orders o
on o.uid = u.uid 
and status = 'paid'
group by u.uid
order by u.uid

--- 13 - 
select channel, sum(amount) as revenue
from users
join orders
on users.user_id = orders.order_id
where status = 'paid'
group by channel
order by channel

--- 14 - Посчитайте channel, revenue paid-покупок в диапазоне [registered, registered + 30 дней). Выведите только каналы с подходящими покупками, по channel.
select channel, sum(amount) as revenue
from users
join orders
on users.user_id = orders.user_id
where status = 'paid' and orders.day >= registered and orders.day < registered + interval '30 days'
group by channel
order by channel

--- 15 - Выведите eid, name, boss_name для всех сотрудников; при отсутствии руководителя boss_name = NULL. Порядок: eid.
select e.eid, e.name, b.name as boss_name
from employees e   
left join employees b   
on e.boss = b.eid  
order by e.eid

--- 16 - Выведите eid сотрудников с известной зарплатой строго больше зарплаты их руководителя. Порядок: eid.
select e.eid
from employees e  
join employees b  
on e.boss = b.eid
where e.salary > b.salary  
order by e.eid