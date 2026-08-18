-- ============================================================
-- PORT OPERATIONS BI
-- Transactional Operations
-- Data Quality, Relationship & Business-Rule Validation
-- ============================================================


-- ============================================================
-- 1. Candidate Key Validation
-- Expected: duplicate_operation_ids = 0
-- ============================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT operation_id) AS distinct_operation_ids,
    COUNT(*) - COUNT(DISTINCT operation_id) AS duplicate_operation_ids
FROM staging.transactional_operations;


-- ============================================================
-- 2. Required Field NULL Validation
-- Expected: all NULL counts = 0
-- ============================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE operation_id IS NULL) AS operation_id_nulls,
    COUNT(*) FILTER (WHERE port_id IS NULL) AS port_id_nulls,
    COUNT(*) FILTER (WHERE terminal_id IS NULL) AS terminal_id_nulls,
    COUNT(*) FILTER (WHERE vessel_id IS NULL) AS vessel_id_nulls
FROM staging.transactional_operations;


-- ============================================================
-- 3. Terminal → Port Relationship
-- Identifies terminals associated with multiple ports.
-- ============================================================

SELECT
    terminal_id,
    COUNT(DISTINCT port_id) AS port_count
FROM staging.transactional_operations
GROUP BY terminal_id
HAVING COUNT(DISTINCT port_id) > 1
ORDER BY terminal_id;


-- ============================================================
-- 4. Vessel → VesselType Consistency
-- Identifies vessels associated with multiple vessel types.
-- ============================================================

SELECT
    vessel_id,
    COUNT(DISTINCT vessel_type) AS vessel_type_count
FROM staging.transactional_operations
GROUP BY vessel_id
HAVING COUNT(DISTINCT vessel_type) > 1
ORDER BY vessel_id;


-- ============================================================
-- 5. Vessel → Port Relationship
-- Identifies vessels operating across multiple ports.
-- ============================================================

SELECT
    vessel_id,
    COUNT(DISTINCT port_id) AS port_count
FROM staging.transactional_operations
GROUP BY vessel_id
HAVING COUNT(DISTINCT port_id) > 1
ORDER BY vessel_id;


-- ============================================================
-- 6. Vessel → Terminal Relationship
-- Identifies vessels operating across multiple terminals.
-- ============================================================

SELECT
    vessel_id,
    COUNT(DISTINCT terminal_id) AS terminal_count
FROM staging.transactional_operations
GROUP BY vessel_id
HAVING COUNT(DISTINCT terminal_id) > 1
ORDER BY vessel_id;


-- ============================================================
-- 7. CargoType Domain Validation
-- Review all distinct CargoType values.
-- ============================================================

SELECT
    cargo_type,
    COUNT(*) AS record_count
FROM staging.transactional_operations
GROUP BY cargo_type
ORDER BY record_count DESC;


-- ============================================================
-- 8. Status Domain Validation
-- Review all distinct Status values.
-- ============================================================

SELECT
    status,
    COUNT(*) AS record_count
FROM staging.transactional_operations
GROUP BY status
ORDER BY record_count DESC;


-- ============================================================
-- 9. Negative Delay Hours
-- Expected: invalid_negative_delay = 0
-- ============================================================

SELECT
    COUNT(*) AS invalid_negative_delay
FROM staging.transactional_operations
WHERE delay_hours < 0;


-- ============================================================
-- 10. Negative Berth Waiting Hours
-- Expected: invalid_negative_berth_waiting = 0
-- ============================================================

SELECT
    COUNT(*) AS invalid_negative_berth_waiting
FROM staging.transactional_operations
WHERE berth_waiting_hours < 0;


-- ============================================================
-- 11. Negative Vessel Turnaround Hours
-- Expected: invalid_negative_turnaround = 0
-- ============================================================

SELECT
    COUNT(*) AS invalid_negative_turnaround
FROM staging.transactional_operations
WHERE vessel_turnaround_hours < 0;


-- ============================================================
-- 12. Equipment Utilization Percentage
-- Expected: invalid_equipment_utilization = 0
-- Valid range: 0–100
-- ============================================================

SELECT
    COUNT(*) AS invalid_equipment_utilization
FROM staging.transactional_operations
WHERE equipment_utilization_pct < 0
   OR equipment_utilization_pct > 100;


-- ============================================================
-- 13. Negative Cargo Volume
-- Expected: invalid_negative_cargo_volume = 0
-- ============================================================

SELECT
    COUNT(*) AS invalid_negative_cargo_volume
FROM staging.transactional_operations
WHERE cargo_volume_mt < 0;


-- ============================================================
-- 14. Operation Date/Time Validation
-- Expected:
-- total_rows = 10,000
-- null_operation_datetime = 0
-- Min/Max = valid operational dates
-- ============================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE operation_datetime IS NULL
    ) AS null_operation_datetime,
    MIN(operation_datetime) AS min_operation_datetime,
    MAX(operation_datetime) AS max_operation_datetime
FROM staging.transactional_operations;