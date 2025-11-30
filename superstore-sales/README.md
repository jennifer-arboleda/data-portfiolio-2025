# 📊 Superstore Sales Performance Dashboard

A comprehensive end-to-end data analytics project demonstrating proficiency in **Excel**, **SQL**, and **Tableau** for business intelligence and data visualization.

![Dashboard Preview](tableau/dashboard_screenshot.png)
*Interactive sales performance dashboard built in Tableau*

---

## 🎯 Project Overview

This project analyzes 4 years of retail sales data (2014-2017) from a superstore, revealing key insights about product performance, regional profitability, and customer segments. The analysis identifies $50K+ in potential profit improvements through optimized discounting and regional operations.

**Key Findings:**
- Technology category drives 51% of total profits despite only 31% of orders
- West region outperforms with 14.94% margin vs Central's concerning 7.92%
- Deep discounting (>20%) correlates with reduced profitability

---

## 📁 Project Structure
```
superstore-sales/
│
├── data/
│   ├── Superstore-DataSet_raw.csv          # Original dataset (9,994 rows)
│   ├── Superstore-DataSet_cleaned.xlsx     # Cleaned data with calculated fields
│   └── Superstore-DataSet_for_sql.csv      # SQL-ready format
│
├── excel/
│   └── cleaning_steps.xlsx                 # Documentation of data cleaning process
│
├── sql/
│   ├── analysis_queries.sql                # 8 business intelligence queries
│   └── insights_summary.md                 # Detailed findings and recommendations
│
├── tableau/
│   ├── sales_dashboard.twbx                # Interactive Tableau dashboard
│   └── dashboard_screenshot.png            # Dashboard preview image
│
└── README.md                               # This file
```

---

## 🛠️ Tools & Technologies

- **Microsoft Excel** - Data cleaning, calculated fields, pivot analysis
- **PostgreSQL 15** - Database creation, complex queries, window functions
- **Tableau Desktop** - Interactive dashboards, data visualization
- **Git/GitHub** - Version control and project hosting

---

## 📊 Dataset Information

**Source:** Superstore Sales Dataset  
**Records:** 9,994 transactions  
**Timeframe:** 2014-2017  
**Geographic Coverage:** 4 US regions (West, East, Central, South)  

**Key Fields:**
- Order details (ID, date, ship mode)
- Customer information (ID, name, segment)
- Product data (category, sub-category, name)
- Financial metrics (sales, quantity, discount, profit)
- Geographic data (country, state, city, region)

---

## 🔄 Workflow

### 1. Data Cleaning (Excel)
**Process documented in:** `excel/cleaning_steps.xlsx`

- ✅ Checked for duplicates (none found)
- ✅ Validated data completeness (no missing values)
- ✅ Standardized date formats (MM/DD/YYYY)
- ✅ Created calculated fields:
  - Profit Margin = Profit / Sales
  - Year, Month, Quarter from Order Date
- ✅ Quality assurance checks on numeric ranges

**Result:** Clean dataset ready for analysis

---

### 2. SQL Analysis (PostgreSQL)
**Scripts located in:** `sql/analysis_queries.sql`

**Queries Performed:**
1. Overall sales summary (total orders, sales, profit, margin)
2. Category performance analysis
3. Regional performance comparison
4. Top 10 most profitable products
5. Monthly sales trends (seasonality)
6. Customer segment analysis
7. Discount impact on profitability
8. Top customers by revenue
9. Running totals using window functions

**Key SQL Techniques:**
- Aggregate functions (SUM, COUNT, AVG)
- GROUP BY with multiple dimensions
- CASE statements for categorization
- Window functions (running totals)
- Date manipulation (TO_CHAR)
- Calculated fields and percentages

**Insights documented in:** `sql/insights_summary.md`

---

### 3. Data Visualization (Tableau)
**Dashboard file:** `tableau/sales_dashboard.twbx`

**Visualizations:**
- 📈 KPI Cards: Total Sales ($2.3M), Profit ($286K), Orders (5,009)
- 📉 Sales Trend Line Chart: Monthly performance over time
- 📊 Category Bar Chart: Sales by product category
- 🗺️ Regional Bar Chart: Performance by geographic region
- 🔵 Profit Scatter Plot: Sales vs Profit analysis
- 🎛️ Interactive Filters: By region, category, and date

**Features:**
- Fully interactive dashboard
- Dynamic filtering across all visualizations
- Color-coded categories for easy identification
- Drill-down capabilities

---

## 💡 Key Insights & Recommendations

### Category Performance
**Finding:** Technology products have highest profit margins (17.4%)  
**Action:** Increase marketing spend on technology products

### Regional Analysis
**Finding:** Central region underperforms with 7.92% margin vs 12.47% average  
**Action:** Audit Central region operations and pricing strategy immediately

### Discount Strategy
**Finding:** Discounts >20% frequently result in negative profitability  
**Action:** Cap discounts at 15% maximum to preserve margins

### Office Supplies Opportunity
**Finding:** High volume (3,742 orders) but low average value ($119)  
**Action:** Create product bundles to increase average order value by 20%

---

## 📈 Business Impact

**Estimated Profit Improvements:**
- Optimized discounting: +$50,000 annual profit
- Central region fixes: +$30,000 annual profit
- Office supplies bundling: +$40,000 annual revenue

**Total Potential Impact:** $120,000+ annual improvement

---

## 🎓 Skills Demonstrated

### Excel
- Data cleaning and validation
- Calculated fields and formulas
- Data quality assurance
- Documentation practices

### SQL (PostgreSQL)
- Database design and table creation
- Complex SELECT statements
- Aggregate functions and grouping
- CASE statements and conditional logic
- Window functions
- Date/time manipulation
- Performance optimization

### Tableau
- Interactive dashboard design
- Multiple visualization types
- Filter and parameter implementation
- Color theory and visual hierarchy
- User experience design

### Business Analysis
- KPI identification
- Trend analysis
- Profitability analysis
- Data-driven recommendations
- Executive summary writing

---

## 🚀 How to Use This Project

### View the Dashboard
1. Download `tableau/sales_dashboard.twbx`
2. Open with Tableau Desktop or Tableau Reader (free)
3. Interact with filters and visualizations

### Run SQL Queries
1. Ensure PostgreSQL is installed
2. Create database: `CREATE DATABASE portfolio_projects;`
3. Import data: `\COPY superstore FROM 'data/Superstore-DataSet_for_sql.csv' CSV HEADER;`
4. Run analysis: `\i sql/analysis_queries.sql`

### Review Excel Work
1. Open `excel/cleaning_steps.xlsx` for cleaning documentation
2. Open `data/Superstore-DataSet_cleaned.xlsx` for final clean dataset

---

## 📧 Contact

**Jennifer**  
[Your Email]  
[Your LinkedIn]  
[Your Portfolio Website]

---

## 📝 License

This project is available for educational and portfolio purposes.

---

## 🙏 Acknowledgments

- Dataset: Superstore Sales sample dataset
- Tools: Microsoft Excel, PostgreSQL, Tableau Desktop

---

*Last Updated: November 30, 2025*

