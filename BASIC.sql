-- To retrive Everything


-- select * from customers;
-- SELECT * FROM orders;


/*

SELECT 
country,
score 
FROM customers


*/

-- Now Use the condition
--SELECT * FROM customers

--SELECT * FROM customers WHERE score >=500

--SELECT * FROM customers WHERE country='Germany'


-- Now Ordered By


--SELECT * FROM customers WHERE score>500
--ORDER BY score ASC
/*SELECT * FROM customers
Order BY score DESC,
country ASC
*/

-- Now the Group By
/*
SELECT country, SUM(score) as Total_score , Count(id) AS Total_id  FROM customers 
GROUP BY country  Having    SUM(score) > =850 

*/
/*
SELECT SUM(score)  as avg_score,country 
from customers
where score > 0
group by country
having SUM(score) > 450
order by avg_score desc
*/
-- finf the avarage score for each country considering withn a score not equal to 0


/* NOW for DISTinct
SELECT DISTINCT country 
FROM customers;
*/

/*
-- TOP-1
SELECT TOP 2 *
from customers
order by  score desc 

SELECT TOP 1 *
from customers
order by  score desc
*/



-- get the two most recent oreders
/*
SELECT top 2 *
from orders
order by order_date DESC

 order 

SELECT DISTINCT TOP 2
col_1
sum(col2)
from table
where col =10

 grop by
 having 
 order by 
 */



/* CREATE  a new TAble called person with colouns :id person ,birth date and phone */

CREATE TABLE persons(
id INT NOT NUll,
person_name VARCHAr(50) NOT NULL,
birth_date DATE ,
phone Varchar(15) not null,
constraint pk_person Primary key(id)

)
SELECT * from persons

