/* ===================================================================
   PROJET : CLINIQUE MÉDICALE
   FICHIER : 04_optimize.sql
   OBJET : Index, Vues Matérialisées et Clustering
   =================================================================== */

-- 1. INDEXES (Accélération des recherches)
-- ---------------------------------------------------------------

-- Recherche fréquente par nom de patient
CREATE INDEX idx_patient_nom ON Patient(NomP);

-- Filtrage fréquent par date de RDV
CREATE INDEX idx_rdv_date ON RendezVous(DateRDV);

-- Jointures fréquentes sur les contrats (Clé étrangère composite)
CREATE INDEX idx_contrat_medecin_clinique ON Contrat(idMedecin, IDClinique);


-- 2. VUES MATÉRIALISÉES (Statistiques lourdes)
-- ---------------------------------------------------------------

-- Objectif : Éviter les recalculs coûteux des statistiques d'activité
CREATE MATERIALIZED VIEW Stats_Activite_Medecins AS
SELECT 
    c.NomClinique, 
    m.NomM, 
    m.PrenomM, 
    COUNT(r.IdRdv) as Total_RendezVous
FROM Clinique c
JOIN Contrat ct ON c.IDClinique = ct.IDclinique
JOIN Medecin m ON ct.idMedecin = m.idMedecin
LEFT JOIN RendezVous r ON m.idMedecin = r.idMedecin
GROUP BY c.NomClinique, m.NomM, m.PrenomM
ORDER BY Total_RendezVous DESC;

-- Commande de rafraîchissement (à planifier)
REFRESH MATERIALIZED VIEW Stats_Activite_Medecins;


-- 3. CLUSTERING (Organisation physique)
-- ---------------------------------------------------------------

-- Optimisation des lectures séquentielles par date
CLUSTER RendezVous USING idx_rdv_date;