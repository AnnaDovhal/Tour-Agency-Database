# Tour Agency Database | MySQL

## Project Overview

This project covers the design and implementation of a relational database for a tour agency. The database stores clients and their documents, tours and routes, visa rules, discounts and sales, and answers the questions a manager asks most often.

The project goes through the full design process: subject area analysis, data flow diagram, logical model, normalization, physical model in MySQL, and SQL queries. It was completed as university coursework in "Databases and Information Systems" in 2023.

## Business Objectives

The database was designed to answer the following questions:

- Which tours fit the client's budget?
- What is available in a given country within given dates?
- How much will visas cost for a chosen tour?
- Which tours within given dates can be taken without a plane?
- Which tours are last-minute offers?
- Which discounts are available?
- What is the most expensive tour as of the current date?
- Which tours are the most popular?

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

All eight queries are in [`sql/queries.sql`](sql/queries.sql). The screenshots were taken in MySQL Workbench during the coursework in December 2023.

### 1. Tours within the client's budget
![Tours within budget](screenshots/01_tours_within_budget.png)

### 2. Trips by country and dates
Joins four tables to show what a client can do in the chosen country.
![Trips by country and dates](screenshots/02_trips_by_country_and_dates.png)

### 3. Visa cost for a tour
Adds up visa prices for the countries on the route. Whitelisted countries need no visa and cost 0.
![Visa cost](screenshots/03_visa_cost.png)

### 4. Tours without a plane
Finds stops within the given dates that are reached by other transport.
![Tours without a plane](screenshots/04_tours_without_flights.png)

### 5. Last-minute tours
Compares the departure date plus 5 days with the current date.
![Last-minute tours](screenshots/05_last_minute_tours.png)

### 6. Available discounts
![Discounts](screenshots/06_discounts.png)

### 7. The most expensive tour as of the current date
Looks at tours with a start date up to the current date.
![Most expensive tour](screenshots/07_most_expensive_tour.png)

### 8. Tour popularity
`LEFT JOIN` keeps tours that have not been sold yet.
![Tour popularity](screenshots/08_tour_popularity.png)

## SQL Techniques

- `CREATE TABLE` with primary, foreign and unique keys
- `ON DELETE CASCADE` and `ON UPDATE CASCADE`
- `JOIN` across four tables and `LEFT JOIN`
- `CASE WHEN` inside aggregate functions
- `GROUP BY`, `ORDER BY`, `LIMIT`
- Date functions

## How to Run

Requires MySQL 8.0. From the repository folder:

```bash
mysql -u root -p -e "CREATE DATABASE tour_firm"
mysql -u root -p tour_firm < sql/database.sql
mysql -u root -p --table < sql/queries.sql
```

Queries 5 and 7 use the current date, so their results depend on the day they are run.

## Project Files

- `sql/database.sql`: database dump with the tables and sample data
- `sql/queries.sql`: eight queries
- `screenshots/`: queries with their results in MySQL Workbench
- `docs/`: data flow diagram, logical and physical models

All people, passports and contacts in the sample data are fictional.

## Key Takeaways

This project demonstrates the ability to turn a business process into a data model, normalize it, implement it in MySQL with integrity constraints, and write SQL queries that answer practical business questions.
