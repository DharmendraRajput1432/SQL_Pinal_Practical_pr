# Event Management System: SQL Project

A MySQL database for managing **events, venues, organizers, attendees, ticket bookings and payments**. One SQL script creates the database, loads 20 sample rows per table, and runs every query for the 12 project tasks.

**Author:** Harshal Patil  |  **Database:** MySQL 8.0+  |  **Database name:** `Event_management`

---

## Quick Start

1. Install **MySQL 8.0 or later** (window functions and `WITH` are required).
2. Open the script in MySQL Workbench.
3. Run the **whole script** with nothing selected (the first lightning bolt icon).
4. Check that every table has 20 rows:

```sql
SELECT 'Venues' AS tbl, COUNT(*) AS cnt FROM Venues
UNION ALL SELECT 'Organizers', COUNT(*) FROM Organizers
UNION ALL SELECT 'Events',     COUNT(*) FROM Events
UNION ALL SELECT 'Attendees',  COUNT(*) FROM Attendees
UNION ALL SELECT 'Tickets',    COUNT(*) FROM Tickets
UNION ALL SELECT 'Payments',   COUNT(*) FROM Payments;
```

> **Running it a second time?** See [Re-running the Script](#re-running-the-script).

---

## Database Schema

```mermaid
erDiagram
    VENUES     ||--o{ EVENTS   : hosts
    ORGANIZERS ||--o{ EVENTS   : manages
    EVENTS     ||--o{ TICKETS  : has
    ATTENDEES  ||--o{ TICKETS  : books
    TICKETS    ||--o{ PAYMENTS : "paid by"
```

| Table | What it stores | Keys |
|---|---|---|
| **Venues** | Event locations and capacity | `venue_id` (PK) |
| **Organizers** | Companies or people running events | `organizer_id` (PK) |
| **Events** | Event name, date, price, seats | `event_id` (PK), `venue_id` (FK), `organizer_id` (FK) |
| **Attendees** | People who book tickets | `attendee_id` (PK) |
| **Tickets** | Bookings linking attendees to events | `ticket_id` (PK), `event_id` (FK), `attendee_id` (FK) |
| **Payments** | Payment for each ticket | `payment_id` (PK), `ticket_id` (FK) |

**Allowed status values**

- Ticket status: `Confirmed`, `Cancelled`, `Pending`
- Payment status: `Success`, `Failed`, `Pending`

---

## What Is in the Script

The script runs top to bottom in this order. Each part builds on the one before it.

| Part | Content | Tasks |
|---|---|---|
| 1 | Create the database and 6 tables | Setup |
| 2 | Insert 20 sample rows per table | Setup |
| 3 | CRUD operations on row 21 of each table | 1 |
| 4 | `WHERE`, `HAVING`, `LIMIT`, `AND` / `OR` / `NOT`, `ORDER BY`, `GROUP BY` | 2, 3, 4 |
| 5 | Aggregates, keys and constraints, joins, subqueries | 5, 6, 7, 8 |
| 6 | Date, string, window functions and `CASE` | 9, 10, 11, 12 |

The tables are created and filled in the order that the foreign keys require:
`Venues` → `Organizers` → `Events` → `Attendees` → `Tickets` → `Payments`

---

## Task Coverage

| # | Topic | Examples in the script |
|---|---|---|
| 1 | CRUD operations | Insert, select, update and delete on all 6 tables |
| 2 | `WHERE`, `HAVING`, `LIMIT` | Upcoming events in a city, top 5 revenue events, bookings in the last 7 days |
| 3 | `AND`, `OR`, `NOT` | December events with over 50% seats free, events not fully booked |
| 4 | `ORDER BY`, `GROUP BY` | Events by date, attendees per event, revenue per event |
| 5 | Aggregate functions | Total revenue, busiest event, average ticket price |
| 6 | Primary and foreign keys | No duplicate bookings, payments linked to valid tickets |
| 7 | Joins | `INNER`, `LEFT`, `RIGHT` and `FULL OUTER` |
| 8 | Subqueries | Revenue above average, multi-event attendees, organizers with 4+ events |
| 9 | Date and time functions | `MONTH`, `DATEDIFF`, `DATE_FORMAT` |
| 10 | String functions | `UPPER`, `TRIM`, `COALESCE` |
| 11 | Window functions | `RANK`, running totals, cumulative sales |
| 12 | `CASE` expressions | Demand categories, payment status labels |

---

## Key Design Decisions

- **Revenue** counts only payments with status `Success`.
- **Payment status follows ticket status.** Confirmed tickets have a `Success` payment, Pending tickets a `Pending` payment, and Cancelled tickets a `Failed` payment. Amounts for Pending and Failed payments are 0.
- **No duplicate bookings.** A `UNIQUE (event_id, attendee_id)` constraint on `Tickets` stops an attendee booking the same event twice. This also means an attendee cannot rebook an event after cancelling.
- **City** is stored in `Venues.location`, so city queries join `Events` to `Venues`.
- **`payment_date` is a `DATE`**, so the formatted output shows `00:00:00` as the time. Change the column to `DATETIME` for real times.
- **`FULL OUTER JOIN`** is not supported by MySQL, so it is built from a `LEFT JOIN` and a `RIGHT JOIN` joined with `UNION`.
- **`available_seats`** is set to a realistic value below `total_seats`. It does not match the 20 sample tickets.

---

## Queries That Return Empty Results

These queries are correct but return no rows because the sample data has no matching case. Commented test statements, with cleanup lines, are included in the script so you can see output.

| Query | Why it is empty |
|---|---|
| December events with over 50% seats available (3a) | No event is in December |
| Events without attendees, `RIGHT JOIN` (7c) | Every event has a ticket |
| Attendees without a ticket, `FULL OUTER JOIN` (7d) | Every attendee has a ticket |
| Attendees who booked multiple events (8c) | Each attendee has one ticket |
| Organizers with more than 3 events (8d) | The most any organizer has is 2 |

---

## Re-running the Script

Running the full script twice fails, for two reasons:

1. `create database Event_management;` errors if the database already exists, and the `CREATE TABLE` statements error if the tables exist.
2. The `ALTER TABLE ... ADD CONSTRAINT uq_event_attendee` statement errors if the constraint already exists.

**To start clean**, run this first, then run the script again:

```sql
DROP DATABASE IF EXISTS Event_management;
```

You can also uncomment the `DROP TABLE` lines at the top of the script. Those only remove the tables, so you must also drop the `uq_event_attendee` constraint (it goes away with the `Tickets` table).

---

## Troubleshooting

| Error | Meaning | Fix |
|---|---|---|
| **1452** | A foreign key value has no matching parent row | Load the parent tables first, in the order shown above, or reset and re-run the full script |
| **1062** | Duplicate primary key or unique value | The row already exists. Check with `SELECT COUNT(*)` or reset the database |
| **1451** | A parent row is still referenced by child rows | Delete child rows first: `Payments`, then `Tickets`, then `Events`, then the other parents |
| **1050** | Table already exists | Reset the database (see above) |
| **1007** | Database already exists | Reset the database (see above) |

If only some tables have data, an earlier insert failed. Find the first table with a count of 0, fix that error, and continue in order.
