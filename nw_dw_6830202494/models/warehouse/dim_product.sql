-- มิติสินค้า1 แถว = สินค้า 1 รายการ
-- พับบริษัทผู้จำหน่ายเข้ามมาในตาารางเดียว (Star ไม่ใช่ Snowflake)
with products as (
    SELECT * FROM {{ ref('stg_products') }}
),

suppliers AS (
    SELECT * FROM {{ ref('stg_suppliers') }}
)

SELECT
    row_number() over (order by p.product_id)   AS product_key,
    p.product_id,
    p.product_code,
    p.product_name,
    p.description, 
    coalesce(s.supplier_company, 'N/A')         AS suppler_company,
    p.standard_cost,
    p.list_price,
    p.reorder_level,
    p.target_level,
    p.quantity_per_unit,
    p.discontinued,
    p.minimum_reorder_quantity,
    p.category,
    p.attachments,
    current_timestamp                           AS intersection_timestamp
FROM products p
left join suppliers s on s.supplier_id = p.supplier_id