-- ============================================================================
-- View 4: v_gender_gap_latest
-- ============================================================================
-- Gender Parity Index (GPI) per education level, using each country's most
-- recent year with reported data.
--
-- GPI = female_enrolment_rate / male_enrolment_rate
--   GPI = 1.00       → perfect parity
--   GPI between 0.97 and 1.03 → acceptable parity range (UNESCO standard)
--   GPI < 0.97       → boys overrepresented
--   GPI > 1.03       → girls overrepresented
--
-- Filter:
--   WHERE primary_female IS NOT NULL — only years with primary data, to
--   avoid pulling years where only secondary or tertiary were reported.
-- ============================================================================

USE education_gaps;

CREATE OR REPLACE VIEW v_gender_gap_latest AS
WITH year_max AS (
    SELECT 
        country, 
        MAX(year) AS max_year
    FROM gender_gap
    WHERE primary_female IS NOT NULL
    GROUP BY country
)
SELECT
    gg.country,
    gg.year,
    ROUND(gg.primary_female   / gg.primary_male,   2) AS primary_gpi,
    ROUND(gg.secondary_female / gg.secondary_male, 2) AS secondary_gpi,
    ROUND(gg.tertiary_female  / gg.tertiary_male,  2) AS tertiary_gpi
FROM gender_gap gg
JOIN year_max ym
    ON gg.country = ym.country
    AND gg.year   = ym.max_year
JOIN v_entity_classification ec
    ON gg.country = ec.country
WHERE ec.entity_type = 'country';
