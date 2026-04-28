
CREATE DATABASE sales_analysis_db;

USE sales_analysis_db;

CREATE TABLE sales_data (
    order_id INT,
    order_date DATE,
    customer_name VARCHAR(50),
    region VARCHAR(50),
    product_category VARCHAR(50),
    product_name VARCHAR(50),
    sales_amount INT
);
INSERT INTO sales_data VALUES
(1, '2026-01-01', 'Aarav', 'North', 'Electronics', 'Laptop', 50000),
(2, '2026-01-02', 'Kiara', 'South', 'Electronics', 'Mobile', 20000),
(3, '2026-01-03', 'Aarav', 'North', 'Electronics', 'Mobile', 15000),
(4, '2026-01-04', 'Sohan', 'West', 'Electronics', 'Laptop', 55000),
(5, '2026-01-05', 'Kiara', 'South', 'Electronics', 'Laptop', 45000),
(6, '2026-01-06', 'Abhishek', 'East', 'Furniture', 'Chair', 10000),
(7, '2026-01-07', 'Aarav', 'North', 'Furniture', 'Table', 20000),
(8, '2026-01-08', 'Sohan', 'West', 'Electronics', 'Mobile', 30000);

select * from sales_data;

-- Total Sales by Region
select region, SUM(Sales_Amount) as total_sales
from sales_data
group by region;


-- Top 3 Customers by spending
select *
from (
select customer_name, total_spent,
DENSE_RANK() OVER (Order by total_spent DESC) as dense_rank
from (
		select customer_name, SUM(sales_amount) as total_spent
		from sales_data
		group by customer_name
	) t1
) t2

Where dense_rank <= 3;


--Best Selling Product
select product_name, Count(*) as total_orders
from sales_data
group by product_name
order by total_orders DESC;

-- Monthly Sales Trend
select Month(order_date) as month, SUM(sales_amount) as total_sales
from sales_data
group by Month(order_date);


-- Top product in each region
select *
from (
	select region, product_name, SUM(sales_amount) as total_sales,
	RANK() OVER (partition by region Order by SUM(sales_amount) DESC)
	as rank from sales_data
	group by region, product_name

	)t
	
	where Rank = 1;

-- Repeat Customers
select Customer_name, count(*) as orders 
from sales_data
group by customer_name
having count(*) > 1;
