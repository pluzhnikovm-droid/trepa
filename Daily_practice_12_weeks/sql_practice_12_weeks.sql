#1 
with dd as (
select users.signup_date, count(distinct users.user_id) cnt_new, count(distinct case when events.event_date = users.signup_date + interval '1 day' then user_id else null) cnt_retention 
from users
left join events
on users.user_id = events.user_id
group by users.signup_date
)
select signup_date, cnt_new, cnt_retention, round(cnt_retention * 1.0 / cnt_new * 100.0, 2) as retention_rate
from dd
order by signup_date

#2 
with dd as (
    select order_id, city, amount, dense_rank() over (partition by city order by amount desc) as dr
    from orders
    where status = 'completed'
)
select city, order_id, amount, dr  
from dd 
where dr < 3 

#3 
SELECT c.customer_id
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
      AND o.status = 'completed'
)
ORDER BY c.customer_id

#4
select event_date, count(distinct case when event_name != 'background_sync' then user_id end)
from events
group by event_date

#5
select count(distinct case when event_name = 'view' then user_id end),
count(distinct case when event_name = 'cart' then user_id end),
count(distinct case when event_name = 'pay' then user_id end),
round(count(distinct case when event_name = 'pay' then user_id end) * 100.0 / count(distinct case when event_name = 'view' then user_id end), 2)
from events 

#6 
with dd as (
    select order_date, sum(amount) as rev
from orders
where status = 'completed'
group by order_date
)
select order_date, rev, sum(rev) over (order by order_date)
from dd
order by order_date

#7
with dd as (
    select coalesce(y.product_id, t.product_id) as id, t.price tprice, y.price yprice
    from yesterday y 
    full outer join today t 
    on t.product_id = y.product_id 
)
select id, tprice, yprice, (case when tprice is null and yprice is not null then 'removed' when yprice is null and tprice is not null then 'added' else 'price_changed' end) as type_change
from dd 
order by id 

#8
select order_id
from orders
where status = 'completed' and ordered_at >= '2026-01-03' and ordered_at < '2026-01-10'
order by order_id 

#9
select customer_id, count(order_id), round(sum(amount) / count(order_id), 2)
from orders
where status = 'completed'
group by customer_id 

#10
select customer_id
from customers
where not exists (
    select customer_id
    from orders
    where orders.customer_id = customers.customer_id
)
order by customer_id

#11
select dt, coalesce(revenue, 0) as revenue 
from daily
where dt >= '2026-01-01' and dt < '2026-08-01'
group by dt  

#12
select order_id, amount 
from orders 
where status = 'completed' and amount > (select avg(amount)
from orders
where status = 'completed'
)
order by order_id

#13
with dd as (
    select order_id, customer_id, row_number() over (partition by customer_id order by ordered_at desc, order_id desc) rn
    from orders
    where status = 'completed'
)
select order_id, customer_id
from dd 
where rn = 1 

#14
select event_id, count(*) as copies 
from events
group by event_id 
having count(user_id) > 1

#15
select city, target, coalesce(sum(amount), 0)
from targets 
left join customers 
on targets.city = customers.city
left join orders 
on customers.customer_id = orders.customer_id 
and status = 'completed'
group by targets.city, target

#16
with dd as
(
    select distinct customer_id, signup_date, ordered_at, row_number() over (partition by customer_id order by ordered_at) as rn
from customers
left join orders
on customers.customer_id = orders.customer_id
)
select customer_id, signup_date, ordered_at as first_purchase, (ordered_at - signup_date) as day_to_purchase
from dd 
where rn = 1
order by customer_id

#17
select customer_id
from orders
where status != 'canceled'
order by customer_id

#18
    select order_id, customer_id, amount, lag(amount) over (partition by order_id order by ordered_at) as prev
    from orders
    where status = 'completed'

#19
select count(*) as total, count(*) filter(where user_id is null), count(*) filter(where event_time is null)
from events

#20
select order_id, amount, (case when amount is null then 'missing' when amount = '0' then zero end) as reason 
from orders 
where amount is null or amount = 0
order by order_id

#21
with dd as (
    select customer_id, count(order_id) cnt, sum(amount) ss
    from orders
    where status = 'completed'
    group by customer_id
)
select customer_id, cnt, ss 
from dd 
where cnt > 3

