
SELECT
    company,
    total_layoffs,

    RANK() OVER (
        ORDER BY total_layoffs DESC
    ) AS rank_position,

    DENSE_RANK() OVER (
        ORDER BY total_layoffs DESC
    ) AS dense_rank_position,

    ROW_NUMBER() OVER (
        ORDER BY total_layoffs DESC, company
    ) AS row_num

FROM (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
) AS company_data

ORDER BY total_layoffs DESC
LIMIT 15;

USE ai_layoff_project;

SELECT
    company,
    total_layoffs,

    RANK() OVER (
        ORDER BY total_layoffs DESC
    ) AS rank_position,

    DENSE_RANK() OVER (
        ORDER BY total_layoffs DESC
    ) AS dense_rank_position,

    ROW_NUMBER() OVER (
        ORDER BY total_layoffs DESC, company
    ) AS row_num

FROM (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
) AS company_data

ORDER BY total_layoffs DESC
LIMIT 15;


USE ai_layoff_project;

SELECT
    company,
    is_ai_company,
    SUM(layoff_count) AS total_layoffs,

    RANK() OVER (
        PARTITION BY is_ai_company
        ORDER BY SUM(layoff_count) DESC
    ) AS company_rank

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

GROUP BY company, is_ai_company

ORDER BY is_ai_company, company_rank;

DENSE_RANK() OVER (
    PARTITION BY is_ai_company
    ORDER BY SUM(layoff_count) DESC
) AS company_rank


USE ai_layoff_project;

SELECT
    company,
    is_ai_company,
    SUM(layoff_count) AS total_layoffs,

    DENSE_RANK() OVER (
        PARTITION BY is_ai_company
        ORDER BY SUM(layoff_count) DESC
    ) AS company_rank

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

GROUP BY company, is_ai_company

ORDER BY is_ai_company, company_rank;

SELECT
    company,
    is_ai_company,
    SUM(layoff_count) AS total_layoffs,

    ROW_NUMBER() OVER (
    PARTITION BY is_ai_company
    ORDER BY SUM(layoff_count) DESC, company ASC
) AS company_rank

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

GROUP BY company, is_ai_company

USE ai_layoff_project;

WITH company_ranking AS (
    SELECT
        company,
        is_ai_company,
        SUM(layoff_count) AS total_layoffs,

        ROW_NUMBER() OVER (
            PARTITION BY is_ai_company
            ORDER BY SUM(layoff_count) DESC, company ASC
        ) AS company_rank

    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company, is_ai_company
)

SELECT
    company,
    is_ai_company,
    total_layoffs,
    company_rank
FROM company_ranking
WHERE company_rank <= 3
ORDER BY is_ai_company, company_rank;

ORDER BY is_ai_company, company_rank;

SELECT
    is_ai_company,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs,
    ROUND(AVG(layoff_count), 2) AS avg_layoffs_per_event
FROM layoffs_events_clean
WHERE layoff_count IS NOT NULL
GROUP BY is_ai_company;

SELECT
    is_ai_company,
    SUM(layoff_count) AS total_layoffs,

    ROUND(
        SUM(layoff_count) * 100.0 /
        (SELECT SUM(layoff_count)
         FROM layoffs_events_clean
         WHERE layoff_count IS NOT NULL),
        2
    ) AS percentage_contribution

FROM layoffs_events_clean
WHERE layoff_count IS NOT NULL
GROUP BY is_ai_company;


SELECT
    industry,
    SUM(layoff_count) AS total_layoffs,

    ROUND(
        SUM(layoff_count) * 100.0 /
        (SELECT SUM(layoff_count)
         FROM layoffs_events_clean
         WHERE layoff_count IS NOT NULL),
        2
    ) AS percentage_contribution

FROM layoffs_events_clean
WHERE layoff_count IS NOT NULL
GROUP BY industry
ORDER BY total_layoffs DESC;

SELECT
    industry,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs,
    ROUND(AVG(layoff_count), 2) AS avg_layoffs_per_event

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

GROUP BY industry

ORDER BY avg_layoffs_per_event DESC;
SELECT
    YEAR(date) AS layoff_year,
    industry,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
  AND date IS NOT NULL

