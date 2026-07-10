-- MEDICAL BILL MANAGEMENT SYSTEM

CREATE DATABASE MedicalBillDB;
USE MedicalBillDB;

-- Patients Table
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY AUTO_INCREMENT,
    PatientName VARCHAR(100) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    ContactNo VARCHAR(15)
);

-- Doctors Table
CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY AUTO_INCREMENT,
    DoctorName VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100),
    ConsultationFee DECIMAL(10,2)
);

-- Bills Table
CREATE TABLE Bills (
    BillID INT PRIMARY KEY AUTO_INCREMENT,
    PatientID INT,
    DoctorID INT,
    BillDate DATE,
    ConsultationFee DECIMAL(10,2),
    MedicineCharge DECIMAL(10,2),
    LabCharge DECIMAL(10,2),
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

-- Insert Patient
INSERT INTO Patients
(PatientName, Age, Gender, ContactNo)
VALUES
('Arjun Kumar', 25, 'Male', '9876543210');

-- Insert Doctor
INSERT INTO Doctors
(DoctorName, Specialization, ConsultationFee)
VALUES
('Dr. Ramesh', 'Cardiology', 500.00);

-- Insert Bill
INSERT INTO Bills
(PatientID, DoctorID, BillDate, ConsultationFee, MedicineCharge, LabCharge, TotalAmount)
VALUES
(1, 1, CURDATE(), 500.00, 1000.00, 1500.00, 3000.00);

-- View Bill Details
SELECT
    b.BillID,
    p.PatientName,
    d.DoctorName,
    b.BillDate,
    b.ConsultationFee,
    b.MedicineCharge,
    b.LabCharge,
    b.TotalAmount
FROM Bills b
JOIN Patients p ON b.PatientID = p.PatientID
JOIN Doctors d ON b.DoctorID = d.DoctorID;