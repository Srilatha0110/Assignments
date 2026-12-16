> Posted by trainer (yagna247ai-star) on 2026-12-16 — your individual SQL Assessment v4.1 result. Please read the findings and fix the items listed.

# SQL Assessment Review — B. Srilatha (`Srilatha0110`)

- **Repository:** https://github.com/Srilatha0110/Assignments
- **Assessment Spec & Key:** AI Accelerator Hub – SQL Assessment v4.1 (32 questions, 100 marks; expanded from the earlier 25-question plan per official trainer key `AIAH_SQL_Assessment_Answer_Key_TRAINER_ONLY_v4_1.docx`)
- **Primary File Reviewed:** `SQL/Output/aiah_sql_assessment_v4_1.md` (latest commit; cross-checked against `SQL/Output/AIAH_SQL_Assessment_Student_Paper_v4_1.docx`, which has identical answers except curly quotes in Q6)
- **Engine Used:** SQLite 3.25+ (`strftime`, `julianday`, `date`, `||`; header Engine field left blank)
- **Reviewed On:** 2026-12-16 (IST) via read-only GitHub API + live execution in SQLite 3.37.0 (no repo cloned; no pushes, comments, or PRs made)

## Score Summary

| Section | Marks Awarded | Max Marks | Notes |
| --- | ---: | ---: | --- |
| Section A — Foundations (Q1–Q6) | 7 | 9 | Missed Q1 (MCQ) and `UNIQUE` constraint in Q6 |
| Section B — Core SQL (Q7–Q25) | 37 | 42 | Lost 1 mark each on Q7, Q8, Q13, Q20(b), Q24 |
| Section C — Big Analytics (Q26–Q32) | 49 | 49 | All 7 complex analytics queries pass row-for-row |
| **Total** | **93** | **100** | **93% — PASS** (suggested pass mark: 40%) |

**Overall One-Line Feedback:** Strongest verified end-to-end SQLite submission (93/100) with clean Section C queries; fix case-sensitive string filters, `UNIQUE` DDL constraints, `ORDER BY` aggregate columns, and missing numeric answer on Q20(b).

## Repository Status (Read-Only GitHub API Check)

- **Visibility / Default Branch:** Public / `main`
- **Created:** `2026-12-11T06:52:11Z` (2026-12-11 12:22:11 IST)
- **Last Push:** `2026-12-14T14:55:40Z` (2026-12-14 20:25:40 IST)
- **Total Commits:** 11
- **Latest Commits:**
  - `b3b7df6` — 2026-12-14 20:25:39 IST — `Srilatha0110` — `Add files via upload` (`SQL/Output/aiah_sql_assessment_v4_1.md`)
  - `d92afa6` — 2026-12-14 20:11:00 IST — `Srilatha0110` — `Add files via upload` (`SQL/Input/AIAH_SQL_Assessment_Student_Paper_v4_1.md`)
  - `1f8c0bd` — 2026-12-14 18:04:16 IST — `Srilatha0110` — `Add files via upload` (Input + Output `.docx` and `.sql` scripts)
- **Files in Repo:**
  - `SQL/Input/AIAH_SQL_Assessment_Student_Paper_v4_1.docx` (38,229 B)
  - `SQL/Input/AIAH_SQL_Assessment_Student_Paper_v4_1.md` (22,127 B)
  - `SQL/Input/AIAH_SQL_Sample_Data_v4_1_MySQL.sql` (4,732 B)
  - `SQL/Input/AIAH_SQL_Sample_Data_v4_1_SQLite.sql` (4,702 B)
  - `SQL/Output/AIAH_SQL_Assessment_Student_Paper_v4_1.docx` (48,821 B, SHA-256 `3ed4ab39d122...`)
  - `SQL/Output/aiah_sql_assessment_v4_1.md` (41,791 B, SHA-256 `af18ed8f43e7...`)
- **Document Provenance Note:** `.docx` metadata shows `revision: 44`, `TotalTime: 1195` min, `lastModifiedBy: srinivas`, Name filled (`B. SRILATHA`), Date `10-12-2026`. Note for trainer: Section A–B queries show natural hand-written SQLite quirks, whereas Section C (`Q26`–`Q32`) switches abruptly to heavily commented, uniform `-- Step 1:` style — worth a brief viva check on Section C to confirm independent mastery.

## Ranked Findings (Most Severe First)

