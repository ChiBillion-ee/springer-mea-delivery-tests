SELECT
    nullIf(trimBoth(ifNull(toString(unit), '')), '') AS unit,

    toStartOfMonth(
        toDateOrNull(
            concat(
                substring(
                    trimBoth(ifNull(toString(reporting_month), '')),
                    1,
                    7
                ),
                '-01'
            )
        )
    ) AS reporting_month,

    nullIf(trimBoth(ifNull(toString(data_item), '')), '') AS data_item,

    lowerUTF8(trimBoth(ifNull(toString(owner), ''))) AS owner,

    nullIf(trimBoth(ifNull(toString(monthly_target), '')), '') AS monthly_target,

    toFloat64OrNull(
        nullIf(trimBoth(ifNull(toString(monthly_target), '')), '')
    ) AS monthly_target_value,

    trimBoth(ifNull(toString(data_source), '')) AS data_source,

    trimBoth(ifNull(toString(submission_frequency), '')) AS submission_frequency,

    lowerUTF8(trimBoth(ifNull(toString(agreement_status), ''))) AS agreement_status,

    trimBoth(ifNull(toString(agreed_by), '')) AS agreed_by,

    agreed_date,
    baserow_row_id,
    ingested_at

FROM {{ source('mea_agreement', 'agreements') }}

WHERE trimBoth(ifNull(toString(unit), '')) != ''
