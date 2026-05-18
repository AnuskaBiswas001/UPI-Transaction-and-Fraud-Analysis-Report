# UPI Transaction Fraud Analysis
# Project Overview

**This project focuses on analyzing UPI (Unified Payments Interface) transaction behavior to identify fraud patterns, transaction failures, customer activity trends, and device-related risks. The analysis combines SQL, Python, Excel, and Power BI to perform end-to-end exploratory data analysis and visualization on UPI transaction data.**

**The objective of the project is to uncover actionable insights that can help improve fraud detection, transaction security, and operational reliability in digital payment systems.**

# Objectives
**Analyze UPI transaction patterns and customer behavior**

**Identify fraud-prone transaction categories**

**Detect high-risk device and transaction conditions**

**Study transaction failures and their causes**

**Build an interactive Power BI dashboard for business insights**

**Generate recommendations for fraud prevention and system improvement**

# Tools & Technologies Used
**Excel — Data cleaning and preprocessing**

**SQL — Data querying and analysis**

**Python — Exploratory Data Analysis (EDA) and fraud analysis**

**Pandas - Data manipulation**

**Matplotlib / Seaborn - Data visualization**

**Power BI — Interactive dashboard and visualization**

**Jupyter Notebook — Python analysis workflow**

# End-to-End Analytics Pipeline
**Raw Dataset → SQL Database → SQL Queries → Python Analysis → Power BI Dashboard → Business Insights**

# Workflow Explanation
**Raw UPI transaction data was cleaned and prepared using Excel.**

**The dataset was imported into a SQL database for structured querying.**

**SQL queries were used to extract fraud trends, transaction statistics, and customer behavior metrics.**

**Query outputs were integrated into Python for deeper exploratory data analysis and visualization.**

**Processed insights were presented through an interactive Power BI dashboard.**

# Dataset Description
**The dataset contains simulated UPI transaction records including:**

**Transaction ID**

**Customer ID**

**Amount**

**Transaction Type**

**Merchant Type**

**Device Type**

**Device Status**

**Transaction Status**

**Failure Reason**

# Key Analysis Performed

# SQL Analysis

**SQL DDL scripts to create tables**

**Blank row checks**

**Merchant type transaction analysis**

**Duplicate row checks**

# Python Analysis

**Fraud rate analysis**

**Customer activity segmentation and risk analysis**

**Transaction type distribution and fraud analysis**

**Device risk analysis**

**Merchant type transaction and risk analysis**

**Transaction failure analysis**

**Customer behavior trends**

**Multi-dimentional transaction and fraud distribution**

**Correlation between failures and fraud**

**Visual exploratory analysis using charts**

# Power BI Dashboard

**Interactive dashboard containing:**

**Transaction KPIs**

**Fraud distribution**

**Transaction type analysis**

**Device type trends**

**Failure reason insights**

**Customer activity patterns**

**Fraud Indicator**

**Transaction Timestamp**

# Key Insights
# Rooted Devices Are Major Fraud Drivers
**Rooted devices contribute disproportionately to fraudulent transactions.**

**Fraud rates on rooted devices are significantly higher than non-rooted devices.**
# High Activity Customers Show Higher Failure Rates
**Customers with frequent transactions experience increased failure rates.**

**High transaction activity combined with failures may indicate operational vulnerabilities.**
# Network Errors Increase Fraud Vulnerability
**Network-related failures demonstrate higher fraud association compared to several other failure causes.**
# Fraud Risk Exists Across Transaction Types
**Send and receive transactions dominate transaction volume, while fraud risk remains distributed across multiple categories.**
# Fraud transaction volume shows a gradual upward trend over time
**This increase is likely aligned with the overall growth in transaction volume**

**The fraud rate exhibits significant volatility during the initial months, transaction base expands, the fraud rate stabilizes**
# Western region within the electronics segment exhibits the highest fraud rate (3.01%)
**Indicating a localized concentration of fraud activity in high-value transactions**

# Recommendations
**Strengthen fraud monitoring for rooted devices**

**Improve transaction authentication mechanisms**

**Enhance network reliability and transaction retry systems**

**Monitor high-frequency transaction behavior**

**Implement real-time anomaly detection models**

**Improve user alerts for suspicious activity**

**Monitor sudden spikes in fraud rate volatility as early warning indicators of emerging fraud techniques**

**Enhanced verification and risk-scoring mechanisms for electronics transactions in the Western region**

# Author

**Anuska Biswas**

**UPI Transaction Fraud Analysis Project**

