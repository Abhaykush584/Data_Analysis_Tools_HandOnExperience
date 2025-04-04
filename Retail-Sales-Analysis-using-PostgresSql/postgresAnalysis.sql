-- SQL Retail Sales Analysis

CREATE DATABASE sql_project_2;

-- CREATE table

CREATE TABLE Retail_Sales(
  transactions_id INT PRIMARY KEY,
  sale_date DATE,	
  sale_time TIME,
  customer_id  INT,	
  gender VARCHAR(15),
  age INT,
  category  VARCHAR(15),
  quantiy INT,
  price_per_unit FLOAT,	
  cogs FLOAT,
  total_sale FLOAT
);



SELECT *FROM Retail_Sales
LIMIT 10;

SELECT COUNT(*) from Retail_Sales;

-- Data Cleaning

-- Deal with the null values 
SELECT * from Retail_Sales
where transactions_id is null;

SELECT * from Retail_Sales
where transactions_id is null
or customer_id is null
or sale_date is null
or sale_time is null 
or gender is null
or age is null
or quantiy is null
or cogs is null
or total_sale is null ;

DELETE FROM Retail_Sales 
where transactions_id is null
or customer_id is null
or sale_date is null
or sale_time is null 
or gender is null
or age is null
or quantiy is null
or cogs is null
or total_sale is null;


-- Data Exploration

-- How many sales we have ?
select count(*) as total_sales from Retail_Sales;

-- How many unique customers we have ?
select count(distinct(customer_id)) as total_customers from Retail_Sales;



-- Data Analysis and Buisness key Insights from data 

-- My Analysis & Findings
-- Q1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

select quantiy, sale_date from Retail_Sales ;

-- Q1. Write a SQL query to retrieve all columns for sales made on '2022-11-05 ?
select * from Retail_Sales where sale_date = '2022-11-05';

-- Q2. Q2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022 

select *
from Retail_Sales 
where category = 'Clothing'
and quantiy<10                -- Quantity more than 10 is nthing but less than 10 is total 52 transections
and sale_date between '2022-11-01' and '2022-11-30';

-- Q3. Write a SQL query to calculate the total sales (total_sale) for each category.
select category, sum(total_sale) as net_sale , count(*) as total_orders
from Retail_Sales
group by category;

-- Q4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT category,ROUND(AVG(age), 2) AS Avg_customer_age
from Retail_Sales
where category = 'Beauty'
group by  category;

-- Q5. Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from Retail_Sales
where total_sale > 1000
order by total_sale ASC;

-- Q6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select gender,category, count(*) as total_transection from Retail_Sales 
group by gender,category;

-- Q7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT 
    EXTRACT(YEAR FROM sale_date) as year,
    EXTRACT(MONTH FROM sale_date) as month,
    AVG(total_sale) as avg_sale,
    RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) as rank
FROM retail_sales
GROUP BY 1, 2

-- Q8 Write a SQL query to find the top 5 customers based on the highest total sales 
select customer_id ,max(total_sale)
from Retail_Sales 
group by customer_id 
limit 5
 ;

-- Q9 Write a SQL query to find the number of unique customers who purchased items from each category.
select category ,count(distinct(customer_id)) as unique_customer
from Retail_Sales group by category;

-- Q10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
-- problem is solve using temp tables because i need to classify shift by the time after using ectract time from date and then use this table as query
with hourly_sale
as
(
select *,case
 when extract(hour from sale_time) < 12 then 'Morning'
 when extract(hour from sale_time) between 12 and 17 then 'Afternoon' else 'Evening'
 end as shift
from retail_sales
)
select shift,count(*) as total_orders    
from hourly_sale group by shift ; 

-- End Projects 
