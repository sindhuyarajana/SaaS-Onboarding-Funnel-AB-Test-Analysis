# SaaS Onboarding Funnel & A/B Test Analysis

## Project Overview

This project analyzes the onboarding and subscription journey of a SaaS product to identify conversion bottlenecks and evaluate the impact of an alternative onboarding experience.

Using Python, SQL, statistical analysis and Power BI, the project investigates user behaviour, funnel performance, A/B test results, revenue patterns and customer segments.

**Note:** This project uses synthetic data for portfolio and analytical practice.

## Business Problem

A subscription-based SaaS company is experiencing user drop-offs throughout its customer onboarding and subscription journey.

The company introduced an alternative onboarding experience and wants to understand whether it improves paid conversion without negatively affecting revenue and subscription performance.

## Project Objectives

- Analyze the user onboarding and subscription funnel.
- Identify conversion bottlenecks.
- Validate the A/B experiment.
- Measure the impact of the alternative onboarding experience.
- Analyze recorded revenue and customer segments.
- Develop actionable business recommendations.

## Tools & Technologies

- Python — Pandas, NumPy, SciPy, Matplotlib
- SQL — MySQL
- Power BI — Power Query, DAX, interactive dashboards
- Jupyter Notebook
- Git and GitHub

## Project Workflow

1. Business understanding
2. Data understanding and validation
3. Data cleaning and preparation
4. Experiment validation
5. Exploratory and business analysis
6. Statistical A/B test analysis
7. SQL analysis
8. Power BI dashboard development
9. Business recommendations

## Key Findings

### Funnel Analysis

| Funnel Stage | Users | Conversion |
|---|---:|---:|
| Signups | 40,000 | — |
| Trial Started | 26,894 | 67.24% |
| Paid | 7,523 | 27.97% |
| Active Subscriptions | 4,742 | 63.03% |

The largest conversion bottleneck occurs between trial activation and paid subscription.

### A/B Test Results

| Metric | Variant A | Variant B |
|---|---:|---:|
| Paid Conversion | 17.36% | 20.23% |
| Recorded Revenue | $212,616 | $263,820 |
| Revenue per Assigned User | $10.73 | $13.07 |

- Absolute paid-conversion lift: **+2.87 percentage points**
- Relative paid-conversion lift: **+16.55%**
- Statistical significance: **p < 0.001**

Variant B showed a statistically significant improvement in paid conversion.

The revenue difference is descriptive and was not independently tested for statistical significance.

## Power BI Dashboard

The interactive report contains three pages:

1. **Executive Overview** — overall KPIs, subscription funnel, experiment conversion and recorded revenue.
2. **Funnel & A/B Test Analysis** — funnel performance, variant comparison and experiment findings.
3. **Customer Segmentation** — conversion and revenue analysis by acquisition channel, device and country.

## Business Recommendations

- Consider a monitored rollout of Variant B.
- Investigate the trial-to-paid conversion bottleneck.
- Review Paid Search acquisition quality and performance.
- Improve the mobile onboarding experience.
- Monitor recorded revenue and subscription activity after rollout.

## Limitations

- The dataset is synthetic.
- Exact experiment exposure timestamps were unavailable.
- Recorded payments are not verified net revenue.
- Revenue differences were not statistically tested.
- Subgroup comparisons are descriptive rather than independently tested.

## Repository Structure

```text
SaaS-Onboarding-Funnel-AB-Test-Analysis/
├── data/
├── notebooks/
├── sql/
├── dashboards/
├── reports/
└── README.md
```

## Conclusion

The analysis found that Variant B improved paid conversion from 17.36% to 20.23%, with a statistically significant result.

The findings support considering a monitored rollout of the alternative onboarding experience while continuing to investigate trial-to-paid drop-off and monitor business performance.