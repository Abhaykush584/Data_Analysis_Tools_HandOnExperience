-- exploratory data analysis

select *from layoffs_staging2;
select max(total_laid_off),max(percentage_laid_off) 
from layoffs_staging2;

select *
from layoffs_staging2 where percentage_laid_off=1 
order by  total_laid_off desc;

select company , sum(total_laid_off)
from layoffs_staging2 group by company order by 2 desc;

select industry , sum(total_laid_off)
from layoffs_staging2 group by industry order by 2 desc;

select industry,sum(total_laid_off) ,sum(funds_raised_millions), min(date) , max(date)
from layoffs_staging2 group by industry order by 2 desc;

Alter table layoffs_staging2
add column TAX_gov int ;

update layoffs_staging2
set TAX_gov = 0.18 * total_laid_off ;

select company,industry,sum(total_laid_off) ,sum(funds_raised_millions), min(date) , max(date) 
, sum(TAX_gov) as profit_nation
from layoffs_staging2 group by industry order by 2 desc;

select *from layoffs_staging2;

select country , sum(total_laid_off)
 from layoffs_staging2
 group by country order by 2 desc; 


select year(`date`), sum(total_laid_off)
from layoffs_staging2 group by year(`date`) 
order by 1 desc ;


select company , avg(percentage_laid_off) from layoffs_staging2
group by company order by 2 desc;

-- analyzing which is better for working for the employees so that to get max total laid off
select substring('date',1,7) as `MONTH`,sum(total_laid_off)
from layoffs_staging
where substring('date',1,7)  is not null
 group by `MONTH`
order by 1 asc
; 

select *from layoffs_staging2;

select company  ,year(`date`),  sum(total_laid_off) 
from layoffs_staging2 
group by company , year(`date`)
order by 2 asc;
;

with company_year as 
(
select company,year(`date`),sum(total_laid_off)
from layoffs_staging2
group by company , year(`date`)
)





