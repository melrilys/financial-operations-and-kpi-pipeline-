# Financial Operations & KPI Pipeline

End-to-end data pipeline and analytical case combining relational database design, SQL reporting, Python data processing, and automated unit testing to evaluate departmental expenses and revenue performance.

## Project Structure

```text
financial-operations-and-kpi-pipeline/
├── data/
│   └── raw_transactions.csv       # Q1 operational transactions dataset (20 records)
├── sql/
│   ├── schema.sql                 # Relational DDL tables for departments and transactions
│   └── kpi_analysis.sql           # SQL queries for net profit, cost centers, and cash flow
├── src/
│   └── process_data.py            # Python script for CSV ingestion and KPI calculation
├── tests/
│   └── test_calculations.py       # Unit tests validating financial aggregation logic
├── docs/
│   └── executive_report.md        # Business summary and operational recommendations
├── .gitignore
├── LICENSE
└── README.md
```

## Key Metrics (Q1 Sample)


| Metric | Value |
| :--- | :--- |
| **Total Revenue** | $126,100.00 |
| **Total Expenses** | $45,800.00 |
| **Net Profit** | $80,300.00 |
| **Profit Margin** | 63.68% |

Full departmental analysis and recommendations are available in [`docs/executive_report.md`](docs/executive_report.md).

## How to Run

1. Run the KPI summary script from the repository root:
   ```bash
   python src/process_data.py
   ```

2. Run the automated unit tests:
   ```bash
   python -m unittest discover tests
   ```
