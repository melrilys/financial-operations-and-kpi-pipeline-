-- Database schema for financial operations tracking

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE,
    cost_center_code VARCHAR(20) NOT NULL
);

CREATE TABLE transactions (
    tx_id VARCHAR(10) PRIMARY KEY,
    tx_date DATE NOT NULL,
    department VARCHAR(50) NOT NULL,
    category VARCHAR(60) NOT NULL,
    type VARCHAR(20) CHECK (type IN ('Revenue', 'Expense')),
    amount DECIMAL(12, 2) NOT NULL,
    status VARCHAR(20) NOT NULL
);
