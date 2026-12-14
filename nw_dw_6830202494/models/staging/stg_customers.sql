-- ไฟล์ต้นทางมีแถวที่ซ้ำกันทั้งแถว 1 แถว (30 แถวแต่มีลูก แต่มีลูกค้าจริง 29 ราย)
-- select distinct ตัดแถวที่เหมือนกันทุกคอลัมน์ให้เหลือแถวเดียว

SELECT DISTINCT     
    id  AS  customer_id,     
    company,                              
    last_name,                           
    first_name,                          
    email_address,                     
    job_title,                           
    business_phone,                     
    home_phone,                      
    mobile_phone,                        
    fax_number,                     
    address,                             
    city,                                 
    state_province,                      
    zip_postal_code,                    
    country_region,                       
    web_page,                             
    notes,                                  
    attachments  
FROM {{ source('raw', 'customer') }}    