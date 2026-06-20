Create a query to reveal how many products are in each category. List categories and number of products.
Join the products and categories tables. Name result columns as category and number_of_products, respectively.
Order the results by the number_of_products descending and then by the category name. Save the SQL query as 
task-2.sql.

The result of the query is the following.

    category       | number_of_products
    ---------------+--------------------
    Confections    |                 13
    Beverages      |                 12
    Condiments     |                 12
    Seafood        |                 12
    Dairy Products |                 10
    Grains/Cereals |                  7
    Meat/Poultry   |                  6
    Produce        |                  5     

SELECT categories.category_name AS category, COUNT(products.product_id) AS number_of_products FROM Products
JOIN categories ON products.category_id = categories.category_id
GROUP BY categories.category_name
ORDER BY number_of_products DESC, category;

