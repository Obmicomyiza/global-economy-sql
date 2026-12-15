/* WINDOW FUNCTIONS
Who are the top 3 fastest-growing countries in each region?
*/

WITH country_gdp AS (
    SELECT d.country_name, d.y2000, d.y2024,c.region,
	ROUND((d.y2024 - d.y2000) / d.y2000 * 100, 0) AS growth_pct
    FROM wdi_data AS d
    JOIN wdi_country AS c
      ON c.country_code = d.country_code
    WHERE d.indicator_code = 'NY.GDP.PCAP.PP.KD'
      AND c.region IS NOT NULL
      AND d.y2000 IS NOT NULL
      AND d.y2024 IS NOT NULL
),
ranked AS (
SELECT country_name,region,growth_pct, RANK() OVER(PARTITION BY region
ORDER BY growth_pct DESC) AS region_rank
FROM country_GDP)

SELECT region,region_rank, country_name, growth_pct
FROM ranked
WHERE region_rank<=3
ORDER BY region, region_rank;
