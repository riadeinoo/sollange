DROP DATABASE IF EXISTS kari;
CREATE DATABASE kari CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE kari;

CREATE TABLE client (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone CHAR(10) NOT NULL UNIQUE,
    email VARCHAR(150),
    ville VARCHAR(100),
    date_permis DATE
) ENGINE=InnoDB;

CREATE TABLE vehicule (
    id INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(15) NOT NULL UNIQUE,
    marque VARCHAR(80) NOT NULL,
    modele VARCHAR(80) NOT NULL,
    annee SMALLINT NOT NULL,
    carburant VARCHAR(30) NOT NULL,
    couleur VARCHAR(40) NOT NULL,
    prix_jour_centimes INT NOT NULL CHECK (prix_jour_centimes BETWEEN 20000 AND 80000),
    kilometrage INT NOT NULL CHECK (kilometrage >= 0)
) ENGINE=InnoDB;

CREATE TABLE reservation (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    vehicule_id INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    prix_jour_centimes INT NOT NULL CHECK (prix_jour_centimes BETWEEN 20000 AND 80000),
    caution_centimes INT NOT NULL CHECK (caution_centimes BETWEEN 0 AND 500000),
    statut VARCHAR(20) NOT NULL DEFAULT 'en_attente'
        CHECK (statut IN ('en_attente', 'confirmee', 'en_cours', 'terminee', 'annulee')),
    date_creation DATE NOT NULL,
    UNIQUE (client_id, date_debut),
    CHECK (date_fin > date_debut),
    FOREIGN KEY (client_id) REFERENCES client(id) ON DELETE CASCADE,
    FOREIGN KEY (vehicule_id) REFERENCES vehicule(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE paiement (
    id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    date_paiement DATE NOT NULL,
    montant_centimes INT NOT NULL CHECK (montant_centimes > 0),
    mode VARCHAR(20) NOT NULL CHECK (mode IN ('especes', 'carte', 'virement')),
    FOREIGN KEY (reservation_id) REFERENCES reservation(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE entretien (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vehicule_id INT NOT NULL,
    type VARCHAR(80) NOT NULL,
    date_prevue DATE NOT NULL,
    date_realisee DATE,
    cout_centimes INT NOT NULL CHECK (cout_centimes >= 0),
    FOREIGN KEY (vehicule_id) REFERENCES vehicule(id) ON DELETE RESTRICT
) ENGINE=InnoDB;