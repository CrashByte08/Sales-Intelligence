# Sales Intelligence System

An end-to-end data analytics project exploring sales performance, customer behaviour, product profitability, discount effectiveness and shipping performance using Python, SQL, PostgreSQL and Power BI.

## Project Overview

This project analyses retail sales data to identify business trends, evaluate profitability and generate actionable insights that can support business decision-making.

## Business Objectives

- Analyse overall sales and profit performance.
- Identify high-performing and loss-making products.
- Understand customer purchasing patterns.
- Evaluate discount effectiveness and profitability.
- Examine shipping performance.
- Compare regional and category-level performance.

## Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- PostgreSQL
- SQL
- Power BI
- Jupyter Notebook

## Project Workflow

1. Data understanding and exploration
2. Data cleaning and preprocessing
3. Exploratory data analysis
4. Business analysis using Python and Pandas
5. SQL-based business analysis using PostgreSQL
6. Interactive Power BI dashboard development

## Repository Structure

- `data/` – Raw and processed datasets
- `notebooks/` – Python analysis notebooks
- `sql/` – SQL business analysis queries
- `reports/` – Exported analytical results
- `dashboards/` – Power BI dashboard files

## Dashboard

![Screenshot](./reports/screenshots/Screenshot%202026-12-01%20170923.png)
![Screenshot](./reports/screenshots/Screenshot%202026-12-01%20171055.png)

## Key Findings

1. **Discounting Above 20% Destroys Profitability:** Orders with no discount generate **$320,987.60** in profit (29.5% margin)—more than the company's entire net profit ($286,397.02). Once discounts exceed **20%**, every single tier becomes unprofitable, with discounts above 50% alone erasing **$76,559.05** in profit.
2. **High Sales Volume Does Not Guarantee Profit:** **Tables** rank 4th in overall sales ($206,965.53) yet are the #1 loss-making sub-category (-$17,725.48). Meanwhile, **Copiers** lead all sub-categories in profit ($55,617.82) at a 37.2% margin across just 68 orders.
3. **Heavy Profit Concentration in Top Customers:** The **High Value** segment (264 customers, or 33.3% of the customer base) drives **71.4% of total profit** ($204,538.54) and buys at a **13.8% margin**, compared to just 8.9% for Low Value customers.
4. **Widespread Catalog Losses Drag Down Margins:** A total of **306 loss-making products**—led by **Tables**, **Bookcases**, and **Supplies**—weigh down the business, pulling the overall profit margin to **12.47%**.
5. **Standard Class Drives Core Volume:** Accounting for **59.8% of all unique orders** (2,994 orders) and **59.1% of total sales** ($1,358,216.00), **Standard Class** (5.01 days average delivery) is the backbone of fulfillment, showing that customers strongly favor economical shipping over speed.

## Dataset

Dataset source: [Superstore Dataset – Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

Dataset attribution and usage are subject to the dataset's applicable licence and terms.

## How to Run

1. Clone this repository.
2. Install the required Python packages.
3. Open the notebooks in Jupyter.
4. Execute the SQL scripts using PostgreSQL and pgAdmin.
5. Open the Power BI dashboard using Power BI Desktop.

## Author

Mechanical Engineer with a Curiosity for Data, Technology & Problem Solving | Python, SQL, Power BI | Exploring Patterns, Uncovering Insights & Translating Data into Decisions
