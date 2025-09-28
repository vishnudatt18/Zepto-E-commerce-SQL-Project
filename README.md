📊 Zepto E-commerce SQL Data Analyst Portfolio Project

This project is a real-world SQL portfolio project based on an e-commerce inventory dataset scraped from Zepto
 — one of India’s fastest-growing quick-commerce startups.

It simulates how data analysts in the e-commerce/retail industry work with messy raw data to generate actionable business insights.

🚀 Project Overview

The project demonstrates end-to-end SQL data analytics workflow:

✅ Database Setup – Creating tables & importing raw CSV data

✅ Exploratory Data Analysis (EDA) – Exploring product categories, availability & duplicates

✅ Data Cleaning – Handling null values, removing invalid rows, fixing unit conversions

✅ Business Insights – Writing queries to answer revenue, pricing, discount, and inventory-related questions

📂 Dataset Overview

The dataset (sourced from Kaggle) mimics a real-world e-commerce inventory system.

Each row represents a SKU (Stock Keeping Unit), with duplicates for different weights, sizes, or packaging variations.

Columns

sku_id → Unique product identifier

name → Product name as shown on Zepto

category → Product category (e.g., Fruits, Snacks, Beverages)

mrp → Maximum Retail Price (in ₹)

discountPercent → Discount applied on MRP

discountedSellingPrice → Price after discount (in ₹)

availableQuantity → Units available in inventory

weightInGms → Product weight in grams

outOfStock → Boolean flag (in stock / out of stock)

quantity → No. of units per package

🔧 Project Workflow
1️⃣ Database & Table Creation
CREATE TABLE zepto (
  sku_id SERIAL PRIMARY KEY,
  category VARCHAR(120),
  name VARCHAR(150) NOT NULL,
  mrp NUMERIC(8,2),
  discountPercent NUMERIC(5,2),
  availableQuantity INTEGER,
  discountedSellingPrice NUMERIC(8,2),
  weightInGms INTEGER,
  outOfStock BOOLEAN,
  quantity INTEGER
);

2️⃣ Data Import
\copy zepto(category,name,mrp,discountPercent,availableQuantity,
            discountedSellingPrice,weightInGms,outOfStock,quantity)
FROM 'data/zepto_v2.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', QUOTE '"', ENCODING 'UTF8');

3️⃣ Data Exploration

Total product count

Null value check

Distinct product categories

In-stock vs out-of-stock count

Duplicate product names

4️⃣ Data Cleaning

Removed rows with MRP = 0 or Discounted Price = 0

Converted prices from paise → rupees

UPDATE zepto
SET mrp = mrp / 100.0,
    discountedSellingPrice = discountedSellingPrice / 100.0;

5️⃣ Business Insights

✔️ Top 10 best-value products by discount %
✔️ High-MRP products currently out of stock
✔️ Estimated potential revenue by category
✔️ Expensive products (MRP > ₹500) with low discounts
✔️ Top 5 categories with highest average discounts
✔️ Price per gram → identify value-for-money products
✔️ Categorize products into Low, Medium, Bulk by weight
✔️ Measure total inventory weight per category

📊 Sample Queries

🔹 Top 10 discounted products

SELECT DISTINCT name, mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;


🔹 Revenue by category

SELECT category,
       SUM(discountedSellingPrice * quantity) AS revenue
FROM zepto
GROUP BY category
ORDER BY revenue DESC;


🔹 Weight-based product categories

SELECT DISTINCT name, weightInGms,
  CASE
    WHEN weightInGms < 1000 THEN 'Low'
    WHEN weightInGms < 5000 THEN 'Medium'
    ELSE 'Bulk'
  END AS weight_category
FROM zepto;

📈 Key Insights

Snacks & Beverages had the highest potential revenue.

Several high-MRP premium products were out of stock, showing lost revenue opportunities.

Discounts varied widely across categories, with some offering >50% markdowns.

Bulk items contributed the most to total inventory weight.


📌 Learning Outcomes

How to structure and clean messy e-commerce datasets

Writing business-focused SQL queries beyond simple SELECT statements

Performing data-driven product & revenue analysis

Gaining insights into retail inventory management
