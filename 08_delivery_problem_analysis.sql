
-- SPRINT 4.5: DELIVERY PROBLEM ANALYSIS

--  Orders with multiple delivery records
SELECT
    order_id,
    COUNT(delivery_id) AS delivery_record_count
FROM deliveries
GROUP BY order_id
HAVING COUNT(delivery_id) > 1
ORDER BY delivery_record_count DESC;


--  Delivery status distribution
SELECT
    status,
    COUNT(*) AS total_records
FROM deliveries
GROUP BY status
ORDER BY total_records DESC;


--  Total failed delivery records
SELECT COUNT(*) AS failed_deliveries
FROM deliveries
WHERE LOWER(TRIM(status)) = 'failed';


--  Compare duration for orders with one vs multiple delivery records
WITH order_delivery_counts AS (
    SELECT
        order_id,
        COUNT(delivery_id) AS delivery_record_count
    FROM deliveries
    GROUP BY order_id
),

order_delivery_summary AS (
    SELECT
        d.order_id,
        odc.delivery_record_count,
        AVG(d.delivery_duration_min) AS avg_duration
    FROM deliveries d
    JOIN order_delivery_counts odc
    ON d.order_id = odc.order_id
    GROUP BY d.order_id, odc.delivery_record_count
)

SELECT
    CASE
        WHEN delivery_record_count = 1
        THEN 'One delivery record'
        ELSE 'Multiple delivery records'
    END AS delivery_group,

    COUNT(*) AS total_orders,
    ROUND(AVG(avg_duration), 2) AS average_duration

FROM order_delivery_summary
GROUP BY
    CASE
        WHEN delivery_record_count = 1
        THEN 'One delivery record'
        ELSE 'Multiple delivery records'
    END;


--  Failed and rescheduled delivery percentage by zone
SELECT
    o.delivery_zone_id,
    COUNT(d.delivery_id) AS total_deliveries,

    COUNT(d.delivery_id) FILTER (
        WHERE LOWER(TRIM(d.status))
        IN ('failed', 'rescheduled')
    ) AS problem_deliveries,

    ROUND(
        COUNT(d.delivery_id) FILTER (
            WHERE LOWER(TRIM(d.status))
            IN ('failed', 'rescheduled')
        ) * 100.0 / NULLIF(COUNT(d.delivery_id), 0),
        2
    ) AS problem_percentage

FROM orders o
JOIN deliveries d
ON o.order_id = d.order_id
GROUP BY o.delivery_zone_id
ORDER BY problem_percentage DESC NULLS LAST;


--  Multiple delivery records with at least one Delivered record
SELECT
    order_id,
    COUNT(*) AS delivery_record_count,

    COUNT(*) FILTER (
        WHERE LOWER(TRIM(status)) = 'delivered'
    ) AS delivered_records

FROM deliveries
GROUP BY order_id
HAVING COUNT(*) > 1
AND COUNT(*) FILTER (
    WHERE LOWER(TRIM(status)) = 'delivered'
) > 0
ORDER BY delivery_record_count DESC;


-- Distribution of recorded delivery attempts
SELECT
    delivery_attempt,
    COUNT(*) AS total_records
FROM deliveries
GROUP BY delivery_attempt
ORDER BY delivery_attempt;


--  Orders with recorded attempts greater than one
SELECT
    order_id,
    MAX(delivery_attempt) AS highest_attempt,
    COUNT(delivery_id) AS delivery_record_count
FROM deliveries
GROUP BY order_id
HAVING MAX(delivery_attempt) > 1
ORDER BY highest_attempt DESC;
