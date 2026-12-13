-- Basic SQL Analysis


-- Sprint 3:
-- What is the total number of customers? 
Select count(*) as total_customers from customers;

-- What is the total number of orders? 
Select Count(*) as total_orders from orders;

-- What is the total number of deliveries? 
Select Count(*) as total_deliveries from deliveries;

-- What are the different service types available? 
Select distinct service_type
from orders;

-- How many drivers are currently active?
Select count(*) as active_drivers
from drivers
where is_active = 'Yes';

--What are the different vehicle types?
Select Distinct vehicle_type
from vehicles;

-- What is the total order value?
Select Sum(total_value) as total_order_value
from orders;

-- What is the average package weight?
Select Round(avg(package_weight_kg),2)
as average_package_weight
from orders;

-- Additional analysis: 
-- Orders by service type
Select
    service_type,
	Count(*) as total_orders
from orders
Group by service_type
order by total_orders desc;

-- Delivery records by status
Select
    status,
	Count(*) as total_deliveries
from deliveries
group by status
order by total_deliveries desc;