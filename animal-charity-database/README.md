# Animal Charity Database

Individual university project using MySQL to organise animals, donors, donations, campaigns, volunteers, staff, adoptions and fostering.

## Files

- `animal_database.sql`: submitted schema and sample data, preserved as supplied.
- `select_queries.sql`: submitted reporting queries, preserved as supplied.

## Skills demonstrated

13 tables, primary and foreign keys, relational modelling, SELECT filtering, joins, GROUP BY, SUM, COUNT, COALESCE and subqueries.

## Run

Use a disposable MySQL database. The setup script creates and selects `animal_charity_db`, then DROPS its existing project tables before rebuilding them. Back up any existing database of that name first.

```sh
mysql -u YOUR_USER -p < animal_database.sql
mysql -u YOUR_USER -p animal_charity_db < select_queries.sql
```

Commands are provided for reproduction; this package has not been executed against MySQL during portfolio preparation. Sample contact records use example.com addresses and are educational fixtures.

## Known limitations

- The top-donor query joins two donation tables before aggregation. Multiple records on both sides can multiply rows and overstate contributions. Aggregate each source per donor before combining it.
- The event-participation query joins all active volunteers to every event. There is no event-volunteer association table in the supplied schema, so event-specific attendance cannot be determined.
- Query 2 duplicates the active-volunteer query rather than calculating campaign or monthly donations.
- Monthly adoption fees group by month number only, combining years if the dataset is extended.
- Name-based joins for adopters and foster carers are ambiguous where names repeat. Stable person identifiers would improve them.
- Some table-name casing differs between the setup and queries; case-sensitive MySQL installations may require consistent names.

The original coursework reports are excluded because they contain student identifiers. The implementation supports a learning demonstration, not a production deployment.
