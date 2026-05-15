-- ============================================================================
-- View 2: v_out_of_school_latest
-- ============================================================================
-- Most recent out-of-school count per country (filtered to real countries
-- only — no regional or income aggregates).
--
-- Logic:
--   1. CTE year_max → finds the latest reporting year per country.
--   2. Main SELECT  → joins back to keep only that year's row.
--   3. Joins entity_classification to exclude aggregates.
-- ============================================================================

USE education_gaps;

CREATE OR REPLACE VIEW v_out_of_school_latest AS
WITH year_max AS (
    SELECT 
        country, 
        MAX(year) AS max_year
    FROM out_of_school
    GROUP BY country
)
SELECT
    oos.country,
    oos.year,
    (oos.out_of_school_male + oos.out_of_school_female) AS total
FROM out_of_school oos
JOIN year_max ym 
    ON oos.country = ym.country 
    AND oos.year   = ym.max_year
JOIN v_entity_classification ec 
    ON oos.country = ec.country
WHERE ec.entity_type = 'country';
