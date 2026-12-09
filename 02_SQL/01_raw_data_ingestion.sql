-- Project: Enterprise-SCMS-SupplyChain-BigQuery 
-- Layer: Raw data ingestion
-- Script: 01_raw_data_ingestion.sql
-- Description: Transforming raw data into a clean structured data
-- Author: Supply chain data analyst
-- Date: 2026-10-08

-- ************ --

-- Testing colomns and data types of the raw datset
SELECT column_name,data_type FROM scms_raw_data.INFORMATION_SCHEMA.COLUMNS
WHERE table_name= scms_delivery_history_raw;

-- Testing first 100 rows of the raw data
SELECT * FROM scms_raw_data.scms_delivery_history_raw
limit 100;