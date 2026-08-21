SELECT
    (SELECT COUNT(*) FROM staging.transactional_operations) AS staging_rows,
    (SELECT COUNT(*) FROM dw.fact_operations) AS fact_rows;

SELECT COUNT(*) AS unmatched_operations
FROM staging.transactional_operations s
LEFT JOIN dw.fact_operations f ON s.operation_id = f.operation_id
WHERE f.operation_id IS NULL;

SELECT COUNT(*) AS extra_fact_operations
FROM dw.fact_operations f
LEFT JOIN staging.transactional_operations s ON f.operation_id = s.operation_id
WHERE s.operation_id IS NULL;

SELECT operation_id, COUNT(*) AS row_count
FROM dw.fact_operations
GROUP BY operation_id
HAVING COUNT(*) > 1;

SELECT
    (SELECT COALESCE(SUM(cargo_volume_mt),0) FROM staging.transactional_operations) AS staging_cargo_volume,
    (SELECT COALESCE(SUM(cargo_volume_mt),0) FROM dw.fact_operations) AS fact_cargo_volume,
    (SELECT COALESCE(SUM(cargo_volume_mt),0) FROM staging.transactional_operations) -
    (SELECT COALESCE(SUM(cargo_volume_mt),0) FROM dw.fact_operations) AS difference;

SELECT
    (SELECT COALESCE(SUM(berth_waiting_hours),0) FROM staging.transactional_operations) AS staging_berth_waiting_hours,
    (SELECT COALESCE(SUM(berth_waiting_hours),0) FROM dw.fact_operations) AS fact_berth_waiting_hours,
    (SELECT COALESCE(SUM(berth_waiting_hours),0) FROM staging.transactional_operations) -
    (SELECT COALESCE(SUM(berth_waiting_hours),0) FROM dw.fact_operations) AS difference;

SELECT
    (SELECT COALESCE(SUM(vessel_turnaround_hours),0) FROM staging.transactional_operations) AS staging_turnaround_hours,
    (SELECT COALESCE(SUM(vessel_turnaround_hours),0) FROM dw.fact_operations) AS fact_turnaround_hours,
    (SELECT COALESCE(SUM(vessel_turnaround_hours),0) FROM staging.transactional_operations) -
    (SELECT COALESCE(SUM(vessel_turnaround_hours),0) FROM dw.fact_operations) AS difference;

SELECT
    (SELECT COALESCE(SUM(delay_hours),0) FROM staging.transactional_operations) AS staging_delay_hours,
    (SELECT COALESCE(SUM(delay_hours),0) FROM dw.fact_operations) AS fact_delay_hours,
    (SELECT COALESCE(SUM(delay_hours),0) FROM staging.transactional_operations) -
    (SELECT COALESCE(SUM(delay_hours),0) FROM dw.fact_operations) AS difference;

SELECT
    (SELECT COALESCE(SUM(equipment_utilization_pct),0) FROM staging.transactional_operations) AS staging_equipment_utilization,
    (SELECT COALESCE(SUM(equipment_utlization_pct),0) FROM dw.fact_operations) AS fact_equipment_utilization,
    (SELECT COALESCE(SUM(equipment_utilization_pct),0) FROM staging.transactional_operations) -
    (SELECT COALESCE(SUM(equipment_utlization_pct),0) FROM dw.fact_operations) AS difference;

SELECT status, COUNT(*) AS staging_count
FROM staging.transactional_operations GROUP BY status ORDER BY status;

SELECT status, COUNT(*) AS fact_count
FROM dw.fact_operations GROUP BY status ORDER BY status;

SELECT port_id, COUNT(*) AS staging_count
FROM staging.transactional_operations GROUP BY port_id ORDER BY port_id;

SELECT d.port_id, COUNT(*) AS fact_count
FROM dw.fact_operations f JOIN dw.dim_port d ON f.port_key=d.port_key
GROUP BY d.port_id ORDER BY d.port_id;

SELECT terminal_id, COUNT(*) AS staging_count
FROM staging.transactional_operations GROUP BY terminal_id ORDER BY terminal_id;

SELECT d.terminal_id, COUNT(*) AS fact_count
FROM dw.fact_operations f JOIN dw.dim_terminal d ON f.terminal_key=d.terminal_key
GROUP BY d.terminal_id ORDER BY d.terminal_id;

SELECT cargo_type, COUNT(*) AS staging_count
FROM staging.transactional_operations GROUP BY cargo_type ORDER BY cargo_type;

SELECT d.cargo_type, COUNT(*) AS fact_count
FROM dw.fact_operations f JOIN dw.dim_cargo d ON f.cargo_key=d.cargo_key
GROUP BY d.cargo_type ORDER BY d.cargo_type;

SELECT
    COUNT(*) FILTER (WHERE date_key IS NULL) AS null_date_keys,
    COUNT(*) FILTER (WHERE port_key IS NULL) AS null_port_keys,
    COUNT(*) FILTER (WHERE terminal_key IS NULL) AS null_terminal_keys,
    COUNT(*) FILTER (WHERE vessel_key IS NULL) AS null_vessel_keys,
    COUNT(*) FILTER (WHERE cargo_key IS NULL) AS null_cargo_keys
FROM dw.fact_operations;

SELECT
    (SELECT COUNT(*) FROM dw.fact_operations f LEFT JOIN dw.dim_date d ON f.date_key=d.date_key WHERE d.date_key IS NULL) AS orphan_date_keys,
    (SELECT COUNT(*) FROM dw.fact_operations f LEFT JOIN dw.dim_port d ON f.port_key=d.port_key WHERE d.port_key IS NULL) AS orphan_port_keys,
    (SELECT COUNT(*) FROM dw.fact_operations f LEFT JOIN dw.dim_terminal d ON f.terminal_key=d.terminal_key WHERE d.terminal_key IS NULL) AS orphan_terminal_keys,
    (SELECT COUNT(*) FROM dw.fact_operations f LEFT JOIN dw.dim_vessel d ON f.vessel_key=d.vessel_key WHERE d.vessel_key IS NULL) AS orphan_vessel_keys,
    (SELECT COUNT(*) FROM dw.fact_operations f LEFT JOIN dw.dim_cargo d ON f.cargo_key=d.cargo_key WHERE d.cargo_key IS NULL) AS orphan_cargo_keys;
