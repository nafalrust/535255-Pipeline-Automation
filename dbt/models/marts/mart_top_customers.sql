-- Top 10 customers by total spending
select
    c.customer_id,
    c.customer_name,
    c.region,
    count(distinct f.order_id) as orders,
    sum(f.total_amount)        as total_spent,
    rank() over (order by sum(f.total_amount) desc) as spend_rank
from {{ ref('fact_sales') }}   f
join {{ ref('dim_customer') }} c on f.customer_id = c.customer_id
group by all
order by spend_rank
limit 10
