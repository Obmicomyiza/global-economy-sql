# Global Economy Analysis with SQL

<!-- TODO: 2-3 sentences. What did you analyze, with what data and tools, and why does it matter? -->

**Tools:** PostgreSQL 16, pgAdmin 4
**Data:** [World Bank World Development Indicators](https://datacatalog.worldbank.org/search/dataset/0037712) (Nov 2026 release): 217 countries, 1,498 indicators, 1960 to 2025
**Skills shown:** filtering, aggregation, JOINs (inner and anti-join), CTEs, window functions (RANK, LAG), data cleaning and reshaping

## Key findings

<!-- TODO: one bullet per question, each with ONE number. Example:
- China's GDP per capita grew ~486% from 2000 to 2024, 2nd only to Guyana (oil boom).
-->

## Business questions

### 1. Which economies grew living standards fastest since 2000?
<!-- | Rank | Country    | Growth 2000–2024 |
|------|------------|------------------|
| 1    | Guyana     | 779%             |
| 2    | China      | 486%             |
| 3    | Armenia    | 338%             |
| 4    | Georgia    | 323%             |
| 5    | Azerbaijan | 291%             | -->

### 2. How big is the gap between income groups?
<!--  -->

### 3. Who are the top growers in each region?
<!-- East Asia and Pacific= China, Myanmar, Combodia
     Europe And Central Asia= Armenia, Georgia, Azerbaijan
     Latin America= Guyana, Panama, Dominican Republic
     Middle East and North Africa= Malta, Morocco, Egypt
     North America= United States, Canada, Bermuda
     South Asia= India, Bangladesh, Bhutan
     Sub-Saharan Africa= Ethiopia, Rwanda, Cabo Verde
-->

### 4. How did the US economy handle COVID?
<!-- The US Economy did not handle Covid very well, as inflation rose to the highest level seen since the 70s
-->

## Data cleaning and quality checks

<!-- TODO: bullet list. Ideas:
- Excluded 48 regional/income aggregates (region IS NULL) to avoid double counting
- Found 1 orphan code (INX, "Not classified") with a LEFT JOIN anti-join
- Measured missing data with COUNT(*) vs COUNT(column)
- Reshaped 66 year columns into a long table (60,311 rows)
-->

## How to reproduce

1. Download `WDI_CSV.zip` from the World Bank link above and unzip it.
2. Create a PostgreSQL database, then run the scripts in `sql/` in order (01 to 05).

## Repository structure

```
sql/
  01_create_tables.sql   raw table definitions
  02_load_data.sql       load the CSV files with psql \copy
  03_data_quality.sql    missing data, aggregates, orphan codes
  04_reshape_long.sql    wide -> long reshaping
  05_analysis.sql        the four business questions
```
