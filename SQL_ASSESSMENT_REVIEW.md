# SQL Assessment v4.1 — Review Report (B. Srilatha)

- **Repository:** https://github.com/Srilatha0110/Assignments
- **Assessment:** AI Accelerator Hub – SQL Assessment (v4.1) — 32 questions, 100 marks
- **File Reviewed:** `SQL/Output/aiah_sql_assessment_v4_1.md`
- **Engine:** SQLite 3.25+ (header Engine field left blank)
- **Reviewed On:** 2026-12-16 (IST)

## Score Summary

| Section | Marks Awarded | Max Marks | Notes |
| --- | ---: | ---: | --- |
| Section A — Foundations (Q1–Q6) | 7 | 9 | Missed Q1 (MCQ) and `UNIQUE` constraint on `Branch_Name` in Q6 |
| Section B — Core SQL (Q7–Q25) | 37 | 42 | Lost 1 mark each on Q7, Q8, Q13, Q20(b), Q24 |
| Section C — Big Analytics (Q26–Q32) | 49 | 49 | All 7 complex analytics queries pass row-for-row |
| **Total** | **93** | **100** | **93% — PASS** (pass mark: 40%) |

**Overall Feedback:** Strong end-to-end SQLite submission (93/100) with clean Section C analytics queries; fix case-sensitive string filters, `UNIQUE` DDL constraints, `ORDER BY` aggregate columns, and the missing numeric answer on Q20(b).

## Section-by-Section Review

- **Section A — Foundations (7/9):** Correctly answered Q2–Q5 (data cleaning, JSON, foreign-key enforcement, many-to-many junction tables) and created `Branches` before `Staff` with working PKs, `NOT NULL`, `DEFAULT 'Hyderabad'`, and FK. Missed Q1 (picked `B. Diagnostic` instead of `C. Predictive`) and omitted `UNIQUE` on `Branches.Branch_Name` in Q6 (duplicate names were not rejected in live SQLite testing; also `.docx` had curly quotes around `'Hyderabad'`).
- **Section B — Core SQL (37/42):** Solid command of joins (Q14–Q16), subqueries/EXISTS/correlated subqueries (Q17–Q19), `CASE` (Q21), window ranking/LAG/LEAD (Q22–Q23), and SQLite date functions (Q25). Lost 5 marks to preventable precision bugs: Q7 lowercase `'pune'` failed in case-sensitive SQLite; Q8 filtered `'Pune'` instead of `'Chennai'`; Q13 sorted by ungrouped `Amount DESC` instead of `Total DESC`; Q20(b) omitted the row count `9` and had an unclosed quote `'Hyderabad`; Q24 used `'-'` without spaces instead of `' - '`.
- **Section C — Big Analytics (49/49):** Every single query (Q26–Q32) executed cleanly in SQLite 3.37.0 and matched the reference output row-for-row and column-for-column, properly handling `LEFT JOIN` filter placement (Q28, Q31), `NOT EXISTS` anti-join (Q30), same-day `Transaction_ID DESC` tie-breaker (Q29), and multi-window analytics (Q32). Tip: Q26 used a self-`LEFT JOIN` + `MAX` subquery where `LAG()` is simpler and cleaner.

## Top Priority Fixes

1. **Q7 (Case sensitivity in SQLite):** `city <> 'pune'` does not filter out `'Pune'` because SQLite text comparisons are case-sensitive. Use `'Pune'`.
2. **Q8 (Wrong city literal):** Filtered `City IN ('Hyderabad', 'Pune')` instead of `('Hyderabad', 'Chennai')`.
3. **Q6 (Missing `UNIQUE` constraint):** Add `UNIQUE` to `Branches.Branch_Name` (and avoid curly quotes in `.docx`).
4. **Q13 (`ORDER BY` ungrouped column):** Sort by `Total DESC`, not raw `Amount DESC`.
5. **Q20(b) (Missing row count & syntax error):** State the row count (`9`) explicitly and fix the unclosed quote (`'Hyderabad`).
6. **Q24 (`Label` formatting):** Use `' - '` (with spaces) instead of `'-'`, and add `ORDER BY Lead_ID`.
7. **Q1 (Analytics type):** Forward-looking churn likelihood is **C. Predictive**, not Diagnostic.

## Question-by-Question Verification (All 32 Questions)

