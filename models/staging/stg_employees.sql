select
    id           as employee_id,
    company      as employee_name,
    city,
    state_province,
    country_region,
from {{ source('raw', 'employees') }}