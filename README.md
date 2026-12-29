# E-commerce Sales Analytics

## Project Overview

This project analyzes e-commerce sales data to understand sales performance, product demand, customer behaviour, inventory, pricing, and operational trends.

I used Python for data cleaning and EDA, MySQL for business analysis, and Power BI for visualization.

## Objectives

* Understand sales and order trends
* Identify top-performing products and categories
* Analyze sales across different regions
* Study cancellations and fulfilment performance
* Analyze inventory and pricing
* Find useful business insights and recommendations

## Tools Used

* Python (Pandas, NumPy, Matplotlib)
* MySQL
* Power BI
* GitHub

## Project Structure

```text
Ecommerce-Sales-Analytics/
├── dashboard/
│   └── Ecommerce Sales Dashboard.pbip
├── data/
│   ├── raw/
│   └── cleaned/
├── images/
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   ├── 02_data_cleaning.ipynb
│   └── 03_Exploratory_Data_Analysis.ipynb
├── ecommerce_sales_analysis.sql
├── BUSINESS_RECOMMENDATIONS.md
├── README.md
└── requirements.txt
```

## Work Done

* Cleaned and prepared multiple e-commerce datasets
* Performed exploratory data analysis using Python
* Analyzed sales, products, categories, regions, inventory, and pricing
* Created SQL queries to answer key business questions
* Identified important trends and areas for improvement
* Built a four-page Power BI dashboard: Amazon overview, products and regions, international sales, and inventory

## Dashboard

### Amazon overview

![Amazon overview page: revenue, orders, daily revenue, and cancellation rate by category](images/dashboard-amazon-overview.png)

### Products and regions

![Products and regions page: revenue by category, SKU, state, and city](images/dashboard-products-and-regions.png)

### International sales

![International page: monthly revenue, top customers, top styles, and revenue by size](images/dashboard-international.png)

### Inventory

![Inventory page: stock levels, and stock by category, size, and design](images/dashboard-inventory.png)

## Key Findings

Amazon figures cover 31 March to 29 June 2022. Revenue counts orders with the status "Shipped" or "Shipped - Delivered to Buyer", because Amazon-fulfilled orders are never marked as delivered.

* **Amazon revenue:** ₹6.90 crore from 99,392 completed orders, with an average order value of ₹694
* **Cancellations and returns:** 14.28% of all orders were cancelled and 1.54% were recorded as returned. Returns are recorded only for merchant-fulfilled orders, where the rate is 5.1%
* **Top category:** Set, with ₹3.44 crore in revenue
* **Top state:** Maharashtra, with ₹1.19 crore in revenue
* **International revenue:** ₹1.09 crore from 149 customers, with the top 10 customers bringing in 44% of it
* **Inventory:** 2,42,370 units in stock, with 548 records out of stock and 4,555 at 10 units or fewer

## Recommendations

1. Restock the best sellers, starting with JNE3797
2. Clear slow-moving stock
3. Reduce cancellations on merchant-fulfilled orders
4. Find out why Amazon sales fell from April to June
5. Win repeat orders from international customers
6. Record returns for every order

See [BUSINESS_RECOMMENDATIONS.md](BUSINESS_RECOMMENDATIONS.md) for the evidence and actions.

## How to Run

1. Install the Python packages: `pip install -r requirements.txt`
2. Run the notebooks in order, from 01 to 03.
3. Import the files in `data/cleaned/` into MySQL using the table names listed at the top of `ecommerce_sales_analysis.sql`, then run the queries.
4. Open `dashboard/Ecommerce Sales Dashboard.pbip` in Power BI Desktop. Set the `DataFolder` parameter to the full path of your `data\cleaned\` folder, ending with a backslash, then select **Refresh**.

## Key Focus Areas

* Sales and revenue performance
* Product and category performance
* Geographical sales
* Inventory and stock levels
* Pricing across marketplaces
* Order cancellations and fulfilment
* International sales

## Project Status

Data cleaning, EDA, SQL analysis, the Power BI dashboard, and the business recommendations are completed.
