/* =====================================================================
   Electric Vehicle Population Analysis - SQL Server
   Dataset : WA Department of Licensing EV Population Data (150,482 rows)
   Flow    : raw staging table -> cleaned typed table -> profiling -> analysis
   ===================================================================== */

CREATE DATABASE EV_Analysis;
GO
USE EV_Analysis;
GO

/* ---------------------------------------------------------------------
   1. IMPORT
   CSV loaded with the SSMS "Import Flat File" wizard into dbo.EV_Staging
   (Primary Key unchecked, Allow Nulls on, ID/tract columns as text).
   --------------------------------------------------------------------- */
SELECT COUNT(*) AS total_rows,                          -- 150482
       COUNT(DISTINCT DOL_Vehicle_ID) AS distinct_ids   -- 150482
FROM dbo.EV_Staging;
GO

/* ---------------------------------------------------------------------
   2. CLEAN TABLE
   - Real primary key on DOL_Vehicle_ID (VIN prefix is not unique)
   - Electric_Range 0 -> NULL (0 means "not researched", not "no range")
   - Base_MSRP 0 -> NULL (97.7% of rows are 0, i.e. not reported)
   - Latitude / Longitude parsed out of the POINT(lon lat) text
   - Is_WA flag keeps out-of-state rows without deleting them
   --------------------------------------------------------------------- */
DROP TABLE IF EXISTS dbo.EV_Clean;
GO

CREATE TABLE dbo.EV_Clean (
    DOL_Vehicle_ID        BIGINT        NOT NULL PRIMARY KEY,
    VIN_1_10              NVARCHAR(20)  NOT NULL,
    County                NVARCHAR(100) NULL,
    City                  NVARCHAR(100) NULL,
    State                 NCHAR(2)      NOT NULL,
    Postal_Code           NVARCHAR(10)  NULL,
    Model_Year            SMALLINT      NOT NULL,
    Make                  NVARCHAR(100) NOT NULL,
    Model                 NVARCHAR(100) NOT NULL,
    EV_Type               VARCHAR(4)    NOT NULL,   -- BEV / PHEV
    CAFV_Status           VARCHAR(12)   NOT NULL,   -- Eligible / Not eligible / Unknown
    Electric_Range        SMALLINT      NULL,
    Base_MSRP             INT           NULL,
    Legislative_District  SMALLINT      NULL,
    Latitude              DECIMAL(9,6)  NULL,
    Longitude             DECIMAL(9,6)  NULL,
    Electric_Utility      NVARCHAR(300) NULL,
    Census_Tract_2020     VARCHAR(20)   NULL,
    Is_WA                 BIT           NOT NULL
);
GO

INSERT INTO dbo.EV_Clean
SELECT
    s.DOL_Vehicle_ID,
    TRIM(s.VIN_1_10),
    TRIM(s.County),
    TRIM(s.City),
    TRIM(s.State),
    TRIM(s.Postal_Code),
    s.Model_Year,
    TRIM(s.Make),
    TRIM(s.Model),
    CASE WHEN s.Electric_Vehicle_Type LIKE '%(BEV)%'  THEN 'BEV'
         WHEN s.Electric_Vehicle_Type LIKE '%(PHEV)%' THEN 'PHEV' END,
    CASE WHEN s.Clean_Alternative_Fuel_Vehicle_CAFV_Eligibility = 'Clean Alternative Fuel Vehicle Eligible' THEN 'Eligible'
         WHEN s.Clean_Alternative_Fuel_Vehicle_CAFV_Eligibility LIKE 'Not eligible%'        THEN 'Not eligible'
         WHEN s.Clean_Alternative_Fuel_Vehicle_CAFV_Eligibility LIKE 'Eligibility unknown%' THEN 'Unknown' END,
    NULLIF(s.Electric_Range, 0),
    NULLIF(s.Base_MSRP, 0),
    s.Legislative_District,
    CASE WHEN s.Vehicle_Location LIKE 'POINT (%'
         THEN TRY_CAST(SUBSTRING(s.Vehicle_Location, p.p2 + 1, p.p3 - p.p2 - 1) AS DECIMAL(9,6)) END,
    CASE WHEN s.Vehicle_Location LIKE 'POINT (%'
         THEN TRY_CAST(SUBSTRING(s.Vehicle_Location, p.p1 + 1, p.p2 - p.p1 - 1) AS DECIMAL(9,6)) END,
    TRIM(s.Electric_Utility),
    TRIM(s._2020_Census_Tract),
    CASE WHEN TRIM(s.State) = 'WA' THEN 1 ELSE 0 END
