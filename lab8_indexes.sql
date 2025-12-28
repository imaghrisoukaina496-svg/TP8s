USE universite_test;

-- EXPLAIN avant optimisation
EXPLAIN
SELECT e.nom, COUNT(*) AS nb_inscriptions
FROM etudiant e
JOIN inscription i ON i.etudiant_id = e.id
GROUP BY e.id, e.nom;

-- Index existants
SHOW INDEX FROM inscription;

-- Optimisation avec index sur date_inscription
EXPLAIN
SELECT *
FROM inscription
WHERE date_inscription = '2025-01-01';

ALTER TABLE inscription
  ADD INDEX idx_date_inscr(date_inscription);

EXPLAIN
SELECT *
FROM inscription
WHERE date_inscription = '2025-01-01';

-- Suppression index
ALTER TABLE inscription
  DROP INDEX idx_date_inscr;

-- Maintenance
ANALYZE TABLE inscription;
OPTIMIZE TABLE inscription;