#22
select customer_id
from order
where status != ('cancelled')

#23
select customer_id, order_id, sum(amount) over (partition by customer_id order by ordered_at, order_id)
from orders
where status = 'completed'


#24
with dd as (
    select event_id, user_id, loaded_at, event_time, row_number() over (partition by event_id order by loaded_at desc) as rn
    from events
)
select event_id, user_id, loaded_at, event_time
from dd 
where rn = 1 

#25
SELECT DISTINCT LOWER(TRIM(email)) AS email
FROM pg_temp.practice_day_25_contacts
WHERE NULLIF(TRIM(email),'') IS NOT NULL
ORDER BY email

#26 
select customer_id, sum(case when status = 'completed' then 1 else 0 end) as com,
sum(case when status = 'cancelled' then 1 else 0 end) as can
from orders 
group by customer_id

#27
select p.category, sum(i.qty), sum(i.qty * i.unit_price) as line_revenue
from products p 
left join items i 
on p.product_id = i.product_id 
group by p.category

#28
select channel, count(distinct customer_id), sum(case when event_time = signup_date + interval '7 days' then 1 else 0) as returned,
sum(case when event_time = signup_date + interval '7 days' then 1 else 0) / count(customer_id) as d7_pct
from customers 
left join events 
on customers.customer_id = events.user_id 
group by channel 

#29
with dd as (
    select order_id, status, row_number() over (partition by order_id) as rn
    from payments
    where status = 'success'
)
select order_id, status
from dd 
where rn > 1


#30
select order_id, (when amount = 0 then 'free'
        when amount > 0 and amount < 100 then 'small'
        when amount >= 100 and amount < 200 then 'medium'
        when amount >= 200 then 'large'
        else null) as bucket
from orders 
where status = 'completed'
order by order_id

#31
select c.channel, count(distinct o.customer_id), count(distinct o.customer_id) * 1.0 / count(distinct c.customer_id) as conv 
from customers c
left join orders o
on o.customer_id = c.customer_id and 
o.status = 'completed'
group by c.channel

#32
select p.category, p.product_id
from products p
left join items i
on p.product_id = i.line_id
where i.line_id is null 

#33
select DATE_TRUNC('week', ordered_at)::date as week_start, sum(amount) as revenue
from orders
where status = 'completed'
group by week_start 
order by week_start

#34
select customer_id
from orders
where status = 'completed' and ((ordered_at >= '2026-01-01' and ordered_at < '2026-01-16') or 
(ordered_at >= '2026-02-01' and ordered_at < '2026-02-16'))

#35
select city, sum(amount) as revenue,
(sum(amount) * 100.0 /
    (select sum(amount)
    from orders
    where status = 'completed')) as dolya 
from customers 
left join orders 
on customers.customer_id = orders.customer_id 
and orders.status = 'completed'
group by city 

#36
select count(order_id) cnt, round(avg(amount), 2) as avgg, percentile_cont(0.5) within group (order by amount) as med
from orders 
where status = 'completed'

#37
select o.order_id, o.amount, coalesce(sum(r.refunds_amount), 0), o.amount - coalesce(sum(r.refunds_amount), 0) as net_amount 
from orders o
left join refunds r
on o.order_id = r.order_id 
where status = 'completed'
group by o.order_id 

#38 
with dd as (
    select customer_id, ordered_at, row_number() over (partition by customer_id order by ordered_at, order_id) rn 
from orders 
where status = 'completed'
),
cc as (
    select customer_id, ordered_at 
from dd 
where rn = 1 
),
aa as (
    select customer_id, ordered_at 
from dd 
where rn = 2
)
select cc.customer_id, cc.ordered_at, aa.ordered_at
from cc 
join aa 
on cc.customer_id = aa.customer_id 
where aa.ordered_at - cc.ordered_at <= INTERVAL 7 'days'
order by customer_id

#39 
with dd as (
    select customer_id, status, ordered_at
from orders 
where status = 'completed'
)
select distinct customer_id 
from dd a
where ordered_at < '2026-01-16' and ordered_at not exists (select ordered_at
from dd b
where b.customer_id = a.customer_id and ordered_at >= '2026-01-16')

#40
select dt, revenue, max(revenue) over (order by dt) as record_so_far
from daily 


