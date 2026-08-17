--- 1 - Соберите для событий с заполненным end_day нормальные даты начала и окончания. Базовая дата — 2001-01-01; start_day = 1 соответствует 2001-01-01.
select event_id, event_type,
'2001-01-01'::date + (start_day - 1) * interval '1 day' as start_date,
'2001-01-01'::date + (end_day - 1) * interval '1 day' as end_date
from events
where end_day is not null

--- 2 - Покажите события, которые попали в январь 2001 года по рассчитанной дате старта.
with charlie_kirk as (select event_id, event_type,
'2001-01-01'::date + (start_day - 1) * interval '1 day' as start_date,
'2001-01-01'::date + (end_day - 1) * interval '1 day' as end_date
from events
where end_day is not null
)
select event_id, event_type, start_date
from charlie_kirk  
where start_date between '2001-01-01' and '2001-01-31'

--- 3 - Для каждого события рассчитайте дату старта и номер дня недели этой даты. Дату старта считайте от 2001-01-01, где start_day = 1 соответствует 2001-01-01. В PostgreSQL EXTRACT(DOW FROM дата) возвращает 0 для воскресенья и 6 для субботы. Отсортируйте по start_date, затем по event_id.
select event_id, event_type,
'2001-01-01'::date + (start_day - 1) * interval '1 day' as start_date,
extract(dow from ('2001-01-01'::date + (start_day - 1) * interval '1 day'))
from events
order by start_date, event_id

--- 4 - Найдите три самых длинных события по длительности в днях среди событий с заполненным end_day.
select event_id, event_type, (end_day - start_day + 1) as длительность
from events 
where end_day is not null 
order by длительность desc
limit 3

--- 5 - Выведите рискованные события, которые начались после 5 января 2001: risk_level не ниже 7.
with p_diddy as (
select event_id, event_type, 
'2001-01-01'::date + (start_day - 1) * interval '1 day' as start_date, risk_level
from events 
group by event_id, event_type
)
select event_id, event_type, start_date, risk_level
from p_diddy
where start_date > '2001-01-05' and risk_level >= 7

--- 6 - Найдите события, которые начались в выходные дни. Дату старта считайте так: DATE '2001-01-01' + (start_day - 1). В PostgreSQL EXTRACT(DOW FROM дата) возвращает 0 для воскресенья и 6 для субботы. Выведите event_id, event_type, start_date, dow. Отсортируйте по start_date, затем по event_id.
with pdiddy as (
select event_id, event_type, '2001-01-01'::date + (start_day - 1) * interval '1 day' as start_date,
extract(dow from '2001-01-01'::date + (start_day - 1) * interval '1 day') as dow
from events
)
select event_id, event_type, start_date, dow
from pdiddy
where dow in ('6', '0')
order by start_date, event_id

--- 7 - Сверните события по дате старта: сколько событий было в дату и какой суммарный риск.
select '2001-01-01'::date + (start_day - 1) * interval '1 day' as start_date, 
count(event_type), sum(risk_level)
from events
group by start_date
order by start_date

--- 8 - Найдите события с заполненным end_day, у которых длительность составляет минимум 2 дня. Длительность считайте включительно: start_date и end_date входят в расчет.
with ddd as (
select event_id, event_type, '2001-01-01'::date + (start_day - 1) * interval '1 day' as start_date,
'2001-01-01'::date + (end_day - 1) * interval '1 day' as end_date,
(end_day - start_day + 1) as Длительность
from events 
where end_day is not null
) 
select event_id, event_type, start_date, end_date, Длительность
from ddd 
where Длительность >= 2

--- 9 - Покажите пять дат старта, на которые пришлось больше всего событий
select '2001-01-01'::date + (start_day - 1) * interval '1 day' as start_date, 
count(event_type) as cnt
from events 
group by start_date 
order by cnt desc 
limit 5

--- 10 - Для каждого события соберите timestamp старта на полдень рассчитанной даты.
select event_id, event_type, '2001-01-01'::date + (start_day - 1) * interval '1 day' + '12:00:00'::time as start_timestamp
from events