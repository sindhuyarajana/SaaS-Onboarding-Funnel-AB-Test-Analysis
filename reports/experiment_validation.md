# Experiment Validation

## 1. Sample Ratio Mismatch (SRM) Test

### 1.1 Objective

The objective of the SRM test is to verify whether users were distributed across the control and treatment groups according to the expected 50:50 allocation ratio.

SRM (Sample Ratio Mismatch) helps identify unexpected differences in experiment group sizes that could indicate problems with experiment assignment or data collection.

### 1.2 Expected Allocation

The experiment was designed with an equal allocation ratio.

| Variant | Group | Expected Percentage | Expected Users |
|---|---|---:|---:|
| A | Control | 50% | 20,000 |
| B | Treatment | 50% | 20,000 |
| **Total** | | **100%** | **40,000** |

### 1.3 Observed Allocation

| Variant | Group | Observed Users | Actual Percentage |
|---|---|---:|---:|
| A | Control | 19,818 | 49.545% |
| B | Treatment | 20,182 | 50.455% |
| **Total** | | **40,000** | **100%** |

### 1.4 Statistical Test

A Chi-square goodness-of-fit test was performed to compare the observed allocation against the expected 50:50 ratio.

**Hypotheses**

- **H0 (Null Hypothesis):** The observed user allocation follows the expected 50:50 ratio.
- **H1 (Alternative Hypothesis):** The observed user allocation differs from the expected 50:50 ratio.

**Test Results**

| Metric | Result |
|---|---:|
| Chi-square statistic | 3.3124 |
| P-value | 0.068759 |
| Significance threshold (α) | 0.001 |

### 1.5 Conclusion

Since the p-value (0.068759) is greater than the significance threshold (0.001), we fail to reject the null hypothesis.

No statistically significant Sample Ratio Mismatch was detected. The observed allocation is consistent with the expected 50:50 ratio at the chosen significance level.

### 1.6 Limitations

- This test checks allocation balance but does not prove that randomization was correctly implemented.
- It does not establish whether users actually received the assigned experience.
- Further experiment exposure and tracking validation is required.

**Status:** SRM test completed.

## 2. Pre-Experiment Covariate Timing Validation

### 2.1 Objective

To determine whether `pre_engagement_7d` was measured before or after users were exposed to their assigned experiment variant.

### 2.2 Findings

- The experiment assignment date matches the signup date for all 40,000 users.
- `pre_engagement_7d` represents engagement during the first seven days after signup.
- The available datasets do not contain an exact experiment exposure timestamp.

### 2.3 Limitation

Since the exact exposure timing is unavailable, we cannot confirm whether `pre_engagement_7d` was measured entirely before experiment exposure.

If users were exposed to their assigned onboarding experience on the signup date, this variable could contain post-treatment information.

### 2.4 Analytical Decision

`pre_engagement_7d` will not be used as a baseline covariate in the primary experiment analysis unless its pre-experiment timing can be verified.

**Status:** Timing validation inconclusive due to missing exposure timestamp.

## 3. Experiment Outcome Validation

### 3.1 Objective

To verify whether the experiment outcome variables in the combined dataset are consistent with the original subscriptions dataset.

### 3.2 Validation Approach

The following outcomes were independently derived from the subscriptions dataset and compared with the corresponding columns in the combined experiment dataset:

- `trial_started`
- `converted`
- `retained`

Users without a subscription record were treated as users who had not started a trial, converted, or been retained.

### 3.3 Validation Results

| Outcome | Mismatches | Result |
|---|---:|---|
| Trial started | 0 | Passed |
| Converted | 0 | Passed |
| Retained | 0 | Passed |

### 3.4 Conclusion

All three experiment outcome variables matched the independently derived outcomes from the subscriptions dataset, with zero mismatches across 40,000 users.

This confirms consistency between the combined experiment dataset and the original subscriptions dataset for these outcome variables.

**Limitation:** This validation confirms data consistency but does not independently establish whether the underlying business definitions accurately represent customer behaviour.

**Status:** Experiment outcome validation completed.

## 4. Experiment Group Balance — Acquisition Channel

### 4.1 Objective

To compare the acquisition channel distribution between the control (A) and treatment (B) groups and identify any noticeable differences in user composition.

### 4.2 Results

| Acquisition Channel | A (Control) | B (Treatment) |
|---|---:|---:|
| Email | 9.94% | 10.22% |
| Organic | 30.19% | 29.95% |
| Paid Search | 27.35% | 28.09% |
| Referral | 12.53% | 11.88% |
| Social | 20.00% | 19.86% |

### 4.3 Observations

- Organic and Social distributions are nearly identical across both groups.
- Email and Paid Search have slightly higher proportions in the treatment group.
- Referral has a slightly higher proportion in the control group.
- The largest observed difference is 0.65 percentage points for Referral.

### 4.4 Conclusion

The acquisition channel distributions appear reasonably similar between the control and treatment groups.

No obvious descriptive imbalance was observed. This comparison alone does not establish statistical equivalence or prove successful randomization.

**Status:** Descriptive acquisition channel balance check completed.

## 5. Experiment Group Balance — Device Distribution

### 5.1 Objective

To compare the distribution of mobile and desktop users between the control and treatment groups.

### 5.2 Results

| Device | A (Control) | B (Treatment) |
|---|---:|---:|
| Desktop | 38.32% | 37.88% |
| Mobile | 61.68% | 62.12% |

