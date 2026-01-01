/* ===================================================================
   PROJET : CLINIQUE MÉDICALE
   FICHIER : 01_schema.sql
   OBJET : Création des tables et des contraintes (DDL)
   SGBD : PostgreSQL
   =================================================================== */

-- 1. NETTOYAGE (DROP)
-- Suppression en cascade pour éviter les erreurs de clés étrangères
DROP TABLE IF EXISTS Rdv_Identification CASCADE;
DROP TABLE IF EXISTS Evenement CASCADE;
DROP TABLE IF EXISTS RendezVous CASCADE;
DROP TABLE IF EXISTS Contrat CASCADE;
DROP TABLE IF EXISTS Patient CASCADE;
DROP TABLE IF EXISTS Mutuelle CASCADE;
DROP TABLE IF EXISTS Medecin CASCADE;
DROP TABLE IF EXISTS Receptionniste CASCADE;
DROP TABLE IF EXISTS Salle CASCADE;
DROP TABLE IF EXISTS Clinique CASCADE;

-- 2. TABLES MAÎTRESSE

-- R1 : Clinique
CREATE TABLE Clinique (
    IDClinique SERIAL PRIMARY KEY,
    NomClinique VARCHAR(100) NOT NULL,
    CodePostalClinique VARCHAR(10) NOT NULL,
    VilleClinique VARCHAR(100),
    AdresseClinique VARCHAR(255),
    NombreDeMedecins INT,
    NumeroTelephoneClinique VARCHAR(20),
    SpecialiteOffertDeClinique VARCHAR(255),
    Capacite INT
);

-- R2 : Medecin
CREATE TABLE Medecin (
    IdMedecin SERIAL PRIMARY KEY,
    NomM VARCHAR(100) NOT NULL,
    PrenomM VARCHAR(100) NOT NULL,
    MedecinSpec VARCHAR(100),
    TypeContrat VARCHAR(50)
);

-- R5 : Receptionniste
CREATE TABLE Receptionniste (
    IDReceptionniste SERIAL PRIMARY KEY,
    NomReceptionniste VARCHAR(100) NOT NULL,
    PrenomReceptionniste VARCHAR(100) NOT NULL
);

-- R6 : Mutuelle
CREATE TABLE Mutuelle (
    IDMutuelle SERIAL PRIMARY KEY,
    NomMutuelle VARCHAR(100) NOT NULL UNIQUE,
    TypeCouverture VARCHAR(50)
);

-- R7 : Salle
CREATE TABLE Salle (
    IDSalle SERIAL PRIMARY KEY,
    TypeSalle VARCHAR(50) NOT NULL,
    CapaciteSalle INT
);

-- 3. TABLES ENFANTS & ASSOCIATIONS

-- R3 : Patient (Lié à Mutuelle)
CREATE TABLE Patient (
    IDPatient SERIAL PRIMARY KEY,
    NomP VARCHAR(100) NOT NULL,
    PrenomP VARCHAR(100) NOT NULL,
    AdressePatient VARCHAR(255),
    CodePostal VARCHAR(10),
    Ville VARCHAR(100),
    NumeroTelephone VARCHAR(20),
    IDMutuelle INT,
    CONSTRAINT fk_patient_mutuelle FOREIGN KEY (IDMutuelle) REFERENCES Mutuelle(IDMutuelle)
);

-- R8 : Evenement (Lié à Patient)
CREATE TABLE Evenement (
    IDPatient INT NOT NULL,
    Date_Evenement DATE NOT NULL,
    Type_Evenement VARCHAR(100),
    Description TEXT,
    PRIMARY KEY (IDPatient, Date_Evenement),
    CONSTRAINT fk_evenement_patient FOREIGN KEY (IDPatient) REFERENCES Patient(IDPatient)
);

-- R9 : Contrat (Association N:N Medecin-Clinique)
CREATE TABLE Contrat (
    IdMedecin INT NOT NULL,
    IDClinique INT NOT NULL,
    DateDebutValidite DATE NOT NULL,
    DateFinValidite DATE,
    PRIMARY KEY (IdMedecin, IDClinique),
    CONSTRAINT fk_contrat_medecin FOREIGN KEY (IdMedecin) REFERENCES Medecin(IdMedecin),
    CONSTRAINT fk_contrat_clinique FOREIGN KEY (IDClinique) REFERENCES Clinique(IDClinique)
);

-- R4 : RendezVous (Table centrale)
CREATE TABLE RendezVous (
    IdRdv SERIAL PRIMARY KEY,
    DateRDV DATE NOT NULL,
    HeureRDV TIME NOT NULL,
    MotifRDV VARCHAR(255),
    EtatRdv VARCHAR(50) DEFAULT 'Prévu',
    CommentEffectue TEXT,
    IDPatient INT NOT NULL,
    IdMedecin INT NOT NULL,
    IDSalle INT,
    IDReceptionniste INT,
    CONSTRAINT fk_rdv_patient FOREIGN KEY (IDPatient) REFERENCES Patient(IDPatient),
    CONSTRAINT fk_rdv_medecin FOREIGN KEY (IdMedecin) REFERENCES Medecin(IdMedecin),
    CONSTRAINT fk_rdv_salle FOREIGN KEY (IDSalle) REFERENCES Salle(IDSalle),
    CONSTRAINT fk_rdv_receptionniste FOREIGN KEY (IDReceptionniste) REFERENCES Receptionniste(IDReceptionniste)
);

-- Table technique de normalisation (Identification stricte)
CREATE TABLE Rdv_Identification (
    IDClinique INT NOT NULL,
    ID_RDV INT NOT NULL,
    date_evenement DATE NOT NULL,
    IDReceptionniste INT,
    PRIMARY KEY(IDClinique, ID_RDV, date_evenement, IDReceptionniste),
    FOREIGN KEY (IDClinique) REFERENCES Clinique(IDClinique),
    FOREIGN KEY (ID_RDV) REFERENCES RendezVous(IdRdv),
    FOREIGN KEY (IDReceptionniste) REFERENCES Receptionniste(IDReceptionniste)
);