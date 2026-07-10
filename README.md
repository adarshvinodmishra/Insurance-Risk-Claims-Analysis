# 🚗 Insurance Risk & Claims Analysis

An interactive Power BI dashboard analyzing 37,500+ auto insurance policies to identify high-risk customer segments and claim patterns, backed by a star-schema data model.

![Dashboard Screenshot](images/dashboard.png)

## 📌 Overview
Built a risk-analysis dashboard for a car insurance portfolio — surfacing claim frequency, claim amount, and policy distribution across customer demographics (age, education, marital status, gender) and vehicle attributes (make, use, coverage zone).

## 🛠️ Tech Stack
- **Power BI** — dashboard + DAX measures
- **Excel** — data prep
- **SQL (SQLite)** — analysis queries
- Basic **star schema** data model (fact & dimension tables)

## 📊 Key KPIs
| Metric | Value |
|---|---|
| Total Policies | 37,542 |
| Average Claim Amount | $5.0K |
| Total Claim Amount | $187.8M |
| Male / Female Split | 18.7K / 18.8K |

## 🔍 What the dashboard shows
- Total Policies by Car Use, Car Make, Coverage Zone, Car Year
- Total Policies by Age Group and by Kids Driving
- Claim Amount broken down by Education & Marital Status
- High-risk segment identification via claim frequency

## 📁 Folder Structure
```
Insurance-Risk-Claims-Analysis/
│── README.md
│── data/
│   ├── raw_data.csv
│   └── cleaned_data.csv
│── sql/
│   └── analysis_queries.sql
│── notebooks/
│   └── EDA.ipynb
│── scripts/
│   └── cleaning.py
│── dashboard/
│   └── insurance_risk_claims.pbix
│── images/
│   └── dashboard.png
│── requirements.txt
│── .gitignore
```

## ▶️ How to run
```bash
pip install -r requirements.txt
python scripts/cleaning.py
jupyter notebook notebooks/EDA.ipynb
```
Open `dashboard/insurance_risk_claims.pbix` in Power BI Desktop to view the interactive report.

## 📈 Key Insight
Claim amounts skew higher among Bachelors-educated, single policyholders, and average claim frequency rises with more kids driving on the policy — pointing to specific segments worth targeted premium adjustments.
