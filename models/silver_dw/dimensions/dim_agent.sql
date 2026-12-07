
{{ config(
    materialized='table',
    alias='DIM_AGENT'
) }}

WITH agents AS (

    SELECT *
    FROM {{ ref('slv_clean_agents') }}
    WHERE _FIVETRAN_DELETED = FALSE

),

branches AS (

    SELECT *
    FROM {{ ref('slv_clean_branches') }}
    WHERE _FIVETRAN_DELETED = FALSE

),

agencies AS (

    SELECT *
    FROM {{ ref('slv_clean_agencies') }}
    WHERE _FIVETRAN_DELETED = FALSE

)

SELECT
    {{ generate_surrogate_key('AGENT', 'a.ID') }}
        AS AGENT_SK,

    a.ID AS AGENT_ID,

    TRIM(a.FIRST_NAME) AS FIRST_NAME,
    TRIM(a.LAST_NAME) AS LAST_NAME,

    TRIM(
        COALESCE(a.FIRST_NAME, '') || ' ' ||
        COALESCE(a.LAST_NAME, '')
    ) AS AGENT_FULL_NAME,

    LOWER(TRIM(a.EMAIL)) AS EMAIL,
    a.PHONE,
    a.HIRE_DATE,

    TRIM(a.LICENSE_NUMBER)
        AS AGENT_LICENSE_NUMBER,

    a.BRANCH_ID,
    TRIM(b.NAME) AS BRANCH_NAME,

    b.AGENCY_ID,
    TRIM(ag.NAME) AS AGENCY_NAME,

    ag.LICENSE_NUMBER
        AS AGENCY_LICENSE_NUMBER,

    a._FIVETRAN_SYNCED AS SOURCE_SYNCED_AT,

    CURRENT_TIMESTAMP() AS DW_LOADED_AT

FROM agents a

LEFT JOIN branches b
    ON a.BRANCH_ID = b.ID

LEFT JOIN agencies ag
    ON b.AGENCY_ID = ag.ID
