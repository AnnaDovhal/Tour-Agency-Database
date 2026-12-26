# Tour Agency Database | MySQL

## Project Overview

This project covers the design and implementation of a relational database for a tour agency. The database stores clients and their documents, tours and routes, visa rules, discounts and sales, and answers the questions a manager asks most often.

The project goes through the full design process: subject area analysis, data flow diagram, logical model, normalization, physical model in MySQL, and SQL queries. It was completed as university coursework in "Databases and Information Systems" in 2023.

## Business Objectives

The database answers the following questions:

- Which tours fit the client's budget?
- What is available in a given country within given dates?
- How much will visas cost for a chosen tour?
- Which tours involve no flights?
- Which tours depart within the next 5 days?
- Which discounts are available?
- What is the most expensive tour that has not started yet?
- Which tours sell best?

## Database Structure

The database consists of 11 tables:

| Table | Description |
|---|---|
| client | Client details, national passport, wishes and discount level |
| international_passport | International passports; one client can have several |
| discount | Discount levels |
| tour | Tours with price and dates |
| station | Stops on a tour: city, dates, accommodation and transport |
| event | Activities at each stop |
| tour_card | Sales: which client bought which tour, and when |
| country | Countries on the routes |
| visa_info | Visa types |
| visa_country | Visa rules of each country: price and processing time |
| visa | Visas issued to clients |

![Physical model](docs/physical_model.png)

## Tools & Technologies

- **MySQL 8.0**: database and SQL queries
- **MySQL Workbench**: schema development and the physical model

## Design Process

1. **Subject area analysis.** Described how the agency works, its entities and attributes, and the questions the database must answer.
2. **Functional model.** Built a data flow diagram from the client's request to the sold tour.
3. **Logical model.** Merged one-to-one entities, resolved many-to-many relationships with `tour_card` and `visa_country`, and checked the relations against 1NF, 2NF and 3NF.
4. **Physical model.** Created MySQL tables with primary, foreign and unique keys, `ENUM` types and unsigned numeric types.

### Data Flow Diagram
![Data flow diagram](docs/data_flow_diagram.png)

### Logical Model
![Logical model](docs/logical_model.png)

## Queries and Results

All eight queries are in [`sql/03_queries.sql`](sql/03_queries.sql), and the output of each one is saved as CSV in [`results`](results). The screenshots below show each query and its output in MySQL Workbench. The current date is fixed at 2023-12-21 to match the sample data.

### 1. Tours within the client's budget
![Tours within budget](screenshots/01_tours_within_budget.png)

### 2. Trips by country and dates
Joins four tables to show what a client can do in the chosen country.
![Trips by country and dates](screenshots/02_trips_by_country_and_dates.png)

### 3. Visa cost for a tour
Adds up visa prices for all countries on the route. Whitelisted countries need no visa and cost 0.
![Visa cost](screenshots/03_visa_cost.png)

### 4. Tours without flights
Excludes a tour if any of its stops is reached by plane.
![Tours without flights](screenshots/04_tours_without_flights.png)

### 5. Last-minute tours
Shows tours that depart within the next 5 days.
![Last-minute tours](screenshots/05_last_minute_tours.png)

### 6. Available discounts
![Discounts](screenshots/06_discounts.png)

### 7. The most expensive upcoming tour
Ignores tours that have already started.
![Most expensive upcoming tour](screenshots/07_most_expensive_upcoming_tour.png)

### 8. Tour popularity
`LEFT JOIN` keeps tours that have not been sold yet.
![Tour popularity](screenshots/08_tour_popularity.png)

## SQL Techniques

- `CREATE TABLE` with primary, foreign and unique keys
- `ON DELETE CASCADE` and `ON UPDATE CASCADE`
- `JOIN` across four tables and `LEFT JOIN`
- `CASE WHEN` inside aggregate functions
- `GROUP BY`, `ORDER BY`, `LIMIT`
- `NOT EXISTS` subquery
- Date functions and session variables

## How to Run

Requires MySQL 8.0. From the repository folder:

```bash
mysql -u root -p < sql/01_schema.sql
mysql -u root -p < sql/02_sample_data.sql
mysql -u root -p --table < sql/03_queries.sql
```

## Project Files

- `sql/01_schema.sql`: database and tables
- `sql/02_sample_data.sql`: sample data
- `sql/03_queries.sql`: eight queries
- `results/`: output of each query in CSV
- `screenshots/`: queries with their output in MySQL Workbench
- `docs/`: data flow diagram, logical and physical models

## Notes

- All people, passports and contacts in the sample data are fictional.
- Queries 4, 5 and 7 were corrected after the coursework, so their results differ from the original version.
- Known limitations of the sample data: tours 2 and 3 end before they start, some event dates fall outside the dates of their stop, and `country` contains repeated names. `CHECK` constraints on dates and a unique key on `country.name` would prevent the first and last of these.

## Key Takeaways

This project demonstrates the ability to turn a business process into a data model, normalize it, implement it in MySQL with integrity constraints, and write SQL queries that answer practical business questions.
