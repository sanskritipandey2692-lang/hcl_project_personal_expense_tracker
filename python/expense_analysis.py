"""Personal Expense Tracker: clean, categorise and summarise expense CSV."""
from pathlib import Path
import pandas as pd

BASE = Path(__file__).resolve().parents[1]
INPUT = BASE / "data" / "expenses_sample.csv"
BUDGETS = BASE / "data" / "monthly_budgets.csv"
OUTPUT = BASE / "outputs"
OUTPUT.mkdir(exist_ok=True)

CATEGORY_KEYWORDS = {
    "Food": ["cafe", "fresh mart", "food", "dairy", "spice"],
    "Transport": ["metro", "bus", "auto", "fuel"],
    "Shopping": ["book", "clothing", "online store", "stationery"],
    "Bills": ["recharge", "electricity", "internet"],
    "Health": ["pharmacy", "clinic", "fitness"],
    "Entertainment": ["movie", "music", "game"],
    "Education": ["course", "college supplies", "learning"],
}

def infer_category(merchant):
    name = str(merchant).lower()
    for category, words in CATEGORY_KEYWORDS.items():
        if any(word in name for word in words):
            return category
    return "Other"

def main():
    df = pd.read_csv(INPUT)
    df["expense_date"] = pd.to_datetime(df["expense_date"], errors="coerce")
    df["amount"] = pd.to_numeric(df["amount"], errors="coerce")
    df = df.dropna(subset=["expense_id", "expense_date", "amount"])
    df = df.drop_duplicates(subset=["expense_id"])
    df["category"] = df["category"].fillna("").astype(str).str.strip()
    missing = df["category"].eq("")
    df.loc[missing, "category"] = df.loc[missing, "merchant"].apply(infer_category)
    df["month"] = df["expense_date"].dt.to_period("M").astype(str)
    # Expenses are positive; refunds are negative and reduce net spend.
    monthly = df.groupby("month", as_index=False)["amount"].sum().rename(columns={"amount":"net_spend"})
    category = df.groupby("category", as_index=False)["amount"].sum().rename(columns={"amount":"net_spend"})
    budgets = pd.read_csv(BUDGETS)
    current_month = df["expense_date"].max().to_period("M").strftime("%Y-%m")
    current = df[df["month"] == current_month].groupby("category", as_index=False)["amount"].sum()
    budget_check = budgets.merge(current, on="category", how="left").fillna({"amount":0})
    budget_check["remaining"] = budget_check["monthly_budget"] - budget_check["amount"]
    budget_check["budget_status"] = budget_check["remaining"].apply(lambda x: "OVER BUDGET" if x < 0 else "Within budget")
    df.to_csv(OUTPUT / "cleaned_expenses.csv", index=False, date_format="%Y-%m-%d")
    monthly.to_csv(OUTPUT / "monthly_summary.csv", index=False)
    category.to_csv(OUTPUT / "category_summary.csv", index=False)
    budget_check.to_csv(OUTPUT / "budget_check.csv", index=False)
    print(f"Rows processed: {len(df)}")
    print(f"Latest month: {current_month}")
    print(f"Net total: {df['amount'].sum():.2f}")
    print("Saved cleaned data and summary files in outputs/")

if __name__ == "__main__":
    main()
