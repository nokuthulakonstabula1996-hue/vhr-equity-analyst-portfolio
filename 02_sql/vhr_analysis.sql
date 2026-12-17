-- =============================================================================
-- VHR (ValueHub Retail) equity analysis in SQL
-- Database : data/vhr_peers.db  (SQLite, fictional classroom data)
-- Author   : Thuli
--
-- Notes
--   * Every column in this database is stored as TEXT, so numbers are CAST to
--     REAL before doing maths or sorting.
--   * Financial values are in R'000. Dividing by 1,000,000 gives R billions.
--   * Each query starts with a "name" comment line so run_queries.py can save its
--     output to 02_sql/outputs/<name>.csv
-- =============================================================================


-- name: 01_company_universe
-- Question: Which five companies are in the peer group, and what does the
--           market think of each one?
SELECT Ticker,
       Company_Name,
       Sector_Segment,
       Strategy,
       Market_Consensus_Recommendation AS Consensus,
       ESG_Maturity,
       CAST(Stores AS INTEGER)         AS Stores
FROM Companies
ORDER BY CAST(Market_Cap AS REAL) DESC;


-- name: 02_vhr_five_year_trend
-- Question: How has VHR grown and how profitable has it been from 2021 to 2025?
SELECT Year,
       ROUND(CAST(Revenue    AS REAL) / 1e6, 2)     AS Revenue_Rbn,
       ROUND(CAST(Net_Income AS REAL) / 1e6, 2)     AS Net_Income_Rbn,
       ROUND(CAST(Gross_Margin  AS REAL) * 100, 1)  AS Gross_Margin_Pct,
       ROUND(CAST(EBITDA_Margin AS REAL) * 100, 1)  AS EBITDA_Margin_Pct,
       ROUND(CAST(Roe AS REAL) * 100, 1)            AS ROE_Pct,
       CAST(Eps AS REAL)                            AS EPS,
       CAST(Dps AS REAL)                            AS DPS
FROM Financial_Statements
WHERE Ticker = 'VHR'
ORDER BY Year;


-- name: 03_vhr_revenue_growth
-- Question: What was VHR's year-on-year revenue growth?
-- Concept : window function LAG() looks at the previous row.
SELECT Year,
       ROUND(CAST(Revenue AS REAL) / 1e6, 2) AS Revenue_Rbn,
       ROUND(
         (CAST(Revenue AS REAL) /
          LAG(CAST(Revenue AS REAL)) OVER (ORDER BY Year) - 1) * 100, 1
       ) AS Revenue_Growth_Pct
FROM Financial_Statements
WHERE Ticker = 'VHR'
ORDER BY Year;


-- name: 04_peer_comparison_2025
-- Question: How does VHR compare with peers in FY2025?
-- Concept : RANK() window function, so we keep one row per company.
SELECT Ticker,
       ROUND(CAST(Revenue AS REAL) / 1e6, 1)        AS Revenue_Rbn,
       ROUND(CAST(EBITDA_Margin AS REAL) * 100, 1)  AS EBITDA_Margin_Pct,
       ROUND(CAST(Roe AS REAL) * 100, 1)            AS ROE_Pct,
       CAST(Debt_to_Equity AS REAL)                 AS Debt_to_Equity,
       RANK() OVER (ORDER BY CAST(Revenue AS REAL) DESC) AS Revenue_Rank,
       RANK() OVER (ORDER BY CAST(Roe AS REAL) DESC)     AS ROE_Rank
FROM Financial_Statements
WHERE Year = '2025'
ORDER BY Revenue_Rank;


-- name: 05_vhr_cash_flow_quality
-- Question: Does VHR turn its profit into cash?
-- Concept : calculated fields (cash conversion = CFO / Net income).
SELECT Year,
       ROUND(CAST(CFO   AS REAL) / 1e6, 2) AS CFO_Rbn,
       ROUND(CAST(Capex AS REAL) / 1e6, 2) AS Capex_Rbn,
       ROUND(CAST(FCF   AS REAL) / 1e6, 2) AS FCF_Rbn,
       ROUND(CAST(CFO AS REAL) / CAST(Net_Income AS REAL), 2)     AS Cash_Conversion,
       ROUND(CAST(Net_Debt AS REAL) / CAST(EBITDA AS REAL), 2)    AS Net_Debt_to_EBITDA
