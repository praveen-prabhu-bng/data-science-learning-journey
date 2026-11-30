-- Day 1 (2026-11-30): dispatches table. Works in SQLite, MySQL and PostgreSQL.
DROP TABLE IF EXISTS dispatches;
CREATE TABLE dispatches (
  dispatch_id   VARCHAR(10) PRIMARY KEY,
  region        VARCHAR(10),
  part          VARCHAR(30),
  agent         VARCHAR(30),
  cost_usd      INT,
  dispatch_date DATE
);
INSERT INTO dispatches VALUES
('D101','APJ','Motherboard','Ravi',420,'2026-11-02'),
('D102','EMEA','Battery','Anna',85,'2026-11-03'),
('D103','APJ','Keyboard','Meera',40,'2026-11-05'),
('D104','AMER','Motherboard','John',450,'2026-11-05'),
('D105','APJ','Battery','Ravi',90,'2026-11-08'),
('D106','EMEA','LCD Panel','Anna',210,'2026-11-10'),
('D107','AMER','Keyboard','John',35,'2026-11-12');
