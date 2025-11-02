-- ============================================
-- 1. ON-TIME DELIVERY RATE POR WAREHOUSE
-- ============================================
SELECT 
    warehouse_id,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'On Time' THEN 1 ELSE 0 END) AS on_time_orders,
    ROUND(SUM(CASE WHEN status = 'On Time' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS otd_rate_pct
FROM shipments
WHERE status != 'Cancelled'
GROUP BY warehouse_id
ORDER BY otd_rate_pct DESC;

-- ============================================
-- 2. PROMEDIO DE RETRASO POR REGIÓN
-- ============================================
SELECT 
    region,
    COUNT(*) AS total_orders,
    ROUND(AVG(delay_hours), 1) AS avg_delay_hours,
    ROUND(AVG(distance_km), 0) AS avg_distance_km
FROM shipments
WHERE status = 'Delayed'
GROUP BY region
ORDER BY avg_delay_hours DESC;

-- ============================================
-- 3. COSTO PROMEDIO POR TRANSPORTISTA
-- ============================================
SELECT 
    carrier,
    COUNT(*) AS total_shipments,
    ROUND(AVG(shipping_cost), 2) AS avg_cost_eur,
    ROUND(MIN(shipping_cost), 2) AS min_cost,
    ROUND(MAX(shipping_cost), 2) AS max_cost
FROM shipments
WHERE status != 'Cancelled'
GROUP BY carrier
ORDER BY avg_cost_eur DESC;

-- ============================================
-- 4. TOP 5 RUTAS MÁS PROBLEMÁTICAS
-- ============================================
SELECT 
    warehouse_id,
    region,
    COUNT(*) AS delayed_orders,
    ROUND(AVG(delay_hours), 1) AS avg_delay_hours,
    ROUND(AVG(customer_rating), 2) AS avg_rating
FROM shipments
WHERE status = 'Delayed'
GROUP BY warehouse_id, region
HAVING COUNT(*) > 10
ORDER BY avg_delay_hours DESC
LIMIT 5;

-- ============================================
-- 5. TENDENCIA MENSUAL DE ENTREGAS
-- ============================================
SELECT 
    STRFTIME('%Y-%m', order_date) AS month,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'On Time' THEN 1 ELSE 0 END) AS on_time,
    SUM(CASE WHEN status = 'Delayed' THEN 1 ELSE 0 END) AS delayed,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled
FROM shipments
GROUP BY month
ORDER BY month;

-- ============================================
-- 6. PERFORMANCE DEL WAREHOUSE
-- ============================================
SELECT 
    warehouse_id,
    COUNT(*) AS total_processed,
    ROUND(AVG(warehouse_processing_time), 1) AS avg_processing_hours,
    ROUND(AVG(customer_rating), 2) AS avg_rating,
    ROUND(SUM(CASE WHEN status = 'On Time' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS otd_pct
FROM shipments
WHERE status != 'Cancelled'
GROUP BY warehouse_id
ORDER BY avg_processing_hours ASC;