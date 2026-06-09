# E-Commerce Business Performance Analysis

---

# 1. Executive Summary

## Project Objective

The objective of this project was to analyze marketplace performance using the Olist E-Commerce Dataset and identify opportunities for revenue growth, customer retention, operational improvement, and customer experience enhancement.

The analysis focused on five core business areas:

* Revenue Performance
* Customer Behavior
* Seller Performance
* Operational Efficiency
* Customer Satisfaction

The project combined Python, SQL, and Power BI to transform raw transactional data into actionable business intelligence. The final deliverable was an interactive dashboard designed to support data-driven decision-making.

---

## Dataset Overview

The analysis was performed using the Olist E-Commerce Dataset, a Brazilian marketplace dataset containing customer, seller, order, payment, delivery, and review information.

Multiple datasets were integrated into a unified analytical model.

### Final Analytical Dataset

* Records: 113,425
* Columns: 38

---

## Key Findings

* Total Revenue reached 15.84M.
* The marketplace processed 99,441 orders.
* Total Customers reached 96,096.
* Average Order Value was 159.33.
* Repeat Purchase Rate was only 3.12%.
* Average Customer Rating was 4.02.
* Delayed Order Rate was 7.68%.
* Average Delivery Time was 12.01 days.
* Revenue is concentrated among a relatively small number of categories.
* São Paulo dominates both customer demand and seller activity.
* Delivery delays significantly reduce customer satisfaction.

---

## Business Recommendations

* Improve customer retention through loyalty programs and personalized marketing.
* Reduce delivery delays through logistics optimization.
* Expand investment in high-performing product categories.
* Improve quality within low-rated high-volume categories.
* Expand marketplace penetration beyond major regions.

---

# 2. Business Understanding

## Industry Context

Olist is a Brazilian multi-vendor e-commerce marketplace that connects customers and independent sellers through a unified digital platform.

The business generates value by facilitating product discovery, order fulfillment, payment processing, and customer feedback while enabling sellers to reach a broader customer base.

---

## Business Model

The marketplace ecosystem operates through the following flow:

Customer
→ Order
→ Seller
→ Delivery
→ Review

The platform acts as an intermediary between buyers and sellers while managing transaction and fulfillment processes.

---

## Key Business Areas

### Customer Intelligence

Understanding customer purchasing behavior, location, and retention patterns.

### Product Intelligence

Evaluating category performance and identifying revenue-driving products.

### Seller Intelligence

Assessing seller contribution and marketplace participation.

### Operations Intelligence

Monitoring delivery performance and fulfillment efficiency.

### Customer Experience Intelligence

Understanding satisfaction through ratings and reviews.

---

## Business Questions

The analysis was designed to answer the following questions:

* Which categories generate the highest revenue?
* Which states contribute the most sales?
* How do delivery delays affect ratings?
* How concentrated is marketplace revenue?
* How strong is customer retention?
* Which operational issues have the greatest impact on customer satisfaction?

---

# 3. Dataset Overview

## Dataset

Olist E-Commerce Dataset

---

## Tables Used

| Table                |      Rows |
| -------------------- | --------: |
| Customers            |    99,441 |
| Orders               |    99,441 |
| Order Items          |   112,650 |
| Products             |    32,951 |
| Sellers              |     3,095 |
| Payments             |   103,886 |
| Reviews              |    99,224 |
| Category Translation |        71 |
| Geolocation          | 1,000,163 |

---

## Marketplace Flow

Customer
→ Order
→ Order Items
→ Product
→ Seller

Order → Payment

Order → Review

---

## Dataset Strengths

* Real-world marketplace data
* Customer information
* Seller information
* Payment information
* Delivery information
* Review information
* Multi-table relational structure

---

## Dataset Limitations

* No product names
* No product cost information
* No profit data
* No inventory information
* No warehouse information
* No return data

Despite these limitations, the dataset provides sufficient information for comprehensive business analysis.

---

# 4. Data Audit & Data Cleaning

## Data Audit

A comprehensive audit was performed before analysis.

### Audit Activities

* Missing value analysis
* Data type validation
* Duplicate detection
* Relationship validation
* Data quality assessment

### Key Findings

* No significant duplicate records were identified.
* Business relationships were valid across all tables.
* Missing values were largely operational rather than quality issues.
* Dataset quality was sufficient for business intelligence reporting.

---

## Data Cleaning

### Cleaning Objectives

The goal of cleaning was to preserve business meaning while preparing the data for analysis.

### Cleaning Activities

* Datetime conversion
* Missing value assessment
* Product category standardization
* Data validation
* Analytical dataset preparation

### Missing Value Strategy

Missing values were reviewed individually.

Business-relevant null values were preserved because they reflected actual marketplace conditions rather than errors.

Examples include:

* Missing review comments
* Missing delivery timestamps
* Cancelled orders
* Unavailable orders

### Product Category Translation

Portuguese category names were translated into English to improve readability and stakeholder communication.

### Cleaning Outcome

The cleaned datasets formed the foundation for SQL analysis, KPI development, and dashboard reporting.

---

# 5. Data Modeling

## Objective

