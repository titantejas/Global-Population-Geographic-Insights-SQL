# Database Schema and Relationships

## Core World sample tables

| Table | Key fields used | Purpose |
|---|---|---|
| `country` | `Code` (primary key), `Capital` | Country name, continent, region and country population |
| `city` | `ID` (primary key), `CountryCode` (foreign key), `Population` | Cities, districts and city population |
| `countrylanguage` | `CountryCode`, `Language` | Languages recorded for each country, official flag and percentage |
| `city_population_audit` | `audit_id` (primary key), `city_id` | Historical city population changes added by this project |

## Relationship overview

```mermaid
erDiagram
    COUNTRY ||--o{ CITY : "Code = CountryCode"
    COUNTRY ||--o{ COUNTRYLANGUAGE : "Code = CountryCode"
    CITY ||--o{ CITY_POPULATION_AUDIT : "ID recorded as city_id"

    COUNTRY {
        char Code PK
        char Name
        char Continent
        int Population
        int Capital
    }
    CITY {
        int ID PK
        char Name
        char CountryCode FK
        char District
        int Population
    }
    COUNTRYLANGUAGE {
        char CountryCode
        char Language
        enum IsOfficial
        decimal Percentage
    }
    CITY_POPULATION_AUDIT {
        bigint audit_id PK
        int city_id
        varchar city_name
        int old_population
        int new_population
        timestamp changed_at
        varchar changed_by
    }
```

The `country.Capital` field references the corresponding city ID in the World sample database. `city.CountryCode` and `countrylanguage.CountryCode` associate cities and language records with their country.

The audit table is created by `03_audit_table_and_trigger.sql`. It records a city identifier and descriptive name along with the previous and updated population, timestamp and MySQL account reported by `CURRENT_USER()`.

## Trigger flow

```mermaid
flowchart TD
    A[UPDATE city] --> B{Population changed?}
    B -- No --> C[No audit row]
    B -- Yes --> D[AFTER UPDATE trigger]
    D --> E[Insert old and new population]
    E --> F[Store timestamp and MySQL user]
    F --> G[Audit history available for reporting]
```
