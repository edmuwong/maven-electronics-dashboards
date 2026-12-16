/* =======================================================================
	Database Build (Maven Global Electronics Retailer)
	Purpose: Load raw CSV files into staging tables, then create cleaned
             tables with converted data types (dates and prices).
	Notes:   All raw date formats are assumed to be MM/DD/YYYY.
   ======================================================================= */

/* ---------- Customers ---------- */ 
CREATE TABLE staging_customers ( 
    customer_key TEXT,
    gender TEXT,
    name TEXT,
    city TEXT,
    state_code TEXT,
    state TEXT,
	zip_code TEXT,
    country TEXT,
    continent TEXT,
    birthday TEXT
);

-- Import customers.csv into staging_customers here

CREATE TABLE customers
AS TABLE staging_customers;

-- Convert birthday from MM/DD/YYYY TEXT to DATE
ALTER TABLE customers
ALTER COLUMN birthday
TYPE DATE
USING MAKE_DATE(
    SPLIT_PART(birthday, '/', 3)::INTEGER, -- year
    SPLIT_PART(birthday, '/', 1)::INTEGER, -- month
    SPLIT_PART(birthday, '/', 2)::INTEGER  -- day
);

/* ---------- Products ---------- */
CREATE TABLE staging_products (
    product_key TEXT,
    product_name TEXT,
  	brand TEXT,
	color TEXT,
    unit_cost_usd TEXT,
	unit_price_usd TEXT,
    subcategory_key TEXT,
	subcategory TEXT,
	category_key TEXT,
	category TEXT
);

-- Import products.csv into staging_products here

CREATE TABLE products
AS TABLE staging_products;

-- Prices and costs are imported as text such as '$1,234.50'.
-- Strip '$' and ',' and whitespace, then cast to NUMERIC
ALTER TABLE products
ALTER COLUMN unit_cost_usd
TYPE NUMERIC
USING REPLACE(TRIM(REPLACE(unit_cost_usd,'$','')),',','')::NUMERIC; 

ALTER TABLE products
ALTER COLUMN unit_price_usd
TYPE numeric
USING REPLACE(TRIM(REPLACE(unit_price_usd,'$','')),',','')::NUMERIC;

/* ---------- Stores ---------- */
CREATE TABLE staging_stores (
    store_key TEXT,
    country TEXT,
    state TEXT,
    square_meters NUMERIC,
    open_date TEXT
);

-- Import stores.csv into staging_stores here

CREATE TABLE stores
AS TABLE staging_stores;

-- Convert open_date from MM/DD/YYYY TEXT to DATE
ALTER TABLE stores
ALTER COLUMN open_date
TYPE DATE
USING MAKE_DATE(
    SPLIT_PART(open_date, '/', 3)::INTEGER,
    SPLIT_PART(open_date, '/', 1)::INTEGER,
    SPLIT_PART(open_date, '/', 2)::INTEGER
);

/* ---------- Exchange Rates ---------- */
CREATE TABLE staging_exchange_rates (
    date TEXT,
    currency TEXT,
    exchange_rate NUMERIC
);

-- Import exchange_rates.csv into staging_exchange_rates here

CREATE TABLE exchange_rates
AS TABLE staging_exchange_rates;

-- Convert date from MM/DD/YYYY TEXT to DATE
ALTER TABLE exchange_rates
ALTER COLUMN date
TYPE DATE
USING MAKE_DATE(
    SPLIT_PART(date, '/', 3)::INTEGER,
    SPLIT_PART(date, '/', 1)::INTEGER,
    SPLIT_PART(date, '/', 2)::INTEGER
);

/* ---------- Sales ---------- */
CREATE TABLE staging_sales (
    order_number TEXT,
    line_item INTEGER,
    order_date TEXT,
    delivery_date TEXT,
    customer_key TEXT,
    store_key TEXT,
    product_key TEXT,
    quantity INTEGER,
    currency_code TEXT
);

-- Import sales.csv into staging_sales here

CREATE TABLE sales
AS TABLE staging_sales;

-- Convert order_date from MM/DD/YYYY TEXT to DATE
ALTER TABLE sales
ALTER COLUMN order_date
TYPE DATE
USING MAKE_DATE(
    SPLIT_PART(order_date, '/', 3)::INTEGER,
    SPLIT_PART(order_date, '/', 1)::INTEGER,
    SPLIT_PART(order_date, '/', 2)::INTEGER
);

-- Convert delivery_date from MM/DD/YYYY TEXT to DATE
-- Blank values (e.g. self pickup) are expected to load as NULL
ALTER TABLE sales
ALTER COLUMN delivery_date
TYPE DATE
USING MAKE_DATE(
    SPLIT_PART(delivery_date, '/', 3)::INTEGER,
    SPLIT_PART(delivery_date, '/', 1)::INTEGER,
    SPLIT_PART(delivery_date, '/', 2)::INTEGER
);