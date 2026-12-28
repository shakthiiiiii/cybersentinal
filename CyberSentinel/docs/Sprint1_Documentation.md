# CyberSentinel - Sprint 1 Documentation

Database layer (`CyberSentinelDB`) in MySQL 8.0 for Hexaware CyberSentinel.

## ER Diagram

See [database/ER_Diagram.md](../database/ER_Diagram.md) (Mermaid) or [database/ER_Diagram.drawio](../database/ER_Diagram.drawio) (draw.io) for the ER diagram and relationship table.

## Scripts

1. `database/01_create_database.sql` - drops and creates `CyberSentinelDB`.
2. `database/02_create_tables.sql` - creates the 6 tables, keys, defaults, and index.
3. `database/03_insert_sample_data.sql` - inserts sample records for all tables.
4. `database/04_test_constraints.sql` - valid and invalid inserts to test PK, UNIQUE, defaults, and FKs (run one statement at a time in MySQL Workbench).

## Tables

| Table | Rows | Key Columns / Defaults / Constraints |
| --- | --- | --- |
| `Client` | 12 | `ClientID` PK (`AUTO_INCREMENT`), `CompanyName` |
| `LogSource` | 16 | `SourceID` PK, `ClientID` FK (`Client`), `Status` default `'Active'` |
| `Analyst` | 12 | `AnalystID` PK, `Email` `UNIQUE` |
| `SecurityEvent` | 240 | `EventID` PK (`BIGINT`), `SourceID` FK (`LogSource`), `OccurredAt` (`DATETIME(6)`), index `idx_source_occurred (SourceID, OccurredAt)` |
| `CorrelationRule` | 12 | `RuleID` PK, `WindowSeconds`, `Active` default `TRUE` |
| `Incident` | 18 | `IncidentID` PK, `ClientID` FK, `RuleID` FK, `AssignedAnalystID` FK (nullable), `Status` default `'Open'` |

## Relationships

| Parent | Child | FK | Cardinality | ON DELETE | ON UPDATE |
| --- | --- | --- | --- | --- | --- |
| `Client` | `LogSource` | `ClientID` | 1 : N | `RESTRICT` | `CASCADE` |
| `LogSource` | `SecurityEvent` | `SourceID` | 1 : N | `RESTRICT` | `CASCADE` |
| `Client` | `Incident` | `ClientID` | 1 : N | `RESTRICT` | `CASCADE` |
| `CorrelationRule` | `Incident` | `RuleID` | 1 : N | `RESTRICT` | `CASCADE` |
| `Analyst` | `Incident` | `AssignedAnalystID` | 0..1 : N | `SET NULL` | `CASCADE` |

## Sample Data

- `Client`: 12 companies
- `LogSource`: 16 sources (`Firewall`, `AuthServer`, `Database`, `WebServer`, `Endpoint`, `CloudAudit`, `IDS`, `VPN`, `EmailGateway`, `Proxy`)
- `Analyst`: 12 analysts (Krishna, Shakthi, Malar, Harsha, Monika, Latha, Siva, Sam, Hari, Priya, Arjun, Divya)
- `CorrelationRule`: 12 rules (11 active, 1 inactive)
- `Incident`: 18 incidents across `Critical`, `High`, `Medium`, `Low`
- `SecurityEvent`: 240 events across 10 event types (24 each) from Dec 20-26, 2026

## Running the Scripts

Open and execute in MySQL Workbench (MySQL 8.0) in order:

1. `database/01_create_database.sql`
2. `database/02_create_tables.sql`
3. `database/03_insert_sample_data.sql`
4. `database/04_test_constraints.sql` (run each test block individually to see expected successes and MySQL errors `1062`, `1451`, `1452`)
