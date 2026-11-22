
-- BAN 5003
-- Residential Electricity Price Analysis
-- Initial Descriptive and Comparative Analysis
-- Database: energy_analytics
-- Table: public.electricity_2024

-- 1. Overall descriptive statistics
SELECT
    COUNT(*) AS number_of_states,
    ROUND(AVG(res_price_cents_kwh), 2) AS average_price,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY res_price_cents_kwh)::NUMERIC,
        2
    ) AS median_price,
    MIN(res_price_cents_kwh) AS minimum_price,
    MAX(res_price_cents_kwh) AS maximum_price,
    ROUND(STDDEV(res_price_cents_kwh), 2) AS standard_deviation
FROM electricity_2024;


-- 2. Rank all states by residential electricity price
SELECT
    state,
    res_price_cents_kwh,
    RANK() OVER (
        ORDER BY res_price_cents_kwh DESC
    ) AS price_rank
FROM electricity_2024
ORDER BY price_rank;


-- 3. Identify the five highest-priced states
SELECT
    state,
    res_price_cents_kwh
FROM electricity_2024
ORDER BY res_price_cents_kwh DESC
LIMIT 5;


-- 4. Identify the five lowest-priced states
SELECT
    state,
    res_price_cents_kwh
FROM electricity_2024
ORDER BY res_price_cents_kwh ASC
LIMIT 5;


-- 5. Compare each state with the national average
SELECT
    state,
    res_price_cents_kwh,
    ROUND(
        AVG(res_price_cents_kwh) OVER (),
        2
    ) AS national_average,
    ROUND(
        res_price_cents_kwh -
        AVG(res_price_cents_kwh) OVER (),
        2
    ) AS difference_from_average
FROM electricity_2024
ORDER BY difference_from_average DESC;


-- 6. Identify states above the national average
SELECT
    state,
    res_price_cents_kwh
FROM electricity_2024
WHERE res_price_cents_kwh > (
    SELECT AVG(res_price_cents_kwh)
    FROM electricity_2024
)
ORDER BY res_price_cents_kwh DESC;
