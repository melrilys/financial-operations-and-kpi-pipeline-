import unittest
from src.process_data import calculate_kpis

class TestFinancialCalculations(unittest.TestCase):
    def test_kpi_summary(self):
        sample_records = [
            {"department": "Sales", "type": "Revenue", "amount": 10000.0},
            {"department": "Technology", "type": "Expense", "amount": 2500.0},
            {"department": "Marketing", "type": "Expense", "amount": 1500.0},
        ]
        result = calculate_kpis(sample_records)
        self.assertEqual(result["total_revenue"], 10000.0)
        self.assertEqual(result["total_expenses"], 4000.0)
        self.assertEqual(result["net_profit"], 6000.0)
        self.assertEqual(result["profit_margin_pct"], 60.0)
        self.assertEqual(result["expenses_by_department"]["Technology"], 2500.0)

if __name__ == "__main__":
    unittest.main()
