TRUNCATE TABLE dw.dim_terminal RESTART IDENTITY;

INSERT INTO dw.dim_terminal (terminal_id)
SELECT DISTINCT terminal_id
FROM staging.transactional_operations
WHERE terminal_id IS NOT NULL
ORDER BY terminal_id;
