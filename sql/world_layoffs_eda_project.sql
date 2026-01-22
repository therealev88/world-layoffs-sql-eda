-- =====================================================
-- STAGE 1: DATASET OVERVIEW
-- Purpose:Understand the dataset structure, completeness, and quality.
-- =====================================================

-- Total number of records
SELECT COUNT(*) AS total_records
FROM layoffs_clean;

-- Date range of layoffs
SELECT
  MIN(`date`) AS earliest_date,
  MAX(`date`) AS latest_date
FROM layoffs_clean;

-- Identify rows with NULL values across critical columns
SELECT *
FROM layoffs_clean
WHERE company IS NULL
   OR location IS NULL
   OR industry IS NULL
   OR total_laid_off IS NULL
   OR percentage_laid_off IS NULL
   OR `date` IS NULL
   OR stage IS NULL
   OR country IS NULL
   OR funds_raised_millions IS NULL;

-- Count total NULL values per column
SELECT
  SUM(company IS NULL) AS company_nulls,
  SUM(location IS NULL) AS location_nulls,
  SUM(industry IS NULL) AS industry_nulls,
  SUM(total_laid_off IS NULL) AS total_laid_off_nulls,
  SUM(percentage_laid_off IS NULL) AS percentage_laid_off_nulls,
  SUM(`date` IS NULL) AS date_nulls,
  SUM(stage IS NULL) AS stage_nulls,
  SUM(country IS NULL) AS country_nulls,
  SUM(funds_raised_millions IS NULL) AS funds_nulls
FROM layoffs_clean;

-- Total number of rows with any NULLs
WITH null_record AS (
  SELECT *
  FROM layoffs_clean
  WHERE company IS NULL
     OR location IS NULL
     OR industry IS NULL
     OR total_laid_off IS NULL
     OR percentage_laid_off IS NULL
     OR `date` IS NULL
     OR stage IS NULL
     OR country IS NULL
     OR funds_raised_millions IS NULL
)
SELECT COUNT(*) AS rows_with_nulls
FROM null_record;


-- =====================================================
-- STAGE 2: OVERALL LAYOFF METRICS
-- Purpose: Establish the overall scale and severity of layoffs
-- =====================================================

-- Total layoffs across all companies
SELECT SUM(total_laid_off) AS total_layoffs
FROM layoffs_clean;

-- Average layoffs per event
SELECT AVG(total_laid_off) AS average_layoffs_per_event
FROM layoffs_clean;

-- Minimum layoff event
SELECT MIN(total_laid_off) AS minimum_layoffs
FROM layoffs_clean;

-- Maximum layoff event
SELECT MAX(total_laid_off) AS maximum_layoffs
FROM layoffs_clean;


-- =====================================================
-- STAGE 3: TIME-BASED ANALYSIS
-- Purpose: Identify temporal trends, peaks, and patterns in layoffs
-- =====================================================

-- Daily layoffs trend
SELECT
  `date`,
  SUM(total_laid_off) AS total_layoffs
FROM layoffs_clean
GROUP BY `date`
ORDER BY `date`;

-- Yearly layoffs trend
SELECT
  YEAR(`date`) AS year,
  SUM(total_laid_off) AS total_layoffs
FROM layoffs_clean
GROUP BY YEAR(`date`)
ORDER BY year;

-- Monthly layoffs trend
SELECT
  DATE_FORMAT(`date`, '%Y-%m') AS month,
  SUM(total_laid_off) AS total_layoffs
FROM layoffs_clean
GROUP BY month
ORDER BY month;

-- Total number of months with layoff data
WITH monthly_layoffs AS (
  SELECT DATE_FORMAT(`date`, '%Y-%m') AS month,
         SUM(total_laid_off) AS total_layoffs
  FROM layoffs_clean
  GROUP BY month
)
SELECT COUNT(*) AS total_months
FROM monthly_layoffs;

-- Month with the lowest total layoffs
WITH monthly_layoffs AS (
  SELECT DATE_FORMAT(`date`, '%Y-%m') AS month,
         SUM(total_laid_off) AS total_layoffs
  FROM layoffs_clean
  GROUP BY month
)
SELECT month, total_layoffs
FROM monthly_layoffs
ORDER BY total_layoffs ASC
LIMIT 1;

