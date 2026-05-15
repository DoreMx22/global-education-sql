-- ============================================================================
-- View 3: v_out_of_school_2018
-- ============================================================================
-- Out-of-school counts for the year 2018 only — chosen because most
-- countries reported in that year, enabling cross-country comparisons
-- with aligned timestamps.
--
-- Use this view when comparability across countries matters more than
-- maximum coverage. Use v_out_of_school_latest when freshness per country
-- matters more.
-- ============================================================================

USE education_gaps;

CREATE OR REPLACE VIEW v_out_of_school_2018 AS
SELECT
    oos.country,
    oos.year,
    (oos.out_of_school_male + oos.out_of_school_female) AS total
FROM out_of_school oos
JOIN v_entity_classification ec
    ON oos.country = ec.country
WHERE oos.year = 2018
AND   ec.entity_type = 'country';
