# Layoffs Data Analysis Using SQL (MySQL Workbench)


#  Introduction

This project involves exploratory data analysis (EDA) on a dataset containing information about tech layoffs across various companies, industries, and countries. The data was sourced from a Kaggle dataset and the entire analysis was conducted using MySQL Workbench.
The goal of this project was to clean the data, perform SQL-based analysis, and extract meaningful insights regarding layoff trends, affected industries, companies, and timeframes.


## Dataset: Layoffs Dataset on Kaggle

Format: .csv file

Size: ~15k rows

Columns include: company, industry, location, date, total_laid_off, percentage_laid_off, stage, country, and funds_raised_millions

## 🧹 Data Cleaning Tasks
1. Created a Staging Table
-> To avoid modifying the raw data:
```sql
CREATE TABLE layoffs_staging LIKE layoffs;
```
INSERT INTO layoffs_staging 
```sql
SELECT * FROM layoffs;
```
2. Removed Duplicates
-> Used ROW_NUMBER() to identify duplicate rows:
```sql
SELECT *, 
  ROW_NUMBER() OVER (
    PARTITION BY company, industry, total_laid_off, percentage_laid_off, `date`
  ) AS row_num
FROM layoffs_staging;
```
-> Created a clean table with no duplicates:
```sql
CREATE TABLE layoffs_staging2 AS
SELECT *, 
  ROW_NUMBER() OVER (
    PARTITION BY company, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
  ) AS row_num
FROM layoffs_staging;
```
```sql
DELETE FROM layoffs_staging2 WHERE row_num > 1;
```
3. Standardized Data
 -> Trimmed Extra Spaces from Company Names
```sql
UPDATE layoffs_staging2
SET company = TRIM(company);
```
 -> Fixed Inconsistent Industry Names (e.g., Crypto Blockchain → Crypto)
```sql
UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';
```
 Standardized Country Names
```sql
UPDATE layoffs_staging2
SET country = 'United States'
WHERE country LIKE 'United States%';
```
4. Fixed Date Format
-> Converted text dates to DATE format using STR_TO_DATE():
```sql
UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');
```
Modified the column type:
```sql
ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;
```
5. Handled Null Values
-> Found and Deleted Rows Where Both Key Fields Were Null
SELECT * 
FROM layoffs_staging2 
WHERE total_laid_off IS NULL AND percentage_laid_off IS NULL;
```sql
DELETE 
FROM layoffs_staging2 
WHERE total_laid_off IS NULL AND percentage_laid_off IS NULL;
```
 -> Imputed Industry Data Based on Matching Entries
```sql
UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2 
  ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL AND t2.industry IS NOT NULL;
```
6. Added Custom Column: Estimated Tax Contribution
-> You estimated 18% of total layoffs as a hypothetical tax impact:
```sql
ALTER TABLE layoffs_staging2
ADD COLUMN TAX_gov INT;
```
```sql
UPDATE layoffs_staging2
SET TAX_gov = 0.18 * total_laid_off;
```

##  Exploratory Data Analysis
Key Queries & Findings:
Top Companies by Layoffs:

```sql
SELECT company, SUM(total_laid_off) 
FROM layoffs_staging2 
GROUP BY company 
ORDER BY 2 DESC;
```
Layoffs by Industry:

```sql
SELECT industry, SUM(total_laid_off) 
FROM layoffs_staging2 
GROUP BY industry 
ORDER BY 2 DESC;
```
Layoffs by Year:

```sql
SELECT YEAR(date), SUM(total_laid_off) 
FROM layoffs_staging2 
GROUP BY YEAR(date) 
ORDER BY 1 DESC;
Max Layoffs in a Single Event:
```
```sql
SELECT * 
FROM layoffs_staging2 
WHERE percentage_laid_off = 1 
ORDER BY total_laid_off DESC;
```
Additional Metric: Estimated Tax to Government using:

```sql
ALTER TABLE layoffs_staging2 ADD COLUMN TAX_gov INT;
UPDATE layoffs_staging2 SET TAX_gov = 0.18 * total_laid_off;
```

##  Visualizations
The following charts and visual insights were created (using Excel / Power BI / Tableau):

1.Year-wise total layoffs

2.Industry-wise layoff distribution

3.Country-wise total layoffs

4.Top 10 companies with maximum layoffs

5.Percentage layoffs vs. funds raised

##  Conclusion
Tech Industry was the most affected, especially Crypto and Consumer sectors.

United States had the highest number of layoffs.

2022 witnessed the highest number of total layoffs across industries.

Layoffs are not strictly proportional to funds raised, suggesting market unpredictability.

Tax estimations suggest how mass layoffs could indirectly affect the economy.

> Tools & Tech Stack
> MySQL Workbench

📊 Excel / Power BI / Tableau

🗂 CSV File from Kaggle

🖥️ GitHub for version control
