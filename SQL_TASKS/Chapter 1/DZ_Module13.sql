--- 1 - Сформируйте витрину по персонажу: количество его участий в событиях и набор бинарных флагов по ключевым характеристикам (пример: is_magical, alignment)
select name, count(event_participants.character_id), is_magical,
case when alignment = 'evil' then 1 else 0 end as is_evil,
case when strength_level >= 7 then 1 else 0 end as is_dangerous
from characters left join event_participants 
on characters.character_id = event_participants.character_id 
group by name, is_magical, alignment, strength_level 
order by name

--- 2 - Сделайте сводку по сегментам персонажей: численность (chars_cnt) и среднее число событий на персонажа (avg_events).
with dd as (
select case when alignment = 'evil' then 'threat'
when is_magical = 1 then 'special'
else 'standart' end as segment,
count(event_id) as cnt, event_participants.character_id, name
from characters 
left join event_participants 
on characters.character_id = event_participants.character_id
group by event_participants.character_id, alignment, is_magical, name
)
select segment, count(segment), round(avg(cnt), 2) as avg_events
from dd 
group by segment

--- 3 - По каждому issued_by посчитайте: quests_cnt, avg_reward (NULL→0) и success_rate среди квестов с известным success.
select distinct issued_by, count(quest_id) as quests_cnt,
round(avg(coalesce(reward_gold, 0)), 2) as avg_reward, 
avg(success) as success_rate
from quests 
where success is not null
group by issued_by

--- 4 - Найдите квесты, у которых показатель reward_per_risk выше среднего по всем квестам (сконструированный показатель на основе reward и риска событий квеста).
with dd as ( 
select quests.quest_id, (reward_gold * 1.0 / avg(risk_level)) as reward_per_risk
from quests 
join quest_events 
on quests.quest_id = quest_events.quest_id 
join events 
on quest_events.event_id = events.event_id
group by quests.quest_id, reward_gold
)
select quest_id, reward_per_risk
from dd
where reward_per_risk > (
select avg(reward_per_risk) 
from dd
)

--- 5 - Выведите топ-5 локаций по суммарному риску (sum risk_level) всех событий в локации
select locations.name, sum(risk_level) as sumr 
from locations 
join events on 
events.location_id = locations.location_id 
group by locations.name
order by sumr desc 
limit 5

--- 6 - Выведите топ-10 персонажей по количеству участий в событиях (event_participants)
select characters.name, count(event_participants.character_id) as cnt
from characters join event_participants 
on characters.character_id = event_participants.character_id 
group by characters.name
order by cnt desc, characters.name  
limit 10

--- 7 - Для каждой локации посчитайте долю high-risk событий (risk_level ≥ 8) от общего числа событий в локации.
with dd as (
select events.location_id, name, count(event_id) as cnt_all
from events join locations 
on events.location_id = locations.location_id
group by events.location_id, name
),
dd2 as (
select events.location_id, name, count(event_id) as cnt_hr
from events join locations 
on events.location_id = locations.location_id
where risk_level >= 8
group by events.location_id, name
)
select dd.location_id, dd.name, coalesce(cnt_hr * 1.0 / cnt_all, 0) 
from dd left join dd2 
on dd.location_id = dd2.location_id 
order by name

--- 8 - Соберите реестр риска (top-15): объедините ключевые объекты и их score в один список и отсортируйте по score по убыванию.
select 'location' as obj_type, name as title, location_id as obj_id, danger_level as scr
from locations
union all
select 'events' as obj_type, event_type as title, event_id as obj_id, risk_level as scr
from events
union all
select 'characters' as obj_type, name as title, character_id as obj_id, strength_level as scr
from characters
order by scr desc
limit 15

--- 9 - Постройте карту конфликтов: пары персонажей с разным alignment (ограничьте дубликаты) и посчитайте количество таких пар.
select distinct ep1.event_id, a.name, b.name, a.alignment, b.alignment
from event_participants ep1
join event_participants ep2 
on ep1.character_id > ep2.character_id and ep1.event_id = ep2.event_id
join characters a
on a.character_id = ep1.character_id 
join characters b
on b.character_id = ep2.character_id 
where a.alignment <> b.alignment
order by ep1.event_id

--- 10 - Найдите события, в которых нет ни одного участника, у которого strength_level ≥ risk_level данного события
select events.event_type, event_id
from events 
where events.event_type not in (select events.event_type
from events 
join event_participants ep 
on events.event_id = ep.event_id 
join characters 
on ep.character_id = characters.character_id 
where strength_level >= risk_level)