GROUP BY
    YEAR(date),
    industry

ORDER BY
    layoff_year,
    total_layoffs DESC;
    
    USE ai_layoff_project;

WITH yearly_industry AS (
    SELECT
        YEAR(date) AS layoff_year,
        industry,
        COUNT(*) AS total_events,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
      AND date IS NOT NULL
    GROUP BY YEAR(date), industry
),

ranked_industry AS (
    SELECT
        layoff_year,
        industry,
        total_events,
        total_layoffs,

        ROW_NUMBER() OVER (
            PARTITION BY layoff_year
            ORDER BY total_layoffs DESC, industry ASC
        ) AS industry_rank

    FROM yearly_industry
)

SELECT *
FROM ranked_industry
WHERE industry_rank <= 3
ORDER BY layoff_year, industry_rank;



USE ai_layoff_project;

SELECT
    YEAR(date) AS layoff_year,
    country,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
  AND date IS NOT NULL
  AND country IS NOT NULL

GROUP BY
    YEAR(date),
    country

ORDER BY
    layoff_year,
    total_layoffs DESC;
    
    
    USE ai_layoff_project;

WITH yearly_country AS (
    SELECT
        YEAR(date) AS layoff_year,
        country,
        COUNT(*) AS total_events,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
      AND date IS NOT NULL
      AND country IS NOT NULL
    GROUP BY YEAR(date), country
),

ranked_country AS (
    SELECT
        layoff_year,
        country,
        total_events,
        total_layoffs,

        ROW_NUMBER() OVER (
            PARTITION BY layoff_year
            ORDER BY total_layoffs DESC, country ASC
        ) AS country_rank

    FROM yearly_country
)

SELECT *
FROM ranked_country
WHERE country_rank <= 3
ORDER BY layoff_year, country_rank;


USE ai_layoff_project;

SELECT
    company,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs,
    ROUND(AVG(layoff_count), 2) AS avg_layoffs_per_event

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

GROUP BY company

ORDER BY total_layoffs DESC

LIMIT 15;

SELECT
    company,
    COUNT(DISTINCT YEAR(date)) AS years_with_layoffs,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
  AND date IS NOT NULL

GROUP BY company

HAVING COUNT(DISTINCT YEAR(date)) > 1

ORDER BY years_with_layoffs DESC, total_layoffs DESC

LIMIT 15;

SELECT
    company,
    YEAR(date) AS layoff_year,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
  AND date IS NOT NULL

GROUP BY
    company,
    YEAR(date)

ORDER BY
    company,
    layoff_year;
    
    
    SELECT
    company,
    YEAR(date) AS layoff_year,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
  AND date IS NOT NULL
  AND company IN (
      'Amazon',
      'Oracle',
      'Intel',
      'Microsoft',
      'Tesla'
  )

GROUP BY company, YEAR(date)

ORDER BY company, layoff_year;


WITH company_yearly AS (
    SELECT
        company,
        YEAR(date) AS layoff_year,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
      AND date IS NOT NULL
      AND company IN (
          'Amazon',
          'Oracle',
          'Intel',
          'Microsoft',
          'Tesla'
      )
    GROUP BY company, YEAR(date)
),

ranked_companies AS (
    SELECT
        company,
        layoff_year,
        total_layoffs,
        ROW_NUMBER() OVER (
            PARTITION BY company
            ORDER BY total_layoffs DESC, layoff_year DESC
        ) AS company_rank
    FROM company_yearly
)

SELECT
    company,
    layoff_year AS peak_layoff_year,
    total_layoffs
FROM ranked_companies
WHERE company_rank = 1
ORDER BY total_layoffs DESC;


SELECT
    company,
    YEAR(date) AS layoff_year,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs
FROM layoffs_events_clean
WHERE company IN (
    'Amazon',
    'Oracle',
    'Intel',
    'Microsoft',
    'Tesla'
)
AND layoff_count IS NOT NULL
AND date IS NOT NULL
GROUP BY company, YEAR(date)
ORDER BY company, layoff_year;


USE ai_layoff_project;

SELECT
    company,
    location,
    date,
    industry,
    layoff_count,
    pct_workforce,
    country

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