FROM dbo.EV_Staging AS s
CROSS APPLY (SELECT
                CHARINDEX('(', s.Vehicle_Location)                                     AS p1,
                CHARINDEX(' ', s.Vehicle_Location, CHARINDEX('(', s.Vehicle_Location)) AS p2,
                CHARINDEX(')', s.Vehicle_Location)                                     AS p3) AS p;
GO

/* Fix 1: the source CSV dropped the leading zero of census tracts for
   127 out-of-state rows (state FIPS 01-09, e.g. CA 06...). Tracts must be 11 chars. */
UPDATE dbo.EV_Clean
SET Census_Tract_2020 = '0' + Census_Tract_2020
WHERE LEN(Census_Tract_2020) = 10;

/* Fix 2: one casing duplicate found during profiling */
UPDATE dbo.EV_Clean SET City = 'McCleary' WHERE City = 'Mccleary';
GO

/* ---------------------------------------------------------------------
   3. VALIDATION (expected values from the source CSV)
   --------------------------------------------------------------------- */
SELECT COUNT(*)                                              AS total_rows,   -- 150482
       SUM(CAST(Is_WA AS INT))                               AS wa_rows,      -- 150141
       SUM(CASE WHEN EV_Type = 'BEV'  THEN 1 ELSE 0 END)     AS bev,          -- 116807
       SUM(CASE WHEN EV_Type = 'PHEV' THEN 1 ELSE 0 END)     AS phev,         -- 33675
       SUM(CASE WHEN Electric_Range IS NULL THEN 1 ELSE 0 END) AS null_range,-- 69698
       SUM(CASE WHEN Base_MSRP IS NULL THEN 1 ELSE 0 END)    AS null_msrp,    -- 147027
       MIN(LEN(Census_Tract_2020)) AS min_tract_len,                          -- 11
       MAX(LEN(Census_Tract_2020)) AS max_tract_len                           -- 11
FROM dbo.EV_Clean;
GO

/* ---------------------------------------------------------------------
   4. PROFILING
   --------------------------------------------------------------------- */
-- 4a. Range is unknown only for BEVs, and mostly for model years 2021+
SELECT Model_Year, COUNT(*) AS vehicles,
       SUM(CASE WHEN Electric_Range IS NULL THEN 1 ELSE 0 END) AS unknown_range
FROM dbo.EV_Clean
GROUP BY Model_Year
ORDER BY Model_Year;

-- 4b. Range sanity by type (known values only)
SELECT EV_Type, COUNT(Electric_Range) AS known_range,
       MIN(Electric_Range) AS min_range,
       ROUND(AVG(1.0 * Electric_Range), 1) AS avg_range,
       MAX(Electric_Range) AS max_range
FROM dbo.EV_Clean
GROUP BY EV_Type;

-- 4c. Case-sensitive vs case-insensitive distinct counts (finds casing duplicates)
SELECT COUNT(DISTINCT City) AS cities_ci,
       COUNT(DISTINCT City COLLATE Latin1_General_CS_AS) AS cities_cs
FROM dbo.EV_Clean;

-- 4d. Out-of-state rows (kept, flagged with Is_WA = 0)
SELECT State, COUNT(*) AS vehicles
FROM dbo.EV_Clean
WHERE Is_WA = 0
GROUP BY State
ORDER BY vehicles DESC;

