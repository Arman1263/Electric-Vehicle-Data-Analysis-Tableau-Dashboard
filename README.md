# ⚡ Electric Vehicle Data Analysis | Tableau Dashboard + SQL Server Analysis
 
🔗 **[View the Live Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/arman.shikalgar/viz/ElectricVehicleDashboard_17944666674650/Dashboard1s)**
 
An interactive Tableau dashboard analysing **150,413 electric vehicle registrations** (Washington State DOL data) to uncover adoption trends, market share by manufacturer, battery-range patterns, and Clean Alternative Fuel Vehicle (CAFV) eligibility. A **SQL Server analysis layer** (cleaning, validation, profiling, and window-function queries) was added on top of the same dataset.
 
[![Dashboard Preview](Electric-Vehicle-Data-Analysis-Tableau.png)](https://public.tableau.com/app/profile/arman.shikalgar/viz/ElectricVehicleDashboard_17944666674650/Dashboard1s)
 
---
 
## 📌 Project Overview
 
Electric vehicle adoption is growing fast, but raw registration data is hard to read. This project turns a 150K-row dataset into a single interactive dashboard that answers:
 
- How fast has EV adoption grown year over year?
- Which manufacturers and models dominate the market?
- What is the split between **BEV** (battery electric) and **PHEV** (plug-in hybrid)?
- How many vehicles qualify as Clean Alternative Fuel Vehicles?
- Where are EVs concentrated geographically?

The SQL part of the project loads the same data into **Microsoft SQL Server**, builds a cleaned and validated table, profiles the data for quality problems, and answers the questions above with SQL queries (see [SQL Analysis](#-sql-analysis-microsoft-sql-server)).
 
---
 
## 📊 Key Insights
 
| Metric | Value |
|---|---|
| Total vehicles analysed | **150,413** |
| BEV share | **77.6%** (116,745) |
| PHEV share | **22.4%** (33,668) |
| Average electric range | **126.4 miles** |
| Top make | **Tesla**: 68,939 vehicles (45.8%) |
| Top models | **Model Y** (28,501) and **Model 3** (27,708) |
| Peak model year | **2023** (~37.1K vehicles) |
| Concentration | **~99.8%** of registrations are in Washington State |
 
### Key Takeaways
 
- 📈 **Adoption is accelerating.** Registrations grew from ~0.8K (2011) to ~37K (2023).
- 🚗 **Tesla dominates**, followed by Nissan, Chevrolet, Ford, and BMW.
- 🔋 **BEVs outnumber PHEVs roughly 3.5:1.**
- ❓ **46.3% of vehicles (69,697) have Unknown CAFV eligibility** because their battery range was never researched.
- 📉 The 2024 drop represents partial-year data, not a real decline.
---
 
## 🛠️ Tools & Skills Demonstrated
 
- **Tableau Desktop:** Calculated fields, distinct-count KPIs, conditional averages, FIXED LOD expressions, Top N parameters, dual-axis charts, map visualisation, and dashboard filters.
- **Tableau Public:** Published and shared the finished dashboard as a live, interactive web visualisation.
- **Microsoft SQL Server (SSMS):** Data import, staging and cleaned tables, data-type design, validation, profiling, CTEs, window functions (`ROW_NUMBER`, `LAG`, running totals, `SUM() OVER`), `CASE`, `NULLIF`, `CROSS APPLY`, `STRING_SPLIT`, and string parsing.
- **Data Validation:** Audited dashboard metrics against source data and corrected KPI and percentage errors. Reconciled every SQL load and transformation against the source file's row counts.
- **KPI Design:** BEV/PHEV split, average electric range, and percentage of total.
- **Dashboard Storytelling:** Interactive dashboard design and business-focused data presentation.
---
 
## 🧩 Dashboard Components
 
| Sheet | Purpose |
|---|---|
| Total Vehicles / Avg Electric Range / BEV / PHEV | KPI cards |
| Total Vehicles by Model Year | Adoption trend over time |
| Total Vehicles by State | Geographic distribution |
| Total Vehicles by Model | Model-level comparison |
| Top 10 Total Vehicles by Make | Manufacturer market share |
| Total Vehicles by CAFV Eligibility | Eligibility distribution |
 
**Interactive Filters:** CAFV Eligibility · EV Type · Model · State
 
---

## 🗄️ SQL Analysis (Microsoft SQL Server)

After building the dashboard, I loaded the same dataset into SQL Server to practise the full workflow: **import → clean → validate → profile → analyse**. The SQL work is an independent analysis layer. The Tableau dashboard was built separately and is not connected to the database.

📄 **Full script:** [`EV_SQL_Analysis.sql`](EV_SQL_Analysis.sql)

> **Note on row counts:** the SQL analysis used the CSV version with **150,482 rows**. The dashboard figures above (150,413 rows) came from a slightly different extract of the same dataset, so small differences (under 0.1%) between the two sets of numbers are expected. SQL figures below are labelled as Washington-only where relevant.

### Workflow

| Step | What was done |
|---|---|
| 1. Import | Loaded the CSV into a raw staging table (`EV_Staging`) with the SSMS *Import Flat File* wizard. Column types were set manually (IDs and census tracts as text, wide text columns for utility names) and the load was verified at 150,482 rows with 150,482 distinct vehicle IDs. |
| 2. Clean table | Built a typed table (`EV_Clean`) with a real primary key on `DOL_Vehicle_ID`, trimmed text, shortened `EV_Type` to BEV/PHEV and CAFV status to three values, converted unknown values to `NULL`, parsed latitude and longitude out of the `POINT(...)` text, and added an `Is_WA` flag. |
| 3. Validation | Reconciled the clean table against the source file: total rows, WA rows, BEV/PHEV counts, null counts, and census-tract lengths. |
| 4. Profiling | Checked model-year spread, make and city spelling variants, range sanity by vehicle type, out-of-state rows, and rows with missing locations. |
| 5. Analysis | Answered adoption, geography, and market-share questions with aggregate, CTE, and window-function queries. |

### Data Quality Issues Found and Fixed

| Issue | Detail | Handling |
|---|---|---|
| `Base MSRP` is mostly 0 | 147,027 of 150,482 rows (97.7%) | Treated as "not reported" (`NULL`). Not used in any analysis. |
| `Electric Range` of 0 means unknown | 69,698 rows (46.3%), **all BEVs**. 0% unknown through model year 2018, but about 78% for 2021 and 85% for 2022 and 2023. | Converted to `NULL`. Range averages use only vehicles with a known range. |
| Census tract IDs lost a leading zero | 127 out-of-state rows (states whose FIPS code starts with 0, such as CA, AZ, CO) had 10-digit tracts in the source CSV | Restored the zero so every tract is 11 characters. |
| City casing duplicate | `McCleary` vs `Mccleary`, found with a case-sensitive vs case-insensitive distinct count | Standardised to `McCleary`. |
| Out-of-state rows | 341 rows across 40 states and regions, including British Columbia and a military postal code | Kept and flagged with `Is_WA = 0`. Analysis queries filter to WA. |
| Missing coordinates | 7 rows (4 in Long Beach, WA, and 3 non-US or military addresses) | Left as `NULL`. They still count in totals. |
| `Electric Utility` is multi-valued and unreliable | Values are joined with `\|`, and a vehicle can list several utilities (for example, Seattle-area vehicles also carry `CITY OF TACOMA`). The column appears to list every utility tied to the census tract, not the one serving the vehicle. | Split with `STRING_SPLIT` as a technique demo, but excluded from conclusions. |

### Key SQL Insights (Washington State vehicles)

| Finding | Value |
|---|---|
| WA vehicles | **150,141** of 150,482 loaded rows (99.8%) |
| County concentration | **King** has 79,075 vehicles (**52.7%**). King, Snohomish and Pierce together hold **71.9%**, and the top 10 counties hold **91.9%**. |
| Top make | **Tesla**: 68,821 vehicles (**45.8%** of WA). Tesla, Nissan and Volkswagen are 100% BEV in this data. |
| Top models by county | Tesla Model Y and Model 3 are the top two models in King, Snohomish, Pierce and Clark counties. Nissan Leaf ranks third in all four. |
| BEV share by model year | Rose from **49.8%** (2014 models) to **84.6%** (2022 models). PHEV registrations peaked with 2018 models and fell afterwards. |
| Range by type (known values only) | BEV average **194.9 mi** (47,109 vehicles with known range). PHEV average **30.7 mi** (all 33,675). |

### SQL Techniques Used

- **Aggregation and conditional counts:** `GROUP BY`, `CASE`, `NULLIF`, `COUNT(DISTINCT ...)`
- **CTEs and ranking:** top 3 models per county with `ROW_NUMBER() OVER (PARTITION BY ...)`
- **Window functions:** share of total with `SUM(COUNT(*)) OVER ()`, year-over-year change with `LAG`, running totals with `SUM() OVER (ORDER BY ... ROWS UNBOUNDED PRECEDING)`
- **Data cleaning:** `TRIM`, `TRY_CAST`, `SUBSTRING` with `CHARINDEX` for coordinate parsing, `COLLATE` for case-sensitive comparisons
- **Table design:** primary key, typed columns, flag columns, staging-to-clean pattern
- **Multi-value handling:** `CROSS APPLY STRING_SPLIT`

### How to Run the SQL

1. Install SQL Server and SSMS, then create a database named `EV_Analysis`.
2. Download the dataset (see [Dataset Download](#-dataset-download)).
3. In SSMS, right-click the database → **Tasks → Import Flat File**, and import the CSV into a table named `dbo.EV_Staging`. On the *Modify Columns* screen:
   - Uncheck **Primary Key** on every column.
   - Tick **Allow Nulls** on every column.
   - Set `Postal_Code` and `_2020_Census_Tract` to `nvarchar(20)`, `Electric_Utility` to `nvarchar(300)`, `Vehicle_Location` to `nvarchar(100)`, `DOL_Vehicle_ID` to `bigint`, and `Electric_Range`, `Base_MSRP`, `Legislative_District` to `int`.
   - Turn off *Use Rich Data Type Detection* on the preview screen.
4. Open `EV_SQL_Analysis.sql` in SSMS and press **Execute**. It rebuilds `EV_Clean` from scratch, so it is safe to re-run.
5. Check the validation output (section 3 of the script): 150,482 total rows, 150,141 WA rows, 116,807 BEV, 33,675 PHEV, 69,698 null ranges, 147,027 null MSRPs, and tract lengths of 11.

---
 
## 🧹 Data Quality Notes
 
- **Average range excludes unreported records.** 69,698 records have an Electric Range of 0 because the range was never researched. The KPI uses `AVG(IF [Electric Range] > 0 THEN [Electric Range] END)` and displays **126.4 miles**.
- **Make percentages are shares of all vehicles.** The Top 10 chart uses a `{FIXED : COUNTD([DOL Vehicle ID])}` denominator, so the ten shares do not add up to 100%.
- **2024 is a partial model year.** The decline at the end of the trend chart reflects incomplete data.
- **SQL profiling confirmed the unknown-range handling** and added detail: the unknown values are all BEVs and concentrated in model years 2021 and later (see the SQL section above).
---
 
## 📂 Repository Structure
 
```text
├── Electric_Vehicle_Dashboard.twbx
├── EV_SQL_Analysis.sql
├── Electric-Vehicle-Data-Analysis-Tableau.png
└── README.md
 
Dataset: Hosted externally on Google Drive.
```
 
---
 
## 🚀 How to Run
 
> **Just want to explore it?** Open the [live dashboard on Tableau Public](https://public.tableau.com/app/profile/arman.shikalgar/viz/ElectricVehicleDashboard_17944666674650/Dashboard1s). No download or setup needed.
 
To run it locally:
 
1. Clone the repository:
```bash
git clone https://github.com/Arman1263/Electric-Vehicle-Data-Analysis-Tableau-Dashboard.git
```
 
2. Download the dataset using the Google Drive link in the **Dataset Download** section below.
3. Extract the downloaded dataset if necessary.
4. Open `Electric_Vehicle_Dashboard.twbx` using Tableau Desktop or Tableau Public.
5. If Tableau prompts for a missing data source, reconnect it to the downloaded CSV file.
6. Open the **Dashboard 1** tab and explore the interactive filters.

To run the SQL analysis, follow [How to Run the SQL](#how-to-run-the-sql).
---
 
## 📁 Dataset Download
 
The original dataset is relatively large, so it is hosted externally on Google Drive rather than directly in this GitHub repository.
 
**Dataset:** Electric Vehicle Population Data
 
**Download:** [Google Drive – Download Dataset](https://drive.google.com/file/d/1OC1uxPYuQr-_DOOfQc19V8uQkThoN08O/view?usp=sharing)
 
- **Source:** [Washington State Department of Licensing – Data.gov](https://catalog.data.gov/dataset/electric-vehicle-population-data)
- **Size:** Approximately 150K rows × 17 columns.
- **Key Fields:** Make, Model, Model Year, Electric Vehicle Type, CAFV Eligibility, Electric Range, County, City, State.
---
 
## ⚠️ Limitations
 
- The data covers registered vehicles in Washington State, not nationwide EV trends.
- Electric Range is 0 (unreported) for approximately 46% of records.
- The average electric range (126.4 miles) covers only vehicles with a known range. That group is all PHEVs (average about 31 miles) plus the older BEVs, because range is unknown for most 2021+ BEVs. The figure therefore does not describe the current fleet well.
- Registrations are counted by **model year**, not registration or sale year, and the file is a snapshot of currently registered vehicles. Year-over-year changes should not be read as sales growth.
- County counts are raw totals, not per-capita adoption rates. King County is also the most populous county, and the dataset has no population data.
- The state map adds limited value because approximately 99.8% of registrations are in Washington.
- A county-level map would provide more meaningful geographic insights.
- 2024 model-year data is incomplete.
 
---
 
## 🔮 Future Improvements
 
- Replace the state map with a Washington county map.
- Add county/city-level drill-down.
- Add range-versus-model-year analysis.
- Add county population data to calculate per-capita EV adoption.
---
 
## 👤 Author
 
**Arman Shikalgar**
 
Python Developer & Data Analyst
 
🔗 [LinkedIn](https://www.linkedin.com/in/arman88) · 💻 [GitHub](https://github.com/Arman1263)
 
⭐ If you found this useful, consider starring the repository!