-- Month with the highest total layoffs
WITH monthly_layoffs AS (
  SELECT DATE_FORMAT(`date`, '%Y-%m') AS month,
         SUM(total_laid_off) AS total_layoffs
  FROM layoffs_clean
  GROUP BY month
)
SELECT month, total_layoffs
FROM monthly_layoffs
ORDER BY total_layoffs DESC
LIMIT 1;


-- =====================================================
-- STAGE 4: COMPANY-LEVEL LAYOFF ANALYSIS
-- Purpose: Identify companies with highest layoffs, concentration, and event frequency
-- =====================================================

-- 4.1 Total layoffs per company
SELECT company,
       SUM(total_laid_off) AS total_layoff
FROM layoffs_clean
GROUP BY company
ORDER BY total_layoff DESC;

-- 4.2 Layoff concentration: Top 5 companies
WITH top_5 AS (
    SELECT company,
           SUM(total_laid_off) AS total_layoff
    FROM layoffs_clean
    GROUP BY company
    ORDER BY total_layoff DESC
    LIMIT 5
),
total_top_5 AS (
    SELECT SUM(total_layoff) AS total_top_5
    FROM top_5
),
total_all_layoffs AS (
    SELECT SUM(total_laid_off) AS total_layoffs_all
    FROM layoffs_clean
)
SELECT total_top_5 / total_layoffs_all * 100 AS top_5_percent
FROM total_top_5, total_all_layoffs;

-- 4.3 Layoff concentration: top 10 companies
WITH top_10 AS (
    SELECT company,
           SUM(total_laid_off) AS total_layoff
    FROM layoffs_clean
    GROUP BY company
    ORDER BY total_layoff DESC
    LIMIT 10
),
total_top_10 AS (
    SELECT SUM(total_layoff) AS total_top_10
    FROM top_10
),
total_all_layoffs AS (
    SELECT SUM(total_laid_off) AS total_layoffs_all
    FROM layoffs_clean
)
SELECT total_top_10 / total_layoffs_all * 100 AS top_10_percent
FROM total_top_10, total_all_layoffs;

-- 4.4 Average layoff size per company
SELECT company,
       AVG(total_laid_off) AS avg_company_layoff
FROM layoffs_clean
GROUP BY company
ORDER BY avg_company_layoff DESC;

-- 4.5 One-time vs repeated layoffs per company
WITH layoff_event AS (
    -- Each event defined as one company per date
    SELECT DISTINCT company, date
    FROM layoffs_clean
    WHERE total_laid_off IS NOT NULL
),
company_frequency AS (
    SELECT company,
           COUNT(*) AS event_frequency
    FROM layoff_event
    GROUP BY company
)
SELECT company,
       event_frequency,
       CASE
           WHEN event_frequency = 1 THEN 'One-Time'
           ELSE 'Repeated'
       END AS layoff_type
FROM company_frequency
ORDER BY event_frequency DESC;


-- =====================================================
-- STAGE 5: INDUSTRY-LEVEL ANALYSIS
-- Purpose:
-- Identify layoffs trends, frequency, volatility, and concentration by industry
-- =====================================================

-- 5.1 Total layoffs per industry
SELECT industry,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_clean
GROUP BY industry
ORDER BY total_layoffs DESC;

-- Top 5 industries by total layoffs
SELECT industry,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_clean
GROUP BY industry
ORDER BY total_layoffs DESC
LIMIT 5;

-- Top 10 industries by total layoffs
SELECT industry,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_clean
GROUP BY industry
ORDER BY total_layoffs DESC
LIMIT 10;

-- Layoff concentration (Top 5 industries)
WITH industry_5 AS (
    SELECT industry,
           SUM(total_laid_off) AS total_layoffs
    FROM layoffs_clean
    GROUP BY industry
    ORDER BY total_layoffs DESC
    LIMIT 5
),
total_industry_5 AS (
    SELECT SUM(total_layoffs) AS total_industry_layoffs
    FROM industry_5
),
overall_total AS (
    SELECT SUM(total_laid_off) AS total_layoffs
    FROM layoffs_clean
)
SELECT total_industry_layoffs / total_layoffs * 100 AS industry_5_percent
FROM total_industry_5, overall_total;

