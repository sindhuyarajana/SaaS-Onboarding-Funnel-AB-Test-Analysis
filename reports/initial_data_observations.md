# Initial Data Observations — Users Dataset

## Dataset overview
- Total records: 40,000
- Total columns: 6
- Unique users: 40,000
- Duplicate user IDs: 0
- Completely duplicated rows: 0

## Data quality
- Missing country values: 1,134 (2.84%)
- Other columns: No missing values
- Signup date is currently stored as an object data type.

## Initial observations
- Organic is the largest acquisition channel (12,027 users).
- Paid Search is the second-largest channel (11,089 users).
- Mobile users represent approximately 61.9% of registrations.
- The US has the largest number of registered users (15,619).

## Further investigation
- Compare paid conversion across acquisition channels.
- Compare mobile and desktop conversion rates.
- Investigate missing country values.
- Validate whether acquisition volume translates into paying customers.

*Note: These are descriptive observations, not conclusions about business performance.*


## Initial Data Observations — Subscriptions Dataset

### Dataset overview
- Total records: 26,894
- Total columns: 8
- Unique subscription IDs: 26,894
- Unique users: 26,894
- Duplicate subscription IDs: 0
- Duplicate user IDs: 0

### Data quality
- Missing paid_start_date values: 19,371
- Missing end_date values: 4,742
- trial_start_date: No missing values
- All three date columns were initially stored as object data types.
- Date columns successfully converted to datetime64[ns].
- No inconsistencies found between subscription status and paid_start_date.

### Initial observations
- Trial expired subscriptions: 19,371 (72.02%).
- Active subscriptions: 4,742 (17.63%).
- Churned subscriptions: 2,781 (10.34%).
- Standard plan: 18,893 users (70.25%).
- Pro plan: 8,001 users (29.75%).
- Preliminary trial-to-paid conversion rate: 27.97%.

### Further investigation
- Verify whether all users receive a 14-day free trial.
- Compare conversion rates between Standard and Pro plans.
- Analyse recorded payment revenue by subscription plan.
- Compare churn across subscription plans.
- Investigate conversion rates across acquisition channels.

*Note: These are descriptive observations and preliminary metrics, not final conclusions about business performance.*


## Initial Data Observations — Payments Dataset

### Dataset overview
- Total records: 30,429
- Total columns: 4
- Unique payment IDs: 30,429
- Unique paying users: 7,523
- Duplicate payment IDs: 0
- Completely duplicated rows: 0

### Data quality
- No missing values found in any column.
- payment_date is stored as an object data type.
- amount is stored as float64.
- Every payment record has a unique payment ID.

### Initial observations
- $12 payments: 21,155 (69.52%).
- $24 payments: 9,274 (30.48%).
- Average payment amount: $15.66.
- Median payment amount: $12.
- Minimum payment amount: $12.
- Maximum payment amount: $24.
- Total recorded payment amount: $476,436.
- Average payment records per paying user: 4.05.
- Payment records cover the period from 2024-01-15 to 2025-01-15.
- Pro generated $222,576 in total recorded payment amounts.
- Standard generated $253,860 in total recorded payment amounts.
- Average payment amount for Pro: $24.
- Average payment amount for Standard: $12.
- Standard had more payment records (21,155) than Pro (9,274).
- Pro's average payment amount per transaction was twice that of         Standard.
- Pro customers: 2,277.
- Standard customers: 5,246.
- Average payments per Pro customer: 4.07.
- Average payments per Standard customer: 4.03.
- Payment frequency is similar across both subscription plans.
- Monthly payment activity generally increased from January to December 2024.
- December 2024 recorded the highest payment volume (4,919).
- December 2024 recorded the highest total payment amount ($77,100).
- January 2024 recorded 280 payments totalling $4,440.
- January 2025 recorded 351 payments totalling $5,436.
- January 2024 and January 2025 are partial months and should not be directly compared with complete months.

