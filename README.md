# Bitcoin Price & Trading History (2012–2026)

> **End-to-End Data Analytics Case Study** | **7.85M+ Records** | **Python • PostgreSQL • Power BI • Figma**

I analyzed **7.85 million 1-minute Bitcoin trading records** across 14 years using **Python**, **SQL (PostgreSQL)**, and **Power BI** to examine how Bitcoin grew from a few dollars to over $120,000. And how market trading behavior evolved along the way.




**Note: Built in Power BI Desktop. Because public web publishing requires an organizational Power BI Service license, a full-resolution screenshot, an interactive GIF walkthrough, and the source .pbix file are included in /03_powerbi_dashboard for local exploration.**

---

https://github.com/user-attachments/assets/685ce6c8-175a-4724-ae47-5ca5000e0380

---

## Repository Structure

```text
bitcoin-market-analytics/
├── 01_Bitcoin_EDA.ipynb/          # Jupyter Notebook & 5 exploratory visualizations
├── 02_Bitcoin_EDA_SQL.sql/        # PostgreSQL schema, business queries & reporting views
├── 03_powerbi_dashboard/   # Power BI (.pbix), JSON theme, Figma SVG & dashboard preview
└── README.md               # Project documentation & key findings
```

---

## Quick Overview

1. **Why It Was Required (Business Problem):** Ingesting 7.85M+ raw 1-minute Bitcoin records caused severe memory bottlenecks, while analysts and exchange operators needed empirical clarity on why raw coin volume appeared to drop during bull markets, when intraday liquidity peaks, and how market volatility behaves across cycles.

2. **How It Was Found (Methodology & Pipeline):** Executed exploratory profiling across 7.85M+ records in Python (`Pandas`/`Seaborn`), bulk-loaded the data into PostgreSQL to pre-aggregate ~39 summary rows via optimized SQL views (`yearly_btc_summary` and `hourly_btc_summary`), and connected them to a custom dark-mode Power BI dashboard.

3. **What It Found (Key Analytical Insights):** Over 4.5M historical minutes occurred below $12,000, and single-minute coin spikes peaked near 6,000 BTC in 2014–2015 before declining. Yet total notional dollar turnover surged past $406B cumulative ($80B+ annual peaks) as prices broke $120K. Intraday liquidity peaks between `13:00 – 16:00 UTC` (2.0M+ BTC/hr) and drops to its lowest window between `02:00 – 05:00 UTC`.

4. **Business Benefits of the Data (Impact):** Demonstrates database-level query pushdown to keep BI dashboards sub-second on commodity hardware, proves exchanges should track notional USD turnover rather than unit coin volume for fee forecasting, and pinpoints exact UTC windows for infrastructure scaling and maintenance.

---

## End-to-End Data Analytics Case Study

### The Big Discovery

At first glance, it looked like Bitcoin trading slowed down in recent years because fewer individual coins were being bought and sold each minute. However, comparing coins traded against total dollars spent solved the puzzle:

* **Early Years (2013 – 2015):** Bitcoin was cheap (under $1,000), so people traded thousands of coins at a time, even though the total dollar amount was small.
* **Recent Years (2021 – 2026):** Because one Bitcoin became so expensive ($60,000–$126,000+), people traded smaller fractions of a coin, but the total money flowing through the market jumped into the tens of billions of dollars.

---

### What Each Tool Found

* **Python (Exploring the Data):**
  * Bitcoin spent more than half of its 14-year history priced under $12,000 before shooting up in major waves.
  * The biggest single-minute coin spikes (nearly 6,000 BTC in 60 seconds) happened back in 2014–2015 when prices were low.
  
* **SQL / PostgreSQL (Organizing & Answering Business Questions):**
  * **Busiest Time of Day:** Trading activity builds up throughout the day and peaks between 1:00 PM and 4:00 PM UTC (when European and US markets overlap), while 2:00 AM to 5:00 AM UTC is the quietest window.
  * **Faster Performance:** Instead of forcing Power BI to load 7.85 million heavy rows, SQL summarized the data into two tiny views (~39 rows total), making the dashboard load in under a second.
  
* **Power BI (Interactive Dashboard):**
  * Brought everything together onto a dark-mode Bitcoin dashboard showing all-time high/low prices, 38.30M total coins traded, $406.15B in total money traded, yearly growth trends, and peak trading hours—with a year filter to explore any market cycle.

---

### Takeaway

Looking only at the number of coins traded makes the market look quiet, but looking at total dollars traded shows Bitcoin grew into a massive global financial market with clear daily rush hours that exchanges can use to plan server maintenance and customer support.

---

* ## 👤 Contact & Connect

This end-to-end pipeline and analytical report was developed by **Tejas Jagtap**. 

I am a **Data Analytics learner** focused on bridging the gap between robust data infrastructure and executive decision-making. I specialize in designing clean ETL architectures, authoring complex server-side analytical data models, and translating tracking metrics into high-impact interactive visual stories.

* **Core Competencies:** Full-Stack Data Engineering, Database Modeling (SQL/PostgreSQL), Python Automation, UI/UX Dashboard Design (Power BI).
* **📬 Let's Connect:** www.linkedin.com/in/tejasjagtap01 
* **GitHub:** https://github.com/tejasjagtap-01
* Portfolio/Website:  https://www.datascienceportfol.io/tejasjagtap/projects/7

## 📜 License
This project is licensed under the MIT License - see the LICENSE file for details.
