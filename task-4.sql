Business developers want to know the list of countries with more than five customers. 
Save the SQL query as task-4.sql.

The result of the query is the following.

country | number_of_customers
--------+---------------------
USA     |                  13
France  |                  11
Germany |                  11
Brazil  |                   9
UK      |                   7

SELECT country, COUNT(customer_id) AS number_of_customers FROM customers
GROUP BY country
HAVING COUNT(customer_id) > 5
ORDER BY number_of_customers DESC;