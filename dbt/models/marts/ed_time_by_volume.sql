-- Median ED time (discharged patients) by ED volume category.
select
    ed_volume,
    count(*)                         as hospitals,
    round(median(median_ed_minutes), 1) as median_minutes
from {{ ref('stg_ed_hospital') }}
where ed_volume is not null and median_ed_minutes is not null
group by ed_volume
order by case ed_volume when 'low' then 1 when 'medium' then 2
                        when 'high' then 3 when 'very high' then 4 end
