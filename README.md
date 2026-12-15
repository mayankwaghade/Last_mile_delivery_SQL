# Last_mile_delivery_SQL

# Last-Mile Delivery Operations 

## Project Overview

This project focuses on analyzing last-mile delivery operations for **QuickRoute Logistics**, a logistics company providing delivery services across multiple zones.

The objective is to use PostgreSQL to analyze delivery demand, customer ordering behaviour, delivery performance, driver and vehicle utilization, and operational challenges.

The project uses relational database concepts and SQL queries to extract meaningful insights that can support data-driven business decisions and improve delivery operations.

## Business Objectives

- Analyze order demand across different delivery zones.
- Understand customer ordering patterns and purchasing behaviour.
- Evaluate delivery performance across different zones.
- Analyze driver productivity and vehicle utilization.
- Identify delivery failures, rescheduled deliveries, and repeated delivery records.
- Generate business insights to support operational improvements.

## Tools and Technologies

- **Database:** PostgreSQL
- **SQL Environment:** pgAdmin
- **Data Analysis:** SQL
- **Concepts:** Relational Database Design, ER Diagram, Joins, Aggregations, Subqueries, CTEs, Window Functions

## Database Structure

The project contains five relational tables:

| Table | Description |
|---|---|
| customers | Stores customer information and customer categories. |
| orders | Contains order details, service types, priorities, and order values. |
| deliveries | Stores delivery assignments, delivery status, attempts, distance, and duration. |
| drivers | Contains driver information, ratings, and employment details. |
| vehicles | Stores vehicle types, fuel types, payload capacity, and availability. |

### Entity Relationships

- One customer can place multiple orders.
- One order can have multiple delivery records.
- One driver can handle multiple deliveries.
- One vehicle can be used for multiple deliveries.

## Project Workflow

### Sprint 1: Business Understanding and Database Design

- Understood the business problem and project objectives.
- Identified the key entities and their attributes.
- Designed the Entity Relationship (ER) Diagram.
- Identified primary keys, foreign keys, and relationships.
- Converted business requirements into analytical questions.

### Sprint 2: Database Creation and Data Import

- Created a PostgreSQL database.
- Created five relational tables.
- Applied primary key and foreign key constraints.
- Used appropriate data types and validation constraints.
- Imported CSV datasets into PostgreSQL.
- Performed initial data validation and consistency checks.

### Sprint 3: Basic SQL Analysis

Performed initial analysis using:

- COUNT() – Count records.
- DISTINCT – Identify unique values.
- SUM() – Calculate total order value.
- AVG() – Calculate average package weight.
- WHERE – Filter records.
- Aggregate functions – Summarize operational data.

### Sprint 4: Business Objective-Based Analysis

**1. Delivery Demand Analysis**
- Orders by delivery zone.
- Orders by service type and priority.
- Monthly order trends.
- Revenue and order value by customer type.
- Service type contribution to total orders.

**2. Customer Order Behaviour**
- Top customers by number of orders.
- Highest-spending customers.
- Customer activity across delivery zones.
- Business vs Individual customer analysis.
- Monthly customer activity.
- Identification of repeat customers.

**3. Delivery Performance Analysis**
- Distribution of delivery statuses.
- Delivery performance across zones.
- Average delivery duration.
- Delivery success and failure rates.
- Monthly delivery performance trends.

**4. Driver and Vehicle Performance**
- Number of deliveries handled by each driver.
- Driver delivery outcomes.
- Average delivery duration by driver.
- Vehicle utilization by vehicle type.
- Delivery outcomes by vehicle type.
- Driver ratings analysis.

**5. Delivery Problem Identification**
- Orders with multiple delivery records.
- Failed and rescheduled delivery analysis.
- Comparison of orders with single and multiple delivery records.
- Delivery problem percentages across zones.
- Identification of orders with multiple records and at least one successful delivery.

  ## Key Findings

The SQL analysis of QuickRoute Logistics provided the following insights:

