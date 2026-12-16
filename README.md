# Disaster Management System

A relational database for recording disasters and coordinating the response to them.
Term project for **CMPE343 – Database Management Systems and Programming I**, Cyprus International University, Fall 2026-2027.

## About the project

When a disaster strikes, emergency agencies need answers fast: where it happened, how severe it is, who is affected, where people are sheltering, which teams are responding, and what supplies and money are available. This database keeps all of that in one place and supports reports such as which shelters are nearly full, which disasters received the most donations, and which teams were deployed most often.

**Built with:** PostgreSQL · Supabase (cloud database) · dbdiagram.io (ERD) · GitHub

## Team

| Member | Student No. | Contribution |
|--------|-------------|--------------|
| Mohamed Abdelrahman | 22412815 | ERD, relational model, introduction and assumptions |
| Mievee Uyu | 22401288 | DDL and cloud database setup |
| Ali Ibrahim | 22408428 | DML (inserting, updating and deleting data) |
| Mohamed Amine Hannaoui | 22411477 | Queries 1 to 8 |
| Nurmukhammed Zholymbek | 22302071 | Queries 9 to 16, repository and final report |

## Repository contents

| File | Description |
|------|-------------|
| `ERD.png` | Entity-relationship diagram |
| `ddl_disaster_management.sql` | Creates the 10 tables with keys, constraints and defaults |
| `dml_disaster_management.sql` | Inserts sample data, then runs updates and deletes |
| `queries.sql` | SQL queries for management reports *(coming soon)* |
| `disaster-management-db report .docx` | Full project report |

## Database design

![ERD](ERD.png)

The database has **10 tables** linked by **11 foreign keys**.

| Table | Stores |
|-------|--------|
| `location` | Cities and regions where disasters happen and shelters stand |
| `disaster` | Each disaster event: type, severity (1–5), dates, status |
| `shelter` | Emergency shelters with capacity and current occupancy |
| `victim` | People affected by a disaster, their health status and shelter |
| `rescue_team` | Response teams and their specialty |
| `volunteer` | People who join rescue teams |
| `deployment` | Which team was sent to which disaster, and when |
| `resource` | Types of supplies (food, water, medical, shelter, clothing) |
| `distribution` | Supplies sent to a shelter for a disaster |
| `donation` | Money donated for a disaster |

**Many-to-many relationships** are resolved with bridge tables:
- `rescue_team` ↔ `disaster` through `deployment`
- `resource` ↔ `shelter` through `distribution`

**Constraints used:** primary keys, foreign keys, `NOT NULL`, `UNIQUE`, `CHECK` (e.g. severity between 1 and 5, occupancy never above capacity), `DEFAULT` values, and `ON DELETE` rules (`RESTRICT`, `CASCADE`, `SET NULL`).

## How to run

1. Open the Supabase project and go to **SQL Editor**.
2. Run `ddl_disaster_management.sql` to create the tables.
3. Run `dml_disaster_management.sql` to fill them with sample data.
4. Run the queries in `queries.sql`.

The DDL removes any old copies of the tables first, so it can be run again to start from a clean database.

## Assumptions

- Each victim is recorded for exactly one disaster.
- A victim stays in at most one shelter at a time, or in none.
- A rescue team can be deployed to many disasters, and a disaster can receive many teams.
- A volunteer belongs to at most one rescue team, or has not been assigned yet.
- Shelter occupancy can never be below zero or above the shelter's capacity.
- Severity goes from 1 (minor) to 5 (catastrophic).
- Donations are monetary only, and each donation is tied to a single disaster.
- A location, a resource, or a disaster that has received donations cannot be deleted while other records depend on it.

## Report

The full report is in [`disaster-management-db report .docx`](disaster-management-db%20report%20.docx).
