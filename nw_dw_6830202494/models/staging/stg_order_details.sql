SELECT  
    'current' AS source_system,
    id        AS order_detail_id,                               
    order_id,                                 
    product_id,                               
    quantity,                                 
    unit_price,                               
    discount::FLOAT discount,                                 
    status_id,                                
    date_allocated::DATE date_allocated,                           
    purchase_order_id,                        
    inventory_id       
FROM {{ source('raw', 'order_details') }} 