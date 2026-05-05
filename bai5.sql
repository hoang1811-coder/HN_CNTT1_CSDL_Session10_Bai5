DROP DATABASE IF EXISTS Hospital_Records_DB;
CREATE DATABASE Hospital_Records_DB;
USE Hospital_Records_DB;

CREATE TABLE Records_North (
    ID INT,
    Patient_Name VARCHAR(100),
    Diagnosis VARCHAR(255),
    Date DATE
);

CREATE TABLE Records_South (
    ID INT,
    Patient_Name VARCHAR(100),
    Diagnosis VARCHAR(255),
    Date DATE
);
INSERT INTO Records_North VALUES
(1, 'Nguyen Van A', 'Flu', '2026-05-01'),
(2, 'Tran Thi B', 'Fever', '2026-05-02'),
(3, 'Le Van C', 'Covid-19', '2026-05-03');

INSERT INTO Records_South VALUES
(1, 'Nguyen Van A', 'Flu', '2026-05-04'), -- trùng ID
(4, 'Pham Thi D', 'Headache', '2026-05-02'),
(5, 'Hoang Van E', 'Allergy', '2026-05-03');
 
 -- tạo view

CREATE VIEW National_Record_View AS
SELECT ID,Patient_Name,Diagnosis,Date,
    'North' AS Branch_Name
FROM Records_North

UNION ALL

SELECT ID, Patient_Name, Diagnosis, Date,
    'South' AS Branch_Name
FROM Records_South;

-- kiểm tra
SELECT * FROM National_Record_View;