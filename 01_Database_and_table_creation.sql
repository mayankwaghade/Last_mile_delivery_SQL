-- Database Creation 
Create Database last_mile_delivery;

-- Create reqired tables


-- 1.Customers Table 
Create Table customers(
     customer_id varchar(20) Primary key,
	 customer_name varchar(100) not null,
	 city varchar(50),
	 delivery_zone_id varchar(10),
	 preferred_time_slot varchar(20),
	 customer_type varchar(20),
	 account_since DATE
);


-- 2.Drivers Table
Create Table drivers(
     driver_id varchar(10) Primary key,
	 driver_name varchar(100) not null,
	 hire_date DATE,
	 rating Decimal(3,2),
	 employment_type varchar(20),
	 is_active varchar(3),

	 Constraint chk_driver_rating
	 Check (rating is null or rating between 0 and 5)
);


-- 3. Vehicles Table
Create Table vehicles(
      vehicle_id varchar(10) Primary Key,
	  vehicle_type varchar(20),
	  fuel_type varchar(20),
	  max_payload_kg Decimal(7,2),
	  depot varchar(10),
	  last_service_date DATE,
	  is_active varchar(3),

	  Constraint chk_vehicle_payload
	  check (max_payload_kg is null or max_payload_kg >= 0)
);


-- 4. Orders Table
CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id varchar(20) NOT NULL,
    order_date DATE,
    delivery_zone_id VARCHAR(10),
    package_weight_kg decimal(5,2),
    service_type VARCHAR(20),
    priority VARCHAR(10),
    total_value DECIMAL(10,2),

    CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    CONSTRAINT chk_package_weight
    CHECK (package_weight_kg IS NULL OR package_weight_kg >= 0),

    CONSTRAINT chk_order_value
    CHECK (total_value IS NULL OR total_value >= 0)
);


-- 5. Deliveries Table
Create Table deliveries(
    delivery_id varchar(20) Primary Key,
	order_id varchar(20) Not null,
	driver_id varchar(10),
	vehicle_id varchar(10),
	assigned_date DATE ,
	actual_delivery_date DATE,
	status varchar(20),
	delivery_attempt smallint,
	distance_km decimal(6,2),
	delivery_duration_min INT,


	Constraint fk_deliveries_order
	foreign Key (order_id)
	References orders(order_id),

	Constraint fk_deliveries_driver
	foreign Key (driver_id)
	References drivers(driver_id),

	Constraint fk_deliveries_vehicle
	Foreign Key (vehicle_id)
	References vehicles(vehicle_id),

	Constraint chk_delivery_attempt
	check (delivery_attempt is null or delivery_attempt >= 1),

	Constraint chk_distance
	Check (distance_km is null or distance_km >= 0),

	Constraint chk_delivery_duration
	Check (delivery_duration_min is null or delivery_duration_min >= 0)
);

-- Verify tables
Select table_name
from information_schema.tables
where table_schema = 'public'
Order by table_name;