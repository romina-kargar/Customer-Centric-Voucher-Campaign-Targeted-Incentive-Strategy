# RFM-Based Customer Segmentation & Targeted Incentive Strategy

**RETAIL / COMMERCIAL PLANNING / 2026**

*Piloting an alternative to blanket promotions following a price increase.*

---

## Project Impact

| +81% | +119% | 28.9% |
|:---:|:---:|:---:|
| **Net Sales** | **Units Sold** | **Discount Depth** |
| vs. prior 12 days | vs. prior 12 days | vs. 30% target |

> Discount depth increased from 23% in the preceding 12 days (customers redeeming existing wallet credit only) to 28.9% during the campaign, compared with approximately 47–50% under conventional blanket promotions.

---

## 1. Business Challenge & Hypothesis

Following a price increase, the business needed to stimulate short-term demand without relying on its conventional broad-based promotions, which typically involved discount depths of approximately 47–50% (excluding exceptional Black Friday campaigns).

My hypothesis was that customer purchase behavior, combined with existing loyalty credit, could guide more targeted incentives, stimulate demand, and reduce reliance on deep blanket discounts.

I designed the company's first RFM-based customer incentive campaign as an initial pilot, with a target aggregate discount depth of **30%**.

## 2. Campaign Design & Commercial Guardrails

The campaign ran for 12 days (**1–12 Mordad 1405 / 23 July–3 August 2026**) across physical stores and e-commerce, reaching **181,089 voucher recipients**.

### Campaign Rules

- One-time-use vouchers applicable to bags, footwear, and apparel, including new collections.
- Accessories, leather-care products, outlet items, and products already discounted by 50% or 70% were excluded.
- Vouchers could be combined with existing loyalty wallet credit.
- Customers in the highest wallet-credit tier received a balance reminder and purchase invitation instead of an additional voucher.

### Loyalty Wallet Credit

Cashback accumulated through previous purchases and the loyalty program, rather than prepaid customer funds. Wallet balances were used to determine additional incentive allocation, independently of behavioral segmentation.

---

## 3. Two-Layer Segmentation & Incentive Allocation

I designed a two-layer allocation framework to combine customer behavior with existing loyalty wallet balances.

**Layer 1 — Behavioral Segmentation**

Customers were scored using the RFM framework (Recency, Frequency, Monetary Value) and classified into four behavioral segments.

**Layer 2 — Incentive Allocation**

Within each behavioral segment, customers were further classified according to their remaining loyalty wallet balance. Voucher values were then assigned based on the resulting subgroup.

### Layer 1: Behavioral Segmentation Rules

RFM dimensions were individually scored from 1 to 5 based on the statistical distribution of customer data. Higher scores represent stronger behavioral performance.

| Segment | Behavioral Profile | Score-Based Rules |
|---|---|---|
| **Active Growth** | Active or relatively active customers with repeat-purchase or value potential | R = 3 and (F ≥ 4 or M ≥ 4); or R ≥ 4 and (F ≥ 2 or M ≥ 4) |
| **Reactivation** | Previously valuable or frequent customers with no recent purchase | R ≤ 2 and (F ≥ 3 or M ≥ 4) |
| **Activation** | Newer or ordinary customers whose loyalty is not yet established | R ≤ 2, F ≤ 2, M = 3; or R = 3, F ≤ 3, M ≤ 3; or R ≥ 4, F = 1, M ≤ 3 |
| **At-Risk** | Customers with low recency, frequency, and monetary value | R ≤ 2, F ≤ 2, M ≤ 2 |

### Layer 2: Voucher Allocation Matrix

Voucher values were indexed relative to the highest allocation (100). Actual monetary amounts and wallet-balance thresholds are withheld for confidentiality.

| Wallet Tier | Active Growth | Reactivation | Activation | At-Risk |
|---|---:|---:|---:|---:|
| Low | 100 | 100 | 100 | 100 |
| Mid | 67 | 83 | 67 | 83 |
| High | 50 | 50 | 50 | 50 |
| Very High | Reminder Only | Reminder Only | Reminder Only | Reminder Only |

Each customer received the incentive assigned to their behavioral and wallet-balance subgroup.

The allocation logic prioritized customers with lower existing credit for higher additional voucher values. The mid-credit tier also incorporated behavioral differences.

**Commercial Design Considerations:**

- Rule-based allocation rather than individual-level optimization.
- 30% aggregate discount-depth target.
- No per-transaction discount cap.
- Wallet balance and behavioral segment jointly determined incentive eligibility and value.

---

## 4. Observed Commercial Performance

### Sales Performance

Compared with the preceding 12 days, the campaign delivered:

| Metric | Observed Change |
|---|---:|
| Net Sales | **+81%** |
| Units Sold | **+119%** |

The baseline represented a post-price-increase period without an active promotion.

Sales and unit growth remained consistent with the reported results even when leather-care products were excluded from both measures.

**Measurement limitation:** This is a descriptive before-and-after comparison, not a controlled estimate of incremental campaign impact.

