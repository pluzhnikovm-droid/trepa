
import pandas as pd

data = {
    'order_id': [101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112],
    'city': ['Москва', 'Краснодар', 'Москва', 'Казань', 'Краснодар', 'Омск', 'Краснодар', 'Москва', 'Казань', 'Краснодар', 'Москва', 'Омск'],
    'channel': ['organic', 'ads', 'organic', 'ads', 'organic', 'ads', 'organic', 'ads', 'organic', 'ads', 'organic', 'ads'],
    'amount': [1500, 3200, 800, 4500, 2100, 1100, 5000, 2900, 1300, 3800, 950, 2700],
    'status': ['paid', 'paid', 'cancelled', 'paid', 'refund', 'paid', 'paid', 'cancelled', 'paid', 'paid', 'paid', 'refund']
}

df = pd.DataFrame(data)

print(df.describe())
