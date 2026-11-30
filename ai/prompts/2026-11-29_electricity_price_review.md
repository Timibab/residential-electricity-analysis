# AI Component & Prompt Capture: U.S. Residential Electricity Price Review

* **Model:** Gemini
* **Date:** 2026-11-29
* **Author:** Dat Nguyen

---

## 1. Structured Prompt

### Role
You are a senior energy policy analyst drafting an executive summary for state residential electricity rate reviews.

### Context
Our analytics team analyzed 2024 U.S. Energy Information Administration (EIA) state-level residential electricity data (`Cleaned 2024 Data`) using SQL and Python (`src/`). Below are the exact verified results for the top 5 highest-priced states (with Hawaii leading at 42.86 cents/kWh across the 50-state dataset):

| Rank | State | 2024 Avg. Residential Price (cents/kWh) | Residential Customers | Residential Sales (MWh) |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Hawaii (HI) | 42.86 | 446,512 | 2,651,594 |
| 2 | California (CA) | 31.97 | 14,217,180 | 85,850,538 |
| 3 | Massachusetts (MA) | 29.35 | 2,924,535 | 19,992,635 |
| 4 | Connecticut (CT) | 28.75 | 1,552,746 | 12,941,903 |
| 5 | Rhode Island (RI) | 28.65 | 457,383 | 3,111,332 |

### Task
Draft a concise stakeholder recommendation summary for Jordan Vance (Director of Residential Energy Strategy) explaining why these five states should be prioritized for residential electricity price review based strictly on the verified figures provided above.

### Constraints
* Do not compute, estimate, round, or generate any new numbers.
* **Refuse-if constraint:** Refuse to infer causal reasons (such as fuel mix, grid infrastructure, or local regulations), extrapolate future rates, or cite any statistics not explicitly present in the Context table above. If asked for information outside the provided table, explicitly state that those details are outside the verified dataset.
* Keep the tone objective, clear, and free of technical jargon.

### Output Format
* One short introductory paragraph summarizing the screening scope and anchor finding (Hawaii at 42.86 cents/kWh).
* A bulleted list highlighting each of the five states and its exact verified figures from the table.
* One brief closing sentence recommending next steps for formal rate review.

---

## 2. Raw Model Response

Based on the 2024 U.S. Energy Information Administration (EIA) residential electricity screening results, five states stand out with the highest average residential retail electricity prices nationwide, led by Hawaii at 42.86 cents/kWh. Prioritizing these jurisdictions allows decision-makers to focus rate-review resources on the states experiencing the highest residential unit costs in the verified 2024 dataset.

* **Hawaii (HI — Rank 1):** Recorded the highest 2024 average residential price at **42.86 cents/kWh** across 446,512 residential customers and 2,651,594 MWh in residential sales.
* **California (CA — Rank 2):** Recorded the second-highest 2024 average residential price at **31.97 cents/kWh** across 14,217,180 residential customers and 85,850,538 MWh in residential sales.
* **Massachusetts (MA — Rank 3):** Recorded the third-highest 2024 average residential price at **29.35 cents/kWh** across 2,924,535 residential customers and 19,992,635 MWh in residential sales.
* **Connecticut (CT — Rank 4):** Recorded the fourth-highest 2024 average residential price at **28.75 cents/kWh** across 1,552,746 residential customers and 12,941,903 MWh in residential sales.
* **Rhode Island (RI — Rank 5):** Recorded the fifth-highest 2024 average residential price at **28.65 cents/kWh** across 457,383 residential customers and 3,111,332 MWh in residential sales.

These five states are recommended as the primary cohort for detailed regulatory and cost-driver review in the next phase of analysis.

---

## 3. Human Verification & Edits

* **Numerical Verification:** Cross-checked all five state rankings, average prices (cents/kWh), customer counts, and megawatthour sales against `MSBA_Milestone3_Electricity_2024.xlsx` (`Cleaned 2024 Data`) and the SQL/Python summary outputs saved in `outputs/`. Confirmed that 100% of numerical figures originate from the SQL/Python pipeline and zero LLM-generated numbers were introduced.
* **Constraint Check:** Verified that the response adhered to the refuse-if constraint by avoiding unverified external explanations (such as utility tariff structures, weather events, or generation fuel sources) not contained in the 2024 EIA dataset.
* **Edits Made:** Added full state names alongside two-letter postal abbreviations (`HI`, `CA`, `MA`, `CT`, `RI`) and formatted customer and sales counts with comma separators for stakeholder readability.
