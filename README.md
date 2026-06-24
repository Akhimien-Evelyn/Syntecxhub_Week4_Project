# Syntecxhub_Week4_Project
Power BI dashboard analyzing a bank's loan portfolio (38.58K applications, $435.76M funded), tracking loan performance, default risk, and borrower segmentation using DAX measures, KPI cards, and interactive slicers. Built during Week 4 of the SyntecxHub Data Analytics Internship.
# 🏦 Bank Loan Report | SQL + Power BI Analysis

## 📌 Project Overview
An end-to-end data analytics project analyzing a bank's loan portfolio of **38.58K applications** totaling **$435.76M in funded amount** and **$473.07M in amount received**. The project combines **SQL Server (SSMS)** for data querying and KPI derivation with a **4-page interactive Power BI dashboard** (Summary, Overview, Details, Key Insights And Recommendations) for visualization and reporting.

Built as part of **Week 4** of the SyntecxHub Data Analytics Internship.

## 🎯 Objective
To evaluate the health of a bank's loan portfolio by identifying:
- The proportion of "good" vs. "bad" loans
- Key drivers of loan performance (purpose, tenure, home ownership, term)
- Month-over-month and Month-to-Date trends in funding and repayment
- Risk indicators (interest rate, debt-to-income ratio) across loan statuses

## 🗃️ SQL Analysis (SQL Server / SSMS)
All core KPIs were first derived directly in SQL before being visualized in Power BI:
- Total, MTD, and PMTD loan applications, funded amount, and amount received
- Month-on-month growth calculations
- Average interest rate and average DTI (overall, MTD, and PMTD)
- Good loan vs. Bad loan percentage, application count, funded amount, and received amount
- Loan status grid view (Fully Paid, Charged Off, Current) with aggregated metrics
- Monthly trend grid view using `DATENAME(MONTH, issue_date)`
- State-level breakdown, including top states by funded amount and application volume
- Loan term analysis (36 vs. 60 months)
- Employee length analysis

## 📊 Power BI Dashboard

### 1. Summary
- KPI cards: Total Applications, Funded Amount, Amount Received, Avg Interest Rate, Avg DTI (with MTD & MoM deltas)
- Good Loan vs. Bad Loan donut breakdown (86.18% vs. 13.82%)
- Loan Status table (Fully Paid, Charged Off, Current) with funded/received amounts and risk metrics

### 2. Overview
- Total Amount Received trend by month (Jan–Dec)
- Geographic distribution map (Total Amount Received by State)
- Breakdown by loan term, employee length, purpose, and home ownership
- Dynamic measure selector and slicers (State, Grade, Good vs. Bad Loan)

### 3. Details
- Granular loan-level table: ID, Purpose, Home Ownership, Grade/Sub-Grade, Issue Date, Funded Amount, Interest Rate, Installment, Amount Received
- Fully filterable by State, Grade, and Good vs. Bad Loan status

### 4. Key Insights
- **86.18%** of the loan book is performing well (Fully Paid + Current); **13.82%** is Charged Off
- Charged Off loans show a **~43% loss rate** ($65.53M funded vs. $37.28M recovered)
- Debt consolidation is the dominant loan purpose at **$0.25bn**, more than 3x any other category
- Borrowers with **10+ years** employment tenure received the highest funded amount ($126M) — tenure correlates strongly with loan volume
- Charged Off loans carry the highest average interest rate (13.88%) and DTI (14.00%), confirming risk-based pricing is broadly aligned
- Total Amount Received grew from **$28M to $58M** month-over-month across the year

## 🛠️ Tools & Techniques
- **SQL Server (SSMS)**: Aggregate functions, CASE-based segmentation, date functions (`MONTH`, `YEAR`, `DATENAME`), GROUP BY/ORDER BY analysis, MTD/PMTD comparative queries
- **Power BI**: DAX measures, calculated columns, donut/bar/area/map visuals, slicers, dynamic measure selection
- **Data Modeling**: Loan status segmentation, good/bad loan flagging

## 📊 Dashboard Preview
<img width="1322" height="744" alt="BANK LOAN REPORT SUMMARY" src="https://github.com/user-attachments/assets/18ca2bc0-43ed-4623-ac00-00fbdf725354" />
<img width="1325" height="749" alt="BANK LOAN REPORT OVERVIEW" src="https://github.com/user-attachments/assets/e8e5f81d-be5d-4258-8a78-3c1575433763" />
<img width="1325" height="746" alt="BANK LOAN REPORT DETAILS" src="https://github.com/user-attachments/assets/05465e32-0b34-4b88-8bed-74169021ae30" />
<img width="1329" height="745" alt="BANK LOAN INSIGHTS AND RECOMMENDATION" src="https://github.com/user-attachments/assets/9df9dbd2-0902-4975-acdc-b99771efe454" />



## 🚀 How to Use
1. Run `bank_loan_analysis.sql` in SQL Server Management Studio against the `bank_loan_data` table to reproduce all KPIs
2. Open `Bank_Loan_Report.pbix` in Power BI Desktop to explore the visual dashboard
3. Use the State, Grade, and Purpose slicers to filter the data
4. Switch between Summary, Overview, Details, Keyinsights and Recommendation pages using the navigation buttons

## 📁 Files
- `bank_loan_analysis.sql` — SQL Server script for KPI derivation
- `Bank_Loan_Report.pbix` — Power BI dashboard file
- `screenshots/` — Dashboard page exports

## 👤 Created By
**Akhimien Evelyn**

Data Analytics Intern 

LinkedIn: : https://tinyurl.com/mpe7h358

Email: akhimienevelyn.ae@gmail.com
