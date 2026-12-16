# Maven Global Electronics Retailer </br> Monthly Sales Dashboard

![Dashboard preview](Images/Monthly_Sales_Dashboard.png)

**Interactive dashboard:** [Tableau Public](https://public.tableau.com/views/PortfolioProject_17974274115250/SalesSummary?:language=en-GB&publish=yes&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)</br>
**Tools:** PostgreSQL, Tableau Desktop</br>
**Dataset period:** 1 Jan 2016 – 20 Feb 2021

## 1. Project Overview

An interactive Tableau dashboard that reviews the monthly revenue and gross profit
of a global electronics retailer, with year-over-year comparison and
breakdowns by product category, region and sales channel. Data was loaded and
cleaned in PostgreSQL before visualisation.

**Business questions**
- How did revenue and gross profit change versus the same month last year?</br>
- Which product categories and regions drove the change?</br>
- What share of revenue and gross profit came from online sales, and how did it
  change versus last year?

## 2. Data

- **Source:** ([Maven Analytics – Global Electronics Retailer](https://mavenanalytics.io/data-playground/global-electronics-retailer))</br>
- **Tables used in this dashboard:** sales, products</br>
- **Other tables:** Additional tables (customers, stores, exchange_rates) were imported for future analyses.</br>
- **Data preparation:** CSV files were imported into `staging_*` tables, then
  copied into cleaned tables with converted data types.</br>
- **Metric definitions:**</br>
  - Revenue = Unit Revenue (USD) × Quantity</br>
  - Cost = Unit Cost (USD) x Quantity</br>
  - Gross Profit = Revenue − Cost</br>
  - Gross Margin = Gross Profit ÷ Revenue</br>
  - Average Order Value (AOV) = Revenue ÷ Total Orders</br>
  - Sales channel: `store_key = 0` → Online, otherwise Offline</br>
  - Region: Derived from transaction currency; includes both online and offline sales

## 3. SQL Workflow

| File | Purpose |
|---|---|
| `build_database.sql` | Load raw CSVs into staging tables, then create cleaned tables with converted data types |
| `data_validation.sql` | Validate raw and cleaned data |
| `views.sql` | Create `sales_extended` view with line-level revenue, cost, gross profit and sales channel |

## 4. Dashboard Features

- **Year / Month selectors:** To review any month in the dataset.</br>
- **KPI cards:** Revenue, Gross Profit & Gross Margin, Total Orders and AOV,
  each compared with the same month last year (% change; percentage-point change for margin).</br>
- **Past 13 months trend:** Revenue and Gross Profit, to place the selected month in context.</br>
- **By Category / By Region:** This year vs last year; click a bar to filter the dashboard by Category / Region.</br>
- **Share by Channel:** Online share of Revenue and Gross Profit, with the change in
  percentage points vs last year; click a bar to filter the dashboard by Channel.

**Notes**
- All amounts are in USD.</br>
- All figures reflect combined online and offline sales unless otherwise specified.</br>
- Selecting a month in 2016 displays the trend in the "Past 13 Months Trend" chart from Jan 2016 to the selected month only (under 13 months).</br>
- Selecting a month after Feb 2021 displays the trend in the "Past 13 Months Trend" chart from the prior 13 months up to Feb 2021 only (under 13 months).

## 5. Data Limitations

- No orders are recorded from about 17 Mar to 23 Apr in each year. Mar-Apr totals cover only the recorded days. Review in PostgreSQL confirmed that the gap exists in both the raw and cleaned data, so it was not introduced by the cleaning steps. The cause has not been determined.</br>
- Region is based on transaction currency, not customer or store location.</br>
- Feb 2021 is a partial month (up to 20 Feb 2021), so Jan 2021 is the latest complete month.

## 6. Key Insights – Reviewing Jan 2021

- **Sharp YoY Revenue Drop:** Revenue fell **75.2% YoY to $0.51M** (Gross Profit: **$0.30M, ▼75.1%**), pointing to a major downturn in overall business performance compared to the prior year.</br>
- **Volume-Driven Decline with Consistent Customer Spend:** The drop was driven largely by fewer orders (**256 orders, ▼75.1%**). **AOV stayed flat at $2,003.99 (▼0.5%)** and **gross margin held at 58.6% (▲0.1 pp)**, showing that customers spent a consistent amount per order rather than cutting back on purchase value.</br>
- **Broad-Based Decline Across Segments:** Every product category and region saw lower sales YoY, indicating a market-wide slowdown rather than an isolated issue with a single product or store. The **United States** and **Computers** remained the largest revenue contributors.</br>
- **Loss of Typical Year-End Peak:** Monthly revenue dropped from **$2.1M–$2.2M** (Jan–Feb 2020) to a much lower **$0.2M–$0.9M** range (Mar 2020–Jan 2021), missing the prior Dec–Feb sales peak.</br>
- **Higher Resilience in Online Sales:** Online revenue share however increased by **8.9 pp to 29.5%** (Gross Profit share: **29.6%, ▲8.7 pp**). Continuing a recent multi-month trend, online sales (**▼64.6%**) held up better than in-store sales.</br>
- **Possible COVID-19 Impact:** The sharp drop starting in March 2020 aligns with the COVID-19 outbreak, which likely reduced physical store traffic and pushed more buyers online *(external data is not available in this dataset to confirm this link)*.


## 7. Implications & Recommendations

The Business could focus on recovering order volume while protecting its healthy margins:</br>

- **Focus on Customer Acquisition, Not Price Cuts:** Since customers continued spending ~$2,000 per order and gross margin held steady at 58.6%, the issue is fewer buyers rather than price sensitivity. Instead of broad discounts, invest in targeted promotions or loyalty campaigns to bring back lapsed customers and attract new ones.
- **Strengthen Online Channels While Supporting Key Stores:** Online sales proved more resilient during the downturn and grew to nearly 30% of revenue. The Business could invest more in e-commerce marketing and online checkout experience, while ensuring top-performing physical stores (which still drive 70% of sales) remain well-supported.
- **Prioritize Core Anchors for Faster Recovery:** With the **United States** and **Computers** remaining the largest revenue drivers despite the market-wide drop, recovery budgets and inventory planning could focus here first to stabilize baseline revenue.
