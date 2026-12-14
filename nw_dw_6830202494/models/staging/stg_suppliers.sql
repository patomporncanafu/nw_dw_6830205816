SELECT 
    id AS supplier_id,
    company AS supplier_company,
    city,
    state_province,
    country_region
FROM {{ source('raw', 'suppliers') }}
