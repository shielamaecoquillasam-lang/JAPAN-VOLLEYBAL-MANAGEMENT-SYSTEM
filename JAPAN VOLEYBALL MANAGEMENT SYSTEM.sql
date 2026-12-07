USE Japan_Volleyball_Management_System;

CREATE TABLE Teams (
    team_id INT PRIMARY KEY AUTO_INCREMENT,
    team_name VARCHAR(100) NOT NULL,
    coach_name VARCHAR(100),
    home_city VARCHAR(100),
    established_year INT
);

INSERT INTO Teams (team_name, coach_name, home_city, established_year)
VALUES
('Karasuno', 'Keishin Ukai', 'Miyagi', 2012),
('Nekoma', 'Yasufumi Nekomata', 'Tokyo', 2010),
('Aoba Johsai', 'Takaaki Irihata', 'Miyagi', 2009),
('Shiratorizawa', 'Tanji Washijo', 'Miyagi', 2008),
('Fukurodani', 'Tatsuki Ohtsuka', 'Tokyo', 2011);

CREATE TABLE Positions (
    position_id INT PRIMARY KEY AUTO_INCREMENT,
    position_name VARCHAR(50),
    position_description VARCHAR(150)
);

INSERT INTO Positions (position_name, position_description)
VALUES
('Setter', 'Organizes and sets up attacks'),
('Outside Hitter', 'Attacks and receives the ball'),
('Middle Blocker', 'Blocks attacks near the net'),
('Opposite Hitter', 'Main attacking player opposite the setter'),
('Libero', 'Specialized defensive player');

CREATE TABLE Venues (
    venue_id INT PRIMARY KEY AUTO_INCREMENT,
    venue_name VARCHAR(100),
    location VARCHAR(100),
    capacity INT
);

INSERT INTO Venues (venue_name, location, capacity)
VALUES
('Miyagi Gymnasium', 'Miyagi', 5000),
('Tokyo Gymnasium', 'Tokyo', 10000),
('Sendai Arena', 'Sendai', 7000),
('Nekoma Sports Center', 'Tokyo', 4500),
('Fukurodani Court', 'Tokyo', 4000);

CREATE TABLE Coaches (
    coach_id INT PRIMARY KEY AUTO_INCREMENT,
    coach_name VARCHAR(100),
    team_id INT,
    experience_years INT,
    contact_number VARCHAR(20),
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

INSERT INTO Coaches (coach_name, team_id, experience_years, contact_number)
VALUES
('Keishin Ukai', 1, 5, '09012345671'),
('Yasufumi Nekomata', 2, 25, '09012345672'),
('Takaaki Irihata', 3, 15, '09012345673'),
('Tanji Washijo', 4, 30, '09012345674'),
('Tatsuki Ohtsuka', 5, 12, '09012345675');

CREATE TABLE Players (
    player_id INT PRIMARY KEY AUTO_INCREMENT,
    player_name VARCHAR(100),
    team_id INT,
    position_id INT,
    jersey_number INT,
    age INT,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id),
    FOREIGN KEY (position_id) REFERENCES Positions(position_id)
);

INSERT INTO Players
(player_name, team_id, position_id, jersey_number, age)
VALUES
('Tobio Kageyama', 1, 1, 9, 17),
('Shoyo Hinata', 1, 2, 10, 16),
('Kenma Kozume', 2, 1, 5, 17),
('Toru Oikawa', 3, 1, 1, 18),
('Wakatoshi Ushijima', 4, 4, 1, 18);

CREATE TABLE Tournaments (
    tournament_id INT PRIMARY KEY AUTO_INCREMENT,
    tournament_name VARCHAR(100),
    tournament_level VARCHAR(50),
    tournament_year INT,
    organizer VARCHAR(100)
);

INSERT INTO Tournaments
(tournament_name, tournament_level, tournament_year, organizer)
VALUES
('Spring High Tournament', 'National', 2023, 'Japan Volleyball Association'),
('Interhigh Tournament', 'National', 2023, 'Japan Volleyball Association'),
('Miyagi Prefecture Tournament', 'Regional', 2023, 'Miyagi Sports Council'),
('Tokyo Volleyball Cup', 'Regional', 2023, 'Tokyo Sports Association'),
('National Volleyball Championship', 'National', 2024, 'Japan Volleyball Association');

CREATE TABLE Seasons (
    season_id INT PRIMARY KEY AUTO_INCREMENT,
    season_name VARCHAR(50),
    start_date DATE,
    end_date DATE,
    season_year INT
);

INSERT INTO Seasons
(season_name, start_date, end_date, season_year)
VALUES
('Spring Season', '2023-03-01', '2023-05-31', 2023),
('Summer Season', '2023-06-01', '2023-08-31', 2023),
('Autumn Season', '2023-09-01', '2023-11-30', 2023),
('Winter Season', '2023-12-01', '2024-02-29', 2023),
('Spring Season', '2024-03-01', '2024-05-31', 2024);

CREATE TABLE Referees (
    referee_id INT PRIMARY KEY AUTO_INCREMENT,
    referee_name VARCHAR(100),
    certification_level VARCHAR(50),
    contact_number VARCHAR(20)
);

