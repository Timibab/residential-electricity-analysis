
-- BAN 5003
-- Residential Electricity Price Analysis
-- Data Quality Checks

-- 1. Total records
SELECT COUNT(*) AS total_records
FROM electricity_2024;

-- 2. Distinct years
SELECT DISTINCT year
FROM electricity_2024;

-- 3. Unique states
SELECT COUNT(DISTINCT state) AS unique_states
FROM electricity_2024;

-- 4. Duplicate year/state combinations
SELECT year, state, COUNT(*) AS record_count
FROM electricity_2024
GROUP BY year, state
HAVING COUNT(*) > 1;

-- 5. Missing residential prices
SELECT COUNT(*) AS missing_prices
FROM electricity_2024
WHERE res_price_cents_kwh IS NULL;

-- 6. Invalid residential prices
SELECT COUNT(*) AS invalid_prices
FROM electricity_2024
WHERE res_price_cents_kwh <= 0;

-- 7. Combined data quality summary
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT state) AS unique_states,
    COUNT(*) FILTER (
        WHERE res_price_cents_kwh IS NULL
    ) AS missing_prices,
    COUNT(*) FILTER (
        WHERE res_price_cents_kwh <= 0
    ) AS invalid_prices
FROM electricity_2024;

-- 8. Missing or blank state names
SELECT COUNT(*) AS blank_states
FROM electricity_2024
WHERE state IS NULL
   OR TRIM(state) = '';

-- 9. Records outside the 2024 project scope
SELECT COUNT(*) AS records_with_wrong_year
FROM electricity_2024
WHERE year <> 2024
   OR year IS NULL;
