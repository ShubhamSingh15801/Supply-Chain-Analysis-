# Supply Chain Diagnostic Analysis

A diagnostic study of a beauty and personal care company's supply chain, built with **MySQL** and **Power BI**. The project compares three product lines (skincare, haircare and cosmetics) and finds where the supply chain loses money, time and quality.

**Author:** Shubham Singh
**Batch:** 03-AUG-26-CDA-BUN-040-WDM1130-BAN
**Project code:** CDACL-003 Supply Chain Analysis

---

## The brief

1. Produce a complete diagnostic report of the supply chain.
2. Build a dashboard that compares the supply chain across different products.

## Dataset

| Table | Rows | Columns | Purpose |
|---|---|---|---|
| `supply_chain_data` | 100 | 24 | Main data: sales, stock, suppliers, shipping, manufacturing, quality, transport |
| `Supplier_Performance` | 3 | 4 | Benchmark reference for Suppliers A, B and C |

The data covers 100 SKUs, 3 product lines, 5 suppliers, 5 locations, 3 shipping carriers, 4 transport modes and 3 routes. The two tables use different supplier names, so they are **not joined**.

## Tools

- MySQL and MySQL Workbench for data profiling, validation and analysis
- Power BI Desktop for the dashboard (DAX measures and calculated columns)

## How the work was done

1. **Profiled the data** in SQL: row counts, NULLs, duplicates, negative values, min and max, distinct values.
2. **Ran seven analysis areas**: product, inventory, supplier, shipping, manufacturing, quality and transportation, plus customer and location extras.
3. **Validated the numbers** against each other and flagged two data issues (see Data notes).
4. **Built a five-page Power BI dashboard** and matched its totals back to the SQL output.
5. **Wrote the diagnosis and recommendations** in a report and a presentation.

## Dashboard pages

| Page | What it shows |
|---|---|
| Overview | KPI cards, revenue by product and supplier, units share |
| Product Comparison | Cost, lead time, defect rate and stock risk for each product line |
| Supplier and Quality | Supplier scorecard, defect and manufacturing cost, inspection results |
| Logistics | Carrier cost and time, transport mode cost, route cost matrix |
| Inventory and Customers | At-risk SKU list, revenue by location and customer segment |

## Key findings

- **Skincare** brings in about 42% of revenue, but 26 of its 40 SKUs (65%) hold less stock than their order quantity.
- **Haircare** has the highest defect rate (2.48), the longest manufacturing lead time (17.06 days) and the longest supplier lead time (18.71 days).
- **Supplier 4** makes at 62.71 a unit, about 43% above the other four suppliers, with the lowest revenue. Its defect rate is normal, so cost is the issue.
- **Supplier 1** is the best all round: highest revenue, lowest defect rate (1.80), shortest lead time (14.78 days).
- **Quality control is unreliable.** Only 23 of 100 products passed inspection, 41 are pending, and some passed products show defect rates up to 4.84.
- **Carrier B** is both the fastest (5.30 days) and the cheapest (5.51).
- **Sea freight** is about 26% cheaper than Air but handles only 17 shipments.

## Recommendations

1. Reorder the critical skincare SKUs (68, 2, 34, 16, 33) and set reorder points.
2. Clear the 41 pending inspections and tie pass or fail to a defect-rate limit.
3. Reopen pricing with Supplier 4.
4. Make Carrier B the default and trial Sea freight on Routes A and C.
5. Review haircare production and supplier lead times, and start capturing customer demographics.

## Data notes

- **Revenue mismatch:** reported revenue is 577,605 but price x units sold is 2,285,550, and the two differ in all 100 records. The reported `Revenue generated` is used throughout. No profit figure is estimated for this reason.
- **Supplier tables:** Suppliers A, B and C do not match Suppliers 1 to 5, so `Supplier_Performance` is used as a benchmark only.
- **Customer demographics:** about 30% of revenue falls under an `Unknown` segment.
- **Columns:** the brief lists 22 attributes, which appear as 24 columns because routes and costs are split, and customer lead time (`Lead times`) and supplier lead time (`Lead time`) are separate fields.
- **Views:** the database account was read-only, so SQL views could not be created.

## Repository structure

```
supply-chain-analysis/
├── README.md
├── sql/
│   └── supply_chain_analysis.sql
├── data/
│   ├── supply_chain_data.csv
│   └── Supplier_Performance.csv
├── powerbi/
│   └── supply_chain_analysis.pbix
├── report/
│   ├── Supply_Chain_Diagnostic_Report.docx
│   └── Supply_Chain_Analysis_Presentation.pptx
└── images/
    └── (dashboard screenshots)
```

## How to reproduce

1. Load the two CSV files into a MySQL database (or open them directly in Power BI).
2. Run `sql/supply_chain_analysis.sql` in MySQL Workbench, one query at a time.
3. Open `powerbi/supply_chain_analysis.pbix` in Power BI Desktop. If the data source path has changed, update it under **Transform data > Data source settings**.

## Note on credentials

Database credentials are not included in this repository. Do not commit passwords, hostnames or connection strings.
