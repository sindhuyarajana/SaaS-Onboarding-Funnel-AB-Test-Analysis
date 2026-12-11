
-- =====================================================
-- SaaS ONBOARDING FUNNEL & A/B TEST ANALYSIS
-- 04. CUSTOMER SEGMENTATION
-- =====================================================

USE saas_analytics;


-- 1. Paid conversion by acquisition channel and variant
SELECT
    u.acquisition_channel,
    ea.variant,

    COUNT(DISTINCT ea.user_id) AS assigned_users,

    COUNT(DISTINCT CASE
        WHEN sc.paid_start_date IS NOT NULL
        THEN ea.user_id
    END) AS paid_users,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN sc.paid_start_date IS NOT NULL
            THEN ea.user_id
        END) * 100.0
        / NULLIF(COUNT(DISTINCT ea.user_id), 0),
        2
    ) AS paid_conversion_rate

FROM experiment_assignment AS ea

JOIN users AS u
    ON ea.user_id = u.user_id

LEFT JOIN subscriptions_clean AS sc
    ON ea.user_id = sc.user_id

GROUP BY
    u.acquisition_channel,
    ea.variant

ORDER BY
    u.acquisition_channel,
    ea.variant;


-- 2. Paid conversion by device and variant
SELECT
    u.device,
    ea.variant,

    COUNT(DISTINCT ea.user_id) AS assigned_users,

    COUNT(DISTINCT CASE
        WHEN sc.paid_start_date IS NOT NULL
        THEN ea.user_id
    END) AS paid_users,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN sc.paid_start_date IS NOT NULL
            THEN ea.user_id
        END) * 100.0
        / NULLIF(COUNT(DISTINCT ea.user_id), 0),
        2
    ) AS paid_conversion_rate

FROM experiment_assignment AS ea

JOIN users AS u
    ON ea.user_id = u.user_id

LEFT JOIN subscriptions_clean AS sc
    ON ea.user_id = sc.user_id

GROUP BY
    u.device,
    ea.variant

ORDER BY
    u.device,
    ea.variant;
