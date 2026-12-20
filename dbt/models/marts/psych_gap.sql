-- Mental health patients versus all discharged patients, same hospitals.
with paired as (
    select median_ed_minutes as general, psych_ed_minutes as psych,
           psych_ed_minutes - median_ed_minutes as gap
    from {{ ref('stg_ed_hospital') }}
    where median_ed_minutes is not null and psych_ed_minutes is not null
)
select
    count(*)                                              as hospitals,
    median(general)                                       as median_general_minutes,
    median(psych)                                         as median_psych_minutes,
    median(gap)                                           as median_gap_minutes,
    round(100.0 * sum(case when psych >= 2 * general then 1 else 0 end) / count(*), 1)
                                                          as pct_psych_at_least_double
from paired