-- Layoff concentration (Top 10 industries)
WITH industry_10 AS (
    SELECT industry,
           SUM(total_laid_off) AS total_layoffs
    FROM layoffs_clean
    GROUP BY industry
    ORDER BY total_layoffs DESC
    LIMIT 10
),
total_industry_10 AS (
    SELECT SUM(total_layoffs) AS total_industry_layoffs
    FROM industry_10
),
overall_total AS (
    SELECT SUM(total_laid_off) AS total_layoffs
    FROM layoffs_clean
)
SELECT total_industry_layoffs / total_layoffs * 100 AS industry_10_percent
FROM total_industry_10, overall_total;

-- 5.2 One-time vs repeated layoffs per industry
WITH industry_event AS (
    SELECT DISTINCT industry, date
    FROM layoffs_clean
    WHERE total_laid_off IS NOT NULL
)
SELECT industry,
       COUNT(*) AS industry_frequency,
       CASE
           WHEN COUNT(*) = 1 THEN 'One-Time'
           ELSE 'Repeated'
       END AS layoff_frequency
FROM industry_event
GROUP BY industry
ORDER BY industry_frequency DESC;

-- 5.3 Average layoff per industry
SELECT industry,
       AVG(total_laid_off) AS avg_industry_layoff
FROM layoffs_clean
WHERE total_laid_off IS NOT NULL
GROUP BY industry
ORDER BY avg_industry_layoff;

-- 5.4 Volatility of layoffs per industry 
-- Ranging from Low, Medium and High

WITH industry_std AS (
    SELECT industry,
           STDDEV_SAMP(total_laid_off) AS std_dev
    FROM layoffs_clean
    WHERE total_laid_off IS NOT NULL
    GROUP BY industry
)
SELECT industry,
       std_dev,
       CASE
           WHEN std_dev < 1000 THEN 'Low'
           WHEN std_dev >= 1000 AND std_dev < 1500 THEN 'Medium'
           ELSE 'High'
       END AS volatility
FROM industry_std
ORDER BY std_dev DESC;


-- =====================================================
-- STAGE 6: REGION-BASED ANALYSIS
-- Purpose:
-- Understand geographic distribution, frequency, and concentration of layoffs
-- =====================================================

-- 6.1 Total layoffs by country
SELECT country,
       SUM(total_laid_off) AS country_layoffs
FROM layoffs_clean
WHERE total_laid_off IS NOT NULL
GROUP BY country
ORDER BY country_layoffs DESC;

-- 6.2 Average layoffs per company per country
SELECT company,
       country,
       AVG(total_laid_off) AS avg_comp_country
FROM layoffs_clean
WHERE total_laid_off IS NOT NULL
GROUP BY company, country
ORDER BY avg_comp_country DESC;

-- 6.3 One-time vs repeated layoffs per country
CREATE TEMPORARY TABLE country_freq AS
WITH country_cte AS (
    SELECT DISTINCT country, date
    FROM layoffs_clean
    WHERE total_laid_off IS NOT NULL
)
SELECT country,
       COUNT(*) AS country_frequency
FROM country_cte
GROUP BY country
ORDER BY country_frequency DESC;

-- View country frequency
SELECT *
FROM country_freq;

-- Classify country layoffs as One-Time or Repeated
SELECT country,
       country_frequency,
       CASE
           WHEN country_frequency = 1 THEN 'One-Time'
           ELSE 'Repeated'
       END AS country_pattern
FROM country_freq;


-- 6.4 Top 5 / Top 10 countries by total layoffs
WITH top_5 AS (
    SELECT country, SUM(total_laid_off) AS country_layoffs
    FROM layoffs_clean
    WHERE total_laid_off IS NOT NULL
    GROUP BY country
    ORDER BY country_layoffs DESC
    LIMIT 5
),
total_top_5 AS (
    SELECT SUM(country_layoffs) AS total_top_5
    FROM top_5
),
overall_total AS (
    SELECT SUM(total_laid_off) AS total_global
    FROM layoffs_clean
    WHERE total_laid_off IS NOT NULL
)
SELECT total_top_5 / total_global * 100 AS top_5_percent
FROM total_top_5, overall_total;

