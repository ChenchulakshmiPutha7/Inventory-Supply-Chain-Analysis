# Inventory & Supply Chain Analysis – SQL Project

## Overview
This project simulates an enterprise-level Inventory and Supply Chain Management system.
It tracks products, suppliers, warehouses, inventory, purchase & sales orders, and shipments.
The database includes realistic datasets (30+ rows per table) to support analytics and KPIs.

## Tech Stack
- PostgreSQL
- SQL & PL/pgSQL
- Views, Functions, Triggers, Window Functions, CTEs
- Analytics: Warehouse utilization, supplier performance, demand trends

## Database Tables
1. products
2. warehouses
3. inventory
4. suppliers
5. purchase_orders
6. sales_orders
7. shipments

## Features
- Detect low stock products
- Analyze supplier delivery performance
- Track shipments and order fulfillment
- Calculate demand trends per product
- Advanced analytics using window functions, CTEs, and aggregations

## How to Use
1. Run `database/01_inventory_supply_chain_schema.sql` to create tables.
2. Run `database/02_inventory_supply_chain_data.sql` to populate tables with 30+ sample records.
3. Run `database/03inventory_supply_chain_views_functions_triggers.sql` to add views, functions, and triggers.
4. Explore all SQL queries in `inventory_supply_chain_queries.sql`.

## Skills Demonstrated
- Advanced SQL querying
- Data analysis & KPIs
- Supply chain and inventory optimization
- Database design & integrity enforcement