| Q# | Marks | Status | Verification | One-Line Feedback |
| --- | ---: | --- | --- | --- |
| Q1 | 0 / 1 | ❌ Not met | Reasoned vs key | Answered `B` (Diagnostic); correct answer is `C` (Predictive: what may happen). |
| Q2 | 1 / 1 | ✅ Met | Reasoned vs key | Correct (`A. Clean`). |
| Q3 | 1 / 1 | ✅ Met | Reasoned vs key | Correct (`C. JSON`). |
| Q4 | 1 / 1 | ✅ Met | Reasoned vs key | Correct (`B` — INSERT rejected with foreign-key error). |
| Q5 | 1 / 1 | ✅ Met | Reasoned vs key | Correct (`D` — junction table `Enrolments`). |
| Q6 | 3 / 4 | ⚠️ Partial | SQLite 3.37.0 DDL | PKs, `NOT NULL`, `DEFAULT 'Hyderabad'`, FK, and order pass, but `UNIQUE` is missing on `Branch_Name`. |
| Q7 | 0 / 1 | ❌ Not met | SQLite 3.37.0 run | Lowercase `'pune'` failed to filter out `'Pune'` in case-sensitive SQLite (returned 3 rows instead of 2). |
| Q8 | 1 / 2 | ⚠️ Partial | SQLite 3.37.0 run | Method correct, but filtered `('Hyderabad', 'Pune')` instead of `('Hyderabad', 'Chennai')`. |
| Q9 | 2 / 2 | ✅ Met | SQLite 3.37.0 run | Exact 3 rows, exact columns and order. |
| Q10 | 1 / 1 | ✅ Met | SQLite 3.37.0 run | Correct `IS NULL` check and exact 3 rows. |
| Q11 | 2 / 2 | ✅ Met | SQLite 3.37.0 run | Exact values `(10, 7, 4)`; minor alias casing (`ALL_ROWS`, `WITH_Email`) and `COUNT(Customer_ID)` instead of `COUNT(*)`. |
| Q12 | 2 / 2 | ✅ Met | SQLite 3.37.0 run | Exact duplicate lead `('Kiran Patel', 'Pune', 2)`. |
| Q13 | 2 / 3 | ⚠️ Partial | SQLite 3.37.0 run | Aggregates and `HAVING` right, but `ORDER BY Amount DESC` sorts by an ungrouped column instead of `Total DESC`. |
| Q14 | 2 / 2 | ✅ Met | SQLite 3.37.0 run | Clean 3-table inner join; exact 10 rows. |
| Q15 | 3 / 3 | ✅ Met | SQLite 3.37.0 run | Exact 10 rows including `Jai Mehta (0, 0)` with `LEFT JOIN` and `COALESCE`. |
| Q16 | 3 / 3 | ✅ Met | SQLite 3.37.0 run | Both (a) 8 rows and (b) 15 rows pass using the `LEFT JOIN ... UNION ALL ... WHERE IS NULL` workaround. |
| Q17 | 2 / 2 | ✅ Met | SQLite 3.37.0 run | Exact 4 customers using scalar `AVG` subquery and `DISTINCT`. |
| Q18 | 2 / 2 | ✅ Met | SQLite 3.37.0 run | Exact 2 customers (`Bharat Kumar`, `Esha Verma`) using `EXISTS`. |
| Q19 | 3 / 3 | ✅ Met | SQLite 3.37.0 run | Exact 2 accounts (`101`, `103`) using correlated subquery. |
| Q20 | 1 / 2 | ⚠️ Partial | SQLite 3.37.0 run | Part (a) exact 7 rows; part (b) failed to state `9` and has an unclosed quote (`'Hyderabad`) syntax error. |
| Q21 | 2 / 2 | ✅ Met | SQLite 3.37.0 run | Exact 12 rows with proper `>=` boundary checks in `CASE`. |
| Q22 | 2 / 2 | ✅ Met | SQLite 3.37.0 run | Exact 12 rows including `Account_ID` tie-breaker on `ROW_NUMBER`. |
| Q23 | 2 / 2 | ✅ Met | SQLite 3.37.0 run | Exact 7 rows with `LAG`, `LEAD`, and `Amount_Change`. |
| Q24 | 2 / 3 | ⚠️ Partial | SQLite 3.37.0 run | 5 of 6 columns exact, but `Label` used `'-'` instead of `' - '` and omitted `ORDER BY Lead_ID`. |
| Q25 | 3 / 3 | ✅ Met | SQLite 3.37.0 run | Exact 3 rows using SQLite `strftime`, `julianday`, and `date(..., '+30 days')`. |
| Q26 | 7 / 7 | ✅ Met | SQLite 3.37.0 run | Exact 6 rows and columns (used self-`LEFT JOIN` + `MAX` instead of `LAG`; `LAG()` is simpler). |
| Q27 | 7 / 7 | ✅ Met | SQLite 3.37.0 run | Exact 5 rows with `ROW_NUMBER` partitioned by `City` and alphabetical tie-breaker. |
| Q28 | 8 / 8 | ✅ Met | SQLite 3.37.0 run | Exact 10 rows including `Inactive` customers via `LEFT JOIN` and `CROSS JOIN` average CTE. |
| Q29 | 7 / 7 | ✅ Met | SQLite 3.37.0 run | Exact 10 rows including `Transaction_ID DESC` tie-breaker and `julianday` diff. |
| Q30 | 7 / 7 | ✅ Met | SQLite 3.37.0 run | Exact 3 quiet customers (`Farhan Ali`, `Chitra Nair`, `Esha Verma`) using `NOT EXISTS`. |
| Q31 | 6 / 6 | ✅ Met | SQLite 3.37.0 run | Exact 4 cohort rows without double-counting multi-account customers. |
| Q32 | 7 / 7 | ✅ Met | SQLite 3.37.0 run | Exact 20 rows with month share, rank, and running total windows. |

## Verification Method

- All 27 SQL queries (Q6–Q32) were executed live in **SQLite 3.37.0** against the official v4.1 sample database with `PRAGMA foreign_keys = ON` and checked row-for-row against the assessment specification.

## Verdict

**PASS — 93/100** *(Note: a brief 5-minute walkthrough on Section C may be scheduled by the trainer.)*
