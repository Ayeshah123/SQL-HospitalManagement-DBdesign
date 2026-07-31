
/*
====================================================================================================================================================
														Hospital Management System Database
====================================================================================================================================================
	
	Overview
	This SQL script creates a relational database for a Hospital Management System. It defines the database structure, creates tables,
	establishes relationships between entities, and inserts sample records.

	Tables
	- Patients
	- Doctors
	- PatientVisits

===================================================================================================================================================
*/


---------------------------------------------------------------- CREATE DATABASE ------------------------------------------------------------------

-- Creates a new database only if it does not already exist.
IF DB_ID('HospitalManagementSystem_db') IS NULL
	BEGIN
		CREATE DATABASE HospitalManagementSystem_db
	END;
GO



------------------------------------------------------------------- USE DATABASE -------------------------------------------------------------------

-- Switches the SQL session to the HospitalManagementSystem database.
USE HospitalManagementSystem_db;
GO


------------------------------------------------------------------ CREATE TABLES -------------------------------------------------------------------

----------------------------------------- Creates database tables to store hospital-related information --------------------------------------------


-- PATIENTS TABLE
IF OBJECT_ID('Patients', 'U') IS NULL
	BEGIN
		CREATE TABLE Patients(
			Patient_ID INT PRIMARY KEY IDENTITY(1,1),
			Patient_Name NVARCHAR(100) NOT NULL,
			Age INT NOT NULL,
			Marital_Status NVARCHAR(50),
			Patient_Address NVARCHAR(200),
			City NVARCHAR(100) NOT NULL,
			Country NVARCHAR(100) NOT NULL,
			Created_at DATE DEFAULT GETDATE()
		)
	END;
GO


-- DOCTORS TABLE
IF OBJECT_ID('Doctors', 'U') IS NULL
	BEGIN
		CREATE TABLE Doctors(
		Doctor_ID INT PRIMARY KEY IDENTITY(1,1),
		Doctor_Name NVARCHAR(50) NOT NULL,
		Age INT NOT NULL,
		Specialization NVARCHAR(100) NOT NULL,
		Years_Of_Experience INT NOT NULL,
		City NVARCHAR(50),
		Country NVARCHAR(50)
		)
	END;
GO


-- PATIENT VISITS TABLE
IF OBJECT_ID('PatientVisits', 'U') IS NULL
BEGIN
	CREATE TABLE PatientVisits(
		Service_ID INT PRIMARY KEY IDENTITY(1,1),
		Patient_ID INT NOT NULL,
		Doctor_ID INT NOT NULL,
		Service_Category NVARCHAR(50) NOT NULL,
		Start_Time DATETIME DEFAULT GETDATE(),
		End_Time DATETIME,
		Service_Charges INT NOT NULL,

		FOREIGN KEY (Patient_ID)
		REFERENCES Patients(Patient_ID),

		FOREIGN KEY (Doctor_ID)
		REFERENCES Doctors(Doctor_ID)
	)
END;
GO


------------------------------------------------------------------ INSERT VALUES -------------------------------------------------------------------

-- Insert patient records
INSERT INTO Patients(
	Patient_Name,
	Age,
	Marital_Status,
	Patient_Address,
	City,
	Country)

VALUES
	('Raheel', 24, 'Married', '245-A, Central Park', 'Lahore', 'Pakistan'),
	('Ali', 30, 'Single', '6-R, West Avenue', 'Berlin', 'Germany'),
	('Jack', 64, 'Divorced', '14, Bahria', 'Karachi', 'Pakistan')


-- Insert doctor records
INSERT INTO Doctors(
	Doctor_Name,
	Age,
	Specialization,
	Years_Of_Experience,
	City,
	Country)

VALUES
	('Dr. Zafar Iqbal', 37, 'Urology', 10, 'Oslo', 'Norway'),
	('Dr. Momina Ali', 30, 'Gynaecology', 4, 'Sialkot', 'Pakistan'),
	('Dr. M. Ammar Alam', 51, 'Cardiology', 28, 'Beijing', 'China')


-- Patient visits records
INSERT INTO PatientVisits(
	Patient_ID,
	Doctor_ID,
	Service_Category,
	Service_Charges)

VALUES
	(2, 1, 'Emergency', 1000),
	(1, 1, 'OPD', 5000)



/*
====================================================================================================================================================
															VIEW DATA
====================================================================================================================================================
*/


-- Retrieves records from each table.

SELECT * FROM Patients;
SELECT * FROM Doctors;
SELECT * FROM PatientVisits;