FROM Financial_Statements
WHERE Ticker = 'VHR'
ORDER BY Year;


-- name: 06_vhr_stores_by_province
-- Question: Where are VHR's stores, and how big are they on average?
-- Concept : GROUP BY + HAVING.
SELECT Province,
       COUNT(*)                                        AS Store_Count,
       ROUND(AVG(CAST(Store_Size_SQM AS REAL)), 0)     AS Avg_Size_SQM,
       ROUND(AVG(CAST(Risk_Score AS REAL)), 1)         AS Avg_Risk_Score
FROM Stores
WHERE Ticker = 'VHR'
GROUP BY Province
HAVING COUNT(*) >= 5
ORDER BY Store_Count DESC;


-- name: 07_vhr_lease_type_check
-- Question: Data quality check - are any VHR lease types missing?
SELECT COALESCE(NULLIF(TRIM(Lease_Type), ''), 'MISSING') AS Lease_Type,
       COUNT(*) AS Store_Count
FROM Stores
WHERE Ticker = 'VHR'
GROUP BY 1
ORDER BY Store_Count DESC;


-- name: 08_vhr_top10_stores_2025
-- Question: Which VHR stores earned the most revenue in 2025?
-- Concept : JOIN store details to monthly performance, then aggregate.
SELECT s.Store_ID,
       s.Province,
       s.Store_Format,
       ROUND(SUM(CAST(p.Revenue AS REAL)) / 1e3, 1)      AS Revenue_2025_Rm,
       ROUND(SUM(CAST(p.Operating_Profit AS REAL)) /
             SUM(CAST(p.Revenue AS REAL)) * 100, 1)      AS Operating_Margin_Pct
FROM Stores s
JOIN Store_Performance p ON p.Store_ID = s.Store_ID
WHERE s.Ticker = 'VHR'
  AND p.Year_Month LIKE '2025-%'
GROUP BY s.Store_ID, s.Province, s.Store_Format
ORDER BY Revenue_2025_Rm DESC
LIMIT 10;


-- name: 09_vhr_revenue_by_format
-- Question: Which store formats drive VHR revenue and margin?
SELECT s.Store_Format,
       COUNT(DISTINCT s.Store_ID)                         AS Stores,
       ROUND(SUM(CAST(p.Revenue AS REAL)) / 1e3, 1)       AS Revenue_2025_Rm,
       ROUND(SUM(CAST(p.Operating_Profit AS REAL)) /
             SUM(CAST(p.Revenue AS REAL)) * 100, 1)       AS Operating_Margin_Pct,
       ROUND(SUM(CAST(p.Online_Sales AS REAL)) /
             SUM(CAST(p.Revenue AS REAL)) * 100, 1)       AS Online_Share_Pct
FROM Stores s
JOIN Store_Performance p ON p.Store_ID = s.Store_ID
WHERE s.Ticker = 'VHR'
  AND p.Year_Month LIKE '2025-%'
GROUP BY s.Store_Format
ORDER BY Revenue_2025_Rm DESC;


-- name: 10_vhr_monthly_revenue_2025
-- Question: Is there seasonality in VHR's 2025 monthly revenue?
-- Concept : join to the Calendar date dimension (DISTINCT to get one row per month).
WITH months AS (
    SELECT DISTINCT Year_Month, Month_Name, Quarter
    FROM Calendar
)
SELECT p.Year_Month,
       m.Month_Name,
       m.Quarter,
       ROUND(SUM(CAST(p.Revenue AS REAL)) / 1e3, 1) AS Revenue_Rm
FROM Store_Performance p
JOIN months m ON m.Year_Month = p.Year_Month
WHERE p.Ticker = 'VHR'
  AND p.Year_Month LIKE '2025-%'
GROUP BY p.Year_Month, m.Month_Name, m.Quarter
ORDER BY p.Year_Month;


-- name: 11_vhr_inventory_by_category
-- Question: Which product categories have stock-out or waste problems?
SELECT Category,
       SUM(CAST(Stockouts AS INTEGER))                    AS Total_Stockouts,
       ROUND(AVG(CAST(Markdown_Rate AS REAL)) * 100, 1)   AS Avg_Markdown_Pct,
       ROUND(AVG(CAST(Waste_Rate AS REAL)) * 100, 2)      AS Avg_Waste_Pct,
       ROUND(AVG(CAST(Sell_Through AS REAL)) * 100, 1)    AS Avg_Sell_Through_Pct
