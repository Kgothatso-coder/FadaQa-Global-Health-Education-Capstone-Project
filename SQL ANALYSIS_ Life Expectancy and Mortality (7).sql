SELECT *
FROM clean_country_data; --CREATING TABLE
--GLOBAL HEALTH AND WELL-BEING ANALYSIS
-- No of Countries
SELECT COUNT(*) 
FROM clean_country_data
SELECT country,
       life_expectancy
FROM clean_country_data;
--CHECKING FOR MISSING VALUES 
SELECT COUNT(*) AS missing_life_expectancy
FROM clean_country_data
WHERE life_expectancy IS NULL;
SELECT COUNT(*) AS missing_infant_mortality
FROM clean_country_data
WHERE infant_mortality IS NULL;
SELECT COUNT(*) AS missing_maternal_mortality
FROM clean_country_data
WHERE maternal_mortality IS NULL;
--SUM OF MISSING VALUES
SELECT 
    COUNT(*) AS total_countries,
    SUM(CASE WHEN life_expectancy IS NULL
        THEN 1 ELSE 0
        END) AS missing_life_expectancy,
    SUM(CASE WHEN infant_mortality IS NULL
        THEN 1 ELSE 0
        END) AS missing_infant_mortality,
    SUM(CASE WHEN maternal_mortali IS NULL
        THEN 1 ELSE 0
        END) AS missing_maternal_mortality
FROM clean_country_data;
SELECT country,
       life_expectancy
FROM clean_country_data 
WHERE life_expectancy IS NULL; --COUNTRIES MISSING LIFE EXPECTANCY
SELECT country,
       infant_mortality
FROM clean_country_data
WHERE infant_mortality IS NULL; -- COUNTRIES MISSING INFANT MORTALITY
SELECT country,
       maternal_mortali
FROM clean_country_data
WHERE maternal_mortali IS NULL; --COUNTRIES MISSING MATERNAL MORTALITY
SELECT AVG(life_expectancy) as average_life_expectancy --AVERAGE LIFE EXPECTANCY
FROM clean_country_data;
SELECT AVG(infant_mortality) AS average_infant_mortality --AVERAGE INFANT MORTALITY
FROM clean_country_data;
SELECT AVG(maternal_mortali) AS average_maternal_mortality --AVERAGE MATERNAL MORTALITY
FROM clean_country_data;
--FINDING THE HIGHEST LIFE EXPECTANCY
SELECT country,
       life_expectancy
FROM clean_country_data
ORDER BY life_expectancy DESC
LIMIT 1;
--FINDING THE LOWEST LIFE EXPECTANCY
SELECT country,
       life_expectancy
FROM clean_country_data
WHERE life_expectancy IS NOT NULL
ORDER BY life_expectancy ASC 
LIMIT 1;
--COUNTRY WITH HIGHEST INFANT MORTALITY RATE
SELECT country,
       infant_mortality
FROM clean_country_data
ORDER BY infant_mortality DESC
LIMIT 1;
--COUNTRY_WITH LOWEST INFANT MORTALITY RATE 
SELECT country,
       infant_mortality
FROM clean_country_data
WHERE infant_mortality IS NOT NULL
ORDER BY infant_mortality ASC
LIMIT 1;
--COUNTRY_WITH_HIGHEST_MATERNAL_MORTALITY
SELECT country,
       maternal_mortali
FROM clean_country_data
ORDER BY maternal_mortali DESC
LIMIT 1;
--COUNTRY_WITH_LOWEST_MATERNAL_MORTALITY
SELECT country,
       maternal_mortali
FROM clean_country_data
WHERE maternal_mortali IS NOT NULL
ORDER BY maternal_mortali
LIMIT 1;
--RELATIONSHIP_BETWEEN_LIFE_EXPECTANCY_AND_INFANT_MORTALITY_ACROSS_COUNTRIES 
SELECT country,
       infant_mortality,
       life_expectancy
