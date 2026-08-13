--- 1 - Найдите всех персонажей вида 'ogre'. Выведите все столбцы.
select *
from "characters" c 
where species = 'ogre'

--- 2 - Выведите события, у которых risk_level строго меньше 4. Покажите event_id, event_type и risk_level.
select event_id, event_type, risk_level
from events e 
where risk_level < 4

--- 3 - Выведите локации только типов 'swamp' и 'forest'. Покажите все столбцы и отсортируйте по type, затем name.
select *
from locations l 
where type in ('swamp','forest')
order by type, name

--- 4 - Выведите персонажей, чья сила (strength_level) находится в диапазоне от 4 до 6 включительно. Покажите name и strength_level.
select name, strength_level
from "characters" c 
where c.strength_level between 4 and 6

--- 5 - Выведите персонажей, чьё alignment не равно 'good'. Покажите name и alignment.
select name, alignment 
from "characters" c 
where c.alignment != 'good'

--- 6 - Выведите квесты, у которых награда (reward_gold) не меньше 100. Покажите quest_id, quest_name, reward_gold.
select quest_id, quest_name, reward_gold
from quests q 
where reward_gold >= 100

--- 7 - Выведите квесты, у которых reward_gold не задан (NULL). Покажите quest_id и quest_name.
select quest_id, quest_name
from quests q 
where reward_gold is null

--- 8 - Выведите записи участия в событиях (event_participants) только с ролью 'victim'. Отсортируйте по event_id, затем character_id
select *
from event_participants
where role_in_event = 'victim'
order by event_id, character_id 

--- 9 - Выведите события, которые начались в день start_day = 5. Покажите все столбцы из events.
select *
from events
where start_day = 5

--- 10 - Найдите персонажей, удовлетворяющих условию: (магические и intelligence_level ≥ 7) ИЛИ (alignment = 'evil' и strength_level ≥ 6)
select name, is_magical, intelligence_level, alignment, strength_level 
from characters 
where is_magical = 1 and intelligence_level >= 7 or alignment = 'evil' and strength_level >= 6