create database zomato_db;
use zomato_db;

create TABLE Zomato_Orders(
order_id VARCHAR(50) primary key,
restaurant_id VARCHAR(50),
customer_id VARCHAR(50),
order_date DATE,
order_time TIME,
delivery_time TIME,
total_cost decimal(10,2),
item_count INTEGER,
payment_method VARCHAR(50),
customer_rating varchar(50)
);

create TABLE Zomato_Restaurants(
restaurant_id VARCHAR(50),
restaurant_name VARCHAR(50),
city VARCHAR(50),
area VARCHAR(50),
cuisine VARCHAR(50),
avg_rating decimal(3,1),
total_ratings int,
price_range varchar(20),
delivery_available VARCHAR(20)
-- FOREIGN KEY (restaurant_id) REFERENCES Zomato_Orders(restaurant_id)
);

/*SHOW create table Zomato_Orders;

SHOW INDEXES FROM Zomato_Orders;

SELECT TABLE_NAME, COLUMN_NAME, CONSTRAINT_NAME, REFERENCED_TABLE_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_NAME = 'Zomato_Orders';*/

select *
from Zomato_Restaurants;

-- truncate table Zomato_Restaurants;
-- truncate table Zomato_Orders;
-- drop table Zomato_Restaurants;
-- drop table Zomato_Orders;

ALTER TABLE Zomato_Orders
MODIFY COLUMN customer_rating DECIMAL(3,1);

ALTER TABLE Zomato_Orders
MODIFY COLUMN delivery_time int;


alter table Zomato_Restaurants
add primary key (restaurant_id);

alter table Zomato_Orders
add foreign key(restaurant_id) references Zomato_Restaurants(restaurant_id);

/*alter table Zomato_Orders
drop foreign key zomato_orders_ibfk_1;

SELECT COUNT(*) FROM Zomato_Orders;

select
	restaurant_id,
    count(*) as order_count
from Zomato_Orders
group by restaurant_id
order by order_count desc
limit 10; */




  
-- Data Exploration
-- counting the number of restaurants in each city

SELECT
	city,
    count(restaurant_id) as No_of_Restaurants
FROM
	Zomato_Restaurants
group by city
order by no_of_restaurants desc;

-- Check all distinct area values
SELECT DISTINCT area, COUNT(*) as count
FROM Zomato_Restaurants
GROUP BY area
ORDER BY area;


-- Cities with most no of orders

SELECT
	r.city as Cities,
    count(o.order_id) as Total_No_Of_Orders
FROM Zomato_Orders o
JOIN Zomato_Restaurants r on o.restaurant_id = r.restaurant_id
group by r.city
order by Total_No_Of_Orders desc;

-- Total Sales by each Restaurant

SELECT
	r.restaurant_name as Restaurant,
    SUM(o.total_cost) as Total_Sales
FROM
	Zomato_Orders o
join Zomato_Restaurants r on o.restaurant_id = r.restaurant_id
GROUP BY restaurant_name
order by Total_Sales desc
limit 10;

SELECT count(restaurant_id) as No_of_Restaurants
FROM Zomato_Restaurants;

-- Average order amount for each city

SELECT
	r.city as Cities,
    AVG(o.total_cost) as Average_Order_Amount
FROM Zomato_Orders o
LEFT JOIN Zomato_Restaurants r on o.restaurant_id = r.restaurant_id
GROUP BY r.city;

-- Top 5 Restaurants with highest total sales

SELECT
	r.restaurant_name as Restaurant,
    SUM(o.total_cost) as Total_Sales
FROM Zomato_Restaurants r
LEFT JOIN Zomato_Orders o on r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
order by Total_Sales desc
limit 5;

-- How many orders have no matching restaurant?
SELECT COUNT(*) 
FROM Zomato_Orders o
LEFT JOIN Zomato_Restaurants r ON o.restaurant_id = r.restaurant_id
WHERE r.restaurant_id IS NULL;



drop view order_details;

-- Main Query. joining two tables and creating a order_details view

CREATE VIEW order_details AS
SELECT 
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_time,
    o.delivery_time,
    o.total_cost,
    o.item_count,
    o.payment_method,
    o.customer_rating,
    r.restaurant_name,
    r.city,
    r.area,
    r.cuisine,
    r.price_range,
    r.delivery_available,
	r.price_range_numeric,
    r.delivery_flag
FROM Zomato_Orders o
JOIN Zomato_Restaurants r ON o.restaurant_id = r.restaurant_id;

SELECT * FROM order_details;