INSERT INTO Referees
(referee_name, certification_level, contact_number)
VALUES
('Hiroshi Tanaka', 'National', '08011112221'),
('Kenji Sato', 'International', '08011112222'),
('Yuki Nakamura', 'Regional', '08011112223'),
('Takeshi Suzuki', 'National', '08011112224'),
('Akira Yamamoto', 'International', '08011112225');

CREATE TABLE Matches (
    match_id INT PRIMARY KEY AUTO_INCREMENT,
    team_id INT,
    opponent_id INT,
    match_date DATE,
    venue_id INT,
    tournament_id INT,
    season_id INT,
    referee_id INT,
    result VARCHAR(20),

    FOREIGN KEY (team_id) REFERENCES Teams(team_id),
    FOREIGN KEY (opponent_id) REFERENCES Teams(team_id),
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id),
    FOREIGN KEY (tournament_id) REFERENCES Tournaments(tournament_id),
    FOREIGN KEY (season_id) REFERENCES Seasons(season_id),
    FOREIGN KEY (referee_id) REFERENCES Referees(referee_id)
);

INSERT INTO Matches
(team_id, opponent_id, match_date, venue_id,
 tournament_id, season_id, referee_id, result)
VALUES
(1, 3, '2023-10-01', 1, 1, 3, 1, 'Win'),
(1, 2, '2023-10-05', 2, 1, 3, 2, 'Loss'),
(1, 4, '2023-10-10', 1, 2, 3, 3, 'Win'),
(2, 3, '2023-10-12', 2, 3, 3, 4, 'Win'),
(2, 5, '2023-10-08', 2, 4, 3, 5, 'Loss');

CREATE TABLE Match_Sets (
    set_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT,
    set_number INT,
    team_score INT,
    opponent_score INT,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id)
);

INSERT INTO Match_Sets
(match_id, set_number, team_score, opponent_score)
VALUES
(1, 1, 25, 21),
(2, 1, 22, 25),
(3, 1, 25, 19),
(4, 1, 25, 20),
(5, 1, 20, 25);

CREATE TABLE Match_Officials (
    official_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT,
    referee_id INT,
    official_role VARCHAR(50),
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (referee_id) REFERENCES Referees(referee_id)
);

INSERT INTO Match_Officials
(match_id, referee_id, official_role)
VALUES
(1, 1, 'First Referee'),
(2, 2, 'First Referee'),
(3, 3, 'Second Referee'),
(4, 4, 'First Referee'),
(5, 5, 'Second Referee');

CREATE TABLE Player_Statistics (
    statistics_id INT PRIMARY KEY AUTO_INCREMENT,
    player_id INT,
    match_id INT,
    total_points INT,
    total_aces INT,
    total_blocks INT,
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (match_id) REFERENCES Matches(match_id)
);

INSERT INTO Player_Statistics
(player_id, match_id, total_points, total_aces, total_blocks)
VALUES
(1, 1, 12, 3, 2),
(2, 1, 18, 2, 1),
(3, 2, 10, 1, 2),
(4, 3, 20, 4, 3),
(5, 4, 22, 2, 5);

CREATE TABLE Team_Staff (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    staff_name VARCHAR(100),
    team_id INT,
    staff_position VARCHAR(100),
    contact_number VARCHAR(20),
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

INSERT INTO Team_Staff
(staff_name, team_id, staff_position, contact_number)
VALUES
('Masaru Kita', 1, 'Team Manager', '08022223331'),
('Shinji Yamamoto', 2, 'Assistant Manager', '08022223332'),
('Toru Irihata', 3, 'Team Manager', '08022223333'),
('Takeshi Saito', 4, 'Team Trainer', '08022223334'),
('Hiroki Mori', 5, 'Team Manager', '08022223335');

CREATE TABLE Training_Sessions (
    training_id INT PRIMARY KEY AUTO_INCREMENT,
    team_id INT,
    training_date DATE,
    training_time TIME,
    training_location VARCHAR(100),
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

INSERT INTO Training_Sessions
(team_id, training_date, training_time, training_location)
VALUES
(1, '2023-10-02', '08:00:00', 'Miyagi Gymnasium'),
(2, '2023-10-03', '09:00:00', 'Nekoma Sports Center'),
(3, '2023-10-04', '10:00:00', 'Sendai Arena'),
(4, '2023-10-05', '08:30:00', 'Miyagi Gymnasium'),
(5, '2023-10-06', '09:30:00', 'Fukurodani Court');

CREATE TABLE Injuries (
    injury_id INT PRIMARY KEY AUTO_INCREMENT,
    player_id INT,
    injury_type VARCHAR(100),
    injury_date DATE,
    recovery_status VARCHAR(50),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

INSERT INTO Injuries
(player_id, injury_type, injury_date, recovery_status)
VALUES
(1, 'Ankle Sprain', '2023-09-15', 'Recovered'),
(2, 'Muscle Strain', '2023-09-20', 'Recovering'),
(3, 'Knee Pain', '2023-09-25', 'Under Treatment'),
(4, 'Shoulder Strain', '2023-09-28', 'Recovered'),
(5, 'Wrist Injury', '2023-09-30', 'Recovering');