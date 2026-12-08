-- Named arguments are unquoted identifiers.
-- https://docs.snowflake.com/en/developer-guide/udf/udf-calling-sql
-- https://github.com/sqlfluff/sqlfluff/issues/9435

SELECT VALUE
FROM T, LATERAL FLATTEN(input => T.ARR, path => 'a', outer => TRUE, recursive => FALSE, mode => 'BOTH');

SELECT GENERATOR(rowcount => 10);

SELECT udf_concatenate_strings(
    first_arg => 'one',
    second_arg => 'two',
    third_arg => 'three'
);

-- Positional arguments come first, then named ones.
SELECT udf_concatenate_strings('one', 'two', third_arg => 'three');

-- Identifier forms the old parameter pattern did not cover.
SELECT my_udf(_arg => 1, arg$ => 2, rowcount=>10);
