/* =======================================================================
	Data Validation
	Purpose: Validate raw and cleaned data before analysis, including
             a check on whether cleaning caused the missing Mar-Apr orders.
   ======================================================================= */

/* ---------- Preliminary Checks ---------- */
-- Expect results: 0 rows 

-- Check the raw data for cost or price values not starting with "$"
-- They may be missed during transformation and distort calculations:
-- Examples include negatives, missing symbols (e.g."12.34"), or even misplaced symbols (e.g."1$2.34")
SELECT unit_cost_usd FROM staging_products WHERE unit_cost_usd NOT LIKE '$%';
SELECT unit_price_usd FROM staging_products WHERE unit_price_usd NOT LIKE '$%'; 

-- Check the raw data for zero or negative quantities 
SELECT quantity FROM staging_sales WHERE quantity < 1;

-- Check the cleaned data for NULL cost, price and order date values that may distort calculations or trend analysis 
SELECT product_key FROM products WHERE unit_cost_usd IS NULL;
SELECT product_key FROM products WHERE unit_price_usd IS NULL;
SELECT order_date FROM sales WHERE order_date IS NULL;

/* ---------- Mar&Apr Order Date Gap Investigation ---------- */
-- Context: Tableau showed unusually low order volume in every year's Mar and Apr
-- Goal: determine whether the gap comes from data cleaning or from raw data 

-- Monthly order date coverage across all years (cleaned data): distinct order days, first/last order date per month.
-- Purpose: Check whether the gap pattern seen in Tableau also appears in the cleaned data
-- Result: in every year, Mar and Apr have significantly fewer order days than other months, matching the Tableau pattern
-- Mar order dates end around the 17th and Apr order dates start around the 23rd
SELECT EXTRACT(YEAR FROM order_date) AS order_year, EXTRACT(MONTH FROM order_date) AS order_month,
	COUNT(DISTINCT order_date) AS distinct_order_days, 
	MIN(order_date) AS start_date, MAX(order_date) AS end_date
FROM sales 
GROUP BY 1,2
ORDER BY 1,2;

-- Order date coverage in cleaned vs raw data: row counts and distinct order days
-- Purpose: check if cleaning altered the order date coverage, indicating whether the gap exists in the raw data
-- Result: both tables return the same numbers, indicating that the cleaning steps did not change the order date coverage 
-- The gap is therefore not caused by cleaning and is already present in the raw data
-- The cause is not determined
SELECT 'sales' AS source, 
	COUNT(order_date) AS total_order_rows, COUNT(DISTINCT order_date) AS distinct_order_days 
FROM sales
UNION ALL 
SELECT 'staging_sales' AS source, 
	COUNT(order_date) AS total_order_rows, COUNT(DISTINCT order_date) AS distinct_order_days 
FROM staging_sales;