### Discount Depth

| Period / Benchmark | Discount Depth |
|---|---:|
| Preceding 12 days | 23.0% |
| Campaign period | **28.9%** |
| Campaign target | 30.0% |
| Typical blanket promotions | ~47–50% |

Discount depth was calculated as:

`Total Monetary Discounts / Gross Sales`

The calculation was sales-weighted and included redeemed wallet credit. The campaign result was validated against ERP reports and recalculated using underlying sales data.

### Voucher Response & Customer Value

| Metric | Result |
|---|---:|
| Voucher Recipients | 181,089 |
| Voucher Redeemers | 700 |
| Overall Redemption Rate | 0.39% |
| Recorded Buyers | 3,292 |
| Redeemers' Share of Recorded Buyers | 21% |
| Redeemers' Share of Buyers' Net Sales | 38% |
| Net Sales per Redeemer vs. Other Recorded Buyers | ~2.3× |

Despite the low overall redemption rate, voucher redeemers accounted for a disproportionate share of observed sales.

The spending difference describes responding customers and should not be interpreted as additional spending caused by the vouchers.

### Voucher Cost Analysis

| Measure | Result |
|---|---:|
| Redeemed Voucher Value / Allocated Voucher Value | 0.3% |
| Redeemed Voucher Value / (Net Sales + Redeemed Voucher Value) | 4.1% |
| Same Ratio for Voucher Redeemers Only | 10.0% |

These are face-value voucher ratios. Adding redeemed voucher value back to net sales reconstructs sales before the voucher deduction only.

Buyer counts are based on the campaign report.

---

## 5. What the Campaign Revealed

### Behavioral Segment Performance

| Segment | Recipients | Redeemers | Redemption Rate |
|---|---:|---:|---:|
| Active Growth | 23,499 | 262 | **1.11%** |
| Reactivation | 6,478 | 60 | **0.93%** |
| Activation | 70,124 | 193 | **0.28%** |
| At-Risk | 80,988 | 185 | **0.23%** |
| **Total** | **181,089** | **700** | **0.39%** |

Active Growth and Reactivation customers demonstrated higher redemption rates than the other segments.

This suggests that customers with stronger historical purchasing behavior may be more responsive to targeted incentives.

### Wallet Credit: A Promising Response Signal

One of the most notable findings was the relationship between existing wallet balances and voucher redemption.

Customers in the high-credit tier redeemed at approximately **24 times the rate** of customers in the low-credit tier, despite receiving smaller additional vouchers.

This suggests that existing loyalty wallet balances may serve as a valuable targeting signal when designing future incentive strategies.

However, this is an observed association, not evidence of causation. The results also do not isolate the effect of voucher size from other customer characteristics.

---

## 6. Next Iteration: Test, Measure & Refine

The findings provide several opportunities to improve future incentive allocation:

1. **Prioritize high-response segments:** Focus initial testing on Active Growth and Reactivation customers.
2. **Optimize voucher values:** Test minimum effective voucher amounts within comparable behavioral and wallet-balance tiers.
3. **Introduce randomized holdouts:** Measure incremental sales, margin contribution, and return on incentive spend against comparable control groups.
4. **Improve data infrastructure:** Strengthen ERP wallet-data accuracy, SMS delivery visibility, and customer-data integration.
5. **Refine allocation logic:** Use observed redemption behavior to reassess segment priorities and wallet-based incentive rules.

---

## 7. My Role & Contribution

I owned the campaign design and commercial analysis end to end, including:

- Developing the business hypothesis and analytical framework.
- Scoring and classifying customers using RFM.
- Designing the two-layer behavioral and wallet-based segmentation framework.
- Developing the voucher allocation matrix and aggregate discount-depth target.
- Defining campaign eligibility, exclusions, and execution timing.
- Evaluating commercial performance across physical stores and e-commerce.
- Analyzing customer response, voucher redemption, and incentive efficiency.
- Translating findings into strategic recommendations for future campaigns.

---

## Key Takeaway

The pilot established a repeatable, customer-centric incentive allocation framework as an alternative to conventional blanket promotions.

It delivered **81% higher observed net sales and 119% higher unit sales** compared with the preceding 12 days, while maintaining a **28.9% aggregate discount depth**, within the 30% target.

Beyond the immediate commercial results, the analysis identified customer behavioral segments and existing loyalty wallet balances as promising signals for improving future incentive allocation.

**The next step is to move from observed campaign performance to measured incremental impact and profitability through controlled experimentation.**

---

### Methodology & Data Notes

Analysis was based on internal campaign reports, detailed voucher reports, the customer segmentation workbook, ERP discount reporting, and sales-data validation.

- Monetary amounts and wallet thresholds are indexed or expressed as ratios for confidentiality.
- No customer-level personal data is disclosed.
- Sales comparisons are descriptive and not causal estimates.
- Redemption and spending differences should not be interpreted as incremental effects.
- Discount depth includes redeemed wallet credit.
- Buyer counts refer to the campaign report.
