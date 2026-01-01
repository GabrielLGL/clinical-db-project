/* ===================================================================
   PROJET : CLINIQUE MÉDICALE
   FICHIER : 03_queries.sql
   OBJET : 5 Requêtes analytiques avec variantes d'optimisation
   =================================================================== */

-- ===================================================================
-- REQUÊTE 1 : LISTE DES PROCHAINS RENDEZ-VOUS
-- Objectif : Afficher le patient, le médecin et la date du RDV.
-- ===================================================================

-- Version 1 : Avec Jointure (JOIN) - Recommandée pour la performance
SELECT p.NomP, p.PrenomP, m.NomM, r.DateRDV
FROM Patient p
JOIN RendezVous r ON p.IDpatient = r.IDpatient
JOIN Medecin m ON r.idMedecin = m.idMedecin
ORDER BY r.DateRDV ASC;

-- Version 2 : Avec Sous-requête dans le SELECT (Imbriquée)
SELECT NomP, PrenomP,
       (SELECT NomM FROM Medecin m WHERE m.idMedecin = r.idMedecin) AS NomMedecin,
       r.DateRDV
FROM Patient p
JOIN RendezVous r ON p.IDpatient = r.IDpatient;

-- Version 3 : Avec Requête Corrélée dans le FROM/JOIN
SELECT p.NomP, p.PrenomP, m.NomM
FROM Patient p
JOIN Medecin m ON m.idMedecin = (
    SELECT r.idMedecin
    FROM RendezVous r
    WHERE r.IDpatient = p.IDpatient
    ORDER BY r.DateRDV ASC
    LIMIT 1
);


-- ===================================================================
-- REQUÊTE 2 : MÉDECINS SOUS CONTRAT DANS UNE CLINIQUE SPÉCIFIQUE
-- Objectif : Trouver les médecins de la "Clinique Rabelais" (ID 101).
-- ===================================================================

-- Version 1 : Avec Jointure (JOIN)
SELECT m.NomM, m.PrenomM, ct.DateDebutValidite, ct.DateFinValidite
FROM Contrat ct
JOIN Clinique c ON ct.IDclinique = c.IDclinique
JOIN Medecin m ON ct.idMedecin = m.idMedecin
WHERE c.IDclinique = 101;

-- Version 2 : Avec Prédicat IN (Sous-requête)
SELECT NomM, PrenomM
FROM Medecin
WHERE idMedecin IN (
    SELECT idMedecin 
    FROM Contrat 
    WHERE IDclinique = 101
);

-- Version 3 : Avec EXISTS (Corrélée) -> Correction syntaxique effectuée (SELECT 1)
SELECT m.NomM, m.PrenomM
FROM Medecin m 
WHERE EXISTS (
    SELECT 1
    FROM Contrat ct
    WHERE ct.idMedecin = m.idMedecin
    AND ct.IDclinique = 101
);


-- ===================================================================
-- REQUÊTE 3 : SALLES UTILISÉES
-- Objectif : Lister les salles ayant accueilli au moins 1 rendez-vous.
-- ===================================================================

-- Version 1 : Avec Jointure et GROUP BY
SELECT s.IDSalle, s.TypeSalle, COUNT(*) AS NbRdv
FROM RendezVous r
JOIN Salle s ON r.IDSalle = s.IDSalle
GROUP BY s.IDSalle, s.TypeSalle
HAVING COUNT(*) >= 1;

-- Version 2 : Avec IN
SELECT *
FROM Salle
WHERE IDSalle IN (
    SELECT IDSalle
    FROM RendezVous
    GROUP BY IDSalle
    HAVING COUNT(*) >= 1
);

-- Version 3 : Corrélée dans le WHERE
SELECT s.*
FROM Salle s
WHERE (
    SELECT COUNT(*)
    FROM RendezVous r
    WHERE r.IDSalle = s.IDSalle
) >= 1;


-- ===================================================================
-- REQUÊTE 4 : PATIENTS AVEC HISTORIQUE MÉDICAL CHARGÉ
-- Objectif : Trouver les patients ayant plus de 1 événement médical.
-- ===================================================================

-- Version 1 : Avec Jointure
SELECT p.IDpatient, p.NomP, COUNT(e.date_evenement) AS NbEvenements
FROM Patient p
JOIN Evenement e ON p.IDpatient = e.IDpatient
GROUP BY p.IDpatient, p.NomP
HAVING COUNT(e.date_evenement) > 1;

-- Version 2 : Avec IN 
SELECT NomP, PrenomP 
FROM Patient
WHERE IDpatient IN (
    SELECT IDpatient
    FROM Evenement
    GROUP BY IDpatient
    HAVING COUNT(*) > 1
);

-- Version 3 : Corrélée
SELECT p.NomP
FROM Patient p
WHERE (
    SELECT COUNT(*)
    FROM Evenement e
    WHERE e.IDpatient = p.IDpatient
) > 1;


-- ===================================================================
-- REQUÊTE 5 : ACTIVITÉ RÉELLE DES CLINIQUES
-- Objectif : Compter les médecins ayant réellement effectué des RDV par clinique.
-- ===================================================================

-- Version 1 : Jointure complète
SELECT c.NomClinique, COUNT(DISTINCT r.idMedecin) AS MedecinsActifs
FROM Clinique c
JOIN Contrat ct ON c.IDclinique = ct.IDclinique
JOIN RendezVous r ON ct.idMedecin = r.idMedecin
GROUP BY c.NomClinique;

-- Version 2 : Sous-requête dans le SELECT
SELECT c.NomClinique,
       (SELECT COUNT(DISTINCT r.idMedecin)
        FROM RendezVous r
        JOIN Contrat ct ON r.idMedecin = ct.idMedecin
        WHERE ct.IDclinique = c.IDclinique) AS MedecinsActifs
FROM Clinique c;

-- Version 3 : Filtrage complexe (Corrélée)
SELECT c.NomClinique,
       (SELECT COUNT(DISTINCT idMedecin)
        FROM RendezVous r
        WHERE r.idMedecin IN (
            SELECT ct.idMedecin
            FROM Contrat ct
            WHERE ct.IDclinique = c.IDclinique
        )) AS MedecinsActifs
FROM Clinique c;