/* ---------------------------------------------------------------------
   5. ANALYSIS (Washington only)
   Note: model year is not registration year, and range averages use
   only vehicles with a known range.
   --------------------------------------------------------------------- */
-- 5a. Vehicles by model year, split by type
SELECT Model_Year,
       SUM(CASE WHEN EV_Type = 'BEV'  THEN 1 ELSE 0 END) AS bev,
       SUM(CASE WHEN EV_Type = 'PHEV' THEN 1 ELSE 0 END) AS phev,
       COUNT(*) AS total
FROM dbo.EV_Clean
WHERE Is_WA = 1 AND Model_Year >= 2011
GROUP BY Model_Year
ORDER BY Model_Year;

-- 5b. Top 10 counties and share of the WA total (window function)
SELECT TOP 10 County,
       COUNT(*) AS vehicles,
       CAST(100.0 * COUNT(*) / SUM(COUNT(*)) OVER () AS DECIMAL(5,2)) AS pct_of_wa
FROM dbo.EV_Clean
WHERE Is_WA = 1
GROUP BY County
ORDER BY vehicles DESC;

-- 5c. Top 10 makes and BEV share of each
SELECT TOP 10 Make,
       COUNT(*) AS vehicles,
       CAST(100.0 * SUM(CASE WHEN EV_Type = 'BEV' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,1)) AS pct_bev
FROM dbo.EV_Clean
WHERE Is_WA = 1
GROUP BY Make
ORDER BY vehicles DESC;

-- 5d. Top 3 models in each of the top 5 counties (CTE + ROW_NUMBER)
WITH model_counts AS (
    SELECT County, Make, Model, COUNT(*) AS vehicles
    FROM dbo.EV_Clean
    WHERE Is_WA = 1 AND County IS NOT NULL
    GROUP BY County, Make, Model
),
ranked AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY County ORDER BY vehicles DESC) AS rnk
    FROM model_counts
)
SELECT County, rnk, Make, Model, vehicles
FROM ranked
WHERE rnk <= 3
  AND County IN ('King','Snohomish','Pierce','Clark','Thurston')
ORDER BY County, rnk;

-- 5e. Year-over-year change, BEV share, running total (LAG + window SUM)
WITH yearly AS (
    SELECT Model_Year,
           COUNT(*) AS vehicles,
           SUM(CASE WHEN EV_Type = 'BEV' THEN 1 ELSE 0 END) AS bev
    FROM dbo.EV_Clean
    WHERE Is_WA = 1 AND Model_Year BETWEEN 2011 AND 2023
    GROUP BY Model_Year
)
SELECT Model_Year, vehicles,
       LAG(vehicles) OVER (ORDER BY Model_Year) AS prev_year,
       CAST(100.0 * (vehicles - LAG(vehicles) OVER (ORDER BY Model_Year))
            / NULLIF(LAG(vehicles) OVER (ORDER BY Model_Year), 0) AS DECIMAL(6,1)) AS yoy_pct,
       CAST(100.0 * bev / vehicles AS DECIMAL(5,1)) AS bev_share_pct,
       SUM(vehicles) OVER (ORDER BY Model_Year ROWS UNBOUNDED PRECEDING) AS cumulative
FROM yearly
ORDER BY Model_Year;

-- 5f. STRING_SPLIT demo on the multi-valued Electric_Utility column.
-- NOT used for conclusions: the column lists every utility tied to a census
-- tract (Seattle/Kent/Kirkland vehicles all carry "CITY OF TACOMA"), so it
-- overstates the utilities that actually serve a vehicle.
SELECT TRIM(u.value) AS utility, COUNT(*) AS vehicles
FROM dbo.EV_Clean AS e
CROSS APPLY STRING_SPLIT(e.Electric_Utility, '|') AS u
WHERE e.Is_WA = 1 AND TRIM(u.value) <> ''
GROUP BY TRIM(u.value)
ORDER BY vehicles DESC;
