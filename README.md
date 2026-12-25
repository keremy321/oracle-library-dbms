# Library Database (Oracle PL/SQL)

An Oracle database for a library: members, books, physical copies, loans, reservations, fines and payments. It has 13 tables in third normal form, and one PL/SQL package handles all data changes and reports.

Built as a group project for a university database course. The report and slides are in Turkish.

![ER diagram](docs/er-diagram/ER_Diagram.png)

## What's inside

- **`pkg_library` package:** procedures to add, update and delete records, return loans, and remove duplicate rows
- **Reports with optional filters** for books, loans and fines
- **Functions** for a member's active loan count and total unpaid fines
- **Trigger:** adding a book copy automatically writes a row to the movement history
- Primary, foreign, unique and check constraints, plus indexes and sequences

## Run it

You need an Oracle database and SQL*Plus or SQL Developer. From the `sql` folder:

```sql
@00_run.sql
@06_demo_test_outputs.sql
```

The first script creates everything. The second is optional: it adds sample data and prints the results.

## Files

| Path | Contents |
|---|---|
| `sql/` | Numbered scripts, in the order they run |
| `docs/tables/TABLES.md` | Columns, types and keys of every table (Turkish) |
| `docs/er-diagram/` | ER diagram as PNG and draw.io |
| `docs/*.pdf` | Project report and presentation (Turkish) |

## Team

| Member | Work |
|---|---|
| Kerem | Database design, ER diagram, normalization |
| Ahmed | Tables, keys, constraints and indexes |
| Salih | PL/SQL package, trigger, duplicate cleanup |
| Ahmet | Report and test output documentation |
