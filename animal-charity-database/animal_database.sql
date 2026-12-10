-- 1. Create and use database
CREATE DATABASE IF NOT EXISTS animal_charity_db;
USE animal_charity_db;

-- 2. Disable foreign key checks temporarily
SET FOREIGN_KEY_CHECKS = 0;

-- 3. Drop tables if they exist (safe order)
DROP TABLE IF EXISTS adoption_contract;
DROP TABLE IF EXISTS Fostering;
DROP TABLE IF EXISTS CampaignDonations;
DROP TABLE IF EXISTS Campaign;
DROP TABLE IF EXISTS Donations;
DROP TABLE IF EXISTS Volunteers;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS Adoption;
DROP TABLE IF EXISTS notes;
DROP TABLE IF EXISTS photos;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS Animals;
DROP TABLE IF EXISTS Donors;

-- 4. Re-enable foreign key checks (will be enabled after create)
SET FOREIGN_KEY_CHECKS = 1;

-- ================================
-- Table: Animals
-- ================================
CREATE TABLE Animals (
    animal_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    species VARCHAR(50) NOT NULL,
    breed VARCHAR(50) NOT NULL,
    age INT NOT NULL,
    medical_history TEXT,
    status ENUM('In Care','Rehomed','Fostered') NOT NULL
);

-- ================================
-- Table: Donors
-- ================================
CREATE TABLE Donors (
    donor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address TEXT
);

-- ================================
-- Table: Donations
-- ================================
CREATE TABLE Donations (
    donation_id INT AUTO_INCREMENT PRIMARY KEY,
    donor_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    donation_date DATE NOT NULL,
    donation_type ENUM('One-Off','Regular','Sponsorship'),
    FOREIGN KEY (donor_id) REFERENCES Donors(donor_id)
);

-- ================================
-- Table: Campaign
-- ================================
CREATE TABLE Campaign (
    campaign_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    target_amount DECIMAL(10,2) NOT NULL
);

-- ================================
-- Table: CampaignDonations
-- ================================
CREATE TABLE CampaignDonations (
    campaign_donation_id INT AUTO_INCREMENT PRIMARY KEY,
    campaign_id INT NOT NULL,
    donor_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    donation_date DATE NOT NULL,
    FOREIGN KEY (campaign_id) REFERENCES Campaign(campaign_id),
    FOREIGN KEY (donor_id) REFERENCES Donors(donor_id)
);

-- ================================
-- Table: Volunteers
-- ================================
CREATE TABLE Volunteers (
    volunteer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50),
    contact VARCHAR(50),
    availability TEXT,
    status ENUM('Active','Inactive') NOT NULL
);

-- ================================
-- Table: Staff
-- ================================
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50),
    contact VARCHAR(50)
);

-- ================================
-- Table: Adoption
-- ================================
CREATE TABLE Adoption (
    adoption_id INT AUTO_INCREMENT PRIMARY KEY,
    animal_id INT NOT NULL,
    adopter_name VARCHAR(100) NOT NULL,
    adopter_contact VARCHAR(50),
    adoption_date DATE NOT NULL,
    fee DECIMAL(10,2),
    FOREIGN KEY (animal_id) REFERENCES Animals(animal_id)
);

-- ================================
-- Table: Fostering
-- ================================
CREATE TABLE Fostering (
    fostering_id INT AUTO_INCREMENT PRIMARY KEY,
    animal_id INT NOT NULL,
    foster_carer_name VARCHAR(100) NOT NULL,
    contact VARCHAR(50),
    start_date DATE NOT NULL,
    end_date DATE,
    FOREIGN KEY (animal_id) REFERENCES Animals(animal_id)
);

-- ================================
-- Table: Adoption Contract
-- ================================
CREATE TABLE adoption_contract (
    contract_id INT AUTO_INCREMENT PRIMARY KEY,
    adoption_id INT NOT NULL,
    contract_details TEXT,
    signed_date DATE,
    FOREIGN KEY (adoption_id) REFERENCES Adoption(adoption_id)
);

-- ================================
-- Table: Notes
-- ================================
CREATE TABLE notes (
    note_id INT AUTO_INCREMENT PRIMARY KEY,
    animal_id INT,
    note_text TEXT,
    note_date DATE,
    FOREIGN KEY (animal_id) REFERENCES Animals(animal_id)
);

