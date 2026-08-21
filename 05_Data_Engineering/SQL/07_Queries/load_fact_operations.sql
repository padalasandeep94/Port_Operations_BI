INSERT INTO dw.fact_operations
(operation_id, date_key, port_key, terminal_key, vessel_key, cargo_key,
 cargo_volume_mt, berth_waiting_hours, vessel_turnaround_hours, delay_hours,
 equipment_utlization_pct, status, last_updated)
SELECT
    s.operation_id, dd.date_key, dp.port_key, dt.terminal_key, dv.vessel_key, dc.cargo_key,
    s.cargo_volume_mt, s.berth_waiting_hours, s.vessel_turnaround_hours, s.delay_hours,
    s.equipment_utilization_pct, s.status, s.last_updated
FROM staging.transactional_operations s
JOIN dw.dim_date dd ON CAST(s.operation_datetime AS DATE) = dd.full_date
JOIN dw.dim_port dp ON s.port_id = dp.port_id
JOIN dw.dim_terminal dt ON s.terminal_id = dt.terminal_id
JOIN dw.dim_vessel dv ON s.vessel_id = dv.vessel_id
JOIN dw.dim_cargo dc ON s.cargo_type = dc.cargo_type;