1. **[High] Q7 — Case-sensitive literal `'pune'` fails to exclude Pune in SQLite (`aiah_sql_assessment_v4_1.md`, Q7)**
   - **What goes wrong:** Query writes `and city <> 'pune'`. SQLite text comparisons are case-sensitive, so `'Pune' <> 'pune'` evaluates to `TRUE`.
   - **Concrete failure scenario:** Executed live in SQLite 3.37.0 -> returned 3 rows (`Hyderabad`, `Mumbai`, `Pune`) instead of 2 (`Hyderabad`, `Mumbai`).
2. **[High] Q8 — Wrong city filter `'Pune'` instead of `'Chennai'` (`aiah_sql_assessment_v4_1.md`, Q8)**
   - **What goes wrong:** Query filters `AND City in ('Hyderabad', 'Pune')` instead of `('Hyderabad', 'Chennai')`.
   - **Concrete failure scenario:** Executed live in SQLite 3.37.0 -> returned `Hari Prasad (Pune)` and omitted `Esha Verma (Chennai)`.
3. **[Medium] Q6 — Missing `UNIQUE` constraint on `Branches.Branch_Name` (`aiah_sql_assessment_v4_1.md`, Q6)**
   - **What goes wrong:** Defined `Branch_Name VARCHAR(100) NOT NULL` without `UNIQUE`. (Additionally, the `.docx` copy uses curly quotes `'Hyderabad'`, which fail to parse in SQLite/MySQL.)
   - **Concrete failure scenario:** Live DDL test inserted two branches named `'Main'` (`Branch_ID` 1 and 2) and SQLite accepted the duplicate instead of raising `IntegrityError`.
4. **[Medium] Q13 — `ORDER BY Amount DESC` sorts by an ungrouped column (`aiah_sql_assessment_v4_1.md`, Q13)**
   - **What goes wrong:** Prompt requires `Biggest Total first` (`ORDER BY Total DESC`), but the query sorts by raw `Amount`.
   - **Concrete failure scenario:** SQLite picked arbitrary single-row `Amount` values (`20000`, `8000`, `5000`), which matched Total order only by coincidence; if a channel has one large transaction (`50000`) and a small total (`50000`) while another has many small transactions totaling `200000`, sort order breaks (and MySQL `ONLY_FULL_GROUP_BY` rejects the query).
5. **[Medium] Q20(b) — Missing numeric answer (`9`) and unclosed string quote (`aiah_sql_assessment_v4_1.md`, Q20)**
   - **What goes wrong:** Question asked how many rows `UNION ALL` returns (`9`). Student pasted a `UNION ALL` query without stating `9`, and omitted the closing quote in `where City = 'Hyderabad`.
   - **Concrete failure scenario:** Executed live in SQLite 3.37.0 -> fails with `near "Business": syntax error`, and no row count is stated.
6. **[Low] Q24 — Missing spaces in `Label` delimiter and missing `ORDER BY` (`aiah_sql_assessment_v4_1.md`, Q24)**
   - **What goes wrong:** Used `Lead_Name || '-' || city` instead of `' - '` and used double quotes `" "` inside `instr(...)`.
   - **Concrete failure scenario:** Executed live in SQLite 3.37.0 -> returned `'Asha Rao-Hyderabad'` instead of `'Asha Rao - Hyderabad'`.
7. **[Low] Q1 — Misidentified Predictive analytics as Diagnostic (`aiah_sql_assessment_v4_1.md`, Q1)**
   - **What goes wrong:** Chose `B. Diagnostic: why it happened` instead of `C. Predictive: what may happen`.
   - **Concrete failure scenario:** Forward-looking churn likelihood ("likely to stop next month") is Predictive, not Diagnostic.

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

## Verification Scope

- **Checked:** All 27 SQL queries (Q6–Q32) executed directly in **SQLite 3.37.0** against official `AIAH_SQL_Sample_Data_v4_1_SQLite.sql` with `PRAGMA foreign_keys = ON`, compared row-for-row and column-for-column against the official v4.1 Answer Key.
- **Not checked:** MySQL 8.0 execution (not needed for this submission since all queries were written in SQLite syntax; note Q13 `ORDER BY Amount DESC` would fail under MySQL `ONLY_FULL_GROUP_BY`).

## Verdict

**Ready (Pass — 93/100; recommend quick trainer viva on Section C due to style jump from Section A/B).**
