/*For GDP per capita (PPP, NY.GDP.PCAP.PP.KD) and real countries only, 
turn the columns y2022, y2023, and y2024 into long format with columns country_code,
year,and value. Skip rows where the value is missing*/

WITH gdp AS (
    SELECT d.country_code, d.y2022, d.y2023, d.y2024
    FROM wdi_data AS d
    JOIN wdi_country AS c
      ON c.country_code = d.country_code
    WHERE d.indicator_code = 'NY.GDP.PCAP.PP.KD'
      AND c.region IS NOT NULL
	  )
SELECT country_code, 2022 AS year, y2022 AS value
FROM gdp
WHERE y2022 IS NOT NULL

UNION ALL

SELECT country_code, 2023 AS year, y2023 AS value
FROM gdp
WHERE y2023 IS NOT NULL

UNION ALL

SELECT country_code, 2024 AS year, y2024 AS value
FROM gdp
WHERE y2024 IS NOT NULL

ORDER BY country_code, year;

/* Instead of writing select for every year we can also generate all 66 years*/

CREATE TABLE wdi_data_long AS 
SELECT d.country_code,d.indicator_code,
		yr AS year,(to_jsonb(d)->>('y'||yr))::NUMERIC AS value
FROM wdi_data AS d
CROSS JOIN generate_series(1960, 2025) AS yr
WHERE d.indicator_code IN(
		'NY.GDP.PCAP.PP.KD',
		'NY.GDP.MKTP.KD.ZG',
		'FP.CPI.TOTL.ZG',
		'SL.UEM.TOTL.ZS',
		'SP.POP.TOTL'
		)
AND to_jsonb(d) ->> ('y' || yr) IS NOT NULL;

/*Show the USA's inflation rate by year from 2015 to 2025. 
Return year and value (rounded to 2 decimals), oldest year first*/

SELECT country_code,year,ROUND (value,2) AS inflation_pct
FROM wdi_data_long
WHERE year BETWEEN 2015 AND 2025 AND country_code='USA'
					AND Indicator_code='FP.CPI.TOTL.ZG'
ORDER BY year ASC;

/*How much did US GDP per capita (PPP) change each year from 2015 to 2024? 
For each year, show the value, the previous year's value, and the % change*/

WITH us_gdp AS (
    SELECT year,
           value,
           LAG(value) OVER (ORDER BY year) AS prev_value
    FROM wdi_data_long
    WHERE country_code = 'USA'
      AND indicator_code = 'NY.GDP.PCAP.PP.KD'
)
SELECT year,
       ROUND(value, 0)                                   AS gdp_pc,
       ROUND(prev_value, 0)                              AS prev_gdp_pc,
       ROUND((value - prev_value) / prev_value * 100, 2) AS yoy_change_pct
FROM us_gdp
WHERE year BETWEEN 2015 AND 2024
ORDER BY year;
