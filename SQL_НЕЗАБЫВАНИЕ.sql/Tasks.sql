ТАБЛИЧКИ

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department_id INT,
    salary NUMERIC,
    hire_date DATE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount NUMERIC
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100)

--- 1 - Найдите топ-3 сотрудников в каждом отделе по зарплате, выведите их имена, отделы и ранг. Исключите сотрудников с зарплатой ниже 30000.
with dd as (Select employees.id, employees.first_name, employees.last_name,
 employees.department_id,
 rank() over (partition by employees.department_id order by employees.salary desc) as rnk
 from employees
 where salary >= 30000 
)
select first_name, last_name,
department_id, rnk 
 from dd
 where rnk <= 3

--- 2 - Выведите сотрудников, чья зарплата выше средней по их отделу,
--- с указанием отдела и разницы от средней зарплаты.
with dd as (
    select *, avg(salary) over (partition by department_id) as avgg,
(salary - avg(salary) over (partition by department_id)) as diff
from employees
)
select *
from dd
where salary > avgg

--- 3 - Для каждого отдела найдите сотрудника с самой высокой зарплатой и выведите его имя, отдел и зарплату.
--- Исключите отделы с менее чем 3 сотрудниками.
with dd as (
    select first_name fn, last_name ln, department_id di, salary s, 
dense_rank() over (partition by department_id order by salary desc) as drnk
from employees
)
select fn, ln, di, s
from dd
where drnk = 1 and di in (select department_id
    from employees
    group by department_id
    having count(*) >= 3) 

--- 4 - Выведите клиентов и их заказы, добавив ранг заказов по сумме для каждого клиента.
--- Показать только заказы с суммой > 1000.
select customer_id, order_id, 
dense_rank() over (partition by customer_id order by amount desc) 
from orders
where amount > 1000

--- 5 - Найдите сотрудников, нанятых последними в своих отделах,
--- с указанием их имени, отдела и даты найма.
with dd as (
    select first_name f, last_name l , d.department_name n, hire_date hd,
dense_rank() over (partition by department_id order by hire_date asc) as dr
from employees
join departments d 
on d.department_id = employees.department_id
)
select f, l, n, hd
from dd
where dr = 1

--- 6 - Выведите сумму заказов по клиентам и их долю от общей суммы всех заказов,
--- но только для клиентов с более чем 2 заказами.
select customer_id, sum(amount), sum(amount) * 1.0 / (select sum(amount) as sum
from orders)
from orders
group by customer_id
having count(order_id) > 2

--- 7 - Покажите сотрудников, чья зарплата входит в топ-10% по их отделу, 
--- с указанием ранга.
with dd as (
    select first_name f, last_name l, department_id di, salary s,
           dense_rank() over (partition by department_id order by salary desc) drnk,
           (count(*) over (partition by department_id) / 10) cnt
           from employees
)
select f, l, di, s, drnk
from dd
where drnk <= cnt 
 

--- 8 - Выведите заказы с указанием,
--- сколько дней прошло с предыдущего заказа того же клиента.
select order_id, coalesce(order_date - lag(order_date) over (partition by customer_id order by order_date), 0)
from orders

--- 9 - Найдите отделы, где средняя зарплата выше 50000,
--- и выведите сотрудников с их рангом по зарплате в этих отделах
select employee_id, dense_rank() over (partition by department_id order by salary desc)
from employees
where department_id in (
    select department_id di
from employees
group by department_id
having avg(salary) > 50000
)

--- 10 - Выведите клиентов, у которых есть заказы с суммой выше средней по всем заказам,
--- и добавьте их общее количество заказов.
select customer_id, count(order_id) cnt
from orders
group by customer_id
having customer_id in (
    select customer_id
    from orders
    where amount > (select avg(amount)
    from orders)
)

--- 11 - Выведите сотрудников и их зарплаты, добавив столбец с общей суммой зарплат в их отделе, 
--- но только для отделов с более чем 5 сотрудниками. 
with dd as (
    select department_id, sum(salary) ss
from employees 
group by department_id
having count(*) > 5)
select id, salary, department_id,  ss
from employees
join dd
on dd.department_id = employees.department_id

