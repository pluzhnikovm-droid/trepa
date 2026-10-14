#1 Подключи библиотеку pandas под алиасом pd.
import pandas as pd

#2 Прочитай файл data.csv в DataFrame df.
import pandas as pd
df = pd.read_csv('data.csv')

#3 Прочитай файл data.xlsx в DataFrame df.
import pandas as pd
df = pd.read_xlsx('data.xlsx')

#4 Выведи первые 5 строк DataFrame df.
import pandas as pd
data = {
    'name': ['Алексей', 'Дмитрий', 'Сергей'],
    'age': [21, 25, 30],
    'city': ['Краснодар', 'Москва', 'Казань']
}
df = pd.DataFrame(data)
df.head()
print(df)

#5 Выведи количество строк и столбцов в df.

df.shape

#6 Получи список названий столбцов.
df.columns.tolist()

#7 Посмотри типы всех столбцов DataFrame.
df.dtypes

#8 Выведи info по DataFrame
df.info()

#9 Получить описательную статистику по числовым столбцам.
df.describe()

#10 Получи столбец revenue как Series.
df['revenue']

#11 Выбери только столбцы user_id и revenue.
df[['user_id', 'revenue']]

#12 Сохрани DataFrame df в файл out.csv без индекса.
df.to_csv('out.csv', index = False)

#13 Создай DataFrame из словаря {'user_id': [1,2], 'revenue': [100,200]}.
data2 = {'user_id': [1,2], 'revenue': [100,200]}
df2 = pd.DataFrame(data2)

#14 Переименуй колонку amount в revenue.
df.rename(columns={'amount': 'revenue'})

#15 Проверь, есть ли в таблице хотя бы один пропуск.
df.isna().any().any()

#16 Посчитай число пропусков в каждом столбце.
df.isna().sum()

#17 Заполни все пропуски в DataFrame нулями.
df_filled = df.fillna(0)

#18 Удалить все строки, где есть хотя бы один пропуск.
df_clean = df.dropna()

#19 Покажи строки, которые полностью дублируются.
df[df.duplicated()]

#20 Удалить полные дубликаты строк.
df = df.drop_duplicates()

#21 Найди строки, у которых order_id повторяется.
df[df.duplicated(subset=['order_id'], keep = False)]

#22 Удалить дубликаты по user_id, оставив последнюю запись.
df.drop_duplicates(['order_id'], keep='last')

#23 Преобразуй столбец revenue к числовому типу. Некорректные значения делай NaN.
df['revenue'] = pd.to_numeric(df['revenue'], errors='coerce')


#24 Преобразуй столбец order_date к datetime. Ошибки делай NaT.
df['order_date'] = pd.to_datetime(df['order_date'], erros='coerce')

#25 Оставь только строки, где revenue > 0.
df_pos = df[df['revenue'] > 0]
df_pos

#26 Оставь строки, где age > 18 и revenue > 0.
df_new = df[(df['revenue'] > 0) & (df['age'] > 18)]

#27 Оставь строки, где source входит в ['ads', 'seo', 'push'].
df_n = df[df['source'].isin(['ads', 'seo', 'push'])]

#28 Создай столбец is_payer: 1, если revenue > 0, иначе 0.
df['is_payer'] = (df['revenue'] > 0).astype(int)

#29 Создай столбец revenue_group: zero / low / high, если revenue == 0 / <1000 / >=1000.
def func(n):
    if n == 0:
        return 'zero'  
    elif n < 1000:
        return 'low'
    elif n >= 1000:
        return 'high'
df['revenue_group'] = df['revenue'].apply(func)

#30 Создай столбец name_len с длиной строки name.
def namelen(n):
    return len(n)
df['name_len'] = df['name'].apply(namelen)

#31 Приведи столбец email к нижнему регистру.
def low(n):
    return n.lower()
df['email'] = df['email'].apply(low)
#2
df['email'] = df['email'].str.lower()