The objective of data modeling was to create a unified analytical structure capable of supporting reporting and decision-making.

## Data Model Structure

Customers
↓
Orders
↓
Order Items
├── Products
└── Sellers

Orders → Payments

Orders → Reviews

### Master Dataset Creation

Multiple datasets were merged into a single analytical table.

#### Final Dataset Statistics

* Records: 113,425
* Columns: 38

### Benefits

* Single source of truth
* Faster analysis
* Reduced join complexity
* Consistent KPI calculations
* Improved dashboard performance

---

# 6. Exploratory Data Analysis

## Customer Analysis

### Customer Distribution

Customer activity is heavily concentrated within a few states.

Top customer states include:

* São Paulo
* Rio de Janeiro
* Minas Gerais

These states represent the largest customer markets within the platform.

### Customer Retention

Key Findings:

* Total Customers: 96,096
* Repeat Customers: 2,997
* Repeat Purchase Rate: 3.12%

Most customers make only one purchase, indicating a significant retention opportunity.

### Business Implication

Acquiring customers appears effective, but retaining them remains a challenge.

Organizations with higher repeat purchase rates generally achieve stronger long-term profitability.

## Product Analysis

### Category Performance

Product demand is concentrated among a relatively small number of categories.

Top-performing categories include:

* Bed Bath Table
* Health Beauty
* Sports Leisure

These categories account for a significant share of marketplace activity and revenue generation.

### Additional Findings

* Revenue is concentrated among a limited number of categories.
* Category performance varies significantly across the marketplace.
* High-revenue categories are not always associated with the highest customer ratings.

### Business Implication

Revenue concentration creates dependency on a small group of categories. While these categories drive growth, diversification opportunities should be explored to reduce concentration risk.

---

## Seller Analysis

### Seller Distribution

The marketplace contains a large seller network that supports platform growth and product availability.

### Additional Findings

* The marketplace contains 3,096 active sellers.
* Seller activity is concentrated among a relatively small group of high-performing sellers.
* Seller distribution is heavily concentrated in São Paulo.

### Business Implication

A small number of sellers contribute a disproportionate share of revenue. Maintaining strong relationships with these sellers is critical to marketplace stability and growth.

---

## Operations Analysis

### Delivery Performance

Delivery efficiency plays a major role in overall marketplace performance and customer experience.

### Additional Findings

* Average delivery time was 12.01 days.
* Delayed orders represented 7.68% of all orders.
* Delivery performance varies substantially by region.

### Business Implication

Regional delivery challenges create inconsistencies in customer experience and may negatively impact customer retention.

---

## Customer Experience Analysis

Customer satisfaction was evaluated using review ratings.

### Key Findings

* Average customer rating was 4.02.
* Delivery performance strongly influences ratings.
* Delayed orders receive significantly lower ratings than on-time deliveries.

### Business Implication

Customer experience is closely linked to operational performance. Improving logistics can directly improve customer satisfaction metrics.

---

# 7. SQL Business Analysis

SQL was used to perform targeted business analysis on revenue performance, customer behavior, and operational efficiency.

---

## Revenue Analysis

The revenue analysis focused on identifying the primary drivers of marketplace performance.

### Key Findings

* Revenue generation is concentrated among a relatively small number of product categories.
* A limited number of sellers contribute a significant portion of total marketplace revenue.
* Revenue distribution varies considerably across Brazilian states.
* Marketplace growth generally followed a positive trend throughout the observed period.

### Business Implication

Revenue concentration highlights the importance of protecting high-performing categories while exploring diversification opportunities.

---

## Customer Analysis

Customer-focused SQL analysis was used to understand purchasing behavior and retention.

### Key Findings

* The marketplace served 96,096 unique customers.
* Most customers placed only a single order.
* Repeat customers represent only 3.12% of the customer base.
* Customer demand is heavily concentrated in São Paulo, Rio de Janeiro, and Minas Gerais.

### Business Implication

Customer acquisition is strong, but customer retention remains a major opportunity for future growth.

---

## Operations Analysis

Operational analysis focused on delivery performance and customer satisfaction.

### Key Findings

* Delivery delays negatively impact customer ratings.
* Delayed orders received an average rating of 2.55 compared with 4.14 for on-time deliveries.
* Certain states consistently experience longer delivery times.
* Operational performance is a major driver of customer experience.

### Business Implication

Improving logistics performance is likely to produce measurable improvements in customer satisfaction.

---

# 8. KPI Framework

## Executive KPIs

| KPI                   |      Value |
| --------------------- | ---------: |
| Total Revenue         |     15.84M |
| Total Orders          |     99,441 |
| Total Customers       |     96,096 |
| Average Order Value   |     159.33 |
| Repeat Purchase Rate  |      3.12% |
| Average Rating        |       4.02 |
| Delayed Order Rate    |      7.68% |
| Average Delivery Time | 12.01 Days |

---

## Supporting KPIs

The supporting KPIs provide additional business context and help explain performance drivers behind executive metrics.

### Supporting KPI Results

