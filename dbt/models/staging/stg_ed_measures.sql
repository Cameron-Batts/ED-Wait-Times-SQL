-- One row per hospital and measure. Suppressed text ('Not Available') becomes NULL.
select
    "Facility ID" as facility_id,
    "Measure ID"  as measure_id,
    "Score"       as score_text,
    try_cast("Score" as double) as score
from {{ ref('raw_ed_measures') }}
