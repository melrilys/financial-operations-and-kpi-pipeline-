-- Financial KPI and operational performance queries

-- 1. Total Revenue vs Total Expenses and Net Profit
SELECT 
    SUM(CASE WHEN type = 'Revenue' THEN amount ELSE 0 END) AS total_revenue,
    SUM(CASE WHEN type = 'Expense' THEN amount ELSE 0 END) AS total_expenses,
    SUM(CASE WHEN type = 'Revenue' THEN amount ELSE -amount END) AS net_profit
FROM transactions;

-- 2. Expense breakdown by department
SELECT 
    department,
    COUNT(tx_id) AS expense_count,
    SUM(amount) AS total_spent,
    ROUND(AVG(amount), 2) AS avg_expense
FROM transactions
WHERE type = 'Expense'
GROUP BY department
ORDER BY total_spent DESC;

-- 3. Revenue breakdown by product/service line
SELECT 
    category,
    COUNT(tx_id) AS deal_count,
    SUM(amount) AS category_revenue
FROM transactions
WHERE type = 'Revenue'
GROUP BY category
ORDER BY category_revenue DESC;

-- 4. Monthly cash flow summary (Q1)
SELECT 
    SUBSTR(CAST(tx_date AS VARCHAR), 1, 7) AS month,
    SUM(CASE WHEN type = 'Revenue' THEN amount ELSE 0 END) AS revenue,
    SUM(CASE WHEN type = 'Expense' THEN amount ELSE 0 END) AS expenses,
    SUM(CASE WHEN type = 'Revenue' THEN amount ELSE -amount END) AS monthly_net
FROM transactions
GROUP BY month
ORDER BY month ASC;
