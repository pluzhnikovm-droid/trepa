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

--- 17 - Верните eid, name всех сотрудников, чьё имя встречается больше одного раза. Порядок: eid.
with dd as (
    select eid, name, count(name) over (partition by name) as cnt
    from employees
)
select eid, name  
from dd 
where cnt > 1
order by eid 

--- 18 - Выведите uid с paid-заказом и в январе, и в феврале 2026 года. Порядок: uid.
select uid  
from orders 
where status = 'paid' and day >= '2026-01-01' and day < '2026-03-01'
group by uid  
having count(distinct date_trunc('month', day)) = 2

--- 19 - Выведите uid с paid-покупками в январе, но без paid-покупок в феврале 2026. Порядок: uid.
select uid  
from orders 
where status = 'paid' and day >= '2026-01-01' and day < '2026-02-01' and uid not in (
    select uid 
    from orders
    where status = 'paid' and day >= '2026-02-01' and day < '2026-03-01'
)
group by uid 

--- 20 - Для каждого city выведите conversion — долю пользователей хотя бы с одним paid-заказом 
--- среди всех зарегистрированных в этом городе. Не проценты. Порядок: city.
with dd as (
    select distinct u.uid as users_with_paid, u.city
from users u
join orders o
on u.uid = o.uid 
where status = 'paid'
)
select dd.city, (count(dd.users_with_paid) * 1.0 / (select count(ul.uid)
from users ul
where ul.city = dd.city)) as conversation 
group by dd.city 
order by dd.city

--- 21 - Выведите uid, oid первого заказа любого статуса. Порядок событий: day, затем oid.
--- Порядок результата: uid.
with dd as (
    select uid, oid, row_number() over (partition by uid order by day, oid) as rn
from orders 
)
select uid, oid
from dd 
where rn = 1
order by uid 

--- 22 - Выведите uid, oid последнего заказа любого статуса по (day, oid). Порядок результата: uid.
with dd as (
    select uid, oid, row_number() over (partition by uid order by day desc, oid) as rn 
    from orders
)
select uid, oid
from dd 
where rn = 1
order by uid 

--- 23 - Выведите uid, oid второго paid-заказа по (day, oid).
--- Клиентов с менее чем двумя такими заказами исключите. Порядок: uid.
with dd as (
    select uid, oid, row_number() over (partition by uid order by day, oid) as rn,
    count(oid) over (partition by uid) cnt
    from orders
    where status = 'paid'
)
select uid, oid 
from dd 
where rn = 2 and cnt >= 2
order by uid 

--- 24 - Для каждого заказа любого статуса выведите oid, running — сумму amount текущего и всех 
--- предыдущих заказов клиента по (day, oid). Порядок результата: oid.
select oid, sum(amount) over (partition by uid order by day, oid) as running
from orders
order by oid


--- 25 - Для каждого заказа выведите oid, previous — amount предыдущего заказа того же uid по (day, oid);
--- для первого NULL. Учитывайте все статусы. Порядок: oid.
select oid, lag(amount) over (partition by oid order by day, oid) previous 
from orders
order by oid

--- 26 - Для каждого заказа любого статуса выведите oid, gap — число календарных дней до следующего
--- заказа клиента по (day, oid); для последнего NULL. Порядок: oid.
select oid, lead(day) over (partition by uid order by day, oid) - day as gap 
from orders
order by oid 

--- 27 - Выведите eid, salary сотрудников с одной из двух наибольших различных известных зарплат в своём
--- dept. При равенстве оставляйте всех. Порядок: eid.
with dd as (
    select eid, salary, dense_rank() over (partition by dept order by salary desc) as dr  
    from employees
    where salary is not null
)
select eid, salary 
from dd 
where dr <= 2 
order by eid

--- 28 - Выведите eid, salary, где salary строго больше среднего известных зарплат dept. Порядок: eid.
with dd as (
    select eid, salary, avg(salary) over (partition by dept) as avgg
    from employees
)
select eid, salary
from dd 
where salary > avgg
order by eid 

--- 29 - Для каждого заказа любого статуса выведите oid, share = amount / сумма amount этого клиента. Порядок: oid.
select oid, amount * 1.0 / sum(amount) over (partition by uid) as share 
from orders
order by oid

--- 30 - Для каждого заказа выведите oid, moving — среднее amount текущего и максимум двух предыдущих 
--- заказов клиента по (day, oid). Любые статусы; для первых строк используйте доступные заказы. Порядок: oid.
select oid, avg(amount) over (
    partition by uid
    order by day, oid
    rows between 2 preceding 
    and current row
) as moving
from orders
order by oid

--- 31 - Выведите n_rows — число строк logs, n_values — число непустых value,
--- n_users — число различных uid. Одна строка.
select count(*) as n_rows, count(value) as n_values, 
count(distinct uid) as n_users
from logs

--- 32 - Выведите rid, value, заменив отсутствующий value нулём. Порядок: rid.
select rid, coalesce(value, 0)
from logs
order by rid 

--- 33 - 
with dd as (
    select uid, value, row_number() over (partition by uid order by rid desc) rn
from logs 
)
select uid, value 
from dd 
where rn = 1
order by uid

--- 34 - Найдите пары uid, value, которые встречаются больше одного раза,
--- и выведите n. NULL при группировке считайте отдельным значением. Порядок: uid, value; NULL первым.
with dd as (
    select uid, value, count(*) over (partition by uid, value) as n
    from logs
)
select distinct uid, value, n  
from dd 
where n > 1
order by uid, value nulls first 

--- 35 - Выведите rid, tag после удаления пробелов по краям и перевода
--- в нижний регистр; NULL сохраните. Порядок: rid
select rid, lower(trim(tag)) tag 
from logs
order by rid 

--- 36 - Выведите uid, missing_share — долю строк с NULL в value для каждого пользователя. Порядок: uid.
select uid, avg(case when value is null then 1.0 else 0 end) as missing_share
from logs
group by uid
order by uid 

--- 37 - Выведите различные uid из logs, отсутствующие среди непустых uid в blocked. Порядок: uid.
select dictinct uid 
from logs 
where uid not in (
    select uid 
    from blocked 
    where uid is not null 
)
order by uid 

--- 38 - Для каждого uid найдите value из строки с наибольшим rid среди строк с непустым value.
--- Пользователей без известных значений исключите. Выведите uid, value по uid.
with dd as (
    select uid, value, row_number() over (partition by uid order by rid desc) as rn  
from logs 
where value is not null  
) 
select uid, value 
from dd 
where rn = 1 

--- 39 - 
select rid, (case when value is not null then value else avg(value) over (PARTItion by uid) end) as filled
from logs 
order by rid 

--- 40 - 
select uid, count(distinct value) as n_distinct
from logs
where value is not null
group by uid
having count(DISTINCT value) >= 2 
order by uid 

--- 41 - 
select day, count(distinct uid)
from events
group by day 
order by day

--- 42 - 
select step, count(distinct uid) users
from events 
group by step 
order by step 
