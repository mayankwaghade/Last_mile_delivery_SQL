-- Sprint 4.3
-- Delivery Performance

--Compare delivery outcomes across different zones 
Select 
    status,
	Count(*) as total_records
from deliveries
Group by status
Order by total_records desc;

-- Examine delivery duration.
Select 
    o.delivery_zone_id,
	Round(avg(d.delivery_duration_min),2) as avg_duration,
	Count(d.delivery_id) as delivered_records
from orders o
join deliveries d
on o.order_id = d.order_id
Where lower(trim(d.status)) = 'delivered'
Group by o.delivery_zone_id
Order by avg_duration desc;


--Compare delivery outcomes by status (Delivered, Failed, Pending, Rescheduled) — these are not a
--simple success/failure split, so consider what each status actually represents.
Select
    o.delivery_zone_id,
	Count(d.delivery_id) as total_deliveries,

	Count(d.delivery_id) filter(
        Where lower(trim(d.status)) = 'delivered'
	) as delivered,

	Count(d.delivery_id) filter(
        Where lower(trim(d.status)) = 'failed'
	) as failed,

	Count(d.delivery_id) filter(
        Where lower(trim(d.status)) = 'pending'
	) as pending,

	Count(d.delivery_id) filter(
        Where lower(trim(d.status)) = 'rescheduled'
	) as rescheduled
from orders o
join deliveries d
on o.order_id = d.order_id
group by o.delivery_zone_id
order by total_deliveries desc;

-- Identify areas with higher delivery activity or poorer outcomes.
-- Overall delivered record percentage
SELECT
    COUNT(*) AS total_deliveries,

    COUNT(*) FILTER (
        WHERE LOWER(TRIM(status)) = 'delivered'
    ) AS delivered_records,

    ROUND(
        COUNT(*) FILTER (
            WHERE LOWER(TRIM(status)) = 'delivered'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS delivered_percentage

FROM deliveries;


-- Failed delivery percentage by zone
SELECT
    o.delivery_zone_id,
    COUNT(d.delivery_id) AS total_deliveries,

    COUNT(d.delivery_id) FILTER (
        WHERE LOWER(TRIM(d.status)) = 'failed'
    ) AS failed_deliveries,

    ROUND(
        COUNT(d.delivery_id) FILTER (
            WHERE LOWER(TRIM(d.status)) = 'failed'
        ) * 100.0 / NULLIF(COUNT(d.delivery_id), 0),
        2
    ) AS failed_percentage

FROM orders o
JOIN deliveries d
ON o.order_id = d.order_id
GROUP BY o.delivery_zone_id
ORDER BY failed_percentage DESC NULLS LAST;

-- Compare delivery performance over time

SELECT
    DATE_TRUNC('month', assigned_date)::DATE AS assigned_month,
    COUNT(*) AS total_deliveries,

    COUNT(*) FILTER (
        WHERE LOWER(TRIM(status)) = 'delivered'
    ) AS delivered,

    COUNT(*) FILTER (
        WHERE LOWER(TRIM(status)) = 'failed'
    ) AS failed,

    COUNT(*) FILTER (
        WHERE LOWER(TRIM(status)) = 'rescheduled'
    ) AS rescheduled

FROM deliveries
WHERE assigned_date IS NOT NULL
GROUP BY DATE_TRUNC('month', assigned_date)
ORDER BY assigned_month;