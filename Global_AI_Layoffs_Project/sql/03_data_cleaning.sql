USE ai_layoff_project;

-- Project: Global AI Layoffs Analysis
-- Section: Data Cleaning
-- Database: MySQL 8.0

-- 1. Create a working copy of the original data
DROP TABLE IF EXISTS layoffs_events_clean;

CREATE TABLE layoffs_events_clean AS
SELECT *
FROM layoffs_events;

-- 2. Convert empty strings into NULL values

SET SQL_SAFE_UPDATES = 0;

UPDATE layoffs_events_clean
SET
    company = NULLIF(TRIM(company), ''),
    location = NULLIF(TRIM(location), ''),
    industry = NULLIF(TRIM(industry), ''),
    stage = NULLIF(TRIM(stage), ''),
    country = NULLIF(TRIM(country), ''),
    source_url = NULLIF(TRIM(source_url), ''),
    layoff_count = NULLIF(TRIM(layoff_count), ''),
    date = NULLIF(TRIM(date), ''),
    pct_workforce = NULLIF(TRIM(pct_workforce), ''),
    raised_mm = NULLIF(TRIM(raised_mm), ''),
    is_ai_company = NULLIF(TRIM(is_ai_company), '');

SET SQL_SAFE_UPDATES = 1;