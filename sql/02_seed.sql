/* ===================================================================
   PROJET : CLINIQUE MÉDICALE
   FICHIER : 02_seed.sql
   OBJET : Jeu de données de test (Data Seeding)
   =================================================================== */

-- 1. MUTUELLES
INSERT INTO Mutuelle (NomMutuelle, TypeCouverture) VALUES
('MGEN', 'Niveau Or'),
('AXA Santé', 'Niveau Bronze'),
('Harmonie', 'Niveau Argent'),
('Generali', 'Niveau Platine'),
('Malakoff', 'Niveau Or');

-- 2. CLINIQUES
INSERT INTO Clinique (NomClinique, NombreDeMedecins, CodePostalClinique, VilleClinique, AdresseClinique, NumeroTelephoneClinique, SpecialiteOffertDeClinique, Capacite) VALUES
('Clinique Rabelais', 45, '75017', 'Paris', '45 Rue de Courcelles', '0140506070', 'Cardiologie, Chirurgie', 150),
('Centre Médical du Sud', 20, '69008', 'Lyon', '120 Avenue des Frères Lumière', '0478889900', 'Généraliste, Urgences', 50),
('Hôpital Saint-Denis', 60, '93200', 'Saint-Denis', '8 Boulevard Jules Guesde', '0142345678', 'Pédiatrie, Dermatologie', 200),
('Maison de Santé du Val', 15, '35000', 'Rennes', '1 Rue du Puits', '0299123456', 'Kinésithérapie, Ophtalmologie', 30);

-- 3. SALLES
INSERT INTO Salle (TypeSalle, CapaciteSalle) VALUES
('Salle de consultation standard', 1),
('Bloc opératoire principal', 1),
('Salle de repos du personnel', 5),
('Bureau accueil', 2),
('Salle de radiologie', 1);

-- 4. RECEPTIONNISTES
INSERT INTO Receptionniste (NomReceptionniste, PrenomReceptionniste) VALUES
('Dupont', 'Sophie'), 
('Lefevre', 'Marc'), 
('Garcia', 'Elena'), 
('Wang', 'Jing'), 
('Boucher', 'Thomas');

-- 5. MEDECINS
INSERT INTO Medecin (NomM, PrenomM, MedecinSpec, TypeContrat) VALUES
('Dubois', 'Jean', 'Cardiologue', 'Temps Plein'),
('Petit', 'Marie', 'Généraliste', 'Mi-temps'),
('Leroy', 'Pierre', 'Chirurgien', 'Temps Plein'),
('Moreau', 'Clara', 'Pédiatre', 'Mi-temps'),
('Fournier', 'Eric', 'Dermatologue', 'Temps Plein');

-- 6. PATIENTS
INSERT INTO Patient (NomP, PrenomP, AdressePatient, CodePostal, Ville, NumeroTelephone, IDMutuelle) VALUES
('Bernard', 'Alain', '12 Rue des Fleurs', '75017', 'Paris', '0611223344', 1),
('Martin', 'Chloe', '8 Avenue des Arts', '69008', 'Lyon', '0799887766', 3),
('Girard', 'Lucie', '56 Bd Voltaire', '75017', 'Paris', '0655443322', 2),
('Durand', 'Paul', '3 Place Hôtel de Ville', '93200', 'Saint-Denis', '0688776655', 4),
('Roux', 'Emma', '20 Rue du Commerce', '35000', 'Rennes', '0711223344', 5);

-- 7. CONTRATS
INSERT INTO Contrat (idMedecin, IDclinique, DateDebutValidite, DateFinValidite) VALUES
(1, 1, '2020-01-01', NULL),
(2, 2, '2022-05-15', '2024-12-31'),
(3, 1, '2023-11-01', NULL),
(4, 3, '2021-03-20', NULL),
(5, 4, '2024-06-01', NULL);

-- 8. RENDEZ-VOUS
INSERT INTO RendezVous (IDpatient, idMedecin, IDSalle, IDReceptionniste, DateRDV, HeureRDV, MotifRDV, EtatRdv, CommentEffectue) VALUES
(1, 1, 1, 1, '2025-12-10', '10:30:00', 'Contrôle Cardiologique', 'Confirmé', NULL),
(2, 2, 1, 2, '2025-12-11', '14:00:00', 'Vaccination grippe', 'Terminé', 'Vaccin OK'),
(3, 3, 2, 1, '2025-12-12', '09:00:00', 'Consultation pré-op', 'Prévu', NULL),
(4, 4, 1, 3, '2025-12-13', '16:00:00', 'Examen routine', 'Confirmé', NULL),
(5, 5, 5, 4, '2025-12-14', '11:30:00', 'Bilan Dermato', 'Annulé', 'Reporté par patient');

-- 9. EVENEMENTS
INSERT INTO Evenement (IDpatient, date_evenement, type_evenement, description) VALUES
(1, '2025-01-05', 'Examen', 'ECG de routine réalisé.'),
(3, '2025-09-01', 'Hospitalisation', 'Intervention chirurgicale mineure.');