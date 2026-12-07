
{{ config(
    materialized='table',
    alias='DIM_DATE'
) }}

WITH date_spine AS (

    SELECT
        DATEADD(
            DAY,
            ROW_NUMBER() OVER (ORDER BY SEQ4()) - 1,
            '1900-01-01'::DATE
        )::DATE AS FULL_DATE

    FROM TABLE(GENERATOR(ROWCOUNT => 73414))

),

date_attributes AS (

    SELECT
        TO_NUMBER(
            TO_CHAR(FULL_DATE, 'YYYYMMDD')
        ) AS DATE_SK,

        FULL_DATE,

        YEAR(FULL_DATE) AS YEAR_NUMBER,
        QUARTER(FULL_DATE) AS QUARTER_NUMBER,

        MONTH(FULL_DATE) AS MONTH_NUMBER,
        MONTHNAME(FULL_DATE) AS MONTH_NAME,

        DAY(FULL_DATE) AS DAY_OF_MONTH,
        DAYOFYEAR(FULL_DATE) AS DAY_OF_YEAR,

        DAYOFWEEKISO(FULL_DATE) AS DAY_OF_WEEK,
        DAYNAME(FULL_DATE) AS DAY_NAME,

        WEEKISO(FULL_DATE) AS WEEK_OF_YEAR,
        YEAROFWEEKISO(FULL_DATE) AS ISO_WEEK_YEAR,

        TO_CHAR(FULL_DATE, 'YYYY-MM') AS YEAR_MONTH,

        YEAR(FULL_DATE) || '-Q' ||
            QUARTER(FULL_DATE) AS YEAR_QUARTER,

        DATE_TRUNC('MONTH', FULL_DATE)::DATE
            AS MONTH_START_DATE,

        LAST_DAY(FULL_DATE)
            AS MONTH_END_DATE,

        CASE
            WHEN DAYOFWEEKISO(FULL_DATE) IN (6, 7)
            THEN TRUE
            ELSE FALSE
        END AS IS_WEEKEND,

        CASE
            WHEN FULL_DATE = LAST_DAY(FULL_DATE)
            THEN TRUE
            ELSE FALSE
        END AS IS_MONTH_END

    FROM date_spine

    WHERE FULL_DATE <= '2100-12-31'::DATE

)

SELECT *
FROM date_attributes
