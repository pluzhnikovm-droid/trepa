--- 1 - Найдите сотрудников, которые старше руководителя своего отдела.
select e.employee_id
from employees e
join employees d
on e.employee_id = d.employee_id and d.is_manager = true
where e.is_manager = false and d.birth_dt < d.birth_dt

--- 2 - Выведите уникальные пары клиентов из одного города.
select c1.client_id, c2.client_id
from clients c1
join clients c2
on c1.client_id > c2.client_id and c1.city = c2.city

--- 3 - Найдите пары разных клиентов с одинаковым телефоном
select c1.client_id, c2.client_id
from clients c1
join clients c2
on c1.client_id > c2.client_id and c1.phone = c2.phone

--- 4 - Посчитайте место команды по очкам через self join. 
select t1.team, count(distinct t2.points) + 1 as place
from teams t1
left join teams t2 
on t2.points > t1.points
group by t1.team

--- 5 - Найдите товары дороже товара с product_id = 1.
select p1.product_id 
from products p1
join products p2
on p2.product_id = 1
where p1.price > p2.price

--- 6 - Найдите пары интервалов одного пользователя, которые пересекаются.
select s1.start_ts, s2.start_ts, s1.end_ts, s2.end_ts 
from sessions s1
join sessions s2
on s1.user_id = s2.user_id
and s1.start_ts < s2.end_ts 
and s2.start_ts < s1.end_ts 
and s1.session_id < s2.session_id

--- 7 - Выведите сотрудника и имя его менеджера
select e2.name, e1.name 
from employees e1
join employees e2
on e1.manager_id = e2.employee_id
where e1.manager_id is not null

--- 8 - Для каждого результата найдите количество результатов больше него
select s1.score, count(s2.score)
from scores s1
left join scores s2
on s1.score > s2.score
group by s1.score

--- 9 - Найдите пары сотрудников из одного отдела, исключая пару с самим собой.
select e1.employee_id, e2.employee_id
from employees e1
join employees e2
on e1.department_id = e2.department_id and e1.employee_id <> e2.employee_id
and e1.employee_id > e2.employee_id

--- 10 - Найдите пары заказов одного клиента, где второй заказ дороже первого.
select o1.order_id, o2.order_id
from orders o1
join orders o2
on o1.client_id = o2.client_id 
and o1.order_id > o2.order_id
and o1.amount < o2.amount