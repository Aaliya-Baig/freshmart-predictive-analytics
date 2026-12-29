# FreshMart: Revenue Forecasting, Customer Patterns and an A/B Test (Python, R, Excel)

A predictive analytics report for FreshMart, an Ontario grocery chain whose board asked three questions:

1. **Where is revenue heading?**
2. **Are customer patterns predictable enough to plan staffing and inventory?**
3. **Did the new loyalty app checkout actually improve sign-ups?**

**Tools:** Python (pandas, NumPy, SciPy, matplotlib in Google Colab), R (RStudio), Microsoft Excel
**Methods:** time series with moving average, linear trend forecasting, 95% confidence interval, Normal, Binomial and Poisson distributions, two-proportion z-test (A/B test)
**Context:** Group project (5 members), Statistics and Predictive Analytics for Decision-Making, Sheridan College (Fall 2026)

📄 [Read the full report (PDF)](report/FreshMart-Group-Report.pdf)

---

## Key findings

1. **Revenue is growing steadily.** It rose by about **$5,260 a month** (R² = 0.926), and 2024 revenue was about **16% higher** than 2023. The trend forecasts **$451.6K to $462.1K a month** for January to March 2025, though January usually dips after the holiday peak.
2. **Customer patterns are predictable.** 70.5% of baskets fall between $50 and $80. Hours with 15+ premium buyers (11.8%) and weeks with 12+ complaints (11.2%) are normal variation to plan for, not warning signs.
3. **The new checkout works.** Loyalty sign-ups rose from **14% to 18%**, a statistically significant lift (**p = 0.0075**), worth about **$18,000 a year for every 10,000 visitors**.

## Recommendations

1. **Roll out the new checkout in phases,** tracking sign-up rates and member spending monthly to confirm the lift holds beyond the 4-week test.
2. **Plan staffing and stock around the growth trend and the November to December peak.**
3. **Stock premium items for about 15 buyers an hour,** not the average of 11, so shelves don't run empty in regular busy hours.

---

## Python: forecasting and confidence interval

📓 [View the notebook](python/freshmart-forecasting.ipynb)

**Revenue with a 3-month moving average:** steady growth with a holiday spike every December
![Revenue with moving average](images/01-revenue-moving-average.png)

**Trend line and forecast:** ŷ = 319.99 + 5.26 × month, R² = 0.926
![Trend and forecast](images/02-trend-and-forecast.png)

**95% confidence interval for mean monthly revenue (2024):** $398.1K to $429.4K. Narrowing it to ±$5K would take about 118 months of data.
![Confidence interval](images/03-confidence-interval.png)

## R: A/B test of the loyalty app checkout

📜 [View the R script](r/freshmart-ab-test.R)

| | Old checkout (A) | New checkout (B) |
|---|---|---|
| Customers | 1,200 | 1,200 |
| Loyalty sign-ups | 168 (14.0%) | 216 (18.0%) |
| Lift | | +4 percentage points (+28.6%) |
| z-statistic / p-value | | 2.67 / 0.0075 |

![A/B test sign-up rates](images/04-ab-test-signup-rates.png)

The two-proportion z-test is worked through step by step (hypotheses, pooled proportion, standard error, z, p-value) and checked against R's built-in `prop.test()`, which gave the same p-value.

![Z-test in R](images/05-z-test-in-r.png)

## Excel: probability distributions

📊 [Download the workbook](excel/freshmart-distributions.xlsx)

| Question | Distribution | Result |
|---|---|---|
| Share of baskets between $50 and $80 (μ = $62, σ = $14) | Normal | 70.5% |
| Basket value at the 90th percentile | Normal | $79.94 |
| Chance of 15+ premium buyers in an hour (n = 50, p = 0.22) | Binomial | 11.8% |
| Chance of 12+ complaints in a week (λ = 8) | Poisson | 11.2% |

Every answer is calculated with a formula that refers to the parameter cells, with the formula shown next to it.

| Normal | Binomial | Poisson |
|---|---|---|
| ![Normal](images/06-normal-distribution-excel.png) | ![Binomial](images/07-binomial-distribution-excel.png) | ![Poisson](images/08-poisson-distribution-excel.png) |

---

## Limitations

- The straight-line forecast ignores seasonality, so it shows the underlying trend rather than exact monthly values.
- The confidence interval treats 2024 as one stable level, although revenue trended upward through the year.
- The A/B test ran for only 4 weeks across different stores, so part of the lift may be a novelty effect or a store difference.

## What I learned

- **Statistical significance is only half the answer.** The board also needs the business value ($18,000 per 10,000 visitors) and the caveats before rolling anything out.
- **Check that the model fits the data.** A strong R² doesn't make a straight line right for seasonal data.
- **Probability turns "is this unusual?" into a number.** An 11.8% event happens about once every 8 or 9 hours, so it's something to plan for, not a red flag.

*The course dataset is not included.*