ORDER BY layoff_count DESC

LIMIT 10;


SELECT
    company,
    date,
    industry,
    layoff_count,
    pct_workforce,
    country

FROM layoffs_events_clean

WHERE pct_workforce IS NOT NULL

ORDER BY pct_workforce DESC

LIMIT 10;
SELECT
    company,
    date,
    industry,
    layoff_count,
    pct_workforce,
    country

FROM layoffs_events_clean

WHERE pct_workforce = 100
  AND layoff_count IS NOT NULL

ORDER BY layoff_count DESC;


SELECT
    CASE
        WHEN pct_workforce = 100
            THEN 'Full Workforce Impact'
        WHEN pct_workforce < 100
            THEN 'Partial Workforce Impact'
        ELSE 'Unknown Percentage'
    END AS workforce_category,

    COUNT(*) AS total_events,

    SUM(layoff_count) AS total_layoffs,

    ROUND(AVG(layoff_count), 2)
        AS avg_layoffs_per_event

FROM layoffs_events_clean

GROUP BY workforce_category

ORDER BY total_layoffs DESC;

SELECT
    industry,
    COUNT(*) AS full_impact_events,
    SUM(layoff_count) AS total_layoffs,
    ROUND(AVG(layoff_count), 2) AS avg_layoffs

FROM layoffs_events_clean

WHERE pct_workforce = 100
  AND layoff_count IS NOT NULL

GROUP BY industry

ORDER BY full_impact_events DESC

LIMIT 10;


SELECT
    industry,

    SUM(CASE
        WHEN pct_workforce = 100 THEN 1
        ELSE 0
    END) AS full_impact_events,

    SUM(CASE
        WHEN pct_workforce > 0
         AND pct_workforce < 100 THEN 1
        ELSE 0
    END) AS partial_impact_events,

    SUM(CASE
        WHEN pct_workforce IS NULL THEN 1
        ELSE 0
    END) AS unknown_impact_events

FROM layoffs_events_clean

GROUP BY industry

ORDER BY full_impact_events DESC

LIMIT 10;



SELECT
    company,
    YEAR(date) AS layoff_year,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
  AND date IS NOT NULL

GROUP BY company, YEAR(date)

ORDER BY company, layoff_year;


SELECT
    company,
    YEAR(date) AS layoff_year,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
  AND date IS NOT NULL

GROUP BY company, YEAR(date)

ORDER BY total_layoffs DESC

LIMIT 10;

WITH yearly_layoffs AS (
    SELECT
        YEAR(date) AS layoff_year,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
      AND date IS NOT NULL
    GROUP BY YEAR(date)
)

SELECT
    layoff_year,
    total_layoffs,

    SUM(total_layoffs) OVER (
        ORDER BY layoff_year
    ) AS cumulative_layoffs

FROM yearly_layoffs
ORDER BY layoff_year;

WITH yearly_layoffs AS (
    SELECT
        YEAR(date) AS layoff_year,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
      AND date IS NOT NULL
    GROUP BY YEAR(date)
),

year_comparison AS (
    SELECT
        layoff_year,
        total_layoffs,

        LAG(total_layoffs) OVER (
            ORDER BY layoff_year
        ) AS previous_year_layoffs

    FROM yearly_layoffs
)

SELECT
    layoff_year,
    total_layoffs,
    previous_year_layoffs,

    ROUND(
        (total_layoffs - previous_year_layoffs)
        * 100.0 / previous_year_layoffs,
        2
    ) AS yoy_change_percentage

FROM year_comparison
ORDER BY layoff_year;


WITH yearly_layoffs AS (
    SELECT
        YEAR(date) AS layoff_year,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
      AND date IS NOT NULL
    GROUP BY YEAR(date)
)