--- 12 - Покажите заказы, где сумма заказа выше средней суммы заказов за тот же месяц,
--- с указанием клиента.
select order_id, customer_id
from orders o
where amount > (select avg(amount)
from orders o2
where date_trunc('month', o.order_date) = date_trunc('month', o2.order_date)
)

--- 13 - Выведите сотрудников с их зарплатами и кумулятивной суммой зарплат по отделу,
--- отсортированной по дате найма.
select employees.id, salary, 
sum(salary) over (partition by department_id order by hire_date, id)
from employees

--- 14 - Найдите клиентов, у которых максимальная сумма заказа превышает 5000,
--- и выведите их заказы с рангом по сумме.
select customer_id, order_id, dense_rank() over (partition by customer_id order by amount desc)
from orders
where customer_id in (select customer_id
from orders
group by customer_id
having max(amount) > 5000)

--- 15 - Выведите сотрудников, чья зарплата растет по сравнению с предыдущим сотрудником
--- в том же отделе (по дате найма).
with dd as (
    select id, department_id, salary, lag(salary) over (partition by department_id order by hire_date, id) lg
from employees
)
select id, department_id, salary
from dd
where salary > lg

--- 16 - Покажите общее количество заказов по клиентам и их долю от всех заказов,
--- но только для заказов за 2024 год.
with dd as (
    select customer_id, count(order_id) cnt
    from orders
    where order_date >= DATE '2024-01-01' and order_date < DATE '2025-01-01'
    group by customer_id

)
select customer_id, cnt, cnt * 1.0 / sum(cnt) over ()  as dolya
from dd 

--- 17 - Выведите сотрудников, чья зарплата выше медианной по их отделу.
with dd as (
    select id, salary, ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY salary DESC) rn, 
COUNT(*) OVER (PARTITION BY department_id) / 2 as cnt
from employees
)
select id, salary
from dd
where rn <= cnt

--- 18 - Найдите заказы, где сумма превышает сумму следующего заказа того же клиента.
with dd as (select customer_id, order_id, amount,
 lead(amount) over (partition by customer_id order by order_date ) ld
from orders
)
select order_id
from dd
where amount > ld

--- 19 - Выведите отделы с более чем 4 сотрудниками и их среднюю зарплату,
--- добавив ранг отделов по средней зарплате.
with dd as (
    select department_id, count(id) cnt, 
avg(salary) avgg
from employees
group by department_id
)
select department_id, cnt, avgg, dense_rank() over (order by avgg desc)
from dd
where cnt > 4 

--- 20 - Покажите сотрудников,
--- чья зарплата составляет более 20% от общей суммы зарплат в их отделе.
WITH dd AS (
    SELECT department_id, SUM(salary) AS sums
    FROM employees
    GROUP BY department_id
)
SELECT e.department_id, e.id, e.salary
FROM employees e
JOIN dd ON e.department_id = dd.department_id
WHERE e.salary > dd.sums * 0.2

--- 21 - Выведите клиентов и их заказы, добавив столбец с максимальной суммой заказа 
--- по клиенту. Показать только заказы за последние 6 месяцев.
select customer_id, order_id, order_date, max(amount) over (partition by customer_id) as mx
from orders
where order_date >= now() - interval '6 months'

--- 22 - Найдите сотрудников, чья зарплата выше средней зарплаты сотрудников,
--- на нанятых в том же году, и выведите их отдел.
with dd as (
    select avg(salary) as avgg, extract(year from hire_date) as hire_year
from employees
group by extract(year from hire_date)
)
select e.id, e.department_id, e.salary, dd.avgg
from employees e
join dd 
on extract(year from e.hire_date) = dd.hire_year
where e.salary > dd.avgg

--- 23 Выведите заказы с указанием,
--- сколько заказов было сделано клиентом до текущего заказа.
select order_id, order_date,
ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date) - 1, customer_id
from orders

--- 24 - Найдите отделы, где максимальная зарплата превышает 100000,
--- и выведите сотрудников с их долей от максимальной зарплаты.
with dd as (
    select department_id, max(salary) as mx
from employees
group by department_id
having max(salary) > 100000
)
select dd.department_id, employees.id, salary * 1.0 / mx as Доля
from dd
join employees
on dd.department_id = employees.department_id 

