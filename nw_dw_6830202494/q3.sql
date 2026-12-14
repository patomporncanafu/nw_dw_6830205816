-- Q3: ยอดขายของพนักงานแต่ละคน รายปี
SELECT
    e.first_name || ' ' || e.last_name AS employee,
    d.year,
    ROUND(SUM(f.net_amount), 2) AS revenue
FROM main_warehouse.fact_sales f
JOIN main_warehouse.dim_employee e
    USING (employee_key)
JOIN main_warehouse.dim_date d
    ON d.date_key = f.order_date_key
GROUP BY 1, 2
ORDER BY 1, 2;
