--- 1 - Найдите события с максимальной длительностью (в днях) среди событий с заполненным end_day.
with s as (
select events.event_id, events.event_type, (end_day - start_day + 1) as Длительность
from events 
where end_day is not null
)
select event_id, Длительность
from s
where Длительность = (select max(Длительность) from s)

--- 2 - Найдите локацию (или локации), в которой проведено максимальное количество событий.
with loc as (
select count(*) as cnt, locations.name as Локация
from events
join locations 
on events.location_id = locations.location_id
group by locations.name
)
select cnt, Локация
from loc
where cnt = (select max(cnt) from loc)

--- 3 - Найдите персонажей, которые участвовали в событиях с risk_level ≥ 8 более одного раза. Выведите имя и количество таких участий.
with uch as (
select count(events.event_id) cnt, characters.character_id, characters.name as Имя
from events join event_participants 
on events.event_id = event_participants.event_id 
join characters 
on event_participants.character_id = characters.character_id 
where risk_level >= 8
group by characters.character_id, characters.name
)
select uch.cnt, Имя
from uch 
where cnt > 1

--- 4 - Найдите квесты, у которых средний риск связанных событий выше среднего risk_level по всем событиям.
select quests.quest_id, quests.quest_name, avg(events.risk_level)
from quests join quest_events 
on quests.quest_id = quest_events.quest_id 
join events 
on quest_events.event_id = events.event_id 
group by quests.quest_id, quests.quest_name 
having avg(events.risk_level) > (select avg(risk_level) from events)

--- 5 - Выведите топ-5 персонажей по количеству участий в событиях (по event_participants)
select characters.character_id, characters.name, count(*) as cnt
from event_participants join characters 
on event_participants.character_id = characters.character_id 
group by characters.name, characters.character_id
order by cnt desc 
limit 5

--- 6 - Выведите события, которые происходили в локациях с danger_level ≥ 8 (добавьте название локации).
with stat as (
select events.event_id, events.event_type as Событие, locations.name as Локация, locations.danger_level as Опасность
from events join locations
on events.location_id = locations.location_id
)
select event_id, Событие, Локация, Опасность 
from stat 
where Опасность >= 8
order by event_id

--- 7 - Выведите event_id событий с максимальным risk_level в таблице events (может быть несколько)
select events.event_id
from events
where risk_level = (
select max(risk_level)
from events
)

--- 8 - Выведите квесты с наградой не меньше 200. Покажите quest_id и quest_name.
select quest_id, quest_name
from quests 
where reward_gold >= 200

--- 9 - Посчитайте долю успешных квестов среди тех, где success не NULL (успешный = success=1).
with ss as (
select quests.quest_id, quests.quest_name, quests.success
from quests 
where quests.success is not null
)
select round(((select count(success) * 1.0 from ss where success = 1) / (select count(success) from ss)), 4) as доля

--- 10 - Найдите локации, где средняя длительность событий с заполненным end_day выше средней длительности по всем таким событиям.
select locations.name, avg(end_day - start_day + 1)
from events join locations 
on events.location_id = locations.location_id 
where end_day is not null
group by locations.name
having avg(end_day - start_day + 1) > (
select avg(end_day - start_day+ 1)
from events
where end_day is not null
)
