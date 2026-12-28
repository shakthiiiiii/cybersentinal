-- Creating the 6 tables for CyberSentinelDB
-- Run after 01_create_database.sql

USE CyberSentinelDB;

DROP TABLE IF EXISTS Incident;
DROP TABLE IF EXISTS SecurityEvent;
DROP TABLE IF EXISTS CorrelationRule;
DROP TABLE IF EXISTS Analyst;
DROP TABLE IF EXISTS LogSource;
DROP TABLE IF EXISTS Client;

CREATE TABLE Client (
    ClientID INT NOT NULL AUTO_INCREMENT,
    CompanyName VARCHAR(100) NOT NULL,
    PRIMARY KEY (ClientID)
);

CREATE TABLE LogSource (
    SourceID INT NOT NULL AUTO_INCREMENT,
    ClientID INT NOT NULL,
    SourceName VARCHAR(100) NOT NULL,
    SourceType VARCHAR(30) NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    PRIMARY KEY (SourceID),
    FOREIGN KEY (ClientID) REFERENCES Client(ClientID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE Analyst (
    AnalystID INT NOT NULL AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    PRIMARY KEY (AnalystID),
    UNIQUE (Email)
);

CREATE TABLE SecurityEvent (
    EventID BIGINT NOT NULL AUTO_INCREMENT,
    SourceID INT NOT NULL,
    EventType VARCHAR(50) NOT NULL,
    Severity VARCHAR(20) NOT NULL,
    RawMessage VARCHAR(500) NOT NULL,
    OccurredAt DATETIME(6) NOT NULL,
    PRIMARY KEY (EventID),
    FOREIGN KEY (SourceID) REFERENCES LogSource(SourceID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    INDEX idx_source_occurred (SourceID, OccurredAt)
);

CREATE TABLE CorrelationRule (
    RuleID INT NOT NULL AUTO_INCREMENT,
    RuleName VARCHAR(100) NOT NULL,
    PatternDescription VARCHAR(300) NOT NULL,
    WindowSeconds INT NOT NULL,
    Active BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (RuleID)
);

CREATE TABLE Incident (
    IncidentID INT NOT NULL AUTO_INCREMENT,
    ClientID INT NOT NULL,
    RuleID INT NOT NULL,
    Severity VARCHAR(20) NOT NULL,
    RaisedAt DATETIME(6) NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Open',
    AssignedAnalystID INT NULL,
    PRIMARY KEY (IncidentID),
    FOREIGN KEY (ClientID) REFERENCES Client(ClientID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (RuleID) REFERENCES CorrelationRule(RuleID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (AssignedAnalystID) REFERENCES Analyst(AnalystID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);
