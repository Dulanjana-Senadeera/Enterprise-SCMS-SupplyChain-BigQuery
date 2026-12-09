-- Project: Enterprise-SCMS-SupplyChain-BigQuery 
-- Layer: Raw data ingestion
-- Script: 03_business_metrics.sql
-- Description: Calculation and aggregation of business metrics & KPIs
-- Author: Supply chain data analyst
-- Date: 2026-10-09

-- ************ --

CREATE TABLE scms_raw_data.scms_metrics_kpis
AS
SELECT Country_Name,transport_mode,COUNT(Shipment_Code) AS total_shipment_count,
round(SUM(transport_cost_usd),2) AS total_shipping_cost_usd,
round(AVG(transport_cost_usd),2) AS avg_cost_per_shipping,
round(SUM(shipment_weight_kg),2) AS total_shipment_weight_kg,
FROM scms_raw_data.scms_cleaned_data
GROUP BY Country_Name,transport_mode
ORDER BY total_shipping_cost_usd DESC;