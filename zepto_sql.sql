USE zepto_sql;

-- Data Exploration

-- Checking Count Of Rows
SELECT COUNT(*) FROM zepto;

-- Sample data 
SELECT * FROM zepto
LIMIT 10;

-- Checking For NULL Values
SELECT * FROM zepto
WHERE name IS NULL
OR 
category IS NULL
OR 
mrp IS NULL
OR 
discountPercent IS NULL
OR 
availableQuantity IS NULL
OR 
discountedSellingPrice IS NULL
OR 
weightInGms IS NULL
OR 
outOfStock IS NULL
OR 
quantity IS NULL;

-- All The Different Product Categories
SELECT DISTINCT(category) FROM zepto 
ORDER BY category;

-- Product In Stock vs Out Of Stock 
SELECT outOfStock, COUNT(sku_id) 
FROM zepto 
GROUP BY outOfStock;

-- PRoduct Names Prensent Multiple Times
SELECT name , COUNT(sku_id) AS "multiName"
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) >1
ORDER BY COUNT(sku_id) DESC;

-- Data Cleaning 
-- Product With Price = 0
SELECT * FROM zepto 
WHERE mrp = 0 OR discountedSellingPrice = 0;

DELETE FROM zepto 
WHERE mrp = 0;

-- Convert Paise to Rupees 
commit;
UPDATE zepto 
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

-- Checking The Convertion
SELECT mrp , discountedSellingPrice FROM zepto;

-- Now we Can Solve Some Real World Business Problems 

-- Q1. Find the top 10 best-value products based on the discount percentage.
SELECT DISTINCT name , mrp , discountPercent
FROM zepto 
ORDER BY discountPercent DESC
LIMIT 10;

-- Q2.What are the Products with High MRP but Out of Stock
SELECT DISTINCT name , mrp
FROM zepto 
WHERE outOfStock = TRUE AND mrp<300
ORDER BY mrp DESC;

-- Q3.Calculate Estimated Revenue for each category
SELECT category,
SUM(discountedSellingPrice * quantity) AS "total_revenue"
FROM zepto 
GROUP BY category
ORDER BY total_revenue;

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT DISTINCT name , mrp , discountPercent FROM zepto
WHERE mrp > 500 AND discountPercent <10
ORDER BY mrp DESC , discountPercent DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category, 
ROUND(AVG(discountPercent)) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name , weightInGms , discountedSellingPrice , 
ROUND(discountedSellingPrice/weightInGms,2) AS "price_per_gram"
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram;

-- Q7.Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name , weightInGms,
CASE WHEN weightInGms < 1000 THEN "Low"
	WHEN weightInGms <5000 THEN "Medium"
	ELSE "Bulk"
    END AS weight_category
FROM zepto;

-- Q8.What is the Total Inventory Weight Per Category
SELECT DISTINCT category,
SUM(weightInGms * availableQuantity) AS "total_weight"
FROM zepto
GROUP By category
ORDER BY total_weight;