### 5.3 Observations

- Mobile users represent the majority in both experiment groups.
- Desktop users account for 38.32% of the control group and 37.88% of the treatment group.
- Mobile users account for 61.68% of the control group and 62.12% of the treatment group.
- The observed difference is approximately 0.44 percentage points for both device categories.

### 5.4 Conclusion

The device distribution appears reasonably similar between the control and treatment groups.

No obvious descriptive imbalance was observed. However, this comparison alone does not establish statistical equivalence or prove successful randomization.

**Status:** Descriptive device balance check completed.

## 6. Experiment Group Balance — Country Distribution

### 6.1 Objective

To compare the geographical distribution of users between the control and treatment groups.

Missing country values were retained and categorized as `Unknown` to avoid excluding users from the analysis.

### 6.2 Results

| Country | A (Control) | B (Treatment) |
|---|---:|---:|
| Brazil (BR) | 7.98% | 7.77% |
| Canada (CA) | 9.74% | 9.57% |
| Germany (DE) | 9.48% | 9.68% |
| India (IN) | 19.64% | 19.44% |
| UK | 11.34% | 11.60% |
| US | 38.86% | 39.23% |
| Unknown | 2.96% | 2.71% |

### 6.3 Observations

- US users represent the largest geographical segment in both groups.
- India represents the second-largest segment.
- Country distributions are similar across the two variants.
- Missing country proportions are also relatively similar.
- The largest difference is approximately 0.37 percentage points for the US.

### 6.4 Conclusion

The geographical distribution appears reasonably similar between the control and treatment groups.

No obvious descriptive imbalance was observed. This comparison alone does not establish statistical equivalence or prove successful randomization.

**Status:** Descriptive country balance check completed.

## 7. Statistical Balance Test — Device Distribution

### 7.1 Objective

To statistically examine whether device type is associated with experiment variant.

### 7.2 Test Used

Chi-square test of independence.

### 7.3 Hypotheses

- **H0:** Device type and experiment variant are independent.
- **H1:** Device type and experiment variant are associated.

### 7.4 Results

| Metric | Result |
|---|---:|
| Chi-square statistic | 0.8336 |
| P-value | 0.3612 |
| Degrees of freedom | 1 |
| Significance threshold | 0.05 |

### 7.5 Conclusion

Since the p-value (0.3612) is greater than the significance threshold (0.05), we fail to reject the null hypothesis.

No statistically significant association was detected between device type and experiment variant.

The device distribution appears statistically consistent across the two experiment groups based on this test.

**Status:** Statistical device balance test completed.

## 8. Statistical Balance Test — Acquisition Channel

### 8.1 Objective

To statistically examine whether acquisition channel is associated with experiment variant.

### 8.2 Test Used

Chi-square test of independence.

### 8.3 Hypotheses

- **H0:** Acquisition channel and experiment variant are independent.
- **H1:** Acquisition channel and experiment variant are associated.

### 8.4 Results

| Metric | Result |
|---|---:|
| Chi-square statistic | 6.5145 |
| P-value | 0.1639 |
| Degrees of freedom | 4 |
| Significance threshold | 0.05 |

### 8.5 Conclusion

Since the p-value (0.1639) is greater than the significance threshold (0.05), we fail to reject the null hypothesis.

No statistically significant association was detected between acquisition channel and experiment variant.

The acquisition channel distribution appears statistically consistent across the two experiment groups based on this test.

**Status:** Statistical acquisition channel balance test completed.

## 9. Statistical Balance Test — Country Distribution

### 9.1 Objective

To statistically examine whether country is associated with experiment variant.

### 9.2 Test Used

Chi-square test of independence.

### 9.3 Hypotheses

- **H0:** Country and experiment variant are independent.
- **H1:** Country and experiment variant are associated.

### 9.4 Results

| Metric | Result |
|---|---:|
| Chi-square statistic | 4.6455 |
| P-value | 0.5900 |
| Degrees of freedom | 6 |
| Significance threshold | 0.05 |

### 9.5 Conclusion

Since the p-value (0.5900) is greater than the significance threshold (0.05), we fail to reject the null hypothesis.

No statistically significant association was detected between country and experiment variant.

The country distribution appears statistically consistent across the two experiment groups based on this test.

**Status:** Statistical country balance test completed.

## Paid Conversion — Statistical Significance Test

### Test Used
Two-proportion z-test (two-sided).

### Hypotheses
- **H0:** Paid conversion rates are equal between Variant A and Variant B.
- **H1:** Paid conversion rates are different between Variant A and Variant B.

### Results

| Metric | Variant A | Variant B |
|---|---:|---:|
| Total assigned users | 19,818 | 20,182 |
| Converted users | 3,440 | 4,083 |
| Paid conversion rate | 17.36% | 20.23% |

| Statistical measure | Result |
|---|---:|
| Z-statistic | -7.3517 |
| P-value | 1.9576 × 10⁻¹³ |
| Significance level | 0.05 |

### Conclusion

Since the p-value is significantly below 0.05, we reject the null hypothesis.

There is strong statistical evidence of a difference in paid conversion rates between the two experiment variants. Variant B has the higher observed paid conversion rate.

**Status:** Statistically significant positive conversion result for Variant B. Revenue and retention guardrails still need to be evaluated before making a final business recommendation.