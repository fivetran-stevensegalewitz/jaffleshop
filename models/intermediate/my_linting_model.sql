-- name this my_linting_model.sql
WITH cte_example AS (
SELECT
a.column1, b.column2, a.column3
FROM
schema.table_a AS a
JOIN
schema.table_b AS b ON a.id = b.id
WHERE
a.condition = 'value'
)
SELECT
cte_example.column1, cte_example.column2, cte_example.column3
FROM
cte_example
ORDER BY
cte_example.column1 DESC