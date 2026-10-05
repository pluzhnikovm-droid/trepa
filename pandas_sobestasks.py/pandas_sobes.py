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