### Monthly payment behaviour
- Repeat-payment rate increased from 58.57% in February 2024 to 94.23% in December 2024.
- December 2024 recorded the highest repeat-payment rate.
- November 2024 showed a small decline compared with October.
- January 2025 was excluded from trend interpretation because it is a partial month.
- These figures measure consecutive-month payment behaviour, not confirmed subscription retention.

*Note: Repeat-payment rate should not be interpreted as subscription retention without validating subscription status and dates.*


## Initial Data Observations — Experiment Assignment Dataset

### Dataset overview
- Total records: 40,000
- Total columns: 4
- Unique users: 40,000
- Experiment name: paywall_onboarding_v1

### Data quality
- Missing values: 0
- Duplicate user IDs: 0
- Each user has one experiment assignment.
- assignment_date was initially stored as an object data type.

### Initial observations
- Variant A: 19,818 users (49.55%).
- Variant B: 20,182 users (50.45%).
- The experiment groups are relatively balanced.
- Experiment assignments cover January 1, 2024 to December 30, 2024.
- Users were assigned throughout the experiment period.
- Assignment dates contain no missing values.
- All 40,000 users were assigned to the experiment on their signup date.
- The difference between signup_date and assignment_date is zero days for every user.
- No users were assigned before or after their recorded signup date.

*Note: Matching dates establish same-day assignment, but do not independently establish the exact sequence of signup and experiment exposure.*


## Initial Data Observations — Events Dataset

### Dataset overview
- Total records: 303,012
- Total columns: 3
- Unique users: 35,071
- Event types: open, feature_use, settings, share

### Data quality
- Missing values: 0
- Completely duplicated rows: 22,525
- event_date was initially stored as an object data type.
- Event dates were converted to datetime64[ns].
- No event_id column is available in this dataset.
- 22,525 rows were identified as exact duplicate records.
- 12,502 distinct users have at least one repeated event record.
- Duplicate records were not removed because the dataset does not contain an event ID or timestamp to distinguish repeated actions from accidental duplicates.
- The events CSV contains no event_id column, although it is listed in the data dictionary.

### Initial observations
- Open events: 151,694 (50.06%).
- Feature use events: 106,006 (35.00%).
- Settings events: 30,252 (9.98%).
- Share events: 15,060 (4.97%).
- Event records cover January 1, 2024 to January 28, 2025.
- 35,071 unique users generated recorded events.

### Additional investigation
- 4,929 registered users have no recorded events.
- Variant A: 2,388 users without events (12.05% of Variant A).
- Variant B: 2,541 users without events (12.59% of Variant B).
- The proportion of users without recorded events is relatively similar across both experiment variants.
- This reduces concern about a large imbalance in missing event records between variants, but does not establish why these users have no recorded events.

### Further investigation
- Investigate completely duplicated event records.
- Determine why 4,929 registered users have no recorded events.
- Compare event activity across experiment variants.
- Investigate user engagement patterns over time.

*Note: Event frequency does not directly measure onboarding success or customer retention.*

## Initial Data Observations — Funnel Stages Dataset

### Dataset overview
- Total records: 4
- Total columns: 3
- Funnel stages: Signup, Trial, Paid, Retained.
- The stage_order column defines the intended funnel sequence.

### Data quality
- Missing values: 0
- stage_order and users are integer columns.
- stage is an object column.
- No missing values were identified.

### Initial observations
- Signup: 40,000 users.
- Trial: 26,894 users.
- Paid: 7,523 users.
- Retained: 4,742 users.
- Preliminary signup-to-trial conversion: 67.24%.
- Preliminary trial-to-paid conversion: 27.97%.
- Preliminary paid-to-retained conversion: 63.01%.
- Preliminary overall signup-to-paid conversion: 18.81%.
- All four funnel stage counts were independently validated against the original datasets.
- Signup count matches unique users in the users dataset.
- Trial count matches unique users in the subscriptions dataset.
- Paid count matches subscriptions with a recorded paid_start_date.
- Retained count matches subscriptions with an active status.
- No discrepancies were found between the funnel summary and the raw datasets.

### Further investigation
- Validate funnel counts against the original datasets.
- Verify the business definition of retained users.
- Investigate user drop-offs between consecutive funnel stages.