| Metric | Result |
|---|---:|
| Total Orders | 3,000 |
| Total Order Value | 7,522,414.78 |
| Repeat Customers | 397 |
| Delivered Delivery Records | 73.7% |
| Failed Delivery Records | 295 |
| Orders Without Delivery Records | 925 |
| Average Driver Rating | 3.05 / 5 |

### Business Insights

1. **Order Activity:** The dataset contains 3,000 orders, providing a basis for analyzing delivery demand and order value.

2. **Customer Behaviour:** 397 repeat customers were identified, indicating repeat purchasing activity.

3. **Delivery Performance:** 73.7% of delivery records were marked as Delivered. Failed, pending and rescheduled records require further operational analysis.

4. **Delivery Tracking:** 925 orders had no matching delivery record. This should be investigated as a possible tracking or data completeness issue.

5. **Driver Performance:** The average driver rating was 3.05 out of 5. Driver ratings should be evaluated alongside workload and delivery outcomes.


## SQL Concepts Demonstrated

- Database creation and table design
- Primary Key and Foreign Key constraints
- NOT NULL, UNIQUE, DEFAULT and CHECK constraints
- SELECT, WHERE, ORDER BY and GROUP BY
- Aggregate functions: COUNT, SUM, AVG
- DISTINCT and HAVING
- INNER JOIN and LEFT JOIN
- CASE WHEN and FILTER
- Subqueries
- Common Table Expressions (CTEs)
- Date and time functions
- Window functions: RANK()
- Data aggregation and business KPI calculations

## Key Business Questions

This project addresses questions such as:

1. Which delivery zones generate the highest order volume?
2. Which service types are most frequently used?
3. Who are the highest-spending customers?
4. How does customer behaviour differ between Business and Individual customers?
5. Which delivery zones experience more failed deliveries?
6. Which drivers handle the highest number of deliveries?
7. Which vehicle types are used most frequently?
8. Are multiple delivery records associated with longer delivery durations?
9. How does delivery performance change over time?
10. Which operational areas require improvement?

## Business Recommendations

The analysis is intended to support recommendations in the following areas:

- **Resource Allocation:** Allocate drivers and vehicles according to delivery demand across zones.
- **Customer Management:** Identify high-value and repeat customers to improve customer retention.
- **Delivery Performance:** Investigate zones with higher failed and rescheduled delivery percentages.
- **Driver Management:** Evaluate driver performance using delivery volume, outcomes, and ratings.
- **Vehicle Utilization:** Review vehicle usage patterns to improve operational efficiency.
- **Process Improvement:** Investigate orders with multiple delivery records to identify potential delivery issues.

*Final recommendations should be updated based on the actual results obtained from the SQL analysis.*

## Project Structure

```text
Last_mile_delivery_SQL/
│
├── Documentation/
├── sql/
│   ├── 01_database_and_table_creation.sql
│   ├── 02_data_validation.sql
│   ├── 03_basic_sql_analysis.sql
│   ├── 04_delivery_demand_analysis.sql
│   ├── 05_customer_behaviour_analysis.sql
│   ├── 06_delivery_performance_analysis.sql
│   ├── 07_driver_vehicle_analysis.sql
│   └── 08_delivery_problem_analysis.sql
│
├── ERD.png
├── README.md
├── customers.csv
├── deliveries.csv
├── drivers.csv
├── orders.csv
└── vehicles.csv
```

## Learning Outcomes

Through this project, I gained practical experience in:

- Designing relational databases.
- Writing SQL queries for business analysis.
- Working with multiple tables using joins.
- Applying aggregations and subqueries to solve business problems.
- Using CTEs and window functions for advanced analysis.
- Translating business requirements into SQL queries.
- Interpreting analytical results and developing business recommendations.

## Conclusion

The Last-Mile Delivery Operations Analytics project demonstrates how PostgreSQL can be used to transform operational data into meaningful business insights. By analyzing customer behaviour, delivery demand, operational performance, and resource utilization, the project provides a structured approach to identifying improvement opportunities in last-mile delivery operations.

---

**Project Category:** Data Analytics | SQL | PostgreSQL  
**Author:** Mayank Waghade
