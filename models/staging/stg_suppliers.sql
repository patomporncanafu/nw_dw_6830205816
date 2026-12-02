select
    id           as supplier_id,
    company      as supplier_name,
    city,
    state_province,
    country_region,
from {{ source('raw', 'suppliers') }}
    