--- 25 - Выведите сотрудников и их зарплаты, 
--- добавив столбец с разницей от средней зарплаты по всем сотрудникам, нанятым позже.
select e1.id, e1.salary, e1.salary - (
    select avg(salary)
    from employees e2
    where e2.hire_date > e1.hire_date
)
from employees e1
order by e1.hire_date

--- 26 - Покажите клиентов с их общим количеством заказов и рангом по количеству заказов,
--- но только для клиентов с суммой заказов > 10000.
with dd as (
    select customer_id, count(order_id) cnt
from orders
group by customer_id
having sum(amount) > 10000
)
select customer_id, cnt,
dense_rank() over (order by cnt desc) as dr
from dd

--- 27 - Выведите заказы, где сумма заказа выше средней суммы предыдущих заказов клиента.
select order_id, amount
from orders o1
where amount > (select avg(amount)
from orders o2
where o1.customer_id = o2.customer_id
and o1.order_date > o2.order_date)

--- 28 - Найдите сотрудников, чья зарплата входит в нижние 25% по отделу, и выведите их отдел.
with dd as (
    select id, department_id, salary,
    row_number() over (partition by department_id order by salary asc) as rw,
    count(*) over (partition by department_id) as cnt
    from employees
)
select id, department_id
from dd
where rn <= cnt * 0.25

--- 29 - Выведите клиентов, у которых средняя сумма заказа выше средней суммы всех заказов, 
--- и их общее количество заказов.
select customer_id, avg(amount) av, count(order_id) cnt
from orders
group by customer_id 
having avg(amount) > (select avg(amount)
from orders)

---- 30 - Покажите сотрудников, нанятых в первые 10% по дате найма в их отделе, и выведите их зарплату.
with dd as (
    select id, salary, department_id, dense_rank() over (partition by department_id order by hire_date asc) as rn,
count(*) over (partition by department_id) as cnt
from employees
)
select id, salary, department_id
from dd
where rn <= ceil(cnt * 0.10)

--- 31 - Выведите заказы, где сумма заказа составляет более 50% от максимальной суммы заказа клиента.
select order_id, amount
from orders o1
where amount > (select max(amount)
from orders o2
where o1.customer_id = o2.customer_id) / 2.0

--- 32 - Найдите отделы, где минимальная зарплата выше 20000,
--- и выведите сотрудников с их рангом по зарплате.
select department_id, id, dense_rank() over (partition by department_id order by salary desc)
from employees
where department_id in (select department_id
from employees
group by department_id
having min(salary) > 20000)

--- 33 - Выведите клиентов и их заказы, добавив столбец с количеством заказов клиента за тот же месяц.
select customer_id, order_id, count(order_id) over (partition by date_trunc('month', order_date), customer_id)
from orders

--- 34 - Покажите сотрудников, чья зарплата ниже средней зарплаты сотрудников,
--- нанятых раньше, и выведите их отдел.
select id, department_id 
from employees e1
where salary < (
    select avg(salary)
from employees e2
where e2.hire_date < e1.hire_date)

--- 35 - Выведите сотрудников, чья зарплата выше 75-го процентиля зарплат в их отделе.
with dd as (
    select id, salary, department_id, row_number() over (partition by department_id order by salary desc) as dr,
count(*) over (partition by department_id) as cnt
from employees
)
select id, salary, department_id
from dd 
where dr <= ceil (0.25 * cnt)

--- 36 - Найдите заказы, сделанные в последний день месяца, и выведите их сумму и клиента.
select order_id, customer_id, amount
from orders
where order_date = (DATE_TRUNC('month', order_date) + INTERVAL '1 month - 1 day')::DATE 

--- 37 - Выведите сотрудников, чья зарплата выше средней по всем отделам, и их ранг по зарплате в компании.
select id, salary, dense_rank() over (order by salary desc)
from employees
where salary > (select avg(salary)
from employees)

--- 38 - Покажите клиентов, у которых есть заказы в каждом месяце 2024 года, и их общее количество заказов.
select customer_id, count(order_id), count(distinct date_trunc('month', order_date)) as cnt
from orders
where order_date >= '2024-01-01' AND order_date < '2025-01-01'
group by customer_id
having count(distinct date_trunc('month', order_date)) = 12

--- 39 - Выведите сотрудников, чья зарплата составляет менее 10% от общей суммы зарплат их отдела.
with dd as (
    select id, salary, department_id, sum(salary) over (partition by department_id) as sum_dep
from employees
)
select id, salary 
from dd
where salary < sum_dep * 0.1 

