# Enterprise SCMS Supply Chain Analytics (Google BigQuery, SQL & Power BI)

## Executive Summary
An end-to-end cloud supply chain and logistics analytics pipeline built with **VS Code**, **Google BigQuery**, **Excel**, and **Power BI** to transform raw SCMS delivery records into decision-ready cost, weight, cargo value, and delivery performance insights.

### Headline Metrics & Dynamic Behavior
* **Total Transport Cost:** `$68.82M` (triggers `🔴 Action Needed: High Cost Warning` when exceeding `$50M`)
* **Dynamic Filter Slice Example (`2006` + `Vietnam`):** `$2.74M` transport cost (automatically shifts status to `✅ Stable Freight Cost Level`)
* **Total Shipment Weight:** `21.82M kg` (`21,820,540 kg`)
* **Total Item Value:** `$1,627.58M` (`$1.63B`)
* **Primary Cost Driver:** **Air** freight dominates spend (exceeding `$43M` / ~`$42.0M`–`$43.0M`), ahead of **Truck**, **Air Charter**, and **Ocean**

---

## End-to-End Analytics Pipeline
1. **Schema & Raw Data Inspection (`02_SQL/01_raw_data_ingestion.sql`):**
   * Queried `scms_raw_data.INFORMATION_SCHEMA.COLUMNS` and sampled `scms_delivery_history_raw` in BigQuery to validate column structures and data types.
2. **Data Cleaning & Type Casting (`02_SQL/02_data_cleanig_query.sql`):**
   * Created `scms_raw_data.scms_cleaned_data` using `CAST` / `SAFE_CAST` (`INT64`, `DATE`, `FLOAT64`), `TRIM()` on string dimensions (`Project Code`, `country`, `Vendor INCO Term`, `Shipment Mode`), and filtered out null delivery dates and freight costs.
3. **KPI Aggregation (`02_SQL/03_business_metrics.sql`):**
   * Built `scms_raw_data.scms_metrics_kpis` grouped by `Country_Name` and `transport_mode` (`total_shipment_count`, `total_shipping_cost_usd`, `avg_cost_per_shipping`, `total_shipment_weight_kg`).
4. **Power BI Star-Style Model, DAX & Dashboard (`04_PowerBI/`):**
   * Connected `SCMS_Dataset` with `calendar`, `Dim_Country`, and `Dim_Transport_Mode`.
   * **DAX Measures & Logic:**
     * `Total_transport_cost = SUM(SCMS_Dataset[transport_cost_usd])`
     * `Total_shipment_weight = SUM(SCMS_Dataset[shipment_weight_kg])`
     * `Expenses_Status = IF([Total_transport_cost]>50000000,"🔴 Action Needed: High Cost Warning","✅ Stable Freight Cost Level ")`
     * `Status of Delivery = if(SCMS_Dataset[actual_delivery_date] <= SCMS_Dataset[expected_delivery_date],"On Time","Delay")`
   * Built the **Global SCMS Supply Chain Logistics Dashboard** with cross-filtering by year, country, transport mode, Incoterms (`EXW`, `DDP`, `CIP`, `FCA`, etc.), and `Project Code`.
5. **Documentation (`05_Documentation/`):**
   * Includes the project report (*SCMS Supply Chain and Logistics Performance*) summarizing methodology, cost drivers, and delivery performance.

---

## Repository Structure
* `01_Data/` — Dataset notes and documentation
* `02_SQL/` — BigQuery ingestion, cleaning, and KPI SQL scripts
* `03_BigQuery/` — Cloud query artifacts and schema references
* `04_PowerBI/` — Power BI semantic model and dashboard files
* `05_Documentation/` — Project report and documentation

---

## Business Recommendations
* **Modal Shift Review:** Evaluate high-cost **Air** shipments where lead times permit shifting eligible freight to **Ocean** or **Truck** modes.
* **Cost & Delivery Governance:** Monitor high-spend countries, Incoterms (`EXW`, `DDP`, `CIF`, `FCA`), and `On Time` vs. `Delay` delivery performance alongside automated cost threshold alerts.
```[cite: 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24]

මෙම project එකත් GitHub වෙත upload කර `README.md` සකස් කළ පසු, අපි **GitHub Profile `README.md` එක** සැකසීමට යමුද?<img width="959" height="539" alt="Raw_Data" src="https://github.com/user-attachments/assets/e77df9c6-48f6-4f64-88cc-2efdadd9a521" />
<img width="959" height="539" alt="VS_Code" src="https://github.com/user-attachments/assets/4ed90ad9-f071-407c-8749-b347e22a76a9" />
<img width="959" height="539" alt="BigQuery" src="https://github.com/user-attachments/assets/7fe13d5c-27d0-4c7f-8519-da2b6b318f68" />
<img width="959" height="539" alt="Dashboard" src="https://github.com/user-attachments/assets/660b763f-5bfe-4c6e-a903-e1b6bdb2b5d6" />
<img width="959" height="539" alt="Data_Modeling" src="https://github.com/user-attachments/assets/8585edc3-5d85-412e-b342-a9c237cada52" />
