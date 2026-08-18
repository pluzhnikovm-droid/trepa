--- 1 - Для каждого события рассчитайте ранг (RANK) по уровню риска внутри своей локации (partition by location_id).
select location_id, event_id, risk_level,
rank() over (partition by location_id order by risk_level desc) as risk_rnk
from events

--- 2 - Для каждого вида существ (species) выберите двух самых сильных персонажей (top-2) с использованием оконной функции.
with dd as (
select character_id, species, strength_level, 
row_number() over (partition by species order by strength_level desc) as str_rnk
from "characters" 
)
select *
from dd 
where str_rnk <= 2

--- 3 - Для каждого персонажа выведите его силу и среднюю силу по его alignment, рассчитанную оконной функцией.
select characters.name, strength_level, avg(strength_level) over (partition by alignment) as avg_al
from characters  

--- 4 - Найдите персонажей, чья сила выше среднего значения силы внутри их вида (species), используя оконную агрегацию.
with dd as (
select characters.name, strength_level, avg(strength_level) over (partition by species) as avg_spec
from characters  
)
select name, strength_level, avg_spec
from dd  
where strength_level > avg_spec

--- 5 - Для каждого квеста с заполненной наградой посчитайте долю его награды в суммарной награде всех квестов того же issued_by.
with dd as (
select quest_name, issued_by, reward_gold, sum(reward_gold) over (partition by issued_by) as summ
from quests
group by quest_name, issued_by, reward_gold
)
select quest_name, issued_by, reward_gold, (reward_gold * 1.0 / summ)
from dd
where reward_gold is not null

--- 6 - Для каждого issued_by выведите разницу между наградой текущего квеста и предыдущего квеста по quest_id (LAG) для квестов с заполненной наградой.
select issued_by, quest_id, reward_gold,
(reward_gold - lag(reward_gold, 1, 0) OVER (partition by issued_by order by quest_id)) as prev
FROM quests 
WHERE reward_gold IS NOT null
order by issued_by



--- 7 - Постройте таблицу по дням start_day: cnt событий за день и кумулятивная сумма cnt по времени (running total)
with dd as (
select count(event_type) as cnt, start_day
from events 
group by start_day
)
select start_day, cnt, sum(cnt) over (order by start_day) as kum
from dd 

--- 8 - Для каждого event_type посчитайте его долю от общего числа событий, используя оконные COUNT() OVER()
select distinct event_type, count(*) over (partition by event_type) * 1.0 / count(*) over()
from events

--- 9 - Для каждой локации выберите одно событие с максимальным риском (top-1), используя ROW_NUMBER() или аналог.
with dd as (
select location_id, event_id, risk_level, row_number() over(partition by location_id order by risk_level desc) as top_risk
from events
)
select location_id, event_id, risk_level, top_risk
from dd
where top_risk = 1

--- 10 - Для каждого issued_by пронумеруйте его квесты по quest_id, добавив порядковый номер (ROW_NUMBER).
select issued_by, quest_id, row_number() over(partition by issued_by order by quest_id) as rn
from quests