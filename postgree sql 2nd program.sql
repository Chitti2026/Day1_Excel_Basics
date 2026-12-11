SELECT * FROM public.sales_transactions
ORDER BY transaction_id ASC 

INSERT INTO stores VALUES
(5, NULL, 'Delhi', 'STR-005');


-- MODULE 2: RELATIONAL DATABASE DESIGN

-- 1. Display Stores
SELECT * FROM stores;

-- 2. Display Sales Transactions
SELECT * FROM sales_transactions;

-- 3. Count Records
SELECT 'stores' AS table_name, COUNT(*) AS total_records
FROM stores
UNION ALL
SELECT 'sales_transactions', COUNT(*)
FROM sales_transactions;

-- 4. Check Foreign Key Relationship
SELECT *
FROM sales_transactions
WHERE store_id NOT IN (
    SELECT store_id FROM stores
);
