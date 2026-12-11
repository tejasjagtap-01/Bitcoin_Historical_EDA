# Bitcoin_Historical_EDA
End-to-end Bitcoin market analysis covering 7.85 million rows of 1-minute historical trading data (2012–2026). Built across three stages: Python (Pandas, Matplotlib, Seaborn) for initial data cleaning and exploratory visuals, SQL for structured querying and trend aggregation, and Power BI for interactive reporting.

## Key Insights from Exploratory Data Analysis (7.85M Rows)

* **Price vs. Coin Volume (`Open` vs. `Volume`):** Massive single-minute coin trades occurred almost exclusively when Bitcoin was priced under $10,000; once prices moved past $20,000, large coin-volume spikes flattened near zero.
* **Multi-Wave Growth (`Close` vs. `Timestamp`):** Bitcoin remained nearly flat during its early years before climbing in distinct market cycles—breaking $60,000 twice and peaking above $120,000.
* **Volume Decline Over Time (`Volume` vs. `Timestamp`):** Peak trading activity (reaching nearly 6,000 BTC in a single minute) happened during the early years (around 2014–2015), tapering off noticeably after 2020.
* **Right-Skewed Price Distribution (`Close` Histogram):** Out of 7.85 million minutes, more than 4.5 million minutes were spent below $12,000, showing that Bitcoin spent most of its history at lower price levels.
* **Feature Correlations (`df.corr()` Heatmap):** 
  * **Price & Time (`0.83`):** Strong upward trend over the 14-year timeline.
  * **Price & Coin Volume (`-0.10`):** Slight inverse relationship—higher prices did not drive higher coin volume.
  * **Price Swing & Dollar Volume (`0.56`):** Higher dollar trading activity moderately aligned with larger 1-minute price swings.
