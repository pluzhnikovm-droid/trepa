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