WITH top_10 AS (
    SELECT country, SUM(total_laid_off) AS country_layoffs
    FROM layoffs_clean
    WHERE total_laid_off IS NOT NULL
    GROUP BY country
    ORDER BY country_layoffs DESC
    LIMIT 10
),
total_top_10 AS (
    SELECT SUM(country_layoffs) AS total_top_10
    FROM top_10
),
overall_total AS (
    SELECT SUM(total_laid_off) AS total_global
    FROM layoffs_clean
    WHERE total_laid_off IS NOT NULL
)
SELECT total_top_10 / total_global * 100 AS top_10_percent
FROM total_top_10, overall_total;


-- =====================================================
-- STAGE 7: TIME × INDUSTRY / COUNTRY INTERACTION ANALYSIS
-- Purpose:
-- Examine layoffs over time segmented by industry or country
-- =====================================================

-- Yearly layoffs by industry
SELECT industry,
       YEAR(`date`) AS `Year`,
       SUM(total_laid_off) AS total_layoff
FROM layoffs_clean
WHERE total_laid_off IS NOT NULL
  AND industry IS NOT NULL
GROUP BY industry, `Year`
ORDER BY `Year`;

-- Yearly layoffs by country
SELECT country,
       YEAR(`date`) AS `Year`,
       SUM(total_laid_off) AS total_layoff
FROM layoffs_clean
WHERE total_laid_off IS NOT NULL
  AND country IS NOT NULL
GROUP BY country, `Year`
ORDER BY `Year`;

-- Peak year overall
SELECT YEAR(`date`) AS `Year`,
       SUM(total_laid_off) AS total_layoff
FROM layoffs_clean
WHERE total_laid_off IS NOT NULL
GROUP BY `Year`
ORDER BY total_layoff DESC
LIMIT 1;

-- Layoffs by industry in peak year (2022)
SELECT industry,
       SUM(total_laid_off) AS total_layoff
FROM layoffs_clean
WHERE total_laid_off IS NOT NULL
  AND industry IS NOT NULL
  AND YEAR(`date`) = 2022
GROUP BY industry
ORDER BY total_layoff DESC;

-- Layoffs by country in peak year (2022)
SELECT country,
       SUM(total_laid_off) AS total_layoff
FROM layoffs_clean
WHERE total_laid_off IS NOT NULL
  AND country IS NOT NULL
  AND YEAR(`date`) = 2022
GROUP BY country
ORDER BY total_layoff DESC;


-- =====================================================
-- STAGE 8: COMPANY STAGE & FUNDING ANALYSIS
-- Purpose:
-- Examine layoffs by company stage and funding
-- =====================================================

-- Total layoffs by company stage
SELECT stage,
       SUM(total_laid_off) AS sum_stage_layoff
FROM layoffs_clean
WHERE stage IS NOT NULL
  AND total_laid_off IS NOT NULL
GROUP BY stage
ORDER BY sum_stage_layoff DESC;

-- Average layoffs by company stage
SELECT stage,
       AVG(total_laid_off) AS avg_stage_layoff
FROM layoffs_clean
WHERE stage IS NOT NULL
  AND total_laid_off IS NOT NULL
GROUP BY stage
ORDER BY avg_stage_layoff DESC;

-- Companies with above-average funding and layoffs
WITH avg_funding_layoff AS (
    SELECT AVG(funds_raised_millions) AS total_avg_funding,
           AVG(total_laid_off) AS total_avg_layoff
    FROM layoffs_clean
    WHERE funds_raised_millions IS NOT NULL
      AND total_laid_off IS NOT NULL
),
company_avg AS (
    SELECT company,
           stage,
           AVG(funds_raised_millions) AS company_avg_funding,
           AVG(total_laid_off) AS company_avg_layoff
    FROM layoffs_clean
    WHERE funds_raised_millions IS NOT NULL
      AND total_laid_off IS NOT NULL
      AND company IS NOT NULL
    GROUP BY company
)
SELECT company,
       company_avg_funding,
       company_avg_layoff,
       stage
FROM avg_funding_layoff, company_avg
WHERE company_avg_funding > total_avg_funding
  AND company_avg_layoff > total_avg_layoff
ORDER BY company_avg_layoff DESC;
