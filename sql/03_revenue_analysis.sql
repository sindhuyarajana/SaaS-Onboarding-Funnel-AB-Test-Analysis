
-- =====================================================
-- SaaS ONBOARDING FUNNEL & A/B TEST ANALYSIS
-- 03. REVENUE ANALYSIS
-- =====================================================

USE saas_analytics;

-- 1. Total recorded payments
SELECT
    COUNT(*) AS total_payment_records,
    COUNT(DISTINCT user_id) AS unique_paying_users,
    SUM(amount) AS total_recorded_revenue
FROM payments;


-- 2. Recorded revenue by experiment variant
SELECT
    ea.variant,

    COUNT(DISTINCT ea.user_id) AS assigned_users,

    SUM(COALESCE(p.amount, 0)) AS total_recorded_revenue,

    ROUND(
        SUM(COALESCE(p.amount, 0))
        / NULLIF(COUNT(DISTINCT ea.user_id), 0),
        2
    ) AS revenue_per_assigned_user

FROM experiment_assignment AS ea

LEFT JOIN payments AS p
    ON ea.user_id = p.user_id

GROUP BY ea.variant
ORDER BY ea.variant;


-- 3. Compare payment records by variant
SELECT
    ea.variant,
    COUNT(p.payment_id) AS payment_records,
    COUNT(DISTINCT p.user_id) AS unique_paying_users,
    SUM(COALESCE(p.amount, 0)) AS total_recorded_revenue

FROM experiment_assignment AS ea

LEFT JOIN payments AS p
    ON ea.user_id = p.user_id

GROUP BY ea.variant
ORDER BY ea.variant;
