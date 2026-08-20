--- 1 - Для каждого события добавьте флаг high_risk: 1 если risk_level ≥ 8, иначе 0.
select event_id, risk_level, case 
when risk_level >= 8 
then 1
when risk_level < 8 
then 0 
end as high_risk
from events

--- 2 - Для каждой локации посчитайте количество high_risk событий (risk_level ≥ 8).
with dd as (select location_id, event_id, risk_level, case 
when risk_level >= 8 
then 1
when risk_level < 8 
then 0 
end as high_risk
from events
)
select location_id, case when high_risk = 1 then 1 when high_risk = 0 then 0 end as high_risk_cnt
from dd 
group by location_id, high_risk
order by dd.location_id 

--- 3 - Для каждого species посчитайте: общее число персонажей, число магических, и число «опасных» (например, strength_level ≥ 8) через SUM(CASE...)
select species, count(character_id), sum(case when is_magical = 1 then 1 else 0 end) as magical_cnt,
sum(case when strength_level >= 7 then 1 else 0 end) as dang_cnt
from characters
group by species
order by species

--- 4 - Для каждого issued_by посчитайте: cnt квестов, success_cnt (success=1) и fail_or_unknown (success=0 или NULL)
select issued_by, count(*) as quests_cnt, sum(case when success = 1 then 1 else 0 end) as success_cnt, 
sum(case when success = 0 then 1 when success is null then 1 else 0 end) as fail_or_unknown
from quests
group by issued_by
order by issued_by

--- 5 - Для каждого квеста рассчитайте бакет награды (reward_gold) через CASE, считая NULL как 0
select distinct quest_name, coalesce(reward_gold, 0),
case when reward_gold <= 100 or reward_gold is null then 'МАЛО'
when reward_gold <= 200 and reward_gold > 100 then 'НОРМ'
when reward_gold > 200 then 'МНОГО' end
from quests 

--- 6 - С помощью CASE присвойте каждому персонажу категорию: alignment='evil' → 'threat', strength_level ≥ 8 → 'strong', is_magical=1 → 'magical', иначе 'standard'. Выведите только персонажей с категорией 'threat' и саму категорию.
with dd as (
select *,
case when alignment = 'evil' then 'threat' else 'standart' end as category,
case when strength_level >= 8 then 'strong' else 'standart' end as strength, 
case when is_magical = 1 then 'magical' 
else 'standart' end as magical
from characters 
)
select *
from dd
where category = 'threat'

--- 7 - Сформируйте сегментацию персонажей в несколько категорий (например, good/neutral/evil и сила) и посчитайте численность по сегментам.
with dd as (
select name, case when alignment = 'evil' then 'threat'
when is_magical = 1 then 'special'
else 'standart' end as segment
from "characters" c 
)
select segment, count(*)
from dd
group by segment

--- 8 - Для каждого event_type посчитайте critical_cnt — количество событий с risk_level ≥ 9 (через SUM(CASE...)).
select event_type, sum(case when risk_level >= 9 then 1 else 0 end) as critical_cnt
from events
group by event_type

--- 9 - Выведите события, длительность которых строго больше 1 дня (учесть end_day NULL).
select count((end_day - start_day + 1)) as dlit
from events 
where (end_day - start_day + 1) > 1

--- 10 - Для каждого персонажа посчитайте количество его участий в событиях и флаг active: 1 если участий ≥ 2, иначе 0.
with dd as (select event_participants.character_id, characters.name, count(event_id)  as cnt
from characters left join event_participants on
characters.character_id = event_participants.character_id 
group by event_participants.character_id, characters.name
)
select name, cnt, case when cnt >= 2 then 1 else 0 end as active
from dd
order by name