# 🏦 Banking Loan Analytics Dashboard

> **An End-to-End Banking Analytics Project built using SQL, Python, Power BI, and Excel to analyze customer risk, loan portfolio performance, approval trends, and payment behavior.**

---

## 📌 Project Overview

Financial institutions process millions of loan applications every year. Making informed lending decisions requires analyzing customer demographics, credit history, repayment behavior, and loan performance.

This project provides an interactive Business Intelligence dashboard that helps financial institutions:

- Monitor loan portfolio performance
- Identify high-risk customers
- Analyze approval trends
- Track repayment behavior
- Improve lending decisions using data

The project follows the complete Data Analytics workflow:

> Raw Data → Python Data Cleaning → Feature Engineering → MySQL Database → SQL Analysis → Power BI Dashboard

---

# 📊 Dashboard Pages

### 🏠 Home 
Project summary, navigation menu, dashboard highlights, and business overview.

### 📈 Executive Overview
High-level KPIs including:

- Total Customers
- Loan Amount
- Default Rate
- Outstanding Debt
- Approval Rate
- Active Loans

---

### ⚠️ Customer Risk Analysis

Analyze customer default behavior by:

- Age Group
- Gender
- Income Group
- Occupation
- Education
- Family Status
- Credit Score

Highlights:

- High Risk Customers
- Risk Matrix
- Default Distribution
- Debt Utilization

---

### 💳 Credit Portfolio Analysis

Portfolio level insights including:

- Loan Distribution
- Contract Types
- Credit Score Groups
- Outstanding Debt
- Credit vs Goods Price
- Portfolio Composition

---

### ✅ Loan Application & Approval Analysis

Analyze loan applications using:

- Approval Rate
- Previous Applications
- Approved vs Refused Loans
- Income Groups
- Credit Score Groups
- Education
- Family Status

---

### 💰 Payment Behavior & Collections Analysis

Track customer repayment performance using:

- Average Late Days
- Late Payment Rate
- Payment Status
- Outstanding Debt
- Collection Performance
- Recovery Analysis

---

# 🎯 Business Objectives

- Understand customer risk profile
- Reduce loan defaults
- Improve approval decisions
- Monitor portfolio quality
- Analyze repayment trends
- Support business decision-making

---

# 🛠 Tech Stack

| Tool | Purpose |
|-------|----------|
| 🐍 Python | Data Cleaning & Feature Engineering |
| 🐬 MySQL | Data Storage & SQL Analysis |
| 📊 Power BI | Interactive Dashboard |
| 📑 Excel | Initial Data Exploration |

---

# 🧹 Data Preparation

The raw dataset was cleaned using Python.

Performed operations include:

- Missing value treatment
- Feature Engineering
- Data Type Conversion
- Duplicate Removal
- Aggregation of Installment Payments
- Creation of Business Metrics
- Customer Segmentation
- Risk Classification

---

# 📂 Dataset

Source:
Home Credit Default Risk Dataset (Kaggle)

The original dataset contains customer loan applications,
bureau records, previous applications,
and installment payment history.

Due to GitHub file size limitations,
the original raw datasets are not included in this repository.

The project combines customer loan information including:

- Customer Details
- Loan Amount
- Credit Amount
- Income
- Contract Type
- Previous Applications
- Installment Payments
- Debt Information
- Credit Scores

After preprocessing:

- **307,507 Customers**
- **150+ Features**
- **Integrated Dataset Ready for BI**

---

## 🔄 Project Workflow
```text
Raw Banking Dataset
        │
        ▼
Exploratory Data Analysis (Python)
        │
        ▼
Data Cleaning
        │
        ▼
Feature Engineering
        │
        ▼
Data Integration & Merging
        │
        ▼
Final Analytical Dataset
        │
        ▼
MySQL Database
        │
        ▼
Business SQL Analysis (35+ Queries)
        │
        ▼
Power BI Dashboard Development
        │
        ▼
Business Insights & Decision Support
```


# 📈 Key KPIs

- 👥 Total Customers
- 💰 Total Loan Amount
- 💳 Average Credit
- 📉 Default Rate
- 💼 Active Loans
- 📊 Approval Rate
- 💸 Outstanding Debt
- ⏰ Average Late Payments

