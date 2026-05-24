# Inventory Risk & Dead Stock Analysis Dashboard

## Project Overview

This project presents a business-focused Inventory Risk & Dead Stock Analysis solution developed using SQL, Power BI, and DAX based on the AdventureWorks2019 dataset.

The objective of this project was not only to visualize inventory data, but also to identify operational inefficiencies, dead stock exposure, aging inventory risks, and financial leakage caused by non-performing inventory.

The project was designed from a business analyst perspective by combining:
- Descriptive analytics
- Financial impact analysis
- Inventory risk classification
- Operational investigation
- Strategic recommendations
- KPI ownership and accountability tracking

---

## Business Problem

Organizations often accumulate inventory that remains unsold for long periods, resulting in:
- Tied capital
- Increased warehousing costs
- Reduced inventory turnover
- Operational inefficiencies
- Forecasting inaccuracies
- Procurement leakage

This project aims to identify:
- Which products create the highest inventory risk
- Which categories contribute most to financial exposure
- How aging inventory impacts business performance
- What operational actions should be taken to reduce inventory risk

---

## Business Objectives

The project was built to achieve the following objectives:
- Detect dead stock and aging inventory
- Measure financial impact caused by inventory leakage
- Classify inventory into operational risk buckets
- Identify high-risk products, categories, and subcategories
- Analyze inventory aging exposure
- Support executive-level decision-making
- Recommend corrective business actions
- Introduce KPI ownership and accountability tracking

---

## Tools & Technologies Used

| Tool | Purpose |
|---|---|
| MySQL | Data extraction and inventory analysis |
| Power BI | Dashboard development and visualization |
| DAX | KPI calculations and business logic |
| AdventureWorks2019 | Source dataset |

---

## SQL Analysis Performed

The SQL layer of the project focused on:
- Inventory aggregation
- Dead stock identification
- Sales vs inventory comparison
- Financial loss calculation
- Inventory aging analysis
- Inventory health classification
- Category and subcategory risk analysis

### Key SQL Concepts Used
- JOINs & LEFT JOINs
- Aggregate Functions
- CASE Statements
- COALESCE
- GROUP BY
- Financial calculations
- Inventory risk logic

---

## Inventory Risk Classification Logic

Inventory was classified into operational buckets based on sales activity and inventory exposure.

| Status | Description |

| Healthy | Inventory moving normally |
| Slow Moving | Low sales compared to inventory quantity |
| Potential Dead Stock | Very low inventory turnover |
| Dead Stock | Products with zero sales |

Additional aging classification was implemented using:
- Last inventory update date
- Dataset-relative aging analysis
- Inventory aging buckets

---

## DAX Measures & KPIs

The Power BI dashboard includes advanced DAX calculations such as:
- Total Inventory Value
- Total Sales Quantity
- Dead Stock Value
- Dead Stock Percentage
- Dead Stock Products Count
- Risky Inventory Value
- Slow Moving Value
- Risky Products Count
- Inventory Aging Buckets
- Dynamic Drill-through Titles

---

## Dashboard Structure

### 1. Executive Overview

This page provides a high-level summary of inventory health and financial exposure.

#### Included Visuals
- KPI Cards
- Dead Stock by Category
- Top Dead Stock Products
- Dead Stock by Subcategory
- Inventory Health Distribution
- Financial Impact by Inventory Status
- Interactive Slicers

#### Executive Insights
The analysis identified that:
- Dead stock represents 6.05% of total inventory value
- Components category contributes the highest financial risk
- Dead stock exposure exceeds $1.22M
- Certain products repeatedly appear as operational risks

---

### 2. Product Risk Investigation

This page focuses on operational investigation and inventory aging analysis.

#### Included Features
- Drill-through functionality
- Risk KPI cards
- Inventory aging analysis
- Risk product investigation table
- Aging bucket exposure analysis
- Conditional formatting for risk visibility

#### Key Operational Findings
The analysis revealed:
- Most risky inventory has remained unsold for more than 2 years
- Dead stock contributes the largest portion of inventory risk
- Seat Assemblies, Wheels, and Saddles repeatedly appear as high-risk products
- Inventory aging suggests possible forecasting and procurement inefficiencies

---

### 3. Executive Recommendations & Action Plan

This page transforms analytical findings into strategic business recommendations.

#### Included Sections
- Key Findings
- Business Recommendations
- Strategic Impact Assessment
- KPI Ownership Table
- Action Plan Timeline

#### Strategic Recommendations
- Reduce procurement quantities for low-turnover products
- Improve demand forecasting processes
- Introduce inventory monitoring alerts
- Conduct periodic inventory risk reviews
- Launch inventory liquidation campaigns for aging stock

---

## KPI Targets & Accountability

The project introduces business accountability by assigning ownership and measurable KPIs.

| Issue | Owner | KPI | Timeline |

| Dead Stock | Procurement Team | Reduce Dead Stock % below 3% | 6 Months |
| Aging Inventory | Warehouse Operations | Reduce 2+ Year Inventory by 25% | 12 Months |
| Overstocking | Demand Forecasting Team | Improve Inventory Turnover | Quarterly |
| Slow Moving Products | Category Management | Reduce Slow Moving Inventory Value | 6 Months |

---

## Financial Impact Analysis

The dashboard identified:

| Metric | Value |

| Total Inventory Value | $20.09M |
| Dead Stock Value | $1.22M |
| Dead Stock Percentage | 6.05% |
| Risky Inventory Value | $2.23M |

The analysis suggests that reducing dead stock inventory by 50% could potentially release more than $600K in tied inventory capital.

---

## Business Analyst Perspective

This project was designed to move beyond descriptive analytics by addressing:
- Root cause investigation
- Financial leakage analysis
- Operational accountability
- Strategic business recommendations
- KPI ownership
- Executive decision support

The objective was not only to detect inventory issues, but also to answer:
- Why is the issue happening?
- Which area is responsible?
- What actions should be taken?
- What KPIs should be monitored?
- What business impact can be achieved?

---

## Key Skills Demonstrated

### Technical Skills
- SQL Querying
- Data Modeling
- Power BI Development
- DAX Calculations
- Drill-through Navigation
- KPI Development
- Data Visualization

### Business & Analytical Skills
- Inventory Risk Analysis
- Financial Impact Assessment
- Operational Investigation
- Executive Reporting
- Strategic Recommendations
- KPI Ownership Design
- Business Storytelling

---

## Dataset

This project uses the AdventureWorks2019 sample database.

Dataset source:
https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure


---


## Conclusion

This project demonstrates how SQL and Power BI can be combined to transform raw operational inventory data into strategic business intelligence.

The final solution provides:
- Executive-level inventory visibility
- Financial exposure analysis
- Operational risk investigation
- Actionable business recommendations
- KPI-driven accountability tracking

The dashboard was designed not only to analyze inventory data, but to support real business decisions and operational improvement initiatives.