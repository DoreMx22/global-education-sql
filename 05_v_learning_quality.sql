-- ============================================================================
-- View 5: v_learning_quality
-- ============================================================================
-- Learning-Adjusted Years of School (LAYS) per country, using the most
-- recent year available. LAYS estimates the years of quality learning a
-- child actually receives (raw years of schooling adjusted for
-- assessment-based learning outcomes).
--
-- Source data only covers 2017-2020, so year variation is minimal.
-- ============================================================================

USE education_gaps;

CREATE OR REPLACE VIEW v_learning_quality AS
WITH year_max AS (
    SELECT
        country,
        MAX(year) AS max_year
    FROM learning_years
    GROUP BY country
)
SELECT
    ly.country,
    ly.year,
    ly.learning_adjusted_years AS learning_years
FROM learning_years ly
JOIN year_max ym
    ON ly.country = ym.country
    AND ly.year   = ym.max_year
JOIN v_entity_classification ec
    ON ly.country = ec.country
WHERE ec.entity_type = 'country';
