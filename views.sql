/* =======================================================================
	Sales Extended View
	Purpose: Join sales with products and derive line revenue, line cost,
			 gross profit and sales channel for the monthly sales dashboard.
   ======================================================================= */

/* ---------- Sales Extended View ---------- */
CREATE VIEW sales_extended 
AS (
	SELECT *, 
	p.unit_price_usd * s.quantity AS line_revenue, 
	p.unit_cost_usd * s.quantity AS line_cost,
	(p.unit_price_usd - p.unit_cost_usd) * s.quantity AS line_gross_profit,
	CASE 
		WHEN s.store_key = '0' THEN 'Online'
	ELSE 
		'Offline'
	END AS sales_channel
	FROM sales s
	LEFT JOIN products p USING (product_key)
);

-- QC: Row count check after joining the sales and products table
-- Purpose: Confirm the join neither drops nor duplicates sales lines
-- Expected result: both counts are equal
SELECT 'sales_extended' AS source, COUNT(1) FROM sales_extended
UNION ALL
SELECT 'sales' AS source, COUNT(1) FROM sales