SELECT
    layoff_year,
    total_layoffs,

    ROUND(
        AVG(total_layoffs) OVER (
            ORDER BY layoff_year
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS moving_avg_3_years

FROM yearly_layoffs
ORDER BY layoff_year;

SELECT
    company,
    industry,
    country,
    layoff_count,
    pct_workforce
FROM layoffs_events_clean
WHERE pct_workforce IS NOT NULL
ORDER BY pct_workforce DESC
LIMIT 15;


SELECT
    company,
    industry,
    country,
    layoff_count,
    pct_workforce
FROM layoffs_events_clean
WHERE pct_workforce IS NOT NULL
  AND layoff_count IS NOT NULL
ORDER BY
    pct_workforce DESC,
    layoff_count DESC
LIMIT 15;



SELECT
    CASE
        WHEN pct_workforce = 100 THEN 'Full Workforce Impact'
        WHEN pct_workforce >= 50 THEN 'High Workforce Impact'
        WHEN pct_workforce > 0 THEN 'Partial Workforce Impact'
        ELSE 'Unknown'
    END AS impact_category,

    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs,
    ROUND(AVG(layoff_count), 2) AS avg_layoffs

FROM layoffs_events_clean
WHERE layoff_count IS NOT NULL
GROUP BY impact_category
ORDER BY total_layoffs DESC;


WITH impact_summary AS (
    SELECT
        CASE
            WHEN pct_workforce = 100 THEN 'Full Workforce Impact'
            WHEN pct_workforce >= 50 THEN 'High Workforce Impact'
            WHEN pct_workforce > 0 THEN 'Partial Workforce Impact'
            ELSE 'Unknown'
        END AS impact_category,

        SUM(layoff_count) AS total_layoffs

    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY impact_category
)

SELECT
    impact_category,
    total_layoffs,

    ROUND(
        total_layoffs * 100.0 /
        SUM(total_layoffs) OVER (),
        2
    ) AS contribution_percentage

FROM impact_summary
ORDER BY total_layoffs DESC;


SELECT
    YEAR(date) AS layoff_year,

    CASE
        WHEN pct_workforce = 100 THEN 'Full Impact'
        WHEN pct_workforce >= 50 THEN 'High Impact'
        WHEN pct_workforce > 0 THEN 'Partial Impact'
        ELSE 'Unknown'
    END AS impact_category,

    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
  AND date IS NOT NULL

GROUP BY
    YEAR(date),
    impact_category

ORDER BY
    layoff_year,
    total_layoffs DESC;
    
    
    USE ai_layoff_project;

SELECT
    company,
    is_ai_company,
    SUM(layoff_count) AS total_layoffs,

    RANK() OVER (
        PARTITION BY is_ai_company
        ORDER BY SUM(layoff_count) DESC
    ) AS company_rank

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

GROUP BY company, is_ai_company

ORDER BY is_ai_company, company_rank;


SELECT
    company,
    SUM(layoff_count) AS total_layoffs,

    RANK() OVER (
        ORDER BY SUM(layoff_count) DESC
    ) AS ai_company_rank

FROM layoffs_events_clean

WHERE is_ai_company = 1
  AND layoff_count IS NOT NULL

GROUP BY company

ORDER BY ai_company_rank
LIMIT 15;


SELECT
    CASE
        WHEN is_ai_company = 1 THEN 'AI Companies'
        ELSE 'Non-AI Companies'
    END AS company_category,

    COUNT(DISTINCT company) AS total_companies,

    SUM(layoff_count) AS total_layoffs,

    ROUND(AVG(company_total), 2) AS avg_layoffs_per_company

FROM (
    SELECT
        company,
        is_ai_company,
        SUM(layoff_count) AS company_total

    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company, is_ai_company
) AS company_summary

GROUP BY is_ai_company
ORDER BY total_layoffs DESC;


SELECT
    CASE
        WHEN is_ai_company = 1 THEN 'AI Companies'
        ELSE 'Non-AI Companies'
    END AS company_category,

    COUNT(DISTINCT company) AS total_companies,

    SUM(company_total) AS total_layoffs,

    ROUND(AVG(company_total), 2) AS avg_layoffs_per_company

FROM (
    SELECT
        company,
        is_ai_company,
        SUM(layoff_count) AS company_total

    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company, is_ai_company
) AS company_summary

GROUP BY is_ai_company
ORDER BY total_layoffs DESC;


SELECT
    CASE
        WHEN is_ai_company = 1 THEN 'AI Companies'
        ELSE 'Non-AI Companies'
    END AS company_category,

    SUM(layoff_count) AS total_layoffs,

    ROUND(
        SUM(layoff_count) * 100.0 /
        SUM(SUM(layoff_count)) OVER (),
        2
    ) AS contribution_percentage

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

GROUP BY is_ai_company
ORDER BY total_layoffs DESC;


WITH yearly_layoffs AS (
    SELECT
        YEAR(date) AS layoff_year,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY YEAR(date)
)

SELECT
    layoff_year,
    total_layoffs
FROM yearly_layoffs
ORDER BY layoff_year;


WITH yearly_layoffs AS (
    SELECT
        YEAR(date) AS layoff_year,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY YEAR(date)
)

SELECT
    layoff_year,
    total_layoffs,

    RANK() OVER (
        ORDER BY total_layoffs DESC
    ) AS year_rank

FROM yearly_layoffs
ORDER BY year_rank;


USE ai_layoff_project;

SELECT
    company,
    SUM(layoff_count) AS total_layoffs,

    RANK() OVER (
        ORDER BY SUM(layoff_count) DESC
    ) AS company_rank,

    DENSE_RANK() OVER (
        ORDER BY SUM(layoff_count) DESC
    ) AS dense_company_rank,

    ROW_NUMBER() OVER (
        ORDER BY SUM(layoff_count) DESC, company ASC
    ) AS row_number_rank

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

GROUP BY company

ORDER BY total_layoffs DESC

LIMIT 15;


USE ai_layoff_project;

WITH yearly_company_layoffs AS (
    SELECT
        YEAR(date) AS layoff_year,
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY YEAR(date), company
),

company_rankings AS (
    SELECT
        layoff_year,
        company,
        total_layoffs,
        DENSE_RANK() OVER (
            PARTITION BY layoff_year
            ORDER BY total_layoffs DESC
        ) AS company_rank
    FROM yearly_company_layoffs
)

SELECT
    layoff_year,
    company,
    total_layoffs,
    company_rank
FROM company_rankings
WHERE company_rank <= 3
ORDER BY layoff_year, company_rank;


USE ai_layoff_project;

SELECT
    company,

    COUNT(DISTINCT YEAR(date)) AS years_with_layoffs,

    COUNT(*) AS total_events,

    SUM(layoff_count) AS total_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

GROUP BY company

HAVING COUNT(DISTINCT YEAR(date)) > 1

ORDER BY years_with_layoffs DESC,
         total_layoffs DESC;
         
         
         SELECT
    company,
    COUNT(*) AS total_events,
    SUM(layoff_count) AS total_layoffs,
    ROUND(AVG(layoff_count), 2) AS avg_layoffs_per_event

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL

GROUP BY company

HAVING COUNT(*) >= 2

ORDER BY avg_layoffs_per_event DESC

LIMIT 10;




USE ai_layoff_project;

WITH yearly_layoffs AS (
    SELECT
        company,
        YEAR(date) AS layoff_year,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company, YEAR(date)
),

previous_year AS (
    SELECT
        company,
        layoff_year,
        total_layoffs,

        LAG(total_layoffs) OVER (
            PARTITION BY company
            ORDER BY layoff_year
        ) AS previous_year_layoffs

    FROM yearly_layoffs
)

SELECT
    company,
    layoff_year,
    total_layoffs,
    previous_year_layoffs

FROM previous_year

ORDER BY company, layoff_year;



SELECT
    company,
    layoff_year,
    total_layoffs,
    previous_year_layoffs

FROM previous_year

WHERE company = 'Amazon'

ORDER BY layoff_year;




USE ai_layoff_project;

WITH yearly_layoffs AS (
    SELECT
        company,
        YEAR(date) AS layoff_year,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company, YEAR(date)
),

previous_year AS (
    SELECT
        company,
        layoff_year,
        total_layoffs,

        LAG(total_layoffs) OVER (
            PARTITION BY company
            ORDER BY layoff_year
        ) AS previous_year_layoffs

    FROM yearly_layoffs
)

SELECT
    company,
    layoff_year,
    total_layoffs,
    previous_year_layoffs

FROM previous_year

WHERE company = 'Amazon'

ORDER BY layoff_year;


ROUND(
    (
        total_layoffs - previous_year_layoffs
    ) / NULLIF(previous_year_layoffs, 0) * 100,
    2
) AS yoy_change_percentage



USE ai_layoff_project;

WITH yearly_layoffs AS (
    SELECT
        company,
        YEAR(date) AS layoff_year,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company, YEAR(date)
),

previous_year AS (
    SELECT
        company,
        layoff_year,
        total_layoffs,

        LAG(total_layoffs) OVER (
            PARTITION BY company
            ORDER BY layoff_year
        ) AS previous_year_layoffs

    FROM yearly_layoffs
)

SELECT
    company,
    layoff_year,
    total_layoffs,
    previous_year_layoffs,

    ROUND(
        (total_layoffs - previous_year_layoffs)
        / NULLIF(previous_year_layoffs, 0) * 100,
        2
    ) AS yoy_change_percentage

FROM previous_year

WHERE previous_year_layoffs IS NOT NULL
ORDER BY yoy_change_percentage ASC
LIMIT 10;


SELECT
    company,
    YEAR(date) AS layoff_year,
    SUM(layoff_count) AS total_layoffs,

    LEAD(SUM(layoff_count)) OVER (
        PARTITION BY company
        ORDER BY YEAR(date)
    ) AS next_year_layoffs

FROM layoffs_events_clean

WHERE company = 'Amazon'
ORDER BY company, layoff_year;



USE ai_layoff_project;

SELECT
    company,
    YEAR(date) AS layoff_year,
    SUM(layoff_count) AS total_layoffs,

    LAG(SUM(layoff_count)) OVER (
        PARTITION BY company
        ORDER BY YEAR(date)
    ) AS previous_year_layoffs,

    LEAD(SUM(layoff_count)) OVER (
        PARTITION BY company
        ORDER BY YEAR(date)
    ) AS next_year_layoffs
WHERE layoff_count IS NOT NULL
AND company = 'Amazon'

GROUP BY company, YEAR(date)

ORDER BY company, layoff_year;


USE ai_layoff_project;

SELECT
    company,
    YEAR(date) AS layoff_year,
    SUM(layoff_count) AS total_layoffs,

    LAG(SUM(layoff_count)) OVER (
        PARTITION BY company
        ORDER BY YEAR(date)
    ) AS previous_year_layoffs,

    LEAD(SUM(layoff_count)) OVER (
        PARTITION BY company
        ORDER BY YEAR(date)
    ) AS next_year_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
AND company = 'Amazon'

GROUP BY company, YEAR(date)

ORDER BY company, layoff_year;



USE ai_layoff_project;

SELECT
    company,
    YEAR(date) AS layoff_year,
    SUM(layoff_count) AS total_layoffs,

    FIRST_VALUE(SUM(layoff_count)) OVER (
        PARTITION BY company
        ORDER BY YEAR(date)
    ) AS first_year_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
AND company = 'Amazon'

GROUP BY company, YEAR(date)

ORDER BY layoff_year;


USE ai_layoff_project;

SELECT
    company,
    YEAR(date) AS layoff_year,
    SUM(layoff_count) AS total_layoffs,

    NTH_VALUE(SUM(layoff_count), 2) OVER (
        PARTITION BY company
        ORDER BY YEAR(date)
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS second_year_layoffs

FROM layoffs_events_clean

WHERE layoff_count IS NOT NULL
AND company = 'Amazon'
GROUP BY company, YEAR(date)

ORDER BY company, layoff_year;


USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
)

SELECT
    company,
    total_layoffs,

    NTILE(4) OVER (
        ORDER BY total_layoffs
    ) AS quartile_group

FROM company_layoffs
ORDER BY total_layoffs DESC;



SELECT
    quartile_group,
    COUNT(*) AS total_companies,
    MIN(total_layoffs) AS min_layoffs,
    MAX(total_layoffs) AS max_layoffs
FROM (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs,
        NTILE(4) OVER (
            ORDER BY SUM(layoff_count)
        ) AS quartile_group
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
) AS quartile_data
GROUP BY quartile_group
ORDER BY quartile_group;



USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
)

SELECT
    company,
    total_layoffs,

    PERCENT_RANK() OVER (
        ORDER BY total_layoffs
    ) AS percent_rank

FROM company_layoffs
ORDER BY total_layoffs DESC;



USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
)

