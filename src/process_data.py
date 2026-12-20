import csv

def load_transactions(filepath):
    records = []
    with open(filepath, mode="r", encoding="utf-8") as file:
        reader = csv.DictReader(file)
        for row in reader:
            row["amount"] = float(row["amount"])
            records.append(row)
    return records

def calculate_kpis(records):
    revenue = sum(r["amount"] for r in records if r["type"] == "Revenue")
    expenses = sum(r["amount"] for r in records if r["type"] == "Expense")
    net_profit = revenue - expenses
    profit_margin = (net_profit / revenue * 100) if revenue > 0 else 0.0

    dept_expenses = {}
    for r in records:
        if r["type"] == "Expense":
            dept = r["department"]
            dept_expenses[dept] = dept_expenses.get(dept, 0.0) + r["amount"]

    return {
        "total_revenue": round(revenue, 2),
        "total_expenses": round(expenses, 2),
        "net_profit": round(net_profit, 2),
        "profit_margin_pct": round(profit_margin, 2),
        "expenses_by_department": dept_expenses,
    }

if __name__ == "__main__":
    data = load_transactions("data/raw_transactions.csv")
    summary = calculate_kpis(data)
    print(f"Total Revenue:  ${summary['total_revenue']:,.2f}")
    print(f"Total Expenses: ${summary['total_expenses']:,.2f}")
    print(f"Net Profit:     ${summary['net_profit']:,.2f}")
    print(f"Profit Margin:  {summary['profit_margin_pct']}%")
