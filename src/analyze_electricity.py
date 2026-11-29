import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_PATH = BASE_DIR / "data" / "electricity_2024_clean.csv"

df = pd.read_csv(DATA_PATH)

print(f"Rows loaded: {len(df)}")
print(df.head())
print(df.columns.tolist())

top_five = df.nlargest(5, "res_price_cents_kwh")[
    ["state", "res_price_cents_kwh"]
]

print("\nTop 5 states by Residential Electricity Price:")
print(top_five.to_string(index=False))
OUTPUT_PATH = BASE_DIR / "outputs" / "top_five-states.csv"
top_five.to_csv(OUTPUT_PATH, index=False)

print(f"\nSaved results to: {OUTPUT_PATH}")