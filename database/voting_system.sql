-- ============================================================
-- Digital Voting System - Database Schema
-- Run this entire script in MySQL Workbench before starting the app
-- ============================================================

DROP DATABASE IF EXISTS voting_system;
CREATE DATABASE voting_system;
USE voting_system;

-- ---------------------------------------------------------
-- Table: voters
-- ---------------------------------------------------------
CREATE TABLE Voter (
    voter_id     INT AUTO_INCREMENT PRIMARY KEY,
    full_name    VARCHAR(100) NOT NULL,
    voter_key    VARCHAR(20)  NOT NULL UNIQUE,   -- unique voter ID card number
    email        VARCHAR(100) NOT NULL UNIQUE,
    password     VARCHAR(255) NOT NULL,
    age          INT NOT NULL,
    gender       VARCHAR(10),
    has_voted    BOOLEAN DEFAULT FALSE,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------
-- Table: candidates
-- ---------------------------------------------------------
CREATE TABLE Candidate (
    candidate_id   INT AUTO_INCREMENT PRIMARY KEY,
    candidate_name VARCHAR(100) NOT NULL,
    party_name     VARCHAR(100) NOT NULL,
    symbol         VARCHAR(100),
    votes_count    INT DEFAULT 0
);

-- ---------------------------------------------------------
-- Table: admin
-- ---------------------------------------------------------
CREATE TABLE Admin (
    admin_id  INT AUTO_INCREMENT PRIMARY KEY,
    username  VARCHAR(50) NOT NULL UNIQUE,
    password  VARCHAR(255) NOT NULL
);

-- ---------------------------------------------------------
-- Table: votes_log  (audit trail - who voted for whom & when)
-- ---------------------------------------------------------
CREATE TABLE votes_log (
    log_id        INT AUTO_INCREMENT PRIMARY KEY,
    voter_id      INT NOT NULL,
    candidate_id  INT NOT NULL,
    voted_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (voter_id) REFERENCES voters(voter_id),
    FOREIGN KEY (candidate_id) REFERENCES candidates(candidate_id)
);

-- ---------------------------------------------------------
-- Seed data
-- ---------------------------------------------------------
INSERT INTO Admin (username, password) VALUES ('admin', 'admin123');

INSERT INTO Candidate (candidate_name, party_name, symbol) VALUES
('Ravi Kumar',    'Progress Party',  'Lotus'),
('Anita Sharma',  'Unity Alliance',  'Hand'),
('Suresh Patel',  'Future Front',    'Star'),
('Meena Iyer',    'Green Coalition', 'Leaf');

-- Quick sanity checks
SELECT * FROM Admin;
SELECT * FROM Candidate;