| KPI                  | Result    |
| -------------------- | --------- |
| Active Sellers       | 3,096     |
| Top Customer State   | São Paulo |
| Top Seller State     | São Paulo |
| Highest AOV Category | Computers |
| Delayed Rating       | 2.55      |
| On-Time Rating       | 4.14      |

### KPI Design Principles

The KPI framework was developed using four principles:

* Business Relevance
* Actionability
* Simplicity
* Executive Visibility

---

# 9. Dashboard Development

## Dashboard Objective

The dashboard was designed to provide a centralized view of marketplace performance and customer experience.

---

## Page 1: Business Performance

### KPI Cards

* Total Revenue
* Total Orders
* Total Customers
* Average Order Value
* Average Rating
* Repeat Purchase Rate

### Visualizations

* Monthly Revenue Trend
* Revenue Concentration by Category
* Top Revenue Generating Categories
* Top Revenue Generating States
* Top Seller IDs by Revenue

---

## Page 2: Customer Experience

### KPI Cards

* Delayed Order Rate
* Average Delivery Time
* Active Sellers
* Top Customer State
* Top Seller State
* Highest AOV Category

### Visualizations

* Impact of Delivery Delays on Customer Ratings
* States with Longest Delivery Times
* Lowest Rated High-Volume Categories
* Top Customer States
* Top Seller States

---

## Dashboard Results

| KPI                   |      Value |
| --------------------- | ---------: |
| Total Revenue         |     15.84M |
| Total Orders          |     99,441 |
| Total Customers       |     96,096 |
| Average Order Value   |     159.33 |
| Repeat Purchase Rate  |      3.12% |
| Average Rating        |       4.02 |
| Delayed Order Rate    |      7.68% |
| Average Delivery Time | 12.01 Days |

---

# 10. Dashboard Benefits

The dashboard provides a centralized decision-support system for monitoring marketplace performance.

Business users can:

* Monitor revenue performance in real time.
* Track customer purchasing behavior.
* Evaluate seller contribution.
* Identify operational bottlenecks.
* Monitor customer satisfaction metrics.
* Support strategic and operational decision-making through interactive analytics.

The dashboard transforms transactional data into actionable business intelligence accessible to both technical and non-technical stakeholders.

---

# 11. Strategic Recommendations

## Improve Customer Retention

### Finding

Repeat Purchase Rate is only 3.12%.

### Recommendation

Implement:

* Loyalty programs
* Personalized recommendations
* Post-purchase engagement campaigns
* Customer reward initiatives

### Expected Impact

Increased customer lifetime value and reduced dependency on customer acquisition.

---

## Reduce Delivery Delays

### Finding

Delayed orders receive significantly lower ratings.

### Recommendation

* Improve logistics efficiency
* Monitor carrier performance
* Optimize fulfillment operations

### Expected Impact

Higher customer satisfaction and improved retention.

---

## Expand High-Performing Categories

### Finding

Revenue is concentrated among a small number of categories.

### Recommendation

Increase investment in:

* Marketing
* Product assortment
* Seller acquisition

for top-performing categories.

### Expected Impact

Accelerated revenue growth.

---

## Improve Low-Rated High-Volume Categories

### Finding

The following categories exhibit weaker customer satisfaction:

* Bed Bath Table
* Furniture Decor
* Computer Accessories
* Watches Gifts
* Garden Tools

### Recommendation

Review:

* Product quality
* Seller performance
* Packaging standards
* Delivery experience

### Expected Impact

Improved customer experience and ratings.

---

## Expand Regional Presence

### Finding

Customer and seller activity is highly concentrated in São Paulo.

### Recommendation

Expand marketing and seller acquisition efforts in underpenetrated regions.

### Expected Impact

Reduced concentration risk and increased growth opportunities.

---

## Strengthen Seller Partnerships

### Finding

A small group of sellers contributes a significant share of revenue.

### Recommendation

Develop seller support and incentive programs.

### Expected Impact

Protects critical revenue streams and improves marketplace stability.

---

# 12. Conclusion

This project transformed raw marketplace transaction data into actionable business intelligence through data auditing, cleaning, modeling, SQL analysis, exploratory data analysis, KPI development, and dashboard creation.

The analysis identified several important business opportunities:

* Customer retention remains low.
* Delivery performance significantly affects customer satisfaction.
* Revenue is concentrated among a small number of categories.
* São Paulo dominates marketplace activity.
* Operational efficiency is a major driver of customer experience.

The final Power BI dashboard provides stakeholders with visibility into revenue performance, customer behavior, seller contribution, operational efficiency, and customer satisfaction.

Overall, the project demonstrates how data-driven decision-making can improve operational performance, strengthen customer relationships, optimize marketplace operations, and support sustainable business growth.

---

# Technical Stack

## Programming & Analysis

* Python
* Pandas
* NumPy
* Jupyter Notebook

## Database & Querying

* SQL

## Visualization

* Power BI

## Data Sources

* CSV Files
* Olist E-Commerce Dataset

## Skills Demonstrated

* Data Cleaning
* Data Modeling
* Exploratory Data Analysis
* SQL Business Analysis
* KPI Development
* Dashboard Design
* Business Intelligence
* Data Storytelling
* Strategic Recommendation Development
