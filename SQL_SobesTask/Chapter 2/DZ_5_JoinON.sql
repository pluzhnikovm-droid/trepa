--- 1 - Подтяните цену товара, действующую на дату продажи.
SELECT product_id, price
FROM prices
JOIN sales
ON prices.product_id = sales.product_id AND 
sales.sale_dt >= prices.valid_from AND 
sales.sale_dt <= prices.valid_to

--- 2 - Подтяните ставку комиссии по диапазону суммы платежа.
SELECT p.payment_id, p.amount, c.rate
FROM payments p
JOIN commision_rules c
ON p.amount >= c.amount_from AND p.amount < amount_to

--- 3 - Переведите операции в рубли по курсу на дату операции.
SELECT o.currency, o.operation_dt, o.amount, r.rate, (amount * rate) AS ЧЕ_ТАМ_ЧЕ_ТАМ?
FROM operations o
JOIN rates r
ON o.operation_dt = r.rate_dt AND r.currency = o.currency

--- 4 - Подтяните сегмент клиента, который действовал на дату заказа.
SELECT c.segment, c.client_id, o.order_dt
FROM orders o
JOIN client_segments c
ON o.client_id = c.client_id 
AND o.order_dt >= c.valid_from 
AND o.order_dt < c.valid_to

--- 5 - Найдите заказы, к которым применим введенный промокод.
SELECT o.order_id, o.promo_code, o.order_dt
FROM orders o
JOIN promos p
ON o.promo_code = p.promo_code
AND o.order_dt >= p.date_from
AND o.order_dt < p.date_to

--- 6 - Найдите бронирования, пересекающиеся с ремонтными окнами по одной комнате
SELECT b.room_id, b.start_ts, b.end_ts
FROM bookings b
JOIN repairs r
ON b.room_id = r.room_id 
AND b.start_ts < r.end_ts
AND b.end_ts > r.start_ts

--- 7 - Соедините пользователей по email без учета регистра.
SELECT s.user_id, c.crm_id
FROM site_users s
JOIN crm_user c
ON lower(s.email) = lower(c.email)

--- 8 - Подтяните грейд скидки, если сумма заказа попадает в диапазон.
SELECT d.discount_pct
FROM discount d
JOIN orders o
ON o.amount >= d.min_amount
AND o.amount < d.max_amount

--- 9 - Подтяните отдел сотрудника на дату операции.
SELECT e.department, o.operation_id, o.operation_dt
FROM operations o
JOIN employee_dept e
ON e.employee_id = o.employee_id
AND o.operation_dt >= e.valid_from
AND o.operation_dt < e.valid_to

--- 10 - Выведите всех клиентов и их заказы за апрель, сохранив клиентов без заказов.
SELECT c.client_id, o.orders_id
FROM clients c
LEFT JOIN orders o
ON c.client_id = o.client_id
and o.order_dt >= '2026-04-01'
AND o.order_dt < '2026-05-01'