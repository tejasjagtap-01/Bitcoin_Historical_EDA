# Bitcoin Price & Trading History (2012–2026)

> **End-to-End Data Analytics Case Study** | **7.85M+ Records** | **Python • PostgreSQL • Power BI • Figma**

I analyzed **7.85 million 1-minute Bitcoin trading records** across 14 years using **Python**, **SQL (PostgreSQL)**, and **Power BI** to examine how Bitcoin grew from a few dollars to over $120,000. And how market trading behavior evolved along the way.
---

https://github.com/user-attachments/assets/685ce6c8-175a-4724-ae47-5ca5000e0380

---

## Quick Overview

1. **Why It Was Required (Business Problem):** Ingesting 7.85M+ raw 1-minute Bitcoin records caused severe memory bottlenecks, while analysts and exchange operators needed empirical clarity on why raw coin volume appeared to drop during bull markets, when intraday liquidity peaks, and how market volatility behaves across cycles.
2. **How It Was Found (Methodology & Pipeline):** Executed exploratory profiling across 7.85M+ records in Python (`Pandas`/`Seaborn`), bulk-loaded the data into PostgreSQL to pre-aggregate ~39 summary rows via optimized SQL views (`yearly_btc_summary` and `hourly_btc_summary`), and connected them to a custom dark-mode Power BI dashboard.
3. **What It Found (Key Analytical Insights):** Over 4.5M historical minutes occurred below $12,000, and single-minute coin spikes peaked near 6,000 BTC in 2014–2015 before declining. Yet total notional dollar turnover surged past $406B cumulative ($80B+ annual peaks) as prices broke $120K. Intraday liquidity peaks between `13:00 – 16:00 UTC` (2.0M+ BTC/hr) and drops to its lowest window between `02:00 – 05:00 UTC`.
4. **Business Benefits of the Data (Impact):** Demonstrates database-level query pushdown to keep BI dashboards sub-second on commodity hardware, proves exchanges should track notional USD turnover rather than unit coin volume for fee forecasting, and pinpoints exact UTC windows for infrastructure scaling and maintenance.

---

## The Big Discovery

At first glance, Bitcoin trading appeared to slow down in recent years because fewer individual coins were bought and sold each minute. However, comparing **coins traded** against **total dollars spent** solved the puzzle:

* **Early Years (2013–2015):** Bitcoin was inexpensive (under $1,000), so traders moved thousands of coins per minute even though the total dollar value remained relatively small.
* **Recent Years (2021–2026):** As one Bitcoin reached $60,000–$126,000+, participants traded smaller fractions of a coin—while total capital flowing through the market surged into the tens of billions of dollars annually.

---

## Key Findings by Tool

### 1. Python (Exploratory Data Analysis)
* **Price Distribution:** Bitcoin spent more than half of its 14-year history priced under **$12,000** (over 4.5M minutes) before climbing in multi-wave bull cycles.
* **Volume Extremes:** The largest single-minute coin spikes (peaking near **6,000 BTC in 60 seconds**) occurred during 2014–2015 at low price levels, tapering off after 2020.

### 2. SQL / PostgreSQL (Data Modeling & Business Queries)
* **Busiest Time of Day:** Trading volume builds steadily through the day and peaks between **13:00 and 16:00 UTC** (during the European–US market overlap), while **02:00 to 05:00 UTC** represents the quietest liquidity window.
* **Query Pushdown Optimization:** Instead of forcing Power BI to import 7.85 million raw rows, PostgreSQL aggregated the data into two lightweight SQL views (~39 rows total), enabling sub-second dashboard load times.

### 3. Power BI (Interactive Dashboard)
* Designed a custom `2200 × 1100` dark-mode Bitcoin dashboard featuring KPI cards for **All-Time High/Low prices**, **38.30M total coins traded**, and **$406.15B in total dollar volume**, alongside chronological price growth trends, coin-vs-dollar volume comparisons, peak trading hours, and an interactive **Market Year** filter.

---

## Repository Structure

```text
bitcoin-market-analytics/
├── 01_Bitcoin_EDA.ipynb/          # Jupyter Notebook & 5 exploratory visualizations
├── 02_Bitcoin_EDA_SQL.sql/        # PostgreSQL schema, business queries & reporting views
├── 03_powerbi_dashboard/   # Power BI (.pbix), JSON theme, Figma SVG & dashboard preview
└── README.md               # Project documentation & key findings
```

Note: Built in Power BI Desktop. Because public web publishing requires an organizational Power BI Service license, a full-resolution screenshot, an interactive GIF walkthrough, and the source .pbix file are included in /03_powerbi_dashboard for local exploration.
