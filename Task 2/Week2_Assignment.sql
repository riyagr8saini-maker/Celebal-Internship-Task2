-- Step 1: Load dataset into SQL database
-- Imported "Sample - Superstore.csv" into MySQL Workbench using Table Data Import Wizard
-- Table created as: sales

-- Step 2: Explore table schema and sample data
SELECT COUNT(*) AS TotalRows FROM sales;   -- validate row count
SELECT * FROM sales LIMIT 10;              -- preview first 10 records

-- Step 3: Apply WHERE filters (region, category, date, sales)
SELECT * FROM sales WHERE Region = 'West' LIMIT 10;                  -- filter by region
SELECT * FROM sales WHERE Category = 'Technology' AND Sales > 500;   -- filter by category + sales
SELECT * FROM sales 
WHERE STR_TO_DATE(`Order Date`, '%m/%d/%Y') BETWEEN '2016-01-01' AND '2016-12-31';  -- filter by date range

-- Step 4: Use GROUP BY for aggregations (sales, quantity, averages)
SELECT Category, SUM(Sales) AS TotalSales, AVG(Discount) AS AvgDiscount
FROM sales
GROUP BY Category;   -- aggregation by category

SELECT `Sub-Category`, SUM(Quantity) AS TotalQuantity
FROM sales
GROUP BY `Sub-Category`
ORDER BY TotalQuantity DESC;   -- aggregation by sub-category

-- Step 5: Sort and limit results (top products, top categories)
SELECT `Product Name`, SUM(Sales) AS TotalSales
FROM sales
GROUP BY `Product Name`
ORDER BY TotalSales DESC
LIMIT 10;   -- top 10 products by sales

SELECT Category, SUM(Sales) AS TotalSales
FROM sales
GROUP BY Category
ORDER BY TotalSales DESC;   -- top categories by sales

-- Step 6: Solve use cases (monthly trends, top customers, duplicates)
SELECT DATE_FORMAT(STR_TO_DATE(`Order Date`, '%m/%d/%Y'), '%Y-%m') AS Month,
       SUM(Sales) AS TotalSales
FROM sales
GROUP BY Month
ORDER BY Month;   -- monthly sales trend

SELECT `Customer Name`, SUM(Sales) AS TotalSales
FROM sales
GROUP BY `Customer Name`
ORDER BY TotalSales DESC
LIMIT 10;   -- top 10 customers by sales

SELECT `Order ID`, COUNT(*) AS DuplicateCount
FROM sales
GROUP BY `Order ID`
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;   -- detect duplicate orders

-- Step 7: Validate results (row counts, data quality)
SELECT COUNT(*) AS TotalRows FROM sales;   -- confirm dataset size
SELECT 
    SUM(CASE WHEN `Customer Name` IS NULL THEN 1 ELSE 0 END) AS MissingCustomers,
    SUM(CASE WHEN `Product Name` IS NULL THEN 1 ELSE 0 END) AS MissingProducts,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS MissingSales
FROM sales;   -- check for missing values
