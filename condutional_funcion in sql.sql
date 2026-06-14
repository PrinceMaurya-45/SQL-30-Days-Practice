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