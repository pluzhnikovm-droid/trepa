--- 1 - Сформируйте пары персонажей одного species так, чтобы каждая пара встретилась один раз (условие a.name < b.name).
select a.name, b.name, a.species, b.species
from characters a
join characters b
on a.name < b.name and a.species = b.species 
order by a.name, b.name

--- 2 - Сформируйте пары локаций одного type, но с разным danger_level (условие a.location_id < b.location_id).
select a.type, b.type, a.danger_level, b.danger_level
from locations a
join locations b
on a.type = b.type and a.danger_level > b.danger_level and a.location_id < b.location_id

--- 3 - Найдите персонажей, у которых есть «двойник» с тем же species и strength_level (SELF JOIN на два поля)
select a.character_id, a.name, a.species, a.strength_level
from characters a
join characters b
on a.species = b.species and a.strength_level = b.strength_level and a.name <> b.name

--- 4 - Сформируйте пары событий одного event_type в одной и той же локации (ограничьте пары через a.event_id < b.event_id).
select a.event_type, b.event_type
from events a
join events b
on a.event_type = b.event_type and a.location_id = b.location_id and a.event_id < b.event_id

--- 5 - Сформируйте пары персонажей одного species, где один магический, а второй — нет (is_magical различается)
select a.name, b.name 
from characters a
join characters b
on a.species = b.species and a.is_magical != b.is_magical and a.character_id > b.character_id