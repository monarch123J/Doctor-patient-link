-- ================================
-- Création de la base de données
-- ================================
CREATE DATABASE IF NOT EXISTS medic_platform;
USE medic_platform;

-- ================================
-- Table Disease (maladies)
-- ================================
CREATE TABLE disease (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT
);

-- ================================
-- Table Plant (plantes médicinales)
-- ================================
CREATE TABLE plant (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    image_url VARCHAR(255)
);

-- ================================
-- Relation Disease - Plant
-- (une maladie peut avoir plusieurs plantes,
-- une plante peut traiter plusieurs maladies)
-- ================================
CREATE TABLE disease_plant (
    disease_id INT,
    plant_id INT,
    PRIMARY KEY (disease_id, plant_id),
    FOREIGN KEY (disease_id) REFERENCES disease(id) ON DELETE CASCADE,
    FOREIGN KEY (plant_id) REFERENCES plant(id) ON DELETE CASCADE
);

-- ================================
-- Table Patient
-- ================================
CREATE TABLE patient (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(50),
    password VARCHAR(255) NOT NULL
);

-- ================================
-- Table Doctor
-- ================================
CREATE TABLE doctor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(50),
    password VARCHAR(255) NOT NULL,
    speciality VARCHAR(255)
);

-- ================================
-- Relation Doctor - Disease
-- (un docteur peut être expert sur plusieurs maladies)
-- ================================
CREATE TABLE doctor_disease (
    doctor_id INT,
    disease_id INT,
    PRIMARY KEY (doctor_id, disease_id),
    FOREIGN KEY (doctor_id) REFERENCES doctor(id) ON DELETE CASCADE,
    FOREIGN KEY (disease_id) REFERENCES disease(id) ON DELETE CASCADE
);

-- ================================
-- INSERTIONS DE TEST
-- ================================

-- Maladies
INSERT INTO disease (name, description) VALUES
('Diabète', 'Maladie chronique liée à une mauvaise régulation du sucre dans le sang.'),
('Paludisme', 'Maladie parasitaire transmise par les moustiques.'),
('Migraine', 'Céphalées intenses et récurrentes.');

-- Plantes
INSERT INTO plant (name, description, image_url) VALUES
('Neem', 'Utilisé contre le paludisme et les infections.', 'images/neem.jpg'),
('Aloe Vera', 'Aide à cicatriser et réguler la glycémie.', 'images/aloe.jpg'),
('Gingembre', 'Soulage les migraines et améliore la circulation.', 'images/gingembre.jpg');

-- Relations Maladie ↔ Plante
INSERT INTO disease_plant (disease_id, plant_id) VALUES
(1, 2), -- Diabète → Aloe Vera
(2, 1), -- Paludisme → Neem
(3, 3); -- Migraine → Gingembre

-- Patients
INSERT INTO patient (name, email, phone, password) VALUES
('Jean Dupont', 'jean@example.com', '690000000', '1234'),
('Fatou Ndiaye', 'fatou@example.com', '691111111', 'abcd');

-- Docteurs
INSERT INTO doctor (name, email, phone, password, speciality) VALUES
('Dr. Marie Koffi', 'marie@example.com', '692222222', 'pass1', 'Médecine traditionnelle - Diabète'),
('Dr. Ali Bamba', 'ali@example.com', '693333333', 'pass2', 'Médecine traditionnelle - Paludisme');

-- Relations Docteur ↔ Maladie
INSERT INTO doctor_disease (doctor_id, disease_id) VALUES
(1, 1), -- Dr Marie → Diabète
(2, 2); -- Dr Ali → Paludisme
