# Power BI Dashboard Build Guide

## Import
1. Open Power BI Desktop → Get Data → Text/CSV → `data/expenses_sample.csv`.
2. In Power Query set `expense_date` to Date and `amount` to Decimal Number.
3. Replace blank category with `Other` (or use the Python-cleaned `outputs/cleaned_expenses.csv`).
4. Load `data/monthly_budgets.csv` as a second table.

## Model
Create a Date table (Modeling → New table):
```DAX
Calendar = CALENDAR(MIN(expenses[expense_date]), MAX(expenses[expense_date]))
```
Add columns:
```DAX
Month = FORMAT('Calendar'[Date], "YYYY-MM")
Year = YEAR('Calendar'[Date])
```
Mark Calendar as date table. Relationship: `Calendar[Date]` (one) → `expenses[expense_date]` (many). Relationship `monthly_budgets[category]` (one) → `expenses[category]` (many).

## Measures
```DAX
Net Spend = SUM(expenses[amount])
Expense Count = COUNTROWS(expenses)
Average Transaction = DIVIDE([Net Spend], [Expense Count], 0)
Budget = SUM(monthly_budgets[monthly_budget])
Budget Remaining = [Budget] - [Net Spend]
Budget Status = IF([Net Spend] > [Budget], "Over Budget", "Within Budget")
```
For a month-aware budget card, add a month slicer and use the category-level spend measure filtered by the selected month. Refunds are negative and reduce net spend.

## Suggested one-page layout
- Top row: Net Spend, Expense Count, Average Transaction, Budget Remaining cards.
- Left: **Pie chart — Category by Net Spend** (Legend: `expenses[category]`; Values: `[Net Spend]`; turn on category and percentage labels). A donut chart is optional if you prefer that style.
- Center: Line chart — Calendar[Month] by Net Spend.
- Right: Bar chart — Category by Budget Remaining or Net Spend.
- Bottom: Transaction table (date, merchant, category, amount, payment method).
- Slicers: Month, Category, Payment Method, Purpose.

## Category pie chart preview
A sample category-wise pie chart is included at `outputs/category_pie_chart.png`. Recreate it in Power BI using the Pie chart visual and the fields above. The chart shows each category's share of total net spending.

## Verification
- Monthly totals in Power BI must match `outputs/monthly_summary.csv` for the same date range.
- Category totals must match `outputs/category_summary.csv`.
- Test at least one refund and one blank category.
- Save as `Expense_Tracker_Dashboard.pbix` in this folder after building in Power BI Desktop.
