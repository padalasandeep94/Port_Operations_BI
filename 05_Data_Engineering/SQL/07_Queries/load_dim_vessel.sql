INSERT INTO dw.dim_vessel (vessel_id)
SELECT DISTINCT vessel_id
FROM staging.transactional_operations
WHERE vessel_id IS NOT NULL
ORDER BY vessel_id;