*Note: These are preliminary descriptive metrics, not final conclusions about business performance.*

## Initial Data Observations — Cohort Retention Dataset

### Dataset overview
- Total records: 78
- Total columns: 5
- Total cohorts: 12
- Cohort months cover January to December 2024.

### Data quality
- Missing values: 0
- No duplicate cohort_month and month_number combinations.
- No records have active_users greater than cohort_size.
- Maximum difference between recorded and calculated retention rates: approximately 0.00455 percentage points.
- Retention rates appear to be rounded to two decimal places; this requires final confirmation.

### Initial observations
- January 2024 cohort has 12 monthly observations.
- December 2024 cohort has only 1 monthly observation.
- Earlier cohorts have more observed months than later cohorts.
- January cohort retention decreases from 100% in month 0 to 58.57% in month 1, then increases to 62.50% in month 2.
- Retention rates are not necessarily decreasing monotonically.

### Cohort retention methodology

- Cohorts are defined by each customer's first payment month.
- Cohort size represents the number of unique customers whose first payment occurred in that month.
- Active users represent customers from a cohort who made a payment in a particular subsequent month.
- Retention rate is calculated as active users divided by cohort size, multiplied by 100.
- This measures recurring payment activity, not subscription status.
- The incomplete January 2025 cohort is excluded from the retention analysis.

### Further investigation
- Confirm retention-rate rounding.
- Independently reproduce monthly cohort activity using the Events dataset.
- Understand how monthly active users are defined.
- Compare activity retention with subscription retention.

*Note: These are descriptive observations, not final conclusions about customer retention.*

### Initial observations

- The dataset contains 40,000 unique users, with no duplicate user IDs.
- Experiment variants A and B have nearly balanced group sizes.
- Approximately 67.24% of users started a trial.
- Approximately 18.81% of users converted to paid subscriptions.
- Approximately 11.86% of users are marked as retained.
- All converted users have a plan recorded.
- Users with missing plan values are all non-converted users.
- However, 19,371 non-converted users also have a plan recorded, requiring further investigation.
- The `monthly_price` column follows the same pattern as the `plan` column.
- All trial starters have a monthly price recorded.
- Users who did not start a trial have missing monthly prices.
- A recorded monthly price does not necessarily indicate an actual payment or paid conversion.

### Revenue validation

- All non-converted users have zero recorded revenue.
- All converted users have positive recorded revenue.
- Total recorded revenue is $476,436.
- Average revenue per converted user is $63.33.
- Average revenue per registered user is $11.91.
- User-level revenue was compared against the sum of payment records in `payments.csv`.
- All 40,000 users matched exactly, with zero revenue discrepancies.

### Cross-dataset validation

The combined experiments dataset was compared against the original source datasets.

| Column | Original dataset | Mismatches |
|---|---|---:|
| signup_date | users.csv | 0 |
| device | users.csv | 0 |
| country | users.csv | 0 |
| acquisition_channel | users.csv | 0 |
| pre_engagement_7d | users.csv | 0 |
| variant | experiment_assignment.csv | 0 |
| trial_started | subscriptions.csv | 0 |
| converted | subscriptions.csv | 0 |
| retained | subscriptions.csv | 0 |
| revenue | payments.csv | 0 |

All 10 tested columns matched their original source values for all 40,000 users.

The combined dataset is therefore consistent with the original datasets for the fields tested.

*This validation confirms consistency, not the correctness of every business definition or the completeness of the underlying data.*

## Experiment methodology

- Experiment name: paywall_onboarding_v1
- Variant A: Control
- Variant B: Treatment
- Assignment method: Random assignment, according to project documentation.
- Intended allocation: 50% Control and 50% Treatment.
- Actual allocation:
  - A: 19,818 users (49.55%)
  - B: 20,182 users (50.46%)
- All users were assigned on their signup date.
- Exact first-exposure timing is not documented.
- A formal Sample Ratio Mismatch (SRM) test is required.
- The timing of pre_engagement_7d requires clarification before treating it as a pre-experiment covariate.