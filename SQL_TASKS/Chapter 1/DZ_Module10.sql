--- 1 - Соберите единый реестр объектов и их «скора» (score) из двух источников: characters (strength_level) и events (risk_level), добавив столбец src
select 'character' as obj_type, character_id as obj_id, name as name, strength_level as src
from characters 
union all 
select 'event' as obj_type, event_id as obj_id, event_type as name, risk_level as src
from events

--- 2 - Соберите один список уникальных значений: species (из characters) и type (из locations) с помощью UNION
select 'characters' as obj, species as unic
from "characters" c 
union 
select 'locations' as obj, type as unic
from locations
order by unic

--- 3 - Соберите единый список ключей объектов в формате 'type:id' для трёх таблиц (characters, locations, events), используя UNION ALL.
select 'character' || ':' || character_id as obj
from "characters" c 
union all 
select 'locations' || ':' || location_id as obj
from locations l 
union all 
select 'events' || ':' || event_id as obj
from events 

--- 4 - Соберите топ-10 по score среди объединения characters (strength_level) и locations (danger_level).
select 'characters' as obj, character_id as id, strength_level as scr
from "characters" c 
union all
select 'locations' as obj, location_id as id, danger_level as scr
from locations
order by scr desc, obj
limit 10

--- 5 - Соберите таблицу вида: src и количество строк, где src — имя таблицы (characters/locations/events), используя UNION ALL
select 'character' as src, count(*) as cnt
from characters 
group by src
union all
select 'locations' as src, count(*) as cnt
from locations l 
group by src 
union all 
select 'events' as src, count(*) as cnt
from events e 
group by src
union all
select 'quests' as src, count(*) as cnt
from quests
group by src

--- 6 - Соберите один список квестов с текстовым статусом 'success'/'fail' на базе success (NULL трактовать отдельно), используя UNION ALL
select quest_id, case when success = 1 then 'success' else 'fail' end as success
from quests q 
where success = 1
union all 
select quest_id, case when success = 1 then 'success' else 'fail' end as success
from quests q 
where success = 0 

--- 7 - Соберите единый уникальный список titles из двух сущностей: имена персонажей и названия квестов (UNION).
select name as titles
from characters 
union 
select quest_name as titles
from quests
order by titles

--- 8 - Соберите один список «всё про swamp»: все локации, где type='swamp', и все квесты, в названии которых есть 'swamp' (без регистра).
select name 
from locations 
where name ilike '%swamp%'
union all 
select quest_name 
from quests q 
where quest_name ilike '%swamp%'

--- 9 - Соберите единый уникальный справочник значений из двух полей: event_type (events) и issued_by (quests).
select event_type as key
from events 
union 
select issued_by as key
from quests 
order by key

--- 10 - Соберите реестр 'high/low' по score≥8 из двух источников (characters/events) с помощью UNION ALL и CASE.
select 'character' as obj, name as title, case when strength_level >= 8 then 'high' else 'low' end as scr
from characters 
union all 
select 'events' as obj, event_type as title, case when risk_level >= 8 then 'high' else 'low' end as scr 
from events