CREATE DATABASE saas_analytics;

USE saas_analytics;

SELECT DATABASE();

RENAME TABLE usersusers TO users;
SELECT COUNT(*) 
FROM users;
SELECT COUNT(*)
FROM subscriptions;

SELECT * FROM subscriptions LIMIT 5;

SELECT COUNT(*) AS missing_paid_dates
FROM subscriptions
WHERE paid_start_date IS NULL;

SELECT status,
	COUNT(*)AS total_users
FROM subscriptions
GROUP BY status;

SELECT COUNT(*) AS empty_paid_dates
FROM subscriptions
WHERE paid_start_date = '';

DESCRIBE subscriptions;

SELECT COUNT(*) FROM users;
SELECT
    trial_start_date,
    paid_start_date,
    end_date
FROM subscriptions
LIMIT 10;

CREATE TABLE subscriptions_clean AS
SELECT
    subscription_id,
    user_id,
    plan,
    monthly_price,
    STR_TO_DATE(trial_start_date, '%m/%d/%y') AS trial_start_date,
    STR_TO_DATE(NULLIF(paid_start_date, ''), '%m/%d/%y') AS paid_start_date,
    STR_TO_DATE(NULLIF(end_date, ''), '%m/%d/%y') AS end_date,
    status
FROM subscriptions;

DESCRIBE subscriptions_clean;

SELECT
    COUNT(*) AS total_records,
    SUM(paid_start_date IS NULL) AS missing_paid_dates,
    SUM(end_date IS NULL) AS missing_end_dates
FROM subscriptions_clean;

SELECT
    COUNT(*) AS paid_users
FROM subscriptions_clean
WHERE paid_start_date IS NOT NULL;


WITH funnel_counts AS (
    SELECT
        (SELECT COUNT(*) FROM users) AS signup_users,

        COUNT(DISTINCT user_id) AS trial_users,

        COUNT(DISTINCT CASE
            WHEN paid_start_date IS NOT NULL THEN user_id
        END) AS paid_users,

        COUNT(DISTINCT CASE
            WHEN status = 'active' THEN user_id
        END) AS active_users

    FROM subscriptions_clean
)

SELECT
    'Signup' AS funnel_stage,
    signup_users AS users,
    NULL AS conversion_from_previous
FROM funnel_counts

UNION ALL

SELECT
    'Trial',
    trial_users,
    ROUND(trial_users * 100.0 / NULLIF(signup_users, 0), 2)
FROM funnel_counts

UNION ALL

SELECT
    'Paid',
    paid_users,
    ROUND(paid_users * 100.0 / NULLIF(trial_users, 0), 2)
FROM funnel_counts

UNION ALL

SELECT
    'Active',
    active_users,
    ROUND(active_users * 100.0 / NULLIF(paid_users, 0), 2)
FROM funnel_counts;

SHOW TABLES;

SELECT COUNT(*) AS total_assignments
FROM experiment_assignment;

SELECT
    variant,
    COUNT(DISTINCT user_id) AS assigned_users
FROM experiment_assignment
GROUP BY variant;

SELECT
    ea.variant,
    COUNT(DISTINCT ea.user_id) AS assigned_users,
    COUNT(DISTINCT CASE
        WHEN sc.paid_start_date IS NOT NULL
        THEN ea.user_id
    END) AS paid_users
FROM experiment_assignment AS ea
LEFT JOIN subscriptions_clean AS sc
    ON ea.user_id = sc.user_id
GROUP BY ea.variant
ORDER BY ea.variant;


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
        / COUNT(DISTINCT ea.user_id),
        2
    ) AS paid_conversion_rate

FROM experiment_assignment AS ea

LEFT JOIN subscriptions_clean AS sc
    ON ea.user_id = sc.user_id

GROUP BY ea.variant
ORDER BY ea.variant;

SELECT COUNT(*) AS total_payments
FROM payments;


SELECT
    ea.variant,

    COUNT(DISTINCT ea.user_id) AS assigned_users,

    SUM(COALESCE(p.amount, 0)) AS total_recorded_revenue,

    ROUND(
        SUM(COALESCE(p.amount, 0))
        / COUNT(DISTINCT ea.user_id),
        2
    ) AS revenue_per_assigned_user

FROM experiment_assignment AS ea

LEFT JOIN payments AS p
    ON ea.user_id = p.user_id

GROUP BY ea.variant
ORDER BY ea.variant;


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
        / COUNT(DISTINCT ea.user_id),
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
        / COUNT(DISTINCT ea.user_id),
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
