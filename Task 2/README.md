# SQL Week 2 Assignment – Sales Data Analysis

## Objective
Analyze sales data using SQL with filtering, aggregation, and business queries.

## Steps Completed
1. **Load dataset**  
   - Imported *Sample - Superstore.csv* into MySQL Workbench using Table Data Import Wizard.  
   - Table created as: `sales`.

2. **Explore table schema and sample data**  
   - Checked total row count.  
   - Previewed first 10 records.

3. **Apply WHERE filters**  
   - Filtered records by region (West).  
   - Filtered Technology category with sales > 500.  
   - Filtered orders within 2016 date range.

4. **Use GROUP BY for aggregations**  
   - Aggregated sales and average discount by category.  
   - Aggregated total quantity sold by sub‑category.

5. **Sort and limit results**  
   - Found top 10 products by sales.  
   - Ranked categories by total sales.

6. **Solve business use cases**  
   - Monthly sales trend analysis.  
   - Top 10 customers by sales.  
   - Detected duplicate orders.

7. **Validate results**  
   - Confirmed dataset row count (~9694 rows).  
   - Checked for missing values in key columns.

## Files
- `Week2_Assignment.sql` → SQL script with all queries and comments.  
- `Results/` → CSV outputs of key queries:  
  - `RowCount.csv`  
  - `SampleData.csv`  
  - `FilterRegion.csv`  
  - `FilterCategorySales.csv`  
  - `FilterDateRange.csv`  
  - `CategorySales.csv`  
  - `SubCategoryQuantity.csv`  
  - `TopProducts.csv`  
  - `TopCategories.csv`  
  - `MonthlyTrend.csv`  
  - `TopCustomers.csv`  
  - `DuplicateOrders.csv`  
  - `RowCountValidation.csv`  
  - `MissingValues.csv`

## Insights
- **Technology** category generated high sales but discounts varied.  
- **Office Supplies** sold the highest quantity overall.  
- **Top products and customers** contributed significantly to revenue.  
- **Monthly trends** showed seasonal fluctuations in sales.  
- **Duplicate orders** were detected, highlighting data quality issues.  
- **Validation checks** confirmed row count and minimal missing values.
