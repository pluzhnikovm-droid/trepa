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

