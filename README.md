# Banking Customer Segmentation Project

> **Disclaimer:** Data used in this project is simulated for demonstration purposes and does not represent real customer or account information.

A comprehensive Power BI solution for banking customer segmentation, combining SQL-based data preparation with an interactive 4-page reporting experience. This dashboard provides a 360-degree view of the customer portfolio, enabling stakeholders to monitor risk, evaluate individual profiles, and drive actionable customer care solutions.

## Business Objective
In the retail and corporate banking sector, understanding customer behavior and lifecycle stages is critical. This dashboard addresses key business needs by:
* **Holistic Portfolio Management:** Providing a macro-view of customer distribution across 20 final segments.
* **Proactive Risk Mitigation:** Tracking at-risk accounts, monitoring debt groups, and forecasting NPL (Non-Performing Loan) provisioning needs.
* **Targeted Customer Care:** Empowering Relationship Managers (RMs) with data-driven triggers for Cross-Selling, Retention, and Activation.

## Tech Stack & Data Architecture
* **Data Transformation :** **dbt (Data Build Tool)** & **SQL**. Transitioned from a monolithic SQL script to a modular Medallion architecture (Bronze, Silver, and Gold layers) to standardize source data, process complex customer segmentation logic, and improve code maintainability and data lineage tracking.
* **Version Control:** **Git & GitHub** for tracking dbt models and ensuring robust version control for the data transformation pipeline.
* **Business Intelligence:** **Power BI** (Interactive report design, UI/UX optimization).
* **Data Modeling:** Optimized Star Schema architecture connecting Fact tables with Dimension tables (Customers, Branches, Products). 
* **Advanced Analytics:** **DAX** (Custom measures for risk scoring, trend ratios, cross-sell matrix logic, and dynamic maturity tracking).
---
## Project Structure
```
customer_segmentation/
├── dbt_project.yml                       
├── models/
│   ├── sources.yml                       
│   ├── schema.yml                        
│   │
│   ├── bronze/                           
│   │   ├── bronze_customer.sql         
│   │   ├── bronze_customer_segment.sql   
│   │   ├── bronze_department.sql       
│   │   ├── bronze_deposit_account.sql  
│   │   ├── bronze_deposit_balance.sql 
│   │   ├── bronze_loan_account.sql   
│   │   ├── bronze_loan_balance.sql 
│   │   ├── bronze_product.sql
│   │   ├── bronze_region.sql
│   │   └── bronze_staff.sql       
│   │
│   ├── silver/                           # Data processing layer 
│   │   ├── silver_customer.sql
│   │   ├── silver_customer_segment.sql
│   │   ├── silver_department.sql
│   │   ├── silver_deposit_account.sql
│   │   ├── silver_deposit_balance.sql
│   │   ├── silver_loan_account.sql
│   │   ├── silver_loan_balance.sql
│   │   ├── silver_product.sql
│   │   ├── silver_region.sql
│   │   ├── silver_staff.sql
│   │              
│   │
│   └── gold/                             # Building business metrics, segmentation and reporting tables for Power BI
│       ├── gold_account_metrics.sql
│       ├── gold_as_of_date.sql
│       ├── gold_tenure_metrics.sql 
│       ├── gold_product_metrics.sql
│       ├── gold_deposit_metrics.sql
│       ├── gold_fact_du_no_asof.sql
│       ├── gold_fact_tien_gui_asof.sql
│       ├── gold_loan_metrics.sql
│       ├── gold_customer_product.sql
│       ├── gold_customer_staff.sql
│       ├── gold_customer_department.sql
│       ├── gold_customer_base.sql                # One row per customer combining all gold metrics
│       ├── gold_customer_sub_segments.sql        # Value, relationship, life cycle, product, risk flags
│       ├── gold_customer_final_segmentation.sql  # Combines 5 dimensions into 20 customer segments
│       ├── gold_customer_360.sql                 # Customer-level table for the Customer 360 page
│       └── gold_cross_sell_matrix.sql            # Product affinity matrix for cross-sell opportunities
│       
├── macros/
│   └── translate_term_type.sql           # Reusable macro for term type labels
├── seeds/
│   └── product_mapping.csv               # Product mapping reference (115 products)
└── analyses/
│   └── risk_score_eda.ipynb              # EDA and find the cutoff using Youden's J method
├──snapshots
├──tests
```
## 📊 Dashboard Overview & Key Insights

### 0. dbt docs
<img width="1860" height="803" alt="image" src="https://github.com/user-attachments/assets/25759a70-f678-4be1-b23a-96b089d4f385" />

### 1. Data Model 
<img width="1694" height="936" alt="Ảnh chụp màn hình 2026-10-19 160848" src="https://github.com/user-attachments/assets/ee9f6f88-7967-49f9-b74c-c73253a6ae7d" />

### 2. Cover Page
Landing page introducing the four report sections with a consistent. Features clickable navigation cards for a seamless user experience.

<img width="1440" height="808" alt="Ảnh chụp màn hình 2026-10-13 115412" src="https://github.com/user-attachments/assets/01706b51-b081-44dd-871f-ea70a1326635" />

