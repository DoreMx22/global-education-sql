-- ============================================================================
-- Global Education Gaps — Database Setup
-- ============================================================================
-- Creates the database and base tables. After running this, import the
-- 4 CSVs from /data via DBeaver's import wizard, then run the view scripts
-- in /views in numerical order.
--
-- Engine:   MySQL 8
-- Source:   Our World in Data (Education datasets, derived from World Bank,
--           UIS-UNESCO, and other sources)
-- ============================================================================

DROP DATABASE IF EXISTS education_gaps;
CREATE DATABASE education_gaps;
USE education_gaps;

-- ----------------------------------------------------------------------------
-- Table 1: basic_education
-- Share of population with / without formal education by country-year
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS basic_education;
CREATE TABLE basic_education (
    country               VARCHAR(100) NOT NULL,
    code                  VARCHAR(10),
    year                  INT NOT NULL,
    pct_no_education      DECIMAL(5,2),
    pct_with_education    DECIMAL(5,2),
    PRIMARY KEY (country, year)
);

-- ----------------------------------------------------------------------------
-- Table 2: learning_years
-- Learning-Adjusted Years of School (LAYS) per country-year
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS learning_years;
CREATE TABLE learning_years (
    country                   VARCHAR(100) NOT NULL,
    code                      VARCHAR(10),
    year                      INT NOT NULL,
    learning_adjusted_years   DECIMAL(5,2),
    PRIMARY KEY (country, year)
);

-- ----------------------------------------------------------------------------
-- Table 3: out_of_school
-- Absolute number of out-of-school children by sex per country-year
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS out_of_school;
CREATE TABLE out_of_school (
    country                VARCHAR(100) NOT NULL,
    code                   VARCHAR(10),
    year                   INT NOT NULL,
    out_of_school_male     INT,
    out_of_school_female   INT,
    PRIMARY KEY (country, year)
);

-- ----------------------------------------------------------------------------
-- Table 4: gender_gap
-- Enrolment rates by gender and education level per country-year
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS gender_gap;
CREATE TABLE gender_gap (
    country            VARCHAR(100) NOT NULL,
    code               VARCHAR(10),
    year               INT NOT NULL,
    tertiary_female    DECIMAL(6,2),
    tertiary_male      DECIMAL(6,2),
    secondary_male     DECIMAL(6,2),
    secondary_female   DECIMAL(6,2),
    primary_female     DECIMAL(6,2),
    primary_male       DECIMAL(6,2),
    PRIMARY KEY (country, year)
);

-- Verify
SHOW TABLES;
