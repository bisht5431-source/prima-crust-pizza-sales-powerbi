# 🍕 PizzaVilla — End-to-End Pizza Sales Analytics

<div align="center">

![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)
![Excel](https://img.shields.io/badge/Microsoft%20Excel-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

**A complete, production-grade sales analytics pipeline — from raw CSV data to an interactive Power BI dashboard — built to deliver actionable business intelligence for a pizza restaurant chain.**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Manish%20Bisht-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/dataanalyst-manish)
[![Email](https://img.shields.io/badge/Email-alphainsights123%40gmail.com-D14836?style=flat-square&logo=gmail&logoColor=white)](mailto:alphainsights123@gmail.com)

</div>

---

## 📌 Project Overview

**Prima Crust** is a pizza restaurant chain that needed a clear, data-driven understanding of its 2015 sales performance across product categories, pizza sizes, day/time patterns, and individual SKU performance.

This project delivers a **complete end-to-end analytics solution**:
- Raw transactional data (48,620 rows) extracted and cleaned
- 12 SQL queries written to validate and compute all KPIs
- An interactive, dual-page Power BI dashboard with slicers, drill-through, and DAX measures
- A structured presentation deck summarizing all key business insights

> **Impact:** Transformed 48,620+ order records into a self-service intelligence dashboard enabling data-driven menu optimization, staffing decisions, and promotional strategy — all in a single report.

---

## 📊 Live Dashboard Preview

### 🏠 Page 1 — Sales Overview & Trend Analysis
<img width="1300" height="707" alt="Screenshot 2026-04-15 152439" src="https://github.com/user-attachments/assets/4f82efcd-59cc-46de-a8cd-4e737555f033" />


> *KPI cards, daily/monthly order trends, category & size breakdowns — all filterable by Pizza Category and date range.*

### 🏆 Page 2 — Best Sellers & Worst Sellers Deep Dive
<img width="1310" height="720" alt="Screenshot 2026-04-15 152507" src="https://github.com/user-attachments/assets/494f3459-e64b-45e6-8afc-d5873491ae44" />


> *Top 5 and Bottom 5 pizzas ranked by Revenue, Quantity, and Total Orders — with interactive toggles.*

---

## 🎯 Key KPIs — At a Glance

| Metric | Value |
|--------|-------|
| 💰 Total Revenue | **$817,860** |
| 🧾 Average Order Value | **$38.31** |
| 🍕 Total Pizzas Sold | **49,574** |
| 📦 Total Orders | **21,350** |
| 📐 Avg Pizzas per Order | **2.32** |

---

## 💡 Key Business Insights

### 📅 Busiest Days & Times
- **Friday and Saturday** generate the highest order volumes, with Friday peaking at **3,500+ orders**
- **Thursday** is the third busiest day — a strong opportunity for mid-week promotions
- **July** is the single highest-volume month (1,935 orders); **January** ranks second (1,845 orders)
- **October** records the lowest monthly orders (1,646) — a clear seasonal dip to address

### 🏷️ Sales Performance by Category
- **Classic** is the top-performing category — **26.91% of total sales** and **14,888 units** sold
- **Supreme** follows at **25.46%** share, with **11,987 units**
- **Chicken** is the lowest category contributor — an untapped growth opportunity
- Promoting Chicken variants with combo deals could meaningfully increase average order value

### 📐 Sales Performance by Size
- **Large** pizzas dominate at **45.89% of total sales** — customers strongly prefer shareable sizes
- **Medium** accounts for **30.49%** — a solid secondary segment
- **X-Large** represents only **1.72%** — consider introducing targeted promotions to grow this segment

### 🥇 Best Sellers
| Rank | Pizza | Revenue | Qty Sold | Orders |
|------|-------|---------|----------|--------|
| 1 | The Thai Chicken Pizza | **$43K** | 2,400+ | 2,200+ |
| 2 | The Barbecue Chicken Pizza | **$43K** | 2,400+ | 2,300+ |
| 3 | The California Chicken Pizza | **$41K** | — | — |
| 4 | The Classic Deluxe Pizza | **$38K** | **2,500+** | **2,300+** |
| 5 | The Spicy Italian Pizza | **$35K** | — | — |

### ⚠️ Worst Sellers
| Rank | Pizza | Revenue | Qty Sold | Orders |
|------|-------|---------|----------|--------|
| 1 | The Brie Carre Pizza | **$12K** | **490** | **480** |
| 2 | The Green Garden Pizza | **$14K** | 934 | 912 |
| 3 | The Spinach Supreme Pizza | **$15K** | 950 | 918 |
| 4 | The Mediterranean Pizza | **$15K** | 934 | 912 |
| 5 | The Spinach Pesto Pizza | **$16K** | 961 | 938 |

> 🔎 **Recommendation:** Consider discontinuing or repositioning Brie Carre Pizza — it underperforms on all three dimensions (Revenue, Quantity, and Orders) and may be occupying shelf space that a high-margin item could fill.

---

## 🗂️ Repository Structure

```
pizzavilla-end-to-end-sql/
│
├── 📁 data/
│   └── pizza_sales.csv               # Raw transactional data (48,620 rows × 12 columns)
│
├── 📁 sql/
│   └── PIZZA_SALES_SQL_QUERIES.docx  # All 12 SQL queries with documented outputs
│
├── 📁 dashboard/
│   └── pizza_sales_excel_file.xlsx   # Cleaned data + Excel pivot analysis
│
├── 📁 report/
│   └── Prima-Crust-Pizza-Sale_Overview.pdf  # Full presentation deck
│
├── 📁 screenshots/
│   ├── Screenshot_Home_Dashboard.png
│   └── Screenshot_WorstSellers_Dashboard.png
│
└── README.md
```

---

## 🗃️ Dataset Overview

**File:** `pizza_sales.csv`
**Rows:** 48,620 order line items
**Period:** January 2015 – December 2015

| Column | Description |
|--------|-------------|
| `pizza_id` | Unique identifier per pizza line item |
| `order_id` | Order transaction ID |
| `pizza_name_id` | Internal pizza SKU code |
| `quantity` | Units ordered per line item |
| `order_date` | Date of order (YYYY-MM-DD) |
| `order_time` | Time of order (HH:MM:SS) |
| `unit_price` | Price per pizza unit ($) |
| `total_price` | Line item revenue (quantity × unit_price) |
| `pizza_size` | S / M / L / XL / XXL |
| `pizza_category` | Classic / Supreme / Veggie / Chicken |
| `pizza_ingredients` | Comma-separated ingredients list |
| `pizza_name` | Full pizza name |

---

## 🧮 SQL Queries — Full Documentation

All queries were written and validated in **PostgreSQL** syntax and cross-verified against the Power BI DAX outputs.

### A. KPI Calculations

**1. Total Revenue**
```sql
SELECT SUM(total_price) AS Total_Revenue 
FROM pizza_sales;
```

**2. Average Order Value**
```sql
SELECT (SUM(total_price) / COUNT(DISTINCT order_id)) AS Avg_Order_Value 
FROM pizza_sales;
```

**3. Total Pizzas Sold**
```sql
SELECT SUM(quantity) AS Total_Pizza_Sold 
FROM pizza_sales;
```

**4. Total Orders**
```sql
SELECT COUNT(DISTINCT order_id) AS Total_Orders 
FROM pizza_sales;
```

**5. Average Pizzas Per Order**
```sql
SELECT CAST(
    CAST(SUM(quantity) AS DECIMAL(10,2)) / 
    CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) 
AS DECIMAL(10,2)) AS Avg_Pizzas_per_Order
FROM pizza_sales;
```

### B. Trend Analysis

**6. Daily Trend for Total Orders**
```sql
SELECT 
    TO_CHAR(order_date, 'Day') AS order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY TO_CHAR(order_date, 'Day')
ORDER BY total_orders DESC;
```

**7. Monthly Trend for Total Orders**
```sql
SELECT 
    TO_CHAR(order_date, 'Month') AS month_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY TO_CHAR(order_date, 'Month')
ORDER BY total_orders DESC;
```

### C. Sales Mix Analysis

**8. % of Sales by Pizza Category**
```sql
SELECT 
    pizza_category,
    SUM(total_price) AS total_sales,
    ROUND(
        SUM(total_price) * 100.0 / 
        (SELECT SUM(total_price) FROM pizza_sales),
    2) AS percentage
FROM pizza_sales
GROUP BY pizza_category
ORDER BY percentage DESC;
```

**9. % of Sales by Pizza Size**
```sql
SELECT 
    pizza_size,
    SUM(total_price) AS total_sales,
    ROUND(
        SUM(total_price) * 100.0 / 
        (SELECT SUM(total_price) FROM pizza_sales),
    2) AS percentage
FROM pizza_sales
GROUP BY pizza_size
ORDER BY percentage DESC;
```

**10. Total Pizzas Sold by Category**
```sql
SELECT pizza_category, SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Total_Pizzas_Sold DESC;
```

### D. Pizza Performance Rankings

**11. Top 5 Pizzas by Revenue**
```sql
SELECT pizza_name, SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC
LIMIT 5;
```

**12. Bottom 5 Pizzas by Revenue**
```sql
SELECT pizza_name, SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC
LIMIT 5;
```

**13. Top 5 Pizzas by Quantity**
```sql
SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC
LIMIT 5;
```

**14. Bottom 5 Pizzas by Quantity**
```sql
SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold ASC
LIMIT 5;
```

**15. Top 5 Pizzas by Total Orders**
```sql
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC
LIMIT 5;
```

**16. Bottom 5 Pizzas by Total Orders**
```sql
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders ASC
LIMIT 5;
```

> 💡 **Tip:** To apply category or size filters to any query above, add a `WHERE` clause:
> ```sql
> WHERE pizza_category = 'Classic'   -- filter by category
> WHERE pizza_size = 'L'             -- filter by size
> ```

---

## ⚙️ Technical Stack & Methodology

### Tools Used
| Tool | Purpose |
|------|---------|
| **PostgreSQL / SQL Server** | Data extraction, KPI queries, data validation |
| **Microsoft Power BI** | Interactive dashboard, data modeling, visualizations |
| **DAX** | Calculated measures for KPIs, % shares, ranking logic |
| **Power Query (M)** | Data cleaning, type casting, column transformations |
| **Microsoft Excel** | Pivot table analysis, cross-validation of SQL outputs |

### Data Pipeline
```
Raw CSV (pizza_sales.csv)
        ↓
  SQL Queries (KPI extraction & validation)
        ↓
  Power Query (data type fixing, date parsing, nulls handling)
        ↓
  Star Schema Data Model (Fact: Orders | Dim: Date, Pizza, Category, Size)
        ↓
  DAX Measures (15+ calculated fields)
        ↓
  Power BI Dashboard (2-page interactive report with slicers)
        ↓
  Executive Presentation Deck (PDF)
```

### DAX Measures Used (Sample)
```dax
-- Total Revenue
Total Revenue = SUM(pizza_sales[total_price])

-- Average Order Value
Avg Order Value = DIVIDE([Total Revenue], [Total Orders])

-- % Sales by Category
% by Category = 
DIVIDE(
    SUM(pizza_sales[total_price]),
    CALCULATE(SUM(pizza_sales[total_price]), ALL(pizza_sales[pizza_category]))
)

-- Top N Ranking (used for visual-level filters)
Pizza Revenue Rank = 
RANKX(ALL(pizza_sales[pizza_name]), [Total Revenue], , DESC, DENSE)
```

---

## 🏗️ How to Reproduce This Project

### Prerequisites
- SQL Server / PostgreSQL (any version)
- Microsoft Power BI Desktop (free)
- Microsoft Excel 2016+

### Steps

**1. Load the Data**
```sql
-- Create the table
CREATE TABLE pizza_sales (
    pizza_id INT,
    order_id INT,
    pizza_name_id VARCHAR(50),
    quantity INT,
    order_date DATE,
    order_time TIME,
    unit_price DECIMAL(10,2),
    total_price DECIMAL(10,2),
    pizza_size VARCHAR(5),
    pizza_category VARCHAR(50),
    pizza_ingredients TEXT,
    pizza_name VARCHAR(100)
);

-- Import the CSV
COPY pizza_sales FROM 'pizza_sales.csv' DELIMITER ',' CSV HEADER;
```

**2. Run the SQL Queries**
- Open `PIZZA_SALES_SQL_QUERIES.docx`
- Execute each query in sequence to validate all KPI outputs
- Cross-check outputs against Power BI dashboard values

**3. Open in Power BI**
- Import `pizza_sales.csv` or connect to your SQL database
- Apply the Power Query transformations (date column parsing, size ordering)
- Build the measures from the DAX section above
- Replicate the visuals from the dashboard screenshots

---

## 📈 Business Recommendations Summary

| # | Insight | Recommended Action |
|---|---------|-------------------|
| 1 | **Friday & Saturday** = 35% of weekly orders | Increase staffing and inventory on Thu–Sat |
| 2 | **July** is peak month | Launch seasonal promotions in June to extend the peak |
| 3 | **Large pizzas = 46% of sales** | Push combo deals and family bundles to increase ticket size |
| 4 | **Classic category leads** at 26.91% | Feature Classic pizzas in homepage/app banners |
| 5 | **Chicken category** is lowest | Introduce 2 new Chicken variants with introductory pricing |
| 6 | **Brie Carre Pizza** worst on all metrics | Discontinue or replace with a tested new SKU |
| 7 | **October is the slowest month** | Run a "Spooktober" promotional campaign to lift orders |

---

## 📁 Project Files

| File | Description |
|------|-------------|
| `pizza_sales.csv` | Raw dataset — 48,620 rows, 12 columns |
| `PIZZA_SALES_SQL_QUERIES.docx` | All SQL queries with annotated outputs |
| `pizza_sales_excel_file.xlsx` | Excel analysis with pivot tables |
| `Prima-Crust-Pizza-Sale_Overview.pdf` | Full executive presentation deck |
| `Screenshot_Home_Dashboard.png` | Power BI Home page screenshot |
| `Screenshot_WorstSellers_Dashboard.png` | Power BI Worst Sellers page screenshot |

---

## 👨‍💻 About the Author

**Manish Bisht** — Data Analyst

Certified by **IIT Roorkee** and **NIELIT**, with 6+ years of experience converting raw data into business intelligence across government and private sectors. Skilled in SQL, Power BI, Python, and Advanced Excel.

<div align="center">

[![LinkedIn](https://img.shields.io/badge/Connect%20on%20LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/dataanalyst-manish)
[![Email](https://img.shields.io/badge/Send%20Email-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:alphainsights123@gmail.com)
[![GitHub](https://img.shields.io/badge/More%20Projects-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/bisht5431-source)

*If this project helped you, please consider giving it a ⭐ — it helps others discover it!*

</div>

---

<div align="center">
<sub>Built with 💜 by Manish Bisht | Data Analyst | Delhi, India</sub>
</div>
