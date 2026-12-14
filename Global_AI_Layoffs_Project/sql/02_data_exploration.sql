USE ai_layoff_project;

-- Project: Global AI Layoffs Analysis
-- Section: Data Exploration
-- Database: MySQL 8.0

-- 1. Preview the cleaned dataset
SELECT *
FROM layoffs_events_clean
LIMIT 10;

-- 2. Count all cleaned records
SELECT COUNT(*) AS total_rows
FROM layoffs_events_clean;


-- 3. Total layoffs by country
SELECT country, SUM(layoff_count) AS total_layoffs
FROM layoffs_events_clean
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_layoffs DESC
LIMIT 10




-- 4. Number of countries with layoffs
SELECT COUNT(DISTINCT country) AS total_countries
FROM layoffs_events_clean
WHERE country IS NOT NULL;

-- 5. Total layoffs by year
SELECT YEAR(date) AS year,
       SUM(layoff_count) AS total_layoffs
FROM layoffs_events_clean
WHERE date IS NOT NULL
GROUP BY YEAR(date)
ORDER BY total_layoffs DESC;

-- 6. Total layoffs by industry
SELECT industry, SUM(layoff_count) AS total_layoffs
FROM layoffs_events_clean
WHERE industry IS NOT NULL
GROUP BY industry
ORDER BY total_layoffs DESC;

-- 7. Total layoffs by company stage
SELECT stage, SUM(layoff_count) AS total_layoffs
FROM layoffs_events_clean
WHERE stage IS NOT NULL
GROUP BY stage
ORDER BY total_layoffs DESC;

-- 8. Top 10 companies by total layoffs
SELECT company, SUM(layoff_count) AS total_layoffs
FROM layoffs_events_clean
WHERE company IS NOT NULL
GROUP BY company
ORDER BY total_layoffs DESC
LIMIT 10;

-- 9. Total layoffs by percentage of workforce
SELECT pct_workforce,
       SUM(layoff_count) AS total_layoffs
FROM layoffs_events_clean
WHERE pct_workforce IS NOT NULL
GROUP BY pct_workforce
ORDER BY total_layoffs DESC
LIMIT 10;