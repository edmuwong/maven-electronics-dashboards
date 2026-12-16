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

1. **Sharp year-over-year decline.** Revenue was $0.51M (▼75.2% vs Jan 2020) and
   Gross Profit was $0.30M (▼75.1%).
2. **The decline came from order volume, not order value.** Total orders fell 75.1%
   to 256, almost identical to the fall in revenue and gross profit, while AOV was
   $2,003.99 (▼0.5%). Gross margin held at 58.6% (▲0.1 pp).
3. **Broad-based decline.** Every product category and region recorded lower
   revenue than in Jan 2020. United States and Computers remained the largest.
4. **Online share increased.** Online accounted for 29.5% of revenue (▲8.9 pp)
   and 29.6% of gross profit (▲8.7 pp), as online sales (Revenue ▼64.6%,
   Gross Profit ▼64.8%) fell less than the total (▼75.2% and ▼75.1%).
5. **The lower level persisted through 2020.** Monthly revenue was about
   $2.1M–$2.2M in Jan–Feb 2020, versus roughly $0.2M–$0.9M from Mar 2020 to
   Jan 2021 (read from the trend chart: ____ verify). The Mar–Apr 2020 dip partly
   coincides with the order recording gap described above.
6. **Possible context (not verified by the data):** The drop in order volume
   coincides with the outbreak of COVID-19 from March 2020. The dataset does not
   contain information to confirm this link.

## 7. Implications

- Because order volume fell while AOV and gross margin stayed stable, further
  investigation should focus on the number of orders rather than pricing or margin.
- Online sales fell less than offline sales, so the decline in offline orders
  deserves closer analysis.
- The order recording gap should be clarified before interpreting 2020 performance.

## 8. Next Steps

- ____
