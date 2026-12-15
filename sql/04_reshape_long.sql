-- Reshape wdi_data from WIDE (one column per year) to LONG (one row per country + indicator + year).
-- Long format makes year filters, GROUP BY year and window functions like LAG() simple.

DROP TABLE IF EXISTS wdi_data_long;

CREATE TABLE wdi_data_long AS
SELECT d.country_code,
       d.indicator_code,
       yr AS year,
       (to_jsonb(d) ->> ('y' || yr))::NUMERIC AS value   -- look up column "y<year>" by name
FROM wdi_data AS d
CROSS JOIN generate_series(1960, 2025) AS yr            -- one row per year
WHERE d.indicator_code IN (
        'NY.GDP.PCAP.PP.KD',   -- GDP per capita, PPP (constant 2021 international $)
        'NY.GDP.MKTP.KD.ZG',   -- GDP growth (annual %)
        'FP.CPI.TOTL.ZG',      -- Inflation, consumer prices (annual %)
        'SL.UEM.TOTL.ZS',      -- Unemployment (% of labor force)
        'SP.POP.TOTL'          -- Population, total
      )
  AND to_jsonb(d) ->> ('y' || yr) IS NOT NULL;          -- drop missing values

-- Check: expect 60,311 rows
SELECT COUNT(*) FROM wdi_data_long;
