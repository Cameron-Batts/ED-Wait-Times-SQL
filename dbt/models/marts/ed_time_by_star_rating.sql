-- ED time by CMS overall star rating.
select
    h.star_rating,
    count(*)                    as hospitals,
    median(e.median_ed_minutes) as median_minutes
from {{ ref('stg_ed_hospital') }} e
join {{ ref('stg_hospitals') }} h using (facility_id)
where e.median_ed_minutes is not null and h.star_rating is not null
group by h.star_rating
order by h.star_rating
