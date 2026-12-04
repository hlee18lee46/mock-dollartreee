Retail Indirect Tax Analytics Dashboard

Overview

An end-to-end data analytics project leveraging Supabase PostgreSQL, SQL, REST APIs, and Power BI to analyze retail sales and indirect tax transactions across the United States and Canada.

Project Architecture

CSV Data → Supabase PostgreSQL → SQL Queries → REST API → Power Query → Power BI Dashboard

Tech Stack
Supabase (PostgreSQL)
SQL
REST API
Power Query (M)
Power BI
CSV
Features

<img width="4032" height="1000" alt="image" src="powerbi.png" />

1. Data Warehousing
Imported synthetic ERP and tax-engine transaction data into Supabase PostgreSQL.
Created relational tables with primary keys and appropriate data types.
Centralized retail sales, purchase transactions, and tax calculation records.

2. REST API Integration
Connected Power BI to Supabase through REST API endpoints.
Retrieved PostgreSQL records using HTTP GET requests.
Parsed JSON responses using Power Query.
Implemented API pagination to support larger datasets.

3. SQL Analytics
Queried retail transactions using PostgreSQL.
Aggregated sales and tax amounts by state and province.
Developed SQL reconciliation logic to compare ERP tax collections with simulated tax-engine calculations.

4. Power BI Visualization
Created interactive sales dashboards.
Visualized sales by US state and Canadian province.
Analyzed sales tax collected across jurisdictions.
Added interactive filters for geographic analysis.

Database Tables
erp_sales
erp_purchases
vertex_tax_results
onesource_tax_results
expected_test_exceptions

Project Objective
Demonstrate cloud-based data warehousing, SQL analytics, API integration, and business intelligence capabilities through an indirect tax reporting prototype.

Example Curl to test-access API Endpoint to access data from Supabase Postgres
curl.exe -X GET "https://rdejwnfrzmvsvxxnevmr.supabase.co/rest/v1/erp_sales?select=*&limit=10" -H "apikey: your-api-key"

Disclaimer
All datasets are synthetic and do not represent actual Dollar Tree, Vertex, or ONESOURCE transaction records.
