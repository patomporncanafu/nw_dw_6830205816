with all_dates as (
    select try_cast(order_date as date) as calendar_date
    from {{ ref('stg_orders') }}

    union all

    select try_cast(shipped_date as date)
    from {{ ref('stg_orders') }}

    union all

    select try_cast(paid_date as date)
    from {{ ref('stg_orders') }}

    union all

    select try_cast(order_date as date)
    from {{ ref('stg_legacy_orders') }}

    union all

    select try_cast(shipped_date as date)
    from {{ ref('stg_legacy_orders') }}

    union all

    select try_cast(paid_date as date)
    from {{ ref('stg_legacy_orders') }}
),

date_bounds as (
    select
        min(calendar_date) as min_date,
        max(calendar_date) as max_date
    from all_dates
    where calendar_date is not null
),

calendar as (
    select cast(generated_date as date) as calendar_date
    from date_bounds
    cross join generate_series(min_date, max_date, interval '1 day') as dates(generated_date)
)

select
    cast(strftime(calendar_date, '%Y%m%d') as integer) as date_key,
    calendar_date as date_day,
    extract(year from calendar_date)::integer as year_number,
    extract(quarter from calendar_date)::integer as quarter_number,
    extract(month from calendar_date)::integer as month_number,
    strftime(calendar_date, '%B') as month_name,
    extract(day from calendar_date)::integer as day_of_month,
    cast(strftime(calendar_date, '%w') as integer) as day_of_week_number,
    strftime(calendar_date, '%A') as day_name,
    extract(week from calendar_date)::integer as week_of_year,
    cast(strftime(calendar_date, '%w') as integer) in (0, 6) as is_weekend
from calendar