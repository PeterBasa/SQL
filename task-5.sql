Your CEO asks you to help her create her end-of-year presentation.
Provide her with the numbers for the year 1997 broken down by months.
Save the SQL query as task-5.sql.

The result of the query is the following.

year | month | order_count | revenue
-----+-------+-------------+---------
1997 |     1 |          85 |   61258
1997 |     2 |          79 |   38484
1997 |     3 |          77 |   38547
1997 |     4 |          81 |   53033
1997 |     5 |          96 |   53781
1997 |     6 |          76 |   36363
1997 |     7 |          77 |   51021
1997 |     8 |          84 |   47288
1997 |     9 |          95 |   55629
1997 |    10 |         106 |   66749
1997 |    11 |          89 |   43534
1997 |    12 |         114 |   71398

SELECT 
EXTRACT(YEAR FROM order_date) AS Year, 
EXTRACT(MONTH FROM order_date) AS Month, 
COUNT(*) AS Order_count, 
ROUND(SUM(order_details.unit_price * order_details.quantity * (1-order_details.discount)))

FROM orders
JOIN order_details ON order_details.order_id = orders.order_id
GROUP BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date)
HAVING EXTRACT(YEAR FROM order_date) = 1997;

-----------------------------------------------------------------------------------------------

SELECT 
EXTRACT(YEAR FROM order_date) AS Year, 
EXTRACT(MONTH FROM order_date) AS Month, 
COUNT(*) AS Order_count,
SUM(t2.revenue)
FROM orders
JOIN 
(
    SELECT order_details.order_id, ROUND(SUM(order_details.unit_price * order_details.quantity * (1-order_details.discount))) AS revenue
    FROM order_details
    GROUP BY order_id
) AS t2
ON orders.order_id = t2.order_id
GROUP BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date)
HAVING EXTRACT(YEAR FROM order_date) = 1997;

SELECT order_details.order_id, ROUND(SUM(order_details.unit_price * order_details.quantity * (1-order_details.discount))) AS revenue
FROM order_details
GROUP BY order_id