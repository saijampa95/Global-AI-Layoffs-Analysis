USE ai_layoff_project;

-- Project: Global AI Layoffs Analysis
-- Section: Exploratory Data Analysis (EDA)
-- Database: MySQL 8.0

-- 1. Funding vs Layoffs Correlation

SELECT
    COUNT(*) AS total_events,
    ROUND(
        (AVG(raised_mm * layoff_count) -
        AVG(raised_mm) * AVG(layoff_count)) /
        (STDDEV_POP(raised_mm) * STDDEV_POP(layoff_count)),
        4
    ) AS funding_layoff_correlation
FROM layoffs_events_clean
WHERE raised_mm > 0
  AND layoff_count IS NOT NULL;
  
  
  SELECT
    COUNT(*) AS total_rows,
    COUNT(raised_mm) AS rows_with_funding,
    COUNT(layoff_count) AS rows_with_layoffs,
    COUNT(
        CASE
            WHEN raised_mm > 0
             AND layoff_count IS NOT NULL
            THEN 1
        END
    ) AS valid_correlation_rows
FROM layoffs_events_clean;

SELECT
    raised_mm,
    layoff_count
FROM layoffs_events_clean
LIMIT 10;


DESCRIBE layoffs_events_clean;