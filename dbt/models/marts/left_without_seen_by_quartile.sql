-- Do hospitals with longer ED times also lose more patients before they are seen?
with ranked as (
    select median_ed_minutes, left_without_seen_pct,
           ntile(4) over (order by median_ed_minutes) as time_quartile
    from {{ ref('stg_ed_hospital') }}
    where median_ed_minutes is not null and left_without_seen_pct is not null
)
select
    time_quartile,
    count(*)                             as hospitals,
    min(median_ed_minutes)               as min_minutes,
    max(median_ed_minutes)               as max_minutes,
    round(avg(left_without_seen_pct), 2) as avg_left_without_seen_pct
from ranked
group by time_quartile
order by time_quartile