FROM Inventory
WHERE Ticker = 'VHR'
  AND Year = '2025'
GROUP BY Category
ORDER BY Total_Stockouts DESC;


-- name: 12_vhr_valuation_view
-- Question: Is VHR trading below its target price? Consensus vs model view.
-- Concept : INNER JOIN + CASE for a simple signal.
SELECT v.Year,
       CAST(v.Current_Share_Price AS REAL) AS Share_Price,
       CAST(v.Target_Price AS REAL)        AS Consensus_Target,
       CAST(s.Target_Price AS REAL)        AS Scenario_Target,
       CAST(s.Bear_Target_Price AS REAL)   AS Bear,
       CAST(s.Bull_Target_Price AS REAL)   AS Bull,
       v.Market_Consensus_Recommendation   AS Consensus,
       s.Implied_Recommendation            AS Model_View,
       CASE
         WHEN CAST(s.Base_Upside_Pct AS REAL) >= 10 THEN 'Undervalued'
         WHEN CAST(s.Base_Upside_Pct AS REAL) <= -10 THEN 'Overvalued'
         ELSE 'Fairly valued'
       END                                 AS Signal
FROM Valuations v
JOIN Scenario_Valuation_Matrix s
  ON s.Ticker = v.Ticker AND s.Year = v.Year
WHERE v.Ticker = 'VHR'
ORDER BY v.Year;


-- name: 13_vhr_esg_trend
-- Question: Is VHR's ESG profile improving?
SELECT e.Year,
       CAST(e.ESG_Score AS REAL)              AS ESG_Score,
       CAST(e.Environmental_Score AS REAL)    AS Environmental,
       CAST(e.Social_Score AS REAL)           AS Social,
       CAST(e.Governance_Score AS REAL)       AS Governance,
       CAST(e.Renewable_Energy_Pct AS REAL)   AS Renewable_Pct,
       CAST(e.Carbon_Emissions AS REAL)       AS Carbon_Emissions
FROM ESG_Metrics e
WHERE e.Ticker = 'VHR'
ORDER BY e.Year;


-- name: 14_vhr_evidence_timeline
-- Question: What qualitative news do we have on VHR? (events + press releases)
-- Concept : UNION ALL stacks two tables with the same columns.
SELECT Event_Date   AS Evidence_Date,
       'Corporate event' AS Source,
       Event_Type   AS Title,
       Expected_Impact AS Impact
FROM Corporate_Events
WHERE Ticker = 'VHR'
UNION ALL
SELECT Release_Date,
       'Press release',
       Headline,
       Category
FROM Press_Releases
WHERE Ticker = 'VHR'
ORDER BY Evidence_Date;


-- name: 15_vhr_scorecard_cte
-- Question: One-row FY2025 scorecard for VHR vs the peer average.
-- Concept : CTEs (WITH) make a multi-step calculation easy to read.
WITH fy25 AS (
    SELECT Ticker,
           CAST(EBITDA_Margin AS REAL) AS ebitda_margin,
           CAST(Roe AS REAL)           AS roe,
           CAST(Debt_to_Equity AS REAL) AS de
    FROM Financial_Statements
    WHERE Year = '2025'
),
peer_avg AS (
    SELECT AVG(ebitda_margin) AS ebitda_margin,
           AVG(roe)           AS roe,
           AVG(de)            AS de
    FROM fy25
    WHERE Ticker <> 'VHR'
)
SELECT 'EBITDA margin %' AS Metric,
       ROUND(v.ebitda_margin * 100, 1) AS VHR,
       ROUND(p.ebitda_margin * 100, 1) AS Peer_Average
FROM fy25 v, peer_avg p WHERE v.Ticker = 'VHR'
UNION ALL
SELECT 'ROE %', ROUND(v.roe * 100, 1), ROUND(p.roe * 100, 1)
FROM fy25 v, peer_avg p WHERE v.Ticker = 'VHR'
UNION ALL
SELECT 'Debt / Equity', ROUND(v.de, 2), ROUND(p.de, 2)
FROM fy25 v, peer_avg p WHERE v.Ticker = 'VHR';
