SELECT
    *
FROM read_csv_auto('data/preprocessed/filled_coord.csv'),

LIMIT 10;


SELECT
    val
FROM read_csv_auto('data/preprocessed/filled_coord.csv'),
     LATERAL (SELECT unnest(regexp_split_to_array("주소", '\s+')) AS val)
WHERE rtrim(val) ~ '(동$|가$|로$|길$)'
LIMIT 10;

SELECT
    val
FROM read_csv_auto('data/preprocessed/filled_coord.csv'),
     LATERAL (SELECT unnest(regexp_split_to_array("주소", '\s+')) AS val)
WHERE rtrim(val) ~ '(동$|가$|로$|길$)'
LIMIT 10;
