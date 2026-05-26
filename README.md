# Retail Sales Forecasting Dashboard

![Dashboard](images/dashboard_screenshot.png)

## Project Overview
End-to-end data analysis project on 541,910 real UK e-commerce 
transactions to clean, analyse, forecast, and visualise retail sales.

## Tools Used
- **PostgreSQL** — database setup and 8 business SQL queries
- **Python** (Pandas, Prophet) — data cleaning and forecasting
- **Power BI** — interactive 7-visual dashboard

## Key Results
| Metric | Value |
|---|---|
| Total Revenue | £10,666,702 |
| Total Orders | 19,960 |
| Unique Customers | 4,339 |
| Unique Products | 3,922 |
| Best Month | November 2011 (£1,509,496) |
| Forecast Jan 2012 | £1,186,976 |

## Key Findings
1. **Strong Q4 seasonality** — November revenue 3x higher than February
2. **54.8% of annual revenue** came in the last 6 months of the year
3. **UK dominates** — accounts for ~85% of total revenue
4. **Top customer** placed 209 orders in one year (wholesale buyer)
5. **Average order value stable** at £18–£25 throughout the year
6. **Prophet forecast** predicts £1.1M+ monthly revenue into Q1 2012

## Project Structure

    retail-sales-forecasting/
    ├── data/
    │   ├── monthly_summary.csv
    │   └── forecast.csv
    ├── sql/
    │   ├── 01_monthly_revenue.sql
    │   ├── 02_top_products.sql
    │   ├── 03_revenue_by_country.sql
    │   ├── 04_avg_order_value.sql
    │   ├── 05_repeat_customers.sql
    │   ├── 06_mom_revenue_change.sql
    │   ├── 07_cumulative_revenue.sql
    │   └── 08_data_quality_audit.sql
    ├── notebooks/
    │   └── retail_analysis.ipynb
    ├── dashboard/
    │   └── retail_dashboard.pbix
    └── images/
        └── dashboard_screenshot.png

## Data Source
Online Retail II Dataset — UCI Machine Learning Repository  
541,910 transactions from a UK-based online retailer (2010–2011)

> Note: `retail_clean.csv` is excluded from this repo due to file size. 
> The full cleaning script in `notebooks/retail_analysis.ipynb` 
> regenerates it from the original dataset.

## Limitations
- 13 months of data limits forecast accuracy
- Dataset ends December 9th 2011 (incomplete final month)
- Guest transactions cannot be tracked for repeat behaviour
