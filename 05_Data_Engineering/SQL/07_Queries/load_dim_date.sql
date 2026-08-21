INSERT INTO dw.dim_date
(date_key, full_date, day_number, month_number, month_name, quarter_number, year_number)
SELECT
    TO_CHAR(d,'YYYYMMDD')::INTEGER,
    d::DATE,
    EXTRACT(DAY FROM d)::INTEGER,
    EXTRACT(MONTH FROM d)::INTEGER,
    TO_CHAR(d,'Month'),
    EXTRACT(QUARTER FROM d)::INTEGER,
    EXTRACT(YEAR FROM d)::INTEGER
FROM generate_series(DATE '2025-01-01', DATE '2026-07-01', INTERVAL '1 day') AS d;
