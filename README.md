# Olist Brazilian E-Commerce Analysis

An end-to-end exploratory data analysis project using the **Olist Brazilian E-Commerce Dataset**. Raw CSV tables are loaded into a local SQLite database via Python, queried with structured SQL scripts to answer core marketplace questions, and prepared for Power BI reporting and stakeholder storytelling.

---

## Business Problem & Objectives

E-commerce marketplaces need clear visibility into revenue momentum, category demand, delivery reliability, checkout preferences, and customer retention. This project analyzes Olist order, customer, product, payment, and review records to answer five core business questions:

1. **Revenue & Order Growth:** How do monthly delivered order volume, total revenue, and average order value evolve over time?
2. **Product Demand:** Which top 10 product categories generate the highest item revenue and unit sales?
3. **Delivery Performance & Customer Satisfaction:** How do late deliveries versus on-time deliveries affect customer review scores?
4. **Checkout & Payment Behavior:** Which payment methods are used most frequently, and how do they compare in order share and average payment value?
5. **Customer Retention:** What share of customers are one-time buyers versus repeat customers?

---

## Key Findings & Business Insights

### 1. Monthly Revenue & Order Trends (`01_monthly_revenue.sql`)
- **Peak & Trajectory:** Across delivered orders from October 2016 through August 2018, monthly revenue climbed from **R$46,566.71** across **265** orders in `2016-10` (with a single `R$19.62` order in `2016-12`) to over **R$1.0M/month** starting in late 2017. Revenue peaked in **`2017-11`** at **R$1,153,528.05** across **7,289** delivered orders (**R$158.26** average order value), followed by sustained high volume in `2018-03` (**R$1,120,678.00**, **7,003** orders), `2018-04` (**R$1,132,933.95**, **6,798** orders), and `2018-05` (**R$1,128,836.69**, **6,749** orders), before moderating around **R$985,414.28** (**6,351** orders) in `2018-08`.
- **Why It Matters:** Pairing revenue with delivered order counts and average order value (`~R$146–R$176` during active months) separates true marketplace expansion and promotional peaks (such as November) from one-off high-ticket orders or early sparse months, supporting demand and fulfillment planning.

### 2. Top 10 Product Categories (`02_top_product_categories.sql`)
- **Leading Categories:** By total item revenue, **`health_beauty`** leads at **R$1,258,681.34** (**9,670** items sold), closely followed by **`watches_gifts`** at **R$1,205,005.68** (**5,991** items sold) and **`bed_bath_table`** at **R$1,036,988.68** (**11,115** items sold, the highest unit volume in the top 10). Rounding out the top 10 are **`sports_leisure`** (**R$988,048.97**, **8,641** items), **`computers_accessories`** (**R$911,954.32**, **7,827** items), **`furniture_decor`** (**R$729,762.49**, **8,334** items), **`cool_stuff`** (**R$635,290.85**, **3,796** items), **`housewares`** (**R$632,248.66**, **6,964** items), **`auto`** (**R$592,720.11**, **4,235** items), and **`garden_tools`** (**R$485,256.46**, **4,347** items).
- **Why It Matters:** High-revenue categories split between high-volume staples like `bed_bath_table` and higher-ticket or margin-sensitive categories like `watches_gifts` and `computers_accessories`, signaling where stockouts, sizing/damage issues, or seller quality gaps have the biggest commercial impact.

### 3. Late Deliveries vs. Customer Reviews (`03_late_delivery_reviews.sql`)
- **Satisfaction Impact:** Among evaluated reviews, **`On Time`** deliveries (**88,653** reviews) average **4.29** out of 5, whereas **`Late`** deliveries (**7,700** reviews) drop sharply to an average of **2.57**—a **1.72-point** rating penalty.
- **Why It Matters:** Although the vast majority of reviewed orders arrive on time, late deliveries severely depress customer satisfaction. Tightening delivery estimates, improving transit reliability, and flagging at-risk shipments early are high-leverage ways to protect marketplace ratings.

### 4. Payment Method Distribution (`04_payment_methods.sql`)
- **Checkout Mix:** **`credit_card`** dominates checkout volume with **76,505** orders (**75.24%**) and an average payment value of **R$163.32**, followed by **`boleto`** with **19,784** orders (**19.46%**, **R$145.03** average payment value). **`voucher`** accounts for **3,866** orders (**3.80%**, **R$65.70** average payment value), and **`debit_card`** accounts for **1,528** orders (**1.50%**, **R$142.57** average payment value).
- **Why It Matters:** Three-quarters of orders rely on credit cards with higher average ticket sizes, while nearly a fifth use boleto—meaning checkout reliability, installment support, and boleto conversion/settlement friction directly affect marketplace conversion.

### 5. Customer Retention (`05_repeat_customers.sql`)
- **Retention Breakdown:** **90,557** customers (**97.0%**) placed only a single order, while **2,801** customers (**3.0%**) placed repeat orders (`2+` orders).
- **Why It Matters:** Olist's order volume is heavily driven by new customer acquisition rather than repeat purchasing. Even a small lift in repeat order rate through post-purchase follow-ups, targeted promotions in core categories, or loyalty touchpoints represents meaningful upside.

---

## Power BI Dashboard (`olist_ecommerce_dashboard.pbix`)

![Olist E-Commerce Power BI Dashboard](assets/dashboard_preview.png)

### Data Model & Key Measures
- **Star Schema:** Connected `olist_orders_dataset` as the central fact table to dimension/supporting tables using `1:*` cardinalities and single-direction cross-filtering.
- **Core DAX Measures (BRL / `R$`):**
  - `Delivered Orders` (`96K`)
  - `Delivered Item Revenue` (`R$ 13.22M`)
  - `Avg Order Value` (`R$ 137.04`)
  - `Avg Review Score` (`4.09`)

### Key Visual Takeaways
- **Monthly Revenue Trend:** Tracks delivered item revenue chronologically over time, highlighting the November 2017 sales surge.
- **Top 10 Product Categories:** Ranks leading categories by delivered item revenue (`health_beauty`, `watches_gifts`, `bed_bath_table`, and peers).
- **On-Time vs. Late Review Score:** Compares average customer review ratings for on-time deliveries against late deliveries (excluding blank dates).
- **Payment Mix:** Breaks down order volume across payment methods (`credit_card`, `boleto`, `voucher`, `debit_card`, and `not_defined`).

---

## Dataset & Project Structure

The analysis uses the publicly available **Olist Brazilian E-Commerce Dataset** (9 relational CSV tables covering orders, customers, order items, payments, reviews, products, sellers, geolocation, and category name translations).

### Repository Layout

```text
olist-ecommerce-analysis/
├── .gitignore                      # Excludes local data/, *.db, __pycache__/, and .env
├── load_data.py                    # Loads the 9 raw CSV files from data/ into olist.db
├── 01_monthly_revenue.sql          # Monthly delivered orders, revenue, and AOV
├── 02_top_product_categories.sql   # Top 10 product categories by item revenue
├── 03_late_delivery_reviews.sql    # On-time vs. late delivery review score comparison
├── 04_payment_methods.sql          # Payment method counts, share, and average value
├── 05_repeat_customers.sql         # One-time vs. repeat customer segmentation
├── assets/
│   └── dashboard_preview.png       # Static preview of the Power BI report page
├── olist_ecommerce_dashboard.pbix  # Interactive Power BI dashboard
└── README.md                       # Project documentation, findings, and setup guide