SELECT
    company,
    total_layoffs,

    PERCENT_RANK() OVER (
        ORDER BY total_layoffs
    ) AS layoff_percentile

FROM company_layoffs
ORDER BY total_layoffs DESC;



USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
)

SELECT
    company,
    total_layoffs,

    CUME_DIST() OVER (
        ORDER BY total_layoffs
    ) AS cumulative_distribution

FROM company_layoffs
ORDER BY total_layoffs DESC;



USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
)

SELECT
    company,
    total_layoffs,

    NTILE(10) OVER (
        ORDER BY total_layoffs
    ) AS decile_group

FROM company_layoffs
ORDER BY total_layoffs DESC;


USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
),

decile_analysis AS (
    SELECT
        company,
        total_layoffs,
        NTILE(10) OVER (
            ORDER BY total_layoffs
        ) AS decile_group
    FROM company_layoffs
)

SELECT
    decile_group,
    COUNT(*) AS total_companies,
    MIN(total_layoffs) AS min_layoffs,
    MAX(total_layoffs) AS max_layoffs
FROM decile_analysis
GROUP BY decile_group
ORDER BY decile_group;



USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
),

decile_analysis AS (
    SELECT
        company,
        total_layoffs,
        NTILE(10) OVER (
            ORDER BY total_layoffs
        ) AS decile_group
    FROM company_layoffs
)