-- ================================
-- Table: Photos
-- ================================
CREATE TABLE photos (
    photo_id INT AUTO_INCREMENT PRIMARY KEY,
    animal_id INT,
    photo_path VARCHAR(255),
    upload_date DATE,
    FOREIGN KEY (animal_id) REFERENCES Animals(animal_id)
);

-- ================================
-- Table: Events
-- ================================
CREATE TABLE events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    event_date DATE,
    location VARCHAR(255),
    description TEXT
);

-- =============================================
-- Insert sample data: 10 animals, 10 donors, 3 campaigns, plus other needed rows
-- =============================================

-- ============= Animals (10 rows) =============
INSERT INTO Animals (name, species, breed, age, medical_history, status) VALUES
('Bella','Dog','Labrador',3,'Vaccinated, neutered','In Care'),
('Charlie','Cat','Siamese',2,'Minor skin allergy','Fostered'),
('Max','Dog','Beagle',5,'Heartworm treated','Rehomed'),
('Luna','Cat','Persian',1,'Vaccinated','In Care'),
('Buddy','Dog','Golden Retriever',4,'Hip dysplasia','In Care'),
('Daisy','Rabbit','Dutch',2,'Healthy','Fostered'),
('Molly','Dog','Poodle',6,'Arthritis','In Care'),
('Oliver','Cat','Maine Coon',3,'Vaccinated','Rehomed'),
('Lucy','Dog','Bulldog',5,'Skin allergies','Fostered'),
('Rocky','Dog','Boxer',2,'Vaccinated','In Care');

-- ============= Donors (10 rows) =============
INSERT INTO Donors (name, email, phone, address) VALUES
('Alice Smith','alice.smith@example.com','07111111111','12 Elm Street'),
('Bob Johnson','bob.johnson@example.com','07222222222','34 Oak Avenue'),
('Cathy Lee','cathy.lee@example.com','07333333333','56 Pine Road'),
('David Brown','david.brown@example.com','07444444444','78 Maple Street'),
('Emma Davis','emma.davis@example.com','07555555555','90 Birch Lane'),
('Frank Wilson','frank.wilson@example.com','07666666666','23 Cedar Blvd'),
('Grace Clark','grace.clark@example.com','07777777777','45 Willow Drive'),
('Henry Lewis','henry.lewis@example.com','07888888888','67 Spruce Street'),
('Ivy Walker','ivy.walker@example.com','07999999999','89 Aspen Court'),
('Jack Hall','jack.hall@example.com','07000000000','101 Poplar Road');

-- ============= Donations (sample rows) =============
INSERT INTO Donations (donor_id, amount, donation_date, donation_type) VALUES
(1,50.00,'2025-01-05','One-Off'),
(2,100.00,'2025-01-10','Regular'),
(3,25.00,'2025-02-14','One-Off'),
(4,200.00,'2025-03-01','Sponsorship'),
(5,75.00,'2025-06-20','One-Off'),
(6,150.00,'2025-07-05','Regular'),
(7,30.00,'2025-08-12','One-Off');

-- ============= Campaigns (3 rows) =============
INSERT INTO Campaign (name, start_date, end_date, target_amount) VALUES
('Christmas Appeal','2025-12-01','2025-12-25',5000.00),
('Sponsor a Kennel','2025-01-01','2025-12-31',12000.00),
('Vet Fundraiser','2025-06-01','2025-06-30',3000.00);

-- ============= Campaign Donations (sample rows) =============
INSERT INTO CampaignDonations (campaign_id, donor_id, amount, donation_date) VALUES
(1,1,30.00,'2025-12-05'),
(2,5,100.00,'2025-03-20'),
(3,2,75.00,'2025-06-10'),
(2,4,200.00,'2025-02-20'),
(1,6,40.00,'2025-12-10');

-- ============= Volunteers =============
INSERT INTO Volunteers (name, role, contact, availability, status) VALUES
('Liam Johnson','Foster','liam.johnson@example.com','Weekends','Active'),
('Mia Brown','Fundraiser','mia.brown@example.com','Weekdays','Active'),
('Noah Wilson','Animal Care','noah.wilson@example.com','Weekends','Inactive'),
('Olivia King','Event Volunteer','olivia.king@example.com','Evenings','Active');

