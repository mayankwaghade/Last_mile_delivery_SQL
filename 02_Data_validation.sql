-- Data Validtion

-- Check total records in all tales
Select 'customers' as table_name, Count(*) as total_records
from customers

Union all

Select 'orders',Count(*)
from orders

Union all

Select 'deliveries',Count(*)
from deliveries

Union all

Select 'drivers',Count(*)
from drivers

Union all

Select 'vehicles', Count(*)
from vehicles;


-- Check duplicate customer IDs
Select customer_id,count(*)
from customers
Group by customer_id
Having count(*) > 1;


-- Check Duplicate order IDs
Select order_id ,count(*)
from orders
Group by order_id
having count(*) > 1;


-- Check duplicate delivery Ids
Select delivery_id , Count(*)
from deliveries
Group by delivery_id
having count(*) > 1;


-- Check missing values in customers,orders,deliveries
-- Customers
Select 
     Count(*) filter (Where customer_id is null) as missing_customer_ids,
	 Count(*) filter (Where Customer_name is null) as missing_names
from customers;

-- Orders
Select 
   Count(*) filter (Where order_id is null) as missing_order_ids,
   Count(*) filter (Where customer_id is null) as missing_customer_ids
from orders;

-- Deliveries
Select 
   Count(*) filter (Where delivery_id is null) as missing_delivery_ids,
   Count(*) filter (Where order_id is null) as missing_order_ids
from deliveries;



-- Check invalid references of customer, Order, Driver, Vehicle 
--Customers
Select o.*
from orders o
Left join customers c
on o.customer_id = c.customer_id
Where c.customer_id is null;

--Orders
Select d.*
from deliveries d
Left join orders o
on d.order_id = o.order_id
Where o.order_id is null;

-- Drivers
Select d.*
from deliveries d
Left join drivers dr
on d.driver_id = dr.driver_id
Where d.driver_id is not null
and dr.driver_id is null;

-- Vehicles
Select d.*
from deliveries d
Left join vehicles v
on d.vehicle_id = v.vehicle_id
Where d.vehicle_id is not null
and v.vehicle_id is null;


--- Inspect Category values
Select Distinct customer_type from customers;

Select Distinct service_type from orders;

Select Distinct priority from orders;

Select Distinct status from deliveries;

Select Distinct is_active from drivers;

Select distinct is_active from vehicles;


-- Check invalid numeric values
Select * 
from orders
Where package_weight_kg < 0
or total_value < 0;

Select * 
from deliveries
where distance_km < 0
or delivery_duration_min < 0
or delivery_attempt <= 0;


-- Check date inconsistencies
Select *
from deliveries
where actual_delivery_date < assigned_date
and actual_delivery_date is not null
and assigned_date is not null;