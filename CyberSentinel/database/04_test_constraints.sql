-- S1-T5: Constraint tests (one valid and one invalid row per constraint)
-- Run statements one by one in MySQL Workbench after 03_insert_sample_data.sql.
-- Valid inserts are rolled back so the sample data stays clean.

USE CyberSentinelDB;

-- 1. Primary key (Client.ClientID)
-- Valid: succeeds (auto_increment)
START TRANSACTION;
INSERT INTO Client (CompanyName) VALUES ('Test Client');
ROLLBACK;

-- Invalid: fails with Error 1062 (Duplicate entry '1')
INSERT INTO Client (ClientID, CompanyName) VALUES (1, 'Duplicate Client');


-- 2. Unique constraint (Analyst.Email)
-- Valid: succeeds
START TRANSACTION;
INSERT INTO Analyst (FirstName, LastName, Email)
VALUES ('Test', 'User', 'test.user@cybersentinel.sec');
ROLLBACK;

-- Invalid: fails with Error 1062 (Duplicate entry)
INSERT INTO Analyst (FirstName, LastName, Email)
VALUES ('Dup', 'Krishna', 'krishna.kumar@cybersentinel.sec');


-- 3. Default values
-- LogSource.Status defaults to 'Active'
START TRANSACTION;
INSERT INTO LogSource (ClientID, SourceName, SourceType)
VALUES (1, 'TEST-IDS-01', 'IDS');
SELECT SourceID, Status FROM LogSource WHERE SourceID = LAST_INSERT_ID();
ROLLBACK;

-- CorrelationRule.Active defaults to TRUE (1)
START TRANSACTION;
INSERT INTO CorrelationRule (RuleName, PatternDescription, WindowSeconds)
VALUES ('Test Rule', 'Default Active flag check', 300);
SELECT RuleID, Active FROM CorrelationRule WHERE RuleID = LAST_INSERT_ID();
ROLLBACK;

-- Incident.Status defaults to 'Open'
START TRANSACTION;
INSERT INTO Incident (ClientID, RuleID, Severity, RaisedAt, AssignedAnalystID)
VALUES (1, 1, 'Medium', '2026-12-27 10:00:00.000000', 1);
SELECT IncidentID, Status FROM Incident WHERE IncidentID = LAST_INSERT_ID();
ROLLBACK;


-- 4. Foreign keys
-- LogSource.ClientID -> valid (succeeds)
START TRANSACTION;
INSERT INTO LogSource (ClientID, SourceName, SourceType)
VALUES (1, 'TEST-FW-01', 'Firewall');
ROLLBACK;

-- LogSource.ClientID -> invalid (fails with Error 1452)
INSERT INTO LogSource (ClientID, SourceName, SourceType)
VALUES (99999, 'BAD-FW-01', 'Firewall');

-- SecurityEvent.SourceID -> valid (succeeds)
START TRANSACTION;
INSERT INTO SecurityEvent (SourceID, EventType, Severity, RawMessage, OccurredAt)
VALUES (1, 'Normal Activity', 'Info', 'Test heartbeat', '2026-12-27 10:00:00.000000');
ROLLBACK;

-- SecurityEvent.SourceID -> invalid (fails with Error 1452)
INSERT INTO SecurityEvent (SourceID, EventType, Severity, RawMessage, OccurredAt)
VALUES (99999, 'Failed Login', 'Low', 'Invalid source test', '2026-12-27 10:00:00.000000');

-- Incident.ClientID -> invalid (fails with Error 1452)
INSERT INTO Incident (ClientID, RuleID, Severity, RaisedAt, AssignedAnalystID)
VALUES (99999, 1, 'High', '2026-12-27 10:00:00.000000', 1);

-- Incident.RuleID -> invalid (fails with Error 1452)
INSERT INTO Incident (ClientID, RuleID, Severity, RaisedAt, AssignedAnalystID)
VALUES (1, 99999, 'High', '2026-12-27 10:00:00.000000', 1);

-- Incident.AssignedAnalystID -> valid NULL (succeeds)
START TRANSACTION;
INSERT INTO Incident (ClientID, RuleID, Severity, RaisedAt, AssignedAnalystID)
VALUES (1, 1, 'Low', '2026-12-27 10:00:00.000000', NULL);
ROLLBACK;

-- Incident.AssignedAnalystID -> invalid (fails with Error 1452)
INSERT INTO Incident (ClientID, RuleID, Severity, RaisedAt, AssignedAnalystID)
VALUES (1, 1, 'High', '2026-12-27 10:00:00.000000', 99999);

-- Delete referenced Client -> invalid (fails with Error 1451, ON DELETE RESTRICT)
DELETE FROM Client WHERE ClientID = 1;
