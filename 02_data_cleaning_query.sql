-- Project: Enterprise-SCMS-SupplyChain-BigQuery 
-- Layer: Raw data cleaning
-- Script: 02_data_cleaning_query.sql
-- Description: Transforming raw data into a clean structured data
-- Author: Supply chain data analyst
-- Date: 2026-10-07

-- ************ --

-- Creating a new table called scms_cleaned_data to store the cleaned data by using raw data table
CREATE TABLE scms_raw_data.scms_cleaned_data
AS SELECT

CAST(id as INT64) as Shipment_Code,

--Removing spaces
TRIM(`Project Code`) as Project_Code,
TRIM(country) as Country_Name,
TRIM(`Vendor INCO Term`) as  Delivery_Term,
TRIM(`Shipment Mode`) as transport_mode,

-- Converting string dates into a proper date format
SAFE_CAST((`PQ First Sent to Client Date`) AS DATE) as client_request_date,
SAFE_CAST((`PO Sent to Vendor Date`) AS DATE) as purchase_order_date,
SAFE_CAST((`Scheduled Delivery Date`) AS DATE) as expected_delivery_date,
SAFE_CAST((`Delivered to Client Date`) AS DATE) as actual_delivery_date,

-- Converting numbers into decimal format
SAFE_CAST(`Weight _Kilograms_` AS FLOAT64) as shipment_weight_kg,
SAFE_CAST(`Freight Cost _USD_` AS FLOAT64) as transport_cost_usd,
SAFE_CAST(`Line Item Value` AS FLOAT64) as total_item_value_usd

FROM scms_raw_data.scms_delivery_history_raw
WHERE `Delivered to Client Date` IS NOT NULL AND `Freight Cost _USD_` IS NOT NULL;


