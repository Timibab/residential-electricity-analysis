
-- BAN 5003
-- Residential Electricity Price Analysis
-- Data Quality Checks

-- 1. Count total records
SELECT COUNT(*) AS total_records
FROM electricity_2024;

-- 2. Check years included
SELECT DISTINCT year
FROM electricity_2024;

-- 3. Count unique states
SELECT COUNT(DISTINCT state) AS unique_states
FROM electricity_2024;

-- 4. Identify duplicate state records
SELECT year, state, COUNT(*) AS record_count
FROM electricity_2024
GROUP BY year, state
HAVING COUNT(*) > 1;

-- 5. Check missing residential prices
SELECT COUNT(*) AS missing_prices
FROM electricity_2024
WHERE res_price_cents_kwh IS NULL;

-- 6. Check invalid residential prices
SELECT *
FROM electricity_2024
WHERE res_price_cents_kwh <= 0;
