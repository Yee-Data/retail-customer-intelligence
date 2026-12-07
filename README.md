# Customer Shopping Behavior Analysis

An end-to-end data analytics project exploring customer shopping patterns, purchasing behaviour, product performance, and customer segmentation using Python, SQL, PostgreSQL, and Power BI.

## Project Overview

This project analyses a retail customer shopping behaviour dataset containing **3,900 customer records and 18 features**.

The objective is to transform raw customer data into meaningful business insights by performing data cleaning, exploratory data analysis, statistical testing, SQL-based business analysis, and interactive dashboard development.

## Business Objectives

- Understand customer purchasing behaviour and spending patterns.
- Identify the best-performing product categories and products.
- Segment customers based on their purchase amounts.
- Analyse subscription patterns and discount usage.
- Investigate relationships between customer characteristics and purchasing behaviour.
- Develop an interactive Power BI dashboard to communicate key findings.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualisation |
| PostgreSQL | Database management and SQL analysis |
| SQL | Business queries and customer analysis |
| Power BI | Interactive dashboard development |
| Jupyter Notebook | Python analysis environment |

## Project Workflow

1. **Data Understanding:** Examined the dataset structure, columns, distributions, and data quality.
2. **Data Cleaning:** Checked missing values, duplicate records, inconsistent values, and potential outliers.
3. **Exploratory Data Analysis:** Investigated numerical and categorical variables to identify patterns.
4. **Statistical Analysis:** Applied hypothesis testing, correlation analysis, ANOVA, and chi-square tests.
5. **SQL Analysis:** Used aggregations, subqueries, CTEs, window functions, and ranking techniques to answer business questions.
6. **Power BI Dashboard:** Developed an interactive dashboard to present customer and purchasing insights.

## Key Findings

### 1. Customer & Purchase Overview

- Total customers: **3,900**
- Total recorded purchase value: **$233,081**
- Average purchase amount: **$59.76**
- Average review rating: **3.75 / 5**
- Customers with subscriptions: **1,053 (27%)**

### 2. Product Category Performance

- Clothing generated the highest recorded purchase value: **$104,264**.
- Accessories contributed **$74,200**.
- Clothing and Accessories together accounted for approximately **76.56%** of the recorded purchase value.
- Footwear had the highest average purchase amount at **$60.26**.

### 3. Customer Spending Segmentation

Customers were grouped using purchase amount thresholds:

| Segment | Customers | Share |
|---|---:|---:|
| Low Spender | 1,014 | 26.0% |
| Medium Spender | 1,439 | 36.9% |
| High Spender | 1,447 | 37.1% |

Approximately **74% of customers** belonged to the medium- or high-spending segments.

### 4. Subscription & Discount Analysis

- Subscription customers represented 27% of the dataset.
- Average purchase amounts were similar between subscribers and non-subscribers.
- Statistical testing did not find a significant difference in purchase amounts between these groups.
- Discount usage also showed no statistically significant difference in average purchase amounts.

### 5. Statistical Analysis

Hypothesis testing was used to investigate relationships between customer characteristics and purchasing behaviour.

Examples included:
- Gender vs. purchase amount
- Age group vs. purchase amount
- Gender vs. product category
- Season