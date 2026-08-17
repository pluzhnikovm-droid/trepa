--- 13 модуль(сделан случайно) 
--- 3 - По каждому issued_by посчитайте: quests_cnt, avg_reward (NULL→0) и success_rate среди квестов с известным success.
select distinct issued_by, count(quest_name) over (partition by issued_by) as quests_cnt,
round(coalesce(avg(reward_gold) over (partition by issued_by), 0), 3) as avg_reward,
round(avg(success) over (partition by issued_by), 3) as success_rate
from quests 
where success is not null
order by issued_by

--- 4 - Найдите квесты, у которых показатель reward_per_risk выше среднего по всем квестам (сконструированный показатель на основе reward и риска событий квеста).
with dd as (
select quest_name, (quests.reward_gold * 1.0 / avg(risk_level)) as reward_per_risk
from quests join quest_events 
on quests.quest_id = quest_events.quest_id 
join events 
on quest_events.event_id = events.event_id
group by quest_name, reward_gold
)
select quest_name, reward_per_risk
from dd
where reward_per_risk > (select avg(reward_per_risk) from dd)

--- 5 - Выведите топ-5 локаций по суммарному риску (sum risk_level) всех событий в локации.
select events.location_id, locations.name, sum(risk_level) 
from events join locations 
on events.location_id = locations.location_id 
group by events.location_id, locations.name
order by sum(risk_level) desc
limit 5

--- 6 - Выведите топ-10 персонажей по количеству участий в событиях (event_participants)
select event_participants.character_id, characters.name, count(role_in_event) as cnt
from event_participants join characters
on event_participants.character_id = characters.character_id 
group by event_participants.character_id, characters.name
order by cnt desc, characters.name desc 
limit 10