--- 40 - Найдите заказы, где сумма заказа выше суммы всех предыдущих заказов клиента в том же году.
select order_id, amount, customer_id
from orders o1
where amount > coalesce((
    select sum(amount)
    from orders o2
    where o1.customer_id = o2.customer_id 
      and extract('year' from o1.order_date) = extract('year' from o2.order_date)
      and o2.order_date < o1.order_date
), 0)

--- 41 - Выведите сотрудников, чья зарплата выше средней зарплаты их отдела за предыдущий год найма.
select id, salary
from employees e1
where salary > (
    select avg(salary)
    from employees e2
    where e1.department_id = e2.department_id
    and extract('year' from e2.hire_date) = extract('year' from e1.hire_date) - 1

)

--- 42 - Покажите клиентов, у которых максимальная сумма заказа за месяц превышает 10000, и их заказы.
with dd as (
    select order_id, customer_id, amount, order_date, max(amount) over (partition by customer_id,
    date_trunc('month', order_date) as mx)
    from orders
)
select order_id, customer_id, amount, order_date
from dd 
where mx > 10000

--- 43 - Выведите сотрудников, чья зарплата равна минимальной зарплате их отдела, и укажите их отдел.
with dd as (
    select id, salary, department_id, min(salary) over (partition by department_id) as mn
from employees
)
select id, department_id, salary
from dd 
where salary = mn

--- 44 - Найдите заказы, где сумма заказа выше средней суммы заказов за предыдущие 3 месяца.
select order_id, amount
from orders
where amount > (
    select avg(amount)
    from orders
    where order_date >= now() - interval '3 month'
)

--- 45 - Выведите сотрудников, чья зарплата выше средней зарплаты сотрудников с более поздней датой найма 
--- в том же отделе.
select id, salary 
from employees e1
where salary > (
    select avg(salary)
    from employees e2
    where e1.department_id = e2.department_id
    and e1.hire_date < e2.hire_date
)

--- 46 - Покажите клиентов, у которых сумма заказов за каждый квартал 2024 года превышает 5000.
with dd as (
    select customer_id, extract(quarter from order_date)) as qs, sum(amount) as sm
from orders
where order_date >= '2024-01-01' AND order_date < '2025-01-01'
group by customer_id, extract(quarter from order_date)) as qs
)
select customer_id
from dd 
where sm > 5000
group by customer_id
having count(distinct qs) = 4

--- 47 - Выведите сотрудников, чья зарплата равна второй по величине зарплате в их отделе.
with dd as (
    select id, dense_rank() over (partition by department_id order by salary desc) as dr
from employees
)
select id
from dd
where dr = 2

--- 48 - Найдите заказы, где сумма заказа составляет менее 5% от общей суммы заказов клиента.
select order_id, customer_id, amount
from orders o1
where amount < (
    select sum(amount) * 0.05
    from orders o2
    where o1.customer_id = o2.customer_id
)

--- 49 - Выведите сотрудников, нанятых в тот же месяц, что и самый первый сотрудник их отдела.
with dd as (
    select id, hire_date, MIN(hire_date) OVER (PARTITION BY department_id) as dr
from employee
)
select id, hire_date
from dd
where EXTRACT(MONTH FROM hire_date) = EXTRACT(MONTH FROM first_hire_date)

--- 50 - Покажите клиентов, у которых каждый заказ имеет сумму выше средней суммы всех их заказов.
select customer_id
from orders
group by customer_id
having min(amount) > (
    select avg(amount)
    from orders
)

--- 1 - Найдите топ-3 сотрудников в каждом отделе по зарплате, выведите их имена, отделы и ранг.
--- Исключите сотрудников с зарплатой ниже 30000.
with dd as (
    select id, department_id, dense_rank() over (partition by department_id order by salary desc) as dr
from employees
where salary >= 30000
)
select id, department_id, dr
from dd
where dr <= 3

--- 2 - Выведите сотрудников, чья зарплата выше средней по их отделу,
--- с указанием отдела и разницы от средней зарплаты.
with dd as (
    select id, department_id, salary, avg(salary) over (partition by department_id) as avgg
    from employee
)
select id, department_id, salary - avgg
from dd
where salary > avgg