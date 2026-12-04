-- Retail sales and tax collected by country, currency, and state/province.
-- Run in Supabase SQL Editor. Synthetic data only.
CREATE OR REPLACE VIEW public.sales_by_region AS
SELECT
    country,
    currency,
    region,
    COUNT(*) AS transaction_count,
    ROUND(SUM(gross_amount)::numeric, 2) AS gross_sales,
    ROUND(SUM(tax_collected)::numeric, 2) AS tax_collected
FROM public.erp_sales
GROUP BY country, currency, region;

-- Test:
SELECT * FROM public.sales_by_region ORDER BY country, region;
