# Personal Expense Tracker and Budget Dashboard

**Project No.:** 9  
**Domain:** Banking and Finance  
**Tools:** Python (pandas), Oracle SQL, PL/SQL, Power BI

## 1. Abstract
The Personal Expense Tracker and Budget Dashboard is a data analytics project that organises personal expense records, categorises transactions, summarises monthly and category-wise spending, and compares spending against planned budgets. Python is used for data cleaning and categorisation, Oracle SQL stores and queries the records, a PL/SQL procedure checks budget limits, and Power BI presents the results through an interactive dashboard.

## 2. Problem Statement
People often record expenses in different places and may not know how much they spend in each category or whether they have crossed a monthly budget. This project provides a simple, consolidated way to review spending and identify budget breaches.

## 3. Objectives
- Clean and standardise expense transaction data.
- Assign a category to transactions with missing categories.
- Calculate monthly and category-wise net spending.
- Store expenses and monthly budgets in Oracle tables.
- Flag a category when its monthly spend exceeds its budget.
- Visualise spending patterns and budget status in Power BI.

## 4. Scope
The project uses a sample CSV dataset of synthetic transactions. Expenses are positive values and refunds are negative values; therefore, net spend includes refunds as reductions. This is an educational analytics prototype and does not connect to bank accounts or process payments.

## 5. Methodology
1. **Data collection:** Use the supplied sample CSV and budget CSV.
2. **Preprocessing:** Parse dates and amounts, remove rows missing essential fields, remove duplicate transaction IDs, and fill blank categories using merchant keywords.
3. **Analysis:** Calculate monthly net spend, category totals, transaction counts, and budget remaining.
4. **Database:** Create Oracle `expenses` and `monthly_budgets` tables, summary views, and analytical queries.
5. **Budget check:** Execute a PL/SQL procedure that compares a category's spend in a selected month with its budget.
6. **Visualisation:** Build KPI cards, category chart, monthly trend, and transaction table in Power BI.

## 6. Dataset Description
`expenses_sample.csv` contains `expense_id`, `expense_date`, `merchant`, `category`, `amount`, `payment_method`, `purpose`, and `transaction_type`. `monthly_budgets.csv` contains category and monthly budget. The sample includes routine purchases, a few refunds, and blank categories to test cleaning logic.

## 7. Key KPIs
- **Net Spend:** Sum of transaction amounts, including negative refunds.
- **Transaction Count:** Number of valid transaction records.
- **Average Transaction:** Net spend divided by transaction count.
- **Budget Remaining:** Monthly budget minus spend for the selected month/category.
- **Budget Status:** Over Budget when spend is greater than the configured budget; otherwise Within Budget.

## 8. Testing and Acceptance Criteria
- Monthly totals match the cleaned CSV summaries.
- Category totals match the Python output.
- Blank categories are assigned a category or `Other`.
- Refunds reduce net spending.
- PL/SQL reports a budget breach when spend is greater than budget.
- Power BI includes a category pie/donut chart and monthly trend line, with month/category/payment slicers.

## 9. Limitations
The dataset is synthetic and does not represent real financial records. Merchant keyword categorisation may misclassify unfamiliar merchants. Budget status is based on the selected month and configured category budgets. The Power BI `.pbix` must be created and saved in Power BI Desktop using the included build guide.

## 10. Conclusion
The project demonstrates an end-to-end beginner data analytics workflow using Python, Oracle SQL/PL-SQL, and Power BI. It converts raw transaction data into summaries and budget alerts that can support more informed personal spending decisions.


## Category-wise Pie Chart
The category-wise pie chart shows the proportion of total net spending contributed by each expense category. Food, Shopping and Transport represent the larger portions in this sample dataset. The chart preview is available in `outputs/category_pie_chart.png`; the same visual should be recreated in Power BI using Category as the legend and Net Spend as values.
