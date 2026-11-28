# Copper Kettle Tea Co. — SQL Sales Analysis (Practice Case Study)

> **Practice case study.** Copper Kettle Tea Co. and its data are fictional. The project was built to practise a realistic Upwork-style client job.

## The brief

Daniel Hughes runs a small online tea shop in Manchester, UK, selling loose-leaf tea, teaware and gift sets on its website, Etsy and Amazon. He had an SQLite database of orders from **January to June 2026**, but no one on the team knew SQL. He asked for answers to 8 business questions, plus the queries so his nephew could rerun them.

## Tools

- **SQLite** (database)
- **DB Browser for SQLite** (running queries)
- **Git & GitHub** (version control)

## Data

`data/copper_kettle.db` has two tables:

| Table | Rows | Contents |
|---|---|---|
| `orders` | 650 | One row per order: date, customer, city, channel, product, category, quantity, price, total, status |
| `products` | 16 | Product list with category and unit price |

The database was opened **read-only**, so the client's data was never changed. Revenue figures use **completed orders only**; refunded orders are excluded.

![Monthly orders and revenue query in DB Browser](images/q6-monthly-trend.png)

## Questions and answers

| # | Question | Answer |
|---|---|---|
| 1 | How many orders, and how many were refunded? | **650 orders**, of which **37 (5.7%)** were refunded |
| 2 | Total revenue? | **£9,644.40** from 613 completed orders |
| 3 | Revenue by category? | Black Tea £2,871.25 → Green Tea £2,314.90 → Herbal Tea £1,843.75 → Gift Sets £1,474.00 → Teaware £1,140.50 |
| 4 | Top 5 products by revenue? | English Breakfast £1,098.50 (11.4% of revenue), Matcha Ceremonial £869.50, Tea Discovery Box £754.00, Jasmine Pearls £748.20, Earl Grey Supreme £732.25 |
| 5 | Best channel and average order value? | **Website** £4,745.00 (about 49%), Amazon £2,453.80, Etsy £2,445.60. Average order value is similar on all three (£15.29–£16.14) |
| 6 | Orders and revenue by month — are we growing? | **Yes.** From January to June, orders rose by 45% (88 → 128) and revenue by 37% (£1,463.20 → £2,008.10). The exception was March: 14 more orders than February, but revenue fell by £111.30 because the average order value dropped from £17.64 to £13.95 |
| 7 | Orders of £50 or more (for thank-you notes)? | **18 completed orders from 17 customers** (one customer ordered twice). 3 refunded orders were excluded |
| 8 | Which city sends the most orders? | **Manchester**: 152 orders (about 25%), then London (109). Customers in Glasgow (£19.50), Liverpool (£18.36) and Bristol (£17.97) spend more per order than the overall average of £15.73 |

## Checks

- Category, channel, month and city totals each add up to **£9,644.40** and **613** completed orders.
- Every claim in the client summary was checked against a query result. For example, a first draft said Liverpool had the highest average order value; the query by city showed Glasgow was higher, and the summary was corrected.

## How to run the queries

1. Open **DB Browser for SQLite**.
2. Click **File → Open Database Read Only** and choose `data/copper_kettle.db`.
3. Click the **Execute SQL** tab.
4. Click the **Open SQL file** button and choose `queries/copper_kettle_analysis.sql`.
5. Select one query and press **Cmd+Return** (Ctrl+Return on Windows).
6. The result appears in the table below.

## Files

```
data/copper_kettle.db                  client's database (unchanged)
queries/copper_kettle_analysis.sql     all queries, one block per question
README.md                              this page
```

## SQL skills used

`SELECT`, `FROM`, `WHERE` (`=`, `>=`, `AND`), `ORDER BY`, `LIMIT`, `COUNT`, `COUNT(DISTINCT)`, `SUM`, `AVG`, `ROUND`, `GROUP BY`, `SUBSTR` for months, column aliases with `AS`.
