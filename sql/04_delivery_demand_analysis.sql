-- Delivery demand analysis
-- Sprint 4.1

-- Compare the number of orders across delivery zones.
Select 
    delivery_zone_id,
	Count(*) as total_orders
from orders
Group by delivery_zone_id
Order by total_orders desc;


-- Compare orders across different service types.
Select
    service_type,
	count(*) as total_orders
from orders
Group by service_type
Order by total_orders desc;


-- Compare orders based on priority.
Select 
    priority,
	Count(*) as total_orders
from orders
group by priority
Order by total_orders desc;


-- Monthly order trends
Select
    Date_trunc('month',order_date)::Date as order_month,
	Count(*) as total_orders
from orders
Where order_date is not null
Group by Date_trunc('month',order_date)
order by order_month;


-- Look at order value across different groups.
Select
    delivery_zone_id,
	Count(*) as total_orders,
	Round(sum(total_value),2) as total_order_value,
	Round(avg(total_value),2) as average_order_value
from orders
Group by delivery_zone_id
Order by total_order_value desc;