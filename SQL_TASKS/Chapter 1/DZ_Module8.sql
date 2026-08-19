--- 1 - Выведите события, у которых end_day отсутствует (IS NULL)
select * 
from events
where end_day is null

--- 2 - Посчитайте количество «открытых» событий, у которых end_day IS NULL.
select count(*)
from events e 
where end_day is null

--- 3 - Посчитайте одно число: среднюю длительность всех событий в днях. Если end_day равен NULL, считайте, что событие закончилось в start_day, то есть его длительность равна 1 дню. Итоговая таблица должна содержать одну строку и один столбец avg_dur.
select round(avg(coalesce(end_day,start_day)-start_day+1),3) as avg_dur
  from events

--- 4 - Найдите минимальную и максимальную награду по квестам, считая NULL как 0.
select min(coalesce(reward_gold, 0)) as min, max(coalesce(reward_gold, 0)) as max
from quests

--- 5 - Для каждого квеста выведите reward_gold и reward_filled, где NULL заменён на 0.
select quest_id, quest_name, reward_gold, coalesce(reward_gold, 0) as reward_filled
from quests

--- 6 - Найдите персонажей, у которых intelligence_level IS NULL, при этом is_magical = 1 (проверьте сочетание).
select characters.character_id, characters.name
from characters
where intelligence_level is null and is_magical = 1

--- 7 - Посчитайте количество квестов, у которых поле success не заполнено (success IS NULL).
select count(quest_name) as cnt
from quests q 
where success is null

--- 8 - Посчитайте success rate по квестам, трактуя success NULL как 0 (неуспех).
select (sum(coalesce(success, 0)) * 1.0 / count(coalesce(success, 0))) as success_rate
from quests

--- 8.2 - 
select avg(coalesce(success,0)) as success_rate
from quests

--- 9 - Сформируйте выборку персонажей, где вместо NULL intelligence_level подставлен -1 (через COALESCE).
select name, coalesce(intelligence_level, -1) 
from characters

--- 10 - Для каждого alignment посчитайте средний intelligence_level и дополнительно количество персонажей, у которых интеллект известен (NOT NULL).
select alignment, round(avg(intelligence_level), 3), count(*)
from characters 
where intelligence_level is not null
group by alignment 
order by alignment