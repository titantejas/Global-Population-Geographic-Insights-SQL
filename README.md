# Sapphire IQ — Global Population & Geographic Insights Using SQL

A business-oriented SQL analytics project using the MySQL World sample database. The project explores countries, cities, continents, population distribution and languages, then automates recurring reports and tracks city-population changes.

> **Technology:** MySQL 8.0+ and MySQL Workbench. Python, VS Code, Node.js and a web application are not required.

## Project objectives

This repository implements the six objectives and 24 tasks in the supplied Sapphire IQ project brief:

| Objective | Scope | Deliverable |
|---|---|---|
| 1. Explore country and city information | Tasks 1.1–1.4 | Filtering, sorting and population queries |
| 2. Connect information from multiple tables | Tasks 2.1–2.4 | JOIN-based country, city and language reports |
| 3. Analyse population and prepare reports | Tasks 3.1–3.4 | COUNT, SUM, AVG, GROUP BY and HAVING |
| 4. Perform advanced data analysis | Tasks 4.1–4.4 | Threshold analysis, rankings and window functions |
| 5. Automate regular business reports | Tasks 5.1–5.4 | Four stored procedures |
| 6. Maintain and track changes in data | Tasks 6.1–6.4 | Audit table, trigger and change-history report |

## Repository structure

```text
SapphireIQ_SQL_Project/
├── sql/
│   ├── 01_objectives_1_to_4_analysis.sql
│   ├── 02_stored_procedures.sql
│   └── 03_audit_table_and_trigger.sql
├── docs/
│   ├── PROJECT_DOCUMENTATION.md
│   └── DATABASE_SCHEMA.md
├── screenshots/
│   ├── objective_01/
│   ├── objective_02/
│   ├── objective_03/
│   ├── objective_04/
│   ├── objective_05/
│   └── objective_06/
├── .gitignore
├── README.md
└── RUN_ORDER.md
```

The supplied `world.sql` dataset is intentionally not included in the public repository by default. Obtain the MySQL World sample database from an authorized source, or use the local copy supplied to you, and place it at `sql/world.sql` for local setup. Do not publish a dataset dump unless its redistribution terms permit it.

## Requirements

- MySQL Server 8.0 or newer.
- MySQL Workbench 8.0 (recommended SQL client).
- A MySQL account with permission to create a database, tables, stored procedures and triggers.

## Setup and execution

1. Install and start MySQL Server; connect using MySQL Workbench.
2. Import the MySQL World sample database into a schema named `world`. Follow the import instructions in [`RUN_ORDER.md`](RUN_ORDER.md).
3. Execute `sql/01_objectives_1_to_4_analysis.sql` to run the 16 analysis tasks.
4. Execute `sql/02_stored_procedures.sql` to create the four stored procedures, then run the sample `CALL` statements in `RUN_ORDER.md`.
5. Execute `sql/03_audit_table_and_trigger.sql` to create the audit table and trigger. Follow the controlled test and restoration steps in `RUN_ORDER.md`.

**Important:** The supplied database dump may drop and recreate a database named `world`. Back up any existing database with that name before importing. The audit demonstration updates a sample city; restore the population after the test as described in the run guide.

## SQL concepts demonstrated

`SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `INNER JOIN`, `LEFT JOIN`, aggregate functions, `GROUP BY`, `HAVING`, common table expressions, window functions (`DENSE_RANK`, `AVG`/`SUM` with `OVER`), stored procedures, triggers and audit logging.

## Validation status

The project owner reports that all six objectives have been executed and validated in MySQL Workbench, including all four stored procedures and the population-audit trigger test. The repository contains no fabricated result screenshots; add your own Workbench screenshots to the matching folders after capturing them.

## Evidence screenshots

Add clear screenshots showing both the SQL statement and its result grid. Suggested filenames:

- `screenshots/objective_01/country_city_queries.png`
- `screenshots/objective_02/join_reports.png`
- `screenshots/objective_03/continent_population_reports.png`
- `screenshots/objective_04/advanced_analysis.png`
- `screenshots/objective_05/stored_procedure_results.png`
- `screenshots/objective_06/audit_trigger_history.png`

## Documentation

- [Project documentation](docs/PROJECT_DOCUMENTATION.md)
- [Database schema and relationships](docs/DATABASE_SCHEMA.md)
- [Execution guide](RUN_ORDER.md)

## Limitations and interpretation notes

- Task 1.2 says “first 10 countries” without specifying a sort order. The supplied SQL interprets this as the first ten alphabetically by country name.
- Continent population summaries use `country.Population`, while city population is used for city-level queries and the audit trigger.
- Task 2.3 produces country-city-language combinations. A country with multiple cities and languages can therefore appear on multiple rows.
- Task 4.2 uses `DENSE_RANK`; ties at rank five can produce more than five rows for a continent.
- The trigger writes an audit row only when the city's population value changes.

## Author / project attribution

**Company context:** Sapphire IQ  
**Project:** Global Population & Geographic Insights Using SQL  
**Role context:** SQL Analyst / Data Analyst / Business Analyst / AI-ML Team Support

Add your own name, GitHub profile and contact details before publishing if you want them displayed in the repository.


## Project summary

A MySQL 8 analytics project exploring country, city, population and language data through joins, aggregations, window functions, stored procedures and audit reporting.
