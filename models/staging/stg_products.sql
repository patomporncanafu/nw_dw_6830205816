SELECT
    SPLIT_PART(supplier_ids::VARCHAR, ';',1)::INTEGER AS supplier_id,                                   
    id                                                AS product_id,                                             
    product_code,                                   
    product_name,                                   
    description,                                    
    standard_cost,                                  
    list_price,                                     
    reorder_level,                                  
    target_level,                                   
    quantity_per_unit,                              
    discontinued::BOOLEAN AS discontinued,                                   
    minimum_reorder_quantity,                       
    CASE
        WHEN category LIKE 'Dairy%' THEN 'Dairy products'
        ELSE category
    END AS category,                                       
    attachments
FROM {{ source('raw', 'products') }}               
