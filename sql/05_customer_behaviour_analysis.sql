-- Customer order behaviour
-- Sprint 4.2

--Compare customers based on the number of orders they place.
Select 
    c.customer_id,
	c.customer_name,
	c.customer_type,
	Count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
Group by
     c.customer_id,
	 c.customer_name,
	 c.customer_type
Order by total_orders desc
Limit 10;

-- Identify customers with higher total order value.
Select
    c.customer_id,
	c.customer_name,
	round(sum(total_value),2) as total_spending
from customers c
join orders o
on c.customer_id = o.customer_id
Group by c.customer_id, c.customer_name
Order by total_spending desc
limit 10 ;

-- Compare customer activity across delivery zones.
Select
    delivery_zone_id,
	Count(distinct customer_id) as active_customers
from orders
Group by delivery_zone_id
Order by active_customers desc;

-- Look at differences between business and individual customers.
Select
    c.customer_type,
	Count(Distinct c.customer_id) as total_customers,
	Count(o.order_id) as total_orders,
	Round(sum(o.total_value),2) as total_order_value,
	Round(avg(o.total_value),2) as average_order_value
from customers c
join orders o
on c.customer_id = o.customer_id
Group by c.customer_type
Order by total_order_value desc;

-- Examine customer ordering patterns over time.
Select 
    c.customer_id,
	c.customer_name,
	Count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
Group by c.customer_id, c.customer_name
Having count(o.order_id) > 1
Order by total_orders desc;

-- Rank customers by total spending
With customer_spending as(
    Select
	    c.customer_id,
		c.customer_name,
		sum(o.total_value) as total_spending
	from customers c
	join orders o
	on c.customer_id = o.customer_id
	Group by c.customer_id,c.customer_name
)
Select
   customer_id,
   customer_name,
   Round(total_spending,2) as total_spending,
   Rank() over(
        Order by total_spending desc
   ) as spending_rank
from customer_spending
order by spending_rank;