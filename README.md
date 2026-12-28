# Student records database

> Part of my portfolio: [ilangav.github.io](https://ilangav.github.io/projects/student-records.html)

Redesign of a university department's student records (students, courses, marks, absences, admissions) from raw CSV exports into a normalised Oracle database, then SQL views for statistics and management reporting. Second-semester project at IUT Montpellier-Sète (SAÉ S2.04, *Using a database*, April 2026).

## The brief

The department provided eight CSV exports (students, users and teachers, groups, courses, enrolments per course and per semester, marks, absences) with redundant and inconsistent data. The goal was to design a clean schema, migrate the data into it, check its quality, and answer questions from the statistics and management courses with SQL.

## What we built

1. **Model**: an entity-relationship model and its relational schema, 38 tables (students, admissions and high-school results, addresses, cities and countries, semesters, teaching units and modules with their coefficients, courses, evaluations, marks, absences, roles and offices).
2. **Migration**: the CSV files are imported into staging tables (`*_TEMP`), then `INSERT ... SELECT DISTINCT` statements fill the normalised tables, with surrogate keys generated where the export had none.
3. **Checks and reporting**: SQL views that compute averages per module and per semester (weighted by coefficients), rank students, and feed the statistics and management deliverables.

## Entity-relationship model

![Entity-relationship model](docs/er-model.png)

## Files

| File | Content |
| --- | --- |
| `schema.sql` | Drop and creation of the tables with their constraints, then the migration from the staging tables |
| `queries.sql` | Data-quality check and reporting views |
| `docs/er-model.png` | Entity-relationship model (made with Looping) |

The CSV data set is not included: it belongs to the course.

## Views (examples)

- `MoyenneModules`, `MoyenneSemestres`: average per module, then weighted average per semester; `ClassementEtudiants` ranks students with `RANK() OVER (PARTITION BY ...)`.
- Recruitment profile per year (type of baccalaureate and specialty), averages by type of baccalaureate.
- Yearly absence summary per student (total, excused, unexcused), absences per month.
- Modules ranked by pass rate, overall pass rate, results compared between year groups.
- A data-quality check that found negative marks used as placeholders, filtered out by the `NotesEvaluations` view.

## My contribution

Team of four students. I designed most of the model and wrote most of the migration script and the reporting views.

## What I learned

- Normalising messy real-world exports and keeping the migration repeatable.
- Using views to layer calculations (marks → module averages → semester averages → rankings).
- Window functions and aggregate queries in Oracle SQL, and checking data before trusting results.
