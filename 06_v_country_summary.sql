-- ============================================================================
-- View 6: v_country_summary  (MASTER VIEW)
-- ============================================================================
-- Wide-format master view that combines all education indicators into a
-- single row per country. This is the view connected to Tableau Public.
--
-- Structure:
--   - Base: v_out_of_school_latest (181 countries)
--   - LEFT JOINs preserve all countries even when other indicators are
--     missing. Missing values appear as NULL — realistic for international
--     datasets where reporting coverage varies by indicator.
--
-- Pipeline:
--   1. CTE basic_ed_latest → latest pct_with_education per country
--      (inline because not reused elsewhere).
--   2. Main SELECT pulls from all 4 indicator views via LEFT JOIN.
--
-- Caveats (mention in any report using this view):
--   - Each indicator uses its most recent available year. Years vary by
--     country-indicator combination due to differences in reporting cycles.
--   - India has no out-of-school data after 2013 despite being the largest
--     contributor globally. Treat current global rankings with care.
-- ============================================================================

USE education_gaps;

CREATE OR REPLACE VIEW v_country_summary AS
WITH basic_ed_latest AS (
    SELECT
        be.country,
        be.year,
        be.pct_with_education
    FROM basic_education be
    JOIN (
        SELECT country, MAX(year) AS max_year
        FROM basic_education
        GROUP BY country
    ) be_max
        ON be.country = be_max.country
        AND be.year   = be_max.max_year
)
SELECT
    base.country,
    base.total                       AS total_out_school,
    base.year                        AS out_of_school_year,
    gpi.primary_gpi,
    gpi.secondary_gpi,
    gpi.tertiary_gpi,
    gpi.year                         AS gender_gap_year,
    lq.learning_years,
    lq.year                          AS learning_year,
    pct.pct_with_education,
    pct.year                         AS basic_education_year
FROM v_out_of_school_latest base
LEFT JOIN v_gender_gap_latest gpi
    ON base.country = gpi.country
LEFT JOIN v_learning_quality lq
    ON base.country = lq.country
LEFT JOIN basic_ed_latest pct
    ON base.country = pct.country;
