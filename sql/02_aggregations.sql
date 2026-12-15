/* AGGREGATIONS*/

/*How many real countries are in each region? 
Using wdi_country, show each region and its number of countries, 
sorted from most to fewest.*/

SELECT region, COUNT(*) AS countries_in_region
FROM wdi_country
WHERE region IS NOT NULL
GROUP BY region
ORDER BY countries_in_region DESC;

/*How complete is the 2024 GDP per capita (PPP) data?
For indicator NY.GDP.PCAP.PP.KD in wdi_data, return one row with:
total rows
how many have a 2024 value
how many are missing 2024
the average, minimum, and maximum 2024 value*/

SELECT COUNT(*) AS total_rows, COUNT(y2024) AS values_2024,
COUNT(*)-COUNT(y2024) AS missing_2024, ROUND(AVG(y2024),2) AS average_2024,
ROUND(MIN(y2024),2) AS minimum_2024,ROUND(MAX(y2024),2) AS maximum_2024
FROM wdi_data
WHERE indicator_code='NY.GDP.PCAP.PP.KD';
