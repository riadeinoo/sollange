DROP DATABASE IF EXISTS kari;
CREATE DATABASE kari CHARACTER SET utf8mb4 collate utf8mb4_unicode_ci;
USE kari;
CREATE TABLE client (
id INT AUTO_INCREMENT PRIMARY KEY,
nom VARCHAR(100) NOT NULL,
prenom VARCHAR(100) NOT NULL,
telephone CHAR(10) NOT NULL,
email VARCHAR(150) NULL,
ville VARCHAR(100) NULL,
date_permis DATE NULL,
CONSTRAINT client_tel UNIQUE (telephone)
)ENGINE=InnoDB;

CREATE TABLE vehicule (
id INT AUTO_INCREMENT PRIMARY KEY,
immatriculation VARCHAR(15) NOT NULL,
marque VARCHAR(80) NOT NULL,
modele VARCHAR(80) NOT NULL,
annee SMALLINT NOT NULL,
carburant VARCHAR(30) NOT NULL,
couleur VARCHAR(40) NOT NULL,
prix_jour_centimes INT NOT NULL,
kilometrage INT NOT NULL,
CONSTRAINT uq_vehicule_immatriculation UNIQUE (immatriculation),
CONSTRAINT chk_vehicule_prix CHECK (prix_jour_centimes >= 0),
CONSTRAINT chk_vehicule_km CHECK (kilometrage >= 0)
) ENGINE=InnoDB;


CREATE TABLE reservation (
id INT AUTO_INCREMENT PRIMARY KEY,
client_id INT NOT NULL,
vehicule_id INT NOT NULL,
date_debut DATE NOT NULL,
date_fin DATE NOT NULL,
prix_jour_centimes INT NOT NULL,
caution_centimes INT NOT NULL,
statut VARCHAR(20) NOT NULL DEFAULT 'en_attente',
date_creation DATE NOT NULL,
CONSTRAINT uq_reservation_client_debut UNIQUE (client_id, date_debut),
CONSTRAINT chk_reservation_dates CHECK (date_fin >= date_debut),
CONSTRAINT chk_reservation_prix CHECK (prix_jour_centimes >= 0),
CONSTRAINT chk_reservation_caution CHECK (caution_centimes >= 0),
CONSTRAINT chk_reservation_statut CHECK (statut IN ('en_attente', 'confirmee', 'en_cours', 'terminee', 'annulee')),
CONSTRAINT fk_reservation_client
FOREIGN KEY (client_id) REFERENCES client(id)
ON DELETE CASCADE,
CONSTRAINT fk_reservation_vehicule
FOREIGN KEY (vehicule_id) REFERENCES vehicule(id)
ON DELETE RESTRICT
) ENGINE=InnoDB;



CREATE TABLE paiement (
id INT AUTO_INCREMENT PRIMARY KEY,
reservation_id INT NOT NULL,
date_paiement DATE NOT NULL,
montant_centimes INT NOT NULL,
mode VARCHAR(20) NOT NULL,
CONSTRAINT chk_paiement_montant CHECK (montant_centimes > 0),
CONSTRAINT fk_paiement_reservation
FOREIGN KEY (reservation_id) REFERENCES reservation(id)
ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE entretien (
id INT AUTO_INCREMENT PRIMARY KEY,
vehicule_id INT NOT NULL,
type VARCHAR(80) NOT NULL,
date_prevue DATE NOT NULL,
date_realisee DATE NULL,
cout_centimes INT NOT NULL,
CONSTRAINT chk_entretien_cout CHECK (cout_centimes >= 0),
CONSTRAINT fk_entretien_vehicule
FOREIGN KEY (vehicule_id) REFERENCES vehicule(id)
ON DELETE RESTRICT
) ENGINE=InnoDB;