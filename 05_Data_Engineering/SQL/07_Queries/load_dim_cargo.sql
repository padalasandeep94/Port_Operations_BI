INSERT INTO dw.dim_cargo (cargo_type)
SELECT DISTINCT cargo_type
FROM staging.transactional_operations
WHERE cargo_type IS NOT NULL
ORDER BY cargo_type;
