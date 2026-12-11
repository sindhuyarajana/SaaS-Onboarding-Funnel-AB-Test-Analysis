
-- =====================================================
-- SaaS ONBOARDING FUNNEL & A/B TEST ANALYSIS
-- 02. A/B TEST ANALYSIS
-- =====================================================

USE saas_analytics;

-- 1. Check experiment assignment distribution
SELECT
    variant,
    COUNT(DISTINCT user_id) AS assigned_users
FROM experiment_assignment
GROUP BY variant
ORDER BY variant;


-- 2. Calculate paid conversion by experiment variant
SELECT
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

LEFT JOIN subscriptions_clean AS sc
    ON ea.user_id = sc.user_id

GROUP BY ea.variant
ORDER BY ea.variant;


-- 3. Compare active subscription rates by variant
SELECT
    ea.variant,

    COUNT(DISTINCT CASE
        WHEN sc.paid_start_date IS NOT NULL
        THEN ea.user_id
    END) AS paid_users,

    COUNT(DISTINCT CASE
        WHEN sc.status = 'active'
        THEN ea.user_id
    END) AS active_users,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN sc.status = 'active'
            THEN ea.user_id
        END) * 100.0
        / NULLIF(
            COUNT(DISTINCT CASE
                WHEN sc.paid_start_date IS NOT NULL
                THEN ea.user_id
            END), 0
        ),
        2
    ) AS active_rate_among_paid

FROM experiment_assignment AS ea

LEFT JOIN subscriptions_clean AS sc
    ON ea.user_id = sc.user_id

GROUP BY ea.variant
ORDER BY ea.variant;
