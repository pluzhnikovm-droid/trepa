--- 1 - Для каждого события рассчитайте ранг (RANK) по уровню риска внутри своей локации (partition by location_id).
select location_id, event_id, risk_level,
rank() over (partition by location_id order by risk_level desc) as risk_rnk
from events

--- 2 - Для каждого вида существ (species) выберите двух самых сильных персонажей (top-2) с использованием оконной функции.
with dd as (
select character_id, species, strength_level, 
row_number() over (partition by species order by strength_level desc) as str_rnk
from "characters" 
)
select *
from dd 
where str_rnk <= 2