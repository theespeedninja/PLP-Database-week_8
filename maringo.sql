-- Creating MARINGO SPORTS CLUB MANAGEMENT DATABASE
CREATE DATABASE Maringo_Sports_Club;
USE Maringo_Sports_Club;

-- Member Schools and colleges(Instituitons Table)
CREATE TABLE Institutions(
	inst_ID INT PRIMARY KEY AUTO_INCREMENT,
    institute_Name VARCHAR(100) NOT NULL UNIQUE,
    num_reg_Members INT
);

-- Sports table
CREATE TABLE Sports(
	sport_ID INT PRIMARY KEY AUTO_INCREMENT,
    sport_Name VARCHAR(100) NOT NULL UNIQUE,
    playersNum INT 
);

-- Junction table: Institutions and Sports (Many-to-Many)
CREATE TABLE Institution_Sports(
    inst_ID INT,
    sport_ID INT,
    players INT,
    PRIMARY KEY (inst_ID, sport_ID),
    FOREIGN KEY (inst_ID) REFERENCES Institutions(inst_ID),
    FOREIGN KEY (sport_ID) REFERENCES Sports(sport_ID)
);

-- Members Table
CREATE TABLE Club_Members( -- each member is a player
	member_ID INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20),
    DOB DATE,
    contact VARCHAR(20) UNIQUE,
    inst_ID INT ,
    FOREIGN KEY (inst_ID) REFERENCES Institutions(inst_ID)
);

-- Junction table: Members and Sports (Many-to-Many)
CREATE TABLE Member_Sports(
    member_ID INT,
    sport_ID INT,
    PRIMARY KEY (member_ID, sport_ID),
    FOREIGN KEY (member_ID) REFERENCES Club_Members(member_ID),
    FOREIGN KEY (sport_ID) REFERENCES Sports(sport_ID)
);

 -- enforce "max 3 sports per member" using a trigger
DELIMITER //
CREATE TRIGGER limit_member_sports
BEFORE INSERT ON Member_Sports
FOR EACH ROW
BEGIN
    DECLARE sport_count INT;
    SELECT COUNT(*) INTO sport_count 
    FROM Member_Sports 
    WHERE member_ID = NEW.member_ID;
    IF sport_count >= 3 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'A member cannot register for more than 3 sports.';
    END IF;
END;
// DELIMITER ;

-- Coaches Table
CREATE TABLE Coaches(
	coach_ID INT PRIMARY KEY AUTO_INCREMENT,
    first_Name VARCHAR(20) NOT NULL,
    last_Name VARCHAR(20),
    sport_ID INT NOT NULL,
    email VARCHAR(50) NOT NULL,
    contact VARCHAR(20) UNIQUE,
    FOREIGN KEY (sport_ID) REFERENCES Sports(sport_ID)
);
