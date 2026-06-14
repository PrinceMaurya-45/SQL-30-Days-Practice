select * from products;

/*Q1- CASE Function -- Categorizing Based on Condition 
We will categorize product into price ranges:
Expansive if the price is greater then or equal to 50,000.
Moderate if the prie is between 10,000 and 49,999.
Affortable if the price is less then 10,000.
*/

Select product_name, price,
CASE 
WHEN price >=50000 THEN 'Expansive'
When price >=10000 AND price<=49000 THEN 'Moderate'
Else 'Affortable'
END AS Price_catogery
from products;


/*Q.2- Classify product based on quality available
In stock if quantity >=10
Limited stock if quantity between 5 and 9 
out of stock soon if quantity >= 5
*/

Select product_name, quantity,
CASE
WHEN quantity  >=10 THEN 'IN STOCK'
WHEN quantity  >=5 AND quantity <=9 THEN 'Limited stock'
ELSE 'Out of stock'
END AS Quantity_Catogeries
from products;


/* Q.3- CASE with LIKE Operator-- Category Classification 
Check if the category name contains "Electronic" , "Furniture" or "Accessories" using LIKE 
*/

Select product_name,category,
CASE 
When category LIKE 'Electronic%' THEN 'Electronic_Item'
When category LIKE 'Furniture%' THEN 'Furniture_Item'
Else 'Accessories_Item'
END AS Category_Type
from products;




