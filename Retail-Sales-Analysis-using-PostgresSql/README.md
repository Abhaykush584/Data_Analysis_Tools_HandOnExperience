# 🛍️ Retail Sales Analysis Project (PostgreSQL)

##  Introduction

This project is focused on analyzing a retail sales dataset using PostgreSQL via pgAdmin. The data includes transaction details such as sale date, time, customer information, product categories, quantity sold, cost, and total sales.

The project aims to derive meaningful business insights from raw sales data through cleaning, transformation, and analysis.

---

## 🧹 Data Cleaning Steps

-- Step 1: Check for nulls
```sql
SELECT * FROM Retail_Sales
WHERE transactions_id IS NULL
   OR customer_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR quantiy IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
```
-- Step 2: Remove null rows
```sql
DELETE FROM Retail_Sales
WHERE transactions_id IS NULL
   OR customer_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR quantiy IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
```

 ## Business Questions & Insights

 Q1. Retrieve all columns for sales made on '2022-11-05'
```sql
SELECT * FROM Retail_Sales WHERE sale_date = '2022-11-05';
```
 Q2. Transactions in 'Clothing' category with quantity > 10 in Nov-2022
```sql
SELECT * FROM Retail_Sales
WHERE category = 'Clothing'
  AND quantiy > 10
  AND sale_date BETWEEN '2022-11-01' AND '2022-11-30';
```
 Q3. Total sales for each category
```sql
SELECT category, SUM(total_sale) AS net_sale, COUNT(*) AS total_orders
FROM Retail_Sales
GROUP BY category;
```
 Q4. Average age of customers who purchased from 'Beauty' category
```sql
SELECT category, ROUND(AVG(age), 2) AS Avg_customer_age
FROM Retail_Sales
WHERE category = 'Beauty'
GROUP BY category;
```
 Q5. Transactions with total sale > 1000
```sql
SELECT * FROM Retail_Sales
WHERE total_sale > 1000
ORDER BY total_sale ASC;
```
 Q6. Total transactions by gender in each category
```sql
SELECT gender, category, COUNT(*) AS total_transactions
FROM Retail_Sales
GROUP BY gender, category;
```
 Q7. Average sale per month and best-selling month per year
```sql
SELECT 
  EXTRACT(YEAR FROM sale_date) AS year,
  EXTRACT(MONTH FROM sale_date) AS month,
  AVG(total_sale) AS avg_sale,
  RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) AS rank
FROM Retail_Sales
GROUP BY 1, 2;
```
 Q8. Top 5 customers based on highest total sales
```sql
SELECT customer_id, MAX(total_sale)
FROM Retail_Sales
GROUP BY customer_id
ORDER BY MAX(total_sale) DESC
LIMIT 5;

 Q9. Unique customers by category
```sql
SELECT category, COUNT(DISTINCT customer_id) AS unique_customers
FROM Retail_Sales
GROUP BY category;
```
 Q10. Orders by shift (Morning, Afternoon, Evening)
```sql
WITH hourly_sale AS (
  SELECT *,
    CASE
      WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
      WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
      ELSE 'Evening'
    END AS shift
  FROM Retail_Sales
)
SELECT shift, COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift;
```


## Conclusion
The Retail Sales Analysis project successfully cleansed and explored transactional data to derive actionable insights. The analysis revealed:

Peak sales periods and best-performing months.

Customer behavior across categories like Clothing, Beauty, etc.

Top-spending customers and demographics.

Time-based ordering patterns (shift-wise).

This project showcases SQL skills in real-world data exploration, transformation, and insight generation — vital for retail business strategy and decision-making.


## Tools Used
PostgreSQL on pgAdmin

SQL (DDL + DML + Window Functions + CTEs)
