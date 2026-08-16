CREATE SCHEMA IF NOT EXISTS source;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS warehouse;
CREATE SCHEMA IF NOT EXISTS reporting;

-- Use \copy in psql to load CSVs:
-- \copy source.transactional_operations FROM '/path/Transactional_Operations_10000.csv' CSV HEADER;
-- \copy source.web_transactions FROM '/path/Web_Application_Transactions_10000.csv' CSV HEADER;
-- \copy source.iot_telemetry FROM '/path/IoT_Equipment_Telemetry_10000.csv' CSV HEADER;
-- \copy source.erp_finance FROM '/path/ERP_Finance_10000.csv' CSV HEADER;

CREATE TABLE IF NOT EXISTS source.transactional_operations(
 OperationID varchar(30), OperationDateTime timestamp, PortID varchar(10), TerminalID varchar(10),
 VesselID varchar(20), VesselType varchar(50), CargoType varchar(50), CargoVolumeMT numeric,
 BerthWaitingHours numeric, VesselTurnaroundHours numeric, DelayHours numeric,
 EquipmentUtilizationPct numeric, Status varchar(30), LastUpdated timestamp);

CREATE TABLE IF NOT EXISTS source.web_transactions(
 WebTransactionID varchar(30), TransactionDateTime timestamp, Application varchar(50),
 TransactionType varchar(50), PortID varchar(10), TerminalID varchar(10), VesselID varchar(20),
 TruckNumber varchar(30), UserID varchar(20), ProcessingMinutes numeric, Status varchar(30),
 ClientChannel varchar(20));

CREATE TABLE IF NOT EXISTS source.iot_telemetry(
 SensorEventID varchar(30), EventTimestamp timestamp, EquipmentID varchar(20),
 EquipmentType varchar(50), PortID varchar(10), TerminalID varchar(10),
 TemperatureC numeric, VibrationMMs numeric, FuelLevelPct numeric, EngineHours numeric,
 LoadPct numeric, RunningStatus varchar(30));

CREATE TABLE IF NOT EXISTS source.erp_finance(
 JournalID varchar(30), PostingDate timestamp, CompanyCode varchar(10), CostCenter varchar(20),
 Department varchar(80), CustomerID varchar(20), RevenueINR numeric, OperatingCostINR numeric,
 ProfitINR numeric, Currency varchar(5), GLAccount varchar(20), JournalType varchar(30),
 ApprovalStatus varchar(30));
