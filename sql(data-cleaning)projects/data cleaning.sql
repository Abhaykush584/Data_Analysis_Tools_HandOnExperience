use new_schema;
select *from layoffs;

-- 1. Remove duplicates
-- 2. Standerdize the data
-- 3. Null values or blank values
-- 4. Remove any coumns

create table layoffs_staging
like layoffs;

select *from layoffs_staging;
insert into layoffs_staging 
select *from layoffs;
select *from layoffs_staging;

-- remove duplicates 
select *,row_number() over(
partition by company ,industry,total_laid_off,percentage_laid_off, 'date' )
As row_num from layoffs_staging;

with duplicate_cte as(
select *,row_number() over(
partition by company ,industry,total_laid_off,percentage_laid_off, 'date' )
As row_num from layoffs_staging
)
select * from duplicate_cte where row_num >1;

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *from layoffs_staging2;
insert into  layoffs_staging2
select *,row_number() over(
partition by company ,industry,total_laid_off,percentage_laid_off, 'date',stage,country,
funds_raised_millions )
As row_num from layoffs_staging;

select * from layoffs_staging2
where row_num >1;
SET SQL_SAFE_UPDATES = 0;

delete from layoffs_staging2 where row_num>1;
select * from layoffs_staging2;

-- 2. Standerdizing the data

select distinct company from layoffs_staging2;
update layoffs_staging2
set company = trim(company) ;

select distinct company from layoffs_staging2;

select distinct industry from 
layoffs_staging2
order by 1;

select * from 
layoffs_staging2
where industry like 'Crypto%';

update layoffs_staging2
set industry = 'Crypto' 
where industry like 'Crypto%' ;

select distinct country from layoffs_staging2 order by 1;
select country from layoffs_staging2 where country like 'United States%' ;

update layoffs_staging2
set country = 'United States'
where country like 'United States%';

-- select * from 
-- layoffs_staging2 ;

select `date`,
str_to_date(`date`,'%m/%d/%Y')
 from layoffs_staging2;
 
 alter table layoffs_staging2
 modify column `date ` DATE ;
 
 
 update layoffs_staging2
 set date = str_to_date(`date`,'%m/%d/%Y');
 select * from layoffs_staging2;
 
  alter table layoffs_staging2
 modify column `date ` DATE ;

 select *from  layoffs_staging2
 where total_laid_off 
 is null and percentage_laid_off is null;
 
update layoffs_staging2 t1 join layoffs_staging2 t2 on t1.industry = t2.industry
set t1.industry = t2.industry
where t1.industry is null 
and t2.industry is not null ;

 select
 *from  layoffs_staging2
 where total_laid_off is null and percentage_laid_off is null;
 
 delete 
 from  layoffs_staging2
 where total_laid_off is null and percentage_laid_off is null;
 select *from layoffs_staging2;





