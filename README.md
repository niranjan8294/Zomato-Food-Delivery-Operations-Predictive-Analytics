# Zomato Food Delivery Operations Analysis & Prediction

[![Python 3.10+](https://img.shields.io/badge/Python-3.10%2B-blue.svg?logo=python&logoColor=white)](https://www.python.org/)
[![Power BI](https://img.shields.io/badge/Power_BI-Desktop-F2C811.svg?logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![SQL Analytics](https://img.shields.io/badge/SQL-Advanced_Analytics-4479A1.svg?logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![Scikit-Learn](https://img.shields.io/badge/ML-Scikit--Learn-F7931E.svg?logo=scikit-learn&logoColor=white)](https://scikit-learn.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

An enterprise-grade, end-to-end Data Analytics & Predictive Machine Learning project built on **45,584 food delivery transactions** across multiple metropolitan regions.

---

##  Executive Summary & Key Highlights

This project addresses key operational bottlenecks in food delivery logistics—specifically **delivery duration latency**, **traffic congestion delay friction**, and **rider efficiency allocation**.

- **Raw & Modeled Operations Dataset**: Built on **45,584 food delivery orders** ([Dataset/Zomato Dataset.csv](Dataset/Zomato%20Dataset.csv), 20 raw columns; extended to 26 feature columns in the SQL schema and Power BI model).
- **Advanced SQL Analytics**: Formulated 15 analytical SQL queries utilizing `CTEs`, `DENSE_RANK()`, and `ROW_NUMBER()` to analyze city performance, traffic/weather bottlenecks, and rider scorecards.
- **Predictive Machine Learning**: Trained and benchmarked Linear Regression, Decision Tree, and Random Forest Regressors to predict delivery duration (**Random Forest $R^2 = 0.800$, MAE = 3.30 min**).
- **Interactive Power BI Dashboard**: Complete 3-page Zomato-branded visual dashboard ([Dashboard/ZomatoDashboard.pbix](Dashboard/ZomatoDashboard.pbix)).

---

##  Operational Benchmark Metrics

| Metric Name | Value / Benchmark | Target SLA | Status / Delta |
| :--- | :--- | :--- | :--- |
| **Total Completed Orders** | 45,584 Orders | Complete Dataset | ✅ 100% Validated |
| **Average Delivery Duration** | 26.29 minutes | < 25.0 minutes | ⚠️ +1.29 min Variance |
| **Late Delivery Rate (>30 min)** | 26.6% | < 15.0% | 🚨 Critical Action Required |
| **Average Rider Rating** | 4.64 / 5.00 | > 4.50 | ✅ Exceeds Benchmark |
| **Average Route Distance** | 9.55 km | N/A | Haversine Calculated |
| **Traffic Jam Delay Impact** | +12.50 minutes | < +5.0 minutes | 🔴 Primary Bottleneck |

---

##  Power BI Interactive Dashboard Pages

### Page 1: Executive Operations Dashboard
KPI metric cards (`45,584` Total Orders, `26.29 min` Avg Time, `4.64` Rating, `9.55 km` Distance), territory bar chart, hourly volume & latency trend, and vehicle fleet donut chart.

![Page 1 Executive Summary](Images/dashboard_page1.png)

---

### Page 2: Logistics & Traffic Bottleneck Analytics
Traffic bottleneck latency bar chart, weather vs traffic delay matrix heatmap, and route distance vs duration scatter plot.

![Page 2 Logistics Analytics](Images/dashboard_page2.png)

---

### Page 3: Rider Performance Scorecard
Top performing riders leaderboard table and rider age demographics order volume column chart.

![Page 3 Rider Scorecard](Images/dashboard_page3.png)

---

##  Repository Directory Structure

```text
Zomato-Delivery-Analytics-main/
│
├── README.md                          # Master GitHub documentation & project guide
├── requirements.txt                   # Python dependencies manifest
│
├── Dashboard/
│   └── ZomatoDashboard.pbix           # Interactive 3-Page Power BI Report File
│
├── Dataset/
│   └── Zomato Dataset.csv             # Food delivery operations dataset (45,584 rows, 20 columns)
│
├── Images/
│   ├── Food Delivery Analysis Report.png
│   ├── dashboard_page1.png
│   ├── dashboard_page2.png
│   ├── dashboard_page3.png
│   ├── distance_vs_time.png
│   ├── feature_importance.png
│   └── traffic_weather_delay_matrix.png
│
├── SQL/
│   ├── schema.sql                     # Table DDL (26 columns), data types & indexes
│   └── analysis.sql                   # 15 Analytical SQL queries (CTEs, DENSE_RANK, ROW_NUMBER)
│
├── Python/
│   ├── EDA.ipynb                      # Exploratory Data Analysis & visual insights notebook
│   └── Model.ipynb                    # Machine Learning delivery time prediction notebook
│
├── Reports/
│   ├── Business_Problem.pdf           # Business charter & KPI matrix PDF report
│   ├── Final_Report.pdf               # Comprehensive technical & business executive PDF report
│   └── Recommendations.pdf            # Actionable strategic recommendations roadmap PDF
│
└── Presentation/
    └── Project_Presentation.pptx      # 3-slide PowerPoint executive presentation
```

---

##  Advanced SQL Analytics Catalog

The [`SQL/analysis.sql`](SQL/analysis.sql) file contains 15 analytical SQL queries:

- **Query 1**: Executive KPI Overview (Volume, Avg Duration, Lateness %, Ratings, Distance).
- **Query 2**: City Performance Ranking & Lateness Rate using `DENSE_RANK()`.
- **Query 3**: Traffic Density Impact on Delivery Delays & Kitchen Prep Time.
- **Query 4**: Weather Condition Delay Risk Matrix.
- **Query 5**: Top Performing Delivery Riders Scorecard using `ROW_NUMBER()`.
- **Query 6**: Peak Hour Order Volume & Delay Bottlenecks.
- **Query 7**: Multi-Delivery Friction & Stacking Impact.
- **Query 8**: Vehicle Type Efficiency & Speed Comparison.
- **Query 9**: Vehicle Condition & SLA Failure Rate.
- **Query 10**: Festival Impact on Delivery & Prep Time.
- **Query 11**: Distance Category Breakdown & Late Rate.
- **Query 12**: Rider Age Demographics & Rating Distribution.
- **Query 13**: Order Type Prep & Total Duration.
- **Query 14**: Multi-Factor High-Delay (>40 min) Root Cause CTE Matrix using `DENSE_RANK()`.
- **Query 15**: Rider Rating Tier & On-Time SLA Performance.

---

##  Machine Learning Model Performance Matrix

Evaluated three predictive regression models on 20% hold-out test set:

| Model Algorithm | $R^2$ Score | MAE (Minutes) | RMSE (Minutes) | Status |
| :--- | :--- | :--- | :--- | :--- |
| **Linear Regression** | `0.549` | `4.99` | `6.31` | Baseline Model |
| **Decision Tree Regressor** | `0.775` | `3.46` | `4.45` | Non-Linear Fit |
| **Random Forest Regressor** | **`0.800`** | **`3.30`** | **`4.20`** | **Best Model** |

---

## 🚀 How to Run & Setup Locally

### 1. Clone the Repository
```bash
git clone https://github.com/niranjan8294/Zomato-Food-Delivery-Operations-Predictive-Analytics.git
cd Zomato-Food-Delivery-Operations-Predictive-Analytics
```

### 2. Install Dependencies
```bash
pip install -r requirements.txt
```

### 3. Run Jupyter Notebooks
```bash
jupyter notebook Python/EDA.ipynb
jupyter notebook Python/Model.ipynb
```

### 4. Execute SQL Queries
Import [`SQL/schema.sql`](SQL/schema.sql) into PostgreSQL / MySQL / SQL Server / SQLite and run [`SQL/analysis.sql`](SQL/analysis.sql).

---

##  Strategic Recommendations

1. **Dynamic ETA Customer Adjustments**: Automatically inflate customer ETA by +12.5 minutes during peak traffic jams.
2. **Weather Order Stacking Caps**: Limit multi-order stacking to 1 order per rider during rainy or foggy conditions.
3. **High-Tier Rider Route Allocation**: Assign Tier-1 riders (Ratings $\ge$ 4.8) to complex metropolitan surge routes.

---

##  Author & Contact

**Niranjan Bhagat**  
- GitHub: [niranjan8294](https://github.com/niranjan8294)  
- Email: [niranjanbhagat5773@gmail.com](mailto:niranjanbhagat5773@gmail.com)

---

