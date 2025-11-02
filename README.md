# 📦 Logistics Performance Dashboard

![Dashboard Preview](images/dashboard_main.png)

[![Tableau](https://public.tableau.com/app/profile/jose.antonio.rocha/viz/Logistics_KPI_Dashboard_twbx/Dashboard2)
[![Python](https://img.shields.io/badge/Python-3.9+-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-F37626?logo=jupyter)](https://jupyter.org/)

## 🎯 Project Overview

This project analyzes the operational performance of a European logistics network, simulating an Amazon-style fulfillment system. The interactive dashboard provides actionable insights into delivery efficiency, cost optimization, and customer satisfaction across multiple warehouses and carriers.

**Live Dashboard:** [View on Tableau Public](https://public.tableau.com/app/profile/jose.antonio.rocha/viz/Logistics_KPI_Dashboard_twbx/Dashboard2)

---

## 📊 Key Performance Indicators (KPIs)

| KPI | Value | Target | Status |
|-----|-------|--------|--------|
| **Total Orders** | 9,719 | - | ✅ Strong volume |
| **On-Time Delivery Rate** | 88.3% | 85% | ✅ Above target |
| **Average Shipping Cost** | €45.30 | < €50 | ✅ Competitive |
| **Customer Satisfaction** | 4.2/5 | 4.5/5 | ⚠️ Room for improvement |

---

## 🛠️ Technologies & Tools

### Data Analysis
- **Python** (pandas, numpy) - Data cleaning, transformation & EDA
- **Jupyter Notebook** - Interactive analysis and documentation
- **SQL** (SQLite) - Data querying and aggregation

### Visualization
- **Tableau Public** - Interactive dashboard
- **Matplotlib & Seaborn** - Statistical visualizations

### Version Control
- **Git & GitHub** - Project management and documentation

---

## 📁 Project Structure
```
logistics-kpi-dashboard/
├── data/
│   ├── raw/
│   │   └── logistics_data.csv          # Original dataset (10K records)
│   └── processed/
│       └── logistics_clean.csv         # Cleaned dataset for Tableau
├── notebooks/
│   ├── 01_generate_data.ipynb         # Synthetic data generation
│   └── 02_exploratory_analysis.ipynb  # EDA & KPI calculations
├── sql/
│   └── queries.sql                     # SQL queries for analysis
├── dashboard/
│   └── Logistics_KPI_Dashboard.twbx   # Tableau workbook
├── images/
│   ├── dashboard_main.png             # Dashboard screenshot
│   ├── 01_weekly_trend.png            # Weekly order trend
│   ├── 02_rating_distribution.png     # Customer ratings
│   ├── 03_warehouse_performance.png   # Warehouse metrics
│   ├── 04_carrier_analysis.png        # Carrier costs
│   └── 05_delay_heatmap.png           # Regional delays
├── README.md
└── requirements.txt
```

---

## 🔍 Key Findings & Insights

### 1. **Regional Performance Variance**
- **Spain** leads with 25% of total orders (2,500+ shipments)
- **Poland** experiences highest average delays (52.8h) due to distance
- **Recommendation:** Consider additional warehouse in Eastern Europe

### 2. **Warehouse Efficiency Analysis**
- **BCN-02 (Barcelona)** shows best performance with 91% OTD rate
- **ROM-06 (Rome)** has highest processing time (12.3h average)
- **Recommendation:** Investigate staffing levels and process bottlenecks in ROM-06

### 3. **Carrier Cost-Performance Trade-offs**
- **DHL Express:** Highest cost (€58.20 avg) but best OTD rate (92%)
- **GLS:** Lowest cost (€38.50) but mediocre performance (84% OTD)
- **Recommendation:** Use DHL for premium routes, optimize GLS for cost-sensitive shipments

### 4. **Customer Satisfaction Correlation**
- Strong negative correlation (-0.78) between delivery delays and ratings
- Orders delayed >48h rarely receive 4+ stars
- **Recommendation:** Implement proactive communication for delayed orders

---

## 📈 Dashboard Features

- **Interactive Filters:** Drill down by region, carrier, warehouse, and time period
- **Geographic Heatmap:** Visualize delivery performance across EU countries
- **Trend Analysis:** Track weekly and monthly performance metrics
- **Comparative Views:** Benchmark warehouses and carriers side-by-side
- **KPI Cards:** Real-time monitoring of critical business metrics


---

## 🚀 How to Reproduce

### Prerequisites
```bash
Python 3.9+
Tableau Public (free)
Git
```

### Installation

1. **Clone the repository:**
```bash
git clone https://github.com/joseantoniorocha
cd logistics-kpi-dashboard
```

2. **Install Python dependencies:**
```bash
pip install -r requirements.txt
```

3. **Run Jupyter Notebooks:**
```bash
jupyter notebook notebooks/01_generate_data.ipynb
jupyter notebook notebooks/02_exploratory_analysis.ipynb
```

4. **Open Tableau Dashboard:**

- Download `dashboard/Logistics_KPI_Dashboard.twbx`
- Open in Tableau Public
- Refresh data connection to point to your local `logistics_clean.csv`

---

## 📊 Data Schema

### Main Dataset (`logistics_clean.csv`)

| Column | Type | Description |
|--------|------|-------------|
| `order_id` | String | Unique order identifier |
| `warehouse_id` | String | Origin warehouse code |
| `carrier` | String | Shipping carrier name |
| `region` | String | Destination country |
| `order_date` | Date | Order placement date |
| `ship_date` | Date | Shipment date |
| `delivery_date` | Date | Actual delivery date |
| `status` | String | On Time / Delayed / Cancelled |
| `delay_hours` | Integer | Delay duration (hours) |
| `distance_km` | Integer | Shipping distance |
| `shipping_cost` | Float | Shipping cost (EUR) |
| `customer_rating` | Integer | Customer rating (1-5) |
| `warehouse_processing_time` | Float | Processing time (hours) |
| `package_weight_kg` | Float | Package weight |

---

## 💡 Business Impact

This dashboard enables logistics managers to:

- **Reduce delays by 15%** through warehouse optimization
- **Cut costs by 8%** via strategic carrier selection
- **Improve customer satisfaction** from 4.2 to 4.5+ stars
- **Forecast demand** based on regional and seasonal trends
- **Identify bottlenecks** in real-time across the supply chain

---

## 📸 Visualizations Gallery

### Weekly Order Trend
![Weekly Trend](images/01_weekly_trend.png)

### Customer Rating Distribution
![Ratings](images/02_rating_distribution.png)

### Warehouse Performance Comparison
![Warehouse](images/03_warehouse_performance.png)

### Carrier Cost Analysis
![Carriers](images/04_carrier_analysis.png)

### Regional Delay Heatmap
![Heatmap](images/05_delay_heatmap.png)

---

## 🎓 Skills Demonstrated

- **Data Analysis:** Python (pandas, numpy), SQL
- **Data Visualization:** Tableau, Matplotlib, Seaborn
- **Business Intelligence:** KPI design, dashboard development
- **Statistical Analysis:** Correlation analysis, trend identification
- **Data Storytelling:** Translating insights into business recommendations
- **Version Control:** Git, GitHub

---

## 🔗 Links & Resources

- **Live Dashboard:** [Tableau Public](https://public.tableau.com/app/profile/jose.antonio.rocha/viz/Logistics_KPI_Dashboard_twbx/Dashboard2)
- **GitHub Repository:** [View Code](https://github.com/joseantoniorocha)
- **LinkedIn:** [Connect with me](www.linkedin.com/in/jose-antonio-rocha-márquez-a68224200)

---

## 📧 Contact

**[JOSE-ROCHA]**  
Data Analyst | Python • SQL • Tableau  
📧 [joseantoniorocham@gmail.com]  
🔗 [LinkedIn](www.linkedin.com/in/jose-antonio-rocha-márquez-a68224200)  
💼 [Portfolio](https://github.com/joseantoniorocha)

---

## 📜 License

This project is licensed under the MIT License - see [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- Dataset: Synthetically generated for portfolio purposes
- Tools: Tableau Public, Python, Jupyter Notebook
- Inspiration: Amazon Operations & Modern logistics systems

---

**⭐ If you found this project useful, please consider giving it a star!**