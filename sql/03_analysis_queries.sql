
-- =========================================================
-- BAN 5003 - Business Analytics & AI
-- Residential Electricity Price Analysis
-- Team: Energy Analytics Team
-- Project: Prioritizing U.S. States for Residential
--          Electricity Price Review
--
-- Database: energy_analytics
-- Table: public.electricity_2024
-- Primary Metric: Residential Electricity Price (Cents/kWh)
--
-- Purpose:
-- Identify the five states with the highest residential
-- electricity prices for further review.
-- =========================================================


-- 1. OVERALL DESCRIPTIVE STATISTICS
-- Summarize residential electricity prices across 50 states.

SELECT
    COUNT(*) AS number_of_states,
    ROUND(AVG(res_price_cents_kwh), 2) AS average_price,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (
            ORDER BY res_price_cents_kwh
        )::NUMERIC, 2
    ) AS median_price,
    MIN(res_price_cents_kwh) AS minimum_price,
    MAX(res_price_cents_kwh) AS maximum_price
FROM electricity_2024;


-- 2. RANK ALL STATES BY RESIDENTIAL ELECTRICITY PRICE
-- Rank states from highest to lowest price.

SELECT
    state,
    res_price_cents_kwh,
    RANK() OVER (
        ORDER BY res_price_cents_kwh DESC
    ) AS price_rank
FROM electricity_2024
ORDER BY price_rank;


-- 3. IDENTIFY THE TOP FIVE HIGHEST-PRICED STATES
-- These states are the initial candidates for further review.

SELECT
    state,
    res_price_cents_kwh
FROM electricity_2024
ORDER BY res_price_cents_kwh DESC
LIMIT 5;


-- =========================================================
-- END OF ANALYSIS
-- =========================================================
