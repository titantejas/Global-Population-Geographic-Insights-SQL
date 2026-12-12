USE world;

-- OBJECTIVE 6: Maintain and Track Changes in Data

-- Task 6.1: Separate audit table for city population changes.
CREATE TABLE IF NOT EXISTS city_population_audit (
    audit_id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    city_id INT NOT NULL,
    city_name VARCHAR(35) NOT NULL,
    old_population INT NOT NULL,
    new_population INT NOT NULL,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(288) NOT NULL
) ENGINE=InnoDB;

-- Task 6.2: Record old/new values automatically whenever population changes.
DROP TRIGGER IF EXISTS trg_city_population_audit;

DELIMITER $$
CREATE TRIGGER trg_city_population_audit
AFTER UPDATE ON city
FOR EACH ROW
BEGIN
    IF OLD.Population <> NEW.Population THEN
        INSERT INTO city_population_audit
            (city_id, city_name, old_population, new_population, changed_at, changed_by)
        VALUES
            (OLD.ID, OLD.Name, OLD.Population, NEW.Population, CURRENT_TIMESTAMP, CURRENT_USER());
    END IF;
END$$
DELIMITER ;

-- Task 6.3: Demonstration update. This example increases Sydney by 1,000,
-- then restores its original population. Both changes are recorded by the trigger.
-- Run only when you are ready to modify the sample data.
-- UPDATE city SET Population = Population + 1000 WHERE Name = 'Sydney' AND CountryCode = 'AUS';
-- UPDATE city SET Population = Population - 1000 WHERE Name = 'Sydney' AND CountryCode = 'AUS';
-- SELECT * FROM city_population_audit WHERE city_name = 'Sydney' ORDER BY audit_id DESC;

-- Task 6.4: Complete history of city population changes.
SELECT audit_id, city_id, city_name, old_population, new_population,
       (new_population - old_population) AS Population_Change,
       changed_at, changed_by
FROM city_population_audit
ORDER BY changed_at DESC, audit_id DESC;
