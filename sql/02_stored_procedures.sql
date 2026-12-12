USE world;

-- OBJECTIVE 5: Automate Regular Business Reports
-- Run this complete file in MySQL Workbench. DELIMITER is a Workbench client command.

DROP PROCEDURE IF EXISTS sp_countries_by_continent;
DROP PROCEDURE IF EXISTS sp_top5_cities_by_country;
DROP PROCEDURE IF EXISTS sp_official_language_count;
DROP PROCEDURE IF EXISTS sp_continent_population_summary;

DELIMITER $$

-- Task 5.1: List countries for a continent selected by the user.
CREATE PROCEDURE sp_countries_by_continent(IN p_continent VARCHAR(30))
BEGIN
    SELECT Code, Name AS Country, Continent, Population
    FROM country
    WHERE Continent = p_continent
    ORDER BY Population DESC, Name;
END$$

-- Task 5.2: Top 5 most populated cities for a selected country name.
CREATE PROCEDURE sp_top5_cities_by_country(IN p_country_name VARCHAR(52))
BEGIN
    SELECT co.Name AS Country, ci.Name AS City, ci.District, ci.Population
    FROM country AS co
    JOIN city AS ci ON ci.CountryCode = co.Code
    WHERE co.Name = p_country_name
    ORDER BY ci.Population DESC
    LIMIT 5;
END$$

-- Task 5.3: Count official languages recorded for every country.
CREATE PROCEDURE sp_official_language_count()
BEGIN
    SELECT co.Code, co.Name AS Country,
           COUNT(cl.Language) AS Official_Language_Count
    FROM country AS co
    LEFT JOIN countrylanguage AS cl
      ON cl.CountryCode = co.Code AND cl.IsOfficial = 'T'
    GROUP BY co.Code, co.Name
    ORDER BY co.Name;
END$$

-- Task 5.4: Population summary for a selected continent.
CREATE PROCEDURE sp_continent_population_summary(IN p_continent VARCHAR(30))
BEGIN
    SELECT Continent,
           COUNT(*) AS Total_Countries,
           SUM(Population) AS Total_Population,
           ROUND(AVG(Population), 0) AS Average_Population,
           MAX(Population) AS Highest_Country_Population,
           MIN(Population) AS Lowest_Country_Population
    FROM country
    WHERE Continent = p_continent
    GROUP BY Continent;
END$$

DELIMITER ;

-- Example calls (run individually after creating the procedures):
-- CALL sp_countries_by_continent('Asia');
-- CALL sp_top5_cities_by_country('India');
-- CALL sp_official_language_count();
-- CALL sp_continent_population_summary('Asia');
