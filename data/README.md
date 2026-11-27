## Data Loading Instructions

The cleaned 2024 EIA electricity dataset is provided in `electricity_2024_clean.csv`.

To load the dataset into PostgreSQL using DBeaver:

1. Open DBeaver and connect to the PostgreSQL database named `energy_analytics`.
2. Run `sql/01_create_tables.sql` to create the `electricity_2024` table.
3. Right-click the `electricity_2024` table and select **Import Data**.
4. Choose `electricity_2024_clean.csv` as the source file.
5. Confirm the column mappings and data types.
6. Complete the import.
7. Run `sql/02_data_quality_checks.sql` to validate the imported records.

### Data Validation Results

- Total records: 50
- Unique states: 50
- Year: 2024
- Duplicate records: 0
- Blank state names: 0
- Missing residential prices: 0
- Invalid residential prices: 0
