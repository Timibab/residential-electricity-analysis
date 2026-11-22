-- BAN 5003
-- Residential Electricity Price Analysis
-- Create electricity dataset table

CREATE TABLE IF NOT EXISTS electricity_2024 (
    year INTEGER,
    state VARCHAR(10),

    res_revenue_thousand_dollars NUMERIC,
    res_sales_mwh NUMERIC,
    res_customers NUMERIC,
    res_price_cents_kwh NUMERIC,

    comm_revenue_thousand_dollars NUMERIC,
    comm_sales_mwh NUMERIC,
    comm_customers NUMERIC,
    comm_price_cents_kwh NUMERIC,

    ind_revenue_thousand_dollars NUMERIC,
    ind_sales_mwh NUMERIC,
    ind_customers NUMERIC,
    ind_price_cents_kwh NUMERIC,

    trans_revenue_thousand_dollars NUMERIC,
    trans_sales_mwh NUMERIC,
    trans_customers NUMERIC,
    trans_price_cents_kwh NUMERIC,

    total_revenue_thousand_dollars NUMERIC,
    total_sales_mwh NUMERIC,
    total_customers NUMERIC,
    total_price_cents_kwh NUMERIC,

    PRIMARY KEY (year, state)
);