--- 1 - Найдите квесты, в названии которых встречается слово 'dragon' без учёта регистра
select quests.quest_name
from quests 
where quest_name ilike '%DRAGON%'

--- 2 - Найдите квесты, название которых начинается со слова 'Rescue'.
select quests.quest_name 
from quests 
where quest_name ilike 'Rescue%'

--- 3 - Найдите квесты, название которых заканчивается словом 'Duloc'
select quests.quest_name 
from quests 
where quest_name ilike '%Duloc'

--- 4 - Выведите все квесты с вычислением длины названия (len), отсортировав по длине по убыванию.
select quest_name, length(quest_name) as len 
from quests 
order by len desc 

--- 5 - Сформируйте строковый label: 'quest_name | reward=<value>' для квестов с известной наградой.
select quest_id, quest_name || ' | reward = ' || reward_gold as label
from quests 
where reward_gold is not null

--- 6 - Найдите квесты, в названии которых встречается 'save' или 'rescue' без учёта регистра.
select quests.quest_name 
from quests 
where quest_name ilike '%save%' or quest_name ilike '%rescue%'

--- 7 - Выведите первые 5 символов названия каждого квеста (SUBSTR), вместе с quest_id.
select quest_id, substr(quest_name, 1, 5) 
from quests

--- 8 - Замените пробелы в названии квеста на дефисы '-' и выведите результат как dash_title.
select replace(quest_name, ' ',  '-') as dash_title
from quests

--- 9 - Найдите квесты, длина названия которых больше средней длины названий по всем квестам.
select quest_id, quest_name, issued_by, reward_gold, success 
from quests 
where length(quest_name) > (select avg(length(quest_name)) from quests)

--- 10 - Для каждого квеста найдите позицию подстроки 'swamp' в названии (без регистра). Если нет — вернуть 0.
select quest_id, position('swamp' in lower(quest_name))
from quests