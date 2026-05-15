# Global Education Gaps — SQL & Tableau Portfolio Project

A data pipeline analyzing global education inequality across three dimensions: **access** (out-of-school children), **quality** (learning-adjusted years), and **gender parity**. Built with **MySQL** (data modeling, CTEs, views) and visualized in **Tableau Public**.

## 🔗 Live Dashboard

**[View the interactive dashboard on Tableau Public →](https://public.tableau.com/app/profile/dorena.estrada/viz/Book1_17788782668350/Dashboard1)**

![Dashboard preview — Global Education Gaps: Where the World Stands](docs/dashboard_preview.png)

---

## Project at a Glance

| | |
|---|---|
| **Goal** | Build an end-to-end SQL→Visualization pipeline that surfaces inequality patterns in global education data. |
| **Data source** | [Our World in Data — Education datasets](https://ourworldindata.org/education) (derived from World Bank, UIS-UNESCO, and other sources). |
| **Database engine** | MySQL 8 |
| **Visualization** | Tableau Public |
| **Status** | Complete — first iteration |

---

## Key Findings

- **178 million** children are out of school worldwide (latest available data per country)
- **India alone accounts for 34%** of that figure — though its last reported year is 2013
- **6 of the top 10** countries with most out-of-school children are in Sub-Saharan Africa
- **Average learning-adjusted years globally: 7.9** — meaning even children who attend school often receive far less than expected
- **Gender parity reached** in primary education for **137 of 181** reporting countries (GPI between 0.97 and 1.03)
- A clear **negative correlation** exists between access and quality: countries with more out-of-school children also tend to deliver fewer learning-adjusted years to those who do attend

---

## Data Pipeline

```
┌──────────────────────┐     ┌─────────────────┐     ┌──────────────────┐
│ 4 CSVs (Our World    │ ──► │ MySQL 8         │ ──► │ Tableau Public   │
│ in Data education    │     │ - 4 base tables │     │ - Dashboard with │
│ datasets)            │     │ - 6 views       │     │   4 KPIs + 3     │
└──────────────────────┘     │ - CTE pipelines │     │   charts         │
                             └─────────────────┘     └──────────────────┘
```

---

## Repository Structure

```
global-education-sql/
├── README.md
├── 01_setup_database.sql       # Creates database + 4 base tables
├── views/
│   ├── 01_v_entity_classification.sql   # Cleans country vs region vs income group
│   ├── 02_v_out_of_school_latest.sql    # Latest out-of-school per country
│   ├── 03_v_out_of_school_2018.sql      # Same-year comparable view (2018)
│   ├── 04_v_gender_gap_latest.sql       # Gender Parity Index per education level
│   ├── 05_v_learning_quality.sql        # Learning-adjusted years (LAYS)
│   └── 06_v_country_summary.sql         # MASTER view → connects to Tableau
├── data/                                # Cleaned CSVs ready to import
└── docs/
    └── dashboard_preview.png
```

---

## How to Reproduce

1. Clone the repo and start a MySQL 8 server.
2. Run `01_setup_database.sql` to create the database and base tables.
3. Import the 4 CSVs from `/data` into their matching tables (DBeaver → Import Data, or any MySQL client).
4. Run the view scripts in `/views` **in numerical order** (01 → 06). The classification view must exist before the latest-snapshot views can reference it.
5. Export `v_country_summary` as CSV and load it into Tableau, or connect Tableau Desktop directly via MySQL driver.

---

## SQL Techniques Used

- **CTEs** for multi-step pipelines (`WITH ... AS`)
- **Views** for reusable analytics layers (6 of them, each documented)
- **LEFT JOIN** for honest handling of missing data — countries appear even when an indicator is unavailable
- **Subqueries** (`WHERE country NOT IN (...)`) for data quality investigation
- **CASE WHEN** for entity classification
- **Aggregations** (`MAX`, `AVG`, `SUM`) with `GROUP BY`
- **`COUNTD(IF ... END)`** pattern for conditional counts (used in Tableau)

---

## Data Quality Notes

This project consciously **does not** hide messy data:

- **Mixed entities**: source data combines real countries with regional and income-group aggregates. View `v_entity_classification` separates these so downstream queries don't double-count.
- **Misaligned reporting years**: each indicator uses each country's most recent available year. Year columns are exposed in the master view so users can filter or annotate accordingly.
- **India's missing recent data**: India is the largest contributor to out-of-school numbers globally but has no reported data after 2013. Any current global comparison should mention this explicitly.

These caveats are common in real public-sector and humanitarian datasets. Documenting them is part of the analysis, not a footnote.

---

## About

Built as a portfolio piece in the context of a planned career transition into data analytics for humanitarian and public-sector work. Comments, suggestions, and pull requests welcome.

## License

MIT
