-- One row per hospital with typed columns.
select
    "Facility ID"        as facility_id,
    "Facility Name"      as facility_name,
    "State"              as state,
    "Hospital Type"      as hospital_type,
    "Hospital Ownership" as ownership,
    "Emergency Services" as has_emergency_services,
    -- CMS writes 'Not Available' for suppressed ratings. try_cast turns that into NULL.
    try_cast("Hospital overall rating" as integer) as star_rating
from {{ ref('raw_hospitals') }}
