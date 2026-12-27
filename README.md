# ClassicModels Business Analytics (SQL)

![MySQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)
![VS Code](https://img.shields.io/badge/VS%20Code-007ACC?style=for-the-badge&logo=visual-studio-code&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)

## 1. Introduction

Welcome to **ClassicModels Business Analytics (SQL)** — an end-to-end B2B sales, customer behavior, and revenue intelligence project built entirely in **MySQL**.

Across **16 structured business queries**, this repository simulates the day-to-day analytical work of a Data Analyst: translating raw relational database tables into clear, actionable business insights covering revenue trends, product performance, customer retention, churn risk, and sales team hierarchies.

The goal of this project is to demonstrate clean, readable, production-style SQL that goes beyond basic `SELECT` statements to answer real-world business questions.

---

## 2. Background

The analysis is performed on the widely recognized **ClassicModels** sample database, which models a B2B wholesale retailer specializing in scale model cars (classic cars, motorcycles, planes, ships, trains, trucks, and buses).

The relational schema consists of **8 interconnected tables**:
- **`customers`**: B2B client profiles, geographic regions, credit limits, and assigned sales reps.
- **`orders`**: Order lifecycle records including order dates, required dates, shipped dates, and statuses (`Shipped`, `Cancelled`, etc.).
- **`orderdetails`**: Line-item transaction details (product codes, quantities ordered, and unit prices).
- **`products`**: Product catalog with categories (product lines), buy prices, MSRP, and stock levels.
- **`productlines`**: High-level product line descriptions.
- **`payments`**: Customer payment history, amounts, and transaction dates.
- **`employees`**: Internal sales organization hierarchy (`employeeNumber` and self-referencing `reportsTo`).
- **`offices`**: Global office locations and territories.

---

## 3. Tools I Used

To build, test, and document this project, I used the following stack:

- **MySQL**: Core relational database engine used to write, execute, and optimize all 16 analytical queries.
- **MySQL Workbench**: Used for database setup, schema exploration, and initial query testing.
- **Visual Studio Code (VS Code)**: Primary code editor for organizing, formatting, and refining `.sql` scripts.
- **Git & GitHub**: Version control, documentation, and portfolio hosting.

---

## 4. The Analysis

### 1. Low-Stock Inventory Value Exposure Analysis

#### Problem Statement
Identify which products and product lines currently hold the highest **potential retail value** tied up in existing stock (`quantityInStock` × `MSRP`) and having **less than 1000** units. Understanding both unit counts and dollar exposure helps management prioritize sales pushes, restocking budgets, and promotional clearances.

#### Visual Analysis
![Potential Retail Value by Product Code](Assets/q1_potential_retail_value.png)

*(Ranks all 12 low-stock SKUs by potential retail value, color-coded by product line with exact unit counts annotated on each bar.)*

#### Key Insights & Business Takeaways
- **Total Exposure:** Across **12 SKUs**, there are **5,593 units** in stock representing **$482,429** in potential retail value.
- **Heavy Concentration at the Top:** The top 3 SKUs — **`S18_2795`** (Vintage Cars, $92,475), **`S18_2581`** (Planes, $83,804), and **`S700_1938`** (Ships, $63,832) — account for **$240,111 (49.8%)** of total potential retail value.
- **High Ticket vs. High Volume:**
  - **`S18_2795`** (Vintage Cars) holds the **#1 highest potential value ($92,475)** with just **548 units**, making it a high-value priority.
  - **`S18_2581`** (Planes) carries the **largest physical inventory (992 units)** at **$83,804**, tying up more warehouse space per dollar.
  - **`S12_1099`** (Classic Cars) has only **68 units** left yet still holds **$13,231** in value — worth monitoring closely for stockout risk.
- **Product Line Share:**
  - **Vintage Cars:** $134,522 (**27.9%**, 1,224 units)
  - **Planes:** $127,884 (**26.5%**, 1,543 units)
  - **Ships:** $86,436 (**17.9%**, 1,151 units)
  - **Motorcycles:** $67,739 (**14.0%**, 793 units)
  - **Trucks and Buses:** $52,617 (**10.9%**, 814 units)
  - **Classic Cars:** $13,231 (**2.7%**, 68 units)
- **Actionable Recommendation:** Over **54%** of total potential value sits in **Vintage Cars** and **Planes**. Leadership should push targeted B2B bundles on high-unit SKUs like `S18_2581` while proactively reviewing reorder points for low-quantity, high-value items like `S12_1099` and `S24_2000` (only 15 units remaining).

### 2. Dead Stock / Unassigned Leads Analysis

#### Problem Statement
Identify all customer accounts that currently have a **credit limit of `0.00`** or **no assigned sales representative (`salesRepEmployeeNumber IS NULL`)**, and quantify how these unassigned leads are distributed by country. Surfacing these gaps helps sales leadership prioritize territory ownership and unlock dormant B2B revenue.

#### Visual Analysis
![Unassigned / Zero-Order Customers by Country](Assets/q2_unassigned_customers_by_country.png)

*(Shows the distribution of all 24 unassigned or zero-credit customer accounts across 12 countries, highlighting Germany as the primary concentration hotspot.)*

#### Key Insights & Business Takeaways
- **Total Unassigned / Zero-Credit Accounts:** There are **24 accounts** spread across **12 countries** that currently lack an assigned sales representative or hold a `$0.00` credit limit.
- **Severe Concentration in Germany:** **Germany alone accounts for 10 of the 24 accounts (41.7%)** — 5× more than any other country (including *Natürlich Autos*, *Messner Shopping Network*, *Franken Gifts, Co*, and *Stuttgart Collectable Exchange*).
- **Top 4 Markets Hold Two-Thirds of the Gap:** Just four European markets account for **16 of 24 accounts (66.7%)**:
  - **Germany:** 10 accounts (**41.7%**)
  - **Portugal:** 2 accounts (**8.3%**)
  - **Spain:** 2 accounts (**8.3%**)
  - **Switzerland:** 2 accounts (**8.3%**)
- **Long Tail of Single Accounts:** The remaining **8 accounts (33.3%)** are spread individually across **Ireland, Israel, Netherlands, Poland, Russia, Singapore, South Africa, and the USA** (1 account each).
- **Actionable Recommendation:** Assign a dedicated **EMEA sales rep** to immediately audit and qualify the **10 German accounts** first—converting even a portion of them offers faster ROI than chasing single accounts scattered across 8 separate time zones. Follow up with a secondary outreach pass covering Portugal, Spain, and Switzerland.

### 3. Operational Bottlenecks: Delayed, On-Hold & Disputed Orders

#### Problem Statement
List all orders that were **not shipped on time (`shippedDate > requiredDate`)**, or are currently **`'On Hold'`** or **`'Disputed'`**, along with their order comments so management can identify the exact root cause of fulfillment bottlenecks.

#### Output Record
*(No chart required — since this query isolates a single critical record, a concise table provides maximum clarity.)*

| Order ID | Order Date | Required Date | Shipped Date | Delay (vs. Required) | Total Fulfillment Time | Comments / Root Cause |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **10165** | 2003-10-22 | 2003-10-31 | 2003-12-26 | **56 days late** | **65 days** | Customer's credit limit had been exceeded; held until payment received. |

#### Key Insights & Business Takeaways
- **Single Critical Outlier:** **Order #10165** is the sole fulfillment bottleneck captured in this audit, taking **65 days** from order placement (`2003-10-22`) to shipment (`2003-12-26`)—missing its target delivery date (`2003-10-31`) by **56 days (8 weeks)**.
- **Credit Risk, Not Warehouse Failure:** The delay was **not** a logistics, inventory, or shipping issue. The comments confirm the order was intentionally placed **on hold due to an exceeded credit limit** and released only after payment cleared.
- **Actionable Recommendation:** Implement **automated pre-order credit-limit checks** and Finance escalation alerts before order confirmation so high-value B2B orders do not sit idle for two months tying up allocated stock.

### 4. Pricing Margin Check: Markup Distribution & Extreme Performers

#### Problem Statement
Calculate the profit margin percentage `((MSRP - buyPrice) / MSRP) * 100` for every product in the catalog, analyze the overall margin distribution, and identify the **top 5 highest-margin** and **bottom 5 lowest-margin** products.

#### Visual Analysis
![Pricing Margin Distribution and Top vs Bottom 5 Products](Assets/q4_pricing_margin_analysis.png)

*(Left: Histogram showing the margin distribution across all 110 products with Mean and Median markers. Right: Direct comparison of the 5 highest-margin vs. 5 lowest-margin SKUs.)*

#### Key Insights & Business Takeaways
- **Catalog-Wide Health (110 Products):**
  - **Mean Margin:** **45.76%** | **Median Margin:** **47.00%** | **Std. Dev.:** **8.27%**
  - **Range:** **30% to 60%** (a **30-percentage-point** spread between the lowest- and highest-margin products).
- **Margin Tier Breakdown:**
  - **High Margin (≥ 50%):** **44 products (40.0%)** — healthy pricing power.
  - **Mid Margin (40% – 49%):** **39 products (35.5%)** — core stable catalog.
  - **Low Margin (< 40%):** **27 products (24.5%)** — potential candidates for price/supplier review.
- **Top 5 Highest-Margin Products (59% – 60%):** Four vintage/collector models tie at **60%** — `S18_2625` (*1936 Harley Davidson El Knucklehead*), `S24_3420` (*1937 Horch 930V Limousine*), `S24_4620` (*1961 Chevrolet Impala*), and `S12_3990` (*1970 Plymouth Hemi Cuda*) — followed by `S18_2432` (*1926 Ford Fire Engine*) at **59%**.
- **Bottom 5 Lowest-Margin Products (30% – 31%):** Four SKUs sit at the **30%** floor — `S24_3856` (*1956 Porsche 356A Coupe*), `S18_1889` (*1948 Porsche 356-A Roadster*), `S18_4600` (*1940s Ford truck*), and `S10_4962` (*1962 LanciaA Delta 16V*) — followed by `S700_2466` (*America West Airlines B757-200*) at **31%**.
- **Actionable Recommendation:** High-margin SKUs (`60%`) give ClassicModels strong room to offer **volume discounts or B2B bundles** without hurting profitability. Meanwhile, the bottom 5 SKUs (`30%–31%`, notably Porsche models) should be audited for **supplier cost negotiation** or **MSRP adjustments** to lift them closer to the 47% catalog median.

### 5. True Revenue vs. Cash Collected (Accounts Receivable Audit)

#### Problem Statement
Calculate the total **billed revenue** per customer from `orderdetails` (`quantityOrdered * priceEach`)—explicitly excluding **`'Cancelled'`** orders—and compare it against actual **cash received** in the `payments` table to identify customers with outstanding balances (`Billed Revenue > Total Paid`).

#### Visual Analysis
![Outstanding Balances by Customer](Assets/q5_outstanding_balances.png)

*(Ranks all 16 customers with unpaid balances by total dollars owed, segmented into High, Medium, and Low risk tiers, with the percentage of billed revenue still unpaid annotated on each bar.)*

#### Key Insights & Business Takeaways
- **Portfolio-Level Collection Rate:** Out of **98 active customers**, **82 customers (83.7%)** have paid **100%** of their billed revenue in full. Only **16 customers (16.3%)** carry an open balance.
- **Total Accounts Receivable (AR) Exposure:** The 16 debtors owe a combined **$511,497.20** in unpaid revenue.
- **Heavy Concentration in Top 5 Debtors:** Just 5 customers account for **$288,622.05 (56.4%)** of all outstanding cash:
  - **Customer #450:** **$83,984.89 owed** (**58.5%** of billed revenue unpaid) — #1 largest dollar exposure.
  - **Customer #141:** **$57,885.20 owed** (**7.5%** unpaid) — largest customer overall ($773.6k billed), likely a timing gap rather than default risk.
  - **Customer #382:** **$52,420.07 owed** (**38.1%** unpaid)
  - **Customer #362:** **$50,806.85 owed** (**60.2%** unpaid) — highest unpaid share.
  - **Customer #328:** **$43,525.04 owed** (**53.2%** unpaid)
- **Risk Differentiation (Dollar Owed vs. % Unpaid):** High-volume buyers like **Customer #141** (7.5% unpaid) and **Customer #124** (1.3% unpaid) show strong historical payment discipline. In contrast, **#362 (60.2%)**, **#450 (58.5%)**, and **#328 (53.2%)** have over half of their total billed revenue still outstanding—signaling genuine credit/collection risk.
- **Actionable Recommendation:** Prioritize immediate collections outreach on the three high-percentage debtors (**#450, #362, and #328**, representing **$178,316.78** combined) and consider placing new shipments on temporary credit hold until partial settlements are received.

### 6. Top Revenue-Generating Product Lines

#### Problem Statement
Rank all **7 product lines** by **total revenue generated**, **total units sold**, and **total actual profit** (`(priceEach - buyPrice) * quantityOrdered`) to identify the core revenue engines, margin leaders, and weakest-performing categories.

#### Visual Analysis
![Product Line Revenue, Profit, and Margin](Assets\q6_product_line_performance.png)

*(Left: Total revenue share across all 7 product lines. Right: Total actual profit alongside gross profit margin percentage, highlighting Classic Cars as the primary engine and Motorcycles as the margin leader.)*

#### Key Insights & Business Takeaways
- **Portfolio Totals (7 Product Lines):**
  - **Total Revenue:** **$9,604,190.61** | **Total Units Sold:** **105,516** | **Total Actual Profit:** **$3,825,880.25** (**39.84%** overall margin)
- **Classic Cars Dominate the Business:** **Classic Cars** alone generates **$3.85M (40.1% of total revenue)**, **$1.53M (39.9% of total profit)**, and **35,582 units sold** — more than **2.1×** the revenue of the #2 category.
- **Top 2 Categories Drive Nearly 60% of Everything:** Combined, **Classic Cars** and **Vintage Cars** deliver **$5.65M (58.8% of revenue)** and **$2.26M (59.2% of profit)** on **58,515 units (55.5% of volume)**.
- **Margin & Unit Profit Efficiency:**
  - **Highest Gross Margin:** **Motorcycles** (**41.8%**), followed by **Vintage Cars** (**41.0%**) and **Classic Cars** (**39.6%**).
  - **Highest Profit per Unit:** **Classic Cars** (**$42.89**/unit), followed by **Motorcycles** (**$36.72**) and **Trucks and Buses** (**$36.41**).
  - **Lowest Margin & Unit Profit:** **Trains** (**34.7%** margin, **$23.19**/unit) — nearly half the per-unit profit of Classic Cars.
- **Mid-Tier Dead Heat:** **Motorcycles** ($1.12M), **Trucks and Buses** ($1.02M), and **Planes** ($0.95M) form a tight middle cluster contributing **32.3%** of total revenue. Notably, **Trucks and Buses** beats **Planes** in both revenue and profit despite selling **871 fewer units**.
- **Trains Underperform Significantly:** **Trains** ranks last across every metric — **$188.5K revenue (2.0%)**, **2,818 units (2.7%)**, and **$65.3K profit (1.7%)**.
- **Actionable Recommendation:** Protect stock levels and prioritize marketing spend on **Classic Cars** (highest scale & unit profit) and **Motorcycles** (highest margin at 41.8%). For **Trains**, evaluate repositioning it as a niche bundle add-on or trimming slow-moving SKUs to free up warehouse space.

### 7. Sales Rep Leaderboard: Top Revenue Generators

#### Problem Statement
Rank all **17 sales representatives** by **total sales revenue generated** to identify top performers, benchmark individual contributions against the team average, and spot zero-revenue reps requiring attention or reassignment.

#### Visual Analysis
![Sales Rep Leaderboard](Assets/q7_sales_rep_leaderboard.png)

*(Ranks all 17 sales reps color-coded by performance tier against the $624.4K active rep average, with exact revenue and share-of-total annotated on each bar.)*

#### Key Insights & Business Takeaways
- **Team Totals (17 Sales Reps — 15 Active, 2 Inactive):**
  - **Total Sales Revenue:** **$9,365,336.43** | **Average per Active Rep:** **$624,355.76**
- **The $1M+ Club (Top 2 Reps):**
  - **Gerard Hernandez (#1370):** **$1,211,512.45 (12.9% of total sales)** — nearly **2×** the active rep average.
  - **Leslie Jennings (#1165):** **$1,081,530.54 (11.5% of total sales)**
- **Heavy Concentration at the Top:** The **top 3 reps** (*Gerard Hernandez, Leslie Jennings, and Pamela Castillo*) generate **$3.16M (33.8%)**, and the **top 5 reps** account for **$4.51M (48.1%)** of all sales.
- **Above vs. Below Average Split:** Only **6 of 15 active reps (40%)** beat the **$624.4K** active team average (*Gerard Hernandez, Leslie Jennings, Pamela Castillo, Larry Bott, Barry Jones, and George Vanauf*). The remaining **9 active reps** fall below average, bottoming out at **Leslie Thompson** (**$347.5K**, 3.7%).
- **Two Zero-Revenue Reps Flagged:** **Tom King (#1619)** and **Yoshimi Kato (#1625)** show **$0.00** in recorded sales — either newly onboarded, in non-quota support roles, or unassigned to active accounts.
- **Actionable Recommendation:** Audit **Tom King** and **Yoshimi Kato** immediately to confirm account assignments — if they have capacity, pair them directly with the **24 unassigned leads identified in Problem 2** (especially the 10 German accounts). Simultaneously, document and share best practices from **Gerard Hernandez** and **Leslie Jennings** with the below-average cohort to lift team consistency.

### 8. Shipping Efficiency by Country

#### Problem Statement
Calculate the **average number of days to ship an order** (`DATEDIFF(shippedDate, orderDate)`) for each customer country to evaluate fulfillment speed and pinpoint regions experiencing the slowest delivery turnaround.

#### Visual Analysis
![Shipping Efficiency by Country](Assets/q8_shipping_efficiency_by_country.png)

*(Ranks all countries by average days to ship, segmented into Slow (≥ 5.0 days), Moderate (3.5 – 4.9 days), and Fast (< 3.5 days) tiers against the 3.83-day average, with customer counts labeled on each bar.)*

#### Key Insights & Business Takeaways
- **Global Fulfillment Benchmarks:** Across **22 country rows** (**21 unique countries**), the simple row average is **3.83 days**, and the customer-weighted average is **3.71 days**.
- **Slowest Fulfillment — APAC Concentration:** All three countries exceeding 5 days are in the Asia-Pacific region:
  - **Singapore:** **9.11 days** (2 customers) — nearly **2.4×** slower than the global average.
  - **Japan:** **6.17 days** (2 customers)
  - **Philippines:** **5.33 days** (1 customer)
- **Fastest Fulfillment — European Core:** **Belgium** and **Switzerland** tie for fastest turnaround at exactly **2.00 days**, followed by **Denmark** (**2.43 days**), **New Zealand** (**2.69 days**), and **Austria** (**2.86 days**).
- **High-Volume Core Markets Stay Stable:** The two largest customer bases — **USA** (35 customers, **3.66 days**) and **France** (12 customers, **3.56 days**) — both ship faster than the global average.
- **Data Hygiene Catch (`Norway` Duplicate):** The source `customers` table contains trailing whitespace on **`'Norway  '`**, causing MySQL `GROUP BY` to split it into two separate rows (**3.75 days** for 1 customer vs. **3.60 days** for 2 customers). Applying `TRIM(country)` in production SQL resolves this cleanly into a single row.
- **Actionable Recommendation:** Investigate logistics partners, customs clearance, or carrier handoffs for **Singapore (9.11 days)** and **Japan (6.17 days)**, and apply **`TRIM(country)`** in ETL/reporting views so Norway is never split across dashboards.

### 9. Seasonality & Monthly Revenue Growth (2003 – 2005)

#### Problem Statement
Calculate **total monthly revenue and order counts** across all available years (`2003`, `2004`, and `2005` through May) to uncover seasonal patterns, measure year-over-year (YoY) growth, and pinpoint which month consistently drives the largest spike in orders.

#### Visual Analysis
![Seasonality and Monthly Revenue Trends](Assets/q9_monthly_seasonality.png)

*(Compares monthly revenue trajectories for 2003, 2004, and Jan–May 2005, highlighting the recurring November peak season.)*

#### Key Insights & Business Takeaways
- **November Is the Clear Peak Season:** Both full years show an unmistakable **November surge**:
  - **Nov 2003:** **$965,061.55** (**29 orders**) — **29.7%** of total 2003 revenue in a single month.
  - **Nov 2004:** **$979,291.98** (**33 orders**) — **22.5%** of total 2004 revenue in a single month.
- **Heavy Q4 Dependency:** **October through December** generated **$1.71M (52.7% of full-year revenue)** in 2003 and **$1.91M (43.9%)** in 2004 — showing a massive year-end B2B restocking cycle ahead of the holiday season.
- **Strong Year-over-Year (YoY) Growth Momentum:**
  - **Full Year 2003 → 2004:** Revenue grew **+33.7%** (**$3.25M → $4.34M**), while total orders jumped **+34.9%** (**109 → 147**).
  - **Jan–May 2004 vs. 2003:** **+54.9%** growth.
  - **Jan–May 2005 vs. 2004:** **+48.3%** growth (**$1.77M** across **64 orders** in just 5 months), tracking well ahead of 2004's pace.
- **Actionable Recommendation:** Pre-build warehouse stock and lock in supplier lead times for top-selling categories (**Classic Cars** and **Vintage Cars**) by **late August / September** every year to handle the **2×–4× order spike** in October–November without fulfillment delays.

### 10. Month-over-Month (MoM) Revenue Growth

#### Problem Statement
Using a **CTE (`WITH`)** and the **`LAG()` window function**, display each month's total revenue alongside the previous month's revenue and calculate the exact **Month-over-Month (MoM) percentage growth or drop** to measure sales volatility and momentum.

#### Visual Analysis
![Month-over-Month Revenue Growth and Drop](Assets/q10_mom_revenue_growth.png)

*(Diverging bar chart tracking MoM % changes from 2003 to May 2005 — Emerald green marks positive growth months, Crimson red marks contraction months, and January rows show `N/A` due to partitioning by year.)*

#### Key Insights & Business Takeaways
- **Growth vs. Contraction Ratio:** Out of **26 comparable months**, **16 months (61.5%)** posted positive MoM growth while **10 months (38.5%)** contracted.
- **Explosive Q4 Pre-Holiday Surge (2003 & 2004):**
  - **2003:** Revenue nearly doubled in **October (+99%)** and more than doubled again in **November (+105% — largest MoM jump overall)**, jumping from `$236.7K` in September to `$965.1K` in November.
  - **2004:** Exact same pattern — **October (+76%)** followed by **November (+96%)**, peaking at `$979.3K`.
- **Sharp Post-Peak December Hangover:**
  - **Dec 2003:** **-71%** drop (largest MoM contraction overall: `$965.1K → $276.7K`).
  - **Dec 2004:** **-56%** drop (`$979.3K → $428.8K`) — a slightly softer landing than 2003.
- **Stronger Start in 2005:** Unlike early 2004 (which saw three straight drops from Feb–Apr: **-1%, -25%, -14%**), early 2005 stayed largely positive (**Feb +3%, Mar +13%, Apr -4%, May +28%**), pointing to healthier baseline demand.
- **SQL Note on `PARTITION BY`:** January rows (`2003-01`, `2004-01`, `2005-01`) return `0.00` / `NULL` because `LAG()` was partitioned by year. Dropping `PARTITION BY YEAR` allows continuous cross-year comparison (Dec → Jan).
- **Actionable Recommendation:** Use these MoM swings for **cash flow & inventory planning**—specifically avoiding over-ordering in December/January right after the **-56% to -71% post-November cliff**, while ramping up procurement aggressively in August/September.

### 11. Customer Segmentation: Spend Tiers (`CASE WHEN`)

#### Problem Statement
Categorize all active customers into three revenue tiers using **`CASE WHEN`** — **`VIP`** (`total spend > $100,000`), **`Regular`** (`$50,000 – $100,000`), and **`Low Value`** (`< $50,000`) — to determine how many accounts sit in each tier and what share of total company revenue each segment generates.

#### Visual Analysis
![Customer Segmentation Spend Tiers](Assets/q11_customer_segmentation.png)

*(Left: Compares each tier's share of total customer count against its share of total revenue. Right: Highlights average revenue per customer across all three segments.)*

#### Key Insights & Business Takeaways
- **Total Active Base:** Across **98 customers**, total spend reaches **$9,365,333**.
- **Top-Heavy Revenue Concentration (VIPs):**
  - **VIP (`> $100,000`):** Just **30 customers (30.6% of accounts)** generate **$4,957,512 (53% of total revenue)** — averaging **$165.3K per customer**.
- **Core Stability (Regular):**
  - **Regular (`$50,000 – $100,000`):** **52 customers (53.1% of accounts)** contribute **$3,859,211 (41% of total revenue)** — averaging **$74.2K per customer**.
- **Long Tail (Low Value):**
  - **Low Value (`< $50,000`):** **16 customers (16.3% of accounts)** bring in **$548,610 (6% of total revenue)** — averaging **$34.3K per customer**.
- **The 80/20 Reality:** Nearly **94% of total revenue** comes from the **VIP and Regular** tiers combined (82 accounts). Every single **VIP** account is worth nearly **4.8×** a Low Value account and **2.2×** a Regular account.
- **Actionable Recommendation:** Assign dedicated account management and priority inventory allocation to the **30 VIP accounts** to protect over half of company revenue. Simultaneously, run targeted upsell bundles on the top end of the **52 Regular accounts** to graduate more of them past the `$100K` VIP threshold.

### 12. Top 3 Best-Selling Products per Product Line (`DENSE_RANK()`)

#### Problem Statement
Used the **`DENSE_RANK()`** window function partitioned by `productLine` to identify the **top 3 highest-revenue products** within each of the 7 product lines, helping stakeholders pinpoint category-level flagship SKUs.

#### Visual Analysis
![Top 3 Best-Selling Products per Product Line](Assets/q12_top3_products_per_line.png)

*(Grouped horizontal bar chart displaying the #1, #2, and #3 revenue-generating SKUs within each product line, sorted by combined top-3 category revenue.)*

#### Key Insights & Business Takeaways
- **Combined Top-21 Revenue:** The top 3 products across all 7 categories generate **$2,621,438.30** — roughly **27.3%** of total company revenue (`$9.60M` from PS-6) from just **21 SKUs**.
- **Classic Cars Flagships Lead by a Wide Margin:**
  - **#1 Overall SKU:** **`1992 Ferrari 360 Spider red`** (**$276,839.98**) — nearly **$86.1K** ahead of its own #2 runner-up (`2001 Ferrari Enzo`, `$190,755.86`).
  - **Top 3 Classic Cars Combined:** **$657,613.80** — more than **3.4×** the entire **Trains** top 3 (`$188,532.92`).
- **Category Leader Consistency vs. Tight Races:**
  - **Neck-and-Neck (`Trucks and Buses`):** All 3 top models are virtually tied within **$1,416** of each other — `1958 Setra Bus` (**$119.1K**), `1962 Volkswagen Microbus` (**$118.8K**), and `1964 Mercedes Tour Bus` (**$117.7K**).
  - **Dominant #1 Outliers:** In **Trains** (`Collectable Wooden Train`, `$82.6K`), **Planes** (`1980s Black Hawk Helicopter`, `$145.0K`), and **Ships** (`18th century schooner`, `$112.4K`), the #1 SKU outearns its #2 rival by **32% to 54%**.
- **Actionable Recommendation:** Prioritize zero-stockout safety buffers and promotional spotlights on the seven category leaders—especially **`1992 Ferrari 360 Spider red`**, **`2003 Harley-Davidson Eagle Drag Bike` ($170.7K)**, and **`1980s Black Hawk Helicopter` ($145.0K)**—as losing inventory on a single flagship SKU disproportionately dents category revenue.

### 13. Market Basket Analysis: Product Affinity (`SELF JOIN`)

#### Problem Statement
Identify which two products are most frequently bought together in the exact same order using a **`SELF JOIN`** to eliminate duplicate reversed pairs and self-pairing — uncovering high-affinity combinations for cross-selling and bundling. *(Analysis covers the **top 100 highest-frequency pairs** out of **1,861 total pairs**.)*

#### Visual Analysis
![Market Basket Analysis Product Affinity](Assets/q13_market_basket_analysis.png)

*(Left: Frequency distribution of co-purchase counts across the top 100 pairs. Right: Top 10 "anchor" products appearing across the most high-frequency pairs.)*

#### Key Insights & Business Takeaways
- **Top Co-Purchased Pairs (Peak Affinity):** Two pairs tie for **#1**, bought together **27 times** in the same order:
  - **1934 Ford V8 Coupe** (`S18_2957`) + **18th Century Vintage Horse Carriage** (`S18_3136`)
  - **1964 Mercedes Tour Bus** (`S18_2319`) + **1992 Ferrari 360 Spider red** (`S18_3232`)
- **Distribution Pattern (Flat Top Tier):**
  - Co-purchase counts span **21 to 27 times** across the top 100 pairs.
  - Over half (**51 pairs**) cluster tightly at **22–23 co-purchases**, while peak outliers (**26–27 times**) account for only **7%** (2 pairs at 27, 5 pairs at 26). No single pair dominates orders; demand is distributed across multiple strong combinations.
- **Anchor Products (Cross-Sell Hubs):** **95 unique SKUs** appear across the top 100 pairs, led by:
  - **1957 Chevy Pickup** (`S12_4473`) — appears in **6** top pairs.
  - **1900s Vintage Bi-Plane** (`S24_2841`) — appears in **5** top pairs.
  - Eight additional products (across classic cars, buses, bikes, ships, and planes) appear in **4** pairs each.
- **Niche vs. Cross-Category Buying:** Collectors show tight category clustering (motorcycles: *Ducati / Harley / Yamaha*; ships: *Titanic / Queen Mary / Pont Yacht*; planes: *Corsair / B767 / MD-11S*) alongside unexpected cross-category pairs (e.g., *1964 Mercedes Tour Bus + 1992 Ferrari 360 Spider*, *HMS Bounty + Boeing X-32A JSF*), showing buyers often assemble mixed display collections in a single order.
- **Actionable Recommendation:** Use high-connectivity anchor items like the **1957 Chevy Pickup** (`S12_4473`) and **1900s Vintage Bi-Plane** (`S24_2841`) to drive *"Frequently Bought Together"* recommendations on product pages, and test discounted **cross-category collector bundles** around the top-scoring pairs.

### 14. Customer Retention & Churn Risk (`MIN`, `MAX`, `DATEDIFF`, `CASE WHEN`)

#### Problem Statement
Find the date of each customer's **first order**, their **most recent order**, and the number of **days between their last order and the dataset's maximum order date (`2005-05-31`)**. Flag customers who haven't ordered in **over 180 days** as **`Churn Risk`** to measure retention health and prioritize win-back outreach.

#### Visual Analysis
![Customer Retention and Churn Risk](Assets/q14_customer_retention_churn.png)

*(Left: Histogram of days elapsed since each customer's last order relative to the 180-day churn threshold. Right: Breakdown of the 98-customer base into Active, At-Risk Churn, and Severe Churn tiers.)*

#### Key Insights & Business Takeaways
- **Majority Flagged as Churn Risk:** Across **98 active customers**, **51 accounts (52.0%)** have not placed an order in over 180 days and are flagged as **`Churn Risk`**, while **47 accounts (48.0%)** remain active (`≤ 180 days`).
- **Central Tendency & Spread:** The average gap since a customer's last order is **182.8 days** (median: **183.0 days**), placing the typical customer right on the **180-day churn boundary**. Inactivity spans from **0 days** (ordered on `2005-05-31`, e.g., Customer IDs `119` and `141`) up to **547 days** (~1.5 years).
- **Tiered Churn Breakdown (Right Chart):**
  - **Active (`≤ 180 days`):** **47 customers (48.0%)** — healthy recency.
  - **At-Risk Churn (`181–365 days`):** **37 customers (37.8%)** — recently lapsed within the past year and the strongest candidates for re-engagement.
  - **Severe Churn (`> 365 days`):** **14 customers (14.3%)** — dormant for over a full year, led by Customer **`211`** (**547 days**), **`347`** (**508 days**), **`489`** (**495 days**), **`475`** (**488 days**), and **`473`** (**477 days**).
- **Borderline & One-Time Buyer Flags:**
  - **3 customers** sit just *below* the 180-day cutoff — IDs **`198`** (**179 days**), **`324`** (**179 days**), and **`447`** (**178 days**) — meaning they will flip to `Churn Risk` within days without intervention.
  - Customer **`415`** is a **one-time buyer** (first and most recent order both on `2004-09-15`, **258 days** ago).
- **Actionable Recommendation:** Launch an immediate retention touchpoint for the **3 borderline accounts** (`198`, `324`, `447`) before they cross 180 days. Focus win-back discounts and personalized outreach on the **37 recently lapsed accounts (181–365 days)**—where recovery probability is highest—before deprioritizing the **14 accounts dormant for over a year**.

### 15. Org Chart & Manager Roll-up (`SELF JOIN`, `GROUP BY`)

#### Problem Statement
Using a **`SELF JOIN`** on the `employees` table (`reportsTo`), list every employee alongside their manager's full name and job title to reconstruct the company hierarchy — then calculate how much **total team revenue** each **Sales Manager** oversees.

#### Visual Analysis
![Org Chart and Manager Team Revenue Roll-up](Assets/q15_org_chart_manager_revenue.png)

*(Left: Total team revenue overseen by each manager and their share of the $9.37M total. Right: Average revenue generated per direct Sales Rep to compare team productivity across regions. \*Note: Mary Patterson's figure reflects her sole direct Sales Rep, Mami Nishi, plus her own direct reports rolling up under VP Sales.)*

#### Key Insights & Business Takeaways
- **Company Hierarchy (23 Employees Across 4 Levels):**
  - **Level 1 — Executive:** **Diane Murphy** (`President`, ID `1002`) has no manager (`NULL`).
  - **Level 2 — VPs:** **Mary Patterson** (`VP Sales`, ID `1056`) and **Jeff Firrelli** (`VP Marketing`, ID `1076`) report directly to the President.
  - **Level 3 — Regional Sales Managers:** **William Patterson** (`APAC`, ID `1088`), **Gerard Bondur** (`EMEA`, ID `1102`), and **Anthony Bow** (`NA`, ID `1143`) report to **Mary Patterson** — along with **Mami Nishi** (`Sales Rep`, ID `1621`), who reports directly to VP Sales rather than through a regional manager.
  - **Level 4 — Sales Reps (16 direct + 1 indirect):**
    - **Gerard Bondur (EMEA):** 6 Sales Reps (`1337`, `1370`, `1401`, `1501`, `1504`, `1702`)
    - **Anthony Bow (NA):** 6 Sales Reps (`1165`, `1166`, `1188`, `1216`, `1286`, `1323`)
    - **William Patterson (APAC):** 3 Sales Reps (`1611`, `1612`, `1619`)
    - **Mami Nishi (Sales Rep):** 1 indirect report — **Yoshimi Kato** (`Sales Rep`, ID `1625`)
- **Total Team Revenue Roll-up ($9,365,336 Combined):**
  - **Gerard Bondur (`EMEA`, ID `1102`):** Oversees **$4,384,036 (46.8% of total revenue)** across 6 reps — averaging **$730,673 per rep** (highest total *and* highest per-rep productivity).
  - **Anthony Bow (`NA`, ID `1143`):** Oversees **$3,437,747 (36.7% of total revenue)** across 6 reps — averaging **$572,958 per rep**.
  - **William Patterson (`APAC`, ID `1088`):** Oversees **$1,086,443 (11.6% of total revenue)** across 3 reps — averaging **$362,148 per rep**.
  - **Mary Patterson (`VP Sales`, ID `1056`):** Directly captures **$457,110 (4.9% of total revenue)** from her direct-report Sales Rep line (**Mami Nishi**).
- **Regional Concentration & Productivity Gap:** **EMEA + NA** together drive **83.5%** (**$7.82M**) of total revenue. Even with identical headcounts (6 reps each), **EMEA outperforms NA by +27.5% per rep** (`$730.7K` vs. `$573.0K`) and **more than double APAC's per-rep output** (`$362.1K`).
- **Actionable Recommendation:** Audit **Gerard Bondur's EMEA** sales playbook to replicate high per-rep efficiency across **NA** and **APAC**. Also clean up the reporting edge case where **Mami Nishi** (`1621`) reports directly to **VP Sales** (`1056`) instead of **William Patterson** (`APAC`), and note the typo in `employees.jobTitle` (`"Sale Manager (EMEA)"` vs. `"Sales Manager"`).

---


## 5. What I Learned

Working through this project from scratch sharpened both my technical SQL skills and my analytical mindset:

- **Writing Modular, Readable Queries with CTEs (`WITH`)**: Breaking multi-step business logic into Common Table Expressions instead of messy nested subqueries made debugging and validation significantly easier.
- **Advanced Joins & Self-Joins**: Gained hands-on confidence joining multiple tables accurately without duplicating revenue figures, as well as using **self-joins** on the `employees` table to build managerial org roll-ups.
- **Dynamic Date Logic & Subqueries**: Learned to avoid hardcoded dates in time-based models (such as churn risk) by using scalar subqueries like `(SELECT MAX(orderDate) FROM orders)` so queries remain accurate as new data arrives.
- **Window Functions & Ranking**: Applied window functions such as `DENSE_RANK()` and `LAG()` to handle period-over-period comparisons, rankings, and sequential customer behavior.
- **Data Hygiene & Filtering Edge Cases**: Understood how critical business rules are—for example, explicitly filtering out cancelled orders (`status <> 'Cancelled'`) before aggregating revenue or calculating customer recency.
- **MySQL Syntax Nuances & `GROUP BY` Discipline**: Reinforced best practices around identifier quoting (using backticks `` ` `` for aliases/column names instead of double quotes `"`) and strict `GROUP BY` accuracy.
- **Translating SQL into Business Impact**: Most importantly, shifted focus from *"Does this query run?"* to *"Does this number make sense to a stakeholder?"*

---

## 6. Conclusion

## Conclusion & Strategic Roadmap

Across **15 end-to-end SQL and visual analyses**, this project transforms raw ClassicModels transactional data into an actionable blueprint spanning **revenue growth, inventory risk, collections, customer retention, and sales operations**.

### Big-Picture Takeaways
- **Revenue Is Concentrated & Growing Fast:** Total product-line revenue reached **$9.60M** (`$9.37M` across active assigned accounts), driven heavily by **Classic Cars (40.1%)** and **Vintage Cars (18.7%)**, with annual revenue accelerating **+33.7%** from 2003 to 2004 and tracking **+48.3% YoY** through May 2005.
- **High-Value Accounts & Reps Carry the Business:** Just **30 VIP customers (30.6%)** generate **53% of revenue**, while the **EMEA** and **NA** sales teams combined deliver **83.5%** of all sales — led by **Gerard Bondur's EMEA team** at **$730.7K per rep**.
- **Peak-Season Volatility Demands Early Planning:** **Q4 accounts for 44%–53% of full-year revenue**, with **November surges of +96% to +105% MoM** followed by sharp **December drops (-56% to -71%)**.
- **Immediate Cash, Churn & Coverage Leaks:**
  - **$511.5K** sits unpaid across **16 customers** (with **#450, #362, and #328** holding over half their billed revenue open).
  - **51 of 98 customers (52.0%)** have crossed the **180-day churn threshold**, and **3 borderline accounts** (`#198`, `#324`, `#447`) are days away from flipping.
  - **24 accounts** (10 in **Germany** alone) have no assigned rep or `$0` credit limit, while **2 reps** (**Tom King** and **Yoshimi Kato**) show `$0` in sales.

### Top 5 Prioritized Actions
1. **Reassign Dormant Capacity Immediately (PS 2 × PS 7):** Audit `$0`-revenue reps (**Tom King** and **Yoshimi Kato**) and assign them to the **24 unassigned leads** — prioritizing the **10 German accounts** first for fastest ROI.
2. **Protect Cash Flow & Prevent Repeat Holds (PS 3 × PS 5):** Enforce automated pre-order credit checks (preventing repeats of **Order #10165's 56-day hold**) and escalate collections on high-unpaid-share debtors (**#450, #362, #328**).
3. **Run Targeted Retention & VIP Upsell Campaigns (PS 11 × PS 14):** Reach out immediately to the **3 borderline accounts** (`#198`, `#324`, `#447`), run win-back offers for the **37 recently lapsed accounts (181–365 days)**, and bundle-upsell top **Regular** customers past the `$100K` VIP mark.
4. **Build Pre-Q4 Stock Around Flagships & Anchors (PS 1 × PS 9 × PS 10 × PS 12 × PS 13):** Lock in supplier lead times by **August/September** for the **top 21 category leaders** (27.3% of revenue) and cross-sell anchor SKUs like **`1992 Ferrari 360 Spider red`** and **`1957 Chevy Pickup`**.
5. **Standardize Data Hygiene & Logistics (PS 8 × PS 15):** Investigate **APAC shipping delays** (**Singapore: 9.11 days**, **Japan: 6.17 days**), replicate **EMEA's** sales playbook across NA/APAC, and patch source anomalies (`TRIM(country)` for Norway, `Mami Nishi`'s reporting line, and the `"Sale Manager (EMEA)"` typo).

---

*Built with **MySQL** (CTEs, Window Functions, Self-Joins, Aggregations) and **Python** (Matplotlib visualizations) on the ClassicModels sample database.*

---

## License

This project is licensed under the **MIT License** — feel free to explore, fork, and build upon it.

---

### Author

**Aditya Pathak**  
*B.Tech @ NSUT |*  
- LinkedIn: [ Click Here! ](https://www.linkedin.com/in/aditya-pathak-5o7/)

---
### Declaration
*ALL THE ANALYSIS PART AND GRAPHICAL PART HAS BEEN DONE BY AI. IT MAY CONTAIN SOME DISCREPANCIES. FOR FULL ANALYSIS KINDLY RUN THE CODE IN MYSQL.*
