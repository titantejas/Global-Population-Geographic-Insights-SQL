# Run Order — MySQL Workbench

## 1. Prerequisites

1. Install MySQL Server 8.0 or newer.
2. Install MySQL Workbench 8.0.
3. Connect to the local MySQL Server using an account permitted to create schemas, tables, procedures and triggers.

No Python, pip packages, virtual environment, Node.js or VS Code project is required.

## 2. Import the World sample database

1. Obtain the MySQL World sample database from an authorized source or use the local `world.sql` file provided with your project materials.
2. In Workbench, choose **Server → Data Import**.
3. Select **Import from Self-Contained File** and choose `sql/world.sql` (if you have placed the local dump there).
4. Start the import, then refresh Schemas.
5. Confirm that schema `world` contains `country`, `city` and `countrylanguage`.

**Warning:** The supplied dump includes `DROP DATABASE IF EXISTS world` and recreates that schema. Back up any existing `world` database before importing if it contains data you need. Do not commit the dump to a public repository unless its redistribution terms permit it.

## 3. Execute Objectives 1–4

Open `sql/01_objectives_1_to_4_analysis.sql` and execute the complete script. Review the result grids for Tasks 1.1 through 4.4.

## 4. Create and test Objective 5 procedures

Execute `sql/02_stored_procedures.sql` in Workbench. Then run the following calls individually or together:

```sql
USE world;
CALL sp_countries_by_continent('Asia');
CALL sp_top5_cities_by_country('India');
CALL sp_official_language_count();
CALL sp_continent_population_summary('Asia');
```

## 5. Create and test Objective 6 audit trigger

Execute `sql/03_audit_table_and_trigger.sql`. It creates the audit table and trigger; the demonstration UPDATE statements are commented out intentionally.

Record the original Sydney population:

```sql
SELECT ID, Name, CountryCode, Population
FROM city
WHERE Name = 'Sydney' AND CountryCode = 'AUS';
```

Increase it by 1,000 and inspect the audit table:

```sql
UPDATE city
SET Population = Population + 1000
WHERE Name = 'Sydney' AND CountryCode = 'AUS';

SELECT *
FROM city_population_audit
WHERE city_name = 'Sydney'
ORDER BY audit_id DESC;
```

Restore the original population by subtracting 1,000, then inspect the audit history again:

```sql
UPDATE city
SET Population = Population - 1000
WHERE Name = 'Sydney' AND CountryCode = 'AUS';

SELECT audit_id, city_id, city_name, old_population, new_population,
       new_population - old_population AS Population_Change,
       changed_at, changed_by
FROM city_population_audit
ORDER BY changed_at DESC, audit_id DESC;
```

Both the increase and restoration should be recorded. Confirm the city population has returned to its starting value.

## 6. Final verification

```sql
USE world;
SHOW TABLES;
SHOW PROCEDURE STATUS WHERE Db = 'world';
SHOW TRIGGERS FROM world;
SELECT COUNT(*) AS country_count FROM country;
SELECT COUNT(*) AS city_count FROM city;
SELECT COUNT(*) AS country_language_count FROM countrylanguage;
SELECT COUNT(*) AS audit_rows FROM city_population_audit;
```

## Troubleshooting

- **Access denied:** use a MySQL account with the required CREATE privileges.
- **Routine/trigger syntax errors:** verify MySQL Server 8.0+ and execute the full SQL file in Workbench so `DELIMITER` commands are handled by the SQL editor.
- **Unknown database `world`:** import the World sample database and refresh Schemas.
- **Empty procedure result:** confirm the country or continent spelling against records in `country`.
- **Trigger not recording:** check `SHOW TRIGGERS FROM world` and verify the UPDATE changes `Population` to a different value.

## PDF objective mapping

| PDF objective | SQL deliverable |
|---|---|
| 1 — Explore country/city | Four queries in `01_objectives_1_to_4_analysis.sql` |
| 2 — Connect tables | Four JOIN queries in the same file |
| 3 — Population reports | Four aggregate queries in the same file |
| 4 — Advanced analysis | Four advanced queries in the same file |
| 5 — Automate reports | Four procedures in `02_stored_procedures.sql` |
| 6 — Track changes | Audit table, trigger, controlled test and history report in `03_audit_table_and_trigger.sql` |