#32 Замени в столбце device значения 'iphone' и 'android' на 'mobile'.
def rename(n):
    if n == 'iphone' or n == 'android':
        n = 'mobile'
    return n
df['device'] = df['device'].apply(rename)

#33 Есть словарь {'RU': 'Россия', 'BR': 'Бразилия'}. Преобразуй код страны в название страны в новом столбце.
countries = {'RU': 'Россия', 'BR': 'Бразилия'}
def rename(n):
    for i, j in countries.items():
        if n == i:
            return j
    return n
df['country'] = df['country'].apply(rename)

#34 Посчитай суммарную выручку по city.
df.groupby('city', as_index=False)['revenue'].sum()

#35 Посчитай среднюю выручку по city.
def avgg(n):
    l = len(n)
    s = 0
    for i in n:
        s += i
    return s / l
df.groupby('city', as_index=False)['revenue'].apply(avgg)
#2
df.groupby('city', as_index=False)['revenue'].mean()

#36 По city посчитай сумму, среднее и количество значений revenue.
df.groupby('city', as_index=False)['revenue'].agg(['sum', 'mean', 'count'])

#37 Посчитай суммарную выручку по country и source.
df.groupby(['country', 'source'], as_index=False)['revenue'].sum()

#38 Есть users и orders. Сделай left join по user_id.
result = users.merge(orders, on='user_id', how='left')

#39 После left join найди пользователей, у которых нет заказов.
result = users.merge(orders, on='user_id', how='left')
no_orders = result[result['order_id'].isna()]

#40 Найди заказы, для которых нет строки в users.
result = orders.merge(users, on='user_id', how='left')
new = result(result['user_name'].isna())

result = orders.merge(users, on='user_id', how='left', indicator=True)
new = result(result['_merge'] == 'left_only')

#41 После соединения users и orders проверь, выросло ли число строк относительно users.
result = users.merge(orders, on='user_id', how='left')
new = result['user_id'].count()
new2 = users['user_id'].count()
if new > new2:
    print(True)
else:
    print(False)

#42 Из столбца order_date получи столбец year.
df['order_date'] = pd.to_datetime(df['order_date'], errors='coerce')
df['year'] = df['order_date'].dt.year

#43 Оставь заказы за январь 2026 года.
df['order_date'] = pd.to_datetime(df['order_date'], errors='coerce')
df_new = df[(df['order_date'] >= '2026-01-01') & (df['order_date'] < '2026-02-01')]

#44 Посчитай количество заказов по календарным дням.
df['order_date'] = pd.to_datetime(df['order_date'], errors='coerce')
df['day'] = df['order_date'].dt.normalize()
result = df.groupby(df['day'], as_index=False)['order_id'].count()

#45 Есть DataFrame events с колонками user_id и event_name. Посчитай число уникальных пользователей на шагах view, submit, success.
new = (events[events['event_name'].isin(['view', 'submit', 'success'])]
       .groupby('event_name', as_index=False)
       .agg(user_count=('user_id', 'nunique')))

#46 Есть events(user_id, event_name). Посчитай конверсию пользователей из view в purchase.
user_view = events[events['event_name'] == 'view']['user_id'].nunique()
user_purchase = events[events['event_name'] == 'purchase']['user_id'].nunique()
conversion = (user_view / user_purchase) * 100
print(conversion)

#47 Есть orders(user_id, revenue). Посчитай ARPU = общая выручка / число уникальных пользователей.
revenue = orders['revenue'].sum()
unique_users = orders['user_id'].nunique()
arpu = revenue / unique_users 
print(arpu)

#48 Есть users с is_payer и revenue. Посчитай ARPPU только по платящим пользователям.
unique_users = users[users['is_payer'] == 'True']['user_id'].count()
revenue = users[users['is_payer'] == True]['revenue'].sum()
arppu = revenue / unique_users
print(arppu)