-- ============= Staff =============
INSERT INTO Staff (name, role, contact) VALUES
('Sophia Davis','Manager','sophia.davis@example.com'),
('Jackson Miller','Veterinarian','jackson.miller@example.com');

-- ============= Adoption (sample rows) =============
INSERT INTO Adoption (animal_id, adopter_name, adopter_contact, adoption_date, fee) VALUES
(3,'Ethan King','ethan.king@example.com','2025-07-15',150.00),
(8,'Olivia Scott','olivia.scott@example.com','2025-08-20',100.00);

-- ============= Fostering (sample rows) =============
INSERT INTO Fostering (animal_id, foster_carer_name, contact, start_date, end_date) VALUES
(2,'Emma Watson','emma.watson@example.com','2025-09-01','2025-12-01'),
(6,'Daniel Reed','daniel.reed@example.com','2025-10-01','2025-11-30'),
(9,'Rachel Green','rachel.green@example.com','2025-08-15','2025-12-15');

-- ============= Adoption Contracts =============
INSERT INTO adoption_contract (adoption_id, contract_details, signed_date) VALUES
(1,'Adoption contract for Max. Standard terms applied.','2025-07-14'),
(2,'Adoption contract for Oliver. Standard terms applied.','2025-08-18');

-- ============= Notes =============
INSERT INTO notes (animal_id, note_text, note_date) VALUES
(1,'Routine vaccination completed.','2025-01-10'),
(3,'Post-surgery recovery ok.','2025-03-10'),
(5,'Hip dysplasia monitoring.','2025-05-22'),
(10,'Fully vaccinated and ready for adoption.','2025-09-01');

-- ============= Photos =============
INSERT INTO photos (animal_id, photo_path, upload_date) VALUES
(1,'/photos/bella1.jpg','2025-01-12'),
(4,'/photos/luna1.jpg','2025-02-20');

-- ============= Events =============
INSERT INTO events (name, event_date, location, description) VALUES
('Summer Fair','2025-06-15','Community Hall','Fundraising fair with stalls and activities'),
('Volunteer Meet','2025-03-10','Shelter Main Hall','Volunteer onboarding and training');

-- ============= Query1 =============
SELECT name, species, breed, age, medical_history
FROM Animals
WHERE status = 'In Care';

-- ============= Query2 =============
SELECT name, role, contact
FROM Volunteers
WHERE status = 'Active';

-- ============= Query3 =============
SELECT d.name, SUM(COALESCE(dn.amount,0) + COALESCE(cd.amount,0)) AS TotalContribution
FROM Donors d
LEFT JOIN Donations dn ON d.donor_id = dn.donor_id
LEFT JOIN CampaignDonations cd ON d.donor_id = cd.donor_id
GROUP BY d.name
ORDER BY TotalContribution DESC
LIMIT 5;

-- ============= Query4 =============
SELECT COUNT(*) AS RehomedCount
FROM Animals a
JOIN Adoption ad ON a.animal_id = ad.animal_id
WHERE YEAR(ad.adoption_date) = 2025;

-- ============= Query5 =============
SELECT name, role, contact
FROM Volunteers
WHERE status = 'Active';

-- ============= Query6 =============
SELECT MONTH(adoption_date) AS Month, SUM(fee) AS TotalFees
FROM Adoption
GROUP BY MONTH(adoption_date);
-- ============= Query7 =============
SELECT v.name, v.role, f.animal_id, f.foster_carer_name
FROM Volunteers v
JOIN Fostering f ON v.name = f.foster_carer_name;

-- ============= Query8 =============
SELECT DISTINCT d.name, a.adopter_name
FROM Donors d
JOIN Adoption a ON d.name = a.adopter_name;

-- ============= Query9 =============
SELECT name
FROM Animals a
WHERE a.animal_id NOT IN (SELECT animal_id FROM Photos);

-- ============= Query10 =============
SELECT e.name AS EventName, COUNT(v.volunteer_id) AS VolunteersCount
FROM Events e
LEFT JOIN Volunteers v ON v.status = 'Active'
GROUP BY e.name;
