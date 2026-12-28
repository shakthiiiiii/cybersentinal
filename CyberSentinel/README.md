# CyberSentinel - Sprint 1 (Database)

MySQL 8.0 database (`CyberSentinelDB`) for Hexaware CyberSentinel.

## Project Structure

- `entity/`, `dao/`, `exception/`, `util/`, `main/`, `tests/` - Python project layers (placeholders for Sprint 2+)
- `database/01_create_database.sql` - creates `CyberSentinelDB`
- `database/02_create_tables.sql` - creates the 6 tables, keys, defaults, and index
- `database/03_insert_sample_data.sql` - inserts sample data (310 rows total)
- `database/04_test_constraints.sql` - valid/invalid constraint tests (S1-T5)
- `database/ER_Diagram.md` - Mermaid ER diagram and relationships
- `database/ER_Diagram.drawio` - draw.io ER diagram
- `docs/Sprint1_Documentation.md` - schema and run notes

## Tables

- `Client` (12 rows)
- `LogSource` (16 rows) - `Status` defaults to `'Active'`
- `Analyst` (12 rows) - unique `Email`
- `SecurityEvent` (240 rows) - `DATETIME(6)`, index on `(SourceID, OccurredAt)`
- `CorrelationRule` (12 rows) - `Active` defaults to `TRUE`
- `Incident` (18 rows) - `Status` defaults to `'Open'`, nullable `AssignedAnalystID`

See [database/ER_Diagram.md](database/ER_Diagram.md) (or [database/ER_Diagram.drawio](database/ER_Diagram.drawio)) for the ER diagram and [docs/Sprint1_Documentation.md](docs/Sprint1_Documentation.md) for details.

## How to Run

Run scripts `01` through `03` in order in MySQL Workbench or the CLI:

```powershell
mysql -u root -p < "database\01_create_database.sql"
mysql -u root -p < "database\02_create_tables.sql"
mysql -u root -p < "database\03_insert_sample_data.sql"
```

Then run the statements in `database/04_test_constraints.sql` individually in MySQL Workbench to check each valid and invalid case.
