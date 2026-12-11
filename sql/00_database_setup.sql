
-- =====================================================
-- SaaS ONBOARDING FUNNEL & A/B TEST ANALYSIS
-- 00. DATABASE SETUP, DATA VALIDATION & CLEANING
-- =====================================================

-- 1. Create and select database
CREATE DATABASE IF NOT EXISTS saas_analytics;

USE saas_analytics;

SELECT DATABASE();

-- 2. Inspect available tables
SHOW TABLES;

-- 3. Validate record counts
SELECT COUNT(*) AS total_users
FROM users;

SELECT COUNT(*) AS total_subscriptions
FROM subscriptions;

SELECT COUNT(*) AS total_experiment_assignments
FROM experiment_assignment;

SELECT COUNT(*) AS total_payments
FROM payments;

-- 4. Inspect subscription data
DESCRIBE subscriptions;

SELECT *
FROM subscriptions
LIMIT 5;

-- 5. Check missing and empty date values
SELECT
    COUNT(*) AS missing_paid_dates
FROM subscriptions
WHERE paid_start_date IS NULL;

SELECT
    COUNT(*) AS empty_paid_dates
FROM subscriptions
WHERE paid_start_date = '';

-- 6. Inspect subscription status distribution
SELECT
    status,
    COUNT(*) AS total_users
FROM subscriptions
GROUP BY status;

-- 7. Clean subscription date columns
-- This table was created during the original data preparation.
-- Do not execute this CREATE TABLE statement again if
-- subscriptions_clean already exists.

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

-- 8. Validate the cleaned table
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
