-- PostgreSQL / Supabase schema for erp_sales.csv
-- Run only if the table does not already exist.
CREATE TABLE IF NOT EXISTS public.erp_sales (
    transaction_id TEXT PRIMARY KEY,
    line_number BIGINT NOT NULL,
    transaction_date DATE,
    company_code TEXT,
    country TEXT,
    region TEXT,
    city TEXT,
    store_id TEXT,
    transaction_type TEXT,
    product_id TEXT,
    product_category TEXT,
    product_tax_code TEXT,
    quantity BIGINT,
    unit_price NUMERIC(12,2),
    gross_amount NUMERIC(14,2),
    tax_collected NUMERIC(14,2),
    currency TEXT,
    tax_exempt_flag TEXT,
    assigned_tax_engine TEXT,
    source_system TEXT
);

-- This mock CSV contains one line per transaction.
-- In a multi-line ERP dataset, consider PRIMARY KEY (transaction_id, line_number).
-- Import erp_sales.csv using Supabase Table Editor after creating this table.
-- RLS and API access should be configured separately for the intended users.
