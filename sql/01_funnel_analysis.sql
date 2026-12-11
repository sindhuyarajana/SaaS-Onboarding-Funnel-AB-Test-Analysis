
-- =====================================================
-- SaaS ONBOARDING FUNNEL & A/B TEST ANALYSIS
-- 01. FUNNEL ANALYSIS
-- =====================================================

USE saas_analytics;

-- Calculate users at each funnel stage
WITH funnel_counts AS (
    SELECT
        (SELECT COUNT(DISTINCT user_id)
         FROM users) AS signup_users,

        COUNT(DISTINCT user_id) AS trial_users,

        COUNT(DISTINCT CASE
            WHEN paid_start_date IS NOT NULL
            THEN user_id
        END) AS paid_users,

        COUNT(DISTINCT CASE
            WHEN status = 'active'
            THEN user_id
        END) AS active_users

    FROM subscriptions_clean
)

-- Display funnel stages and conversion rates
SELECT
    'Signup' AS funnel_stage,
    signup_users AS total_users,
    NULL AS conversion_rate
FROM funnel_counts

UNION ALL

SELECT
    'Trial',
    trial_users,
    ROUND(
        trial_users * 100.0 /
        NULLIF(signup_users, 0), 2
    )
FROM funnel_counts

UNION ALL

SELECT
    'Paid',
    paid_users,
    ROUND(
        paid_users * 100.0 /
        NULLIF(trial_users, 0), 2
    )
FROM funnel_counts

UNION ALL

SELECT
    'Active',
    active_users,
    ROUND(
        active_users * 100.0 /
        NULLIF(paid_users, 0), 2
    )
FROM funnel_counts;
