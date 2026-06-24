-- Data cleaning for Zomato Analysis project

-- removing null values from orders table

select *
from Zomato_Orders
where( order_id IS NULL OR restaurant_id IS NULL OR customer_id IS NULL OR order_date IS NULL
		OR order_time IS NULL OR delivery_time IS NULL OR total_cost IS NULL OR 
        item_count IS NULL OR payment_method IS NULL OR customer_rating IS NULL);
        
select *
from Zomato_Orders
where( order_id = '' OR restaurant_id = '' OR customer_id = '' OR payment_method = '' OR customer_rating = '' );

-- removing null values from restaurant table

select *
from Zomato_Restaurants
where( restaurant_id IS NULL OR restaurant_name IS NULL OR city IS NULL OR area IS NULL
		OR cuisine IS NULL OR avg_rating IS NULL OR total_ratings IS NULL OR 
        price_range IS NULL OR delivery_available IS NULL);

select *
from Zomato_Restaurants
where( restaurant_id = '' OR restaurant_name = '' OR city = '' OR area = ''
		OR cuisine = '' OR price_range = '' OR delivery_available = '');
        

-- removing duplicates from the orders table
SELECT 
    order_id, restaurant_id, customer_id, order_date, order_time,
    delivery_time, total_cost, item_count, payment_method, customer_rating,
    COUNT(*) AS duplicate_count
FROM Zomato_Orders
GROUP BY 
    order_id, restaurant_id, customer_id, order_date, order_time,
    delivery_time, total_cost, item_count, payment_method, customer_rating
HAVING COUNT(*) > 1;

-- removing duplicates from the restaurants table

SELECT 
    restaurant_id, restaurant_name, city, area, cuisine,
    avg_rating, total_ratings, price_range, delivery_available,
    COUNT(*) AS duplicate_count
FROM Zomato_Restaurants
GROUP BY 
    restaurant_id, restaurant_name, city, area, cuisine,
    avg_rating, total_ratings, price_range, delivery_available
HAVING COUNT(*) > 1;

-- Check duplicate order_ids specifically
SELECT order_id, COUNT(*) 
FROM Zomato_Orders
GROUP BY order_id
HAVING COUNT(*) > 1;

select delivery_time from Zomato_Orders limit 10;

select * from Zomato_Orders
where customer_rating < 1 or customer_rating > 5;

select customer_rating from Zomato_Orders limit 5;

select * from Zomato_Orders where total_cost <= 0;
select * from Zomato_Orders where item_count <= 0;
select * from Zomato_Restaurants where avg_rating <= 0;
select * from Zomato_Restaurants where total_ratings <= 0;

select price_range from Zomato_Restaurants limit 5;

select * from Zomato_Orders
where order_date > curdate()
or order_date < '2024-01-01';



alter table Zomato_Restaurants
add price_range_numeric int;

-- Turn off safe mode
SET SQL_SAFE_UPDATES = 0;

-- Check exact values stored in column
SELECT DISTINCT price_range FROM Zomato_Restaurants;
SELECT DISTINCT delivery_available FROM Zomato_Restaurants;

update Zomato_Restaurants
set price_range_numeric = 
	CASE
		WHEN price_range = 'Low' then 1
        WHEN price_range = 'Medium' then 2
        WHEN price_range = 'High' then 3
	end;

alter table Zomato_Restaurants
add delivery_flag INT;

update Zomato_Restaurants
set delivery_flag = 
	case
		when delivery_available = 'Yes' then 1
        else 0
	end;

-- Turn on safe mode
SET SQL_SAFE_UPDATES = 1;

SELECT DISTINCT price_range_numeric FROM Zomato_Restaurants;
SELECT DISTINCT delivery_flag FROM Zomato_Restaurants;