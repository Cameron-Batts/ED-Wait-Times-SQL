-- One row per hospital with each emergency department measure as a column.
select
    facility_id,
    max(case when measure_id = 'EDV' and score_text <> 'Not Available'
             then score_text end)                          as ed_volume,
    max(case when measure_id = 'OP_18b' then score end)    as median_ed_minutes,
    max(case when measure_id = 'OP_18c' then score end)    as psych_ed_minutes,
    max(case when measure_id = 'OP_18d' then score end)    as transfer_ed_minutes,
    max(case when measure_id = 'OP_22'  then score end)    as left_without_seen_pct
from {{ ref('stg_ed_measures') }}
group by facility_id
