SELECT * FROM covid_db.covid19_ascii;

SELECT
COUNT(*) AS TotalRows,
SUM(age IS NULL OR age = '') AS MissingAge,
SUM(gender IS NULL OR gender = '' OR gender = 'NA') AS MissingGender,
SUM(death IS NULL OR death = '' OR death = 'NA') AS MissingDeath,
SUM(recovered IS NULL OR recovered = '' OR recovered = 'NA') AS MissingRecovered
FROM covid_db.covid19_ascii;

UPDATE covid_db.covid19_ascii
SET
gender = NULLIF(gender, 'NA'),
death = NULLIF(death, 'NA'),
recovered = NULLIF(recovered, 'NA'),
location = NULLIF(location, 'NA'),
country = NULLIF(country, 'NA'),
summary = NULLIF(summary, 'NA'),
symptom = NULLIF(symptom, 'NA'),
`source` = NULLIF(`source`, 'NA');