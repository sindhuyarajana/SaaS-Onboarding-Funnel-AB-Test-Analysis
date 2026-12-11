## Retention Guardrail Analysis

### Objective
To compare the proportion of assigned users with an active subscription between the control and treatment variants.

### Results

| Metric | Variant A | Variant B |
|---|---:|---:|
| Assigned users | 19,818 | 20,182 |
| Active subscribers | 2,120 | 2,622 |
| Active subscription proportion | 10.70% | 12.99% |

### Statistical Test

Two-proportion z-test (two-sided).

- Z-statistic: -7.0975
- P-value: 1.2701 × 10⁻¹²
- Significance level: 0.05

### Conclusion

Since the p-value is below 0.05, we reject the null hypothesis.

There is strong statistical evidence of a difference in active-subscription proportions between the two variants. Variant B has the higher observed proportion.

**Limitation:** The retained flag represents active subscription status in the dataset, not time-based cohort retention.