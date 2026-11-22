-- BAN 5003
-- Residential Electricity Price Analysis
-- Initial Analysis Queries

-- 1. Rank states by residential electricity price
SELECT
    state,
    res_price_cents_kwh
FROM electricity_2024
WHERE year = 2024
ORDER BY res_price_cents_kwh DESC;

-- 2. Identify five highest-priced states
SELECT
    state,
    res_price_cents_kwh
FROM electricity_2024
WHERE year = 2024
ORDER BY res_price_cents_kwh DESC
LIMIT 5;

-- 3. Calculate average residential price
SELECT
    AVG(res_price_cents_kwh) AS average_price
FROM electricity_2024;

-- 4. Calculate median residential price
SELECT
    PERCENTILE_CONT(0.5)
    WITHIN GROUP (
        ORDER BY res_price_cents_kwh
    ) AS median_price
FROM electricity_2024;
