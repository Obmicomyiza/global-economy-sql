-- Load the World Bank WDI CSV files into the raw tables (PostgreSQL 16).
-- Run these in psql (e.g. double-click the database in Postgres.app), NOT in pgAdmin:
-- \copy is a psql command that reads files from your own computer.
-- Change the paths to wherever you unzipped WDI_CSV.zip.

\copy wdi_country FROM 'WDI_CSV/WDICountry.csv' WITH (FORMAT csv, HEADER true)
\copy wdi_series  FROM 'WDI_CSV/WDISeries.csv'  WITH (FORMAT csv, HEADER true)
\copy wdi_data    FROM 'WDI_CSV/WDICSV.csv'     WITH (FORMAT csv, HEADER true)

-- Expected row counts (Nov 2026 release): wdi_country 265, wdi_series 1498, wdi_data 398468
