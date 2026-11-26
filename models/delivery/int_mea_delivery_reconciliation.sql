SELECT
    a.unit,
    a.reporting_month,
    a.data_item,
    a.monthly_target,

    nullIf(r.actual_result, 0) AS actual_result,

    CASE
        WHEN r.business_unit = '' THEN NULL
        ELSE r.actual_result - a.monthly_target
    END AS delivery_variance,

    CASE
        WHEN r.business_unit = '' THEN 'MISSING'
        WHEN r.actual_result >= a.monthly_target THEN 'MET'
        ELSE 'BELOW_TARGET'
    END AS delivery_status

FROM mea_agreement.agreements AS a

LEFT JOIN unit_a.actuals_raw AS r
    ON a.unit = r.business_unit
    AND a.reporting_month = r.month_start
    AND a.data_item = r.metric