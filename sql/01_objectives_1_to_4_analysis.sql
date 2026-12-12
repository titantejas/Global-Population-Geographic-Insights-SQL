NameUSE world;

-- =============================================================
-- SAPPHIRE IQ: GLOBAL POPULATION & GEOGRAPHIC INSIGHTS USING SQL
-- Objectives 1-4 | MySQL 8.0
-- =============================================================

-- OBJECTIVE 1: Explore Country and City Information

-- Task 1.1: Display all countries.
SELECT Code, Name, Continent, Region, Population
FROM country
ORDER BY Name;

-- Task 1.2: First 10 countries alphabetically, with population.
SELECT Name AS Country, Population
FROM country
ORDER BY Name
LIMIT 10;

-- Task 1.3: Countries in Asia, Europe and Africa.
SELECT Name AS Country, Continent, Population
FROM country
WHERE Continent IN ('Asia', 'Europe', 'Africa')
ORDER BY Continent, Name;

-- Task 1.4: Cities with population greater than 5 million, highest first.
SELECT ci.Name AS City, co.Name AS Country, ci.Population
FROM city AS ci
JOIN country AS co ON co.Code = ci.CountryCode
WHERE ci.Population > 5000000
ORDER BY ci.Population DESC;

-- OBJECTIVE 2: Connect Information from Multiple Tables

-- Task 2.1: Each city with its country.
SELECT ci.Name AS City, co.Name AS Country, ci.District, ci.Population
FROM city AS ci
JOIN country AS co ON co.Code = ci.CountryCode
ORDER BY co.Name, ci.Name;

-- Task 2.2: Each country with its capital city.
SELECT co.Name AS Country, ci.Name AS Capital_City
FROM country AS co
LEFT JOIN city AS ci ON ci.ID = co.Capital
ORDER BY co.Name;

-- Task 2.3: Country, city and language report.
-- A country may have several cities and several languages; rows represent combinations.
SELECT co.Name AS Country, ci.Name AS City,
       cl.Language, cl.IsOfficial, cl.Percentage
FROM country AS co
LEFT JOIN city AS ci ON ci.CountryCode = co.Code
LEFT JOIN countrylanguage AS cl ON cl.CountryCode = co.Code
ORDER BY co.Name, ci.Name, cl.Language;

-- Task 2.4: Countries with no matching city records.
SELECT co.Code, co.Name AS Country, co.Continent
FROM country AS co
LEFT JOIN city AS ci ON ci.CountryCode = co.Code
WHERE ci.ID IS NULL
ORDER BY co.Name;

-- OBJECTIVE 3: Analyse Population and Prepare Reports

-- Task 3.1: Number of countries in each continent.
SELECT Continent, COUNT(*) AS Total_Countries
FROM country
GROUP BY Continent
ORDER BY Total_Countries DESC;

-- Task 3.2: Total country population in each continent.
SELECT Continent, SUM(Population) AS Total_Population
FROM country
GROUP BY Continent
ORDER BY Total_Population DESC;

-- Task 3.3: Average country population in each continent.
SELECT Continent, ROUND(AVG(Population), 0) AS Average_Country_Population
FROM country
GROUP BY Continent
ORDER BY Average_Country_Population DESC;

-- Task 3.4: Continents with total country population greater than 500 million.
SELECT Continent, SUM(Population) AS Total_Population
FROM country
GROUP BY Continent
HAVING SUM(Population) > 500000000
ORDER BY Total_Population DESC;

-- OBJECTIVE 4: Perform Advanced Data Analysis

-- Task 4.1: Countries with population greater than 100 million.
SELECT Name AS Country, Continent, Population
FROM country
WHERE Population > 100000000
ORDER BY Population DESC;

-- Task 4.2: Top 5 most populated countries within each continent (MySQL 8 window function).
WITH ranked_countries AS (
    SELECT Name AS Country, Continent, Population,
           DENSE_RANK() OVER (PARTITION BY Continent ORDER BY Population DESC) AS Population_Rank
    FROM country
)
SELECT Continent, Country, Population, Population_Rank
FROM ranked_countries
WHERE Population_Rank <= 5
ORDER BY Continent, Population_Rank, Country;

-- Task 4.3: Each country's percentage contribution to its continent's population.
SELECT Name AS Country, Continent, Population,
       ROUND(100.0 * Population / NULLIF(SUM(Population) OVER (PARTITION BY Continent), 0), 2)
           AS Continent_Population_Percentage
FROM country
ORDER BY Continent, Population DESC;

-- Task 4.4: Countries above their own continent's average population.
WITH continent_averages AS (
    SELECT Continent, AVG(Population) AS Average_Population
    FROM country
    GROUP BY Continent
)
SELECT co.Name AS Country, co.Continent, co.Population,
       ROUND(ca.Average_Population, 0) AS Continent_Average_Population
FROM country AS co
JOIN continent_averages AS ca ON ca.Continent = co.Continent
WHERE co.Population > ca.Average_Population
ORDER BY co.Continent, co.Population DESC;
