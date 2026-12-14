# Task 3 · E-commerce sales analysis in SQLite

I analyzed 12 synthetic orders from January through March 2026 to find which products earned the most and how often customers returned. All values are in Indian rupees. Sales include paid orders only and exclude tax and shipping.

## Findings

Nine paid orders generated **₹8,480**. January led with ₹3,060, followed by March with ₹2,940 and February with ₹2,480. Each month had three paid orders, so the differences came from order size.

Desk lamps led product sales at ₹2,700 (31.8%). Four of six registered customers bought at least twice. Meera had a pending order and Sam placed none. Including both in the denominator gives **₹1,413.33 per registered user**.

## Reproduce the analysis

Use SQLite 3.39 or later for RIGHT JOIN. Run these commands from the project folder against the included database.

```sh
sqlite3 -header -column ecommerce.db < analysis.sql
```

To rebuild from [dataset.sql](dataset.sql), use a new database file.

```sh
sqlite3 fresh.db < dataset.sql
sqlite3 -header -column fresh.db < analysis.sql
```

Customers have orders, and each order contains items linked to products. Each item records quantity and unit price at purchase. The paid_orders view sums line amounts before averaging orders so multi-item purchases count once.

## Query results

[analysis.sql](analysis.sql) contains the view and eight numbered queries. The screenshots show browser-formatted SQLite results.

| Queries | Output |
|---|---|
| 1–2 | [Orders of at least ₹1,000 and monthly averages](screenshots/2.png) |
| 3–4 | [Repeat buyers and customers with no paid orders](screenshots/4.png) |
| 5–6 | [Product sales and above-average orders](screenshots/6.png) |
| 7–8 | [Revenue per user and index plan](screenshots/8.png) |

The plan shows an index search by status and date. This small sample demonstrates index selection, without establishing a runtime improvement.

[Seven SQL interview answers](interview.md)
