-- Month-over-month revenue growth with LAG(). First month has no previous month -> NULL.
with monthly as (
    select ym, sum(revenue) as revenue
    from {{ ref('mart_monthly_revenue') }}
    group by ym
)
select
    ym,
    revenue,
    lag(revenue) over (order by ym) as prev_revenue,
    round(
        100.0 * (revenue - lag(revenue) over (order by ym))
        / nullif(lag(revenue) over (order by ym), 0),
        2
    ) as growth_pct
from monthly
order by ym
