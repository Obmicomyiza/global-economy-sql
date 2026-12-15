SELECT COUNT(*)
FROM wdi_series;

--Filtering
/* write a query that lists the rows in wdi_country that are groups, 
not countries. Show country_code, short_name, and region*/

SELECT country_code, short_name, region
FROM wdi_country
WHERE region IS NULL;

/*search wdi_series for every indicator whose name mentions "GDP per capita". 
Show series_code and indicator_name*/

SELECT series_code, indicator_name
FROM wdi_series
WHERE indicator_name ILIKE '%GDP per capita%';

/*Show GDP per capita (PPP, constant) for the United States, China, India, 
Nigeria, and Brazil in 2000 and 2024.  Show country_name, y2000, and y2024*/

SELECT country_name, y2000, y2024
FROM wdi_data
WHERE country_code IN ('USA','CHN','IND','NGA','BRA') 
AND indicator_code='NY.GDP.PCAP.PP.KD';

/*Which of these 5 economies grew living standards the most from 2000 to 2024?
Add a column showing how many times larger 2024 is than 2000,
give it a readable name, and sort from biggest to smallest.*/

SELECT country_name,
       ROUND(y2024 - y2000, 0)              AS abs_change_usd,
       ROUND(y2024 / y2000, 2)              AS growth_multiple,
       ROUND((y2024 - y2000) / y2000 * 100, 1) AS pct_growth
FROM wdi_data
WHERE country_code IN ('USA', 'CHN', 'IND', 'NGA', 'BRA')
  AND indicator_code = 'NY.GDP.PCAP.PP.KD'
ORDER BY growth_multiple DESC;



