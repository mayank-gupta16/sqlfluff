select *
from shopify_cz.order
;

SELECT *
FROM IDENTIFIER('table_name')
;

SELECT *
FROM IDENTIFIER('schema_name' || '.table_name')
;

SELECT IDENTIFIER('col_name'), identifier_suffix(col_name)
FROM my_table
;

SELECT
    IDENTIFIER('my_catalog.shared.my_function')(col_name) AS alias_name,
    IDENTIFIER(:catalog || '.shared.my_function')(col_name) alias_name_2,
    IDENTIFIER('my_function')(col_name)
FROM my_table
;

CREATE OR REFRESH MATERIALIZED VIEW my_view AS
SELECT
    id COLLATE UTF8_LCASE
FROM my_source;