### 3. Customer 360
Portfolio-level overview of the entire customer base tracking total customers, balances, and macro-trends.
* **Key Features:** Total customers and balance KPIs, Final Customer Segment Distribution (19 segments), Dual-line trend chart for Loan vs. Deposit, and Product/Activity donut charts.
* **💡 Snapshot Insight:** The portfolio shows a significant concentration of **Dormant Customers (26.61%)** and customers with **No Product (67.01%)**. Additionally, the macro trend highlights a shift from Q1-2025, where total deposits surged and stabilized above loan balances.

<img width="1244" height="698" alt="image" src="https://github.com/user-attachments/assets/8349de25-3778-4ea1-a339-649279fe3ce0" />

### 4. Customer Individual Profile
A full 360° view of a single selected customer (searchable by CIF & Name) designed for Relationship Managers.

* **Key Features:** Customer demographics, Relationship Manager details, relationship value and risk indicators, quarterly deposit and loan trends, balance comparison against quarterly averages, trend ratio gauges, and an account-level breakdown table.
* **💡 Snapshot Insight:** The dynamic Radar Chart and Trend Ratios provide an overview of customer relationships. For example, CIF 3000001721 (Ngô Thị Hà) is identified as a **Deposit-Leaning Customer** in the **Diamond Plus** segment, with a relationship value of **8.55bn**. The customer has a deposit balance of **5.72bn** compared to a loan balance of **2.83bn**, with Deposit and Loan Trend Ratios of **0.86** and **0.92**, respectively.

<img width="1441" height="808" alt="image" src="https://github.com/user-attachments/assets/9f796d7c-fbee-4f15-8f25-191274a575b9" />

### 5. Customer Risk Management
Monitoring and analysis of at-risk customers to support credit risk departments.
* **Key Features:** At-risk KPIs (requiring NPL provision, with collateral), Worst Debt Group Trend, and a Box-and-Whisker plot for Risk Score Range by Segment.
* **💡 Snapshot Insight:** A massive **72.02%** of at-risk customers fall into the "Potential Risk - No Product Relationship" bucket. The Box-and-Whisker plot clearly flags corporate segments, particularly **"Large Enterprise" (highlighted in red)**, as having a significantly skewed risk distribution compared to retail segments.

<img width="1240" height="696" alt="image" src="https://github.com/user-attachments/assets/1f95fe79-41f6-4901-9766-ab8f654f0ba6" />

<img width="1243" height="696" alt="image" src="https://github.com/user-attachments/assets/bfcec0c9-8db5-4f88-b4a7-ce8037380cf6" />

### 6. Customer Care Solutions
An actionable, three-tab section supporting CRM activities with a persistent left-hand KPI panel.

* **Tab 1: Customer Expansion**
  * **Key Features:** Interactive Cross-Sell Matrix mapping row-product vs. column-product ownership.
  * **💡 Snapshot Insight:** The matrix reveals highly siloed product ownership. Cross-selling success is currently concentrated in specific niches (e.g., 100% overlap between document discounting and corporate business loan), leaving vast white space for broader retail expansion campaigns.

<img width="1441" height="807" alt="image" src="https://github.com/user-attachments/assets/5ac02542-de84-4cae-91b4-482ec0761e03" />

* **Tab 2: Customer Retention**
  * **Key Features:** Horizontal bar chart ranking customers by balance decline %, alongside a dynamic account maturity tracker.
  * **💡 Snapshot Insight:** Highlights immediate churn risks by pinpointing high-value accounts experiencing sharp balance drops (up to **-6.59%** in deposits and **-8.64%** in loans). RMs can cross-reference this with impending maturity dates (e.g., spikes in July/August 2026) to intervene preemptively.

<img width="1442" height="808" alt="image" src="https://github.com/user-attachments/assets/1f183932-fbe2-4f33-8b24-7c2b4309bae7" />

<img width="1440" height="811" alt="image" src="https://github.com/user-attachments/assets/d0919f00-a9f3-4112-b387-b93c2847eab4" />

* **Tab 3: Customer Activation**
  * **Key Features:** Box-and-whisker plot for Activation Priority Score and workload distribution by department.
  * **💡 Snapshot Insight:** The activation workload is heavily unbalanced, with the **Retail Department** bearing the brunt of the backlog (666 accounts requiring immediate activation), indicating a need for prioritized resource allocation.
 
<img width="1242" height="699" alt="image" src="https://github.com/user-attachments/assets/6e68fa8a-4128-4797-82fb-31ff6b5a8cdd" />

---
## 🔗 Live Dashboard
Click here to interact with the dashboard: 
(https://report.onhandbi.com/public/report?token=eyJhbGciOiJIUzI1NiJ9.eyJwdWJsaWNfbGlua19pZCI6NzE1LCJoYXNfcGFzc2NvZGUiOmZhbHNlLCJ0aW1lIjoxNzg2MDA3Mjg0fQ.M4cbgQ6xn6y_zWycfSIzMAW2LBwD19wTxxRUeMWqWAU)
or
(https://admin.onhandbi.com/user/report/TVRjME1BPT0=?tenant=ohbi_tenant)
