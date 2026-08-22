--- 1 - Посчитайте количество пар персонажей с разными species (нечёткий JOIN с условием a.species <> b.species).
with a as (
select name, species
from "characters" c 
),
b as (
select name, species
from characters
)
select count(a.species)
from a join b 
on a.species <> b.species and a.species > b.species

--- 2 - Сформируйте список пар персонажей одного species, но разного alignment (a.name < b.name для уникальности).
with a as (
select name, species, alignment
from characters
), 
b as (
select name, species, alignment 
from characters
)
select a.name, a.species, b.name
from a join b 
on a.species = b.species and a.alignment > b.alignment

--- 2.1 -
select a.name, a.species,  a.alignment, b.name, b.species, b.alignment
from characters a
join characters b
on a.alignment <> b.alignment and b.species = a.species and a.name < b.name

--- 3 - Найдите события, где risk_level события выше danger_level локации, в которой оно происходит (JOIN events↔locations).
select event_type, risk_level, locations.name, danger_level 
from events join locations 
on events.location_id = locations.location_id
where risk_level > danger_level

--- 4 - Сформируйте пары событий с разными start_day (условие a.start_day <> b.start_day) и ограничьте дубликаты (a.event_id < b.event_id).
select a.event_type, b.event_type, a.start_day, b.start_day
from events a
join events b
on a.start_day <> b.start_day and a.event_id > b.event_id
order by a.start_day, b.start_day

--- 5 - Постройте матрицу issuer×alignment через JOIN ON 1=1 и посчитайте quests_cnt для каждой комбинации
with dd as (
select distinct issued_by
from quests
),
ddd as (
select distinct alignment
from characters 
)
select dd.issued_by, alignment, count(quest_id) cnt
from dd join ddd 
on 1 = 1 
left join quests on 
dd.issued_by = quests.issued_by 
group by dd.issued_by, alignment
order by cnt