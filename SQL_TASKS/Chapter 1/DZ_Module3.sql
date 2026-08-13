--- 1 - Посчитайте количество локаций в разрезе типа (type). Выведите type и cnt.
select type, count(type) as cnt
from locations
group by type

--- 2 - Рассчитайте средний уровень опасности (danger_level) по каждому типу локаций.
select type, avg(danger_level) as avg_danger
from locations l 
group by type

--- 3 - Посчитайте количество квестов по каждому issued_by. Выведите issued_by и cnt
select issued_by, count(issued_by) as cnt
from quests q 
group by issued_by 

--- 4 - Для каждого issued_by посчитайте суммарную известную награду по его квестам. Квесты без награды не учитывайте
select issued_by, sum(reward_gold) as summa_reward
from quests 
where reward_gold is not null
group by issued_by 

--- 5 - Найдите типы событий (event_type), где средний риск по событиям этого типа не меньше 7 (HAVING)
select event_type, avg(risk_level) as avg_risk
from events e 
group by event_type
having avg(risk_level) >= 7

--- 6 - Для каждого вида существ (species) посчитайте среднюю силу и оставьте только виды со средней силой > 6
select species, avg(strength_level) as avg_strength
from "characters" c 
group by c.species 
having avg(c.strength_level) > 6

--- 7 - Посчитайте количество записей участия в событиях по каждой роли (role_in_event).
select role_in_event, count(*)
from event_participants ep 
group by ep.role_in_event 

--- 8 - Найдите location_id, в которых было не меньше 2 событий. Выведите location_id и количество событий.
select location_id, count(*) as cnt_event
from events e 
group by e.location_id 
having count(*) >= 2
order by location_id asc

--- 9 - Для каждой локации (location_id) найдите максимальный risk_level среди событий в ней.
select location_id, max(risk_level)
from events
group by events.location_id 
order by events.location_id asc

--- 10 - Посчитайте количество злых (alignment='evil') персонажей по видам (species)
select species, count(alignment) as Злые
from "characters" c 
where c.alignment = 'evil'
group by c.species 