SELECT
    *
FROM
    read_csv ('data/preprocessed/filled_coord.csv')
WHERE
    "위도" IS NULL
    OR "경도" IS NULL
