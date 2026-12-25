DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest;
SET NAMES utf8mb4;
USE skillnest;
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    created_at DATE NOT NULL DEFAULT (CURRENT_DATE)
);
USE skillnest;
DROP TABLE IF EXISTS courses;
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description_courte VARCHAR(255) NOT NULL,
    formateur VARCHAR(100) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    langue ENUM('fr', 'ar', 'en') NOT NULL DEFAULT 'fr',
    duree_heures DECIMAL(5, 1) NOT NULL,
    prix DECIMAL(10, 2) NOT NULL DEFAULT 0,
    notes DECIMAL(2, 1) NULL,
    nombre_inscrits INT NOT NULL DEFAULT 0,
    etat ENUM('publie', 'brouillon') NOT NULL DEFAULT 'brouillon',
    date_publication DATE NULL,
    categorie_id INT NOT NULL,
    CONSTRAINT chk_courses_duree CHECK (duree_heures > 0),
    CONSTRAINT chk_courses_prix CHECK (prix >= 0),
    CONSTRAINT chk_courses_notes CHECK (notes BETWEEN 0 AND 5),
    CONSTRAINT chk_courses_nombre_inscrits check (nombre_inscrits >= 0),
    CONSTRAINT fk_courses_categorie foreign KEY (categorie_id) REFERENCES categories(id) ON DELETE RESTRICT ON UPDATE CASCADE
);