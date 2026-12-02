

with products as (
    select * FROM {{ ref('stg_products') }}
),

suppliers as (
    select * FROM {{ ref('stg_suppliers') }}
)

SELECT
    row_number() over (order by p.product_id) as product_key,  -- สร้าง surrogate key
    p.product_id,   -- natural key จากระบบต้นทาง
    p.product_code,
    p.product_name,
    p.description,
    coalesce(s.supplier_name, 'N/A') as supplier_company,
    p.standard_cost,
    p.list_price,
    p.reorder_level,
    p.target_level,
    p.quantity_per_unit,
    p.discontinued,
    p.minimum_reorder_quantity,
    p.category,
    p.attachments,
    current_timestamp                   as insertion_timestamp
FROM products p
left join suppliers s on s.supplier_id = p.supplier_id