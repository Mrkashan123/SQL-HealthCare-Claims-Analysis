CREATE DATABASE IF NOT EXISTS healthcare_db;
USE healthcare_db;

CREATE TABLE patient (
	patient_id INT PRIMARY KEY, 
    patient_name VARCHAR(50),
    city VARCHAR(50),
    age INT,
    gender VARCHAR(20),
    policy_type VARCHAR(20)
    );


CREATE TABLE claims(
	claims_id INT PRIMARY KEY,
    patient_id INT,
    hospital_name VARCHAR(50),
    diagnosis VARCHAR(50),
    claim_amount INT,
    approved_amount INT,
    claim_status VARCHAR(20),
    claim_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
    );


INSERT INTO patient VALUES
(101, 'Aarav Sharma', 'Delhi', 34, 'Male', 'Gold'),
(102, 'Priya Verma', 'Mumbai', 29, 'Female', 'Silver'),
(103, 'Rohan Mehta', 'Delhi', 45, 'Male', 'Platinum'),
(104, 'Sneha Gupta', 'Pune', 52, 'Female', 'Gold'),
(105, 'Vikram Singh', 'Delhi', 38, 'Male', 'Silver'),
(106, 'Neha Kapoor', 'Bengaluru', 41, 'Female', 'Platinum'),
(107, 'Kabir Khan', 'Mumbai', 27, 'Male', 'Basic'),
(108, 'Ananya Roy', 'Kolkata', 60, 'Female', 'Gold'),
(109, 'Siddharth Malhotra', 'Pune', 31, 'Male', 'Silver'),
(110, 'Meera Nair', 'Bengaluru', 48, 'Female', 'Platinum'),
(111, 'Karan Joshi', 'Delhi', 55, 'Male', 'Gold'),
(112, 'Pooja Desai', 'Mumbai', 36, 'Female', 'Basic');

INSERT INTO claims VALUES
(5001, 101, 'Apollo Hospital', 'Dengue Fever', 85000, 80000, 'Approved', '2026-08-12'),
(5002, 102, 'Fortis Healthcare', 'Appendicitis', 65000, 58000, 'Approved', '2026-08-18'),
(5003, 103, 'Max Super Speciality', 'Cardiac Surgery', 250000, 235000, 'Approved', '2026-09-02'),
(5004, 101, 'Apollo Hospital', 'Dental Implant', 30000, 0, 'Rejected', '2026-09-15'),
(5005, 104, 'Ruby Hall Clinic', 'Knee Replacement', 180000, 160000, 'Approved', '2026-09-20'),
(5006, 105, 'Max Super Speciality', 'Fracture Surgery', 75000, 0, 'Pending', '2026-10-05'),
(5007, 106, 'Manipal Hospital', 'Gallbladder Stone', 110000, 105000, 'Approved', '2026-10-11'),
(5008, 103, 'Apollo Hospital', 'Eye Cataract', 50000, 48000, 'Approved', '2026-10-25'),
(5009, 107, 'Nanavati Hospital', 'Typhoid', 25000, 20000, 'Approved', '2026-11-03'),
(5010, 108, 'AMRI Hospital', 'Angioplasty', 210000, 190000, 'Approved', '2026-11-14'),
(5011, 109, 'Ruby Hall Clinic', 'Cosmetic Surgery', 90000, 0, 'Rejected', '2026-11-18'),
(5012, 110, 'Manipal Hospital', 'Spine Surgery', 300000, 280000, 'Approved', '2026-11-22'),
(5013, 104, 'Fortis Healthcare', 'Physiotherapy', 20000, 0, 'Pending', '2026-11-25'),
(5014, 106, 'Manipal Hospital', 'Viral Pneumonia', 60000, 55000, 'Approved', '2026-11-28');

