--- 1 - Найдите сотрудников со второй уникальной зарплатой в департаменте.
with dd as (
select *, dense_rank() over (partition by dep_id order by salary) as dr
from employees 
)
select name
from dd
where dr = 2

--- 2 - Покажите разницу RANK и DENSE_RANK на одинаковых баллах
select 
rank() over (order by score) as r,
dense_rank() over (order by score) as dr
from scores

--- 3 - Выведите товары, попавшие в топ-3 мест по выручке с учетом ties.
with dd as (
select *, rank() over (order by revenue desc) as r
from products
)
select *
from dd
where r <= 3

--- 4 - Посчитайте место каждой команды по очкам.
select *, dense_rank() over (order by points desc)
from teams

--- 5 - Найдите клиентов с третьей уникальной суммой покупок.
with dd as (
select *, dense_rank() over (order by total_amount desc) as dr
from client_totals
)
select client_id
from dd
where dr = 3

--- 6 - Присвойте товарам ранг по продажам внутри месяца.
select *, dense_rank() over (partition by month_dt order by revenue desc, product_id asc) as dd
from sales

--- 7 - Найдите худшие 2 результата по score.
with dd as (select *, dense_rank() over (order by score asc) as dr
from results
)
select name, score, dr
from dd
where dr < 3 

--- 8 - Сначала посчитайте выручку по категориям, затем ранжируйте категории.
with dd as (
select *, sum(amount) as s
from orders 
group by category
)
select *, 
dense_rank() over (order by s desc)
from dd

--- 9 - Выведите всех участников с максимальным баллом.
with dd as (
select *, rank() over (order by score desc) as r
from scores
)
select *
from scores
where r = 1

--- 10 - Для списка значений найдите второе уникальное значение.
with dd as (
select value, dense_rank() over (order by value) as dr
from numbers
)
select distinct value
from dd
where dr = 2