---

# 📊 Dashboard Features

✔ Interactive Navigation

✔ Dynamic Slicers

✔ Drill Down Analysis

✔ Cross Filtering

✔ Risk Segmentation

✔ Customer Segmentation

✔ Portfolio Analysis

✔ Collection Monitoring

✔ Responsive Layout

---

# 📸 Dashboard Preview

## Home

![Home](Screenshots/Home.png)

---

## Executive Overview

![Executive Overview](Screenshots/Executive.png)

---

## Customer Risk Analysis

![Customer Risk Analysis](Screenshots/Customer%20Risk.png)

---

## Credit Portfolio Analysis

![Credit Portfolio Analysis](Screenshots/Credit%20Portfolio.png)

---

## Loan Application Analysis

![Loan Application Analysis](Screenshots/Loan%20Application.png)

---

## Payment Behavior Analysis

![Payment Behaviour Analysis](Screenshots/Payment%20Behaviour.png)

---


## 📂 Project Structure

```text
Banking-Loan-Analytics-Dashboard
│
├── 📁 Dataset
|   └── banking_loan_analytics_final.csv
│
├── 📁 Notebooks
│   ├── 01_application_train_EDA.ipynb
│   ├── 02_bureau_EDA.ipynb
│   ├── 03_previous_application_EDA.ipynb
│   ├── 04_installments_EDA.ipynb
│   ├── 05_feature_engineering.ipynb
│   ├── 06_data_merging.ipynb
│   └── 07_final_dataset_creation.ipynb
│
├── 📁 Dashboard
│   └── Banking Loan Analytics Dashboard.pbix
│
├── 📁 SQL
│   └── banking_analytics_queries.sql
│
├── 📁 Screenshots
│   ├── Home.png
│   ├── Executive.png
│   ├── Customer Risk.png
│   ├── Credit Portfolio.png
│   ├── Loan Application.png
│   └── Payment Behaviour.png
│
├── README.md
└── LICENSE
```

---

# 📌 SQL Analysis

The project includes **35+ Business SQL Queries** covering:

- Customer Analysis
- Loan Analysis
- Risk Analysis
- Approval Analysis
- Payment Analysis
- Portfolio Analysis
- Debt Analysis

---

# 📊 Power BI Features

- DAX Measures
- Dynamic KPIs
- Custom Navigation
- Interactive Slicers
- Bookmarks
- Drill-through
- Conditional Formatting
- Tooltips
- Responsive Layout

---

# 🚀 Skills Demonstrated

- Data Cleaning
- Feature Engineering
- SQL
- Database Design
- Data Modeling
- DAX
- Data Visualization
- Business Intelligence
- Dashboard Design
- Storytelling with Data

---

# 📌 Key Insights

• Default Rate is approximately 8%.

• Customers aged 20–30 have the highest default rate.

• Lower credit score groups exhibit significantly higher default risk.

• Longer employment duration is associated with lower default rates.

• Outstanding debt is concentrated among medium- and high-risk customers.

• Loan approval rates improve with stronger customer credit profiles.

# 📈 Business Impact

This dashboard enables banking professionals to:

- Detect high-risk customers early
- Improve loan approval strategies
- Monitor repayment performance
- Track portfolio health
- Support data-driven lending decisions

---

# 💡 Business Recommendations

• Strengthen verification for high-risk applicants.

• Prioritize customers with stronger credit scores.

• Monitor customers with increasing outstanding debt.

• Introduce proactive payment reminders for customers showing delayed repayment patterns.

• Review approval criteria for applicants with weak repayment history.


# ⚙️ How to Use

1. Clone Repository

2. Open Power BI Dashboard

3. Review Python notebooks

4. Execute SQL queries

5. Explore dashboard interactions


# 👨‍💻 Author

**Surajsingh Girase**

Data Analyst | Power BI | SQL | Python | Excel

### Connect with me

- LinkedIn: https://linkedin.com/in/surajsingh-girase-265899337
- GitHub: https://github.com/SurajGirase8210

---

⭐ If you found this project useful, consider giving it a **Star** on GitHub!