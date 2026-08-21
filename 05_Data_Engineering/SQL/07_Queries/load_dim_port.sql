INSERT INTO dw.dim_port (port_id)
SELECT DISTINCT port_id
FROM staging.transactional_operations
WHERE port_id IS NOT NULL;
