-- States ranked by the median of their hospitals' ED times (10+ reporting hospitals).
with state_medians as (
    select h.state,
           count(*)                       as hospitals,
           median(e.median_ed_minutes)    as median_minutes
    from {{ ref('stg_ed_hospital') }} e
    join {{ ref('stg_hospitals') }} h using (facility_id)
    where e.median_ed_minutes is not null
    group by h.state
    having count(*) >= 10
)
select
    rank() over (order by median_minutes desc) as rank_longest,
    state, hospitals, median_minutes
from state_medians
order by rank_longest
