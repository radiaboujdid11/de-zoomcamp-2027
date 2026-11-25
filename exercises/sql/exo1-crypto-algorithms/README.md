# Exercise 1 - Crypto Market Algorithms Report

## Goal
For each mining algorithm, report the total transaction volume of each quarter of 2020.
Algorithms with no transactions must still appear, with 0 in every quarter.

## Tables (columns used)
**coins**
| Column | Type | Meaning |
|---|---|---|
| code | VARCHAR | Coin code (key) |
| algorithm | VARCHAR | Mining algorithm of the coin |

**transactions**
| Column | Type | Meaning |
|---|---|---|
| coin_code | VARCHAR | Coin code (refers to coins.code) |
| dt | DATE | Date of the transaction |
| volume | NUMERIC | Transaction volume |

## Output
One row per algorithm, with exactly these columns, in this order:
`algorithm`, `transactions_Q1`, `transactions_Q2`, `transactions_Q3`, `transactions_Q4`

## Rules
- Quarters of 2020: Q1 = Jan-Mar, Q2 = Apr-Jun, Q3 = Jul-Sep, Q4 = Oct-Dec.
- Transactions outside 2020 are ignored.
- Volumes are summed and rounded to 6 decimals.
- If an algorithm has no transaction in a quarter, show 0.
- Sort the result by `algorithm` (ascending).

## Expected result for the test data
| algorithm | transactions_Q1 | transactions_Q2 | transactions_Q3 | transactions_Q4 |
|---|---|---|---|---|
| Ethash | 3 | 0 | 0 | 7.123457 |
| Scrypt | 10.5 | 4.25 | 0 | 0 |
| X11 | 0 | 0 | 0 | 0 |

## Concepts practiced
Conditional aggregation (SUM + CASE), LEFT JOIN, date ranges, ROUND, GROUP BY, ORDER BY.