SELECT
    company,
    total_layoffs,
    decile_group
FROM decile_analysis
WHERE decile_group = 10
ORDER BY total_layoffs DESC
LIMIT 20;


USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
),

decile_analysis AS (
    SELECT
        company,
        total_layoffs,
        NTILE(10) OVER (
            ORDER BY total_layoffs
        ) AS decile_group
    FROM company_layoffs
),

decile_totals AS (
    SELECT
        decile_group,
        SUM(total_layoffs) AS total_layoffs
    FROM decile_analysis
    GROUP BY decile_group
)

SELECT
    decile_group,
    total_layoffs,
    ROUND(
        total_layoffs * 100.0 /
        SUM(total_layoffs) OVER (),
        2
    ) AS contribution_percentage
FROM decile_totals
ORDER BY decile_group;



USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        MAX(is_ai_company) AS is_ai_company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
),

decile_analysis AS (
    SELECT
        company,
        is_ai_company,
        total_layoffs,
        NTILE(10) OVER (
            ORDER BY total_layoffs
        ) AS decile_group
    FROM company_layoffs
)

SELECT
    CASE
        WHEN is_ai_company = 1 THEN 'AI Companies'
        ELSE 'Non-AI Companies'
    END AS company_category,

    COUNT(*) AS total_companies,
    SUM(total_layoffs) AS total_layoffs

