SELECT COUNT(*) AS total_rows, COUNT(dp.port_key) AS matched_ports,
COUNT(*) - COUNT(dp.port_key) AS unmatched_ports
FROM staging.transactional_operations s
LEFT JOIN dw.dim_port dp ON s.port_id = dp.port_id;

SELECT COUNT(*) AS total_rows, COUNT(dt.terminal_key) AS matched_terminals,
COUNT(*) - COUNT(dt.terminal_key) AS unmatched_terminals
FROM staging.transactional_operations s
LEFT JOIN dw.dim_terminal dt ON s.terminal_id = dt.terminal_id;

SELECT COUNT(*) AS total_rows, COUNT(dv.vessel_key) AS matched_vessels,
COUNT(*) - COUNT(dv.vessel_key) AS unmatched_vessels
FROM staging.transactional_operations s
LEFT JOIN dw.dim_vessel dv ON s.vessel_id = dv.vessel_id;

SELECT COUNT(*) AS total_rows, COUNT(dc.cargo_key) AS matched_cargo,
COUNT(*) - COUNT(dc.cargo_key) AS unmatched_cargo
FROM staging.transactional_operations s
LEFT JOIN dw.dim_cargo dc ON s.cargo_type = dc.cargo_type;

SELECT COUNT(*) AS total_rows, COUNT(dd.date_key) AS matched_dates,
COUNT(*) - COUNT(dd.date_key) AS unmatched_dates
FROM staging.transactional_operations s
LEFT JOIN dw.dim_date dd ON CAST(s.operation_datetime AS DATE) = dd.full_date;
