-- ============================================================================
-- TABLE SETUP & SANITY CHECKS
-- ============================================================================

CREATE TABLE btc_prices(
	Timestamp BIGINT,
	Open NUMERIC,
	High NUMERIC,
	Low NUMERIC,
	Close NUMERIC,
	Volume NUMERIC
);


SELECT * FROM btc_prices LIMIT 20


SELECT COUNT(*) FROM btc_prices

-- ============================================================================
-- SECTION 1: CORE DATA EXPLORATION & SUMMARY QUERIES
-- ============================================================================

--1. The Overall Market Summary ?
--Confirms the exact same describe() numbers from Python inside SQL.
SELECT 
	COUNT(*) AS total_minutes,
	MIN(low) AS all_time_low,
	MAX(high) As all_time_high,
	ROUND(AVG(close),2) AS avg_close_price,
	ROUND(SUM(volume), 2) AS total_btc_traded
FROM btc_prices


--2. Market Activity Check (Zero-Volume vs. Active Minutes)
--Finds how often the market had zero trading activity compared to active minutes.
SELECT 
	CASE 
		WHEN volume = 0 THEN 'No Trades (Zero Volume)'
		ELSE 'Actice Trade'
	END AS market_status,
	COUNT(*	) AS minute_count,
	ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM btc_prices),2) AS pct_of_total
FROM btc_prices 
GROUP BY market_status


--3. Top 10 Highest Single-Minute Volume Spikes
--Finds the exact moments in history when the most Bitcoin changed hands in 60 seconds.
SELECT 
	TO_TIMESTAMP(Timestamp) AT TIME ZONE 'UTC' AS utc_time,
	Open,
	High,
	Low,
	Close
FROM btc_prices
ORDER BY Volume DESC
LIMIT 10;


--4. Top 10 Biggest Single-Minute Price Jumps
--Finds the most volatile 1-minute candles (high - low) in the entire dataset.
SELECT 
	TO_TIMESTAMP(Timestamp) AT TIME ZONE 'UTC' AS utc_time,
	Open,
	High,
	Low,
	Close,
	ROUND(High - Low, 2) AS price_swing_usd,
	ROUND(Volume, 2) AS btc_volume
FROM btc_prices
ORDER BY (High - Low) DESC
LIMIT 10


--5. Yearly Summary Table (View)
-- Business Value: Exchanges earn fees based on dollar value traded, not coin count. 
-- Comparing coin volume with USD volume reveals true financial activity.
CREATE VIEW yearly_btc_summary AS
SELECT
	EXTRACT(YEAR FROM TO_TIMESTAMP(Timestamp) AT TIME ZONE 'UTC') AS year,
	ROUND(MIN(Low), 2) AS yearly_low,
	ROUND(MAX(High), 2) AS yearly_high,
	ROUND(AVG(Close), 2) AS avg_close_price,
	ROUND(SUM(volume), 2) AS total_btc_volume,
	ROUND(SUM(Close * Volume), 2) AS total_dollar_volume
FROM btc_prices
GROUP BY year
ORDER BY year; 

--View the result
SELECT * FROM yearly_btc_summary


--6. Hourly Summary Table (View)
CREATE VIEW hourly_btc_summary AS
SELECT
	EXTRACT(HOUR FROM TO_TIMESTAMP(Timestamp) AT TIME ZONE 'UTC') AS hour_utc,
	ROUND(AVG(Volume), 2) AS avg_btc_traded,
	ROUND(SUM(Volume), 2) AS total_btc_traded
FROM btc_prices
GROUP BY hour_utc
ORDER BY hour_utc;

--View the result
SELECT * FROM hourly_btc_summary


-- ============================================================================
-- SECTION 2: REAL-WORLD BUSINESS SCENARIO ANALYSIS
-- ============================================================================


-- 2.1 Peak Operating Hours: Which UTC hours see the highest trading activity?
-- Business Use Case: Scheduling server maintenance during quiet hours & scaling liquidity during rush hours.
SELECT
	EXTRACT(HOUR FROM TO_TIMESTAMP(Timestamp) AT TIME ZONE 'UTC') AS hour_utc,
	ROUND(AVG(Volume), 2) AS avg_btc_traded,
	ROUND(SUM(Volume), 2) AS total_btc_traded
FROM btc_prices
GROUP BY hour_utc
ORDER BY total_btc_traded DESC;


-- Question 2: Did total money traded actually drop, or just the number of coins? (Revenue vs. Unit Volume)
SELECT 
	year,
	avg_close_price,
	total_btc_volume,
	total_dollar_volume
FROM yearly_btc_summary