FROM decile_analysis
WHERE decile_group = 10
GROUP BY is_ai_company
ORDER BY total_layoffs DESC;


USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        MAX(is_ai_company) AS is_ai_company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
),

decile_analysis AS (
    SELECT
        company,
        is_ai_company,
        total_layoffs,
        NTILE(10) OVER (
            ORDER BY total_layoffs
        ) AS decile_group
    FROM company_layoffs
)

SELECT
    CASE
        WHEN is_ai_company = 1 THEN 'AI Companies'
        ELSE 'Non-AI Companies'
    END AS company_category,

    COUNT(*) AS total_companies,
    SUM(total_layoffs) AS total_layoffs,

    ROUND(AVG(total_layoffs), 2) AS avg_layoffs_per_company

FROM decile_analysis
WHERE decile_group = 10
GROUP BY is_ai_company;


USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        MAX(is_ai_company) AS is_ai_company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
),

decile_analysis AS (
    SELECT
        company,
        is_ai_company,
        total_layoffs,
        NTILE(10) OVER (
            ORDER BY total_layoffs
        ) AS decile_group
    FROM company_layoffs
)

SELECT
    decile_group,

    CASE
        WHEN is_ai_company = 1 THEN 'AI'
        ELSE 'Non-AI'
    END AS company_category,

    COUNT(*) AS total_companies,

    ROUND(AVG(total_layoffs), 2) AS avg_layoffs,

    SUM(total_layoffs) AS total_layoffs

