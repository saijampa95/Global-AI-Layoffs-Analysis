USE ai_layoff_project;

-- Project: Global AI Layoffs Analysis
-- Section: Advanced Window Functions
-- Database: MySQL 8.0



SELECT
    company,
    total_layoffs,

    RANK() OVER (
        ORDER BY total_layoffs DESC
    ) AS company_rank,

    DENSE_RANK() OVER (
        ORDER BY total_layoffs DESC
    ) AS dense_rank,

    ROW_NUMBER() OVER (
        ORDER BY total_layoffs DESC, company
    ) AS row_number

FROM (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
) AS company_layoffs

LIMIT 15;


SELECT VERSION();
