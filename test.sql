CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE Team (
Team_id INT PRIMARY KEY AUTO_INCREMENT,
Team_birth YEAR NOT NULL,
Team_name VARCHAR(100) NOT NULL UNIQUE,
Team_country VARCHAR(60) NOT NULL ,
Team_owner VARCHAR(50) NOT NULL
);

CREATE TABLE Player (
Player_id CHAR(10) PRIMARY KEY,
Player_name VARCHAR(100) NOT NULL,
Player_nickname VARCHAR(100),
Player_wage DECIMAL(18,2) NOT NULL,
Player_position VARCHAR(20) NOT NULL,
Team_id INT,
FOREIGN KEY (Team_id) REFERENCES Team(Team_id)
);

CREATE TABLE Matchs (
Matchs_id CHAR(10) PRIMARY KEY,
Matchs_time DATETIME NOT NULL,
Matchs_result VARCHAR(10) NOT NULL
);

CREATE TABLE Match_Statistic (
MS_Kills INT DEFAULT 0,
MS_Assists INT DEFAULT 0,
MS_Deaths INT DEFAULT 0,
Matchs_id CHAR(10),
Player_id CHAR(10),
FOREIGN KEY (Matchs_id) REFERENCES Matchs(Matchs_id),
FOREIGN KEY (Player_id) REFERENCES Player(Player_id)
);

ALTER TABLE matchs
ADD COLUMN matchs_Prize DECIMAL(18,2);

ALTER TABLE team
RENAME COLUMN Team_country TO Team_area;

DROP TABLE match_statistic;
DROP TABLE matchs;

INSERT INTO Team (Team_birth, Team_name, Team_area, Team_owner) VALUES
(2015, 'T1', 'Korea', 'Joe Marsh'),
(2013, 'G2 Esports', 'Europe', 'Carlos Rodriguez'),
(2012, 'Fnatic', 'Europe', 'Sam Mathews'),
(2017, 'Team Liquid', 'USA', 'Steve Arhancet'),
(2014, 'EDward Gaming', 'China', 'Zhu YiHang');

INSERT INTO Player (Player_id, Player_name, Player_nickname, Player_wage, Player_position, Team_id) VALUES
('P001', 'Lee Sang-hyeok', 'Faker', 100000.00, 'Mid', 1),
('P002', 'Rasmus Winther', 'Caps', 80000.00, 'Mid', 2),
('P003', 'Martin Larsson', 'Rekkles', 75000.00, 'ADC', 3),
('P004', 'Yiliang Peng', 'Doublelift', 70000.00, 'ADC', 4),
('P005', 'Park Jae-hyuk', 'Viper', 90000.00, 'ADC', 5);

INSERT INTO Matchs (Matchs_id, Matchs_time, Matchs_result, matchs_Prize) VALUES
('MS_001', '2026-05-01 15:00:00', '2-1', 50000),
('MS_007', '2026-05-02 18:00:00', '0-2', 40000),
('MS_006', '2026-05-03 20:00:00', '2-0', 60000),
('MS_004', '2026-05-04 16:00:00', '1-2', 45000),
('MS_003', '2026-05-05 19:00:00', '2-1', 55000);

INSERT INTO Match_Statistic (MS_Kills, MS_Assists, MS_Deaths, Matchs_id, Player_id) VALUES
(10, 5, 2, 'MS_001', 'P001'),
(8, 7, 3, 'MS_007', 'P002'),
(12, 6, 1, 'MS_003', 'P003'),
(7, 9, 4, 'MS_004', 'P004'),
(15, 3, 2, 'MS_006', 'P005');

SET SQL_SAFE_UPDATES = 0;
UPDATE player
SET Player_wage = Player_wage * 1.2
WHERE Player_position = 'Jungler';

ALTER TABLE team
MODIFY Team_owner VARCHAR(50);

DELETE FROM team
WHERE Team_owner IS NULL;

SELECT * 
FROM player
WHERE Player_wage >= 50000000 AND Player_wage <= 150000000;

SELECT * 
FROM matchs
WHERE Matchs_id = 'MS_007';

SELECT Player_nickname, Player_position
FROM Player 
WHERE Team_id IN(
	SELECT Team_id
    FROM team
    WHERE Team_area = 'Vietnam'
);
	
