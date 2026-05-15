-- ============================================================================
-- View 1: v_entity_classification
-- ============================================================================
-- Classifies every "country" entry in the dataset into one of:
--   - 'country'      → actual countries
--   - 'region'       → geographic / political aggregates (e.g. Sub-Saharan
--                       Africa, European Union, World)
--   - 'income_group' → World Bank income classifications
--
-- Why this matters:
--   The source data mixes real countries with aggregates. Without this
--   classification, GROUP BY country would double-count (a country and
--   its region would both contribute).
-- ============================================================================

USE education_gaps;

CREATE OR REPLACE VIEW v_entity_classification AS
SELECT DISTINCT
    country,
    CASE
        WHEN country LIKE '%income%' THEN 'income_group'
        WHEN country LIKE '%(WB)%'   THEN 'region'
        WHEN country IN (
            'Africa', 'Asia', 'Europe', 'North America',
            'Oceania', 'South America',
            'European Union (27)', 'European Union', 'World',
            'OECD members', 'Arab World', 'Least developed countries',
            'Small states', 'Heavily indebted poor countries'
        ) THEN 'region'
        ELSE 'country'
    END AS entity_type
FROM gender_gap;

-- Quick sanity check
-- SELECT entity_type, COUNT(*) AS total
-- FROM v_entity_classification
-- GROUP BY entity_type;