FROM decile_analysis
GROUP BY decile_group, is_ai_company
ORDER BY decile_group, is_ai_company;


USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        MAX(is_ai_company) AS is_ai_company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
),

decile_analysis AS (
    SELECT
        company,
        is_ai_company,
        total_layoffs,
        NTILE(10) OVER (
            ORDER BY total_layoffs
        ) AS decile_group
    FROM company_layoffs
),

category_totals AS (
    SELECT
        decile_group,
        is_ai_company,
        SUM(total_layoffs) AS category_layoffs
    FROM decile_analysis
    GROUP BY decile_group, is_ai_company
)

SELECT
    decile_group,
    CASE
        WHEN is_ai_company = 1 THEN 'AI'
        ELSE 'Non-AI'
    END AS company_category,
    category_layoffs,

    ROUND(
        category_layoffs * 100.0 /
        SUM(category_layoffs) OVER (
            PARTITION BY decile_group
        ),
        2
    ) AS decile_contribution_percentage

FROM category_totals
ORDER BY decile_group, is_ai_company;



USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        MAX(is_ai_company) AS is_ai_company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
),

decile_analysis AS (
    SELECT
        company,
        is_ai_company,
        total_layoffs,
        NTILE(10) OVER (
            ORDER BY total_layoffs
        ) AS decile_group
    FROM company_layoffs
)

SELECT
    decile_group,
    COUNT(*) AS total_companies,

    SUM(CASE
        WHEN is_ai_company = 1 THEN 1
        ELSE 0
    END) AS ai_companies,

    SUM(CASE
        WHEN is_ai_company = 0 THEN 1
        ELSE 0
    END) AS non_ai_companies

FROM decile_analysis
GROUP BY decile_group
ORDER BY decile_group;


USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        MAX(is_ai_company) AS is_ai_company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
),

decile_analysis AS (
    SELECT
        company,
        is_ai_company,
        NTILE(10) OVER (
            ORDER BY total_layoffs
        ) AS decile_group
    FROM company_layoffs
)

SELECT
    decile_group,
    COUNT(*) AS total_companies,
    SUM(is_ai_company) AS ai_companies,

    ROUND(
        SUM(is_ai_company) * 100.0 / COUNT(*),
        2
    ) AS ai_company_percentage

FROM decile_analysis
GROUP BY decile_group
ORDER BY decile_group;


USE ai_layoff_project;

WITH company_layoffs AS (
    SELECT
        company,
        MAX(is_ai_company) AS is_ai_company,
        SUM(layoff_count) AS total_layoffs
    FROM layoffs_events_clean
    WHERE layoff_count IS NOT NULL
    GROUP BY company
),

decile_analysis AS (
    SELECT
        company,
        is_ai_company,
        total_layoffs,
        NTILE(10) OVER (
            ORDER BY total_layoffs
        ) AS decile_group
    FROM company_layoffs
)

SELECT
    decile_group,
    COUNT(*) AS total_companies,

    SUM(total_layoffs) AS total_layoffs,

    ROUND(AVG(total_layoffs), 2) AS avg_layoffs,

    SUM(is_ai_company) AS ai_companies,

    ROUND(
        SUM(is_ai_company) * 100.0 / COUNT(*), 2
    ) AS ai_company_percentage,

    ROUND(
        SUM(total_layoffs) * 100.0 /
        SUM(SUM(total_layoffs)) OVER (), 2
    ) AS layoff_contribution_percentage

FROM decile_analysis
GROUP BY decile_group
ORDER BY decile_group;


USE ai_layoff_project;

SELECT
    COUNT(DISTINCT company) AS total_companies,

    SUM(layoff_count) AS total_layoffs,

    COUNT(*) AS total_layoff_events,

    COUNT(DISTINCT CASE
        WHEN is_ai_company = 1 THEN company
    END) AS ai_companies,

    COUNT(DISTINCT CASE
        WHEN is_ai_company = 0 THEN company
    END) AS non_ai_companies

FROM layoffs_events_clean
WHERE layoff_count IS NOT NULL;

