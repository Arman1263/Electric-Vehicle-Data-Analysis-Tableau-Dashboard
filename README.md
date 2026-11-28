# ⚡ Electric Vehicle Data Analysis | Tableau Dashboard

An interactive Tableau dashboard analysing **~150K electric vehicle registrations** (Washington State DOL data) to uncover adoption trends, market share by manufacturer, battery-range patterns, and Clean Alternative Fuel Vehicle (CAFV) eligibility.

![Dashboard Preview](Dashboard_Image.png)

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
| Total vehicles analysed | **~150K** |
| BEV share | **77.6%** (116,745) |
| PHEV share | **22.4%** (33,668) |
| Average electric range | **67.83 miles** (includes vehicles with unreported range recorded as 0) |
| Top make | **Tesla** (~46% of all vehicles) |
| Peak model year | **2023** (~37.1K vehicles) |
| Concentration | **~99.8%** of registrations are in Washington State |

**Takeaways**

- 📈 **Adoption is accelerating.** Registrations grew from ~0.8K (2011) to ~37K (2023), with the sharpest jump after 2020.
- 🚗 **Tesla dominates**, followed by Nissan, Chevrolet, Ford, and BMW.
- 🔋 **BEVs outnumber PHEVs roughly 3.5 : 1.**
- ❓ **~46% of vehicles have "Unknown" CAFV eligibility** because their battery range was never researched. This is a data-quality limitation, not a finding about the vehicles.
- 📉 The 2024 drop is **partial-year data**, not a real decline.

---

## 🛠️ Tools & Skills Demonstrated

- **Tableau Desktop**: calculated fields, filters, parameters (Top N), dual-axis/area charts, map visualisation, dashboard actions
- **Data cleaning & validation**: handling nulls, zero-range records, and inconsistent categories
- **KPI design**: BEV/PHEV split, average range, % of total
- **Dashboard layout & storytelling** for non-technical stakeholders

---

## 🧩 Dashboard Components

| Sheet | Purpose |
|---|---|
| Total Vehicles / Avg Electric Range / BEV / PHEV | KPI cards |
| Total Vehicles by Model Year | Adoption trend over time with average reference line |
| Total Vehicles by State | Geographic distribution map |
| Total Vehicles by Model | Model-level table with make, EV type, and % of total |
| Top 11 Vehicles by Make | Market share by manufacturer (dynamic Top N parameter) |
| Total Vehicles by CAFV Eligibility | Donut chart of eligibility status |

**Interactive filters:** CAFV Eligibility · EV Type · Model · State

---

## 📂 Repository Structure

```
├── Electric_Vehicle_Population_Data.csv   # Source dataset
├── Electric_Vehicle_Analysis.twbx         # Tableau packaged workbook
├── Dashboard_Image.png                    # Dashboard screenshot
└── README.md
```

---

## 🚀 How to Run

1. Clone the repo
   ```bash
   git clone https://github.com/<your-username>/<your-repo-name>.git
   ```
2. Open `Electric_Vehicle_Analysis.twbx` in **Tableau Desktop** or **Tableau Public**.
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
- **Electric Range = 0** for ~46% of records (not researched), which pulls the average range down. Excluding them gives a much higher true average.
- 2024 model-year data is incomplete.

---

## 🔮 Future Improvements

- Exclude zero-range records from the average range KPI
- Add county/city-level drill-down for Washington
- Add range-vs-model-year analysis to show battery technology progress
- Publish on **Tableau Public** and link it here

---

## 👤 Author

**Arman Shikalgar**
Python Developer & Data Analyst
🔗 [LinkedIn](https://www.linkedin.com/in/your-profile) · 💻 [GitHub](https://github.com/your-username)

⭐ If you found this useful, consider starring the repo!
