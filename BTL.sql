
CREATE DATABASE `STUDENT_DB`;
USE `STUDENT_DB`;
CREATE TABLE `STUDENT_DB` . `Class`(
	`Class_Id` VARCHAR(20) PRIMARY KEY,
    `Class_Name` VARCHAR(100) NOT NULL,
    `Year_Study` INT NOT NULL
);
CREATE TABLE `STUDENT_DB` . `Student`(
	`Student_Id` VARCHAR(20) PRIMARY KEY,
    `Full_Name` VARCHAR(50) NOT NULL,
    `Dob` DATE,
    `Class_Id` VARCHAR(20),
    FOREIGN KEY (`Class_Id`) REFERENCES `Class` (`Class_Id`)
);
CREATE TABLE `STUDENT_DB` . `Student_02`(
	`Student_Id` VARCHAR(20) PRIMARY KEY,
    `Full_Name` VARCHAR(50) NOT NULL
);
CREATE TABLE `STUDENT_DB` . `Subject`(
	`Subject_Id` VARCHAR(20) PRIMARY KEY,
    `Subject_Name` VARCHAR(50) NOT NULL,
    `Credit` INT CHECK (`Credit` > 0)
);

CREATE TABLE `STUDENT_DB` . `Enrollment`(
	`Student_Id` VARCHAR(20),
    `Subject_Id` VARCHAR(20),
    `Enroll_Date` DATE,
    PRIMARY KEY (`Student_Id`, `Subject_Id`),
    FOREIGN KEY (`Student_Id`) REFERENCES `Student_02` (`Student_Id`),
    FOREIGN KEY (`Subject_Id`) REFERENCES `Subject` (`Subject_Id`)
);