FROM clean_country_data
WHERE life_expectancy IS NOT NULL
AND infant_mortality IS NOT NULL
ORDER BY infant_mortality DESC;
--What association is observed between physicians per thousand and life expectancy?
SELECT country,
       physicians_per_1,
       life_expectancy
FROM clean_country_data
WHERE physicians_per_1 IS NOT NULL 
AND life_expectancy IS NOT NULL;
SELECT 
      CASE WHEN physicians_per_1 < (
                SELECT AVG(physicians_per_1)
                FROM clean_country_data
                WHERE physicians_per_1 IS NOT NULL)
           THEN 'Below Average'
           ELSE 'Average or Above'
      END AS physician_category,
      Count(*) as number_of_countries,
      AVG(physicians_per_1) AS average_physicians,
      AVG(life_expectancy) AS average_life_expectancy
FROM clean_country_data
WHERE physicians_per_1 IS NOT NULL
AND life_expectancy IS NOT NULL
GROUP BY physician_category;
--How does out-of-pocket health expenditure vary across countries? 
SELECT country,
       out_of_pocket_he
FROM clean_country_data
WHERE out_of_pocket_he IS NOT NULL
ORDER BY out_of_pocket_he DESC;
--EDUCATION AND HUMAN DDEVELOPMENT ANALYSIS
--Which countries have the highest primary and tertiary gross enrolment ratios? 
SELECT country,
       primary_enrol_pc
FROM clean_country_data
WHERE primary_enrol_pc IS NOT NULL
ORDER BY primary_enrol_pc DESC;
SELECT country,
       tertiary_enrol_p
FROM clean_country_data
WHERE tertiary_enrol_p IS NOT NULL 
ORDER BY tertiary_enrol_p DESC;
--How do primary and tertiary enrolment compare? 
SELECT country,
       primary_enrol_pc,
       tertiary_enrol_p,
       enrol_gap
FROM  clean_country_data
WHERE primary_enrol_pc IS NOT NULL
AND tertiary_enrol_p IS NOT NULL 
ORDER BY enrol_gap DESC;
--Are there countries with high primary enrolment but relatively low tertiary enrolment? 
--High primary enrolment - 100% or above 
--Relatively low tertiary enrolment - below 30%
SELECT country,
       primary_enrol_pc,
       tertiary_enrol_p,
       enrol_gap
FROM clean_country_data
WHERE primary_enrol_pc >= 100
AND tertiary_enrol_p < 30
ORDER BY enrol_gap DESC;
--What patterns are observed between education indicators and selected other indicators?
SELECT
     CASE WHEN gdp_per_capita < (
               SELECT AVG(gdp_per_capita)
               FROM clean_country_data
               WHERE gdp_per_capita IS NOT NULL
          )
          THEN 'Below average GDP per capital'
          ELSE 'Average or above GDP per capital'
     END AS economic_category,
     
     AVG(primary_enrol_pc) AS average_primary_enrolment,
     AVG(tertiary_enrol_p) AS average_tertiary_enrolment
FROM clean_country_data
WHERE gdp_per_capita IS NOT NULL 
AND primary_enrol_pc IS NOT NULL 
AND tertiary_enrol_p IS NOT NULL 
GROUP BY economic_category;
SELECT
     CASE WHEN life_expectancy < (
               SELECT AVG(life_expectancy)
               FROM clean_country_data
               WHERE life_expectancy IS NOT NULL
          )
          THEN 'Below average life expectancy'
          ELSE 'Average or above life expectancy'
      END AS life_category,
      
      AVG(primary_enrol_pc) AS average_primary_enrolment,
      AVG(tertiary_enrol_p) AS average_tertiary_enrolment
FROM clean_country_data
WHERE life_expectancy IS NOT NULL
AND primary_enrol_pc IS NOT NULL
AND tertiary_enrol_p IS NOT NULL
GROUP BY life_category;
