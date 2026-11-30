##### Residential Electricity Price Analysis

##### Course:

##### BAN 5003 - Business Analytics \& AI

##### Team:

##### Energy Analytics Team (Kristine Villanueva, Darla Rangel, Dat Nguyen, Timi Babatunde, Melissa Chen)

##### Project Title:

##### Prioritizing U.S. States for Residential Electricity Price Review

##### Project Sponsor:

##### Jordan Vance, Director of Residential Energy Strategy

##### Project Objective:

##### Identify five U.S. states that should undergo further review of residential electricity prices.

##### Primary Success Metric:

##### Average residential electricity price (Cents/kWh).

##### Dataset:

##### Cleaned 2024 U.S. electricity data covering 50 states and five electricity sectors.
This project analyzes 2024 U.S. residential electricity prices to identify five states for further price review. The analysis found Hawaii had the highest residential electricity price at 42.86 cents/kWh, followed by California, Massachusetts, Connecticut, and Rhode Island.
## Install

Create a virtual environment and install the required dependencies:

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

## Data Load

1. Open DBeaver and connect to the PostgreSQL database `energy_analytics`.
2. Run `sql/01_create_tables.sql` to create the `electricity_2024` table.
3. Import `data/electricity_2024_clean.csv` into the `electricity_2024` table using DBeaver.
4. Run `sql/02_data_quality_checks.sql` to validate the imported data.
5. Run `sql/03_analysis_queries.sql` to perform the residential electricity price analysis

## Run the Analysis
Run the Python analysis script from the repository root:

```bash
python src/analyze_electricity.py