SELECT city, patient_id, patient_name,  age, policy_type FROM patient WHERE city = "Delhi";
SELECT patient_id, patient_name, age, city, policy_type FROM patient WHERE age > 40 ORDER BY age ASC;
SELECT patient_id, patient_name, city, age, policy_type FROM patient WHERE policy_type = "Gold";
SELECT patient_id, patient_name, age, city, policy_type FROM patient WHERE age > 40 and city = "Delhi";
SELECT patient_id, patient_name, city, age, policy_type FROM patient WHERE city = "delhi" or city = "mumbai";
SELECT patient_id, patient_name, city, age, policy_type FROM patient WHERE city IN ("Delhi", "Mumbai", "Pune");
SELECT patient_id, patient_name, city, age, policy_type FROM patient WHERE age BETWEEN 30 AND 50 ORDER BY age ASC;
SELECT patient_id, patient_name, city, policy_type FROM patient WHERE policy_type NOT IN ("Gold", "Platinum");
SELECT patient_id, patient_name, city, policy_type FROM patient WHERE patient_name LIKE "A%";
SELECT patient_id, patient_name, city, policy_type FROM patient WHERE patient_name LIKE "%A";
SELECT COUNT(patient_name) FROM patient;
SELECT AVG(age) FROM patient;
SELECT MAX(age) FROM patient;
SELECT MIN(age) FROM patient;
SELECT COUNT(*) AS total_claims FROM claims;
SELECT SUM(claim_amount) AS total_claim_amount FROM claims;
SELECT SUM(claim_amount) AS total_claim_amount FROM claims WHERE claim_status = "Approved";
SELECT claim_status, COUNT(*) FROM claims GROUP BY claim_status;
SELECT hospital_name, AVG(claim_amount) AS hospital_average_amount FROM claims GROUP BY hospital_name;
SELECT hospital_name, SUM(claim_amount) AS hospital_claim_amount FROM claims GROUP BY hospital_name;
SELECT hospital_name, COUNT(*) AS total_claims FROM claims GROUP BY hospital_name HAVING COUNT(*) > 2; 
SELECT hospital_name, COUNT(*) AS approved_claims FROM claims WHERE claim_status = "Approved" GROUP BY hospital_name HAVING COUNT(*) > 1;
SELECT patient.patient_id, patient.patient_name, claims.hospital_name, claims.claim_status FROM patient INNER JOIN claims ON patient.patient_id = claims.patient_id;
SELECT patient.patient_id, patient.patient_name, claims.hospital_name, claims.claim_amount, claims.claim_status
FROM patient INNER JOIN claims ON patient.patient_id = claims.patient_id WHERE claim_status = "Approved";
SELECT patient.patient_id, patient.patient_name, claims.hospital_name, claims.claim_status
FROM patient LEFT JOIN claims ON patient.patient_id = claims.patient_id;
SELECT patient.patient_id, patient.patient_name, patient.city FROM patient LEFT JOIN claims ON patient.patient_id = claims.patient_id WHERE claims.patient_id IS NULL;
SELECT patient.patient_id, patient.patient_name, claims.hospital_name FROM patient LEFT JOIN claims ON patient.patient_id = claims.patient_id WHERE claims.patient_id IS NOT NULL;
SELECT patient.patient_id, patient.patient_name, claims.hospital_name, claims.claim_amount, claims.claim_status FROM patient RIGHT JOIN claims ON patient.patient_id = claims.patient_id;
SELECT patient.patient_id, patient.patient_name, claims.hospital_name, claims.claim_amount, claims.claim_status FROM patient LEFT JOIN claims ON patient.patient_id = claims.patient_id
UNION
SELECT patient.patient_id, patient.patient_name, claims.hospital_name, claims.claim_amount, claims.claim_status FROM patient RIGHT JOIN claims ON patient.patient_id = claims.patient_id;
SELECT claims.claims_id, claims.patient_id, claims.hospital_name, claims.claim_amount FROM patient RIGHT JOIN claims ON claims.patient_id = patient.patient_id WHERE patient.patient_id IS NULL;
SELECT patient.city FROM patient
UNION ALL
SELECT claims.hospital_name FROM claims;
SELECT patient.city FROM patient
UNION
SELECT claims.hospital_name FROM claims;
SELECT claims_id, hospital_name, claim_amount FROM claims WHERE claim_amount > (
	SELECT AVG(claim_amount) FROM claims);
SELECT claims_id, hospital_name, claim_amount FROM claims WHERE claim_amount = (
	SELECT MAX(claim_amount) FROM claims);
SELECT patient.patient_id, patient.patient_name, patient.city FROM patient WHERE patient.patient_id IN (
	SELECT claims.patient_id FROM claims);
SELECT patient.patient_id, patient.patient_name, patient.city FROM patient WHERE patient.patient_id NOT IN (
	SELECT claims.patient_id FROM claims);
CREATE OR REPLACE VIEW approved_claims_view AS
SELECT claims_id, hospital_name, claim_amount, approved_amount FROM claims WHERE claim_status = 'Approved';
SELECT * FROM approved_claims_view;
SELECT hospital_name, SUM(approved_amount) AS total_approved_amount FROM claims WHERE claim_status = 'Approved' GROUP BY hospital_name ORDER BY total_approved_amount DESC;
SELECT hospital_name, claim_status, COUNT(*) AS total_claims FROM claims GROUP BY hospital_name, claim_status ORDER BY hospital_name;