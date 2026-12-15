/*JOINS*/

/*for each income_group, show the number of countries with 2024 data 
and the average 2024 GDP per capita (rounded), sorted highest to lowest.*/

SELECT wdi_country.income_group,count(*) AS n2024data_available, 
ROUND(AVG(wdi_data.y2024),0) AS avg_y2024gdp
FROM wdi_country
JOIN wdi_data ON wdi_country.country_code=wdi_data.country_code
WHERE wdi_data.y2024 IS NOT NULL AND wdi_country.region IS NOT NULL
AND wdi_data.indicator_code LIKE '%NY.GDP.PCAP.PP.KD%'
GROUP BY wdi_country.income_group
ORDER BY Avg_y2024gdp DESC;

/*Remember the mystery: wdi_data has 266 codes but wdi_country has only 265. 
Find the code that exists in wdi_data but has no match in wdi_country.*/

SELECT DISTINCT d.country_code, d.country_name
FROM wdi_data AS d
LEFT JOIN wdi_country AS c ON d.country_code=c.country_code
WHERE c.country_code IS NULL;

