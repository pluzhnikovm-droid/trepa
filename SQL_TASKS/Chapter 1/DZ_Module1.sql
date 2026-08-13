--- Выведите первые 12 записей из таблицы персонажей (characters) без дополнительных фильтров.
select *
from characters
limit 12

--- Получите список всех уникальных видов существ (species) из таблицы characters. Отсортируйте по названию вида.
select distinct species
from characters
order by species asc

--- Выведите 5 локаций с максимальным уровнем опасности (danger_level). При равенстве — сортируйте по названию локации
select name, danger_level
from locations l  
order by danger_level desc
limit 5

--- Выведите 5 событий с максимальным уровнем риска (risk_level), показав event_id, event_type и risk_level.
select event_id, event_type, risk_level
from events
order by risk_level desc
limit 5

--- Получите полный список уникальных ролей участия в событиях (role_in_event) из event_participants.
select distinct role_in_event
from event_participants ep

--- Выведите первые 10 квестов: идентификатор квеста и его название (quest_id, quest_name), отсортировав по quest_id.
select quest_id, quest_name
from quests q 
order by q.quest_id 
limit 10

--- Получите список уникальных значений issued_by (кто выдал квест) из таблицы quests. Отсортируйте по алфавиту
select distinct issued_by
from quests q 
order by issued_by asc

--- Выведите всех персонажей в формате: name и strength_level, отсортировав по силе по убыванию, затем по имени
select name, c.strength_level 
from "characters" c 
order by c.strength_level desc, name asc

--- Выведите список событий с event_id, event_type и start_day, отсортировав по start_day по возрастанию (и по event_id при равенстве).
select event_id, event_type, start_day
from events e 
order by start_day, event_id

--- Получите уникальные пары признаков (species, is_magical) из таблицы characters и отсортируйте по species, затем is_magical
select distinct species, is_magical
from "characters" c 
order by species, is_magical