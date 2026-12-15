/* CTEs (Common Table Expressions)

first build a temporary result of real countries only with country_name, y2000,
and y2024 for the GDP indicator. Then, from that result, 
calculate % growth and return the top 10*/

WITH temp_table AS (
SELECT d.country_name,d.country_code,d.y2000,d.y2024
FROM wdi_data AS d
LEFT JOIN wdi_country AS c ON d.country_code=c.country_code
WHERE c.region IS NOT NULL AND d.y2000 IS NOT NULL AND d.y2024 IS NOT NULL 
AND d.indicator_code='NY.GDP.PCAP.PP.KD')

SELECT country_name, ROUND ((((y2024-y2000)/y2000)*100),0) AS growth_percent
FROM temp_table
ORDER BY growth_percent DESC
LIMIT 10;


