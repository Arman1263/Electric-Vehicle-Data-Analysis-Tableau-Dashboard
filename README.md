# ⚡ Electric Vehicle Data Analysis | Tableau Dashboard
 
🔗 **[View the Live Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/arman.shikalgar/viz/ElectricVehicleDashboard_17944666674650/Dashboard1s)**
 
An interactive Tableau dashboard analysing **150,413 electric vehicle registrations** (Washington State DOL data) to uncover adoption trends, market share by manufacturer, battery-range patterns, and Clean Alternative Fuel Vehicle (CAFV) eligibility.
 
[![Dashboard Preview](Electric-Vehicle-Data-Analysis-Tableau.png)](https://public.tableau.com/app/profile/arman.shikalgar/viz/ElectricVehicleDashboard_17944666674650/Dashboard1s)
 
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
- **Data Validation:** Audited dashboard metrics against source data and corrected KPI and percentage errors.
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
 
## 🧹 Data Quality Notes
 
- **Average range excludes unreported records.** 69,698 records have an Electric Range of 0 because the range was never researched. The KPI uses `AVG(IF [Electric Range] > 0 THEN [Electric Range] END)` and displays **126.4 miles**.
- **Make percentages are shares of all vehicles.** The Top 10 chart uses a `{FIXED : COUNTD([DOL Vehicle ID])}` denominator, so the ten shares do not add up to 100%.
- **2024 is a partial model year.** The decline at the end of the trend chart reflects incomplete data.
---
 
## 📂 Repository Structure
 
```text
├── Electric_Vehicle_Dashboard.twbx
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
- The state map adds limited value because approximately 99.8% of registrations are in Washington.
- A county-level map would provide more meaningful geographic insights.
- 2024 model-year data is incomplete.
---
 
## 🔮 Future Improvements
 
- Replace the state map with a Washington county map.
- Add county/city-level drill-down.
- Add range-versus-model-year analysis.
---
 
## 👤 Author
 
**Arman Shikalgar**
 
Python Developer & Data Analyst
 
🔗 [LinkedIn](https://www.linkedin.com/in/arman88) · 💻 [GitHub](https://github.com/Arman1263)
 
⭐ If you found this useful, consider starring the repository!
 
