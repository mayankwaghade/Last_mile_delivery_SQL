
-- SPRINT 4.4: DRIVER AND VEHICLE PERFORMANCE

-- Number of deliveries handled by each driver
SELECT
    dr.driver_id,
    dr.driver_name,
    COUNT(d.delivery_id) AS deliveries_handled
FROM drivers dr
LEFT JOIN deliveries d
ON dr.driver_id = d.driver_id
GROUP BY dr.driver_id, dr.driver_name
ORDER BY deliveries_handled DESC;


-- Driver delivery outcomes
SELECT
    dr.driver_id,
    dr.driver_name,

    COUNT(d.delivery_id) AS total_deliveries,

    COUNT(d.delivery_id) FILTER (
        WHERE LOWER(TRIM(d.status)) = 'delivered'
    ) AS delivered,

    COUNT(d.delivery_id) FILTER (
        WHERE LOWER(TRIM(d.status)) = 'failed'
    ) AS failed,

    COUNT(d.delivery_id) FILTER (
        WHERE LOWER(TRIM(d.status)) = 'rescheduled'
    ) AS rescheduled,

    COUNT(d.delivery_id) FILTER (
        WHERE LOWER(TRIM(d.status)) = 'pending'
    ) AS pending

FROM drivers dr
LEFT JOIN deliveries d
ON dr.driver_id = d.driver_id
GROUP BY dr.driver_id, dr.driver_name
ORDER BY total_deliveries DESC;


-- Average delivery duration by driver
SELECT
    dr.driver_id,
    dr.driver_name,
    COUNT(d.delivery_id) AS delivered_records,
    ROUND(AVG(d.delivery_duration_min), 2) AS avg_duration
FROM drivers dr
JOIN deliveries d
ON dr.driver_id = d.driver_id
WHERE LOWER(TRIM(d.status)) = 'delivered'
AND d.delivery_duration_min IS NOT NULL
GROUP BY dr.driver_id, dr.driver_name
ORDER BY avg_duration;


-- Vehicle usage by vehicle type
SELECT
    v.vehicle_type,
    COUNT(d.delivery_id) AS total_deliveries
FROM vehicles v
LEFT JOIN deliveries d
ON v.vehicle_id = d.vehicle_id
GROUP BY v.vehicle_type
ORDER BY total_deliveries DESC;


-- Delivery outcomes by vehicle type
SELECT
    v.vehicle_type,
    COUNT(d.delivery_id) AS total_deliveries,

    COUNT(d.delivery_id) FILTER (
        WHERE LOWER(TRIM(d.status)) = 'delivered'
    ) AS delivered,

    COUNT(d.delivery_id) FILTER (
        WHERE LOWER(TRIM(d.status)) = 'failed'
    ) AS failed,

    ROUND(
        COUNT(d.delivery_id) FILTER (
            WHERE LOWER(TRIM(d.status)) = 'delivered'
        ) * 100.0 / NULLIF(COUNT(d.delivery_id), 0),
        2
    ) AS delivered_percentage

FROM vehicles v
LEFT JOIN deliveries d
ON v.vehicle_id = d.vehicle_id
GROUP BY v.vehicle_type
ORDER BY total_deliveries DESC;


--  Top 10 highest-rated drivers
SELECT
    driver_id,
    driver_name,
    rating,
    employment_type,
    is_active
FROM drivers
WHERE rating IS NOT NULL
ORDER BY rating DESC
LIMIT 10;
