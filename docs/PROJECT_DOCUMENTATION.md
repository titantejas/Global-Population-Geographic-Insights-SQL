# Project Documentation

## 1. Project overview

**Title:** Global Population & Geographic Insights Using SQL  
**Company context:** Sapphire IQ  
**Database:** MySQL World sample database  
**Project category:** Business-oriented SQL analytics  
**Role context:** SQL Analyst / Data Analyst / Business Analyst / AI-ML Team Support

The project analyses information about countries, cities, continents, population and languages. SQL is used to retrieve and combine records, summarize population data, compare countries, automate repeatable reports and maintain a history of city-population changes.

## 2. Problem statement

Management needs structured information to understand population distribution across countries and continents, identify highly populated cities and countries, and review language information. Reusable reports reduce repeated manual query writing. An audit history is also needed to track changes to city population values.

## 3. Objectives

1. Explore country and city information.
2. Connect information from multiple tables.
3. Analyse population and prepare reports.
4. Perform advanced data analysis.
5. Automate regular business reports.
6. Maintain and track changes in data.

## 4. Tools and requirements

- MySQL Server 8.0 or newer.
- MySQL Workbench 8.0 recommended.
- MySQL World sample database.

This is a database/SQL project. A Python application, web server or VS Code workspace is not required by the project brief.

## 5. Database overview

The sample database contains three principal tables used by this project:

- `country`: country identity, continent, region, population and capital reference.
- `city`: city identity, country code, district and city population.
- `countrylanguage`: language, official-language flag and percentage by country.

Objective 6 adds `city_population_audit` to store population changes made to city records.

See [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md) for the relationship overview.

## 6. Implementation by objective

### Objective 1 — Explore country and city information

- Task 1.1: display country information.
- Task 1.2: retrieve the first ten countries alphabetically with population.
- Task 1.3: filter countries in Asia, Europe and Africa.
- Task 1.4: list cities with population greater than five million in descending population order.

### Objective 2 — Connect information from multiple tables

- Task 2.1: join cities to their countries.
- Task 2.2: connect each country to its capital city using the capital ID.
- Task 2.3: combine country, city and language information.
- Task 2.4: identify countries with no matching city row using a LEFT JOIN and NULL filter.

### Objective 3 — Analyse population and prepare reports

- Task 3.1: count countries by continent.
- Task 3.2: calculate total country population by continent.
- Task 3.3: calculate average country population by continent.
- Task 3.4: filter continents whose total population exceeds 500 million.

### Objective 4 — Perform advanced data analysis

- Task 4.1: identify countries with population greater than 100 million.
- Task 4.2: rank countries within each continent using `DENSE_RANK()`.
- Task 4.3: calculate each country's percentage contribution to its continent's population.
- Task 4.4: compare each country with its continent's average population.

### Objective 5 — Automate regular business reports

Four stored procedures are created in `02_stored_procedures.sql`:

| Procedure | Purpose | Example |
|---|---|---|
| `sp_countries_by_continent` | Countries for a selected continent | `CALL sp_countries_by_continent('Asia');` |
| `sp_top5_cities_by_country` | Five most populated cities for a selected country | `CALL sp_top5_cities_by_country('India');` |
| `sp_official_language_count` | Official language count for each country | `CALL sp_official_language_count();` |
| `sp_continent_population_summary` | Population summary for a selected continent | `CALL sp_continent_population_summary('Asia');` |

### Objective 6 — Maintain and track changes in data

The `city_population_audit` table stores city ID, city name, old population, new population, timestamp and MySQL user. The `trg_city_population_audit` AFTER UPDATE trigger inserts a history row when `OLD.Population` differs from `NEW.Population`.

For a controlled test, increase Sydney's population by 1,000, query the audit table, then subtract 1,000 to restore the original value. Both changes should appear in the audit history.

## 7. Validation and evidence

The project owner reports successful execution and validation of all six objectives, including the four stored procedures and the audit-trigger demonstration. Add screenshots captured from your own MySQL Workbench session to the `screenshots/` folders. Each screenshot should show the query and corresponding result grid where practical.

## 8. Business value

The SQL outputs can support management questions such as:

- Which countries and cities have the largest populations?
- How is population distributed across continents?
- Which countries contribute the largest share of their continent's population?
- Which countries are above their continent's average population?
- Which languages are recorded as official in each country?
- How have city population values changed in the database?

## 9. Limitations and assumptions

- The supplied World sample database is a reference dataset, not a live population feed. Its values should not be presented as current real-world population estimates.
- Task 1.2 does not define the meaning of “first”; the implementation uses alphabetical country-name order.
- Country-level population is used for continent aggregations. City-level population is used for city comparisons and audit logging.
- The country-city-language join can return multiple combinations for countries with multiple cities and languages.
- `DENSE_RANK()` preserves ties, so a continent can have more than five rows where countries tie at the fifth rank.
- The audit trigger records changes to the population column, not every possible city-column update.

## 10. Conclusion

The project demonstrates relational querying, joins, aggregation, advanced SQL analysis, stored-procedure automation and trigger-based audit logging using the MySQL World sample database. It provides a practical foundation for SQL reporting and data-analysis work.

## 11. Future enhancements

- Build a dashboard in a BI tool such as Power BI using validated SQL views or query outputs.
- Add scheduled database backups and controlled report exports.
- Add indexes or query-plan analysis for larger datasets.
- Extend audit logging to additional fields if the business requirement expands.
- Add automated SQL test scripts and repeatable deployment/migration scripts.
