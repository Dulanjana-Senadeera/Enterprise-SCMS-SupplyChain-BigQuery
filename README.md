# Enterprise SCMS Supply Chain Analytics (Google BigQuery, SQL & Power BI)

## Executive Summary
An end-to-end cloud supply chain and logistics analytics pipeline built with **VS Code**, **Google BigQuery**, **Excel**, and **Power BI** to transform raw SCMS delivery records into decision-ready cost, weight, cargo value, and delivery performance insights[cite: 4, 5, 7, 11, 12, 22].

### Headline Metrics & Dynamic Behavior
* **Total Transport Cost:** `$68.82M` (triggers `🔴 Action Needed: High Cost Warning` when exceeding `$50M`)[cite: 11, 17, 23]
* **Dynamic Filter Slice Example (`2006` + `Vietnam`):** `$2.74M` transport cost (automatically shifts status to `✅ Stable Freight Cost Level`)[cite: 21]
* **Total Shipment Weight:** `21.82M kg` (`21,820,540 kg`)[cite: 11, 12]
* **Total Item Value:** `$1,627.58M` (`$1.63B`)[cite: 11, 12]
* **Primary Cost Driver:** **Air** freight dominates spend (exceeding `$43M` / ~`$42.0M`–`$43.0M`), ahead of **Truck**, **Air Charter**, and **Ocean**[cite: 11, 21, 24]

---

## End-to-End Analytics Pipeline
1. **Schema & Raw Data Inspection (`02_SQL/01_raw_data_ingestion.sql`):**
   * Queried `scms_raw_data.INFORMATION_SCHEMA.COLUMNS` and sampled `scms_delivery_history_raw` in BigQuery to validate column structures and data types[cite: 4, 9].
2. **Data Cleaning & Type Casting (`02_SQL/02_data_cleanig_query.sql`):**
   * Created `scms_raw_data.scms_cleaned_data` using `CAST` / `SAFE_CAST` (`INT64`, `DATE`, `FLOAT64`), `TRIM()` on string dimensions (`Project Code`, `country`, `Vendor INCO Term`, `Shipment Mode`), and filtered out null delivery dates and freight costs[cite: 5, 6].
3. **KPI Aggregation (`02_SQL/03_business_metrics.sql`):**
   * Built `scms_raw_data.scms_metrics_kpis` grouped by `Country_Name` and `transport_mode` (`total_shipment_count`, `total_shipping_cost_usd`, `avg_cost_per_shipping`, `total_shipment_weight_kg`)[cite: 7].
4. **Power BI Star-Style Model, DAX & Dashboard (`04_PowerBI/`):**
   * Connected `SCMS_Dataset` with `calendar`, `Dim_Country`, and `Dim_Transport_Mode`[cite: 13, 14, 15].
   * **DAX Measures & Logic:**
     * `Total_transport_cost = SUM(SCMS_Dataset[transport_cost_usd])`[cite: 20]
     * `Total_shipment_weight = SUM(SCMS_Dataset[shipment_weight_kg])`[cite: 19]
     * `Expenses_Status = IF([Total_transport_cost]>50000000,"🔴 Action Needed: High Cost Warning","✅ Stable Freight Cost Level ")`[cite: 17, 23]
     * `Status of Delivery = if(SCMS_Dataset[actual_delivery_date] <= SCMS_Dataset[expected_delivery_date],"On Time","Delay")`[cite: 18]
   * Built the **Global SCMS Supply Chain Logistics Dashboard** with cross-filtering by year, country, transport mode, Incoterms (`EXW`, `DDP`, `CIP`, `FCA`, etc.), and `Project Code`[cite: 11, 16, 17, 21, 24].
5. **Documentation (`05_Documentation/`):**
   * Includes the project report (*SCMS Supply Chain and Logistics Performance*) summarizing methodology, cost drivers, and delivery performance[cite: 3, 22, 23, 24].

---

## Visuals & Dashboard Walkthrough

<!-- Drag and drop your dashboard / data images below (leave a blank line above and below each image) -->

---

## Repository Structure
* `01_Data/` — Dataset notes and documentation[cite: 3]
* `02_SQL/` — BigQuery ingestion, cleaning, and KPI SQL scripts[cite: 3, 4, 5, 7]
* `03_BigQuery/` — Cloud query artifacts and schema references[cite: 3, 8]
* `04_PowerBI/` — Power BI semantic model and dashboard files[cite: 3, 10, 11]
* `05_Documentation/` — Project report and documentation[cite: 3, 22]

---

## Business Recommendations
* **Modal Shift Review:** Evaluate high-cost **Air** shipments where lead times permit shifting eligible freight to **Ocean** or **Truck** modes[cite: 11, 24].
* **Cost & Delivery Governance:** Monitor high-spend countries, Incoterms (`EXW`, `DDP`, `CIF`, `FCA`), and `On Time` vs. `Delay` delivery performance alongside automated cost threshold alerts[cite: 11, 16, 17, 18, 24].       <img width="959" height="539" alt="Raw_Data" src="https://github.com/user-attachments/assets/6731718f-887d-47f1-be39-ed645fa3c6b3" />
<img width="959" height="539" alt="VS_Code" src="https://github.com/user-attachments/assets/c32217a1-a314-4ca8-b307-b2b4a63276a7" />
<img width="959" height="539" alt="Data_Modeling" src="https://github.com/user-attachments/assets/ba41d0a5-2e53-45e8-9be6-11f3b64a9ef8" />
<img width="959" height="539" alt="Dashboard" src="https://github.com/user-attachments/assets/f5eb2511-1380-4e97-8cc7-19728dd3e838" />
<img width="959" height="539" alt="BigQuery" src="https://github.com/user-attachments/assets/4b27ec74-1972-4fc8-a99a-18ad101da29b" />
