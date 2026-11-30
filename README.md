# ⚡ Electric Vehicle Data Analysis | Tableau Dashboard
 
An interactive Tableau dashboard analysing **150,413 electric vehicle registrations** (Washington State DOL data) to uncover adoption trends, market share by manufacturer, battery-range patterns, and Clean Alternative Fuel Vehicle (CAFV) eligibility.
 
![Dashboard Preview](Electric-Vehicle-Data-Analysis-Tableau.png)
 
---
 
## 📌 Project Overview
 
Electric vehicle adoption is growing fast, but raw registration data is hard to read. This project turns a 150K-row dataset into a single interactive dashboard that answers:
 
- How fast has EV adoption grown year over year?
- Which manufacturers and models dominate the market?
- What is the split between **BEV** (battery electric) and **PHEV** (plug-in hybrid)?
- How many vehicles qualify as Clean Alternative Fuel Vehicles?
- Where are EVs concentrated geographically?
---
 
## 📊 Key Insights
 
| Metric | Value |
|---|---|
| Total vehicles analysed | **150,413** |
| BEV share | **77.6%** (116,745) |
| PHEV share | **22.4%** (33,668) |
| Average electric range | **126.4 miles** (vehicles with a reported range only; see Data Quality Notes) |
| Top make | **Tesla**: 68,939 vehicles, **45.8%** of all registrations |
| Top models | **Model Y** (28,501, 18.95%) and **Model 3** (27,708, 18.42%) |
| Peak model year | **2023** (~37.1K vehicles) |
| Concentration | **~99.8%** of registrations are in Washington State |
 
**Takeaways**
 
- 📈 **Adoption is accelerating.** Registrations grew from ~0.8K (2011) to ~37K (2023), with the sharpest jump after 2020.
- 🚗 **Tesla dominates**, followed by Nissan (9.0%), Chevrolet (8.0%), Ford (5.1%), and BMW (4.3%).
- 🔋 **BEVs outnumber PHEVs roughly 3.5 : 1.**
- ❓ **46.3% of vehicles (69,697) have "Unknown" CAFV eligibility** because their battery range was never researched. This is a data-quality limitation, not a finding about the vehicles.
- 📉 The 2024 drop is **partial-year data**, not a real decline.
---
 
## 🛠️ Tools & Skills Demonstrated
 
- **Tableau Desktop**: calculated fields (distinct-count KPIs, a conditional average, a FIXED LOD expression), parameters (Top N), dual-axis area/line chart, map visualisation, dashboard filter actions
- **Data validation**: audited the dashboard against the source data and corrected KPI and percentage errors (see Data Quality Notes)
- **KPI design**: BEV/PHEV split, average range, % of total
- **Dashboard layout & storytelling** for non-technical stakeholders
---
 
## 🧩 Dashboard Components
 
| Sheet | Purpose |
|---|---|
| Total Vehicles / Avg Electric Range / BEV / PHEV | KPI cards |
| Total Vehicles by Model Year | Adoption trend over time |
| Total Vehicles by State | Geographic distribution map |
| Total Vehicles by Model | Model-level table with make, EV type, and % of total, sorted by vehicle count |
| Top 10 Total Vehicles by Make | Market share by manufacturer (Top N parameter, default 10; percentages are of all vehicles) |
| Total Vehicles by CAFV Eligibility | Donut chart of eligibility status |
 
**Interactive filters:** CAFV Eligibility · EV Type · Model · State
 
---
 
## 🧹 Data Quality Notes
 
- **Average range excludes unreported records.** 69,698 records have an Electric Range of 0 because the range was never researched. Averaging them in gives a misleading ~68 miles, so the KPI uses `AVG(IF [Electric Range] > 0 THEN [Electric Range] END)` and shows **126.4 miles**. Every "CAFV Unknown" record is one of these zero-range records.
- **Make percentages are shares of all vehicles.** The Top 10 by Make chart divides each make's count by the full dataset using a `{FIXED : COUNTD([DOL Vehicle ID])}` denominator, so the ten shares do not add up to 100%. That denominator ignores the dashboard's filters.
- **2024 is a partial model year.** The drop at the end of the trend chart reflects incomplete data.
---
 
## 📂 Repository Structure
 
```
├── Electric_Vehicle_Population_Data.csv   # Source dataset
├── Electric_Vehicle_Dashboard.twbx        # Tableau packaged workbook
├── Dashboard_Image.png                    # Dashboard screenshot
└── README.md
```
 
---
 
## 🚀 How to Run
 
1. Clone the repo
```bash
git clone https://github.com/Arman1263/<your-repo-name>.git
```
2. Open `Electric_Vehicle_Dashboard.twbx` in **Tableau Desktop** or **Tableau Public**.
3. If prompted, re-point the data source to `Electric_Vehicle_Population_Data.csv`.
4. Open the **Dashboard 1** tab and use the filters on the left.
---
 
## 📁 Dataset
 
- **Source:** [Electric Vehicle Population Data, data.wa.gov](https://catalog.data.gov/dataset/electric-vehicle-population-data) (Washington State Department of Licensing)
- **Size:** ~150K rows × 17 columns
- **Key fields:** Make, Model, Model Year, Electric Vehicle Type, CAFV Eligibility, Electric Range, County, City, State
---
 
## ⚠️ Limitations
 
- The data covers **registered vehicles in Washington State**, so it does not represent national EV trends.
- **Electric Range is 0 (unreported) for ~46% of records.** They are excluded from the average range KPI but still appear as "Unknown" in the CAFV chart.
- **The state map adds little.** About 99.8% of records are in Washington, so the other states show tiny counts. A county-level view would be more informative.
- 2024 model-year data is incomplete.
---
 
## 🔮 Future Improvements
 
- Replace the state map with a **Washington county map**
- Add county/city-level drill-down
- Add range-vs-model-year analysis to show battery technology progress
- Publish on **Tableau Public** and link it here
---
 
## 👤 Author
 
**Arman Shikalgar**
Python Developer & Data Analyst
🔗 [LinkedIn](https://www.linkedin.com/in/arman88) · 💻 [GitHub](https://github.com/Arman1263)
 
⭐ If you found this useful, consider starring the repo!
 
