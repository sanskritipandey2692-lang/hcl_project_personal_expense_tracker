-- Personal Expense Tracker and Budget Dashboard
-- Oracle SQL / PL-SQL. Run as a user with CREATE TABLE/VIEW/PROCEDURE privileges.

CREATE TABLE expenses (
  expense_id       VARCHAR2(20) PRIMARY KEY,
  expense_date     DATE NOT NULL,
  merchant        VARCHAR2(100),
  category        VARCHAR2(40),
  amount          NUMBER(10,2) NOT NULL,
  payment_method  VARCHAR2(30),
  purpose         VARCHAR2(30),
  transaction_type VARCHAR2(20)
);

CREATE TABLE monthly_budgets (
  category       VARCHAR2(40) PRIMARY KEY,
  monthly_budget NUMBER(10,2) NOT NULL CHECK (monthly_budget >= 0)
);

-- Load rows from data/expenses_sample.csv and data/monthly_budgets.csv using SQL Developer
-- Import Data wizard. For expense_date use YYYY-MM-DD; amount is signed (refunds are negative).

CREATE OR REPLACE VIEW vw_monthly_spend AS
SELECT TO_CHAR(expense_date, 'YYYY-MM') AS spend_month,
       SUM(amount) AS net_spend,
       COUNT(*) AS transaction_count
FROM expenses
GROUP BY TO_CHAR(expense_date, 'YYYY-MM');

CREATE OR REPLACE VIEW vw_category_spend AS
SELECT category, SUM(amount) AS net_spend, COUNT(*) AS transaction_count
FROM expenses
GROUP BY category;

CREATE OR REPLACE VIEW vw_monthly_budget_status AS
SELECT b.category,
       b.monthly_budget,
       NVL(SUM(CASE WHEN TRUNC(e.expense_date,'MM') = TRUNC(SYSDATE,'MM')
                    THEN e.amount END),0) AS current_month_spend,
       b.monthly_budget - NVL(SUM(CASE WHEN TRUNC(e.expense_date,'MM') = TRUNC(SYSDATE,'MM')
                    THEN e.amount END),0) AS remaining_budget,
       CASE WHEN NVL(SUM(CASE WHEN TRUNC(e.expense_date,'MM') = TRUNC(SYSDATE,'MM')
                    THEN e.amount END),0) > b.monthly_budget
            THEN 'OVER BUDGET' ELSE 'WITHIN BUDGET' END AS budget_status
FROM monthly_budgets b
LEFT JOIN expenses e ON e.category = b.category
GROUP BY b.category, b.monthly_budget;

-- Useful analysis queries
-- 1. Monthly spend
SELECT * FROM vw_monthly_spend ORDER BY spend_month;
-- 2. Category totals
SELECT * FROM vw_category_spend ORDER BY net_spend DESC;
-- 3. Highest-spend transactions
SELECT expense_date, merchant, category, amount
FROM expenses ORDER BY amount DESC FETCH FIRST 10 ROWS ONLY;
-- 4. Payment method split
SELECT payment_method, SUM(amount) AS net_spend
FROM expenses GROUP BY payment_method ORDER BY net_spend DESC;
-- 5. Budget status
SELECT * FROM vw_monthly_budget_status ORDER BY category;

-- PL/SQL procedure: pass a category and month start (e.g. DATE '2026-09-01').
CREATE OR REPLACE PROCEDURE check_category_budget(
  p_category IN VARCHAR2,
  p_month    IN DATE
) AS
  v_budget NUMBER(10,2);
  v_spend  NUMBER(10,2);
BEGIN
  SELECT monthly_budget INTO v_budget
  FROM monthly_budgets WHERE category = p_category;

  SELECT NVL(SUM(amount),0) INTO v_spend
  FROM expenses
  WHERE category = p_category
    AND expense_date >= TRUNC(p_month,'MM')
    AND expense_date < ADD_MONTHS(TRUNC(p_month,'MM'),1);

  IF v_spend > v_budget THEN
    DBMS_OUTPUT.PUT_LINE('BUDGET BREACHED: ' || p_category ||
      ' spent ' || TO_CHAR(v_spend) || ' against budget ' || TO_CHAR(v_budget));
  ELSE
    DBMS_OUTPUT.PUT_LINE('WITHIN BUDGET: ' || p_category ||
      ' spent ' || TO_CHAR(v_spend) || ' against budget ' || TO_CHAR(v_budget));
  END IF;
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('No budget configured for category: ' || p_category);
END;
/

-- Test (enable DBMS Output in SQL Developer first)
BEGIN
  check_category_budget('Food', DATE '2026-09-01');
END;
/
