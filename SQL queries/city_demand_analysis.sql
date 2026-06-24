-- city-wise resaturants /orders/total Sales/avg customer rating/revenue per customer and orders per restaurant

SELECT 
    r.city,
    COUNT(DISTINCT r.restaurant_id)      AS no_of_restaurants,
    COUNT(o.order_id)                    AS total_orders,
    ROUND(SUM(o.total_cost), 2)          AS total_revenue,
    ROUND(AVG(o.customer_rating), 2)     AS avg_customer_rating,
    ROUND(SUM(o.total_cost) / 
          COUNT(DISTINCT r.restaurant_id), 2) AS revenue_per_restaurant,
    ROUND(COUNT(o.order_id) / 
          COUNT(DISTINCT r.restaurant_id), 2) AS orders_per_restaurant
FROM Zomato_Restaurants r
JOIN Zomato_Orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.city
ORDER BY total_orders DESC;




/*What each column tells you:**

| Column | Insight |
|---|---|
| `no_of_restaurants` | Restaurant supply per city |
| `total_orders` | Actual food demand per city |
| `total_revenue` | Revenue contribution per city |
| `avg_customer_rating` | Satisfaction per city |
| `revenue_per_restaurant` | How hard each restaurant is working |
| `orders_per_restaurant` | Demand per restaurant — key imbalance indicator |

---

**The `orders_per_restaurant` is your most important column** — it tells you:
- High orders + few restaurants = **underserved city, high demand** 
- Low orders + many restaurants = **oversupplied city, low demand**
- Balanced = healthy market

---

**How to use this in Power BI:**

Export this query result as a **second CSV** from Workbench:
- Run the query
- Export results as `city_demand_analysis.csv`
- Load it into Power BI as a second table alongside `order_details`

Then build a **scatter plot** in Power BI:
```
X Axis  →  no_of_restaurants
Y Axis  →  total_orders
Values  →  city (as data labels)*/

SELECT ROUND(SUM(total_cost), 2) AS H1_Revenue
FROM Zomato_Orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-06-30';

-- H2 Total Revenue
SELECT ROUND(SUM(total_cost), 2) AS H2_Revenue
FROM Zomato_Orders
WHERE order_date BETWEEN '2024-07-01' AND '2024-12-31';

/***Step 2 — Hardcode it as a measure:**
```
H1 Revenue Target = 6234567.89*/

SELECT ROUND(AVG(total_cost), 2) AS H2_AOV
FROM Zomato_Orders
WHERE order_date BETWEEN '2024-07-01' AND '2024-12-31';

SELECT ROUND(AVG(total_cost), 2) AS H1_AOV
FROM Zomato_Orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-06-30';