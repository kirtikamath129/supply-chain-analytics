
# Supply Chain & Delivery Performance Analytics

**Why are 57% of orders delivered late, and what can the business do about it?**

End-to-end analysis of **180,519 orders** from the DataCo supply chain dataset:
data cleaning and KPI analysis in **Python**, a management **Excel report** with
pivot tables, INDEX/MATCH and a **VBA** macro, and a **machine learning model**
that predicts late deliveries at the time of ordering.

---

## Key findings

| # | Finding | Evidence |
|---|---|---|
| 1 | **Shipping mode is the main driver of late deliveries** | Late rate ranges from 40% to 100% by mode (spread ≈ 60 pp); market, region and product category vary by only 2–8 pp |
| 2 | **First Class is late 100% of the time** | Always scheduled for 1 day, always takes 2 → the delivery promise is unrealistic |
| 3 | **Second Class is unrealistic *and* unreliable** | Delay spread evenly from 0 to 4 days (avg +2 days); 80% late |
| 4 | **Same Day has a hidden 12:00 cutoff** | Orders placed before noon: 0% late. Orders from noon onward: 100% late |
| 5 | **No direct profit impact** | Avg profit per order: €22.6 on time vs €21.6 late; indirect costs (refunds, churn) are not in the data |

![Late rate by shipping mode](images/late_rate_by_shipping_mode.png)

![Same Day late rate by order hour](images/same_day_late_rate_by_hour.png)

## Recommendations

1. **Same Day:** offer it at checkout only before 12:00 (show Next Day after noon),
   which would bring the Same Day late rate from ~48% to near 0%
2. **First Class:** promise 2 days instead of 1, or speed up the process to really deliver in 1 day
3. **Second Class:** promise 4 days, and investigate the causes of its delay variability
4. **Collect refund, return and customer churn data** to measure the real cost of late deliveries

---

## Excel KPI report

Interactive workbook for managers (`excel/supply_chain_KPI_report.xlsm`):
- **Pivot tables:** KPIs by shipping mode; late rate by shipping mode × market with conditional formatting
- **Dashboard:** select a shipping mode from a dropdown → KPIs update via **INDEX/MATCH** and **VLOOKUP**
- **Validation check:** lookup results are compared with a direct `AVERAGEIFS` on the raw data
- **VBA macro** ([`RefreshDashboard.bas`](excel/RefreshDashboard.bas)): one button refreshes all pivots and stamps the update time

![Excel dashboard](images/excel_dashboard.png)

---

## Late delivery prediction

**Goal:** predict at checkout whether an order will be late.

| Model | Accuracy |
|---|---|
| Baseline (always predict "late") | 57.3% |
| Logistic regression | 71.4% |
| **Random forest** | **72.5%** |

- **No data leakage:** only features known at order time were used. Columns like real
  shipping days and delivery status were excluded. (Public notebooks reporting ~98%
  accuracy on this dataset usually include them.)
- **~72% is the theoretical maximum** with these features: First Class and Same Day are fully
  predictable, but Second and Standard Class delays appear random in the data
- Late orders: **precision 0.89, recall 0.59**. Because a missed late order hurts customers more
  than a false alarm, the decision threshold could be lowered to catch more late orders
- Top features (shipping mode, order hour) **confirm the findings** of the manual analysis

![Feature importance](images/feature_importance_rf.png)

---

## Data quality notes
- 7,754 cancelled orders were excluded from all delivery KPIs (they never shipped)
- Personal data columns (names, email, password, street) were dropped (data minimisation)
- Each delay value appears in ~20% of orders, which suggests the dataset is **partly synthetic**
- 2018 contains only part of the year

## Project structure
```
notebooks/
  01_data_explore.ipynb     data overview and missing values
  02_data_cleaning.ipynb    cleaning, date features, delay calculation
  03_KPI_analysis.ipynb     late rate by mode, market, region, category
  04_root_cause.ipynb       delay patterns, Same Day cutoff, profit impact
  05_excel_export.ipynb     tidy export for Excel
  06_prediction.ipynb       logistic regression and random forest
excel/                      Excel KPI report and VBA code
images/                     charts used in this README
```

## Tools
Python (pandas, matplotlib, seaborn, scikit-learn) · Excel (pivot tables, INDEX/MATCH, VLOOKUP, AVERAGEIFS, data validation) · VBA · Jupyter · Git

## How to run
1. Download the [DataCo Smart Supply Chain dataset](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis) and put `DataCoSupplyChainDataset.csv` in `data/`
2. `pip install -r requirements.txt`
3. Run the notebooks in order (01 → 06)