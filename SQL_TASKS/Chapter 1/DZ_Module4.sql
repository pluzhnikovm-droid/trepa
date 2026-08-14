--- 1 - Выведите все события с добавлением информации о локации: location_name и location_type.
select event_id, event_type, locations.name as location_name, locations.type as location_type
from events join locations  
on locations.location_id = events.location_id 

--- 2 - Найдите все события, в которых участвовал персонаж Donkey. Верните уникальные event_id и event_type
select events.event_id, event_type
from events join event_participants  
on event_participants.event_id = events.event_id 
join characters 
on characters.character_id = event_participants.character_id 
where characters.name = 'Donkey'

--- 3 - Для каждого квеста выведите: quest_id, quest_name, success и количество событий, связанных с квестом (включая 0).
select quests.quest_id, quests.quest_name, quests.success, count(quest_events.quest_id) as events_in_quest
from quests left join quest_events 
on quests.quest_id = quest_events.quest_id 
group by quests.quest_id, quests.quest_name
order by quests.quest_name

--- 4 - Выведите список событий, в которых присутствует хотя бы один участник с ролью 'victim
select distinct events.event_id, events.event_type, event_participants.role_in_event
from events join event_participants 
on events.event_id = event_participants.event_id 
where event_participants.role_in_event = 'victim'

--- 5 - Сформируйте таблицу участия: event_id, название локации, имя персонажа и роль (role_in_event)
select events.event_id, locations.name as Локация, characters.name as Локация, event_participants.role_in_event as Роль
from locations join events 
on locations.location_id = events.location_id 
join event_participants 
on events.event_id = event_participants.event_id 
join characters 
on event_participants.character_id = "characters".character_id 

--- 6 - Получите список уникальных локаций, где участвовал Shrek (по связке events → event_participants → characters).
select distinct locations.name
from locations join events 
on locations.location_id = events.location_id 
join event_participants 
on events.event_id = event_participants.event_id 
join characters 
on event_participants.character_id = characters.character_id 
where characters.name = 'Shrek'

--- 7 - Выведите события, в которых участвовали злые персонажи (alignment = 'evil'). Верните event_id, event_type, character_name и role_in_event. Отсортируйте по event_id и character_name.
select events.event_id, events.event_type, characters.name, event_participants.role_in_event
from events join event_participants 
on event_participants.event_id = events.event_id 
join characters on 
characters.character_id = event_participants.character_id 
where characters.alignment = 'evil'

--- 8 - Найдите квесты, в рамках которых есть хотя бы одно событие с risk_level ≥ 8.
select quests.quest_id, quests.quest_name
from quests join quest_events 
on quests.quest_id = quest_events.quest_id
join events 
on quest_events.event_id = events.event_id 
where risk_level >= 8
group by quests.quest_name, quests.quest_id

--- 9 - Для каждого события посчитайте число уникальных участников (unique character_id).
select events.event_id, events.event_type, count(distinct event_participants.character_id) as uniq_participants
from events left join event_participants
on events.event_id = event_participants.event_id
group by events.event_id, events.event_type

--- 10 - Найдите персонажей, которые ни разу не участвовали ни в одном событии (LEFT JOIN + IS NULL).
select characters.character_id, characters.name 
from characters left join event_participants 
on characters.character_id = event_participants.character_id 
left join events 
on events.event_id = event_participants.event_id 
where role_in_event is null