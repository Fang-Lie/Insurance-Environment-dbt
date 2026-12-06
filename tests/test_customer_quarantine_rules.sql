
WITH actual AS (

    {{ quarantine_base(
        'customers',
        customer_quarantine_rules(),
        ref('quarantine_test_customers')
    ) }}

),

expected AS (

    SELECT
        COLUMN1 AS first_name,
        COLUMN2 AS expected_reason
    FROM VALUES
        ('John', NULL),
        ('Sarah', 'DUPLICATE_PRIMARY_KEY'),
        ('Michael', 'NULL_PRIMARY_KEY'),
        ('David', 'INVALID_EMAIL'),
        ('Emma', 'FUTURE_DATE_OF_BIRTH'),
        ('James', 'INVALID_EMAIL; FUTURE_DATE_OF_BIRTH')

)

SELECT actual.*

FROM actual
JOIN expected
    ON actual.first_name = expected.first_name

WHERE actual.quarantine_failure_reason
      IS DISTINCT FROM expected.expected_reason

   OR actual.is_quarantined
      IS DISTINCT FROM
      (expected.expected_reason IS NOT NULL)
